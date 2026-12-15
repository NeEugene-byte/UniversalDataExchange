"""Extend reviewed 027 static gates without overwriting historical evidence."""
import json
from generate_next import ROOT

namespace = {}
source = (ROOT / 'tools/verify_feedback027.py').read_text(encoding='utf-8-sig')
source = source.replace("BASE='daf6898e6449a416838beff112ac3935dbfb9d9b'", "BASE='bd09dcc37ab47b57b3363d0aadb966f7538d991a'")
source = source.replace("OUT=ROOT/'evidence/feedback027'", "OUT=ROOT/'evidence/feedback040'")
exec(compile(source, 'verify_feedback027 reused gates', 'exec'), namespace)
result = namespace['result']
forms = namespace['forms']; read = namespace['read']; checks = result['checks']
dataset = forms['Набор']; master = forms['МастерПравила']; project = forms['Проект']
checks['040_no_table_json'] = 'JSONИзЗначения(РеквизитФормыВЗначение("ВиртуальныеСвязи"))' not in read('src_next/forms/Набор.bsl')
checks['040_shared_converter'] = 'СвязиДляПодписиНабора' in dataset['ПодписьНаСервере']
creation = dataset['ПриСозданииНаСервере']
checks['040_signature_after_context'] = creation.index('БазоваяПодписьЗапроса = ПодписьНаСервере()') > creation.index('НастроитьКонтекстНабора(ЭтотОбъект)')
checks['041_no_active_column_availability'] = '.Доступность' not in master['ПоляПриАктивизацииСтроки'] and 'Доступность' not in master['ОбновитьВариантыПравилСсылкиНаСервере']
checks['041_cell_readonly'] = 'ТолькоПросмотр' in master['ОграничитьЯчейку'] and master['НастроитьОграниченияЯчеек'].count('ОграничитьЯчейку(') == 7
checks['042_standard_choice'] = 'ОтборыПоле,ОтборыОператор,ОтборыИсточникЗначения,ОтборыОбщийПараметр' in master['ПриСозданииНаСервере']
checks['042_defaults'] = 'Данные.Оператор = "equal"; Данные.ИсточникЗначения = "literal"' in master['ОтборыПриНачалеРедактирования']
checks['042_no_manual_operator_coercion'] = 'Данные.Оператор =' not in master['ОбновитьОператорыОтбора']
checks['043_safe_default'] = 'ПолнаяПроверкаСхемы = Истина' in read('src_next/modules/ПодготовкаПроекта.bsl')
checks['043_manual_explicit'] = 'ПроверитьПравилаВручную' in project['ВыполнитьРучнуюДиагностику'] and 'Проверяемые, Ложь' in read('src_next/modules/АдреснаяДиагностика.bsl')
checks['043_final_calls_default'] = read('src_next/modules/ПодготовкаПроекта.bsl').count('Диагностика = ПроверитьПравилаПроекта(Корень, ИмяНабора, ПравилаJSON);') == 2
predicate = read('src_next/core/КартаМетаданныхПакета.bsl').split('Функция АктивноПолеПравилаПакета')[1].split('КонецФункции')[0]
checks['044_search_derived'] = '"search"' not in predicate and '"matchKeys"' in predicate
checks['044_flush_before_search'] = 'Если ПоляЗагружены Тогда ПрименитьПоляНаСервере()' in master['ПроверитьЗависимостиНаСервере']
checks['044_apply_normalizes_search'] = 'ОбновитьИндикаторыКлючей(Правила)' in read('src_next/modules/МастерПравила.bsl')
result['passed'] = all(checks.values())
(ROOT / 'evidence/feedback040/static.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps(dict(passed=result['passed'], checks=checks), ensure_ascii=False))
assert result['passed']
