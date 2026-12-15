"""One-time, reviewed adaptation of historical algorithms; src stays unchanged."""
import re
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
PATTERN = r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)'


def read(name, folder='src/modules'):
    return (ROOT / folder / (name + '.bsl')).read_text(encoding='utf-8-sig')


def write(name, text):
    (ROOT / 'src_next/core' / (name + '.bsl')).write_text(text, encoding='utf-8-sig', newline='\r\n')


def replace(text, old, new):
    assert old in text, old
    return text.replace(old, new)


def main():
    for name in ('ПакетноеСопоставление','ПредпросмотрПакета','ПредпросмотрСправочника','ПланЗаписиСправочников','ИсполнениеЗагрузки','ЖурналЗагрузки','ПодтверждениеСоответствий'):
        assert not (ROOT / 'src_next/core' / (name+'.bsl')).exists(), 'Do not overwrite adaptation'
    text=read('ПакетноеСопоставление')
    # Next treats predefined elements as ordinary references, never looks up names.
    start=text.index('    Если ЕстьПоле(Идентичность, "typedKey")')
    end=text.index('    Возврат Новый Структура', start)
    text=text[:start]+text[end:]
    start=text.index('    Если ПустаяСтрока(СтрокаДанных["predefinedName"])')
    end=text.index('    Если ЕстьПоле(СтрокаДанных["fields"], "ЭтоГруппа")',start)
    text=text[:start]+text[end:]
    text=text.replace('    Описание = ОписаниеСсылочногоТипаВыгрузки(ОписаниеТипаВКонтракте(ТипЗнч(Ссылка)));', '    Описание = ОписаниеСсылочногоТипаВыгрузки(ОписаниеТипаВКонтракте(ТипЗнч(Ссылка)));')
    text=replace(text,'            ИначеЕсли Не ПустаяСтрока(СтрокаДанных["predefinedName"]) Тогда\n                Имена.Добавить(СтрокаДанных["predefinedName"]); Продолжить;\n            ИначеЕсли Поле(СтрокаДанных["rule"], "uuidMatch") Тогда', '            Иначе')
    # Remove the old fallback-by-predefined-name branch.
    start=text.index('            ИначеЕсли Не ПустаяСтрока(СтрокаДанных["predefinedName"]) Тогда')
    end=text.index('            КонецЕсли;',start)
    # branch contains a nested If; consume its end plus the outer closing stays.
    text=text[:start]+text[end:]
    write('ПакетноеСопоставление',text)
    write('ПредпросмотрСправочника',read('ПредпросмотрСправочника').replace('"allowDeletionMarkChange"','"useExchangeLoading"'))
    text=read('ПланЗаписиСправочников')
    text=text.replace('        ПроверитьИсториюВиртуальныхКлючей(Хранилище.directory, Основание.rules);','')
    text=text.replace('                Если Не ПустаяСтрока(Запись.predefinedName) Тогда ОшибкаКонтракта("load.predefined", НСтр("ru=\'Автоматическое создание предопределённого элемента запрещено.\'")); КонецЕсли;','')
    text=text.replace('                Если Не ПустаяСтрока(Запись.predefinedName) И Операция.after.Количество() > 0 Тогда ОшибкаКонтракта("load.predefined", НСтр("ru=\'Изменение предопределённых объектов в этом исполнителе запрещено.\'")); КонецЕсли;','')
    text=text.replace('НайтиСправочникВыгрузки(Поле(Правило, "targetType"))','ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "targetType"))')
    text=text.replace('НайтиСправочникВыгрузки(Запись.targetType)','ОписаниеСсылочногоТипаВыгрузки(Запись.targetType)')
    text=text.replace('Если Имя = "ПометкаУдаления" И Не Поле(Правило, "allowDeletionMarkChange", Ложь) Тогда Продолжить; КонецЕсли;', '')
    text=text.replace('        ДобавитьКонстантыВПлан(План, Основание, Разрешенные);','        ДополнитьНаборамиПланNext(План, Основание, Разрешенные);\n        ДобавитьКонстантыВПлан(План, Основание, Разрешенные);')
    text=text.replace('Описание.ДлинаКода > 0','Лев(Запись.targetType, 11) = "Справочник." И Описание.ДлинаКода > 0')
    write('ПланЗаписиСправочников',text)
    text=read('ИсполнениеЗагрузки').replace('"allowExchangeLoading"','"useExchangeLoading"')
    text=text.replace('НайтиСправочникВыгрузки(Поле(Операция.target, "type"))','ОписаниеСсылочногоТипаВыгрузки(Поле(Операция.target, "type"))')
    text=text.replace('                Объект = ?(Операция.isGroup, Менеджер.СоздатьГруппу(), Менеджер.СоздатьЭлемент()); Объект.УстановитьСсылкуНового(Ссылка);','                Объект = НовыйОбъектЗаписиNext(Менеджер, Операция); Объект.УстановитьСсылкуНового(Ссылка);')
    text=text.replace('Если ПолитикаКодаЗагрузки(Операция.rule) = "generate" И Объект.Метаданные().ДлинаКода > 0 Тогда','Если Лев(Поле(Операция.target, "type"), 11) = "Справочник." И ПолитикаКодаЗагрузки(Операция.rule) = "generate" И Объект.Метаданные().ДлинаКода > 0 Тогда')
    text=text.replace('            Объект.Записать(); Записано = Записано + 1;', '            ЗаписатьОбъектИНаборыNext(Объект, Операция, План); Записано = Записано + 1;')
    text=text.replace('        Если Поле(Операция.target, "type") <> Поле(Источник.rule, "targetType")', '        ПроверитьНаборыОперацииNext(Операция, Источник, План);\n        Если Поле(Операция.target, "type") <> Поле(Источник.rule, "targetType")')
    write('ИсполнениеЗагрузки',text)
    text=read('ЖурналЗагрузки')
    text=text.replace('    Карта.Вставить("revision", Текущее.generation + 1); ПроверитьКонтракт("mappings", Карта);','    Карта.Вставить("revision", Текущее.generation + 1); ПроверитьКоллизииЦелейСоответствий(Карта); ПроверитьКонтракт("mappings", Карта);')
    write('ЖурналЗагрузки',text)
    write('ПодтверждениеСоответствий',read('ПодтверждениеСоответствий'))
    # Keep adapted exporter, append only the previously excluded loading helpers.
    text=read('КонстантыОбмена','src_next/core'); existing={m[1].casefold() for m in re.finditer(PATTERN,text)}
    for match in re.finditer(PATTERN,read('КонстантыОбмена')):
        if match[1].casefold() not in existing:
            text+='\n'+match[0]+'\n'
    text=text.replace('Схема, Правило, Правила); СтрокаКарты', 'Схема, Правило, Правила); СтрокаКарты')
    text=text.replace('Имя = Поле(Правило, "sourceType"); ТипПриемникаПоКарте(Имя, Правила);','Имя = Поле(Правило, "sourceType");')
    text=text.replace('"constant:" + Имя,','"constant:" + Поле(Правило, "ruleId"),')
    text=text.replace('ПеренестиОписаниеТиповПакета(Поле(ОписаниеПоляСхемы(Исходная, "Значение"), "type"), Правила)', 'ПеренестиОписаниеТиповДляЦели(Поле(ОписаниеПоляСхемы(Исходная, "Значение"), "type"), Целевая.fields[0].type, Правила)')
    text=text.replace('    Возврат СнимокОбъектаЗагрузки(СсылкаНазначенияЗагрузки(Операция.target), Операция.names);','    Возврат СнимокОбъектаИНаборовNext(Операция);')
    write('КонстантыОбмена',text)
    text=read('ПредпросмотрПакета')
    start=text.index('    ПоПравилам = Новый Соответствие; ПоТипам = Новый Соответствие;')
    end=text.index('    // Проверяем повторно входные файлы',start)
    text=text[:start]+'    Данные = ОснованиеДанныхNext(Каталог, Правила, Источник, Приемник, ПутьКарты);\n'+text[end:]
    start=text.index('    Возврат Новый Структура("signature,packageId,rules,rows,mappings,schemaMap,metrics,constants"')
    end=text.index('\nКонецФункции',start)
    text=text[:start]+'''    Данные.Вставить("signature", Подпись); Данные.Вставить("packageId", Поле(Данные.manifest, "packageId"));
    Возврат Данные;'''+text[end:]
    write('ПредпросмотрПакета',text)


if __name__ == '__main__':
    main()
