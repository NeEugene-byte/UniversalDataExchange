"""Two fresh synthetic bases, owned hierarchy, exported shipping EPF API only."""
import sys, json, hashlib
from generate_stage52_lab import generate
from generate_next import ROOT, NAME, write, document, uid

case=sys.argv[1]
out=ROOT/f'evidence/uuid-timer053-transfer-{case}'
out.mkdir(parents=True,exist_ok=False)
product=ROOT/f'build/next/{NAME}.epf'
proof=dict(productSha256=hashlib.sha256(product.read_bytes()).hexdigest(),formsOpened=False,realBSP=False,realZUP=False)
test=(ROOT/'tests/uuid_timer053/Перенос.bsl').read_text(encoding='utf-8-sig')
test=test.replace('Продукт.ХешФайла(', 'Хеш053(')
test=test.replace('Продукт.ЗаписатьДокументПроекта(Проект, "input053.json", Паспорт);', '''Запись = Новый ЗаписьТекста(Проект + "/input053.json", КодировкаТекста.UTF8); Запись.Записать(Продукт.JSONИзЗначения(Паспорт)); Запись.Закрыть();''')
test=test.replace('Паспорт = Продукт.ПрочитатьДокументПроекта(Корень + "/project", "input053.json");', '''Чтение = Новый ЧтениеТекста(Корень + "/project/input053.json", КодировкаТекста.UTF8); Паспорт = Продукт.ЗначениеИзJSON(Чтение.Прочитать()); Чтение.Закрыть();''')
test+='''
Функция Хеш053(Путь)
    Хеш = Новый ХешированиеДанных(ХешФункция.SHA256); Хеш.ДобавитьФайл(Путь);
    Возврат НРег(ПолучитьHexСтрокуИзДвоичныхДанных(Хеш.ХешСумма));
КонецФункции
'''
for side in ('source','target'):
    config=ROOT/f'build/uuid-timer053-transfer-{case}-{side}'
    generate(config)
    p=config/'Catalogs/Арт_Этап2Группы.xml'
    write(p,p.read_text(encoding='utf-8-sig').replace('<CodeLength>', '<Owners><xr:Item xsi:type="xr:MDObjectRef">Catalog.Арт_ОрганизацииЭтап4</xr:Item></Owners><SubordinationUse>ToFoldersAndItems</SubordinationUse><CodeLength>',1))
    # This new owned fixture has no predefined items; the historical unowned
    # fixture's predefined item cannot acquire an owner during initialization.
    write(config/'Catalogs/Арт_Этап2Группы/Ext/Predefined.xml', '<?xml version="1.0" encoding="UTF-8"?><PredefinedData xmlns="http://v8.1c.ru/8.3/xcf/predef" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:type="CatalogPredefinedItems" version="2.18"/>')
    p=config/'Configuration.xml'
    write(p,p.read_text(encoding='utf-8-sig').replace('<ChildObjects>','<ChildObjects><CommonModule>Арт_Перенос053</CommonModule>',1))
    write(config/'CommonModules/Арт_Перенос053.xml',document(f'<CommonModule uuid="{uid("transfer053")}"><Properties><Name>Арт_Перенос053</Name><Global>false</Global><ClientManagedApplication>false</ClientManagedApplication><Server>true</Server><ExternalConnection>false</ExternalConnection><ClientOrdinaryApplication>false</ClientOrdinaryApplication><ServerCall>true</ServerCall><Privileged>false</Privileged><ReturnValuesReuse>DontUse</ReturnValuesReuse></Properties></CommonModule>'))
    call='ИсточникПереноса053' if side=='source' else 'ПриемникПереноса053'
    driver=f'''Процедура Прогнать() Экспорт
    Журнал = Новый ЗаписьТекста("{out.as_posix()}/runtime-{side}.txt", КодировкаТекста.UTF8);
    Попытка
        Защита = Новый ОписаниеЗащитыОтОпасныхДействий; Защита.ПредупреждатьОбОпасныхДействиях = Ложь;
        Продукт = ВнешниеОбработки.Создать("{product.as_posix()}", Ложь, Защита);
        {call}(Продукт, Журнал, "{out.as_posix()}");
        Журнал.ЗаписатьСтроку("END|PASS|transfer053-{side}");
    Исключение Журнал.ЗаписатьСтроку("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке())); КонецПопытки;
    Журнал.Закрыть();
КонецПроцедуры
'''
    write(config/'CommonModules/Арт_Перенос053/Ext/Module.bsl',driver+test)
    write(config/'Ext/ManagedApplicationModule.bsl','Процедура ПередНачаломРаботыСистемы(Отказ)\n Арт_Перенос053.Прогнать(); Отказ = Истина;\nКонецПроцедуры')
(out/'identity.json').write_text(json.dumps(proof,indent=2),encoding='utf-8')
