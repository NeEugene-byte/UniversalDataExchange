"""Package only verified artifacts; retain scope and failed historical attempts."""
import hashlib, json, re, shutil, statistics, subprocess, sys
from datetime import datetime
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from generate_next import ROOT, NAME

sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: p.read_text(encoding='utf-8-sig').replace('\r','')
module = ROOT/f'src_next/epf/{NAME}/Ext/ObjectModule.bsl'
binary = ROOT/f'build/next/{NAME}.epf'
release = ROOT/'releases/export-lifecycle-052-20261216-01'
verification = release/'verification'
resume='--resume-incomplete' in sys.argv
if release.exists():
    assert resume and not (release/'release.json').exists(), 'Never overwrite a completed delivery'
    assert (release/'INCOMPLETE.txt').read_text(encoding='utf-8')=='lifecycle052-local-incomplete'
    assert sha(release/'UDE-Next.epf')==sha(binary), 'Partial directory must belong to this exact build'
    assert not (ROOT/'evidence/lifecycle052-packaging-attempt01-source.zip').exists()
    shutil.copy2(release/'UDE-Next-source.zip',ROOT/'evidence/lifecycle052-packaging-attempt01-source.zip')

baseline = ROOT/'evidence/lifecycle-052-baseline/workspace-before.zip'
with ZipFile(baseline) as z:
    initial = {n.replace('\\','/'):z.read(n) for n in z.namelist() if not n.endswith('/')}
def previous(rel):
    return next((v for k,v in initial.items() if k==rel or k.endswith('/'+rel)),None)

gates = {}
for p in (ROOT/'tests/query_single').glob('*'):
    if p.is_file(): gates['preserved:'+p.relative_to(ROOT).as_posix()] = previous(p.relative_to(ROOT).as_posix())==p.read_bytes()
for rel in ('src_next/core/ПараметрыЗапросов.bsl','src_next/core/ВыгрузкаЗапросами.bsl','src_next/modules/СтатическийКонтрактНабора.bsl'):
    gates['preserved:'+rel] = previous(rel)==(ROOT/rel).read_bytes()
