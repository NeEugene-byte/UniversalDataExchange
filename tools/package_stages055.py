"""Package exact tested 055 binary without replacing historical deliveries."""
import hashlib
import json
import re
import shutil
import subprocess
from datetime import datetime
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from generate_next import ROOT, NAME

sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
load = lambda p: json.loads((ROOT / p).read_text(encoding='utf-8-sig'))
read = lambda p: (ROOT / p).read_text(encoding='utf-8-sig')
write = lambda p, t: p.write_text(t, encoding='utf-8')
product = ROOT / f'build/next/{NAME}.epf'
static = load('evidence/stages055-static.json')
reg = load('evidence/improvement054-regress-ude055-final05/summary.json')
pair = load('evidence/exchange055-finalflags06/binary.json')
native = load('evidence/stages055-finalnativeflags04/identity.json')
guard = load('evidence/stages055-compound-guard-refresource05/identity.json')
assert static['passed'] and static['productSha256'] == sha(product) == reg['productSha256'] == pair['sha256']
assert native['coreSha256'] == guard['coreSha256'] == static['coreSha256']
assert len(reg['checks']) == 7 and all(c['status'] == 'PASS' for c in reg['checks']) and reg.get('finished')
assert 'END|PASS|stages055' in read('evidence/stages055-finalnativeflags04/runtime.txt')
assert 'RN-GUARD|PASS|' in read('evidence/stages055-compound-guard-refresource05/runtime.txt')
modes = ['init','source','load','sourceauto','loadauto','recovery','loss','negative','sourcequery','loadquery','sourcevirtual','loadvirtual','sourceextra','extra','sourceextraempty','extraempty','badempty','sourcemissing','missing','sourceexcluded','excluded','sourceempty','empty']
for mode in modes:
    t = read(f'evidence/exchange055-finalflags06/runtime-{mode}.txt')
    assert f'END|PASS|{mode}' in t and 'END|FAIL|' not in t, mode
head = subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip()
assert head == '0d951ec5e20607b9c9e8f93978f208d6972f7334'
subprocess.run(['git', 'diff', '--check'], cwd=ROOT, check=True)
assert not subprocess.check_output(['git','diff','--name-only','--diff-filter=D'],cwd=ROOT).strip()
release = ROOT / f'releases/stages7-9-055-{datetime.now():%Y%m%d}-01'
assert not release.exists(), 'Do not replace an existing release'

