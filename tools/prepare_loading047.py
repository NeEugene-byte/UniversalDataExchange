"""Own BeforeStart laboratory; no forms opened. Product EPF is loaded explicitly."""
from generate_next import ROOT, write
from generate_registrar_lab import generate

case = 'loading047-02'
config = ROOT / f'build/registrar-config-{case}'
if not config.exists():
    generate(case, include_reference_fields=False)
source = (ROOT / 'tests/registrar/ПлатформенныеЭксперименты67.bsl').read_text(encoding='utf-8-sig')
source = source.replace('Процедура Прогнать(Режим) Экспорт', 'Процедура Прогнать(Режим) Экспорт\n    Прогнать047(Режим); Возврат;')
source += '\n' + (ROOT / 'tests/registrar/ПродуктовыеПроверки67.bsl').read_text(encoding='utf-8-sig')
source += '\n' + (ROOT / 'tests/feedback/Загрузчик047.bsl').read_text(encoding='utf-8-sig')
source = source.replace('Процедура Событие(Имя) Экспорт', '''Процедура Событие(Имя) Экспорт
    Если Имя = "write" Тогда
        Маркер = Новый Файл("@EVIDENCE@/armed-stop047.json");
        Если Маркер.Существует() Тогда
            Чтение = Новый ЧтениеТекста(Маркер.ПолноеИмя, КодировкаТекста.UTF8); Текст = Чтение.Прочитать(); Чтение.Закрыть();
            Защита = Новый ОписаниеЗащитыОтОпасныхДействий; Защита.ПредупреждатьОбОпасныхДействиях = Ложь;
            Продукт = ВнешниеОбработки.Создать("@PRODUCT@", Ложь, Защита);
            Продукт.ЗапроситьОстановкуЗагрузки(СтруктурыТеста67(Продукт.ЗначениеИзJSON(Текст)));
        КонецЕсли;
    КонецЕсли;''')
out = ROOT / 'evidence/loading047'
out.mkdir(exist_ok=True)
source = source.replace('@EVIDENCE@', out.as_posix()).replace('@PRODUCT@', (ROOT / 'build/next/Арт_ПроектОбменаДанными.epf').as_posix())
write(config / 'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl', source)
