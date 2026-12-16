# Каталог технических метрик 054

Формат, счётчики, вложенность и гарантии описаны в [архитектуре](IMPROVEMENT-054-ARCHITECTURE.md). Ниже перечислены фактически реализованные имена, а не все рекомендуемые имена исходного плана. Строки с одинаковым именем агрегируются по stage/rule/dataset. При отсутствии вызова метрика не создаётся.

| Имя | Авторские точки |
|---|---|
| `archiveExtract` | `src_next/core/Пакет.bsl` |
| `canonicalization` | `src_next/core/Семантика.bsl` |
| `constantSnapshot` | `src_next/core/КонстантыОбмена.bsl` |
| `constantWrite` | `src_next/modules/ЗамерыЗагрузки.bsl` |
| `contractRead` | `src_next/core/Контракты.bsl` |
| `contractValidation` | `src_next/core/Контракты.bsl` |
| `dependencyCheck` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `dependencyRead` | `src_next/core/ПорцииАвтовыгрузки.bsl` |
| `fileRead` | `src_next/core/Основа.bsl` |
| `fileSHA256` | `src_next/core/Основа.bsl` |
| `fileWrite` | `src_next/core/Основа.bsl` |
| `finalizeTotal` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `hash` | `src_next/core/ЖурналЗагрузки.bsl` |
| `journal.done` | `src_next/core/ЖурналЗагрузки.bsl` |
| `journal.intent` | `src_next/core/ЖурналЗагрузки.bsl` |
| `journal.plan` | `src_next/core/ЖурналЗагрузки.bsl` |
| `journal.prepared` | `src_next/core/ЖурналЗагрузки.bsl` |
| `journal.result` | `src_next/core/ЖурналЗагрузки.bsl` |
| `journal.rollback` | `src_next/core/ЖурналЗагрузки.bsl` |
| `journalRead` | `src_next/core/ЖурналЗагрузки.bsl` |
| `journalWrite` | `src_next/core/ЖурналЗагрузки.bsl` |
| `jsonNumberLexical` | `src_next/core/Основа.bsl` |
| `jsonParse` | `src_next/core/Основа.bsl` |
| `jsonRead` | `src_next/core/Основа.bsl` |
| `jsonStructureLexical` | `src_next/core/Основа.bsl` |
| `jsonWrite` | `src_next/core/Основа.bsl` |
| `mappingMerge` | `src_next/core/ЖурналЗагрузки.bsl` |
| `mappingRevisionWrite` | `src_next/core/ЖурналЗагрузки.bsl` |
| `mappingScan` | `src_next/core/ЖурналЗагрузки.bsl` |
| `mappingValidation` | `src_next/core/ЖурналЗагрузки.bsl` |
| `mappingWrite` | `src_next/core/ЖурналЗагрузки.bsl` |
| `matchKeys` | `src_next/core/ПакетноеСопоставление.bsl` |
| `matchTotal` | `src_next/core/ПакетноеСопоставление.bsl` |
| `matchUuid` | `src_next/core/ПакетноеСопоставление.bsl` |
| `objectFill` | `src_next/modules/ЗамерыЗагрузки.bsl` |
| `objectWrite` | `src_next/modules/ЗамерыЗагрузки.bsl` |
| `objectWriteTotal` | `src_next/modules/ЗагрузкаNext.bsl` |
| `packageRead` | `src_next/core/ПредпросмотрПакета.bsl` |
| `packageValidation` | `src_next/core/Пакет.bsl` |
| `partWrite` | `src_next/core/ПорцииАвтовыгрузки.bsl` |
| `planBasisValidation` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `planOperations` | `src_next/core/ПланЗаписиСправочников.bsl` |
| `planRead` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `planSets` | `src_next/modules/ЗагрузкаNext.bsl` |
| `planUnits` | `src_next/core/ПланЗаписиСправочников.bsl` |
| `planValidation` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `prepareTotal` | `src_next/core/ПланЗаписиСправочников.bsl` |
| `recoveryCheck` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `referenceResolve` | `src_next/core/ЖурналЗагрузки.bsl` |
| `registerFill` | `src_next/modules/ЗамерыЗагрузки.bsl` |
| `registerSnapshot` | `src_next/modules/НезависимыеЗаписиNext.bsl` |
| `registerWrite` | `src_next/modules/ЗагрузкаNext.bsl`; `src_next/modules/НезависимыеЗаписиNext.bsl` |
| `registerWriteCall` | `src_next/modules/ЗамерыЗагрузки.bsl` |
| `schemaIntegrity` | `src_next/modules/СхемыПроекта.bsl`; `src_next/modules/ЦелостностьРедакцииСхемы.bsl` |
| `schemaValidation` | `src_next/core/ПланЗаписиСправочников.bsl` |
| `snapshotCompare` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `sourceMetadata` | `src_next/core/СхемаЦелиЗапросов.bsl` |
| `statusPublish` | `src_next/modules/ФоноваяЗагрузкаБСП.bsl` |
| `statusRead` | `src_next/modules/ФоноваяЗагрузкаБСП.bsl` |
| `tableFill` | `src_next/modules/ЗагрузкаNext.bsl` |
| `tableFillWrite` | `src_next/modules/ЗамерыЗагрузки.bsl` |
| `targetMetadata` | `src_next/modules/МастерПравила.bsl` |
| `targetSnapshot` | `src_next/core/ЖурналЗагрузки.bsl` |
| `targetSnapshotOperation` | `src_next/core/КонстантыОбмена.bsl` |
| `targetSnapshotSets` | `src_next/modules/ЗагрузкаNext.bsl` |
| `transactionBegin` | `src_next/modules/ЗамерыЗагрузки.bsl` |
| `transactionCommit` | `src_next/modules/ЗамерыЗагрузки.bsl` |
| `transactionRollback` | `src_next/modules/ЗамерыЗагрузки.bsl` |
| `transactionTotal` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `unchangedBindingCheck` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `unitTotal` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `valueDeserialize` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `writeTotal` | `src_next/core/ИсполнениеЗагрузки.bsl` |
| `xmlDeserialize` | `src_next/core/Кодек.bsl` |

