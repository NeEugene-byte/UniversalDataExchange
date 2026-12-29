"""Native synthetic query laboratory; never opens a form or external processor."""
import re
import subprocess
import sys
from pathlib import Path
from generate_stage52_lab import generate
from generate_next import ROOT, NAME, document, uid, write

case = sys.argv[1]
config = ROOT / f'build/query-single-{case}'
out = ROOT / f'evidence/query-single-{case}'
out.mkdir(parents=True, exist_ok=False)
generate(config)
name = 'Арт_ПроверкаЕдинственногоРезультата'
path = config / 'Configuration.xml'
write(path, path.read_text(encoding='utf-8-sig').replace('<ChildObjects>', f'<ChildObjects><DataProcessor>{name}</DataProcessor><CommonModule>Арт_ПроверкиЗапросов</CommonModule>', 1))
generated = ''.join(f'<xr:GeneratedType name="DataProcessor{kind}.{name}" category="{kind}"><xr:TypeId>{uid(name+kind)}</xr:TypeId><xr:ValueId>{uid(name+kind+"value")}</xr:ValueId></xr:GeneratedType>' for kind in ('Object', 'Manager'))
write(config / f'DataProcessors/{name}.xml', document(f'<DataProcessor uuid="{uid(name)}"><InternalInfo>{generated}</InternalInfo><Properties><Name>{name}</Name></Properties><ChildObjects/></DataProcessor>'))
source = (ROOT / f'src_next/epf/{NAME}/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig') if case != 'probe' else ''
revision = sys.argv[2] if len(sys.argv) > 2 and sys.argv[2] else None
if revision:
    if not re.fullmatch(r'[0-9a-f]{7,40}', revision) or not case.startswith('composition-'):
        raise ValueError('Ожидался хеш эталонной редакции для теста состава')
    source = subprocess.check_output(
        ['git', 'show', f'{revision}:src_next/epf/{NAME}/Ext/ObjectModule.bsl'], cwd=ROOT
    ).decode('utf-8-sig')
test = (ROOT / ('tests/query_single/ПробаAPI.bsl' if case == 'probe' else 'tests/query_single/Проверки.bsl')).read_text(encoding='utf-8-sig')
if case != 'probe':
    test += '\n' + (ROOT / 'tests/query_single/ПрототипВременныхТаблиц.bsl').read_text(encoding='utf-8-sig')
composition_call = ''
if case.startswith('composition-'):
    volume = '600' if case.startswith('composition-large-') else '120'
    test += '\n' + (ROOT / 'tests/query_single/Состав.bsl').read_text(encoding='utf-8-sig').replace(
        '@OUT@', out.as_posix()).replace('@VOLUME@', volume)
    feedback = (ROOT / 'tests/feedback/ПроверкиРегрессии.bsl').read_text(encoding='utf-8-sig')
    for method in ('ДобавитьНаборОбратнойСвязи', 'ПроверитьДочерниеНаборыОбратнойСвязи'):
        test += '\n' + re.search(
            rf'(?ms)^(?:Функция|Процедура) {method}\(.*?^Конец(?:Функции|Процедуры)', feedback
        )[0] + '\n'
    composition_call = f'Обработки.{name}.Создать().ПроверитьСоставЭкспорта(Журнал, {"Истина" if revision else "Ложь"});'
write(config / f'DataProcessors/{name}/Ext/ObjectModule.bsl', source + '\n' + test)
write(config / 'CommonModules/Арт_ПроверкиЗапросов.xml', document(f'<CommonModule uuid="{uid(name+"driver")}"><Properties><Name>Арт_ПроверкиЗапросов</Name><Global>false</Global><ClientManagedApplication>false</ClientManagedApplication><Server>true</Server><ExternalConnection>false</ExternalConnection><ClientOrdinaryApplication>false</ClientOrdinaryApplication><ServerCall>true</ServerCall><Privileged>false</Privileged><ReturnValuesReuse>DontUse</ReturnValuesReuse></Properties></CommonModule>'))
write(config / 'CommonModules/Арт_ПроверкиЗапросов/Ext/Module.bsl', f'''Процедура Прогнать() Экспорт
    Журнал = Новый ЗаписьТекста("{out.as_posix()}/runtime.txt", КодировкаТекста.UTF8);
    Попытка
        Обработки.{name}.Создать().ПроверитьЕдинственныйРезультат(Журнал);
        {composition_call}
        Журнал.ЗаписатьСтроку("END|PASS|query-single");
    Исключение Журнал.ЗаписатьСтроку("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке())); КонецПопытки;
    Журнал.Закрыть();
КонецПроцедуры
''')
write(config / 'Ext/ManagedApplicationModule.bsl', 'Процедура ПередНачаломРаботыСистемы(Отказ)\n    Арт_ПроверкиЗапросов.Прогнать(); Отказ = Истина;\nКонецПроцедуры\n')
