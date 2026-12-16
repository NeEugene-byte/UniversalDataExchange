"""Structural boundaries and exact generated artifacts; does not open 1C forms."""
import hashlib
import json
import re
import xml.etree.ElementTree as ET
from pathlib import Path

R = Path(__file__).resolve().parents[1]
def read(p):
    return (R / p).read_text(encoding='utf-8-sig')
def blocks(p):
    return {m[1]: m[0] for m in re.finditer(r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)', read(p))}

f = blocks('src_next/forms/Проект.bsl')
n = blocks('src_next/forms/МастерПравила.bsl')
b = blocks('src_next/modules/ФоноваяЗагрузкаБСП.bsl')
p = blocks('src_next/modules/ПроекцияЗагрузки.bsl')
e = blocks('src_next/core/ИсполнениеЗагрузки.bsl')
processor = 'src_next/epf/Арт_ПроектОбменаДанными'
xml = ET.fromstring(read(processor + '/Forms/Арт_Форма/Ext/Form.xml'))
ns = {'f': 'http://v8.1c.ru/8.3/xcf/logform'}
attributes = {a.attrib['name'] for a in xml.findall('./f:Attributes/f:Attribute', ns)}
checks = {
    'no_full_plan_attribute': 'ПланЗагрузкиJSON' not in attributes and 'ПланЗагрузкиJSON' not in read('src_next/forms/Проект.bsl'),
    'generated_project_exact': read('src_next/forms/Проект.bsl') == read(processor + '/Forms/Арт_Форма/Ext/Form/Module.bsl'),
    'generated_master_exact': read('src_next/forms/МастерПравила.bsl') == read(processor + '/Forms/Арт_МастерПравила/Ext/Form/Module.bsl'),
    'summary_and_page_attributes': {'СводкаЗагрузки', 'СопоставленияЗагрузки', 'АдресПроекцииЗагрузки', 'ФазаФонаЗагрузки'} <= attributes,
    'navigation_client_only': 'ТекущаяСтраница =' in n['ВыполнитьНавигациюПолей'] and 'ТекущаяСтраница =' not in n['ПодготовитьНавигациюПолейНаСервере'],
    'navigation_data_before_step': n['ПодготовитьНавигациюПолейНаСервере'].index('ЗагрузитьСтраницуНаСервере(') < n['ПодготовитьНавигациюПолейНаСервере'].index('ТекущийШагМастера = Контекст.page'),
    'page_bound_and_indexed': 'Смещение + 199' in p['ПорцияПроекцииЗагрузки'] and 'Проекция.index.Получить' in p['ПорцияПроекцииЗагрузки'],
    'page_no_plan_parse': 'ПрочитатьПлан' not in p['ПорцияПроекцииЗагрузки'] and 'ПодготовитьЗагрузку' not in f['ПолучитьПорциюЗагрузкиНаСервере'],
    'batch_presentations': 'ПРЕДСТАВЛЕНИЕ(Ссылка)' in p['ПредставленияПорцииЗагрузки'] and 'Ссылка В (&Ссылки)' in p['ПредставленияПорцииЗагрузки'],
    'manual_full_key_and_dirty': 'Проекция.keys.Получить(Ключ)' in p['ИзменитьРучноеРешениеЗагрузки'] and 'Проекция.dirty = Истина' in p['ИзменитьРучноеРешениеЗагрузки'],
    'execution_reads_saved_revision': all(x in p['ПланДляЗаписиИнтерфейса'] for x in ('Проекция.dirty', 'ПрочитатьПланЗагрузки', 'План.planId <> Описание.planId')),
    'selection_read_only': 'ФормаВыбора.ТолькоПросмотр = Истина' in f['ВыбратьЦельЗагрузки'],
    'bsp_binary_and_forced_background': all(x in b['НачатьФоновуюЗагрузкуБСП'] for x in ('Описание.Данные = ДанныеEPF', 'ЗапуститьВФоне = Истина', 'ЗапуститьНеВФоне = Ложь', 'ОжидатьЗавершение = 0')),
    'worker_requires_separate_session': b['ВыполнитьФоновуюЗагрузку'].index('ПолучитьФоновоеЗадание()') < b['ВыполнитьФоновуюЗагрузку'].index('ПодготовитьЗагрузкуПроектаNext('),
    'worker_uses_existing_executor': 'ВыполнитьЗагрузкуNext(План, Контекст.descriptor.planId, Контекст)' in b['ВыполнитьФоновуюЗагрузку'],
    'no_forced_cancellation_or_cleanup': not re.search(r'УдалитьФайлы|\.Отменить\(', read('src_next/modules/ФоноваяЗагрузкаБСП.bsl')),
    'stop_before_unit_transaction': e['ВыполнитьПланЗагрузки'].index('ОстановкаЗагрузкиЗапрошена(') < e['ВыполнитьПланЗагрузки'].index('СохранитьЕдиницуЗагрузки('),
    'no_stop_inside_transaction': 'ОстановкаЗагрузки' not in e['СохранитьЕдиницуЗагрузки'],
    'persistent_reconnect': all(x in b for x in ('ОткрытьЗапускЗагрузки', 'ПолучитьФоновуюЗагрузкуБСП', 'ПроверитьНезавершенныеЗапускиЗагрузки')),
    'no_global_safety_changes': not re.search(r'Установить(?:ПривилегированныйРежим|БезопасныйРежим|ОтключениеБезопасногоРежима)', read('src_next/modules/ФоноваяЗагрузкаБСП.bsl')),
}
result = {'passed': all(checks.values()), 'checks': checks, 'formsOpened': False,
          'realBsp': 'NOT RUN', 'realZup': 'NOT RUN',
          'productSha256': hashlib.sha256((R / 'build/next/Арт_ПроектОбменаДанными.epf').read_bytes()).hexdigest()}
out = R / 'evidence/loading047/static.json'
out.parent.mkdir(exist_ok=True)
out.write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps(result, ensure_ascii=False))
assert result['passed']
