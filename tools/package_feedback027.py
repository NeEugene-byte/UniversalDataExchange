"""Package the exact verified EPF and safe textual evidence; preserve old releases."""
import hashlib
import json
import re
import shutil
import statistics
import subprocess
from datetime import datetime
from pathlib import Path
from generate_next import ROOT

BASE='daf6898e6449a416838beff112ac3935dbfb9d9b'
RELEASE=ROOT/'releases/user-feedback-027-039-20261215-01'
PRODUCT=ROOT/'build/next/Арт_ПроектОбменаДанными.epf'
CORE=ROOT/'evidence/stage6-7-registrar-feedback007-027-01'
LOADING=ROOT/'evidence/loading-feedback027-final'
REG=ROOT/'evidence/stage53-feedback027-final'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def rel(p): return p.relative_to(ROOT).as_posix()
def read(p): return json.loads(p.read_text(encoding='utf-8-sig'))
def txt(p): return p.read_text(encoding='utf-8-sig')
def latest(paths): return max(paths,key=lambda p:p.stat().st_mtime_ns)
def passed(p,marker):
    text=txt(p)
    assert marker in text and not re.search(r'(?:END|PRODUCT\d+)\|FAIL',text),str(p)
    return dict(status='PASS',protocol=rel(p),sha256=sha(p))
digest=sha(PRODUCT)
assert not RELEASE.exists(),'A release is immutable; choose a fresh release directory.'
checks={}
for mode in ['correction007','correction027']:
    fingerprints=[p for p in CORE.glob(f'binary-{mode}-*.json') if read(p)['product']==digest]
    fp=latest(fingerprints)
    stamp=fp.stem.removeprefix('binary-'+mode+'-')
    protocol=CORE/f'{mode}-{stamp}.txt'
    checks[mode]=passed(protocol,'END|PASS|'+mode)
    checks[mode]['fingerprint']=rel(fp)
static=ROOT/'evidence/feedback027/static.json'
assert read(static)['passed']
checks['static']=dict(status='PASS',protocol=rel(static))
schema=ROOT/'evidence/feedback027/schema.json'
assert read(schema)['passed']
checks['schema']=dict(status='PASS',protocol=rel(schema))
generation=ROOT/'evidence/feedback027/generation.json'
assert read(generation)['passed']
checks['generation']=dict(status='PASS',protocol=rel(generation))
for mode in ['stage53','destinations','regression']:
    protocols=[p for p in REG.glob('runtime*.txt') if f'END|PASS|{mode}' in txt(p)]
    checks[mode]=passed(latest(protocols),'END|PASS|'+mode)
suite_outputs={
 'stage53':ROOT/'evidence/stage53-tests-f8b70dc6-2bb8-4a86-bd7f-46edfeb2bea7/stage53-independent-verification.json',
 'destinations':ROOT/'evidence/stage53-destinations-d13a2fc4-a608-4dba-a99c-bca810353e5c/independent-verification.json',
 'regression':ROOT/'evidence/feedback-run-dca11fc3-1abe-4c01-a050-816aa6a58fbb/independent-verification.json',
 'loading':LOADING/'independent-verification.json'
}
for key,path in suite_outputs.items():
    assert read(path)['passed']
    checks[key+'Independent']=dict(status='PASS',protocol=rel(path))
assert read(LOADING/'binary.json')['product']==digest
for action in ['source1','target1','source2','target2','source3','target3','checks','modes']:
    checks['loading-'+action]=passed(LOADING/f'runtime-{action}.txt','END|PASS|'+action)
core_numbers=list(range(1,27))+list(range(30,35))+[36,37,39,44]
ref_numbers=[27,28,29,35,38,41,42,43]
assert 40 not in core_numbers+ref_numbers
for suffix,numbers in [('core',core_numbers),('refs',ref_numbers)]:
    folder=ROOT/f'evidence/stage6-7-registrar-feedback027-final-{suffix}'
    for number in numbers:
        fp=latest([p for p in folder.glob(f'binary-product-{number}-*.json') if read(p)['product']==digest])
        protocol=latest(folder.glob(f'runtime-product-{number}-*.txt'))
        assert protocol.stat().st_mtime>=datetime.fromisoformat(read(fp)['started']).timestamp()-2
        checks[f'product{number}']=passed(protocol,f'PRODUCT{number}|PASS')
        checks[f'product{number}']['fingerprint']=rel(fp)
compile_dir=ROOT/'evidence/stage53-compile-modules-02437c1a3f0049518dbb7dd8aa5e1154'
assert read(compile_dir/'result.json')['exitCode']==0
checks['compile']=dict(status='PASS',protocol=rel(compile_dir/'result.json'),scope='thin client, server and handler compilation; no forms instantiated')
compiled=ROOT/'build/stage53-compile-config-feedback027-final/DataProcessors/Арт_ПроектОбменаДанными'
for p in (ROOT/'src_next/epf/Арт_ПроектОбменаДанными').rglob('*.bsl'):
    assert p.read_bytes()==(compiled/p.relative_to(ROOT/'src_next/epf/Арт_ПроектОбменаДанными')).read_bytes(),rel(p)