## Семантика крупных границ

- `prepareTotal` включает чтение пакета, сопоставление, планирование, снимки, зависимости и сохранение. `planUnits` — компоненты графа. Сохранение плана отражает `journal.plan`.
- `matchUuid` — общий начальный пакетный поиск manual/savedMapping/UUID/машинного имени. Один запрос может обслуживать разные ветви; его время искусственно между ними не распределяется. `matchKeys` — фактические пакетные запросы ключей, `matchTotal` — все проходы.
- `packageRead` включает контроль основания; `packageValidation` — полный пакет, `archiveExtract` — реальные вызовы извлечения. rows — число файлов извлечения, bytes — объявленный размер члена ZIP, проверяемый валидатором.
- `planRead`, `planValidation`, `planBasisValidation` — раздельные границы чтения, проверки неизменяемого плана и проверки его актуального основания.
- `recoveryCheck` включает чтение intent/done/prepared/rollback, поиск подготовленных квитанций, актуальные снимки, сравнение и восстановление done. Эти внутренние проходы видны также в journalRead, targetSnapshotOperation и hash/canonicalization. Отдельная запись объекта при восстановлении не приписывается.
- `unitTotal`, `transactionTotal`, `transactionBegin/Commit/Rollback`, `objectFill`, `objectWrite`, `registerWriteCall`, `constantWrite` различают единицу, транзакцию, заполнение и реальные вызовы записи. objectWriteTotal/registerWrite включают подготовку и вложенные вызовы; суммировать их с дочерними нельзя.
- `tableFill` — подготовка переносимых строк; `tableFillWrite`/`registerFill` — заполнение фактических ТЧ/наборов. rows означает объём входных строк вызова, включая вызов, завершившийся ошибкой, а не число зафиксированных строк.
- `mappingScan` — чтение и проверки всех ревизий; `mappingMerge` — индекс/сопоставление/сборка; `mappingValidation` — контракт и коллизии; `mappingWrite` — логическое сохранение (может оказаться no-op); `mappingRevisionWrite` — только публикация новой ревизии.
- `journalWrite` и journal.<kind> — включающие границы одного вызова, не независимые записи. `fileWrite` измеряет вызов создания файла, включая служебный temp. Персональные значения и UUID отдельных объектов в ключах метрик не используются.
- `statusPublish` включает построение, хеширование, сериализацию и файловую публикацию снимка. Текущая публикация учитывается в следующем снимке; её стоимость не добавляется рекурсивно в тот же публикуемый JSON. Ошибка диаг­ностики не подменяет обязательную ошибку журнала/карты.
- `statusRead` относится к выполняющему чтение сеансу. Клиентский polling не пишет конкурентно в агрегаты фонового исполнителя.

## Сознательно объединённые границы и ограничения

Нет отдельного искусственного lockWait: применённый файловый API не предоставляет отдельной длительности ожидания; отказ блокировки остаётся ошибкой. Нет дополнительных событий на реквизит, строку или хеш. preparedScan/recoveryFinalize/snapshotCompare отражаются включающими recoveryCheck, журналом и снимками, а не заявляются отдельными SQL/записями. Отдельного отчёта о памяти процесса нет. Построение отчёта включено в statusPublish; собственная последняя диагностическая публикация не может включить свою уже завершённую длительность в тот же неизменяемый файл. Это ограничение не скрывается под нулевым измерением.

Контекст kind определяет реальную операцию (prepare/write/openPlan/schema). Общие преобразования и подготовка строк используются на нескольких стадиях; наличие valueDeserialize/tableFill само по себе не означает запись. Реальные фиксации определяются writtenUnits и transactionCommit, вызовы Записать — objectWrite/registerWriteCall/constantWrite. Ошибка до начала единицы может дать failed фазу при failedUnits=0.
