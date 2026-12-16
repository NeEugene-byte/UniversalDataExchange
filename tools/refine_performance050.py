from pathlib import Path
R=Path(__file__).resolve().parents[1]
def edit(rel,old,new):
 p=R/rel;s=p.read_text(encoding='utf-8-sig');assert old in s,old[:60];p.write_text(s.replace(old,new),encoding='utf-8-sig')
edit('src_next/modules/ПодготовкаПроекта.bsl','    Если КонтекстМетаданных <> Неопределено Тогда Документ.Вставить("preparationProbe", КонтекстМетаданных); КонецЕсли;', '''    Если КонтекстМетаданных <> Неопределено Тогда
        Документ.Вставить("preparationProbe", КонтекстМетаданных);
        Нужные = Новый Соответствие;
        Для Каждого Описание Из Поле(Поле(Правила, "targetSchema"), "objects", Новый Массив) Цикл Нужные.Вставить(Поле(Описание, "name"), Истина); КонецЦикла;
        Документ.Вставить("requiredObjects", Нужные);
        Документ.Вставить("loadedObjects", Новый Соответствие);
    КонецЕсли;''')
edit('src_next/modules/ПодготовкаПроекта.bsl','    Возврат Диагностика;','    Документ.Удалить("preparationProbe"); Документ.Удалить("requiredObjects");\n    Возврат Диагностика;')
edit('src_next/modules/СхемыПроекта.bsl','            Описание = Поле(Данные, "object"); Проекция = Новый Структура;', '''            Описание = Поле(Данные, "object"); Проекция = Новый Структура;
            Если Поле(Описание, "name") <> Объект.Ключ Тогда ОшибкаКонтракта("project.schema.index", НСтр("ru='Объект фрагмента не соответствует индексу.'")); КонецЕсли;
            Если ЕстьПоле(Поле(Документ, "requiredObjects"), Объект.Ключ) Тогда Поле(Документ, "loadedObjects").Вставить(Объект.Ключ, Данные); КонецЕсли;''')
# Keep unknown BSP status unresolved rather than treating it as completed.
edit('src_next/modules/ФоноваяПодготовкаБСП.bsl','    Результат.state = "finished";', '''    Если СтрРазделить("Выполнено,Ошибка,Отменено", ",").Найти(Операция.Статус) = Неопределено Тогда
        ОшибкаКонтракта("background.status", НСтр("ru='Неизвестный статус БСП; исход задания не определён, резерв сохранён.'"));
    КонецЕсли;
    Результат.state = "finished";''')
# Validate revision before comparison, and maintain ownership even during backoff.
edit('src_next/forms/Проект.bsl','    Если Обработка.Поле(Дескриптор, "nextPoll", 0)', '    Обработка.ОбновитьВладельцаФоновойПодготовки(Дескриптор.channel);\n    Если Обработка.Поле(Дескриптор, "nextPoll", 0)')
# Restore source newline convention so unchanged lines remain reviewable.
for p in (R/'src_next').rglob('*.bsl'):
 if 'epf' in p.parts:continue
 before=R/'evidence/performance050/before-src'/p.relative_to(R/'src_next')
 if before.exists() and b'\r\n' in before.read_bytes():
  b=p.read_bytes();p.write_bytes(b.replace(b'\r\n',b'\n').replace(b'\n',b'\r\n'))