roundtrip=ROOT/'build/next/stage53-roundtrip-ed463426c906450faa7f18a899c05272/verification.json'
rt=read(roundtrip)
assert rt['canonicalDumpEqual'] and all(rt['authoredModulesPreserved'].values())
checks['roundtrip']=dict(status='PASS',protocol=rel(roundtrip),scope='canonical dumps and authored modules; no binary bit-for-bit reproducibility claim')
for key in ['managedForms','ZUPBusinessAcceptance','ZUPFullSchemaPerformance','clientServerRuntime','A05TwoSessions']:
    checks[key]=dict(status='NOT RUN')
benchmark=txt(ROOT/checks['correction027']['protocol'])
rows=[[int(v) for v in m] for m in re.findall(r'^BENCH027\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)',benchmark,re.M)]
assert len(rows)==3
measurements=dict(scope='server object selection service; not form opening/painting',platform='8.3.27.2490',compatibility='8.3.27',mode='native server in synthetic file database',schemaObjects=read(schema)['objects'],rules=1,selectedObjects=rows[0][6],coldDefinition='fresh EPF instance/application cache; OS filesystem cache not flushed; new passport prepared by owner',samples=[dict(repeat=r[0],baselineMs=r[1],newColdMs=r[2],newWarmMs=r[3],newIndexReads=r[4],newContractReads=r[5]) for r in rows],median=dict(baselineMs=statistics.median(r[1] for r in rows),newColdMs=statistics.median(r[2] for r in rows),newWarmMs=statistics.median(r[3] for r in rows)),warmIndexReads=0,warmContractReads=0,fullZUP='NOT RUN',clientServerCalls='static route graph only; runtime count NOT RUN')
baseline_warm=[int(v) for v in re.findall(r'^BENCH027(?:\|\d+){7}\|(\d+)',benchmark,re.M)]
assert len(baseline_warm)==3
for sample,value in zip(measurements['samples'],baseline_warm): sample['baselineWarmMs']=value
measurements['median']['baselineWarmMs']=statistics.median(baseline_warm)
for prefix,key in [('BENCHSOURCE027','sourceSelection'),('BENCHCHILD027','childTargets')]:
    samples=[[int(v) for v in m] for m in re.findall(r'^'+prefix+r'\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)',benchmark,re.M)]
    assert len(samples)==3
    measurements[key]=dict(samples=samples,columns=['repeat','baselineMs','newColdMs','newWarmMs','rows','baselineWarmMs'],median=dict(baselineMs=statistics.median(r[1] for r in samples),baselineWarmMs=statistics.median(r[5] for r in samples),newColdMs=statistics.median(r[2] for r in samples),newWarmMs=statistics.median(r[3] for r in samples)))

RELEASE.mkdir()
verification=RELEASE/'verification'; verification.mkdir()
shutil.copy2(PRODUCT,RELEASE/'UDE-Next.epf')
for source,target in [
 ('docs/USER-FEEDBACK-027-039-REPORT.md','IMPLEMENTATION-REPORT.md'),
 ('docs/USER-FEEDBACK-027-039-USER-CHECK.md','USER-ACCEPTANCE.md'),
 ('docs/UDE-Next-027-039-Implementation-Plan.md','IMPLEMENTATION-PLAN.md'),
 ('docs/METADATA-SEGMENTED-2.md','METADATA-CONTRACT.md')]: shutil.copy2(ROOT/source,RELEASE/target)
def output(name,value):
    (verification/name).write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
copied=set()
def copy_evidence(path):
    if path in copied: return
    copied.add(path)
    dest=verification/'protocols'/path.relative_to(ROOT)
    dest.parent.mkdir(parents=True,exist_ok=True)
    shutil.copy2(path,dest)
for check in checks.values():
    for key in ['protocol','fingerprint']:
        if key in check: copy_evidence(ROOT/check[key])
for path in CORE.glob('correction*.txt'): copy_evidence(path)
for path in CORE.glob('routes*.json'): copy_evidence(path)
copy_evidence(CORE/'bulk-adaptation027.bsl')
for path in [LOADING/'binary.json',LOADING/'routes-source.json',LOADING/'routes-target.json',ROOT/'evidence/feedback027/stage53-routes.json']:
    copy_evidence(path)
cutoff=read(ROOT/'evidence/stage53-compile-create-cd0555a2d91f4b0ea4baef658ed6e8a0/command.json')['started']
commands=[]
for path in (ROOT/'evidence').glob('*/command.json'):
    command=read(path)
    if command['started']<cutoff: continue
    result=path.with_name('result.json')
    commands.append(dict(directory=rel(path.parent),command=command,result=read(result) if result.exists() else None))
    for name in ['command.json','result.json','platform.log']:
        p=path.with_name(name)
        if p.exists(): copy_evidence(p)
