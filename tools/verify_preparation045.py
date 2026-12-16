"""Current structural safety gates; native and UI acceptance remain separate."""
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path
from xml.etree import ElementTree as ET
from generate_next import ROOT

OUT=Path(sys.argv[1]) if len(sys.argv)>1 else ROOT/'evidence/preparation045'
OUT.mkdir(parents=True,exist_ok=True)
def read(name): return (ROOT/name).read_text(encoding='utf-8-sig')
def blocks(name):
    return {m[1]:m[0] for m in re.finditer(r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)',read(name))}
master=blocks('src_next/forms/МастерПравила.bsl')
project=blocks('src_next/forms/Проект.bsl')
preparation=blocks('src_next/modules/ПодготовкаПроекта.bsl')
checks={}
checks['no_back_next_commands']=all(n not in master for n in ('Назад','Далее','ПерейтиКШагу'))
checks['navigation_no_field_apply']=all('ПрименитьПоляНаСервере' not in master[n] for n in ('ШагиПриСменеСтраницы','ВыполнитьНавигациюПолей','ПроверитьЗависимости','ПроверитьЗависимостиНаСервере','ИсключитьПоле','ВыбранныйНаборПолейПриИзменении'))
checks['navigation_finishes_edit']='ЗакончитьРедактированиеСтроки(Ложь)' in master['ЗапроситьНавигациюПолей']
checks['navigation_discard_confirmation']='ПоляИзменены' in master['ЗапроситьНавигациюПолей'] and 'КодВозвратаДиалога.Да' in master['ПослеНавигацииПолей']
checks['apply_rollback']='ЧерновикПравилJSON = ПрежнийЧерновик' in master['ПрименитьПоляНаСервере'] and 'ЗначениеВРеквизитФормы(ВведенныеПоля' in master['ПрименитьПоляНаСервере']
checks['finish_explicit_apply']='ПрименитьТекущийШагНаСервере' in master['Применить'] and 'ПоляИзменены' in master['ПрименитьТекущийШагНаСервере']
checks['no_empty_mass_dirty']='Если Изменено Тогда' in master['ВыполнитьМассовоеДействие']
checks['delete_child_only']='tablePart,registerSet' in read('src_next/modules/ИсключениеНаборов.bsl') and 'ЗначениеИзJSON(ПравилаJSON)' in read('src_next/modules/ИсключениеНаборов.bsl')
checks['shared_static_contract']='ПроверитьСтатическийКонтрактНабора(Правила, Правило, Набор)' in read('src_next/core/ВыгрузкаЗапросами.bsl') and 'ПроверитьСтатическийКонтрактНабора' in preparation['ПроверитьПравилаПроекта']
start=preparation['ИнициализироватьПодготовкуПроекта']
checks['early_saved_gate']=start.index('ПроверитьСохраненнуюРедакциюПодготовки') < start.index('ПроверитьПравилаПроекта(')
checks['all_static_diagnostics']='staticDiagnostics' in start and 'СнимокДиагностикиПроекта(Диагностика)' in start
checks['stop_blocking_data_errors']='Задание.core.phase = "failed"' in preparation['ПродолжитьЯдроПодготовкиПроекта'] and 'terminalException' in preparation['ПродолжитьЯдроПодготовкиПроекта']
checks['publication_guard']=preparation['ОпубликоватьПакетПроекта'].index('Задание.core.phase <> "ready"') < preparation['ОпубликоватьПакетПроекта'].index('ПроверитьПравилаПроекта')
checks['no_full_refresh_per_batch']='ОбновитьПроектНаСервере' not in project['ПродолжитьПодготовкуНаСервере']
checks['compact_diagnostics_refresh']='ФактическаяДиагностикаJSON = НовыйСнимок Тогда Возврат' in project['ОбновитьДиагностикуПодготовкиНаСервере']
checks['diagnostic_code_form_column']='name="ДиагностикаКод"' in read('src_next/epf/Арт_ПроектОбменаДанными/Forms/Арт_Форма/Ext/Form.xml')
checks['no_false_background_claim']='ФоновыеЗадания.Выполнить' not in read('src_next/forms/Проект.bsl')
checks['no_historical_source_changes']=not subprocess.check_output(['git','diff','--name-only','--','src'],cwd=ROOT,text=True).strip()
checks['diff_whitespace']=subprocess.run(['git','diff','--check'],cwd=ROOT,capture_output=True).returncode == 0
paths=list((ROOT/'src_next/epf').rglob('*.xml'))
for path in paths: ET.parse(path)
checks['generated_xml_parsed']=True
def snapshot():
    paths=list((ROOT/'src_next/epf').rglob('*'))+list((ROOT/'src_next/schemas').rglob('*'))+[ROOT/'src_next/core-manifest.json',ROOT/'src_next/dependency-manifest.json']
    return {str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths if p.is_file()}
before=snapshot()
subprocess.run([sys.executable,str(ROOT/'tools/generate_next.py')],cwd=ROOT,check=True)
checks['generation_reproducible']=before==snapshot()
result=dict(passed=all(checks.values()),checks=checks,xmlFiles=len(paths),formsOpened=False,note='Source safety gates and XML/generation integrity; not runtime UI tests.')
(OUT/'static.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False))
assert result['passed']
