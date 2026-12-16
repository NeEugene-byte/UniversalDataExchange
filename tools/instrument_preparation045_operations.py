"""Wrap existing operation bodies; preserve signatures and exception propagation."""
from pathlib import Path
import re
ROOT=Path(__file__).resolve().parents[1]
def edit(name, a,b):
    p=ROOT/name; s=p.read_text(encoding='utf-8-sig'); assert a in s,a[:100]
    p.write_text(s.replace(a,b),encoding='utf-8-sig')
def wrap(path,name,phase):
    p=ROOT/path; s=p.read_text(encoding='utf-8-sig')
    m=re.search(rf'(?m)^(Функция|Процедура) {name}\(([^\n]*)\)( Экспорт)?$',s)
    assert m, name
    kind,params,export=m[1],m[2],m[3] or ''
    ending = 'Функции' if kind == 'Функция' else 'Процедуры'
    arguments=', '.join(v.split('=')[0].strip().removeprefix('Знач ') for v in params.split(','))
    call=f'{name}БезЗамера({arguments})'
    assignment='Результат = ' if kind=='Функция' else ''
    ret='\n    Возврат Результат;' if kind=='Функция' else ''
    wrapper=f'''{kind} {name}({params}){export}
    НачалоЗамера = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка {assignment}{call};
    Исключение УчестьТехническийЗамер("{phase}", НачалоЗамера); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("{phase}", НачалоЗамера);{ret}
Конец{ending}

'''
    s=s[:m.start()]+wrapper+s[m.start():]
    # Rename the original, now following the wrapper. Keep it private.
    original=m[0]
    pos=s.index(original,s.index(f'Конец{ending}',m.start()))
    s=s[:pos]+s[pos:].replace(original,f'{kind} {name}БезЗамера({params})',1)
    p.write_text(s,encoding='utf-8-sig')

for path,name,phase in [
 ('src_next/core/Основа.bsl','ЗначениеИзJSON','jsonRead'),
 ('src_next/core/Основа.bsl','JSONИзЗначения','jsonWrite'),
 ('src_next/core/Основа.bsl','ПрочитатьТекстФайла','fileRead'),
 ('src_next/core/ЖурналЗагрузки.bsl','ХешЗначенияЗагрузки','hash'),
 ('src_next/core/СхемаЦелиЗапросов.bsl','ОписаниеОбъектаСхемыЦели','sourceMetadata'),
 ('src_next/modules/МастерПравила.bsl','КонтрактОбъектаПроекта','targetMetadata'),
 ('src_next/modules/СхемыПроекта.bsl','ПроверитьФрагментыСхемыПроекта','schemaIntegrity'),
 ('src_next/core/ПорцииАвтовыгрузки.bsl','ПрочитатьЗависимостьАвтовыгрузки','dependencyRead'),
 ('src_next/core/ПорцииАвтовыгрузки.bsl','СохранитьЧастьАвтовыгрузки','partWrite'),
]: wrap(path,name,phase)
edit('tools/generate_next.py', "embedded = 'Перем КэшСхемыКонтрактов;", "embedded = 'Перем АктивныеЗамерыПодготовки;\\nПерем КэшСхемыКонтрактов;")
edit('src_next/modules/ПодготовкаПроекта.bsl', '    Задание = Новый Структура("core,staticDiagnostics", Ядро, "[]");', '    Задание = Новый Структура("core,staticDiagnostics", Ядро, "[]");\n    ПодключитьТехническиеЗамеры(Ядро);')
edit('src_next/modules/ПодготовкаПроекта.bsl', 'Задание.core = Ядро;\n', 'Задание.core = Ядро; ПодключитьТехническиеЗамеры(Ядро);\n')
edit('src_next/modules/ПодготовкаПроекта.bsl', '    УчестьЗамерПодготовки(Ядро, "startTotal", Начало);', '    УчестьЗамерПодготовки(Ядро, "startTotal", Начало);\n    ПодключитьТехническиеЗамеры(Неопределено);')
edit('src_next/modules/ПодготовкаПроекта.bsl', '    Попытка\n        Задание.core = ПродолжитьАвтовыгрузку', '    ПодключитьТехническиеЗамеры(Задание.core);\n    Попытка\n        Задание.core = ПродолжитьАвтовыгрузку')
edit('src_next/modules/ПодготовкаПроекта.bsl', '    Возврат Задание;\nКонецФункции\n\nФункция Опубликовать', '    ПодключитьТехническиеЗамеры(Неопределено);\n    Возврат Задание;\nКонецФункции\n\nФункция Опубликовать')
edit('src_next/modules/ПодготовкаПроекта.bsl', '        Идентификатор = Поле(Правило, "ruleId");', '        Идентификатор = Поле(Правило, "ruleId");\n        Если Замеры <> Неопределено Тогда Замеры.Вставить("currentRule", Идентификатор); Замеры.Вставить("currentPath", ""); КонецЕсли;')
edit('src_next/modules/ПодготовкаПроекта.bsl', '            НачалоНабора =', '            Если Замеры <> Неопределено Тогда Замеры.Вставить("currentPath", Поле(Набор, "name")); КонецЕсли;\n            НачалоНабора =')
edit('src_next/modules/ПодготовкаПроекта.bsl', '        УчестьЗамерПодготовки(Ядро, "staticValidation", Этап);', '        УчестьЗамерПодготовки(Ядро, "staticValidation", Этап);\n        Ядро.Вставить("currentRule", ""); Ядро.Вставить("currentPath", "");')
