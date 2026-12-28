"""Package exact freshly tested 056; refuse incomplete evidence or an existing delivery."""
import hashlib,json,re,shutil,subprocess
from datetime import datetime
from pathlib import Path
from zipfile import ZipFile,ZIP_DEFLATED
from generate_next import ROOT,NAME
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
load=lambda p:json.loads((ROOT/p).read_text(encoding='utf-8-sig'))
read=lambda p:(ROOT/p).read_text(encoding='utf-8-sig')
dump=lambda p,v:p.write_text(json.dumps(v,ensure_ascii=False,indent=2),encoding='utf-8')
product=ROOT/f'build/next/{NAME}.epf'; binary=sha(product)
F='evidence/completion056-final-final01/'
R='evidence/improvement054-regress-ude056-final01/'
H='evidence/feedback040/regressions-improvement054-ude056-final01/'
O='evidence/exchange055-ude056-finalflags-final01/'
E='evidence/exchange056-ude056-finalflags-predef01/'
N0='evidence/stages055-ude056-oldnativeflags-final01/'
N1='evidence/stages055-ude056-newnativeflags-predef-final01/'
G='evidence/stages055-ude056-compound-guard-refresource-final01/'
static=load('evidence/completion056-static.json'); final=load(F+'summary.json'); reg=load(R+'summary.json')
assert static['passed'] and static['productSha256']==final['productSha256']==reg['productSha256']==binary
assert len(final['checks'])==5 and final.get('finished') and all(x['status']=='PASS' for x in final['checks'])
assert len(reg['checks'])==7 and reg.get('finished') and all(x['status']=='PASS' for x in reg['checks'])
assert load(H+'binary.json')['product']==binary and load(H+'result.json')['status']=='PASS'
for n in [N0,N1,G]:
    assert load(n+'identity.json')['coreSha256']==static['coreSha256']
    assert 'END|PASS|stages055' in read(n+'runtime.txt') and 'END|FAIL|' not in read(n+'runtime.txt')
assert 'RN-GUARD|PASS|' in read(G+'runtime.txt')
oldmodes='init source load sourceauto loadauto recovery loss negative sourcequery loadquery sourcevirtual loadvirtual sourceextra extra sourceextraempty extraempty badempty sourcemissing missing sourceexcluded excluded sourceempty empty'.split()
scenarios='flagsloss flagsshared flagsadd refloss refshared dynamic typenumber typeboolean typedate typeref typeenum typeemptyref'.split()
newmodes=['init','source','load']+[f'{p}-{s}' for s in scenarios for p in ['prep','source','target']]+['target-stop','target-negative','target-conflict','source-predefined','target-predefined','prep-refpair','source-refpair','target-refpair','prep-dynamicref','source-dynamicref','target-dynamicref','prep-inactive','source-inactive','target-inactive']
for folder,modes in [(O,oldmodes),(E,newmodes)]:
    assert load(folder+'binary.json')['sha256']==binary
    for mode in modes:
        t=read(folder+f'runtime-{mode}.txt')
        assert f'END|PASS|{mode}' in t and 'END|FAIL|' not in t,(folder,mode)
# Native predefined lookup actually occurred before later saved-map reuse.
pre=load(E+'predefined-source.json')['uuid']
assert any(op.get('source',{}).get('uuid')==pre and op.get('matchMethod')=='predefined' for op in load(E+'plan-load.json')['operations'])
head=subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip()
assert head=='9285a9beb64132ed8499051033a423b6f65bd5c7'
subprocess.run(['git','diff','--check'],cwd=ROOT,check=True)
assert not subprocess.check_output(['git','diff','--name-only','--diff-filter=D'],cwd=ROOT).strip()
release=ROOT/'releases/stages7-9-056-20261226-01'
assert not release.exists(),'Never replace an existing release'
matrix=[]
def item(id,status,scope,proof,level='actual EPF'):
    matrix.append(dict(id=id,status=status,scope=scope,evidence=proof,level=level,productSha256=binary if level=='actual EPF' else None,coreSha256=static['coreSha256'] if level=='generated core' else None))
