"""Current-iteration static gates. UI behavior is deliberately not inferred."""
import hashlib
import json
import re
import subprocess
from pathlib import Path
import xml.etree.ElementTree as ET
from generate_next import ROOT

BASE = '72149f259bdd9965d7f05f34d9394b7387602a56'
OUT = ROOT / 'evidence/stage6-7-registrar-feedback007-20261215-01'
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
def source(path):
    return (ROOT / path).read_text(encoding='utf-8-sig')
pattern = re.compile(r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)')
checks = {}
rows = subprocess.check_output(['git', 'ls-tree', '-r', '-z', BASE, '--', 'src', 'schemas', 'releases'], cwd=ROOT).split(b'\0')
protected = {}
for row in rows:
    if not row:
        continue
    info, name = row.split(b'\t', 1)
    name = name.decode('utf-8')
    original = subprocess.check_output(['git', 'cat-file', 'blob', info.split()[2].decode()], cwd=ROOT)
    protected[name] = (ROOT / name).read_bytes() == original
checks['historical_sources_schemas_deliveries_unchanged'] = all(protected.values())
checks['head_matches'] = subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT).decode().strip() == BASE
missing_elements, missing_handlers = {}, {}
for path in (ROOT / 'src_next/epf').rglob('Form.xml'):
    module = path.parent / 'Form/Module.bsl'
    text = module.read_text(encoding='utf-8-sig')
    tree = ET.parse(path)
    names = {node.attrib['name'] for node in tree.iter() if 'name' in node.attrib}
    definitions = {m[1].casefold() for m in pattern.finditer(text)}
    actions = {node.text for node in tree.iter() if node.tag.endswith('}Action') or node.tag.endswith('}Event')}
    actions |= set(re.findall(r'(?:ОписаниеОповещения|УстановитьДействие)\([^\n]*?"(\w+)"\s*\)',text))
    missing_handlers[str(path.relative_to(ROOT))] = sorted(a for a in actions if a and a.casefold() not in definitions)
    dynamic = set(re.findall(r'Элементы\.Добавить\("(\w+)"', text))
    direct = set(re.findall(r'Элементы\.(\w+)', text)) - {'Добавить','Удалить','Найти','Переместить'}
    missing_elements[str(path.relative_to(ROOT))] = sorted(direct - names - dynamic)
checks['handlers_exist'] = not any(missing_handlers.values())
checks['literal_form_elements_exist'] = not any(missing_elements.values())
project = source('src_next/forms/Проект.bsl')
blocks = {m[1]:m[0] for m in pattern.finditer(project)}
checks['ordinary_refresh_has_no_static_validation'] = not re.search(r'ПроверитьПравила(?:Проекта|Адресно)\(', blocks['ОбновитьПроектНаСервере'])
checks['show_has_no_validation'] = 'ПроверитьПравила' not in blocks['ПоказатьДиагностикуНаСервере']
checks['wizard_refresh_is_partial'] = 'ОбновитьПроектНаСервере(Ложь)' in blocks['ПрименитьРезультатМастераНаСервере']
checks['full_export_gate_retained'] = source('src_next/modules/ПодготовкаПроекта.bsl').count('Диагностика = ПроверитьПравилаПроекта(Корень, ИмяНабора, ПравилаJSON)') >= 2
schema = json.loads(source('src_next/schemas/contracts.schema.json'))['$defs']
checks['parameter_one_type_only'] = schema['parameterType']['properties']['types']['maxItems'] == 1
checks['field_compound_types_retained'] = schema['typeDescription']['properties']['types'].get('maxItems', 2) > 1
checks['compact_parameter_no_pages'] = not any(n.tag.endswith('}Pages') for n in ET.parse(ROOT/'src_next/epf/Арт_ПроектОбменаДанными/Forms/Арт_Параметр/Ext/Form.xml').iter())
manifest = json.loads(source('src_next/core-manifest.json'))
checks['manifest_matches_canonical'] = all(sha(ROOT / row['path']) == row['sha256'] for row in manifest['modules'])
master = source('src_next/forms/МастерПравила.bsl')
activation = next(m[0] for m in pattern.finditer(master) if m[1] == 'ПоляПриАктивизацииСтроки')
checks['001_activation_guard_preserved'] = activation.index('КонтекстСтрокиПолей = Новый Структура') < activation.index('Попытка ОбновитьВариантыПравилСсылкиНаСервере')
checks['P12_numeric_resource_guard'] = 'load.set.resource.type' in source('src_next/modules/ЗагрузкаNext.bsl')
checks['A06_A14_preserved'] = 'load.ambiguous' in source('src_next/core/ИсполнениеЗагрузки.bsl') and 'ПроверитьСохраненныйПланЗагрузки(План)' in source('src_next/modules/ЗагрузкаNext.bsl')
result = dict(passed=all(checks.values()), baseline=BASE, checks=checks, protectedFiles=len(protected), protectedDifferences=[p for p,v in protected.items() if not v], missingElements=missing_elements, missingHandlers=missing_handlers, productSha256=sha(ROOT/'build/next/Арт_ПроектОбменаДанными.epf'), uiStatus='NOT RUN')
OUT.mkdir(parents=True,exist_ok=True)
(OUT/'static.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False,indent=2))
raise SystemExit(0 if result['passed'] else 1)
