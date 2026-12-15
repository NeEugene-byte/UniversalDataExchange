"""Verify final evidence and fill report from measured values, never invented PASS."""
import hashlib
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path
from generate_next import ROOT

out = ROOT / 'evidence/feedback040'
reg = out / 'regressions-final02'
assert json.loads((reg / 'result.json').read_text(encoding='utf-8-sig'))['status'] == 'PASS'
commands = []
def run(tool, *args):
    result = subprocess.run([sys.executable, str(ROOT / 'tools' / tool), *map(str, args)], cwd=ROOT, capture_output=True, text=True, encoding='utf-8')
    commands.append(dict(tool=tool, arguments=list(map(str, args)), exitCode=result.returncode, stdout=result.stdout, stderr=result.stderr))
    assert result.returncode == 0, (tool, result.stdout, result.stderr)

for action, prefix, tool in [('Test', 'stage53-tests-', 'verify_stage53.py'), ('Destinations', 'stage53-destinations-', 'verify_destinations.py'), ('Regression', 'feedback-run-', 'verify_feedback_evidence.py')]:
    text = (reg / f'stage53-{action}.log').read_text(encoding='utf-8-sig')
    path = Path(re.search(r'D:/[^\r\n]*evidence/' + prefix + r'[a-f0-9-]+', text)[0])
    run(tool, path, *(['--loading'] if action == 'Test' else []))
run('measure_feedback043.py')
run('verify_feedback040_generation.py')
run('verify_feedback040.py')
run('verify_feedback027_schema.py')
shutil.copy2(ROOT / 'evidence/feedback027/schema.json', out / 'schema.json')
for path in list((ROOT / 'tools').glob('*040*.py')) + list((ROOT / 'tools').glob('*043*.py')):
    compile(path.read_text(encoding='utf-8-sig'), str(path), 'exec')
(out / 'tool-verification.json').write_text(json.dumps(dict(passed=True, commands=commands), ensure_ascii=False, indent=2), encoding='utf-8')
digest = hashlib.sha256((ROOT / 'build/next/Арт_ПроектОбменаДанными.epf').read_bytes()).hexdigest()
report = ROOT / 'docs/USER-FEEDBACK-040-044-REPORT.md'
text = report.read_text(encoding='utf-8-sig')
text = re.sub(r'SHA256 \*\*`[a-f0-9]{64}`\*\*', f'SHA256 **`{digest}`**', text)
text = text.replace('Недопустимый оператор без настроенного значения заменяется допустимым `equal`; настроенное значение подчиняется прежнему подтверждению очистки.', 'Ручной код оператора не исправляется автоматически; настроенное значение подчиняется прежнему подтверждению очистки.')
measurements = json.loads((out / 'measurements043.json').read_text(encoding='utf-8-sig'))
for size, count in [('small', 29), ('large', 189)]:
    for route, label in [(1, 'Одно перечисление'), (2, 'Все настроенные правила'), (3, 'Полная финальная проверка')]:
        s = measurements['schemas'][size]
        before = s['baseline']['medianMs']; after = s['current']['medianMs']
        row = f"|{count} объектов|{label}|{before[f'{route}-1']} / {before[f'{route}-2']}|{after[f'{route}-1']} / {after[f'{route}-2']}|"
        text = re.sub(r'^\|' + str(count) + r' объектов\|' + re.escape(label) + r'\|[^\n]+', row, text, flags=re.M)
marker = '## Итог разрешённых проверок окончательной EPF'
if marker not in text:
    text += '''

## Итог разрешённых проверок окончательной EPF

| Группа | Статус | Объём |
|---|---|---|
|040–044, серверные сервисы|PASS|Малая/большая схемы, отдельная matrix-лаборатория с ТЧ справочника; подписи, флажки, отборы, зависимости, целостность|
|Компиляция|PASS|Тонкий клиент, сервер, обработчики; формы не создавались|
|007–026 и 027–039|PASS|Регрессии на окончательном бинарном файле, включая три регистра и восемь массовых команд|
|5.3 / назначения / экспорт|PASS|7 групп / 18 групп / 27 экспортных групп; независимые проверки пакетов|
|Парная загрузка|PASS|8 маршрутов; 9 ZIP; 70 файлов журнала; постоянная карта, откат, повтор, восстановление|
|Регистраторы|PASS|43 разрешённых сценария: 1–44 кроме 40; каждый привязан к окончательной EPF|
|Roundtrip / генерация / статические ворота|PASS|Канонические выгрузки и авторские модули; 38 производных файлов без различий|
|Управляемые формы и ЗУП|NOT RUN|Ручная инструкция; синтетические PASS не доказывают работу окон и расчёт среднего|
|P12|BLOCKED в соответствующем сценарии|Ограничение платформы сохранено; обход/аварийный Test=40 не выполнялись|
|A05|NOT RUN|Двухсеансовая гонка не повторялась|

Первый полный прогон отдельной предварительной EPF также сохранён. Затем при финальном просмотре 042 удалена лишняя автозамена недопустимого ручного оператора в пустой строке. После пересборки все итоговые регрессии повторены заново с новым Case `final02`; PASS первой EPF не перенесены на новую. Отпечатки и два комплекта протоколов разделены.
'''
report.write_text(text, encoding='utf-8')
print(json.dumps(dict(passed=True, productSha256=digest, commands=len(commands)), ensure_ascii=False))
