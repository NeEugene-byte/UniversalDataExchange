"""Package final 053 only after exact-source and binary gates; preserve old deliveries."""
import csv, hashlib, json, shutil, subprocess, re
from datetime import datetime, timezone
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from generate_next import ROOT, NAME

sha=lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p: (ROOT/p).read_text(encoding='utf-8-sig')
load=lambda p: json.loads(read(p))
release=ROOT/'releases/uuid-timer-053-20261216-01'
assert not release.exists(), 'Never overwrite an existing delivery'
static=load('evidence/uuid-timer053-final/static.json')
reg=load('evidence/uuid-timer053-regress-final02/summary.json')
extra=read('evidence/uuid-timer053-finalcheck02/runtime.txt')
assert static['passed'] and len(reg['checks'])==6 and all(c['status']=='PASS' for c in reg['checks'])
assert 'END|PASS|uuid-timer053' in extra and 'MATCH053-F|PASS|' in extra and 'MATCH053-E|PASS|' in extra
product=ROOT/f'build/next/{NAME}.epf'
assert sha(product)==static['productSha256']==reg['productSha256']==load('evidence/uuid-timer053-transfer-final02/identity.json')['productSha256']
assert load('evidence/uuid-timer053-finalcheck02/identity.json')[1]['coreSha256']==load('evidence/uuid-timer053-final-final02/identity.json')[1]['coreSha256']
plan=ROOT/'docs/UDE_053_UUID_matching_and_background_timer_plan.md'
if not plan.exists():
 shutil.copyfile(Path('C:/Users/jason/Downloads/UDE_053_UUID_matching_and_background_timer_plan.md'),plan)

lab={f'M{i:02}':('PASS','MATCH053 / E2E053: целевой синтетический сценарий') for i in range(1,18)}
lab.update({
 'T03':('PASS','TIME053: фиксация ready в ядре; событие формы не запускалось'),
 'T04':('PASS','TIME053: отдельное начало публикации'),
 'T05':('PASS','TIME053: ненулевая фиксированная итоговая длительность'),
 'T10':('PASS','E2E053: синхронные подготовка/публикация/план/запись окончательной EPF'),
 'T14':('PASS','TIME053: реально сформированный технический отчёт с UTC Z'),
 'M18':('PASS','Текущая регрессия регистратора PRODUCT32: новый UUID и постоянная связь; не заказческая база'),
 'M19':('PASS','E2E053-WRITE: тот же ZIP, повторный план без создания'),
 'M21':('PASS','E2E053: группа и элементы, резервирование ссылок и порядок записи'),
 'M22':('PASS','E2E053-WRITE: подчинённый иерархический справочник, родители и владелец'),
 'M23':('PASS','E2E053-PLAN: карта организации из предыдущего отдельного пакета'),
 'M24':('PASS','MATCH053-G: отсутствующее предопределение не получает разрешения на создание; прежний контракт именования не расширен'),
 'M25':('PASS','MATCH053-E: несовместимый признак группы блокирует UUID'),
 'M26':('PASS','MATCH053-F: неразрешённый ссылочный ключ остаётся waiting'),
 'M27':('PASS','MATCH053-B / E2E053: ручная цель и сохранение карты'),
 'M28':('PASS','CHECKS54 текущей регрессии: сохранённый/изменённый/устаревший план'),
 'M29':('PASS','CHECKS54: rollback/retry/after-commit recovery/no duplicates, лабораторное моделирование'),
 'M30':('PASS','MATCH053: неиерархический справочник'),
 'M31':('PASS','MATCH053-D: UUID-only документа; текущая регрессия регистраторов — запись')})
# Do not infer named runtime cases from an aggregate pass: require their new protocols.
registrar_logs='\n'.join(p.read_text(encoding='utf-8-sig',errors='replace') for p in (ROOT/'evidence').glob('stage6-7-registrar-feedback027-040-uuid053-final02-*/runtime-product-32-*.txt'))
if not registrar_logs or 'PRODUCT32|PASS' not in registrar_logs:
 lab['M18']=('NOT RUN','Отдельный целевой сценарий нового UUID не подтверждён протоколом; механизм сохранён')
rows=[]
for line in plan.read_text(encoding='utf-8-sig').splitlines():
 m=re.match(r'\|\s*([TM]\d{2})\s*\|\s*(.*?)\s*\|',line)
 if m:
  ident,title=m.groups()
  status,note=lab.get(ident,('NOT RUN','Требует отдельной ручной проверки; статический аудит не считается исполнением'))
  rows.append((ident,title,status,'NOT RUN',note))
