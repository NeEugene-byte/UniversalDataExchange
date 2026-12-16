"""Freeze a new delivery after checking exact binaries and source-level scope."""
import hashlib
import json
import re
import shutil
import subprocess
import zipfile
from datetime import datetime
from generate_next import ROOT

OUT=ROOT/'evidence/preparation045'
RELEASE=ROOT/'releases/preparation-045-20261216-01'
PRODUCT=ROOT/'build/next/Арт_ПроектОбменаДанными.epf'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def txt(p): return p.read_text(encoding='utf-8-sig')
def read(p): return json.loads(txt(p))
def rel(p): return p.relative_to(ROOT).as_posix()
def output(p,data):
    p.parent.mkdir(parents=True,exist_ok=True)
    p.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

assert not RELEASE.exists(), 'Never overwrite a delivery'
digest=sha(PRODUCT)
core=ROOT/'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'
assert sha(core)==read(OUT/'measured-build.json')['objectModule']
checks={}; protocols=set()
def passed(name,p,marker,scope='delivered binary'):
    s=txt(p); assert marker in s and 'END|FAIL|' not in s, str(p)
    checks[name]=dict(status='PASS',scope=scope,protocol=rel(p),sha256=sha(p)); protocols.add(p)
def fingerprinted(name,folder,mode,marker):
    fps=[p for p in folder.glob(f'binary-{mode}-*.json') if read(p).get('product')==digest]
    assert fps, f'No exact binary fingerprint {mode}'
    fp=max(fps,key=lambda p:p.stat().st_mtime_ns)
    stamp=fp.stem.removeprefix('binary-'+mode+'-')
    p=folder/f'{mode}-{stamp}.txt'
    passed(name,p,marker); protocols.add(fp)

fingerprinted('045-native',OUT,'regress045','END|PASS|regress045')
fingerprinted('040-matrix',ROOT/'evidence/stage6-7-registrar-feedback040-matrix-01','current040','END|PASS|current040')
passed('server-thin-client-compilation',OUT/'compile-delivery.log','Ошибок не обнаружено','final authored modules and form XML; no forms instantiated')
passed('feedback-regression',OUT/'regression-delivery-final.log','END|PASS|feedback','current compiled test core plus direct delivered product checks')
for name in ('feedback','stage53','destinations'):
    passed(name+'-independent',OUT/f'{name}-independent.log','"passed": true','independent inspection of actual native-generated packets')
passed('loading',OUT/'loading-delivery.log','END|PASS|modes')
passed('registrars',OUT/'registrar-delivery.log','PRODUCT43|PASS')
for name in ('loading','registrars'):
    s=txt(OUT/('loading-delivery.log' if name=='loading' else 'registrar-delivery.log'))
    assert 'FAIL' not in s, f'Inspect {name} failures'
loading_binary=ROOT/'evidence/loading-feedback027-preparation045-final/binary.json'
assert read(loading_binary)['product']==digest
protocols.add(loading_binary)
old=ROOT/'evidence/feedback040/regressions-preparation045-01'
for name,file,marker in [('027','027.log','END|PASS|correction027'),('007','007.log','END|PASS|correction007'),('stage53','stage53-Test.log','END|PASS|stage53'),('destinations','stage53-Destinations.log','END|PASS|destinations')]:
    passed(name,old/file,marker,'same byte-identical object module, earlier measured product binary; not a claim of UI acceptance on delivered binary')
protocols.add(old/'binary.json')
roundtrip_log=txt(OUT/'roundtrip-delivery.log')
match=re.search(r'D:[^\r\n]*[\\/]build[\\/]next[\\/]stage53-roundtrip-[a-f0-9]+',roundtrip_log)
assert match
roundtrip=__import__('pathlib').Path(match[0].strip())/'verification.json'
d=read(roundtrip); assert d['canonicalDumpEqual'] and all(d['authoredModulesPreserved'].values())
checks['roundtrip']=dict(status='PASS',protocol=rel(roundtrip),sha256=sha(roundtrip));protocols.update([roundtrip,OUT/'roundtrip-delivery.log'])
assert read(OUT/'static.json')['passed']
assert all(p['passed'] for p in read(OUT/'powershell-parser.json'))
protocols.update([OUT/'static.json',OUT/'powershell-parser.json',OUT/'measurements.json',OUT/'measured-build.json'])
measure=read(OUT/'measurements.json'); assert measure['builds']['objectModule']==sha(core)
assert 'EQUIVALENCE045|PASS|' in txt(OUT/'regress045.txt')
summary=dict(status='executed non-window checks passed; background blocked; UI acceptance pending',productSha256=digest,objectModuleSha256=sha(core),
             testProcessorSha256=sha(ROOT/'build/next/Арт_ПроектОбменаДаннымиТесты.epf'),baseCommit='c066aa0113036e968468dbee05954f6364b20db0',
             checks=checks,static=read(OUT/'static.json'),background='BLOCKED: direct EPF entry rejected; universal supported adapter unconfirmed',
             windowsTestsRun=False,clientServerTested=False,realZUPTested=False,globalSecurityChanged=False,Test40Run=False,A05Run=False,commitPush=False,stable=False,
             note='Measured and delivered product binaries differ; their object modules match exactly. Earlier native suites are explicitly scoped to that identical module. Final 045 and 040 fingerprints match the delivered EPF.')
output(OUT/'summary.json',summary)

