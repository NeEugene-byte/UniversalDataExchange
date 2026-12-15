"""Minimal managed ValueTable control experiment; own temporary source only."""
import sys
from generate_next import ROOT, NAME, Form, write

out = ROOT / ('build/user-feedback-ui-minimal-' + sys.argv[1] if len(sys.argv) > 1 else 'build/user-feedback-ui-minimal')
import shutil
shutil.copytree(ROOT / 'build/user-feedback-ui-10', out)
form = Form()
items = form.field('Состояние', 'Состояние', readonly=True)
items += form.editable_table('Проба', [('Значение', 'Значение', 'string', True)], rows=True)
write(out / NAME / 'Forms/Арт_Диагностика/Ext/Form.xml', form.xml(NAME, items))
write(out / NAME / 'Forms/Арт_Диагностика/Ext/Form/Module.bsl', '''
&НаСервере
Процедура ПриСозданииНаСервере(Отказ, СтандартнаяОбработка)
    Проба.Добавить().Значение = "Первая строка";
    Проба.Добавить().Значение = "Вторая строка";
    Состояние = "Количество: " + Строка(Проба.Количество());
КонецПроцедуры
''')
print(out)
if len(sys.argv) > 1:
    form = Form()
    items = form.field('Состояние', 'Состояние', readonly=True)
    for name in ('Добавление', 'Загрузка', 'Преобразование'):
        items += form.editable_table(name, [('Значение', name, 'string', True)], rows=True)
    write(out / NAME / 'Forms/Арт_Диагностика/Ext/Form.xml', form.xml(NAME, items, 'OnOpen', 'ПриОткрытии'))
    write(out / NAME / 'Forms/Арт_Диагностика/Ext/Form/Module.bsl', '''
&НаКлиенте
Процедура ПриОткрытии(Отказ)
    ЗаполнитьНаСервере();
КонецПроцедуры

&НаСервере
Процедура ЗаполнитьНаСервере()
    Добавление.Добавить().Значение = "Первая строка";
    Добавление.Добавить().Значение = "Вторая строка";
    Таблица = Новый ТаблицаЗначений; Таблица.Колонки.Добавить("Значение", Новый ОписаниеТипов("Строка"));
    Таблица.Добавить().Значение = "Первая строка"; Таблица.Добавить().Значение = "Вторая строка";
    Загрузка.Загрузить(Таблица); ЗначениеВРеквизитФормы(Таблица, "Преобразование");
    Состояние = Строка(Добавление.Количество()) + "/" + Строка(Загрузка.Количество()) + "/" + Строка(Преобразование.Количество());
КонецПроцедуры
''')
