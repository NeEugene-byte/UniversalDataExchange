"""Document actual stable metric names and authored instrumentation locations."""
import re
from collections import defaultdict
from generate_next import ROOT

locations=defaultdict(set)
for folder in ('src_next/core','src_next/modules'):
    for path in (ROOT/folder).glob('*.bsl'):
        source=path.read_text(encoding='utf-8-sig')
        names=re.findall(r'УчестьТехническийЗамер\("([^"\n]+)"',source)
        names+=re.findall(r'ЗакончитьМетрикуЗагрузки\([^,]+,\s*"([^"\n]+)"',source)
        for name in names:locations[name].add(path.relative_to(ROOT).as_posix())
for name in ('objectWrite','registerWriteCall','constantWrite','objectFill','tableFillWrite','registerFill','transactionBegin','transactionCommit','transactionRollback'):
    locations[name].add('src_next/modules/ЗамерыЗагрузки.bsl')
for name in ('plan','intent','prepared','done','rollback','result'):
    locations['journal.'+name].add('src_next/core/ЖурналЗагрузки.bsl')
lines=['# Каталог технических метрик 054','',
'Формат, счётчики, вложенность и гарантии описаны в [архитектуре](IMPROVEMENT-054-ARCHITECTURE.md). Ниже перечислены фактически реализованные имена, а не все рекомендуемые имена исходного плана. Строки с одинаковым именем агрегируются по stage/rule/dataset. При отсутствии вызова метрика не создаётся.','',
'| Имя | Авторские точки |','|---|---|']
for name,paths in sorted(locations.items()):
    lines.append('| `'+name+'` | '+'; '.join('`'+p+'`' for p in sorted(paths))+' |')
lines+=['','## Семантика крупных границ','',
'- `prepareTotal` включает чтение пакета, сопоставление, планирование, снимки, зависимости и сохранение. `planUnits` — компоненты графа. Сохранение плана отражает `journal.plan`.',
'- `matchUuid` — общий начальный пакетный поиск manual/savedMapping/UUID/машинного имени. Один запрос может обслуживать разные ветви; его время искусственно между ними не распределяется. `matchKeys` — фактические пакетные запросы ключей, `matchTotal` — все проходы.',
'- `packageRead` включает контроль основания; `packageValidation` — полный пакет, `archiveExtract` — реальные вызовы извлечения. rows — число файлов извлечения, bytes — объявленный размер члена ZIP, проверяемый валидатором.',
'- `planRead`, `planValidation`, `planBasisValidation` — раздельные границы чтения, проверки неизменяемого плана и проверки его актуального основания.',
'- `recoveryCheck` включает чтение intent/done/prepared/rollback, поиск подготовленных квитанций, актуальные снимки, сравнение и восстановление done. Эти внутренние проходы видны также в journalRead, targetSnapshotOperation и hash/canonicalization. Отдельная запись объекта при восстановлении не приписывается.',
'- `unitTotal`, `transactionTotal`, `transactionBegin/Commit/Rollback`, `objectFill`, `objectWrite`, `registerWriteCall`, `constantWrite` различают единицу, транзакцию, заполнение и реальные вызовы записи. objectWriteTotal/registerWrite включают подготовку и вложенные вызовы; суммировать их с дочерними нельзя.',
'- `tableFill` — подготовка переносимых строк; `tableFillWrite`/`registerFill` — заполнение фактических ТЧ/наборов. rows означает объём входных строк вызова, включая вызов, завершившийся ошибкой, а не число зафиксированных строк.',
'- `mappingScan` — чтение и проверки всех ревизий; `mappingMerge` — индекс/сопоставление/сборка; `mappingValidation` — контракт и коллизии; `mappingWrite` — логическое сохранение (может оказаться no-op); `mappingRevisionWrite` — только публикация новой ревизии.',
'- `journalWrite` и journal.<kind> — включающие границы одного вызова, не независимые записи. `fileWrite` измеряет вызов создания файла, включая служебный temp. Персональные значения и UUID отдельных объектов в ключах метрик не используются.',
'- `statusPublish` включает построение, хеширование, сериализацию и файловую публикацию снимка. Текущая публикация учитывается в следующем снимке; её стоимость не добавляется рекурсивно в тот же публикуемый JSON. Ошибка диаг­ностики не подменяет обязательную ошибку журнала/карты.',
'- `statusRead` относится к выполняющему чтение сеансу. Клиентский polling не пишет конкурентно в агрегаты фонового исполнителя.',
'', '## Сознательно объединённые границы и ограничения','',
'Нет отдельного искусственного lockWait: применённый файловый API не предоставляет отдельной длительности ожидания; отказ блокировки остаётся ошибкой. Нет дополнительных событий на реквизит, строку или хеш. preparedScan/recoveryFinalize/snapshotCompare отражаются включающими recoveryCheck, журналом и снимками, а не заявляются отдельными SQL/записями. Отдельного отчёта о памяти процесса нет. Построение отчёта включено в statusPublish; собственная последняя диагностическая публикация не может включить свою уже завершённую длительность в тот же неизменяемый файл. Это ограничение не скрывается под нулевым измерением.',
'', 'Контекст kind определяет реальную операцию (prepare/write/openPlan/schema). Общие преобразования и подготовка строк используются на нескольких стадиях; наличие valueDeserialize/tableFill само по себе не означает запись. Реальные фиксации определяются writtenUnits и transactionCommit, вызовы Записать — objectWrite/registerWriteCall/constantWrite. Ошибка до начала единицы может дать failed фазу при failedUnits=0.',
'']
(ROOT/'docs/IMPROVEMENT-054-METRICS.md').write_text('\n'.join(lines),encoding='utf-8-sig')
print(f'{len(locations)} metric names documented')