item('R7-01','PASS','Месячный полный ключ, upsert, пустой вход, сохранение соседей, неверный период/неполный ключ запрещены',[N0+'runtime.txt',R+'historical-non-window.log'],'generated core')
item('R7-02','PASS','Коллизия полного целевого ключа после разрешения разных ссылок блокируется',[N0+'runtime.txt',R+'historical-non-window.log'],'generated core')
item('R7-03','PASS','РН/РС: полная замена, очистка, исключение, сохранность соседей',[R+'historical-non-window.log'])
item('R7-04','PASS','Составное измерение с числовыми ресурсами: свежий регресс реальной EPF',[R+'historical-non-window.log'])
item('R7-04/non-numeric-resource','BLOCKED','Сохранённая согласованная защита нечисловых ресурсов; ранний guard доказан, опасная native запись не вызывается',[G+'runtime.txt'],'generated core')
item('C8-01','PASS','ПВХ auto/query matchOnly и карта с разными UUID, ноль записей структуры',[O+'runtime-load.txt',O+'runtime-loadquery.txt'])
item('C8-02','PASS','Динамические строковые/ссылочные значения шапки, ТЧ local/header, независимого РС и счёта; типы/квалификаторы проверяются',[E+'runtime-target-dynamic.txt',E+'runtime-target-dynamicref.txt',N1+'runtime.txt'])
item('C8-02/invalid-path','BLOCKED','Произвольные недоказанные пути/неразрешённая характеристика не интерпретируются по предположению',[N0+'runtime.txt',N1+'runtime.txt'],'generated core')
item('C8-03','PASS','Запрещённые режимы и forged action ПВХ/счетов отвергаются сервером и исполнителем',[N0+'runtime.txt',R+'compile.log'],'generated core')
item('A9-01','PASS','Счета auto/query, нативный предопределённый по имени, разные UUID, ссылка назначена без записи счетов',[O+'runtime-loadquery.txt',E+'plan-load.json',E+'runtime-target-predefined.txt'])
item('A9-02','PASS','Неиспользуемый 99 не мешает, необходимый несопоставленный счёт блокирует',[O+'runtime-load.txt',O+'runtime-missing.txt'])
item('A9-03','PASS','Перестановка видов: обе стороны и оба режима, по виду, точные значения',[O+'runtime-load.txt'])
item('A9-04','PASS','Подтверждённая потеря простого/ссылочного вида; исключительная ссылка не создаётся, общая остаётся',[O+'runtime-loss.txt',E+'runtime-target-refloss.txt',E+'runtime-target-refshared.txt'])
item('A9-04/transitive','PASS','Транзитивные/явные/общие зависимости, заблокированный корень и alias ключа: DTO-граф в точном ядре',[N1+'runtime.txt'],'generated core')
item('A9-05','PASS','Дополнительная аналитика: явно готовое значение/допустимая пустота; несовместимая пустота запрещена',[O+'runtime-extra.txt',O+'runtime-extraempty.txt',O+'runtime-badempty.txt'])
item('A9-06','PASS','Смена пары/dirty, новая пара не наследует согласие, сервисы подтверждения/отмены, повторное открытие, старый план запрещён',[E+'runtime-target-refpair.txt',O+'runtime-loss.txt'])
item('A9-06/stale-structure','PASS','Нативный признак целевого счёта изменён после планирования: старый план отвергнут до записи; после восстановления фикстуры свежий план проходит',[E+'runtime-target-inactive.txt'])
item('A9-07','PASS','Вид счёта/забалансовость/несовместимые типы и квалификаторы блокируют',[N0+'runtime.txt',O+'runtime-negative.txt'])
item('A9-08','PASS','Явные роли quantity/currency; потеря/общая ссылка/дополнительные готовые значения, обе стороны и оба режима, без расчётов',[E+'runtime-target-flagsloss.txt',E+'runtime-target-flagsshared.txt',E+'runtime-target-flagsadd.txt'])
item('A9-08/unknown','BLOCKED','Неизвестный существенный признак или неподтверждённая метаданными роль: отказ; guard проверен',[N1+'runtime.txt'],'generated core')
item('B9-01','PASS','РБ с корреспонденцией: auto/query, Дт/Кт, строки, точные показатели',[O+'runtime-load.txt',O+'runtime-loadauto.txt'])
item('B9-02','PASS','РБ без корреспонденции: отдельный writer/перечитывание, счёт, вид движения',[O+'runtime-load.txt',O+'runtime-loadauto.txt'])
item('B9-01/02-inactive','PASS','Auto физических строк целиком неактивного набора обоих РБ, суммы и число строк сохранены; активные наборы проверены отдельно',[E+'runtime-target-inactive.txt',O+'runtime-loadauto.txt'])
item('B9-01/02-types','PASS','Строка, число, булево false, дата, ссылка, перечисление, typed empty; оба режима/стороны, разные UUID, повтор',[E+f'runtime-target-{s}.txt' for s in ['typenumber','typeboolean','typedate','typeref','typeenum','typeemptyref']]+[O+'runtime-load.txt'])
item('B9-03','PASS','Несовпадающий Analytics.mode, дублирующий вид, отсутствующий СчетДт: валидные хеши, отказ до записи',[E+'runtime-target-negative.txt'])
item('B9-04','PASS','Полная замена, пустая очистка, исключение, соседний регистратор/ТЧ сохранены',[O+'runtime-empty.txt',O+'runtime-excluded.txt',O+'runtime-load.txt'])
item('B9-04/conflict','PASS','Движения изменены после планирования: отказ, ноль дополнительных записей, чужое изменение сохранено; последовательно',[E+'runtime-target-conflict.txt'])
item('B9-05','PASS','Реальный/виртуальный matchOnly-регистраторы, документ не изменён',[O+'runtime-loadvirtual.txt',O+'runtime-load.txt'])
item('B9-06','PASS','before/during/afterCommit: rollback/resume; остановка до единицы, возобновление и повтор, нативные счётчики записей',[O+'runtime-recovery.txt',E+'runtime-target-stop.txt'])
item('B9-07','PASS','Одна выборка, временная таблица, параметры, явная аналитика и нужная сторона',[O+'runtime-source.txt',O+'runtime-extra.txt',E+'runtime-source-flagsadd.txt'])
for id,scope,proof in [
 ('REG-01','Семь свежих разрешённых групп',R+'summary.json'),
 ('REG-02','Пакеты/hash/карты/планы/журнал и отрицательные входы',R+'historical-non-window.log'),
 ('REG-03','UUID, Enum, предопределённые, ручные решения',R+'uuid-timer.log'),
 ('REG-04','Фоновая схема, время/метрики, повтор 36 единиц; синтетический адаптер',R+'native054.log'),
 ('REG-05','Детерминированная генерация, compile и roundtrip',R+'roundtrip.log')]:item(id,'PASS',scope,[proof])
