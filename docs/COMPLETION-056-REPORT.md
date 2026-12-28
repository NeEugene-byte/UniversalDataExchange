# Завершение технического остатка 7–9 — поставка 056

Согласованный авторский функциональный остаток 055 реализован в доказанных безопасных границах: динамические связи ТЧ/шапки/счёта; подтверждённая потеря ссылочной аналитики с сохранением общих зависимостей; количественные/валютные различия после явного задания роли и адресного согласия. ПВХ/счета исключительно matchOnly; структура учёта и показатели не создаются и не рассчитываются. Этап 10 не начат.

## Контрольные точки

| Точка | Результат |
|---|---|
| G0 | Актуальные исходники, инструкции и согласованный план изучены; baseline HEAD 9285a9beb64132ed8499051033a423b6f65bd5c7, чистое дерево до работы, номер 056 свободен. |
| G1 | Свежие проверки периодического РС, коллизий, замен/очисток и guard РН; допустимые числовые ресурсы сохранены. |
| G2 | Динамические строки/ссылки шапки, ТЧ, независимого РС и связь по счёту; строгие типы/квалификаторы. |
| G3 | Счета matchOnly, предопределённый счёт, независимая совместимость, подтверждение/отмена/смена пары. |
| G4 | Нативные опыты обоих РБ: неприменимые поля, Undefined/Null; неизвестные флаги не разрешаются автоматически. |
| G5 | Безопасные количественные/валютные различия и отсечение исключительных зависимостей; прежние транзакции/журнал сохранены. |
| G6 | 53 режимов нового двухбазового теста + 23 режима прежнего сценарного набора на этой EPF; семь регрессионных групп. |
| G7 | EPF, исходники/производные, SHA256, протоколы, конфигурации опытов, матрица и инструкция приёмки. Прикладная приёмка и среды открыты. |

## Идентичность и проверки

Исходный и итоговый HEAD: `9285a9beb64132ed8499051033a423b6f65bd5c7`. Рабочее дерево изменено реализацией; commit/push/checkout/reset/pull и удалений нет. Предыдущая поставка 055 сохранена. Собрана штатным next.ps1 Build; формы не открывались. EPF SHA256: `d1397629539349f6cce9c7dde45893c53ad07fae556b1e1f6a05933453dbd6bb`. Нормализованное сгенерированное ядро: `d32839fd969ee04f5b6d0f5cb5226fa49a331e66bf76a890cee7a1456c4f7d38`. Авторский манифест находится в verification/author-core-sha256.json поставки.

