"""Freeze a provisional delivery; distinguish native core evidence from BSP acceptance."""
import hashlib,json,re,shutil,subprocess,zipfile
from datetime import datetime
from pathlib import Path
R=Path(__file__).resolve().parents[1];O=R/'evidence/background046';D=R/'releases/background-046-20261216-01'
P=R/'build/next/Арт_ПроектОбменаДанными.epf';C=R/'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'
suite=R/'evidence/feedback040/regressions-background046-final-01'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def txt(p):return p.read_text(encoding='utf-8-sig')
def obj(p):return json.loads(txt(p))
def rel(p):return p.relative_to(R).as_posix()
def put(p,x):p.parent.mkdir(parents=True,exist_ok=True);p.write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
assert not D.exists(),'Never overwrite a delivery'
assert obj(suite/'result.json')['status']=='PASS'
assert obj(O/'static.json')['passed'] and obj(O/'background-source-gates.json')['passed']
assert 'Ошибок не обнаружено' in txt(O/'final-compile.log')
assert 'END|PASS|regress046' in txt(O/'regress046.txt') and 'END|FAIL' not in txt(O/'regress046.txt')
assert obj(O/'final-binary.json')['product']==sha(P)
assert obj(O/'final-binary.json')['objectModule']==sha(C)
assert 'END|PASS|regress045' in txt(O/'final-regress045.txt')
assert obj(O/'final-roundtrip.json')['canonicalDumpEqual']
assert all(obj(O/'final-roundtrip.json')['authoredModulesPreserved'].values())
runtime_roundtrip=re.search(r'D:[^\r\n]*[\\/]build[\\/]next[\\/]stage53-roundtrip-[a-f0-9]+',txt(suite/'stage53-Roundtrip.log'))
assert runtime_roundtrip
verified_core=Path(runtime_roundtrip[0].strip())/'first/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'
assert sha(verified_core)==sha(C),'Earlier runtime binary must have exactly the delivered object module'
bench=obj(O/'benchmark/measurements.json');assert obj(O/'benchmark/binary.json')['current']==sha(P)
D.mkdir(parents=True);V=D/'verification';V.mkdir()
shutil.copy2(P,D/'UDE-Next.epf')
docmap={'BACKGROUND-046-REPORT.md':'IMPLEMENTATION-REPORT.md','BACKGROUND-046-USER-CHECK.md':'USER-ACCEPTANCE.md','BACKGROUND-046-AUDIT.md':'AUDIT.md',
 'PREPARATION-045-REPORT.md':'HISTORY-045-REPORT.md','PREPARATION-045-USER-CHECK.md':'HISTORY-045-USER-CHECK.md','PREPARATION-045-AUDIT.md':'HISTORY-045-AUDIT.md'}
for src,dst in docmap.items():
 text=txt(R/'docs'/src)
 for old,new in docmap.items():text=text.replace(']('+old+')',']('+new+')')
 (D/dst).write_text(text,encoding='utf-8-sig')
for p in O.iterdir():
 if p.is_file() and p.suffix in ('.json','.log','.txt'):shutil.copy2(p,V/p.name)
for p in (O/'benchmark').iterdir():
 if p.is_file() and p.suffix in ('.json','.txt','.log'):
  (V/'benchmark').mkdir(exist_ok=True);shutil.copy2(p,V/'benchmark'/p.name)
for p in suite.iterdir():
 if p.is_file() and p.suffix in ('.json','.log'):
  (V/'runtime-core-suite').mkdir(exist_ok=True);shutil.copy2(p,V/'runtime-core-suite'/p.name)
shutil.copy2(verified_core,V/'runtime-verified-object-module.bsl')
for name in ('stage53-background046-load-x64-*','stage53-background046-load-editable-*','stage53-background046-load-teaching-long-*'):
 for folder in (R/'evidence').glob(name):
  dest=V/'bsp-lab-attempts'/folder.name;dest.mkdir(parents=True)
  for fn in ('command.json','result.json','platform.log','stop-reason.json'):
   p=folder/fn
   if p.exists():shutil.copy2(p,dest/fn)
