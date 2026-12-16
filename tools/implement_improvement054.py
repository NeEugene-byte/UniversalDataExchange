"""One-shot, reviewed source transformations for the approved 053 follow-up."""
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
def read(p): return (ROOT/p).read_text(encoding='utf-8-sig')
def write(p,s): (ROOT/p).write_text(s,encoding='utf-8-sig')
def replace(p,a,b):
    s=read(p)
    if a not in s: raise ValueError((p,a[:100]))
    write(p,s.replace(a,b))

def wrap(p,name,stage,metric):
    s=read(p)
    pattern=rf'(?ms)^(Функция|Процедура) {name}\(([^\n]*)\)( Экспорт)?\n(.*?)^Конец(?:Функции|Процедуры)'
    m=re.search(pattern,s)
    if not m: raise ValueError(name)
    kind,params,export,body=m.groups(); export=export or ''
    args=', '.join(x.split('=')[0].strip() for x in params.split(','))
    original=name+'БезПрофилирования'
    call=f'{original}({args});'
    call=('Результат = ' if kind=='Функция' else '')+call
    result='    Возврат Результат;\n' if kind=='Функция' else ''
    wrapper=f'''{kind} {name}({params}){export}
    Метрика054 = НачатьМетрикуЗагрузки("{stage}");
    Попытка {call}
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "{metric}", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "{metric}");
{result}Конец{'Функции' if kind=='Функция' else 'Процедуры'}

{kind} {original}({params})
{body}Конец{'Функции' if kind=='Функция' else 'Процедуры'}'''
    write(p,s[:m.start()]+wrapper+s[m.end():])