N='evidence/stages055-finalnativeflags04/runtime.txt'
E='evidence/exchange055-finalflags06/'
R='evidence/improvement054-regress-ude055-final05/'
matrix=[]
def item(id,status,scope,proof): matrix.append(dict(id=id,status=status,scope=scope,evidence=proof))
item('R7-01','PASS','Полный месячный ключ, create/upsert, пустой вход, сохранение соседей; неполный ключ, неверный период и флаг загрузки запрещены',N+'; '+R+'historical-non-window.log')
item('R7-02','PASS','Две разные исходные ссылки разрешены в одну целевую: коллизия полного ключа блокируется до записи; месячный дубль также запрещён',R+'historical-non-window.log; '+N)
item('R7-03','PASS','РН/РС замена/очистка/исключение и сохранность соседей, свежие группы Core/References',R+'historical-non-window.log')
item('R7-04','PASS','Составное измерение с числовыми ресурсами: actual EPF №27/28/29/35 и native разделяющие опыты',R+'historical-non-window.log; evidence/ude055-rn-test*.log; docs/STAGES7-9-055-EXPERIMENTS.md')
item('R7-04/unsafe','BLOCKED','Нечисловые ресурсы РН; guard до записи подтверждён actual metadata, фатальная native причина сохранена','evidence/stages055-compound-guard-refresource05/runtime.txt')
item('C8-01','PASS','auto/query ПВХ, разные UUID, существующая карта; версии ПВХ не меняются',E+'runtime-loadquery.txt; '+E+'runtime-load.txt')
item('C8-02','PASS','Реальная локальная СвязьПоТипу, строгий тип и длина, несовместимость, перенос действительного значения',N+'; '+E+'runtime-load.txt; '+E+'runtime-negative.txt')
item('C8-02/complex','BLOCKED','Сложные пути СвязьПоТипу; нет доказанного универсального разрешения','src_next/modules/ДинамическиеТипыХарактеристик.bsl')
item('C8-02/all-containers','NOT RUN','Отдельная полная матрица динамических значений/ссылок во всех ТЧ и независимых РС','docs/STAGES7-9-055-USER-CHECK.md')
item('C8-03','PASS','Запрещённые режимы и forged action — native; сервер/UI API компиляция; ноль записей структуры',N+'; '+R+'compile.log')
item('C8-03/window','NOT RUN','Фактические оконные команды','docs/STAGES7-9-055-USER-CHECK.md')
item('A9-01','PASS','auto/query matchOnly счетов, разные UUID, версии неизменны; запреты режимов',E+'runtime-loadquery.txt; '+N)
item('A9-01/predefined','NOT RUN','Отдельный сквозной предопределённый счёт; общий механизм предопределённых регрессируется',R+'native054.log')
item('A9-02','PASS','Неиспользуемый 99 не мешает; необходимый 99 отсутствует — весь план отклонён, счётчики записи неизменны',E+'runtime-missing.txt')
item('A9-03','PASS','Обратные позиции видов, две стороны и одиночный режим, значения по виду',E+'runtime-load.txt; '+E+'runtime-loadauto.txt')
item('A9-04','PASS','Потеря скалярной аналитики только после подтверждения; отмена и повторная ревизия',E+'runtime-loss.txt')
item('A9-04/reference-loss','BLOCKED','Автоматическое отсечение зависимостей удаляемого ссылочного значения не реализовано','src_next/modules/РегистрыБухгалтерииОбмена.bsl; docs/STAGES7-9-055-ARCHITECTURE.md')
item('A9-05','PASS','Дополнительный вид: явное значение/допустимая пустота; составная неоднозначная пустота блокируется',E+'runtime-extra.txt; '+E+'runtime-extraempty.txt; '+E+'runtime-badempty.txt')
item('A9-06','PASS','Подтверждение/отмена/без лишней ревизии; старый сохранённый план после отмены отклонён; новое различие требует согласия; fingerprint пары/квалификаторов',E+'runtime-loss.txt; '+E+'runtime-badempty.txt; '+N)
item('A9-06/window-pair-change','NOT RUN','Ручная смена пары в окне и повторное открытие формы','docs/STAGES7-9-055-USER-CHECK.md')
item('A9-07','PASS','Несовместимые квалификаторы блокируют при matched identity; native вид счёта/забалансовость блокируются',E+'runtime-negative.txt; '+N)
item('A9-08','PASS','Одинаковые признаки: точный перенос количества, валютной суммы и валюты в обоих режимах/query/auto',E+'runtime-load.txt; '+E+'runtime-loadauto.txt')
item('A9-08/structural-change','BLOCKED','Различия количественных/валютных/неизвестных признаков без доказанного безопасного преобразования','src_next/modules/СовместимостьСчетовОбмена.bsl')
item('B9-01','PASS','Корреспондирующий РБ, Дт/Кт и независимые аналитики, фактическое перечитывание',E+'runtime-load.txt; '+E+'runtime-loadauto.txt')
item('B9-02','PASS','Некорреспондирующий РБ, счёт/вид движения/аналитики, фактическое перечитывание',E+'runtime-load.txt; '+E+'runtime-loadauto.txt')
item('B9-01/02-all-value-types','NOT RUN','Отдельная полная сквозная матрица типов значений субконто, включая ссылочные значения аналитик; основные paired-аналитики строковые, валюта проверена как отдельная ссылка','docs/STAGES7-9-055-USER-CHECK.md')
item('B9-03','NOT RUN','Отдельный runtime-пакет с несовпадающей корреспонденцией; отказ реализован статически/при подготовке','src_next/modules/РегистрыБухгалтерииОбмена.bsl; src_next/modules/АвтоматическиеРегистрыБухгалтерии.bsl')
item('B9-04','PASS','Полная замена, пустая очистка, исключение, соседний регистратор и ТЧ сохранены',E+'runtime-excluded.txt; '+E+'runtime-empty.txt; '+E+'runtime-load.txt')
item('B9-04/concurrent-conflict','NOT RUN','Специальный конкурентный конфликт РБ; общий контракт конфликтов проверяется исторической регрессией',R+'historical-non-window.log')
item('B9-05','PASS','Реальный и виртуальный matchOnly-регистраторы (разные документы), движения записаны, документ не изменён',E+'runtime-loadvirtual.txt; '+E+'runtime-load.txt')
item('B9-06','PASS','during/beforeCommit/afterCommit: rollback/resume, нативные счётчики BeforeWrite, нет повторной записи',E+'runtime-recovery.txt')
item('B9-06/manual-stop','NOT RUN','Отдельная пользовательская остановка новой бухгалтерской загрузки','docs/STAGES7-9-055-USER-CHECK.md')
item('B9-07','PASS','Временная таблица + одна выборка, параметры, явная дополнительная аналитика, разные стороны',E+'runtime-source.txt; '+E+'runtime-extra.txt')
for id,scope,proof in [('REG-01','Все семь разрешённых групп текущей EPF',R+'summary.json'),('REG-02','Пакет/hash/карта/план/журнал и отрицательные входы',R+'historical-non-window.log'),('REG-03','UUID, Enum, предопределённые, прежние ручные решения без окон',R+'uuid-timer.log; '+R+'native054.log'),('REG-04','Фоновая схема, время/метрики, повтор 36 единиц',R+'native054.log; '+R+'uuid-timer.log'),('REG-05','Генерация/compile/roundtrip',R+'compile.log; '+R+'roundtrip.log; evidence/stages055-static.json')]: item(id,'PASS',scope,proof)
item('A05','BLOCKED','Историческая двухсеансовая гонка, не запускалась','docs/STAGES7-9-055-USER-CHECK.md')
for id,scope in [('ACCEPT-BP','Реальная БП и штатные бухгалтерские итоги'),('ACCEPT-ZUP','Реальная ЗУП и прикладной расчёт'),('ACCEPT-BSP','Установленная БСП и реальное фоновое задание'),('ACCEPT-CLIENT-SERVER','Клиент-серверная база'),('ACCEPT-WINDOW','Управляемые формы/ручное сопоставление/команды подтверждения'),('ACCEPT-MULTI','Многосеансовая пользовательская среда')]: item(id,'NOT RUN',scope,'docs/STAGES7-9-055-USER-CHECK.md')