commands.sort(key=lambda c:c['command']['started'])
output('commands.json',commands)
output('tool-commands.json',[
    dict(command='tools/generate_next.py',status='PASS',purpose='authored sources to generated modules and forms'),
    dict(command='tools/verify_feedback027.py',status='PASS',protocol=rel(static)),
    dict(command='tools/verify_feedback027_schema.py (initial)',status='FAIL',reason='validator initially read the existing project integrity envelope as its data; corrected and rerun'),
    dict(command='tools/verify_feedback027_schema.py',status='PASS',protocol=rel(schema)),
    dict(command='tools/verify_stage53.py evidence/stage53-tests-f8b70dc6-2bb8-4a86-bd7f-46edfeb2bea7 --loading',status='PASS'),
    dict(command='tools/verify_destinations.py evidence/stage53-destinations-d13a2fc4-a608-4dba-a99c-bca810353e5c',status='PASS'),
    dict(command='tools/verify_feedback_evidence.py evidence/feedback-run-dca11fc3-1abe-4c01-a050-816aa6a58fbb',status='PASS'),
    dict(command='tools/verify_loading.py evidence/loading-feedback027-final',status='PASS'),
    dict(command='Python py_compile tools/prepare_feedback027.py tools/feedback027.ps1',status='FAIL',reason='PowerShell script was mistakenly passed to Python; no product execution; replaced with native PowerShell parser'),
    dict(command='Python py_compile tools/prepare_feedback027.py tools/verify_feedback027.py tools/verify_feedback027_schema.py tools/package_feedback027.py tools/update_feedback027_docs.py',status='PASS'),
    dict(command='PowerShell Language.Parser.ParseFile: tools/feedback027.ps1, tools/regress_feedback027.ps1',status='PASS'),
    dict(command='git diff --check',status='WARN',reason='extra blank lines at EOF in individual authored/generated files; exact tested sources retained')
])
output('measurements.json',measurements)
output('summary.json',dict(status='PASS for executed non-window checks; user acceptance pending',productSha256=digest,baseline=BASE,checks=checks,implemented=['027','029','030','031','032','033','036','037','038','039'],excluded=['028','034','035'],windowsTestsRun=False,globalSecurityChanged=False,crashTest40Run=False,commitPush=False,stable=False,limitations=['managed forms and ZUP payroll calculation NOT RUN','full ZUP scheme and client-server timing NOT RUN','A05 two-session race not repeated','git diff --check reports extra trailing blank lines in individual source files'],failedAttemptsPreserved=True))
source_paths=list((ROOT/'src_next').rglob('*'))+[ROOT/'tests/feedback/МетаданныеИРедактор027.bsl']
source_paths += list((ROOT/'tools').glob('*027*.py'))+list((ROOT/'tools').glob('*027*.ps1'))
source_hashes={rel(p):sha(p) for p in source_paths if p.is_file() and '__pycache__' not in p.parts}
output('source-sha256.json',source_hashes)
for option,name in [(['diff','--stat'],'git-diff-stat.txt'),(['diff','--check'],'git-diff-check.txt'),(['status','--short'],'git-status.txt')]:
    result=subprocess.run(['git','-c','core.quotepath=false']+option,cwd=ROOT,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    (verification/name).write_bytes(result.stdout)
release=dict(name='UDE-Next UDE-027–039',status='provisional-user-acceptance-pending',stable=False,baseCommit=BASE,artifact='UDE-Next.epf',sha256=digest,bytes=(RELEASE/'UDE-Next.epf').stat().st_size,baselineArtifact='releases/user-feedback-007-026-20261215-01/UDE-Next.epf',baselineSha256=sha(ROOT/'releases/user-feedback-007-026-20261215-01/UDE-Next.epf'),planSha256=sha(ROOT/'docs/UDE-Next-027-039-Implementation-Plan.md'),platform='8.3.27.2490',schemaStorage='segmented-2',compatibilityRequired=False,manualAcceptance='NOT RUN',verification='verification/summary.json',sourceManifest='verification/source-sha256.json',createdAt=datetime.now().astimezone().isoformat())
(RELEASE/'release.json').write_text(json.dumps(release,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
(RELEASE/'SHA256.txt').write_text(digest+'  UDE-Next.epf\n',encoding='utf-8')
(RELEASE/'README.md').write_text('# UDE-Next: повторная приёмка 027–039\n\nПредварительная поставка, стабильность не подтверждена. Создайте новый проект и схемы segmented-2.\n\n[Инструкция](USER-ACCEPTANCE.md) · [Отчёт](IMPLEMENTATION-REPORT.md) · [SHA256](release.json) · [Проверки](verification/summary.json).\n\nEPF собрана на 8.3.27.2490. Оконные тесты не запускались; прикладной расчёт ЗУП проверяет пользователь.\n',encoding='utf-8')
assert sha(RELEASE/'UDE-Next.epf')==digest
print(json.dumps(dict(release=rel(RELEASE),sha256=digest,checks=len(checks),protocols=len(copied),commands=len(commands),median=measurements['median']),ensure_ascii=False))
