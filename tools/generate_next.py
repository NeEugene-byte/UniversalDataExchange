"""Independent EPF generator. Reads the frozen 0.8.0 fragments, never writes them."""
import hashlib
import json
import re
from pathlib import Path
from uuid import NAMESPACE_URL, uuid5
from xml.sax.saxutils import escape

ROOT = Path(__file__).resolve().parents[1]
MD = 'http://v8.1c.ru/8.3/MDClasses'
V8 = 'http://v8.1c.ru/8.1/data/core'
NAME = 'Арт_ПроектОбменаДанными'


def uid(key):
    return str(uuid5(NAMESPACE_URL, 'UniversalDataExchange/next/' + key))


def write(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(value, encoding='utf-8-sig')


def document(body):
    return f'<?xml version="1.0" encoding="UTF-8"?><MetaDataObject xmlns="{MD}" xmlns:v8="{V8}" xmlns:xr="http://v8.1c.ru/8.3/xcf/readable" version="2.18">{body}</MetaDataObject>'


def title(value):
    return '<Title><v8:item><v8:lang>ru</v8:lang><v8:content>' + escape(value) + '</v8:content></v8:item></Title>'


class Form:
    def __init__(self):
        self.counter = 10
        self.attributes = []
        self.commands = []

    def id(self):
        self.counter += 1
        return self.counter

    def field(self, name, label, kind='string', readonly=False, multiline=False):
        self.attributes.append(f'<Attribute name="{name}" id="{self.id()}"><Type><v8:Type>xs:{kind}</v8:Type></Type></Attribute>')
        tag = 'CheckBoxField' if kind == 'boolean' else 'InputField'
        return f'<{tag} name="{name}" id="{self.id()}"><DataPath>{name}</DataPath>{title(label)}' + ('<ReadOnly>true</ReadOnly>' if readonly else '') + ('<MultiLine>true</MultiLine><Height>8</Height>' if multiline else '') + f'</{tag}>'

    def button(self, name, label):
        self.commands.append(f'<Command name="{name}" id="{self.id()}">{title(label)}<Action>{name}</Action></Command>')
        return f'<Button name="Кнопка{name}" id="{self.id()}"><Type>UsualButton</Type><CommandName>Form.Command.{name}</CommandName></Button>'

    def horizontal(self, name, items):
        return f'<UsualGroup name="{name}" id="{self.id()}"><Group>Horizontal</Group><ShowTitle>false</ShowTitle><ChildItems>{items}</ChildItems></UsualGroup>'

    def page(self, name, label, items):
        return f'<Page name="{name}" id="{self.id()}">{title(label)}<ChildItems>{items}</ChildItems></Page>'

    def table(self, name, columns, tree=False):
        definitions, items = [], []
        for column, label in columns:
            definitions.append(f'<Column name="{column}" id="{self.id()}"><Type><v8:Type>xs:string</v8:Type></Type></Column>')
            items.append(f'<InputField name="{name}{column}" id="{self.id()}"><DataPath>{name}.{column}</DataPath>{title(label)}<ReadOnly>true</ReadOnly></InputField>')
        self.attributes.append(f'<Attribute name="{name}" id="{self.id()}"><Type><v8:Type>v8:{"ValueTree" if tree else "ValueTable"}</v8:Type></Type><Columns>{"".join(definitions)}</Columns></Attribute>')
        return f'<Table name="{name}" id="{self.id()}"><Height>{12 if tree else 5}</Height><VerticalStretch>false</VerticalStretch>' + ('<Representation>Tree</Representation>' if tree else '') + f'<AutoInsertNewRow>false</AutoInsertNewRow><ChangeRowSet>false</ChangeRowSet><DataPath>{name}</DataPath><ChildItems>{"".join(items)}</ChildItems></Table>'

    def editable_table(self, name, columns, rows=False):
        definitions, items = [], []
        for column, label, kind, editable in columns:
            definitions.append(f'<Column name="{column}" id="{self.id()}"><Type><v8:Type>xs:{kind}</v8:Type></Type></Column>')
            tag = 'CheckBoxField' if kind == 'boolean' else 'InputField'
            items.append(f'<{tag} name="{name}{column}" id="{self.id()}"><DataPath>{name}.{column}</DataPath>{title(label)}' + ('' if editable else '<ReadOnly>true</ReadOnly>') + f'</{tag}>')
        self.attributes.append(f'<Attribute name="{name}" id="{self.id()}"><Type><v8:Type>v8:ValueTable</v8:Type></Type><Columns>{"".join(definitions)}</Columns></Attribute>')
        change = 'true' if rows else 'false'
        return f'<Table name="{name}" id="{self.id()}"><Height>8</Height><VerticalStretch>false</VerticalStretch><AutoInsertNewRow>{change}</AutoInsertNewRow><ChangeRowSet>{change}</ChangeRowSet><DataPath>{name}</DataPath><ChildItems>{"".join(items)}</ChildItems></Table>'

    def pages(self, name, pages):
        return f'<Pages name="{name}" id="{self.id()}"><ChildItems>{pages}</ChildItems></Pages>'

    def xml(self, name, items, event='OnCreateAtServer', handler='ПриСозданииНаСервере'):
        return f'''<?xml version="1.0" encoding="UTF-8"?><Form xmlns="http://v8.1c.ru/8.3/xcf/logform" xmlns:v8="{V8}" xmlns:cfg="http://v8.1c.ru/8.1/data/enterprise/current-config" xmlns:xs="http://www.w3.org/2001/XMLSchema" version="2.18"><AutoCommandBar name="КоманднаяПанель" id="-1"/><Events><Event name="{event}">{handler}</Event></Events><ChildItems>{items}</ChildItems><Attributes><Attribute name="Объект" id="1"><Type><v8:Type>cfg:ExternalDataProcessorObject.{name}</v8:Type></Type><MainAttribute>true</MainAttribute></Attribute>{''.join(self.attributes)}</Attributes><Commands>{''.join(self.commands)}</Commands></Form>'''


def assemble_core():
    schema = json.loads((ROOT / 'schemas/contracts.schema.json').read_text(encoding='utf-8-sig'))
    encoded = json.dumps(schema, ensure_ascii=False, separators=(',', ':')).replace('"', '""')
    embedded = 'Перем КэшСхемыКонтрактов;\nФункция ВстроеннаяСхемаКонтрактов()\nЕсли КэшСхемыКонтрактов = Неопределено Тогда\nКэшСхемыКонтрактов = ЗначениеИзJSON("' + encoded + '");\nКонецЕсли;\nВозврат КэшСхемыКонтрактов;\nКонецФункции\n'
    modules = sorted((ROOT / 'src/modules').glob('*.bsl'))
    additions = sorted((ROOT / 'src_next/modules').glob('*.bsl'))
    records = []
    for path in modules + additions:
        records.append(dict(path=path.relative_to(ROOT).as_posix(), status='reused' if path in modules else 'new', sha256=hashlib.sha256(path.read_bytes()).hexdigest()))
    core = embedded + '\n'.join(path.read_text(encoding='utf-8-sig') for path in modules + additions)
    definitions = re.findall(r'^(?:Функция|Процедура)\s+(\w+)\s*\(', core, re.M | re.I)
    if len(set(s.casefold() for s in definitions)) != len(definitions):
        raise ValueError('Duplicate BSL procedure/function')
    manifest = dict(formatVersion=1, baseline='9c644ff58122f11cece887818f8b9c3599fb3519', order='lexicographic, same as generate_product.py', modules=records, adapted=[], excludedForms=[p.name for p in (ROOT / 'src/forms').glob('*.bsl')], note='Import core retained for closure and regression tests; not exposed by new UI. Core version remains 0.8.0; new product version is independent.')
    write(ROOT / 'src_next/core-manifest.json', json.dumps(manifest, ensure_ascii=False, indent=2) + '\n')
    return core


def generate():
    core = assemble_core()
    for testing in (False, True, "close"):
        name = NAME + ('Закрытие' if testing == 'close' else 'Тесты' if testing else '')
        destination = ROOT / ('build/next-close-src' if testing == 'close' else 'build/next-tests-src' if testing else 'src_next/epf')
        forms = ['Арт_Форма', 'Арт_Значение', 'Арт_ВыборОбъекта', 'Арт_МастерПравила', 'Арт_СписокЗначений', 'Арт_Набор', 'Арт_Параметр', 'Арт_ОбщиеПараметры']
        if testing:
            forms = ['Арт_Тесты'] + forms
        children = ''.join(f'<Form>{form}</Form>' for form in forms)
        default_form = 'Арт_Тесты' if testing is True else 'Арт_Форма'
        write(destination / (name + '.xml'), document(f'''<ExternalDataProcessor uuid="{uid(name)}"><InternalInfo><xr:ContainedObject><xr:ClassId>c3831ec8-d8d5-4f93-8a22-f9bfae07327f</xr:ClassId><xr:ObjectId>{uid(name+'contained')}</xr:ObjectId></xr:ContainedObject><xr:GeneratedType name="ExternalDataProcessorObject.{name}" category="Object"><xr:TypeId>{uid(name+'type')}</xr:TypeId><xr:ValueId>{uid(name+'value')}</xr:ValueId></xr:GeneratedType></InternalInfo><Properties><Name>{name}</Name><Synonym><v8:item><v8:lang>ru</v8:lang><v8:content>Проект обмена данными — этап 5.1</v8:content></v8:item></Synonym><DefaultForm>ExternalDataProcessor.{name}.Form.{default_form}</DefaultForm></Properties><ChildObjects>{children}</ChildObjects></ExternalDataProcessor>'''))
        module = core
        if testing:
            module += '\n' + '\n'.join(p.read_text(encoding='utf-8-sig') for p in sorted((ROOT / 'tests/stage5_1').glob('Проверки*.bsl')))
            legacy_tests = ['stage1/Проверки.bsl','stage2/ПроверкаВыгрузки.bsl','stage2/ПроверкаЭтапа2.bsl','stage2/ЗависимостиЭтапа2.bsl','stage2/ПроверкаЗУПЭтап2.bsl','stage3/ПроверкаСопоставления.bsl','stage3/ПроверкаПакета.bsl','stage4/ПроверкаЗаписи.bsl','stage4/ПроверкаКонстант.bsl','stage5/ПроверкаЗапросов.bsl']
            module += '\n' + '\n'.join((ROOT / 'tests' / path).read_text(encoding='utf-8-sig') for path in legacy_tests)
        write(destination / name / 'Ext/ObjectModule.bsl', module)
        for form_name in forms:
            write(destination / name / f'Forms/{form_name}.xml', document(f'<Form uuid="{uid(name+form_name)}"><Properties><Name>{form_name}</Name><FormType>Managed</FormType></Properties></Form>'))
            form = Form()
            if testing and form_name == 'Арт_Тесты':
                content = form.xml(name, '', 'OnOpen', 'ПриОткрытии')
                source = ROOT / 'tests/stage5_1/ФормаПроверок.bsl'
            elif form_name == 'Арт_Форма':
                for stored in ['ТекущийПриемник', 'БазаПравилJSON', 'РабочиеПравилаJSON', 'ЗагруженныйНабор', 'АдресЗадания', 'ФазаПодготовки', 'ВводПараметровJSON', 'ВыбраннаяКарта']:
                    form.field(stored, stored)
                form.field('ЗакрытиеРазрешено','ЗакрытиеРазрешено',kind='boolean')
                form.field('ЗавершениеПоЗапросу','ЗавершениеПоЗапросу',kind='boolean')
                project = form.field('Режим', 'Режим работы') + form.button('ВыбратьКаталог', 'Выбрать рабочую папку')
                project += form.field('РабочийКаталог', 'Рабочая папка', readonly=True)
                project += form.field('ИмяПроекта', 'Имя нового проекта')
                project += form.horizontal('КомандыПроекта',form.button('СоздатьПроект', 'Создать проект в пустой папке') + form.button('ОткрытьПроект', 'Открыть проект'))
                project += form.field('Источник', 'Источник', readonly=True) + form.field('ИмяПрофиля', 'Имя нового участника')
                project += form.horizontal('КомандыПрофилей',form.button('СоздатьИсточник', 'Создать источник') + form.button('СоздатьПриемник', 'Создать приёмника'))
                project += form.horizontal('ИмпортПрофилей',form.button('ИмпортИсточник','Импортировать прежний профиль источника') + form.button('ИмпортПриемник','Импортировать прежний профиль приёмника'))
                project += form.table('Приемники', [('Имя','Приёмник'),('UUID','Идентификатор')]) + form.button('ВыбратьПриемник', 'Выбрать приёмника')
                project += form.field('Приемник', 'Выбранный приёмник', readonly=True)
                project += form.field('ТекущаяБазаПодтверждена', 'Подтверждаю принадлежность текущей базы выбранному профилю', kind='boolean')
                project += form.button('ВыгрузитьСхему', 'В базе приёмника: выгрузить схему') + form.field('СтатусСхемы', 'Схема приёмника', readonly=True)
                rules = form.field('ИмяНабора', 'Имя набора правил') + form.table('Наборы', [('Имя','Набор'),('Редакция','Редакция')])
                rules += form.horizontal('КомандыНабора',form.button('НовыйНабор', 'Создать пустой набор') + form.button('ОткрытьНабор', 'Открыть выбранный набор') + form.button('СохранитьНабор', 'Сохранить новую редакцию'))
                rules += form.button('ИмпортНабор','Импортировать прежний файл правил')
                rules += form.button('ОбщиеПараметры','Настроить общие параметры набора')
                rules += form.field('РасширенныйРежим','Показать расширенный редактор JSON',kind='boolean')
                rules += form.field('РасширенныеПравилаJSON', 'Дополнительно: документ правил JSON', multiline=True) + form.button('ПрименитьРасширенныеПравила', 'Применить расширенные изменения')
                objects = form.horizontal('ДобавлениеПравил',form.button('ДобавитьОбъект', 'Добавить обычный объект') + form.button('ДобавитьЗапрос', 'Добавить реальный объект запросом') + form.button('ДобавитьВиртуальный', 'Добавить виртуальный объект запросом'))
                objects += form.horizontal('ИзменениеПравил',form.button('ИзменитьОбъект', 'Изменить правило') + form.button('ЗадатьИмяПравила', 'Задать понятное имя') + form.button('УдалитьОбъект', 'Исключить правило') + form.button('ОбновитьОбъекты', 'Обновить'))
                objects += form.field('ТолькоПроблемные','Только правила с ошибками и предупреждениями',kind='boolean')
                objects += form.table('ОбъектыОбмена', [('Идентификатор','Идентификатор правила'),('Имя','Объект / правило'),('Источник','Источник'),('Приемник','Приёмник'),('Политика','Участие'),('Провайдер','Получение'),('Состояние','Состояние')], tree=True)
                export = form.field('ИмяПакета','Имя нового пакета') + form.field('РазмерПорции','Записей в порции (1–1000)') + form.field('РазмерЧасти','Предел части, КиБ (1–16384)')
                export += form.button('СеансовыеПараметры','Ввести общие параметры текущей подготовки') + form.button('ОбновитьКарты','Получить карты направленной пары')
                export += form.table('Карты',[('Имя','Карта'),('Редакция','Редакция')]) + form.button('ВыбратьКарту','Использовать выбранную карту') + form.button('СнятьКарту','Без входной карты')
                export += form.field('КартаПодготовки','Выбранная карта',readonly=True) + form.button('ПроверитьПравила','Проверить без исполнения запросов')
                export += form.table('Диагностика',[('Правило','Идентификатор правила'),('Объект','Объект / правило'),('Поле','Поле / набор'),('Уровень','Уровень'),('Описание','Диагностика')])
                export += form.button('ОткрытьДиагностикуПравила','Открыть правило текущей диагностики')
                export += form.button('Подготовить','Подготовить состав') + form.button('Остановить','Остановить подготовку')
                export += form.field('СтатусПодготовки','Ход подготовки',readonly=True,multiline=True) + form.field('Состав','Подготовленный состав',readonly=True,multiline=True)
                export += form.button('Опубликовать','Подтверждаю состав — сформировать новый пакет') + form.field('ПутьПакета','Итоговый пакет',readonly=True)
                export += form.field('ГраницаРеализации', 'Поддерживаемая среда', readonly=True)
                items = form.field('Состояние', 'Проект и состояние', readonly=True)
                pages = form.page('Проект','Проект обмена',project) + form.page('Правила','Правила обмена',rules) + form.page('Объекты','Объекты обмена',objects) + form.page('Выгрузка','Выгрузка',export)
                items += f'<Pages name="СтраницыПроекта" id="{form.id()}"><ChildItems>{pages}</ChildItems></Pages>'
                content = form.xml(name, items).replace('</Events>', '<Event name="BeforeClose">ПередЗакрытием</Event></Events>')
                source = ROOT / 'src_next/forms/Проект.bsl'
            elif form_name == 'Арт_Значение':
                items = form.field('ЗначениеЗадано', 'Значение задано', kind='boolean')
                items += form.button('Применить', 'Применить') + form.button('Отменить', 'Отмена')
                content = form.xml(name, items)
                source = ROOT / 'src_next/forms/Значение.bsl'
            elif form_name == 'Арт_ВыборОбъекта':
                items = form.field('Поиск', 'Поиск по имени') + form.button('Обновить', 'Найти')
                items += form.table('Варианты', [('Вид','Вид объекта'),('Представление','Наименование'),('Имя','Полное имя'),('Возможности','Доступные возможности')])
                items += form.button('Применить','Выбрать') + form.button('Отменить','Отмена')
                content = form.xml(name, items)
                source = ROOT / 'src_next/forms/ВыборОбъекта.bsl'
            elif form_name == 'Арт_СписокЗначений':
                for stored in ['ОписаниеТипаJSON','ЗначенияJSON']:
                    form.field(stored, stored)
                items = form.table('Значения',[('Представление','Значение'),('Данные','Типизированное значение')])
                items += form.button('Добавить','Добавить значение') + form.button('Изменить','Изменить значение') + form.button('Удалить','Исключить значение')
                items += form.button('Применить','Применить список') + form.button('Отменить','Отмена')
                content = form.xml(name, items)
                source = ROOT / 'src_next/forms/СписокЗначений.bsl'
            elif form_name == 'Арт_МастерПравила':
                for stored in ['БазовыеПравилаJSON','ЧерновикПравилJSON','СхемаJSON','ИдентификаторПравила','Способ','КореньПроекта','UUIDПриемника','ИсходноеПолеОтбора','ИсходныйОператорОтбора']:
                    form.field(stored, stored)
                types = form.field('ИсточникТип','Объект источника',readonly=True) + form.button('ВыбратьИсточник','Выбрать объект источника')
                types += form.field('ПриемникТип','Объект приёмника',readonly=True) + form.button('ВыбратьЦель','Выбрать объект из схемы приёмника')
                types += form.field('КолонкиКлюча','Колонки виртуальной идентичности через запятую') + form.button('СоздатьЧерновик','Начать настройку объекта')
                fields = form.field('Политика','Участие в обмене') + form.field('РежимЗаписи','Режим записи приёмника')
                fields += form.field('ПолитикаКода','Код / номер при создании') + form.field('ПоискUUID','Разрешить поиск по UUID',kind='boolean') + form.field('СохранятьUUID','Сохранять UUID источника при создании',kind='boolean')
                fields += form.field('РазрешитьРежимЗагрузки','Разрешить ОбменДанными.Загрузка у приёмника',kind='boolean') + form.field('РазрешитьПометку','Разрешить изменение пометки удаления',kind='boolean')
                fields += form.editable_table('Поля',[(c,l,k,e) for c,l,k,e in [
                    ('Имя','Поле источника','string',False),('ТипИсточника','Тип источника','string',False),('ЦелевоеПоле','Поле приёмника','string',True),('ТипПриемника','Тип приёмника','string',False),
                    ('ПустоеЗначение','Пустое значение','string',True),('ПолитикаКодаПоля','Код / номер поля','string',True),('Выгружать','Выгружать','boolean',True),('Искать','В ключах поиска','boolean',False),('Записывать','Записывать','boolean',True),('Стандартное','Стандартное','boolean',False),('Диагностика','Диагностика','string',False)]])
                fields += form.editable_table('Ключи',[('Номер','Приоритет альтернативы','string',True),('Поле','Поле ключа','string',True)],rows=True)
                fields += form.button('ПрименитьПоля','Проверить и применить поля и ключи к черновику')
                filters = form.editable_table('Отборы',[('Поле','Поле источника','string',True),('Оператор','Оператор','string',True),('Представление','Значения','string',False),('Данные','Служебное значение','string',False)],rows=True)
                filters += form.button('РедактироватьОтбор','Задать типизированные значения текущего условия') + form.button('ПрименитьОтборы','Применить отборы')
                datasets = form.table('НаборыПравила',[('Имя','Набор'),('Роль','Назначение'),('Провайдер','Получение'),('Полнота','Полнота')])
                datasets += form.button('ИзменитьНабор','Настроить выбранный набор') + form.button('ДобавитьНабор','Добавить независимый набор')
                dependencies = form.table('Зависимости',[('Поле','Поле'),('Тип','Тип зависимости'),('Правило','Существующее правило'),('Диагностика','Пояснение')])
                dependencies += form.button('ПроверитьЗависимости','Найти потенциальные зависимости') + form.button('ДобавитьЗависимость','Настроить выбранную зависимость как черновик')
                pages = form.page('Типы','1. Объект',types) + form.page('ПоляИКлючи','2. Поля и ключи',fields) + form.page('Условия','3. Отборы',filters) + form.page('Наборы','4. Запросы и наборы',datasets) + form.page('ЗависимостиПравила','5. Зависимости',dependencies)
                items = form.field('Статус','Диагностика',readonly=True,multiline=True) + form.pages('Шаги',pages)
                items += form.horizontal('КомандыМастера',form.button('Назад','Назад') + form.button('Далее','Далее') + form.button('Применить','Завершить мастер') + form.button('Отменить','Отмена'))
                content = form.xml(name,items)
                source = ROOT / 'src_next/forms/МастерПравила.bsl'
            elif form_name == 'Арт_Набор':
                for stored in ['ИсходныеПравилаJSON','ЧерновикJSON','ИдентификаторПравила','ИсходныйНаборJSON','СхемаJSON','ОписаниеКолонокJSON','ПодписьПредпросмотра','ВводJSON','БазоваяПодписьЗапроса']:
                    form.field(stored,stored)
                query = form.field('ИмяНабора','Имя набора') + form.field('Роль','Назначение набора') + form.field('Провайдер','Способ получения')
                query += form.field('ТекстЗапроса','Текст запроса',multiline=True) + form.button('Конструктор','Конструктор запроса') + form.field('ИндексРезультата','Индекс табличного результата с нуля')
                query += form.field('Полнота','Полнота набора') + form.field('ПолнотаПодтверждена','Подтверждаю полноту результата',kind='boolean')
                params = form.editable_table('ПараметрыЗапроса',[('Имя','Параметр запроса','string',False),('Режим','Способ задания','string',True),('Общий','Общий параметр','string',True),('Представление','Значение','string',False),('Данные','Служебное значение','string',False)],rows=True)
                params += form.button('НайтиПараметры','Найти параметры платформенным механизмом') + form.button('ЗначениеПараметра','Задать собственное значение / список')
                params += form.button('СеансовыеПараметры','Значения общих параметров для предпросмотра')
                columns = form.button('Предпросмотр','Выполнить предпросмотр запроса') + form.button('Автопривязка','Предложить совпадающие совместимые поля')
                columns += form.editable_table('Колонки',[(c,l,k,e) for c,l,k,e in [
                    ('Колонка','Колонка результата','string',False),('Тип','Тип и квалификаторы','string',False),('ПолеИсточника','Поле контракта','string',True),('ПолеПриемника','Поле приёмника','string',True),
                    ('Выгружать','Выгружать','boolean',True),('Искать','В ключ поиска','boolean',True),('Записывать','Записывать','boolean',True)]])
                columns += form.field('Просмотр','Первые 20 строк; ограничение не сокращает исполнение запроса',readonly=True,multiline=True)
                columns += form.field('ЗаменаПривязокПодтверждена','Разрешаю исключить прежние привязки, отсутствующие в новом результате',kind='boolean')
                identity = form.field('КолонкиИдентичности','Колонки идентичности через запятую') + form.field('КолонкиВладельца','Колонки ключа владельца через запятую')
                identity += form.field('КолонкаПорядка','Колонка порядка') + form.field('ТипНабора','Тип регистра из схемы приёмника')
                identity += form.editable_table('ВиртуальныеСвязи',[('Поле','Поле набора','string',True),('Правило','Виртуальное правило','string',True),('Колонки','Упорядоченные колонки ключа через запятую','string',True)],rows=True)
                pages = form.page('Запрос','1. Набор и запрос',query) + form.page('Параметры','2. Параметры',params) + form.page('КолонкиРезультата','3. Предпросмотр и поля',columns) + form.page('Идентичность','4. Ключи и связи',identity)
                items = form.field('Статус','Диагностика',readonly=True,multiline=True) + form.pages('Шаги',pages) + form.button('Применить','Применить набор к черновику правила') + form.button('Отменить','Отмена')
                content = form.xml(name,items); source = ROOT / 'src_next/forms/Набор.bsl'
            elif form_name == 'Арт_Параметр':
                for stored in ['ИсходныйJSON','ЗначенияJSON','Контекст','СохраненныйТипJSON']:
                    form.field(stored,stored)
                definition = form.field('ИмяПараметра','Имя параметра') + form.field('Режим','Режим значения') + form.field('Конфиденциальный','Конфиденциальное сеансовое значение',kind='boolean')
                definition += form.editable_table('Типы',[('Имя','Допустимый тип','string',True)],rows=True)
                definition += form.field('Разрядность','Разрядность числа (0 — без ограничения)') + form.field('Точность','Знаков после запятой') + form.field('Неотрицательное','Только неотрицательное число',kind='boolean')
                definition += form.field('ДлинаСтроки','Предельная длина строки (0 — без ограничения)') + form.field('ЧастьДаты','Состав даты')
                values = form.field('ЭтоСписок','Список значений',kind='boolean') + form.field('ПредставлениеЗначений','Значения',readonly=True,multiline=True) + form.button('ВвестиЗначения','Задать типизированные значения')
                items = form.pages('Страницы',form.page('Определение','Определение и тип',definition)+form.page('Значения','Значения',values))
                items += form.button('Применить','Применить параметр') + form.button('Отменить','Отмена')
                content = form.xml(name,items); source = ROOT / 'src_next/forms/Параметр.bsl'
            elif form_name == 'Арт_ОбщиеПараметры':
                for stored in ['ПравилаJSON','ЧерновикJSON','ВводJSON','Контекст']:
                    form.field(stored,stored)
                items = form.table('ПараметрыОбмена',[('Имя','Имя'),('Режим','Режим'),('Тип','Тип'),('Представление','Значение')])
                items += form.button('Добавить','Добавить общий параметр') + form.button('Изменить','Изменить / ввести значение')
                items += form.button('Применить','Применить') + form.button('Отменить','Отмена')
                content = form.xml(name,items); source = ROOT / 'src_next/forms/ОбщиеПараметры.bsl'
            write(destination / name / f'Forms/{form_name}/Ext/Form.xml', content)
            source_text = source.read_text(encoding='utf-8-sig')
            if testing is True and form_name == 'Арт_Форма':
                source_text += '\n' + (ROOT / 'tests/stage5_1/СценарийСозданияНабора.bsl').read_text(encoding='utf-8-sig')
                hook = '    Элементы.Режим.УстановитьДействие("ПриИзменении", "РежимПриИзменении");'
                source_text = source_text.replace(hook, hook + '\n' + '''    Если Параметры.Свойство("ПроверкаПроекции5_1") Тогда
        Контекст = Параметры.ПроверкаПроекции5_1;
        РабочийКаталог = Контекст.root; ТекущийПриемник = Контекст.target;
        РабочиеПравилаJSON = Контекст.rules; БазаПравилJSON = Контекст.base; ЗагруженныйНабор = Контекст.set;
        ИмяНабора = ЗагруженныйНабор; ОбновитьПроектНаСервере();
    КонецЕсли;''', 1)
            if testing == 'close' and form_name == 'Арт_Форма':
                hook = '    Элементы.Режим.УстановитьДействие("ПриИзменении", "РежимПриИзменении");'
                source_text = source_text.replace(hook, hook + '\n' + '''    Контекст = РеквизитФормыВЗначение("Объект").ПодготовитьКонтекстЗакрытия5_1().Закрытие5_1;
    РабочийКаталог = Контекст.root; ТекущийПриемник = Контекст.target;
    РабочиеПравилаJSON = Контекст.rules; БазаПравилJSON = Контекст.base; ЗагруженныйНабор = Контекст.set;
    ИмяНабора = ЗагруженныйНабор; ОбновитьПроектНаСервере();''', 1)
            if testing:
                source_text = source_text.replace('ВнешняяОбработка.' + NAME + '.', 'ВнешняяОбработка.' + name + '.')
            write(destination / name / f'Forms/{form_name}/Ext/Form/Module.bsl', source_text)


if __name__ == '__main__':
    generate()