validation = f'''Итоговая EPF SHA256: `{sha(product)}`. Нормализованное сгенерированное ядро UTF-8 SHA256: `{static['coreSha256']}`. Окончательный двухбазовый case `finalflags06`: все {len(modes)} запуска PASS, включая query с временной таблицей, auto, query ПВХ/счетов, виртуальный документ, восстановление, разрешённые потери, дополнительные аналитики, запрет неоднозначной пустоты/отсутствующего счёта, исключение и полную очистку. Все семь групп `ude055-final05`: PASS; самостоятельная компиляция и roundtrip окончательной EPF включены. Нативный case `finalnativeflags04` и guard `compound-guard-refresource05`: PASS, отпечаток ядра совпадает с текущим. Штатная сборка — `evidence/ude055-build15.log`. Статическая воспроизводимость, экспортность API форм, неизменность канонизации и отсутствие удалений — PASS.

Оконные тесты, Test=40 и A05 не запускались. Испытания — учебная 8.3.27.2490 и собственные файловые базы. Реальная приёмка НЕ выполнена.'''
table = '| ID | Статус | Вход / ожидаемое и фактическое поведение | Протокол |\n|---|---|---|---|\n' + '\n'.join(f"| {r['id']} | {r['status']} | {r['scope']} | `{r['evidence']}` |" for r in matrix)
report=ROOT/'docs/STAGES7-9-055-REPORT.md'
t=report.read_text(encoding='utf-8-sig')
assert '@@FINAL_VALIDATION@@' in t and '@@TEST_MATRIX@@' in t and '@@DELIVERY@@' in t
write(report,t.replace('@@FINAL_VALIDATION@@',validation).replace('@@TEST_MATRIX@@',table).replace('@@DELIVERY@@',f'Поставка: `{release.relative_to(ROOT).as_posix()}`. EPF — `UDE-Next.epf`; исходники — `UDE-Next-055-source.zip`; протоколы — `verification/protocols.zip`; конфигурации опытов — `verification/lab-configs.zip`; матрица — `verification/test-matrix.json`; контрольные суммы — `SHA256SUMS.txt`. Предыдущие поставки сохранены.'))
readme=ROOT/'README.md'
t=readme.read_text(encoding='utf-8-sig'); lines=t.splitlines(keepends=True)
lines.insert(2,f"[Итоговая EPF 055]({release.relative_to(ROOT).as_posix()}/UDE-Next.epf) · [SHA256 и состав]({release.relative_to(ROOT).as_posix()}/release.json).\n\n")
write(readme,''.join(lines))
handoff=ROOT/'HANDOFF.md'
write(handoff,'# Передача 055 — этапы 7–9\n\nТекущая поставка: '+release.relative_to(ROOT).as_posix()+'. Начать с docs/STAGES7-9-055-REPORT.md, ARCHITECTURE, CHECKPOINTS и USER-CHECK. ПВХ/счета только matchOnly; РБ обоих режимов реализованы с точечными ограничениями матрицы. Полный V1 и реальная приёмка не завершены. История ниже сохранена.\n\n---\n\n'+handoff.read_text(encoding='utf-8-sig'))
checkpoint=ROOT/'docs/STAGES7-9-055-CHECKPOINTS.md'
with checkpoint.open('a',encoding='utf-8') as f:
    f.write('\n## Итог G0–G7\n\n'+validation+'\n\nG0 PASS; G1 PASS в проверенных маршрутах (нечисловой ресурс BLOCKED); G2/G3 реализованы с точечными BLOCKED/NOT RUN матрицы; G4/G5 запись обоих режимов PASS; G6 проверенные сквозные маршруты PASS, ручная оконная часть NOT RUN; G7 упаковка после всех обязательных доступных проверок. См. REPORT для каждого ID, без заявления полного V1.\n')

