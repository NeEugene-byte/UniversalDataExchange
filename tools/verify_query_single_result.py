"""Independent source, generated code and published payload checks."""
import hashlib
import json
import re
import sys
import subprocess
from zipfile import ZipFile
from generate_next import ROOT, NAME

case = sys.argv[1] if len(sys.argv) > 1 else 'acceptance'
out = ROOT / f'evidence/query-single-{case}'
read = lambda p: (ROOT / p).read_text(encoding='utf-8-sig')
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
core = read('src_next/core/ПараметрыЗапросов.bsl')
product = read(f'src_next/epf/{NAME}/Ext/ObjectModule.bsl')
native = read(f'build/query-single-{case}/DataProcessors/Арт_ПроверкаЕдинственногоРезультата/Ext/ObjectModule.bsl')
blocks = lambda s: {m[1]: m[0] for m in re.finditer(r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)', s)}
b = blocks(core)
checks = {
    'native_has_exact_product_module': (ROOT / f'build/query-single-{case}/DataProcessors/Арт_ПроверкаЕдинственногоРезультата/Ext/ObjectModule.bsl').read_bytes().startswith((ROOT / f'src_next/epf/{NAME}/Ext/ObjectModule.bsl').read_bytes()),
    'structural_analysis': all(s in b['ОписаниеПакетаЗапроса'] for s in ('СхемаЗапроса', 'ПакетЗапросов', 'ТаблицаДляПомещения', 'ТаблицаДляДобавления')),
    'no_text_heuristic': not any(s in b['ОписаниеПакетаЗапроса'] for s in ('СтрРазделить', 'СтрНайти')),
    'one_execution': b['ПолучитьРезультатПровайдера'].count('.ВыполнитьПакет()') == 1,
    'fresh_manager_both_closures': b['ПолучитьРезультатПровайдера'].count('Новый МенеджерВременныхТаблиц') == 1 and b['ПолучитьРезультатПровайдера'].count('Менеджер.Закрыть()') == 2,
    'parameters_use_entire_text': 'НайтиПараметры()' in b['СвязатьПараметрыЗапроса'],
    'static_shared': 'ИндексЕдинственногоРезультатаЗапроса(Набор, Поле(Правило, "ruleId"))' in read('src_next/modules/СтатическийКонтрактНабора.bsl'),
    'no_duplicate_analysis_in_validation': 'ИндексЕдинственногоРезультатаЗапроса' not in read('src_next/modules/ПодготовкаПроекта.bsl'),
    'export_shared_context': 'ПолучитьРезультатПровайдера(Задача.dataset, Задание.queryParameters, Поле(Задача.rule, "ruleId"))' in read('src_next/core/ВыгрузкаЗапросами.bsl'),
    'no_new_form_or_schema': not subprocess.check_output(['git', 'diff', '--name-only', 'HEAD', '--', 'src_next/forms', 'src_next/schemas'], cwd=ROOT).strip(),
}
code = re.sub(r'"(?:[^"]|"")*"|//[^\n]*', '', native)
checks['no_windows_in_entire_native_module'] = not re.search(r'(?i)\b(ОткрытьФорму|ПолучитьФорму|СоздатьФорму|Вопрос|Предупреждение|ПоказатьВопрос|ПоказатьПредупреждение)\s*\(', code)
runtime = (out / 'runtime.txt').read_text(encoding='utf-8-sig')
checks['native_pass'] = 'END|PASS|query-single' in runtime and 'END|FAIL' not in runtime
zips = re.findall(r'^ZIP\|([^\r\n]+)', runtime, re.M)
checks['two_published_packages'] = len(zips) == 2
payloads = []
for path in zips:
    with ZipFile(path) as z:
        assert z.testzip() is None
        payloads.append({n: z.read(n) for n in z.namelist() if n.startswith('Data/')})
checks['published_payloads_identical'] = len(payloads) == 2 and payloads[0] == payloads[1]
checks['one_object_no_intermediate_rows'] = len(payloads) == 2 and all(sum(v.count(b'<Object ') for v in p.values()) == 1 for p in payloads)
result = dict(passed=all(checks.values()), checks=checks,
              productModuleSha256=sha(ROOT / f'src_next/epf/{NAME}/Ext/ObjectModule.bsl'),
              productSha256=sha(ROOT / f'build/next/{NAME}.epf'),
              tests='native wrapper contains unchanged full product module; existing regressions separately exercise EPF binaries',
              notRun=['managed forms', 'real BSP background', 'client-server', 'parallel sessions', 'real ZUP scenario'])
(out / 'verification.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps(result, ensure_ascii=False))
assert result['passed']
