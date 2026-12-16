"""Freeze a new delivery; never overwrite a release or promote NOT RUN to PASS."""
import json,hashlib,shutil,zipfile
from pathlib import Path
R=Path(__file__).resolve().parents[1];O=R/'evidence/performance050';D=R/'releases/preparation-performance-050-20261216-01'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text(encoding='utf-8-sig'))
def put(p,x):p.parent.mkdir(parents=True,exist_ok=True);p.write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
P=R/'build/next/Арт_ПроектОбменаДанными.epf';digest=sha(P)
import re
native=read(O/'native-equivalence.json')
currentModule=R/'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'
testedModule=R/'build/performance050-config/DataProcessors/Арт_Проба050after/Ext/ObjectModule.bsl'
def funcs(p):return {m[1]:m[0] for m in re.finditer(r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)',p.read_text(encoding='utf-8-sig'))}
tested=funcs(testedModule);current=funcs(currentModule)
delta=[n for n in current if tested.get(n)!=current[n]]
assert set(delta)<= {'КонтрольПрогрессаМетаданных','ПроверитьПравилаПроекта','ЗаписатьСнимокФоновойПодготовки'},delta
equivalence=dict(finalModuleSha256=sha(currentModule),measuredModuleSha256=native[1]['sha256'],changedFunctionsAfterMeasurements=delta,reason='Only observation clocks/counters were added. Schema benchmark has no preparationProbe so its early return remains identical. Canonicalization, fragment reading, full integrity and address lookup bodies unchanged. Full loading and 048 tested on pre-clock EPF; final preparation045, loading047 prepare/stop and compilation repeated.')
assert 'END|PASS|schema050' in (O/'schema-runtime.txt').read_text(encoding='utf-8-sig')
regress=max((R/'evidence/preparation045').glob('regress045-*.txt'),key=lambda p:p.stat().st_mtime);assert 'END|PASS|regress045' in regress.read_text(encoding='utf-8-sig')
L=R/'evidence/loading-feedback027-performance050';assert read(L/'independent-verification.json')['passed'];equivalence['pairedTestedEpfSha256']=read(L/'binary.json')['product']
for mode in ('schema048performance','import048performance'):
 t=(L/f'runtime-{mode}.txt').read_text(encoding='utf-8-sig');assert 'END|FAIL' not in t and f'END|PASS|{mode}' in t
assert not D.exists(), 'Never overwrite previous delivery'
D.mkdir();shutil.copy2(P,D/'UDE-Next.epf')
for name in ('PERFORMANCE-050-AUDIT.md','PERFORMANCE-050-REPORT.md','PERFORMANCE-050-USER-CHECK.md','UDE-Next-050-Preparation-Performance-Plan.md'):shutil.copy2(R/'docs'/name,D/name)
V=D/'verification';V.mkdir()
put(V/'equivalence-after-observation.json',equivalence)
for name in ('comparison.json','preparation-comparison.json','changed-files.json','native-equivalence.json','schema-runtime.txt','loading-regression.log','routes048-source.json','routes048-target.json'):shutil.copy2(O/name,V/name)
shutil.copy2(regress,V/regress.name)
for name in ('current045-20261216T123704963.txt','current045-20261216T124049518.txt'):shutil.copy2(R/'evidence/preparation045'/name,V/name)
for p in L.glob('runtime-*.txt'):shutil.copy2(p,V/p.name)
shutil.copy2(L/'independent-verification.json',V/'loading-independent-verification.json')
selected=[]
for mode in ('projection047','prepare047','stop047'):
 matches=[p for p in (R/'evidence/loading047').glob(f'verified-{mode}-*.json') if read(p).get('productSha256')==digest and read(p).get('passed')]
 assert matches,mode
 p=max(matches,key=lambda p:p.stat().st_mtime);x=read(p);shutil.copy2(p,V/p.name);shutil.copy2(Path(x['protocol']),V/Path(x['protocol']).name);selected.append(x)
compileDirs=[p for p in (R/'evidence').glob('stage53-compile-modules-*') if (p/'platform.log').exists() and 'Ошибок не обнаружено' in (p/'platform.log').read_text(encoding='utf-8-sig')]
c=max(compileDirs,key=lambda p:p.stat().st_mtime)
for d in (c,R/'evidence/perf050-final-run-2716dfe34aaa438aad6f785e14e554fb'):
 for name in ('command.json','result.json','platform.log'):
  if (d/name).exists():dest=V/d.name;dest.mkdir(exist_ok=True);shutil.copy2(d/name,dest/name)
roundtrip=max((R/'build/next').glob('roundtrip-*/verification.json'),key=lambda p:p.stat().st_mtime);assert read(roundtrip)['canonicalDumpEqual'];shutil.copy2(roundtrip,V/'roundtrip.json')
summary=dict(status='PRELIMINARY; user acceptance pending; acceptance matrix not fully confirmed',productSha256=digest,exactEpf=dict(build='PASS',preparation045='PASS',loading047=['projection047','prepare047','stop047'],roundtrip='PASS'),nativeEquivalentCore=dict(compilation='PASS: thin client/server/handlers',schemaBench='PASS: 10/500 objects; 3 runs',canonicalEquality='PASS: 5000 objects',snapshotContract='PASS: empty diagnostics and malformed top-level fields'),preObservationEpf=dict(loadingFull='PASS',crossConfiguration048='PASS: different configuration name/release, missing field rejected',equivalence='equivalence-after-observation.json'),notRun=['real BSP background execution','automated window tests (forbidden)','user databases (forbidden)','real preparation performance and acceptance','full monitor failure/reconnect/terminal matrix','separate before/after process memory comparison','actual temporary-storage bytes','measured stop latency during initialization','all remaining acceptance matrix entries not explicitly PASS'],openPerformance=['schemaIntegrity <=3s not reached'],performance=read(O/'comparison.json')['summary'],previousDeliveries='preserved',gitMutations='none')
put(V/'summary.json',summary)
with zipfile.ZipFile(D/'UDE-Next-source.zip','x',zipfile.ZIP_DEFLATED) as z:
 for root in ('src_next','tools','tests'):
  for p in (R/root).rglob('*'):
   if p.is_file() and '__pycache__' not in p.parts:z.write(p,p.relative_to(R))
 for p in (R/'docs').glob('*050*.md'):z.write(p,p.relative_to(R))
put(D/'release.json',dict(front='050',basedOn='current local workspace including navigation049; no checkout',product='UDE-Next.epf',sha256=digest,status=summary['status'],report='PERFORMANCE-050-REPORT.md',verification='verification/summary.json',filesChanged=read(O/'changed-files.json')))
files=sorted(p for p in D.rglob('*') if p.is_file());(D/'SHA256SUMS').write_text(''.join(f'{sha(p)}  {p.relative_to(D).as_posix()}\n' for p in files),encoding='utf-8')
with zipfile.ZipFile(D/'UDE-Next-source.zip') as z:assert z.testzip() is None
for p in files:assert p.exists()
print(D);print(digest)