report=ROOT/'docs/PREPARATION-045-REPORT.md'
status='''Автоматические неоконные проверки завершены. Оконная и прикладная приёмка остаётся **NOT RUN**.

| Проверка | Результат и граница |
|---|---|
| Сервер/тонкий клиент | Компиляция окончательных модулей и форм XML: ошибок нет; формы не создавались. |
| 045 | PASS на точной поставляемой EPF: 15 допустимых/7 недопустимых значений в сравнении с исходной EPF, наличие пустых ключей, auto+query с пустой auto-картой, исключение/readd/корни, ранняя редакция, все статические ошибки, остановка, запрет публикации, сохранение диагностики после исключения. |
| Равенство данных | PASS: точные SHA256 XML, идентичности, refs, схема и состав на общих правилах; дополнительная независимая проверка файлов. |
| 040–044 matrix | PASS на точной поставляемой EPF: auto/query ТЧ, ограничения флагов, отборы, зависимости, порча используемых/неиспользуемых фрагментов схемы. UI NOT RUN. |
| 027/007, 5.3 и множественные назначения | PASS на предыдущем бинарном файле с побайтно тем же модулем ядра; отпечатки сохранены отдельно. Это не PASS окончательной формы. |
| Общая регрессия feedback | PASS на актуальной тестовой EPF, включая обновлённые проверки failed-результата и прекращения следующих наборов. Есть прямой вызов продуктовой EPF. |
| Загрузчик | PASS: все восемь неоконных фаз source1/target1/source2/target2/source3/target3/checks/modes и независимый проверяющий инструмент. |
| Регистраторы | PASS: разрешённый перечень Core/Refs и отрицательные пакеты; Test=40 и A05 исключены. |
| Roundtrip | PASS: две выгрузки и обратная сборка, канонические XML и все девять авторских модулей сохранены. Бинарная воспроизводимость не обещается. |
| Структура/генерация | 21 структурная проверка, 17 XML, повторяемая генерация и PowerShell parser: PASS. Это не выполнение UI. |

Машинная сводка с путями и SHA256 протоколов: `verification/summary.json` поставки. SHA256 поставляемой EPF: `'''+digest+'''`.
'''
body=txt(report)
body=re.sub(r'<!-- VERIFICATION_STATUS -->.*?<!-- /VERIFICATION_STATUS -->',status,body,flags=re.S)
report.write_text(body,encoding='utf-8')
RELEASE.mkdir()
shutil.copy2(PRODUCT,RELEASE/'UDE-Next.epf')
for source,target in [('docs/PREPARATION-045-REPORT.md','IMPLEMENTATION-REPORT.md'),('docs/PREPARATION-045-USER-CHECK.md','USER-ACCEPTANCE.md'),('docs/PREPARATION-045-AUDIT.md','AUDIT.md')]:
    shutil.copy2(ROOT/source,RELEASE/target)
verification=RELEASE/'verification'; verification.mkdir()
output(verification/'summary.json',summary);shutil.copy2(OUT/'measurements.json',verification/'measurements.json')
# Preserve the iteration's passed and failed attempts without copying its EPFs or data.
protocols.update(p for p in OUT.iterdir() if p.suffix in ('.txt','.log','.json'))
for p in protocols:
    dest=verification/'protocols'/p.relative_to(ROOT);dest.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,dest)
for args,name in [(['diff','--check'],'git-diff-check.txt'),(['diff','--stat'],'git-diff-stat.txt'),(['status','--short'],'git-status.txt')]:
    r=subprocess.run(['git','-c','core.quotepath=false']+args,cwd=ROOT,capture_output=True)
    (verification/name).write_bytes(r.stdout+r.stderr)
    if args==['diff','--check']: assert r.returncode==0
paths=[]
for name in ('src_next','src','schemas','tools','tests','experiments/config','experiments/config-8.3.27'):
    paths.extend(p for p in (ROOT/name).rglob('*') if p.is_file() and '__pycache__' not in p.parts)
paths += [ROOT/n for n in ('README.md','HANDOFF.md','AGENTS.md','docs/PREPARATION-045-REPORT.md','docs/PREPARATION-045-USER-CHECK.md','docs/PREPARATION-045-AUDIT.md')]
output(verification/'source-sha256.json',{rel(p):sha(p) for p in paths})
with zipfile.ZipFile(RELEASE/'UDE-Next-source.zip','w',zipfile.ZIP_DEFLATED) as z:
    for p in paths:z.write(p,rel(p))
with zipfile.ZipFile(RELEASE/'UDE-Next-source.zip') as z:assert z.testzip() is None
release=dict(name='UDE-Next preparation 045',status='provisional; background blocked; user acceptance pending',artifact='UDE-Next.epf',sha256=digest,
             bytes=PRODUCT.stat().st_size,source='UDE-Next-source.zip',sourceSha256=sha(RELEASE/'UDE-Next-source.zip'),
             baseCommit=summary['baseCommit'],objectModuleSha256=sha(core),platform='8.3.27.2490',oldSettingsMigration=False,
             windowsTestsRun=False,verification='verification/summary.json',createdAt=datetime.now().astimezone().isoformat())
output(RELEASE/'release.json',release)
(RELEASE/'SHA256SUMS.txt').write_text('\n'.join(sha(RELEASE/n)+'  '+n for n in ('UDE-Next.epf','UDE-Next-source.zip','release.json'))+'\n',encoding='utf-8')
(RELEASE/'README.md').write_text('# UDE-Next: подготовка 045\n\nПредварительная поставка; настоящий фон не реализован. Приёмка пользователя pending.\n\n[Отчёт](IMPLEMENTATION-REPORT.md) · [Инструкция](USER-ACCEPTANCE.md) · [Аудит](AUDIT.md) · [Проверки](verification/summary.json) · [SHA256](SHA256SUMS.txt).\n',encoding='utf-8')
assert sha(RELEASE/'UDE-Next.epf')==digest
print(json.dumps(release,ensure_ascii=False))