release.mkdir(parents=True)
v=release/'verification';v.mkdir()
shutil.copyfile(product,release/'UDE-Next.epf')
for p in (ROOT/'docs').glob('STAGES7-9-055-*.md'): shutil.copyfile(p,release/p.name)
shutil.copyfile(ROOT/'docs/UDE_055_autonomous_stages_7_9_plan.md',release/'UDE_055_autonomous_stages_7_9_plan.md')
write(release/'README.md','''# UniversalDataExchange — 055

Откройте UDE-Next.epf. Сначала STAGES7-9-055-REPORT.md и STAGES7-9-055-USER-CHECK.md. ПВХ и счета только matchOnly. Проверяйте на копиях баз; реальная приёмка NOT RUN. Структурные преобразования, сложные динамические связи и автоматическая потеря ссылочных зависимостей имеют блокировки. История сохранена, миграции настроек нет. Полный V1 не завершён.

SHA256SUMS.txt — контрольные суммы. verification/summary.json — область доказательств, test-matrix.json — полная матрица, protocols.zip — протоколы текущих и промежуточных опытов, lab-configs.zip — собственные конфигурации. UDE-Next-055-source.zip — воспроизводимые исходники.
''')
git=lambda args:subprocess.check_output(['git','-c','core.quotepath=false']+args,cwd=ROOT,text=True,encoding='utf-8').splitlines()
changes=sorted(set(git(['diff','--name-only'])+git(['ls-files','--others','--exclude-standard'])))
changes=[p for p in changes if not p.startswith(('releases/','build/','evidence/','experiments/lab-')) and '__pycache__' not in p]
write(release/'CHANGED-FILES.md','# Изменения 055\n\n'+'\n'.join('- `'+p+'`' for p in changes)+'\n')
write(release/'source-files.json',json.dumps({p:{'sha256':sha(ROOT/p),'bytes':(ROOT/p).stat().st_size} for p in changes if (ROOT/p).is_file()},ensure_ascii=False,indent=2))
source=[]
for d in ['src','src_next','schemas','schemas_next','tools','tests','docs','experiments/config-stage4']:
    source += [p for p in (ROOT/d).rglob('*') if p.is_file() and '__pycache__' not in p.parts]
