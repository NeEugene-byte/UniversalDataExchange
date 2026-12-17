"""Correct the P12 scope after controlled native experiments; authored sources only."""
import re
from generate_next import ROOT, write
path=ROOT/'src_next/modules/ЗагрузкаNext.bsl'
source=path.read_text(encoding='utf-8-sig')
pattern=r'(?ms)^Процедура ПроверитьСоставныеИзмеренияНаборовNext\(Операция\).*?^КонецПроцедуры'
replacement='''Процедура ПроверитьСоставныеИзмеренияНаборовNext(Операция)
    // 055: причинная проверка — тип ресурсов, а не составность измерения.
    Для Каждого Набор Из Поле(Операция, "sets", Новый Массив) Цикл
        Если Поле(Набор, "role") <> "registerSet" Или СтрРазделить(Поле(Набор, "name"), ".")[0] <> "РегистрНакопления" Тогда Продолжить; КонецЕсли;
        ПроверитьЧисловыеРесурсыНакопленияNext(Метаданные.НайтиПоПолномуИмени(Поле(Набор, "name")));
    КонецЦикла;
КонецПроцедуры

Функция ЧисловыеРесурсыНакопленияNext(МД)
    Для Каждого Ресурс Из МД.Ресурсы Цикл
        Типы = Ресурс.Тип.Типы();
        Если Типы.Количество() <> 1 Или Типы[0] <> Тип("Число") Тогда Возврат Ложь; КонецЕсли;
    КонецЦикла;
    Возврат Истина;
КонецФункции

Процедура ПроверитьЧисловыеРесурсыНакопленияNext(МД)
    Если Не ЧисловыеРесурсыНакопленияNext(МД) Тогда ОшибкаКонтракта("load.set.resource.type", НСтр("ru='Набор РН с нечисловым или составным ресурсом не поддерживается: штатная замена требует арифметики числовых ресурсов и в изолированных опытах завершается SDBL для ссылочного ресурса. Ссылочные значения размещаются в измерениях или реквизитах; структура базы обработкой не изменяется.'")); КонецЕсли;
КонецПроцедуры'''
source,count=re.subn(pattern,lambda m:replacement,source)
if count!=1: raise ValueError('Expected exactly one P12 function')
write(path,source)
for name in ('verify_feedback007.py','verify_feedback027.py'):
    path=ROOT/'tools'/name
    source=path.read_text(encoding='utf-8-sig').replace("checks['P12_preserved']", "checks['P12_numeric_resource_guard']").replace("'load.set.compound.clear' in", "'load.set.resource.type' in")
    write(path,source)