assert len(rows)==45
matrix='''# Матрица проверок 053

PASS означает выполненный сценарий в указанной лабораторной области. NOT RUN — не выполнен в указанной среде. FAIL — выполнен и не прошёл. Весь столбец реальной ЗУП/формы — NOT RUN. Статический аудит и компиляция не закрывают пользовательскую приёмку.

| ID | Сценарий | Лаборатория | Реальная ЗУП / форма | Основание / граница |
|---|---|---|---|---|
'''
matrix+='\n'.join('| '+' | '.join(row)+' |' for row in rows)+'\n'
matrix+='''
## Общие ворота окончательной версии

| Проверка | Статус | Область |
|---|---|---|
| Воспроизведение двух исходных дефектов | PASS | Точное исходное ядро + исходное преобразование типов, без формы |
| Целевые проверки UUID, времени, группы, ссылочного ключа | PASS | Точное окончательное ядро, нативная тестовая оболочка |
| Парный перенос 36+1 | PASS | Окончательная EPF, два самостоятельных синтетических стенда |
| Компиляция модулей | PASS | ThinClient, Server, HandlersExistence; формы не открывались |
| Roundtrip EPF | PASS | Окончательная EPF, повторная сборка и сравнение выгрузок |
| Штатная повторная генерация | PASS | Производные побайтно воспроизводимы |
| Запросы, единственная выборка и временные таблицы | PASS | Новое выполнение Q01–Q06 |
| Общий контракт перечислений, схема и цикл 052 | PASS | Новое выполнение, включая нативный фон; не адаптер БСП |
| Segmented-3 и паспорт целостности | PASS | Фактическая схема парного переноса; текущие проверки целостности цикла 052 |
| Назначения, matchOnly, карта, ручные цели | PASS | Текущая разрешённая неоконная регрессия |
| Загрузка, независимые РС и наборы регистратора | PASS | Текущая разрешённая неоконная регрессия |
| Неизменность существующих функций защиты | PASS | Текст функций с нормализацией переводов строк; не отдельная runtime-проверка каждого отказа |
| Реальная БСП / управляемые формы / ЗУП | NOT RUN | Ручная приёмка заказчика |
| Клиент-сервер / разные региональные настройки | NOT RUN | Нет соответствующих сеансов |
| A05 и аварийный Test=40 | NOT RUN | Сохранены ограничения проекта |

Предварительные неудачные попытки настройки собственной лаборатории сохранены в протоколах с FAIL. Они не подменяют результаты окончательной версии. Точный итог агрегатов — verification/summary.json; команды, хеши и фактические журналы — verification/protocols.zip.
'''
(ROOT/'docs/UUID-TIMER-053-TEST-MATRIX.md').write_text(matrix,encoding='utf-8')
header='''# Поставка 053 — UUID-only и время операций, 16.12.2026

Готова к пользовательской приёмке отдельная [поставка 053](releases/uuid-timer-053-20261216-01/release.json): [EPF](releases/uuid-timer-053-20261216-01/UDE-Next.epf), [отчёт](docs/UUID-TIMER-053-REPORT.md), [аудит](docs/UUID-TIMER-053-AUDIT.md), [матрица](docs/UUID-TIMER-053-TEST-MATRIX.md), [продолжение переноса](docs/UUID-TIMER-053-USER-CHECK.md).

Исправлены только таймер фоновой подготовки/публикации и контракт UUID-only. После успешного поиска непустого UUID без результата и при полном отсутствии дополнительных ключей возвращается notFound; создание определяет прежний режим записи. Настроенные недостаточные ключи остаются blocked. Финальная EPF прошла синтетический перенос 36 объектов подчинённой иерархии с владельцем из ранее сохранённой карты; повтор того же ZIP не создаёт дубли. Полная реальная приёмка БСП, форм и ЗУП — NOT RUN.

Продолжать с прежним проектом, профилями, ZIP подразделений и картой организаций в Loading. Подготовить новый план; прежний заблокированный план не выполнять. Формат пакетов/карт не менялся, повторная выгрузка для этого исправления не нужна. Конкретный заказческий ZIP здесь не проверен. Миграция старых настроек не вводилась. Этот порядок для 053 имеет приоритет над историческими рекомендациями ниже создавать новый проект.

Основание — фактический чистый локальный HEAD 169cb4e1edc9a5a185b3f6da94c27915571fcc7c. Предыдущие поставки сохранены; checkout/reset/pull/commit/push не выполнялись. Авторские изменения в src_next, производные — generate_next.py. Точные отпечатки, новые протоколы и ограничения находятся в поставке; прежние PASS не заменяют текущую сводку. Неоконные тесты и отдельная компиляция разрешены; реальную базу и глобальную безопасность автоматически не менять.

---

'''
for name in ['README.md','HANDOFF.md']:
 p=ROOT/name
 s=p.read_text(encoding='utf-8-sig')
 assert not s.startswith('# Поставка 053')
 p.write_text(header+s,encoding='utf-8-sig')

release.mkdir(parents=True)
(release/'verification').mkdir()
shutil.copyfile(product,release/'UDE-Next.epf')
for source,target in [
 ('evidence/uuid-timer053-final/static.json','static.json'),
 ('evidence/uuid-timer053-finalcheck02/runtime.txt','native-runtime.txt'),
 ('evidence/uuid-timer053-transfer-final02/runtime-source.txt','transfer-source.txt'),
 ('evidence/uuid-timer053-transfer-final02/runtime-target.txt','transfer-target.txt'),
 ('evidence/uuid-timer053-transfer-final02/identity.json','transfer-identity.json'),
 ('evidence/uuid-timer053-regress-final02/summary.json','regression-summary.json')]:
 shutil.copyfile(ROOT/source,release/'verification'/target)