def front_a():
    p='src_next/modules/ЗамерыПодготовки.bsl'
    s=read(p); start=s.index('Процедура УчестьЗамерПодготовки'); end=s.index('Функция ТехническийОтчетПодготовки')
    s='''Процедура УчестьЗамерПодготовки(Ядро, Фаза, Начало, Правило = "", Набор = "", Строк = 0, Байт = 0, Ошибка = Ложь) Экспорт
    Если Не ЕстьПоле(Ядро, "performance") Тогда Ядро.Вставить("performance", Новый Соответствие); КонецЕсли;
    Стадия = Поле(Ядро, "stage", ""); Загрузка = Поле(Ядро, "operation", "") = "loading";
    Ключ = Строка(СтрДлина(Стадия)) + ":" + Стадия + Строка(СтрДлина(Фаза)) + ":" + Фаза + Строка(СтрДлина(Правило)) + ":" + Правило + Строка(СтрДлина(Набор)) + ":" + Набор;
    Если Загрузка И Ядро.performance.Количество() >= 512 И Ядро.performance.Получить(Ключ) = Неопределено Тогда
        Ключ = "other"; Стадия = "other"; Фаза = "other"; Правило = ""; Набор = ""; Ядро.detailLimited = Истина;
    КонецЕсли;
    Замер = Ядро.performance.Получить(Ключ);
    Если Замер = Неопределено Тогда
        Замер = Новый Структура("phase,rule,dataset,calls,ms,rows,bytes", Фаза, Правило, Набор, 0, 0, 0, 0);
        Если Загрузка Тогда
            Замер.Вставить("stage", Стадия); Замер.Вставить("maxMs", 0); Замер.Вставить("errors", 0); Замер.Вставить("units", 0); Замер.Вставить("objects", 0);
        КонецЕсли;
        Ядро.performance.Вставить(Ключ, Замер);
    КонецЕсли;
    Длительность = Макс(0, ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало);
    Замер.calls = Замер.calls + 1; Замер.ms = Замер.ms + Длительность;
    Замер.rows = Замер.rows + Строк; Замер.bytes = Замер.bytes + Байт;
    Если Загрузка Тогда Замер.maxMs = Макс(Замер.maxMs, Длительность); Замер.errors = Замер.errors + ?(Ошибка, 1, 0); КонецЕсли;
КонецПроцедуры

Процедура ПодключитьТехническиеЗамеры(Ядро)
    АктивныеЗамерыПодготовки = Ядро;
КонецПроцедуры

Процедура УчестьТехническийЗамер(Фаза, Начало, Ошибка = Ложь)
    Если АктивныеЗамерыПодготовки = Неопределено Тогда Возврат; КонецЕсли;
    Попытка
        УчестьЗамерПодготовки(АктивныеЗамерыПодготовки, Фаза, Начало, Поле(АктивныеЗамерыПодготовки, "currentRule", ""), Поле(АктивныеЗамерыПодготовки, "currentPath", ""), 0, 0, Ошибка);
    Исключение
        Если ЕстьПоле(АктивныеЗамерыПодготовки, "measurementErrors") Тогда АктивныеЗамерыПодготовки.measurementErrors = АктивныеЗамерыПодготовки.measurementErrors + 1; КонецЕсли;
    КонецПопытки;
КонецПроцедуры

'''+s[end:]; write(p,s)
    replace('tools/generate_next.py','Перем АктивныеЗамерыПодготовки;','Перем ПоследнийОтчетЗагрузки;\\nПерем АктивныеЗамерыПодготовки;')
    replace('src_next/modules/ЗамерыЗагрузки.bsl','ДатаИзСтрокиКонтракта(Замеры.startedAt)', 'XMLЗначение(Тип("Дата"), Лев(Замеры.startedAt, 19))')
    replace('src_next/modules/ЗамерыЗагрузки.bsl','ДатаИзСтрокиКонтракта(Замеры.background.startedAt)', 'XMLЗначение(Тип("Дата"), Лев(Замеры.background.startedAt, 19))')
    # Operation boundaries retain public signatures and immutable plans.
    p='src_next/modules/ЗагрузкаNext.bsl'; s=read(p)
    for name,kind,directory,call,pre,success in [
        ('ПодготовитьЗагрузкуNext','prepare','Каталог','ПодготовитьЗагрузкуNextБезЗамеров(Путь, Источник, Приемник, Каталог, РучныеJSON, ПутьКарты, КонтекстФона)','', 'КонтекстПланаЗамеров(Результат); Фаза = "ready";'),
        ('ВыполнитьЗагрузкуNext','write','План.directory','ВыполнитьЗагрузкуNextБезЗамеров(План, Подтверждение, КонтекстФона)','КонтекстПланаЗамеров(План);','Итог = ИтогИсполненияЗагрузки(Результат); Фаза = ?(Результат.stopped, "stopped", ?(Итог.failed > 0, "failed", "completed"));')]:
        pat=rf'(?m)^Функция {name}\(([^\n]*)\) Экспорт'
        m=re.search(pat,s); params=m[1]
        header=f'''Функция {name}({params}) Экспорт
    СеансЗамеров = НачатьЗамерыЗагрузки("{kind}", {directory}, КонтекстФона);
    Попытка
        {pre}
        Результат = {call};
        {success}
    Исключение
        Ошибка = ОписаниеОшибки();
        ЗавершитьЗамерыЗагрузки(СеансЗамеров, ?(СтрНайти(Ошибка, "load.stopped") > 0, "stopped", "failed")); ВызватьИсключение;
    КонецПопытки;
    ЗавершитьЗамерыЗагрузки(СеансЗамеров, Фаза);
    Возврат Результат;
КонецФункции

Функция {name}БезЗамеров({params})'''
        s=s[:m.start()]+header+s[m.end():]
    write(p,s)
    groups={
      'core/ИсполнениеЗагрузки.bsl': [('ПрочитатьПланЗагрузки','validate','planRead'),('ПроверитьСохраненныйПланЗагрузки','validate','planValidation'),('ПроверитьОснованиеПланаЗагрузки','validate','planBasisValidation'),('ПроверитьВосстановлениеЕдиницы','recovery','recoveryCheck'),('СовпадаетСнимокЗагрузки','recovery','snapshotCompare'),('СохранитьЕдиницуЗагрузки','write','unitTotal'),('ПроверитьСвязиЕдиницыЗагрузки','write','dependencyCheck'),('ЗначениеНазначенияЗаписи','write','valueDeserialize'),('ВыполнитьПланЗагрузки','write','writeTotal')],
      'core/ЖурналЗагрузки.bsl':[('ПрочитатьПоследнююКартуЗагрузки','mapping','mappingScan'),('ПрочитатьЗаписьЖурнала','journal','journalRead'),('ЗаписатьЗаписьЖурнала','journal','journalWrite'),('СнимокОбъектаЗагрузки','shared','targetSnapshot'),('ЗаписатьКартуЗагрузки','mapping','mappingWrite')],
      'core/ПланЗаписиСправочников.bsl':[('ПодготовитьПланЗагрузки','prepare','prepareTotal'),('ПоляНазначенияЗагрузки','prepare','planOperations'),('СнимокМетаданныхЗагрузки','prepare','schemaValidation')],
      'core/ПакетноеСопоставление.bsl':[('ВыполнитьПакетноеСопоставление','prepare','matchTotal'),('ПрочитатьЦелиНачальногоСопоставления','prepare','matchUuid'),('НайтиПорциюКлючейПакета','prepare','matchKeys')],
      'modules/ЗагрузкаNext.bsl':[('ПоляСтрокНабораNext','write','tableFill'),('ПодготовитьНаборыОперацииNext','prepare','planSets'),('СнимокОбъектаИНаборовNext','shared','targetSnapshotSets'),('ЗаписатьОбъектИНаборыNext','write','objectWrite'),('ЗаписатьДвиженияNext','write','registerWrite')],
      'modules/НезависимыеЗаписиNext.bsl':[('ЗаписатьНезависимуюЗаписьNext','write','registerWrite')],
      'core/Контракты.bsl':[('ПрочитатьФайлКонтракта','shared','contractRead'),('ПроверитьКонтракт','shared','contractValidation')],
    }
    for path,specs in groups.items():
        for name,stage,metric in specs: wrap('src_next/'+path,name,stage,metric)
    # Count commits independently of done/map publication and processed attempts.
    p='src_next/core/ИсполнениеЗагрузки.bsl'
    replace(p,'ЗафиксироватьТранзакцию();','НачалоCommit054 = ТекущаяУниверсальнаяДатаВМиллисекундах(); ЗафиксироватьТранзакцию();\n        УчестьТехническийЗамер("transactionCommit", НачалоCommit054); СчетчикЗагрузки("writtenUnits"); СчетчикЗагрузки("committedUnfinalizedUnits");')
    replace(p,'ОтменитьТранзакцию();','НачалоRollback054 = ТекущаяУниверсальнаяДатаВМиллисекундах(); ОтменитьТранзакцию(); УчестьТехническийЗамер("transactionRollback", НачалоRollback054);')
    replace(p,'НачатьТранзакцию();','НачалоТранзакции054 = ТекущаяУниверсальнаяДатаВМиллисекундах(); НачатьТранзакцию(); УчестьТехническийЗамер("transactionBegin", НачалоТранзакции054);')
    replace(p,'Возврат "committed";\nКонецФункции','СчетчикЗагрузки("committedUnfinalizedUnits", -1);\n    Возврат "committed";\nКонецФункции')
    replace(p,'Если Состояние <> "committed" Тогда СохранитьЕдиницуЗагрузки', 'Если Состояние = "committed" Тогда СчетчикЗагрузки("recoveredUnits"); КонецЕсли;\n                Если Состояние <> "committed" Тогда СохранитьЕдиницуЗагрузки')
    replace(p,'СтрокаОтчета.Статус = НСтр("ru=\'Ошибка\'"); СтрокаОтчета.Причина = ОписаниеОшибки();','СчетчикЗагрузки("failedUnits");\n                СтрокаОтчета.Статус = НСтр("ru=\'Ошибка\'"); СтрокаОтчета.Причина = ОписаниеОшибки();')
    replace(p,'Если Не ПродолжатьНезависимые Тогда Прервать; КонецЕсли;','Если Не ПродолжатьНезависимые Тогда СчетчикЗагрузки("processedUnits"); Прервать; КонецЕсли;')
    replace(p,'КонецПопытки;\n        КонецЦикла;\n        Найденные', 'КонецПопытки;\n            СчетчикЗагрузки("processedUnits");\n        КонецЦикла;\n        Найденные')
    # Shared helper error counts, no second execution of any measured operation.
    for p in ['src_next/core/Основа.bsl','src_next/core/ЖурналЗагрузки.bsl']:
        s=read(p); s=re.sub(r'(Исключение УчестьТехническийЗамер\("[^"]+", НачалоЗамера)(\);)',r'\1, Истина\2',s); write(p,s)
    p='src_next/modules/ФоноваяЗагрузкаБСП.bsl'
    replace(p,'Снимок.Вставить("performance", Поле(Контекст, "performance", Новый Соответствие));','''Снимок.Вставить("performance", Поле(Контекст, "performance", Новый Соответствие));
    Попытка
        Если Поле(АктивныеЗамерыПодготовки, "operation", "") = "loading" Тогда
            АктивныеЗамерыПодготовки.phase = Фаза;
            Снимок.Вставить("technicalReport", СнимокЗамеровЗагрузки(АктивныеЗамерыПодготовки));
        ИначеЕсли ПоследнийОтчетЗагрузки <> Неопределено И Поле(ПоследнийОтчетЗагрузки, "runId") = Контекст.runId Тогда Снимок.Вставить("technicalReport", ПоследнийОтчетЗагрузки); КонецЕсли;
    Исключение КонецПопытки;''')

if __name__=='__main__':
    raise SystemExit("Архивный однократный редактор уже применён. Для сборки используйте tools/next.ps1 -Action Build.")