gates['previous_query_EPF_unchanged'] = sha(ROOT/'releases/query-single-result-20261216-01/UDE-Next.epf')=='4bb7cae06d84d04a4e98e5c1459fd963e6ce5561124eff9e0d1333525055f174'
product = read(module)
blocks = lambda s:{m[1]:m[0] for m in re.finditer(r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)',s)}
b = blocks(product)
gates['publication_no_static_rule_replay'] = 'ПроверитьПравилаПроекта(' not in b['ОпубликоватьПакетПроекта']
gates['schema_fast_entry'] = 'ПроверитьИдентичностьРедакцииСхемы(Документ)' in b['ПроверитьПравилаПроекта']
gates['enum_common_builder'] = 'КонтрактПеречисленияОбмена' in b['ОписаниеОбъектаСхемыЦелиБезЗамера'] and 'КонтрактПеречисленияОбмена' in b['УчестьЗависимостьВыгрузки']
gates['publication_worker_is_background_only'] = 'ПолучитьФоновоеЗадание' in b['ВыполнитьФоновуюПодготовкуСостава'] and 'preparedHash' in b['ВыполнитьФоновуюПодготовкуСостава']
gates['no_global_security_disable'] = not any(v in product for v in ('УстановитьОтключениеБезопасногоРежима(', 'УстановитьПривилегированныйРежим(', 'УстановитьБезопасныйРежим('))
gates['no_duplicate_definitions'] = len(b)==len(re.findall(r'^(?:Функция|Процедура)\s+\w+\s*\(',product,re.M))
assert all(gates.values()),gates

protocols = {}
cases = ['functional05','bench-before10','bench-after10','bench-before500','bench-after500','bench-before1500','bench-after1500','cycle01']
for case in cases:
    p=ROOT/f'evidence/lifecycle052-{case}/runtime.txt'
    t=read(p); assert 'END|PASS|lifecycle052' in t and 'END|FAIL' not in t, p
    protocols['lifecycle052-'+case]=p
for role in ('holder','contender'):
    p=ROOT/f'evidence/lifecycle052-concurrency01/runtime-{role}.txt'
    assert 'C02|PASS' in read(p) and 'END|PASS' in read(p)
    protocols['concurrency-'+role]=p
query=ROOT/'evidence/query-single-lifecycle052-final02/runtime.txt'
assert 'END|PASS|query-single' in read(query) and 'END|FAIL' not in read(query)
protocols['query-single-final']=query
loading=ROOT/'evidence/loading-lifecycle052-final02'
for action in ('source1','target1','source2','target2','source3','target3','checks','modes'):
    p=loading/f'runtime-{action}.txt'; t=read(p)
    assert f'END|PASS|{action}' in t and 'FAIL' not in t,p
    protocols['binary-loading-'+action]=p
native=ROOT/'build/lifecycle052-functional05/DataProcessors/Арт_Цикл052after/Ext/ObjectModule.bsl'
gates['functional_has_exact_final_module_text']=read(native).startswith(product)
native_query=ROOT/'build/query-single-lifecycle052-final02/DataProcessors/Арт_ПроверкаЕдинственногоРезультата/Ext/ObjectModule.bsl'
gates['query_has_exact_final_module_text']=read(native_query).startswith(product)
compiled=ROOT/f'build/stage53-compile-config-lifecycle052-final03/DataProcessors/{NAME}'
gates['all_final_BSL_compiled_unchanged']=all((compiled/p.relative_to(module.parents[1])).read_bytes()==p.read_bytes() for p in module.parents[1].rglob('*.bsl'))
assert all(gates.values()),gates

roundtrips=sorted((ROOT/'build/next').glob('roundtrip-*/verification.json'),key=lambda p:p.stat().st_mtime)
assert roundtrips
roundtrip=roundtrips[-1]
rt=json.loads(read(roundtrip)); assert rt['canonicalDumpEqual'] and all(rt['authoredModulesPreserved'].values()),rt
final_identity=json.loads(read(ROOT/'evidence/lifecycle052-final-binary.json'))
assert final_identity['sha256']==sha(binary) and final_identity['moduleSha256']==sha(module)

performance=[]; decoder=json.JSONDecoder()
for case in cases:
    p=ROOT/f'evidence/lifecycle052-{case}/runtime.txt'; t=read(p)
    rows=[dict(version=m[1],objects=int(m[2]),trial=int(m[3]),fullMs=int(m[4]),repeatMs=int(m[5])) for m in re.finditer(r'SCHEMA052\|(before|after)\|(\d+)\|(\d+)\|(\d+)\|(\d+)',t)]
    if rows:
        reports=[]
        for m in re.finditer('REPORT052\\|',t): reports.append(decoder.raw_decode(t[m.end():].lstrip())[0])
        performance.append(dict(case=case,raw=rows,firstRepeatMs=rows[0]['repeatMs'],medianRepeatMs=statistics.median(r['repeatMs'] for r in rows),medianFullMs=statistics.median(r['fullMs'] for r in rows if r['fullMs']>0),fullTrials=sum(r['fullMs']>0 for r in rows),profiles=reports,identity=json.loads(read(p.parent/'identity.json'))))
cycle=[]
for m in re.finditer(r'CYCLE052\|(before|after)\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)',read(ROOT/'evidence/lifecycle052-cycle01/runtime.txt')):
    cycle.append(dict(version=m[1],trial=int(m[2]),preparationMs=int(m[3]),publicationMs=int(m[4]),loadingMs=int(m[5]),zipBytes=int(m[6]),stateRepresentationBytes=int(m[7])))

release.mkdir(parents=True,exist_ok=resume); verification.mkdir(exist_ok=resume)
for key,p in protocols.items():
    d=verification/'protocols'/key; d.mkdir(parents=True,exist_ok=resume)
    shutil.copy2(p,d/p.name)
    for sibling in ('identity.json','fixture.json','routes.json'):
        if (p.parent/sibling).exists(): shutil.copy2(p.parent/sibling,d/sibling)
shutil.copy2(roundtrip,verification/'roundtrip.json')
platform=[]
latest_builds={max((ROOT/'evidence').glob(prefix+'-*'),key=lambda p:p.stat().st_mtime).name for prefix in ('next-build','next-test-build')}
for d in (ROOT/'evidence').iterdir():
    if not d.is_dir() or not (d/'command.json').exists(): continue
    command=json.loads(read(d/'command.json')); args=' '.join(command.get('arguments',[])).replace('\\','/').lower()
    relevant = any(s in args for s in ('lifecycle052','lab-query-single-lifecycle052-final02','stage53-compile-lifecycle052-final02')) or d.name in latest_builds
    if not relevant: continue
    target=verification/'platform'/d.name; target.mkdir(parents=True,exist_ok=resume)
    for f in d.iterdir():
        if f.is_file() and f.suffix in ('.json','.log','.txt'): shutil.copy2(f,target/f.name)
    result=json.loads(read(d/'result.json')) if (d/'result.json').exists() else {}
    platform.append(dict(path=d.relative_to(ROOT).as_posix(),command=command,result=result))
perf=dict(platform='1C 8.3.27.2490 teaching; synthetic file bases',scope='No OS file cache flush. Schema timings exclude fixture generation/header read. Before full and repeat columns refer to the same full call for large baseline. After1500 full check once, repeat three times. Other full/repeat groups three each. Intermediate modules identified per case; measured schema functions compared with final source separately.',schema=performance,cycle=cycle,processes=platform)
(verification/'performance.json').write_text(json.dumps(perf,ensure_ascii=False,indent=2),encoding='utf-8')

changed=[]
for directory in ('src_next','tools','tests'):
    for p in (ROOT/directory).rglob('*'):
        if not p.is_file() or '__pycache__' in p.parts: continue
        rel=p.relative_to(ROOT).as_posix(); old=previous(rel)
        if old!=p.read_bytes(): changed.append(dict(path=rel,kind='derived' if '/epf/' in rel or rel.endswith('-manifest.json') else 'authored',change='new' if old is None else 'modified',sha256=sha(p),beforeSha256=hashlib.sha256(old).hexdigest() if old is not None else None))
for p in [ROOT/'README.md',ROOT/'HANDOFF.md',*sorted((ROOT/'docs').glob('*052*'))]:
    if p.is_file() and p.name!='LIFECYCLE-052-CHANGES.md': changed.append(dict(path=p.relative_to(ROOT).as_posix(),kind='documentation',change='modified' if previous(p.relative_to(ROOT).as_posix()) is not None else 'new',sha256=sha(p)))
changes='# Изменённые файлы 052\n\nОтносительно контрольной копии фактической рабочей папки до фронта 052; изменения предыдущего фронта не присвоены этой задаче.\n\n| Файл | Класс | Изменение |\n|---|---|---|\n'+''.join(f'| `{x["path"]}` | {x["kind"]} | {x["change"]} |\n' for x in changed)
(ROOT/'docs/LIFECYCLE-052-CHANGES.md').write_text(changes,encoding='utf-8')
changed.append(dict(path='docs/LIFECYCLE-052-CHANGES.md',kind='documentation',change='new',sha256=sha(ROOT/'docs/LIFECYCLE-052-CHANGES.md')))
(verification/'changed-files.json').write_text(json.dumps(changed,ensure_ascii=False,indent=2),encoding='utf-8')

summary=dict(delivery=52,status='PRELIMINARY; USER_ACCEPTANCE_PENDING',finalBinarySha256=sha(binary),finalModuleSha256=sha(module),baselineArchiveSha256=sha(baseline),gates=gates,
    tests=[dict(status='PASS',scope='final generated module, native wrapper',name='Enum/matchOnly/mapping; JSON; expiry; publication failure boundaries; real native background publication',protocol='protocols/lifecycle052-functional05/runtime.txt'),
           dict(status='PASS',scope='final generated module, native wrapper',name='query single result and temporary tables',protocol='protocols/query-single-final/runtime.txt'),
           dict(status='PASS',scope='exact final product EPF plus test-only EPF driver; receiver configuration has different name/version',name='three loading versions; transactions; mapping; recovery; six modes; negative ZIPs',protocol='protocols/binary-loading-checks/runtime-checks.txt'),
           dict(status='PASS',scope='exact final EPF',name='source/binary roundtrip',protocol='roundtrip.json'),
           dict(status='PASS',scope='authored final forms and module; native metadata wrapper; no windows',name='thin client/server/handler compilation'),
           dict(status='PASS',scope='intermediate equivalent channel functions, two native processes, Windows',name='channel contention/stop/live owner/second runner denied'),
           dict(status='PASS',scope='identified baseline/current native cores; scope and hashes in performance.json',name='comparative schema and small export cycle measurements'),
           dict(status='FAIL',scope='historical attempt only; preserved; not final functional result',name='trial06 combined benchmark exceeded 300s and was stopped'),
           dict(status='NOT RUN',scope='customer acceptance',name='real BSP adapter, client-server cluster, managed UI, real ZUP data/results, roles, filesystem failure after commit, long disconnection and reconnection on BSP')],
    historicalFailures=['baseline sandbox AppData denied; retried with permitted service access','trial01-05 test fixture refinements: explicit enum mapping/value mapping and planId confirmation; logs retained','trial06 aggregate benchmark timeout','initial packaging script checked CRC before closing ZIP; closed archive passed; final script checks only after close'],
    limitations=['No malicious administrator authenticity guarantee','Publication atomicity assumes filesystem rename and UDE project lock protocol','Prepared state limit 64 MiB','Legacy segmented-2 uses full validation','Large full creation measured once at 1500; not three full trials','Native background test does not claim BSP runtime'],
    platformProtocols=platform)
(verification/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
(verification/'source-gates.json').write_text(json.dumps(gates,ensure_ascii=False,indent=2),encoding='utf-8')
shutil.copy2(binary,release/'UDE-Next.epf')
for p in (ROOT/'docs').glob('*052*'):
    if p.is_file(): shutil.copy2(p,release/p.name)
(release/'README.md').write_text('# UDE-Next — предварительная поставка 052\n\nИсправление Enum, жизненный цикл схемы, канал и фоновая публикация. Реальная БСП и оконная приёмка заказчиком не выполнены.\n\nСм. LIFECYCLE-052-REPORT.md, LIFECYCLE-052-AUDIT.md, LIFECYCLE-052-USER-CHECK.md и verification/summary.json.\n',encoding='utf-8')
source_paths=[]
for directory in ('src_next','src','schemas','tools','tests','docs','experiments/config','experiments/config-8.3.27','experiments/config-stage4'):
    source_paths += [p for p in sorted((ROOT/directory).rglob('*')) if p.is_file() and '__pycache__' not in p.parts]
source_paths += [ROOT/n for n in ('README.md','HANDOFF.md','AGENTS.md')]
assert all(p.suffix.lower()!='.1cd' and 'reference' not in p.relative_to(ROOT).parts for p in source_paths)
(verification/'source-sha256.json').write_text(json.dumps({p.relative_to(ROOT).as_posix():sha(p) for p in source_paths},ensure_ascii=False,indent=2),encoding='utf-8')
with ZipFile(release/'UDE-Next-source.zip','w',ZIP_DEFLATED) as z:
    for p in source_paths: z.write(p,p.relative_to(ROOT).as_posix())
with ZipFile(release/'UDE-Next-source.zip') as z:
    assert z.testzip() is None
manifest=dict(name='UDE-Next export lifecycle',delivery=52,status=summary['status'],baseCommit=subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip(),sourceOfTruth='current local workspace; previous query changes preserved',artifact='UDE-Next.epf',sha256=sha(release/'UDE-Next.epf'),objectModuleSha256=sha(module),source='UDE-Next-source.zip',sourceSha256=sha(release/'UDE-Next-source.zip'),createdAt=datetime.now().astimezone().isoformat(),verification='verification/summary.json')
(release/'release.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2),encoding='utf-8')
shutil.copy2(ROOT/'evidence/lifecycle052-final-binary.json',verification/'binary-identity.json')
for p in (loading/'independent-verification.json',loading/'cross-target.json',loading/'routes.json'):
    if p.exists(): shutil.copy2(p,verification/p.name)
if resume:
    marker=release/'INCOMPLETE.txt'
    marker.write_text('The initial packager checked CRC before closing ZIP. The closed archive passed. Final packaging verifies CRC after close. The attempt archive is preserved in evidence/lifecycle052-packaging-attempt01-source.zip. Product EPF unchanged.\n',encoding='utf-8')
    marker.rename(release/'PACKAGING-HISTORY.txt')
print(json.dumps(manifest,ensure_ascii=False,indent=2))