item('A05','BLOCKED','Обычная платформа без лицензии, учебная запрещает второе подключение. Настоящая двухсеансовая гонка не проводилась',['evidence/ude056-session01.log','evidence/session056-available01/summary.json'],'environment')
for id,scope in [('ACCEPT-BP','Реальная БП и штатные бухгалтерские итоги'),('ACCEPT-ZUP','Реальная ЗУП и прикладной расчёт'),('ACCEPT-BSP','Установленная БСП и настоящее фоновое задание'),('ACCEPT-CLIENT-SERVER','Клиент-сервер'),('ACCEPT-WINDOW','Окна, выбор, шаги мастера, команды и визуальная остановка'),('ACCEPT-MULTI','Настоящий многосеансовый конфликт')]:
    item(id,'NOT RUN',scope,['docs/COMPLETION-056-USER-CHECK.md'],'manual/environment')
for row in matrix:
    for p in row['evidence']:assert (ROOT/p).is_file(),p
counts={s:sum(r['status']==s for r in matrix) for s in ['PASS','FAIL','BLOCKED','NOT RUN']}
report=f'''# Завершение технического остатка 7–9 — поставка 056

Согласованный авторский функциональный остаток 055 реализован в доказанных безопасных границах: динамические связи ТЧ/шапки/счёта; подтверждённая потеря ссылочной аналитики с сохранением общих зависимостей; количественные/валютные различия после явного задания роли и адресного согласия. ПВХ/счета исключительно matchOnly; структура учёта и показатели не создаются и не рассчитываются. Этап 10 не начат.

## Контрольные точки

| Точка | Результат |
|---|---|
| G0 | Актуальные исходники, инструкции и согласованный план изучены; baseline HEAD {head}, чистое дерево до работы, номер 056 свободен. |
| G1 | Свежие проверки периодического РС, коллизий, замен/очисток и guard РН; допустимые числовые ресурсы сохранены. |
| G2 | Динамические строки/ссылки шапки, ТЧ, независимого РС и связь по счёту; строгие типы/квалификаторы. |
| G3 | Счета matchOnly, предопределённый счёт, независимая совместимость, подтверждение/отмена/смена пары. |
| G4 | Нативные опыты обоих РБ: неприменимые поля, Undefined/Null; неизвестные флаги не разрешаются автоматически. |
| G5 | Безопасные количественные/валютные различия и отсечение исключительных зависимостей; прежние транзакции/журнал сохранены. |
| G6 | {len(newmodes)} режимов нового двухбазового теста + {len(oldmodes)} режима прежнего сценарного набора на этой EPF; семь регрессионных групп. |
| G7 | EPF, исходники/производные, SHA256, протоколы, конфигурации опытов, матрица и инструкция приёмки. Прикладная приёмка и среды открыты. |

## Идентичность и проверки

Исходный и итоговый HEAD: `{head}`. Рабочее дерево изменено реализацией; commit/push/checkout/reset/pull и удалений нет. Предыдущая поставка 055 сохранена. Собрана штатным next.ps1 Build; формы не открывались. EPF SHA256: `{binary}`. Нормализованное сгенерированное ядро: `{static['coreSha256']}`. Авторский манифест находится в verification/author-core-sha256.json поставки.

Поставка: releases/stages7-9-056-20261226-01/UDE-Next.epf. Нативные проверки относятся к точному ядру; paired и регрессия — к точному бинарнику. Старые PASS не использованы как доказательство новой EPF. Матрица: PASS={counts['PASS']}, FAIL={counts['FAIL']}, BLOCKED={counts['BLOCKED']}, NOT RUN={counts['NOT RUN']}. BLOCKED обозначает запрещённый маршрут/среду, а не неуспех положительного теста; проверка guard при этом могла пройти. Промежуточные FAIL сохранены отдельно и не объявлены итоговыми PASS.

## Ограничения реализации

- Сохранены согласованные запреты: только matchOnly ПВХ/счетов; неизвестные существенные флаги; отсутствие вычислений, объединения/разделения движений и изменения структуры. Роли quantity/currency вводятся в существующем мастере и подтверждаются реальными метаданными. Полноценная запись структуры, миграция старых настроек и этап 10 исключены заказчиком, это не недописанный остаток.
- Поддержаны доказанные нативные пути СвязьПоТипу. Произвольные и неразрешённые пути остаются заблокированы; типы не угадываются. Обычная перестановка видов РБ обрабатывается по виду.
- Согласованная защита РН с нечисловыми ресурсами сохранена. Auto РБ — реальный исходный документ и одноимённый регистр; переименованный/виртуальный источник использует query, как предусмотрено контрактом.

## Непроведённые проверки и причины

Настоящий A05 BLOCKED средой: обычная платформа 8.3.27.1989 не нашла лицензию, учебная 8.3.27.2490 отклонила второе подключение. Последовательный конфликт снимка РБ пройден и не заменяет A05. Реальные БП/ЗУП, установленная БСП/настоящий фон, клиент-сервер и управляемые окна NOT RUN. В разрешённом окружении не подготовлен доступный лицензированный прикладной/клиент-серверный стенд; исходный экспорт ЗУП с БСП не является работающим стендом. Рабочие базы не использовались. Оконная проверка не проводилась вследствие прямого запрета автоматических оконных тестов и остаётся пользовательской. Синтетический адаптер и компиляция не выдаются за эти проверки.

Отдельного известного незавершённого программного изменения в разрешённом остатке после этого прогона нет. Это не гарантия отсутствия прикладных несовместимостей на непроверенных конфигурациях. Полный V1 и реальная приёмка не объявлены завершёнными.

## Дальнейшие действия

Заказчику — выполнить [итоговую приёмку](COMPLETION-056-USER-CHECK.md) на копиях баз и сверить строки/бухгалтерские отчёты штатными средствами. Для незакрытых технических испытаний нужен лицензированный изолированный многосеансовый/клиент-серверный стенд с реальной БСП и соответствующими конфигурациями. После получения среды повторить оставшиеся пункты, сохранить результаты отдельно, устранить обнаруженные дефекты в прежних границах. Дополнительных функциональных ограничений для выпуска не вводилось.

[Архитектура](COMPLETION-056-ARCHITECTURE.md) · [Опыты и сохранённые FAIL](COMPLETION-056-EXPERIMENTS.md) · [Журнал](COMPLETION-056-CHECKPOINTS.md).

## Фактическая матрица

| ID | Статус | Область | Доказательства |
|---|---|---|---|
'''
for row in matrix:report+='| '+row['id']+' | '+row['status']+' | '+row['scope']+' | '+'; '.join('`'+p+'`' for p in row['evidence'])+' |\n'
(ROOT/'docs/COMPLETION-056-REPORT.md').write_text(report,encoding='utf-8')
release.mkdir(); v=release/'verification';v.mkdir()
shutil.copy2(product,release/'UDE-Next.epf')
for name in ['REPORT','ARCHITECTURE','EXPERIMENTS','USER-CHECK','CHECKPOINTS','PLAN']:
    shutil.copy2(ROOT/f'docs/COMPLETION-056-{name}.md',release/f'COMPLETION-056-{name}.md')
