raise SystemExit("Архивный однократный редактор уже применён. Для сборки используйте tools/next.ps1 -Action Build.")
from implement_improvement054 import read, write, replace, wrap
for path,name,stage,metric in [
 ('core/ПредпросмотрПакета.bsl','ПрочитатьОснованиеПакета','prepare','packageRead'),
 ('core/Пакет.bsl','ПроверитьПакет','prepare','packageValidation'),
 ('core/Основа.bsl','ЗаписатьНовыйТекстФайла','shared','fileWrite'),
 ('modules/ФоноваяЗагрузкаБСП.bsl','СостояниеЗапускаЗагрузки','monitoring','statusRead'),
 ('modules/ФоноваяЗагрузкаБСП.bsl','ПубликоватьСостояниеЗагрузки','monitoring','statusPublish')]: wrap('src_next/'+path,name,stage,metric)
p='src_next/modules/ЗагрузкаNext.bsl'
replace(p,'Метрика054, "objectWrite"','Метрика054, "objectWriteTotal"')
replace(p,'Объект.Записать(РежимЗаписиДокумента.Запись);', 'ЗаписатьСЗамером054(Объект, "objectWrite", РежимЗаписиДокумента.Запись);')
replace(p,'Объект.Записать();','ЗаписатьСЗамером054(Объект, "objectWrite");')
replace(p,'Набор.Записать(Истина);', 'ЗаписатьСЗамером054(Набор, "registerWriteCall", Истина);')
p='src_next/modules/НезависимыеЗаписиNext.bsl'
replace(p,'Запись.Записать(Истина);', 'ЗаписатьСЗамером054(Запись, "registerWriteCall", Истина);')
p='src_next/core/ИсполнениеЗагрузки.bsl'
replace(p,'Константы[ОписаниеКонстанты.Имя].Установить(НовоеЗначение);', 'УстановитьКонстантуСЗамером054(ОписаниеКонстанты.Имя, НовоеЗначение);')
replace(p,'Состояние = ПроверитьВосстановлениеЕдиницы(План, Единица, ID, Индекс);','СменитьФазуЗамеровЗагрузки("recovery");\n                Состояние = ПроверитьВосстановлениеЕдиницы(План, Единица, ID, Индекс);\n                СменитьФазуЗамеровЗагрузки("writing");')
replace(p,'        Найденные = Новый Массив;', '        СменитьФазуЗамеровЗагрузки("finalizing");\n        Найденные = Новый Массив;')