summary=dict(status='AUTOMATED_CHECKS_PASS; REAL_BSP_AND_USER_ACCEPTANCE_PENDING',
 deliveredBinary=sha(P),objectModuleSha256=sha(C),
 runtimeCoreSuite=dict(status='PASS',testedBinary=obj(suite/'binary.json')['product'],byteIdenticalObjectModule=True,
  note='Runtime evidence applies to the identical object module. Final form has separate compilation and exact EPF roundtrip; no forms instantiated.'),
 native046='PASS: optional BSP, actual-background guard, shared reserve, rules lock, long-operation mutex, expired/stale ownership, stop, owned cleanup, ready-data retention',
 native045='PASS on delivered binary',compilation='PASS: server and thin client; final authored modules',roundtrip='PASS on delivered EPF',
 sourceGates=sum(len(obj(O/f)['checks']) for f in ('static.json','background-source-gates.json')),
 realBsp='NOT_RUN: user will test on licensed workstation; local x64 launch failed for missing license',
 clientServerRuntime='NOT_RUN',managedForms='NOT_RUN',excluded=['Test=40 crash reproduction','A05'],benchmark=bench,
 benchmarkOtherPlatformProcessesAtStart=obj(O/'benchmark/binary.json')['otherPlatformProcessesAtStart'])
put(V/'summary.json',summary)
paths=[]
for name in ('src_next','src','schemas','tools','tests','experiments/config','experiments/config-8.3.27','docs'):
 paths.extend(p for p in (R/name).rglob('*') if p.is_file() and '__pycache__' not in p.parts)
paths += [R/n for n in ('README.md','HANDOFF.md','AGENTS.md')]
assert all(not any(x in p.parts for x in ('reference','build','evidence')) and not p.name.endswith('.1CD') for p in paths)
put(V/'source-sha256.json',{rel(p):sha(p) for p in paths})
with zipfile.ZipFile(D/'UDE-Next-source.zip','w',zipfile.ZIP_DEFLATED) as z:
 for p in paths:z.write(p,rel(p))
with zipfile.ZipFile(D/'UDE-Next-source.zip') as z:assert z.testzip() is None
release=dict(name='UDE-Next background 046',status='TEST_DELIVERY; REAL_BSP_AND_USER_ACCEPTANCE_PENDING',artifact='UDE-Next.epf',sha256=sha(P),bytes=P.stat().st_size,
 source='UDE-Next-source.zip',sourceSha256=sha(D/'UDE-Next-source.zip'),objectModuleSha256=sha(C),
 baseCommit='c066aa0113036e968468dbee05954f6364b20db0',bspSourceVersion='3.1.12.381',platformTested='8.3.27.2490 teaching; synthetic only',
 requiresExtension=False,requiresEpfRegistration=False,bspOptionalForSync=True,realBspRuntimeTested=False,clientServerRuntimeTested=False,managedFormsTested=False,
 verification='verification/summary.json',createdAt=datetime.now().astimezone().isoformat())
put(D/'release.json',release)
(D/'SHA256SUMS.txt').write_text('\n'.join(sha(D/n)+'  '+n for n in ('UDE-Next.epf','UDE-Next-source.zip','release.json'))+'\n',encoding='utf-8')
(D/'README.md').write_text('# UDE-Next: фон через БСП, 046\n\nТестовая поставка. Реальный фон и клиент-серверный режим требуют приёмки на лицензированном стенде пользователя.\n\n[Инструкция](USER-ACCEPTANCE.md) · [Отчёт](IMPLEMENTATION-REPORT.md) · [Аудит](AUDIT.md) · [Проверки](verification/summary.json) · [SHA256](SHA256SUMS.txt).\n',encoding='utf-8')
assert sha(D/'UDE-Next.epf')==release['sha256']
r=subprocess.run(['git','diff','--check'],cwd=R,capture_output=True);assert r.returncode==0,r.stderr
print(json.dumps(release,ensure_ascii=False))