def gitpaths(args):
    return [s for s in subprocess.check_output(['git','-c','core.quotepath=false']+args,cwd=ROOT).decode('utf-8').split('\0') if s]
changes=sorted(set(gitpaths(['diff','--name-only','-z'])+gitpaths(['ls-files','--others','--exclude-standard','-z'])))
changes=[n for n in changes if not n.startswith(('releases/','build/','evidence/','experiments/lab-')) and '__pycache__' not in n]
(release/'CHANGED-FILES.md').write_text('# Изменения 056\n\nПути относительно корня исходников; полный состав — в UDE-Next-056-source.zip. Авторские core/modules/forms и инструменты изменены непосредственно, epf/schemas/манифесты получены штатной генерацией.\n\n'+''.join('- `'+n+'`\n' for n in changes),encoding='utf-8')
dump(release/'source-files.json',{n:dict(sha256=sha(ROOT/n),bytes=(ROOT/n).stat().st_size) for n in changes if (ROOT/n).is_file()})
def archive(path,files):
    files=sorted(set(files))
    with ZipFile(path,'w',ZIP_DEFLATED) as z:
        for p in files:z.write(p,p.relative_to(ROOT).as_posix())
    with ZipFile(path) as z:assert z.testzip() is None
    return files
source=[p for d in ['src','src_next','schemas','schemas_next','tools','tests','docs','experiments/config-stage4'] for p in (ROOT/d).rglob('*') if p.is_file() and '__pycache__' not in p.parts]
source += [ROOT/n for n in ['README.md','HANDOFF.md','AGENTS.md','.gitattributes','.gitignore'] if (ROOT/n).is_file()]
source=archive(release/'UDE-Next-056-source.zip',source)
dump(v/'source-sha256.json',{p.relative_to(ROOT).as_posix():sha(p) for p in source})
author={p.relative_to(ROOT).as_posix():sha(p) for d in ['src_next/core','src_next/modules','src_next/forms'] for p in (ROOT/d).glob('*.bsl')}
authorhash=hashlib.sha256(json.dumps(author,ensure_ascii=False,sort_keys=True,separators=(',',':')).encode()).hexdigest()
dump(v/'author-core-sha256.json',dict(algorithm='SHA256 of compact UTF-8 sorted JSON path->raw-file-SHA256, ensure_ascii=False',sha256=authorhash,files=author))
protocols=[]
for p in (ROOT/'evidence').iterdir():
    if '056' in p.name:protocols+=list(x for x in p.rglob('*') if x.is_file()) if p.is_dir() else [p]