Поставка: releases/stages7-9-056-20261226-01/UDE-Next.epf. Нативные проверки относятся к точному ядру; paired и регрессия — к точному бинарнику. Старые PASS не использованы как доказательство новой EPF. Матрица: PASS=32, FAIL=0, BLOCKED=4, NOT RUN=6. BLOCKED обозначает запрещённый маршрут/среду, а не неуспех положительного теста; проверка guard при этом могла пройти. Промежуточные FAIL сохранены отдельно и не объявлены итоговыми PASS.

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
| R7-01 | PASS | Месячный полный ключ, upsert, пустой вход, сохранение соседей, неверный период/неполный ключ запрещены | `evidence/stages055-ude056-oldnativeflags-final01/runtime.txt`; `evidence/improvement054-regress-ude056-final01/historical-non-window.log` |
| R7-02 | PASS | Коллизия полного целевого ключа после разрешения разных ссылок блокируется | `evidence/stages055-ude056-oldnativeflags-final01/runtime.txt`; `evidence/improvement054-regress-ude056-final01/historical-non-window.log` |
| R7-03 | PASS | РН/РС: полная замена, очистка, исключение, сохранность соседей | `evidence/improvement054-regress-ude056-final01/historical-non-window.log` |
| R7-04 | PASS | Составное измерение с числовыми ресурсами: свежий регресс реальной EPF | `evidence/improvement054-regress-ude056-final01/historical-non-window.log` |
| R7-04/non-numeric-resource | BLOCKED | Сохранённая согласованная защита нечисловых ресурсов; ранний guard доказан, опасная native запись не вызывается | `evidence/stages055-ude056-compound-guard-refresource-final01/runtime.txt` |
| C8-01 | PASS | ПВХ auto/query matchOnly и карта с разными UUID, ноль записей структуры | `evidence/exchange055-ude056-finalflags-final01/runtime-load.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-loadquery.txt` |
| C8-02 | PASS | Динамические строковые/ссылочные значения шапки, ТЧ local/header, независимого РС и счёта; типы/квалификаторы проверяются | `evidence/exchange056-ude056-finalflags-predef01/runtime-target-dynamic.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-dynamicref.txt`; `evidence/stages055-ude056-newnativeflags-predef-final01/runtime.txt` |
| C8-02/invalid-path | BLOCKED | Произвольные недоказанные пути/неразрешённая характеристика не интерпретируются по предположению | `evidence/stages055-ude056-oldnativeflags-final01/runtime.txt`; `evidence/stages055-ude056-newnativeflags-predef-final01/runtime.txt` |
| C8-03 | PASS | Запрещённые режимы и forged action ПВХ/счетов отвергаются сервером и исполнителем | `evidence/stages055-ude056-oldnativeflags-final01/runtime.txt`; `evidence/improvement054-regress-ude056-final01/compile.log` |
| A9-01 | PASS | Счета auto/query, нативный предопределённый по имени, разные UUID, ссылка назначена без записи счетов | `evidence/exchange055-ude056-finalflags-final01/runtime-loadquery.txt`; `evidence/exchange056-ude056-finalflags-predef01/plan-load.json`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-predefined.txt` |
| A9-02 | PASS | Неиспользуемый 99 не мешает, необходимый несопоставленный счёт блокирует | `evidence/exchange055-ude056-finalflags-final01/runtime-load.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-missing.txt` |
| A9-03 | PASS | Перестановка видов: обе стороны и оба режима, по виду, точные значения | `evidence/exchange055-ude056-finalflags-final01/runtime-load.txt` |
| A9-04 | PASS | Подтверждённая потеря простого/ссылочного вида; исключительная ссылка не создаётся, общая остаётся | `evidence/exchange055-ude056-finalflags-final01/runtime-loss.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-refloss.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-refshared.txt` |
| A9-04/transitive | PASS | Транзитивные/явные/общие зависимости, заблокированный корень и alias ключа: DTO-граф в точном ядре | `evidence/stages055-ude056-newnativeflags-predef-final01/runtime.txt` |
| A9-05 | PASS | Дополнительная аналитика: явно готовое значение/допустимая пустота; несовместимая пустота запрещена | `evidence/exchange055-ude056-finalflags-final01/runtime-extra.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-extraempty.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-badempty.txt` |
| A9-06 | PASS | Смена пары/dirty, новая пара не наследует согласие, сервисы подтверждения/отмены, повторное открытие, старый план запрещён | `evidence/exchange056-ude056-finalflags-predef01/runtime-target-refpair.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-loss.txt` |
| A9-06/stale-structure | PASS | Нативный признак целевого счёта изменён после планирования: старый план отвергнут до записи; после восстановления фикстуры свежий план проходит | `evidence/exchange056-ude056-finalflags-predef01/runtime-target-inactive.txt` |
| A9-07 | PASS | Вид счёта/забалансовость/несовместимые типы и квалификаторы блокируют | `evidence/stages055-ude056-oldnativeflags-final01/runtime.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-negative.txt` |
| A9-08 | PASS | Явные роли quantity/currency; потеря/общая ссылка/дополнительные готовые значения, обе стороны и оба режима, без расчётов | `evidence/exchange056-ude056-finalflags-predef01/runtime-target-flagsloss.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-flagsshared.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-flagsadd.txt` |
| A9-08/unknown | BLOCKED | Неизвестный существенный признак или неподтверждённая метаданными роль: отказ; guard проверен | `evidence/stages055-ude056-newnativeflags-predef-final01/runtime.txt` |
| B9-01 | PASS | РБ с корреспонденцией: auto/query, Дт/Кт, строки, точные показатели | `evidence/exchange055-ude056-finalflags-final01/runtime-load.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-loadauto.txt` |
| B9-02 | PASS | РБ без корреспонденции: отдельный writer/перечитывание, счёт, вид движения | `evidence/exchange055-ude056-finalflags-final01/runtime-load.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-loadauto.txt` |
| B9-01/02-inactive | PASS | Auto физических строк целиком неактивного набора обоих РБ, суммы и число строк сохранены; активные наборы проверены отдельно | `evidence/exchange056-ude056-finalflags-predef01/runtime-target-inactive.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-loadauto.txt` |
| B9-01/02-types | PASS | Строка, число, булево false, дата, ссылка, перечисление, typed empty; оба режима/стороны, разные UUID, повтор | `evidence/exchange056-ude056-finalflags-predef01/runtime-target-typenumber.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-typeboolean.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-typedate.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-typeref.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-typeenum.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-typeemptyref.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-load.txt` |
| B9-03 | PASS | Несовпадающий Analytics.mode, дублирующий вид, отсутствующий СчетДт: валидные хеши, отказ до записи | `evidence/exchange056-ude056-finalflags-predef01/runtime-target-negative.txt` |
| B9-04 | PASS | Полная замена, пустая очистка, исключение, соседний регистратор/ТЧ сохранены | `evidence/exchange055-ude056-finalflags-final01/runtime-empty.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-excluded.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-load.txt` |
| B9-04/conflict | PASS | Движения изменены после планирования: отказ, ноль дополнительных записей, чужое изменение сохранено; последовательно | `evidence/exchange056-ude056-finalflags-predef01/runtime-target-conflict.txt` |
| B9-05 | PASS | Реальный/виртуальный matchOnly-регистраторы, документ не изменён | `evidence/exchange055-ude056-finalflags-final01/runtime-loadvirtual.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-load.txt` |
| B9-06 | PASS | before/during/afterCommit: rollback/resume; остановка до единицы, возобновление и повтор, нативные счётчики записей | `evidence/exchange055-ude056-finalflags-final01/runtime-recovery.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-target-stop.txt` |
| B9-07 | PASS | Одна выборка, временная таблица, параметры, явная аналитика и нужная сторона | `evidence/exchange055-ude056-finalflags-final01/runtime-source.txt`; `evidence/exchange055-ude056-finalflags-final01/runtime-extra.txt`; `evidence/exchange056-ude056-finalflags-predef01/runtime-source-flagsadd.txt` |
| REG-01 | PASS | Семь свежих разрешённых групп | `evidence/improvement054-regress-ude056-final01/summary.json` |
| REG-02 | PASS | Пакеты/hash/карты/планы/журнал и отрицательные входы | `evidence/improvement054-regress-ude056-final01/historical-non-window.log` |
| REG-03 | PASS | UUID, Enum, предопределённые, ручные решения | `evidence/improvement054-regress-ude056-final01/uuid-timer.log` |
| REG-04 | PASS | Фоновая схема, время/метрики, повтор 36 единиц; синтетический адаптер | `evidence/improvement054-regress-ude056-final01/native054.log` |
| REG-05 | PASS | Детерминированная генерация, compile и roundtrip | `evidence/improvement054-regress-ude056-final01/roundtrip.log` |
| A05 | BLOCKED | Обычная платформа без лицензии, учебная запрещает второе подключение. Настоящая двухсеансовая гонка не проводилась | `evidence/ude056-session01.log`; `evidence/session056-available01/summary.json` |
| ACCEPT-BP | NOT RUN | Реальная БП и штатные бухгалтерские итоги | `docs/COMPLETION-056-USER-CHECK.md` |
| ACCEPT-ZUP | NOT RUN | Реальная ЗУП и прикладной расчёт | `docs/COMPLETION-056-USER-CHECK.md` |
| ACCEPT-BSP | NOT RUN | Установленная БСП и настоящее фоновое задание | `docs/COMPLETION-056-USER-CHECK.md` |
| ACCEPT-CLIENT-SERVER | NOT RUN | Клиент-сервер | `docs/COMPLETION-056-USER-CHECK.md` |
| ACCEPT-WINDOW | NOT RUN | Окна, выбор, шаги мастера, команды и визуальная остановка | `docs/COMPLETION-056-USER-CHECK.md` |
| ACCEPT-MULTI | NOT RUN | Настоящий многосеансовый конфликт | `docs/COMPLETION-056-USER-CHECK.md` |
