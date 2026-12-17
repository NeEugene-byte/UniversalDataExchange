"""One-time authored-source integration. Exact replacements; never touches generated modules."""
from generate_next import ROOT, write

def change(name, old, new, count=1):
    p=ROOT/name
    text=p.read_text(encoding='utf-8-sig')
    if text.count(old)!=count:
        raise ValueError(f'{name}: expected {count}, found {text.count(old)}: {old}')
    write(p,text.replace(old,new))

change('src_next/modules/ЗагрузкаNext.bsl',
       'Пересчет = ПодготовитьНаборыОперацииNext(Операция, План.rules, НазначенияПланаЗагрузки(План));',
       'Пересчет = ПодготовитьНаборыОперацииNext(Операция, План.rules, НазначенияПланаЗагрузки(План), План);')
change('src_next/modules/ЗагрузкаNext.bsl',
       '        Если Поле(Сохраненная, "kind") = "Enum" Тогда',
       '''        Если Поле(Сохраненная, "kind") = "AccountingRegister" И Не ТочноРавныПереносимыеЗначения(Поле(Сохраненная, "specialProperties"), Поле(Фактическая, "specialProperties")) Тогда ОшибкаКонтракта("accounting.schema.mode", НСтр("ru='Режим корреспонденции или план счетов регистра отличается от подтверждённой целевой схемы.'")); КонецЕсли;
        Если Поле(Сохраненная, "kind") = "Enum" Тогда''')
for path,count in [('src_next/modules/СхемыПроекта.bsl',3),('src_next/modules/ЦельНабора.bsl',1)]:
    change(path,'AccumulationRegister,InformationRegister','AccumulationRegister,InformationRegister,AccountingRegister',count)
change('src_next/modules/КонтекстНаборовРедактора.bsl',
       'Если ВидИсточника = ВидЦели И (ВидИсточника = "Справочник" Или ВидИсточника = "Документ") Тогда Возврат "auto"; КонецЕсли;',
       'Если ВидИсточника = ВидЦели И СтрРазделить("Справочник,Документ,ПланВидовХарактеристик,ПланСчетов", ",").Найти(ВидИсточника) <> Неопределено Тогда Возврат "auto"; КонецЕсли;')