for p in (ROOT/'docs').glob('UUID-TIMER-053-*.md'): shutil.copyfile(p,release/p.name)
shutil.copyfile(plan,release/plan.name)
(release/'README.md').write_text('''# UniversalDataExchange — поставка 053

Открывайте UDE-Next.epf. Изменены только UUID-only и время операций. Сначала прочитайте UUID-TIMER-053-USER-CHECK.md: используйте прежний проект, пакет подразделений и карту организаций; подготовьте новый план.

Реальные БСП, формы и ЗУП — NOT RUN; приёмка pending. Все выполненные проверки относятся к окончательному ядру/EPF в указанной области. SHA256 — в release.json и SHA256SUMS.txt. Исходники — UDE-Next-053-source.zip; протоколы — verification/protocols.zip. История поставок сохранена.
''',encoding='utf-8')
changed=subprocess.check_output(['git','-c','core.quotepath=false','diff','--name-only'],cwd=ROOT,text=True,encoding='utf-8').splitlines()
added=subprocess.check_output(['git','-c','core.quotepath=false','ls-files','--others','--exclude-standard'],cwd=ROOT,text=True,encoding='utf-8').splitlines()
changes=sorted(set(changed+added))
(release/'CHANGED-FILES.md').write_text('# Изменённые и новые файлы 053\n\n'+ '\n'.join('- `'+p+'`' for p in changes)+'\n\nПроизводные src_next/epf и манифесты обновлены штатным генератором. В build/evidence находятся отдельные результаты проверок; исторические поставки не изменялись.\n',encoding='utf-8')
source_files=[p for d in ['src','src_next','schemas','schemas_next','tools','tests','docs','experiments/config-stage4'] if (ROOT/d).exists() for p in (ROOT/d).rglob('*') if p.is_file() and '__pycache__' not in p.parts]
source_files += [ROOT/n for n in ['README.md','HANDOFF.md','AGENTS.md']]
with ZipFile(release/'UDE-Next-053-source.zip','w',ZIP_DEFLATED) as z:
 for p in sorted(set(source_files)): z.write(p,p.relative_to(ROOT).as_posix())
source_hashes={p.relative_to(ROOT).as_posix():sha(p) for p in sorted(set(source_files))}
(release/'verification/source-sha256.json').write_text(json.dumps(source_hashes,ensure_ascii=False,indent=2),encoding='utf-8')
start=(ROOT/'evidence/uuid-timer053-baseline/workspace-before.zip').stat().st_mtime
evidence_roots=[p for p in (ROOT/'evidence').iterdir() if p.stat().st_mtime>=start or p.name in {'feedback040','feedback027','feedback007','loading047'}]
protocol_files=[]
for path in evidence_roots:
 for p in ([path] if path.is_file() else path.rglob('*')):
  if p.is_file() and p.stat().st_mtime>=start and p.suffix.lower() in {'.txt','.log','.csv','.json','.zip','.xml'}:
   protocol_files.append(p)
with ZipFile(release/'verification/protocols.zip','w',ZIP_DEFLATED) as z:
 for p in sorted(protocol_files): z.write(p,p.relative_to(ROOT).as_posix())
summary=dict(status='PASS_WITH_NOT_RUN',userAcceptance='pending',platform='8.3.27.2490 educational',productSha256=sha(product),static=static,regressions=reg,
 extraNative='evidence/uuid-timer053-finalcheck02/runtime.txt',transfer='evidence/uuid-timer053-transfer-final02',matrix=[dict(zip(['id','scenario','laboratory','realZUP','evidence'],row)) for row in rows],notRun=['real BSP','managed forms runtime','real ZUP','client-server','regional sessions','customer ZIP 13172 bytes','A05','Test=40'])
(release/'verification/summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
files={p.relative_to(release).as_posix():dict(sha256=sha(p),bytes=p.stat().st_size) for p in release.rglob('*') if p.is_file()}
record=dict(delivery='053',baselineCommit='169cb4e1edc9a5a185b3f6da94c27915571fcc7c',createdAt=datetime.now(timezone.utc).isoformat(),status='ready-for-user-acceptance',productSha256=sha(product),files=files)
(release/'release.json').write_text(json.dumps(record,ensure_ascii=False,indent=2),encoding='utf-8')
(release/'SHA256SUMS.txt').write_text('\n'.join(sha(p)+'  '+p.relative_to(release).as_posix() for p in sorted(release.rglob('*')) if p.is_file() and p.name!='SHA256SUMS.txt')+'\n',encoding='utf-8')
for name in ['UDE-Next-053-source.zip','verification/protocols.zip']:
 with ZipFile(release/name) as z: assert z.testzip() is None
assert sha(release/'UDE-Next.epf')==sha(product)
print(release)
print(sha(product))