protocols.extend(x for x in (ROOT/H).rglob('*') if x.is_file())
# Include exact nested platform directories referenced by logs, even historical labels without 056.
pending=list(protocols);seen=set()
while pending:
    p=pending.pop()
    if p in seen or p.suffix.lower() not in ['.log','.txt']:continue
    seen.add(p)
    try:t=p.read_text(encoding='utf-8-sig')
    except UnicodeError:continue
    for m in re.finditer(r'evidence=([^\r\n]+)',t):
        q=Path(m[1].strip())
        if q.is_dir() and q.resolve().is_relative_to((ROOT/'evidence').resolve()):
            found=[x for x in q.rglob('*') if x.is_file()];protocols.extend(found);pending.extend(x for x in found if x not in seen)
archive(v/'protocols.zip',protocols)
configs=[x for p in (ROOT/'build').iterdir() if p.is_dir() and '056' in p.name and (p.name.startswith('stages055-') or p.name.startswith('session056-')) for x in p.rglob('*') if x.is_file()]
archive(v/'lab-configs.zip',configs)
dump(v/'test-matrix.json',matrix)
summary=dict(delivery='056',head=head,productSha256=binary,coreSha256=static['coreSha256'],authorCoreSha256=authorhash,platform='8.3.27.2490 educational, own file databases',final=final,regression=reg,paired055=dict(case='ude056-finalflags-final01',modes=oldmodes,status='PASS'),paired056=dict(case='ude056-finalflags-predef01',modes=newmodes,status='PASS',supplement='dynamicref executed after fresh whole suite with updated driver; same exact binary'),static=static,matrix=matrix,counts=counts,fullV1Complete=False,userAcceptance='NOT RUN',formsOpened=False,baselineProductSha256='186d6c947c61e7e250a082a47ceca6e31d7a7adc47f0b7718a104f8e198af920',workspace='modified; no commit/checkout/reset/pull/push; no deletion')
dump(v/'summary.json',summary)
(v/'workspace-status.txt').write_text(subprocess.check_output(['git','-c','core.quotepath=false','status','--short'],cwd=ROOT,text=True,encoding='utf-8'),encoding='utf-8')
dump(release/'release.json',dict(delivery='056',created=datetime.now().astimezone().isoformat(),head=head,epf='UDE-Next.epf',sha256=binary,coreSha256=static['coreSha256'],authorCoreSha256=authorhash,verification='verification/summary.json',fullV1Complete=False,userAcceptance='NOT RUN'))
(release/'SHA256SUMS.txt').write_text(''.join(sha(p)+'  '+p.relative_to(release).as_posix()+'\n' for p in sorted(release.rglob('*')) if p.is_file() and p.name!='SHA256SUMS.txt'),encoding='utf-8')
assert sha(release/'UDE-Next.epf')==binary
print(json.dumps(dict(path=str(release),epfSha256=binary,counts=counts,pairedModes=len(newmodes)+len(oldmodes)),ensure_ascii=False))
