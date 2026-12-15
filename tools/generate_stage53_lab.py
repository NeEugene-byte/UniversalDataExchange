"""Fresh synthetic lab with a server-side programmatic EPF driver. No forms."""
import json
import re
import sys
import uuid
from pathlib import Path
from generate_stage52_lab import generate
from generate_next import ROOT, document, uid, write


def prepare(destination, evidence):
    generate(destination)
    # Own synthetic target: exercise a genuinely compound reference field.
    employee = destination / 'Catalogs/Арт_СотрудникиЭтап4.xml'
    employee_text = employee.read_text(encoding='utf-8-sig')
    original = '<Name>ФизическоеЛицо</Name><Type><v8:Type>cfg:CatalogRef.Арт_ЛицаЭтап4</v8:Type></Type>'
    assert original in employee_text
    write(employee, employee_text.replace(original, '<Name>ФизическоеЛицо</Name><Type><v8:Type>cfg:CatalogRef.Арт_ЛицаЭтап4</v8:Type><v8:Type>cfg:CatalogRef.Арт_ОрганизацииЭтап4</v8:Type></Type>'))
    evidence.mkdir(parents=True, exist_ok=False)
    configuration = destination / 'Configuration.xml'
    text = configuration.read_text(encoding='utf-8-sig')
    for folder, kind, original_name, new_name in (
        ('InformationRegisters', 'InformationRegister', 'Арт_Значения', 'Арт_Значения002'),
        ('Constants', 'Constant', 'Арт_ТекстЭтап4', 'Арт_Текст002'),
        ('Documents', 'Document', 'Арт_Регистратор', 'Арт_Регистратор002'),
    ):
        original_text = (destination / folder / (original_name + '.xml')).read_text(encoding='utf-8-sig')
        assert 'ClassId' not in original_text
        cloned = original_text.replace(original_name, new_name)
        cloned = re.sub(r'[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}',
                        lambda match: str(uuid.uuid5(uuid.NAMESPACE_URL, 'ude-002/' + match[0])), cloned)
        write(destination / folder / (new_name + '.xml'), cloned)
        text = text.replace('<ChildObjects>', f'<ChildObjects><{kind}>{new_name}</{kind}>', 1)
    text = text.replace('<ChildObjects>', '<ChildObjects><CommonModule>Арт_ПрограммныеПроверки</CommonModule>', 1)
    write(configuration, text)
    write(destination / 'CommonModules/Арт_ПрограммныеПроверки.xml', document(
        f'<CommonModule uuid="{uid("stage53-server-driver")}"><Properties>'
        '<Name>Арт_ПрограммныеПроверки</Name><Global>false</Global>'
        '<ClientManagedApplication>false</ClientManagedApplication><Server>true</Server>'
        '<ExternalConnection>false</ExternalConnection><ClientOrdinaryApplication>false</ClientOrdinaryApplication>'
        '<ServerCall>true</ServerCall><Privileged>false</Privileged>'
        '<ReturnValuesReuse>DontUse</ReturnValuesReuse></Properties></CommonModule>'))
    output = str(evidence / 'runtime.txt').replace('"', '""')
    product = str(ROOT / 'build/next/Арт_ПроектОбменаДанными.epf').replace('"', '""')
    tests = str(ROOT / 'build/next/Арт_ПроектОбменаДаннымиТесты.epf').replace('"', '""')
    write(destination / 'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl', f'''
Процедура Прогнать(Режим) Экспорт
    Журнал = Новый ЗаписьТекста("{output}", КодировкаТекста.UTF8);
    Попытка
        Защита = Новый ОписаниеЗащитыОтОпасныхДействий;
        Защита.ПредупреждатьОбОпасныхДействиях = Ложь;
        Продукт = ВнешниеОбработки.Создать("{product}", Ложь, Защита);
        Продукт.ЗначениеИзJSON("{{}} ");
        Журнал.ЗаписатьСтроку("CREATE_PRODUCT|PASS|server-native-create;no-forms;no-security-dialog-automation");
        Если Режим = "product" Тогда
            КаталогПродукта = "{str(evidence).replace(chr(92), '/')}" + "/product-smoke-" + Строка(Новый УникальныйИдентификатор);
            СоздатьКаталог(КаталогПродукта); Продукт.СоздатьПроектОбмена(КаталогПродукта, "Продукт53");
            Приемник = Продукт.Поле(Продукт.ДобавитьПрофильПроекта(КаталогПродукта, "target", "Приёмник"), "participantId");
            Документ = Продукт.СохранитьСхемуПриемникаПроекта(КаталогПродукта, Приемник);
            Источник = Продукт.Поле(Продукт.ДобавитьПрофильПроекта(КаталогПродукта, "source", "Источник"), "participantId");
            Правила = Продукт.СоздатьПравила(Источник, Приемник);
            Правила = Продукт.СоздатьПравилоМастера(Продукт.JSONИзЗначения(Правила), Продукт.JSONИзЗначения(Документ), "Константа.Арт_ТекстЭтап4", "Константа.Арт_ТекстЭтап4", "auto");
            Правила = Продукт.СохранитьПравилаПроекта(КаталогПродукта, "Продукт", Продукт.JSONИзЗначения(Правила)); ПравилаJSON = Продукт.JSONИзЗначения(Правила);
            До = Константы.Арт_ТекстЭтап4.Получить();
            Задание = Продукт.НачатьПодготовкуПроекта(КаталогПродукта, "Продукт", ПравилаJSON, "Пакет", 20, 2097152);
            Для Шаг = 1 По 100 Цикл Если Задание.core.phase <> "read" Тогда Прервать; КонецЕсли; Задание = Продукт.ПродолжитьПодготовкуПроекта(Задание); КонецЦикла;
            Если Задание.core.phase <> "ready" Тогда ВызватьИсключение НСтр("ru='Продуктовая подготовка не завершена.'"); КонецЕсли;
            Отчет = Продукт.ОпубликоватьПакетПроекта(Задание, КаталогПродукта, "Продукт", ПравилаJSON, "Пакет", 20, 2097152);
            Продукт.ПроверитьПакет(Отчет.path, Источник, Приемник);
            Если До <> Константы.Арт_ТекстЭтап4.Получить() Тогда ВызватьИсключение НСтр("ru='Экспорт изменил константу.'"); КонецЕсли;
            Журнал.ЗаписатьСтроку("PRODUCT_ZIP|" + Отчет.path);
            Журнал.ЗаписатьСтроку("PRODUCT|PASS|actual-product-EPF;export;ZIP;native-reader;constant-unchanged");
        ИначеЕсли Режим <> "probe" Тогда
            Проверки = ВнешниеОбработки.Создать("{tests}", Ложь, Защита);
            Если Режим = "regression" Тогда
                Проверки.ПодготовитьФикстуруЭтап53();
                Каталог = Проверки.ПроверитьОбратнуюСвязь();
                Журнал.ЗаписатьСтроку("REGRESSION_EVIDENCE|" + Каталог);
            ИначеЕсли Режим = "destinations" Тогда
                ОтчетПроверок = Проверки.ПроверитьМножественныеПравила53(); Журнал.ЗаписатьСтроку(ОтчетПроверок);
                Если СтрНайти(ОтчетПроверок, "END|FAIL|") > 0 Тогда ВызватьИсключение НСтр("ru='Проверки назначений не пройдены; см. протокол.'"); КонецЕсли;
            Иначе
                ОтчетПроверок = Проверки.ПроверитьДоработкиЭтап53();
                Журнал.ЗаписатьСтроку(ОтчетПроверок);
                Если СтрНайти(ОтчетПроверок, "END|FAIL|") > 0 Тогда ВызватьИсключение НСтр("ru='Проверки 5.3 не пройдены; см. протокол.'"); КонецЕсли;
            КонецЕсли;
        КонецЕсли;
        Журнал.ЗаписатьСтроку("END|PASS|" + Режим);
    Исключение
        Журнал.ЗаписатьСтроку("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке()));
    КонецПопытки;
    Журнал.Закрыть();
КонецПроцедуры
''')
    write(destination / 'Ext/ManagedApplicationModule.bsl', '''
Процедура ПередНачаломРаботыСистемы(Отказ)
    Арт_ПрограммныеПроверки.Прогнать(ПараметрЗапуска);
    Отказ = Истина;
КонецПроцедуры
''')
    (evidence / 'environment.json').write_text(json.dumps({
        'configuration': str(destination), 'product': product, 'tests': tests,
        'mechanism': 'ManagedApplication.BeforeStart -> non-privileged server common module -> ExternalDataProcessors.Create; no forms',
        'moduleTrust': 'UnsafeOperationProtectionDescription.UnsafeOperationWarnings=False only for the two fixed own EPF paths in this generated synthetic configuration; no global or user setting changes',
        'globalSecurityChanges': False, 'attempts': 1}, ensure_ascii=False, indent=2), encoding='utf-8')


if __name__ == '__main__':
    prepare(Path(sys.argv[1]).resolve(), Path(sys.argv[2]).resolve())