source += [ROOT/n for n in ['README.md','HANDOFF.md','AGENTS.md','.gitattributes','.gitignore'] if (ROOT/n).is_file()]
def archive(path, files):
    with ZipFile(path,'w',ZIP_DEFLATED) as z:
        for p in sorted(set(files)): z.write(p,p.relative_to(ROOT).as_posix())
    with ZipFile(path) as z: assert z.testzip() is None
archive(release/'UDE-Next-055-source.zip',source)
write(v/'source-sha256.json',json.dumps({p.relative_to(ROOT).as_posix():sha(p) for p in sorted(set(source))},ensure_ascii=False,indent=2))
author_files={p.relative_to(ROOT).as_posix():sha(p) for d in ['src_next/core','src_next/modules','src_next/forms'] for p in (ROOT/d).glob('*.bsl')}
author_hash=hashlib.sha256(json.dumps(author_files,ensure_ascii=False,sort_keys=True,separators=(',',':')).encode('utf-8')).hexdigest()
write(v/'author-core-sha256.json',json.dumps(dict(algorithm='SHA256 of UTF-8 compact JSON path->raw-file-SHA256, sorted keys, ensure_ascii=False',sha256=author_hash,files=author_files),ensure_ascii=False,indent=2))
protocols=[]
for p in (ROOT/'evidence').iterdir():
    if '055' in p.name:
        protocols += list(x for x in p.rglob('*') if x.is_file()) if p.is_dir() else [p]
protocols += [ROOT/'evidence/stages055-static.json']
# Include exact platform-run directories referenced by named logs (some historical labels omit case).
for p in list(protocols):
    if p.suffix.lower() not in ['.log','.txt']: continue
    try: content=p.read_text(encoding='utf-8-sig')
    except UnicodeError: continue
    for m in re.finditer(r'evidence=([^\r\n]+)',content):
        q=Path(m[1].strip())
        if q.is_dir() and q.resolve().is_relative_to((ROOT/'evidence').resolve()): protocols.extend(x for x in q.rglob('*') if x.is_file())
archive(v/'protocols.zip',protocols)
configs=[]
for p in (ROOT/'build').glob('stages055-*'):
    if p.is_dir(): configs.extend(x for x in p.rglob('*') if x.is_file())
archive(v/'lab-configs.zip',configs)
write(v/'test-matrix.json',json.dumps(matrix,ensure_ascii=False,indent=2))
summary=dict(delivery='055',head=head,workspace='modified; no commit/checkout/reset/pull/push; no deletion',platform='8.3.27.2490 educational, own file databases',productSha256=sha(product),coreSha256=static['coreSha256'],authorCoreSha256=author_hash,baselineProductSha256='7b7c8abc292bc4ccbdeea4781d88238e80267a3ec4d1b56ef694d69a1c352a6a',regression=reg,paired=dict(case='finalflags06',sha256=pair['sha256'],modes={m:'PASS' for m in modes}),native=dict(case='finalnativeflags04',scope='exact normalized generated core',sha256=native['coreSha256'],status='PASS'),static=static,matrix=matrix,formsOpened=False,fullV1Complete=False,userAcceptance='NOT RUN',previousFailures='Preserved in protocols.zip; see experiments report')
write(v/'summary.json',json.dumps(summary,ensure_ascii=False,indent=2))
write(v/'workspace-status.txt','\n'.join(git(['status','--short']))+'\n')
write(release/'release.json',json.dumps(dict(delivery='055',created=datetime.now().astimezone().isoformat(),head=head,epf='UDE-Next.epf',sha256=sha(product),coreSha256=static['coreSha256'],authorCoreSha256=author_hash,verification='verification/summary.json',fullV1Complete=False,userAcceptance='NOT RUN'),ensure_ascii=False,indent=2))
write(release/'SHA256SUMS.txt','\n'.join(sha(p)+'  '+p.relative_to(release).as_posix() for p in sorted(release.rglob('*')) if p.is_file() and p.name!='SHA256SUMS.txt')+'\n')
assert sha(release/'UDE-Next.epf')==pair['sha256']
print(json.dumps(dict(path=str(release),epfSha256=sha(product),matrixRows=len(matrix),protocolFiles=len(set(protocols))),ensure_ascii=False))
