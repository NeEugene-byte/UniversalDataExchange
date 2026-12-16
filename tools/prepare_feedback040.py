"""Own headless labs for 040-044. No form entry points; no historical aggregate."""
import sys
import re
from generate_next import ROOT, write
from generate_registrar_lab import generate, clone

case, size = sys.argv[1:3]
assert case.startswith('feedback040-') and size in ('small', 'large', 'matrix')
config = ROOT / f'build/registrar-config-{case}'
if not config.exists():
    generate(case)
    if size == 'matrix':
        document = (config / 'Documents/Арт_Регистратор.xml').read_text(encoding='utf-8-sig')
        part = re.search(r'<TabularSection uuid=.*?</TabularSection>', document, re.S)[0]
        part = clone(part, 'Арт_СтрокиЭтап5', 'Арт_Строки040')
        part = part.replace('DocumentTabularSection', 'CatalogTabularSection').replace('Арт_Регистратор', 'Арт_ОрганизацииЭтап4')
        path = config / 'Catalogs/Арт_ОрганизацииЭтап4.xml'
        text = path.read_text(encoding='utf-8-sig')
        assert '</ChildObjects></Catalog>' in text
        write(path, text.replace('</ChildObjects></Catalog>', part + '</ChildObjects></Catalog>'))
    if size == 'large':
        path = config / 'Configuration.xml'
        text = path.read_text(encoding='utf-8-sig')
        original = (config / 'Enums/Арт_ТестовыеЗначения.xml').read_text(encoding='utf-8-sig')
        for i in range(160):
            name = f'Арт_Неиспользуемое{i:03}'
            write(config / f'Enums/{name}.xml', clone(original, 'Арт_ТестовыеЗначения', name))
            text = text.replace('<ChildObjects>', f'<ChildObjects><Enum>{name}</Enum>', 1)
        write(path, text)
source = (ROOT / 'tests/registrar/ПлатформенныеЭксперименты67.bsl').read_text(encoding='utf-8-sig')
source = source.replace('Процедура Прогнать(Режим) Экспорт', 'Процедура Прогнать(Режим) Экспорт\n    Прогнать040(Режим); Возврат;')
source += '\n' + (ROOT / 'tests/registrar/ПродуктовыеПроверки67.bsl').read_text(encoding='utf-8-sig')
source += '\n' + (ROOT / 'tests/feedback/Коррекция040.bsl').read_text(encoding='utf-8-sig')
master = (ROOT / 'src_next/forms/МастерПравила.bsl').read_text(encoding='utf-8-sig')
handler = re.search(r'(?ms)^Процедура ФлажокПоляПриИзменении\([^\n]*\n.*?^КонецПроцедуры', master)[0]
# This native extraction checks flag invariants only. Form dirty-state behavior is
# covered by the current source gates and manual acceptance, without opening forms.
handler = handler.replace('    ПоляПриИзменении(Элемент);\n', '')
handler = handler.replace('Процедура ФлажокПоляПриИзменении(Элемент)', 'Процедура КлиентскийФлажок041(Данные, ИмяЭлемента)')
handler = handler.replace('    Данные = Элементы.Поля.ТекущиеДанные; Если Данные = Неопределено Тогда Возврат; КонецЕсли;', '    Если Данные = Неопределено Тогда Возврат; КонецЕсли;')
handler = handler.replace('Элемент.Имя', 'ИмяЭлемента')
source += '\n' + handler
write(ROOT / f'evidence/stage6-7-registrar-{case}/handler041-adapted.bsl', handler)
for name in ('НастроитьОграниченияЯчеек', 'ОграничитьЯчейку'):
    body = re.search(r'(?ms)^Процедура ' + name + r'\([^\n]*\n.*?^КонецПроцедуры', master)[0]
    body = body.replace('НастроитьОграниченияЯчеек()', 'НастроитьОграниченияЯчеек041(УсловноеОформление)')
    body = body.replace('ОграничитьЯчейку(', 'ОграничитьЯчейку041(УсловноеОформление, ')
    source += '\n' + body
source = source.replace('@EVIDENCE@', (ROOT / f'evidence/stage6-7-registrar-{case}').as_posix())
source = source.replace('@PRODUCT@', (ROOT / 'build/next/Арт_ПроектОбменаДанными.epf').as_posix())
source = source.replace('@BASE040@', (ROOT / 'releases/user-feedback-027-039-20261215-01/UDE-Next.epf').as_posix())
source = source.replace('@ROOT@', ROOT.as_posix())
write(config / 'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl', source)
