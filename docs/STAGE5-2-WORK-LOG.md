# Фактический журнал этапа 5.2

14.12.2026. База: `f3c56b9c1c645baa59b8516b8cebaa2b97b64eda`. [Отчёт](STAGE5-2-FEEDBACK-REPORT.md) содержит итог, матрицу и ограничения. Ниже зафиксированы выполненные операции; это не новый план.

| Пакет | Выполнено и проверено |
|---|---|
| Вход / инвентаризация | Прочитаны AGENTS/Обо мне/HANDOFF/README и документы контрактов/дорожной карты/предыдущего фронта; сверены manifest, генераторы, драйверы и лаборатория. Подробный план скопирован без изменения байтов. Начальное дерево чистое. |
| Платформенные эксперименты | Колонки результата при нуле строк, типы с Null, синтаксис чтения ТЧ по владельцам, реальные имена метаданных. Пустая выборка ТЧ в probe не выдана за положительную проверку строк; положительные строки проверены позднее. |
| A | Единый query-вход, необязательный источник, описание результата, подпись, единый редактор header/child, авторские источники + генератор. |
| B | enum pairs/mappings, специализированный мастер, static warning и actual blocker/typed empty, группировка. |
| C | Предопределённые без hints, контракт будущего загрузчика, фиксированные константы и явное исправление старого намерения. |
| D | Кэш/адресная статика/полный серверный барьер, потенциальные зависимости, безопасное накопление actual errors. |
| E | Компоновка выгрузки, диагностика, состав/прогресс/объём, путь/размер/папка. |
| F | Auto documents/ТЧ, смешанный конвейер и независимые поля, owner/order/completeness. |
| G / исправления | Платформенные прогоны выявляли реальные дефекты; исправлены Шапка, ключ контекста, hidden-column, enum route, доступ к схеме и виртуальный источник. Все финальные проверки повторены после последнего изменения. |
| Документация | Контракт решений, отчёт с частичным покрытием R01–R32, оконная инструкция, шаблон NOT RUN. Снимки прежних актуальных документов сохранены в docs/history/stage5-2-before-feedback-20261214; roadmap уточнён 5.2 → 5.3 → отдельно 5.4 → 6–10. |

## Команды

Рабочая папка для команд — корень репозитория. Python задаётся существующим runtime; команды не требуют старого загрузчика. Runtime 1С повторялся вне ограниченного процесса после подтверждения пользователем закрытия своего сеанса. Подробные аргументы/exit codes/PID/логи каждого запуска сохраняет Invoke-Platform.ps1 в evidence. Фактические финальные пути — [summary.json](../evidence/stage52-final-4d749ab126604d3dbc3014e9e1f72c97/summary.json).

```powershell
$python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
$env:PYTHONIOENCODING='utf-8'
./tools/next.ps1 -Action Build
./tools/next.ps1 -Action Test
./tools/test_stage52_product.ps1
./tools/next.ps1 -Action Roundtrip
./tools/next.ps1 -Action SchemaStress
./tools/next.ps1 -Action Concurrency
./tools/test_stage52.ps1
```

`test_stage52.ps1` действительно создаёт отдельную синтетическую базу, загружает копию config-stage4 с дополнительной ТЧ и сохраняет environment.json. Продуктовый сценарий отдельно создаёт экземпляр самой EPF. Основная runtime-регрессия проверяет актуальные 001–010 и новые 011–017; число форм увеличено до 14. Тестовые записи создаются только в лабораториях. Версии документов до/после экспорта и значение константы сравниваются.

```powershell
$final='evidence/stage52-final-4d749ab126604d3dbc3014e9e1f72c97'
$s=Get-Content "$final/summary.json" -Raw | ConvertFrom-Json
& $python tools/verify_feedback_evidence.py $s.runtime
& $python tools/verify_stage52.py $s.runtime
& $python tools/verify_stage52.py $s.product
& $python tools/verify_stage52.py $s.isolated
& $python tools/verify_next.py "$final/static.json"
& $python tools/verify_feedback_static.py "$final/feedback-static.json"
git -c core.whitespace=cr-at-eol diff --check
```

Воспроизводимость исходников проверяется SHA-256 всех файлов src_next и build/next-tests-src до и после `generate_next.py`. Протокол source-reproducibility.json: 111 файлов, changed=[], PASS. Это не заявление о побайтово идентичных бинарных EPF Designer.

```powershell
& $python tools/package_stage52_review.py --summary "$final/summary.json" --directory stage5.2-feedback-20261214-01
Get-FileHash releases/stage5.2-feedback-20261214-01/UDE-Next.epf -Algorithm SHA256
```

Упаковщик проверяет хеши бинарников, финальные runtime/roundtrip/static/package/stress/lock результаты; сначала создаёт и проверяет CRC/содержимое архива, затем записывает новый каталог поставки через write_once. Существующий каталог не перезаписывает. Итоговый release.json содержит SHA-256, число исходных файлов, размер EPF и pending.

## Неуспешные попытки

Ранние FAIL/timeout не удалялись. Причины: лимит подключений учебной 1С, ограниченный процесс/доступ к Designer, ошибочная первоначальная интерпретация runtime compatibility, неверное имя поля тестовой конфигурации, затем ошибки кода, перечисленные в отчёте. Старые протоколы не переименованы в PASS. Предыдущая успешная сводка stage52-final-c1b9834de3ff4b2da900cc825305a245 относится к предыдущим хешам; поставка использует новую сводку после финальной коррекции отображения источника.

Удаления, git add/commit/push, производственные базы, загрузчик и прикладная запись вне лабораторных fixtures не выполнялись.
