"""Independent Next EPF: adapted contracts, reachable export core, authored forms."""
import hashlib
import json
import re
from pathlib import Path
from uuid import NAMESPACE_URL, uuid5
from xml.sax.saxutils import escape
from generate_next_contracts import generate as generate_contracts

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
        qualifiers = '<v8:NumberQualifiers><v8:Digits>20</v8:Digits><v8:FractionDigits>0</v8:FractionDigits><v8:AllowedSign>Any</v8:AllowedSign></v8:NumberQualifiers>' if kind == 'decimal' else ''
        self.attributes.append(f'<Attribute name="{name}" id="{self.id()}"><Type><v8:Type>xs:{kind}</v8:Type>{qualifiers}</Type></Attribute>')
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
            details = '<MultiLine>true</MultiLine><Width>35</Width>' if (name, column) in {('Колонки', 'Тип'), ('Поля', 'ТипИсточника'), ('Поля', 'ТипПриемника')} else ''
            items.append(f'<{tag} name="{name}{column}" id="{self.id()}"><DataPath>{name}.{column}</DataPath>{title(label)}' + ('' if editable else '<ReadOnly>true</ReadOnly>') + details + f'</{tag}>')
        self.attributes.append(f'<Attribute name="{name}" id="{self.id()}"><Type><v8:Type>v8:ValueTable</v8:Type></Type><Columns>{"".join(definitions)}</Columns></Attribute>')
        change = 'true' if rows else 'false'
        return f'<Table name="{name}" id="{self.id()}"><Height>8</Height><VerticalStretch>false</VerticalStretch><AutoInsertNewRow>{change}</AutoInsertNewRow><ChangeRowSet>{change}</ChangeRowSet><DataPath>{name}</DataPath><ChildItems>{"".join(items)}</ChildItems></Table>'

    def pages(self, name, pages):
        return f'<Pages name="{name}" id="{self.id()}"><ChildItems>{pages}</ChildItems></Pages>'

    def xml(self, name, items, event='OnCreateAtServer', handler='ПриСозданииНаСервере'):
        return f'''<?xml version="1.0" encoding="UTF-8"?><Form xmlns="http://v8.1c.ru/8.3/xcf/logform" xmlns:v8="{V8}" xmlns:cfg="http://v8.1c.ru/8.1/data/enterprise/current-config" xmlns:xs="http://www.w3.org/2001/XMLSchema" version="2.18"><AutoCommandBar name="КоманднаяПанель" id="-1"/><Events><Event name="{event}">{handler}</Event></Events><ChildItems>{items}</ChildItems><Attributes><Attribute name="Объект" id="1"><Type><v8:Type>cfg:ExternalDataProcessorObject.{name}</v8:Type></Type><MainAttribute>true</MainAttribute></Attribute>{''.join(self.attributes)}</Attributes><Commands>{''.join(self.commands)}</Commands></Form>'''


def assemble_core(testing=False):
    schema = generate_contracts()
    encoded = json.dumps(schema, ensure_ascii=False, separators=(',', ':')).replace('"', '""')
    embedded = 'Перем ПоследнийОтчетЗагрузки;\nПерем АктивныеЗамерыПодготовки;\nПерем КэшСхемыКонтрактов;\nПерем КэшМетаданныхРедактора;\nПерем КэшПравилРедактора;\nФункция ВстроеннаяСхемаКонтрактов()\nЕсли КэшСхемыКонтрактов = Неопределено Тогда\nКэшСхемыКонтрактов = ЗначениеИзJSON("' + encoded + '");\nКонецЕсли;\nВозврат КэшСхемыКонтрактов;\nКонецФункции\n'
    overrides = {p.name: p for p in (ROOT / 'src_next/core').glob('*.bsl')}
    modules = [overrides.pop(p.name, p) for p in sorted((ROOT / 'src/modules').glob('*.bsl'))]
    modules.extend(sorted(overrides.values()))
    additions = sorted((ROOT / 'src_next/modules').glob('*.bsl'))
    records = []
    for path in modules + additions:
        records.append(dict(path=path.relative_to(ROOT).as_posix(), status='adapted' if path.parent.name == 'core' else 'reused' if path in modules else 'new', sha256=hashlib.sha256(path.read_bytes()).hexdigest()))
    # Keep only functions reachable from Next services/forms. Loading algorithms
    # are adapted under the approved scope; historical virtual-key history stays out.
    sources = {path: path.read_text(encoding='utf-8-sig') for path in modules + additions}
    pattern = r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)'
    blocks = {}
    for path, source in sources.items():
        for match in re.finditer(pattern, source):
            key = match[1].casefold()
            if key in blocks:
                raise ValueError('Duplicate definition: ' + key)
            blocks[key] = (path, match[0])
    def calls(source):
        source = re.sub(r'"(?:[^"]|"")*"|//[^\n]*', '', source)
        return {name.casefold() for name in re.findall(r'(\w+)\s*\(', source)} & blocks.keys()
    roots = {key for key, (path, _) in blocks.items() if path in additions}
    # Public recovery API remains a product entry even without a UI call.
    public_roots = {'прочитатьпланзагрузки'}
    if not public_roots <= blocks.keys():
        raise ValueError('Missing public recovery entry')
    roots |= public_roots
    entry_paths = list((ROOT / 'src_next/forms').glob('*.bsl'))
    if testing:
        entry_paths += list((ROOT / 'tests/feedback').glob('*.bsl'))
    for path in entry_paths:
        roots |= calls(path.read_text(encoding='utf-8-sig'))
    included = set()
    queue = list(roots)
    while queue:
        key = queue.pop()
        if key in included:
            continue
        included.add(key)
        queue.extend(calls(blocks[key][1]) - included)
    selected_paths = {blocks[key][0] for key in included}
    records = [record for record in records if ROOT / record['path'] in selected_paths]
    for record in records:
        record['functions'] = [key for key, (path, _) in blocks.items() if key in included and path == ROOT / record['path']]
    core = embedded + '\n'.join(block for key, (_, block) in blocks.items() if key in included)
    dependency_report = dict(rootPolicy='public API, services and authored forms; feedback roots only in test assembly', publicRoots=sorted(public_roots), roots=sorted(roots), included=sorted(included), excluded=sorted(blocks.keys() - included), edges={key: sorted(calls(blocks[key][1]) - {key}) for key in sorted(included)})
    if not testing:
        write(ROOT / 'src_next/dependency-manifest.json', json.dumps(dependency_report, ensure_ascii=False, indent=2))
    definitions = re.findall(r'^(?:Функция|Процедура)\s+(\w+)\s*\(', core, re.M | re.I)
    if len(set(s.casefold() for s in definitions)) != len(definitions):
        raise ValueError('Duplicate BSL procedure/function')
    manifest = dict(formatVersion=2, baseline='155080f675d1baeb0447e58b11d2234206f036a6', order='lexicographic, reachable functions only', modules=records, adapted=[r['path'] for r in records if r['status']=='adapted'], excludedForms=[p.name for p in (ROOT / 'src/forms').glob('*.bsl')], note='Next export and adapted loading; source-level call graph in dependency-manifest.json; historical sources retained.')
    if not testing:
        write(ROOT / 'src_next/core-manifest.json', json.dumps(manifest, ensure_ascii=False, indent=2) + '\n')
    return core


def generate():
    core = assemble_core()
    test_core = assemble_core(testing=True)
    for testing in (False, True):
        name = NAME + ('Тесты' if testing else '')
        destination = ROOT / ('build/next-tests-src' if testing else 'src_next/epf')
        forms = ['Арт_Форма', 'Арт_Значение', 'Арт_ВыборОбъекта', 'Арт_МастерПравила', 'Арт_СписокЗначений', 'Арт_Набор', 'Арт_Параметр', 'Арт_ОбщиеПараметры', 'Арт_ВыборСтроки']
        if testing:
            forms = ['Арт_Тесты'] + forms
        children = ''.join(f'<Form>{form}</Form>' for form in forms)
        default_form = 'Арт_Тесты' if testing is True else 'Арт_Форма'
        write(destination / (name + '.xml'), document(f'''<ExternalDataProcessor uuid="{uid(name)}"><InternalInfo><xr:ContainedObject><xr:ClassId>c3831ec8-d8d5-4f93-8a22-f9bfae07327f</xr:ClassId><xr:ObjectId>{uid(name+'contained')}</xr:ObjectId></xr:ContainedObject><xr:GeneratedType name="ExternalDataProcessorObject.{name}" category="Object"><xr:TypeId>{uid(name+'type')}</xr:TypeId><xr:ValueId>{uid(name+'value')}</xr:ValueId></xr:GeneratedType></InternalInfo><Properties><Name>{name}</Name><Synonym><v8:item><v8:lang>ru</v8:lang><v8:content>UDE-Next</v8:content></v8:item></Synonym><DefaultForm>ExternalDataProcessor.{name}.Form.{default_form}</DefaultForm></Properties><ChildObjects>{children}</ChildObjects></ExternalDataProcessor>'''))
        module = test_core if testing else core
        if testing:
            module += '\n' + '\n'.join(p.read_text(encoding='utf-8-sig') for p in sorted((ROOT / 'tests/feedback').glob('Проверки*.bsl')))
        write(destination / name / 'Ext/ObjectModule.bsl', module)
        for form_name in forms:
            write(destination / name / f'Forms/{form_name}.xml', document(f'<Form uuid="{uid(name+form_name)}"><Properties><Name>{form_name}</Name><FormType>Managed</FormType></Properties></Form>'))
            form = Form()
            if testing and form_name == 'Арт_Тесты':
                content = form.xml(name, '', 'OnOpen', 'ПриОткрытии')
                source = ROOT / 'tests/feedback/ТестоваяФорма.bsl'
            elif form_name == 'Арт_Форма':
                for stored in ['ТекущийПриемник', 'БазаПравилJSON', 'РабочиеПравилаJSON', 'ЗагруженныйНабор', 'АдресЗадания', 'ФазаПодготовки', 'АдресФоновогоЗапуска', 'ИдентификаторФоновогоЗапуска', 'АдресДвоичныхДанныхEPF', 'НачалоЧасовПодготовки',  'ВыбраннаяКарта','КлючДиагностики','ПравилаДиагностикиJSON','СнимокДиагностикиJSON','ФактическаяДиагностикаJSON','ПроверенныеПравилаJSON','СхемаКонтекстаJSON','ИмяПроектаСеанса','ТекущийКлючКонтекста','АдресИндексаМетаданных','КлючИндексаМетаданных','АдресИсточникаМетаданных','АдресРедактированияМастера']:
                    if stored != 'ИдентификаторФоновогоЗапуска':
                        form.field(stored, stored, kind='decimal' if stored == 'НачалоЧасовПодготовки' else 'string')
                form.field('ЗакрытиеРазрешено','ЗакрытиеРазрешено',kind='boolean')
                form.field('ЗавершениеПоЗапросу','ЗавершениеПоЗапросу',kind='boolean')
                project = form.field('Режим', 'Режим работы') + form.button('ВыбратьКаталог', 'Выбрать рабочую папку')
                project += form.field('РабочийКаталог', 'Рабочая папка (на сервере 1С)', readonly=False)
                project += form.field('ИмяПроекта', 'Имя нового проекта')
                project += form.horizontal('КомандыПроекта',form.button('СоздатьПроект', 'Создать проект в пустой папке') + form.button('ОткрытьПроект', 'Открыть проект'))
                project += form.field('Источник', 'Источник', readonly=True) + form.field('ИмяПрофиля', 'Имя нового участника')
                project += form.horizontal('КомандыПрофилей',form.button('СоздатьИсточник', 'Создать источник') + form.button('СоздатьПриемник', 'Создать приёмника'))
                project += form.table('Приемники', [('Имя','Приёмник'),('UUID','Идентификатор')]) + form.button('ВыбратьПриемник', 'Выбрать приёмника')
                project += form.field('Приемник', 'Выбранный приёмник', readonly=True)
                project += form.field('ТекущаяБазаПодтверждена', 'Подтверждаю принадлежность текущей базы выбранному профилю', kind='boolean')
                project += form.button('ВыгрузитьСхему', 'В базе приёмника: выгрузить схему') + form.field('СтатусСхемы', 'Схема приёмника', readonly=True)
                project += form.button('СхемаВФоне','Сформировать схему текущего участника в фоне') + form.button('ОстановитьСхему','Остановить формирование схемы')
                project += form.button('СхемаИсточникаСинхронно','Синхронная схема источника') + form.field('ИдентификаторСхемы','Идентификатор запуска схемы') + form.button('ПодключитьсяКСхеме','Подключиться к формированию схемы')
                form.field('АдресКонтекстаСхемы','Контекст схемы')
                form.field('ФазаСхемы','Фаза схемы')
                rules = form.field('ИмяНабора', 'Имя набора правил') + form.editable_table('Наборы', [('Рабочий','Рабочий набор','boolean',False),('Имя','Набор','string',False),('Редакция','Редакция','string',False)])
                rules += form.horizontal('КомандыНабора',form.button('НовыйНабор', 'Создать пустой набор') + form.button('ОткрытьНабор', 'Открыть выбранный набор') + form.button('СохранитьНабор', 'Сохранить новую редакцию') + form.button('ПроверитьИсториюНабора', 'Проверить историю набора'))
                rules += form.button('ИмпортНабор','Импортировать набор')
                rules += form.button('ОбщиеПараметры','Настроить общие параметры набора')
                rules += form.field('РасширенныйРежим','Показать расширенный редактор JSON',kind='boolean')
                rules += form.field('РасширенныеПравилаJSON', 'Дополнительно: документ правил JSON', multiline=True) + form.button('ПрименитьРасширенныеПравила', 'Применить расширенные изменения')
                objects = form.horizontal('ДобавлениеПравил',form.button('ДобавитьОбъект', 'Добавить объект к обмену'))
                objects += form.horizontal('ИзменениеПравил',form.button('ИзменитьОбъект', 'Изменить правило') + form.button('ЗадатьИмяПравила', 'Задать понятное имя') + form.button('УдалитьОбъект', 'Исключить правило') + form.button('ОбновитьОбъекты', 'Обновить'))
                objects += form.horizontal('РучнаяДиагностика',form.button('ПроверитьПравило','Проверить правило') + form.button('ПроверитьПравила','Проверить все правила') + form.button('ПоказатьДиагностику','Показать диагностику'))
                objects += form.field('ТолькоПроблемные','Только правила с ошибками и предупреждениями',kind='boolean')
                objects += form.table('ОбъектыОбмена', [('Идентификатор','Идентификатор правила'),('Имя','Объект / правило'),('Источник','Источник'),('Приемник','Приёмник'),('Политика','Участие'),('Провайдер','Получение'),('Состояние','Состояние')], tree=True)
                export = form.field('ИмяПакета','Имя нового пакета')
                export += form.field('ПодготовкаВФоне','Подготавливать состав в фоне через БСП',kind='boolean')
                export += form.field('ПричинаДоступностиФона','Доступность фонового режима',readonly=True)
                form.field('ЗакрытьПослеПодготовки','ЗакрытьПослеПодготовки',kind='boolean')
                extra = form.field('РазмерПорции','Записей в порции (1–1000)') + form.field('РазмерЧасти','Предел части, КиБ (1–16384)')
                export += f'<UsualGroup name="ДополнительныеНастройки" id="{form.id()}">{title("Дополнительные настройки")}<ChildItems>{extra}</ChildItems></UsualGroup>'
                export += form.table('Диагностика',[('Правило','Идентификатор правила'),('Объект','Объект / правило'),('Поле','Поле / набор'),('Код','Код'),('Фаза','Фаза'),('Уровень','Уровень'),('Количество','Случаев'),('Описание','Диагностика')])
                export += form.button('ОткрытьДиагностикуПравила','Открыть правило текущей диагностики')
                export += form.button('Подготовить','Подготовить состав') + form.button('Остановить','Остановить подготовку')
                export += form.button('ПолучитьТехническийОтчет','Показать технические замеры') + form.field('ТехническиеЗамеры','Технические замеры (JSON)',readonly=True,multiline=True)
                form.field('Состав','Технический состав')
                form.field('ПоследнееХранениеМС','ПоследнееХранениеМС',kind='decimal')
                export += form.field('СтатусПодготовки','Ход подготовки',readonly=True) + form.field('ВремяПодготовки','Прошло секунд',readonly=True)
                export += form.editable_table('ТаблицаСостава',[('Объект','Объект / правило','string',False)] + [(n,l,'decimal',False) for n,l in [('Самостоятельно','Самостоятельно'),('ПоЗависимостям','По зависимостям'),('ВсегоОбъектов','Всего объектов'),('СсылокПоиска','Ссылок поиска'),('СтрокТЧ','Строк ТЧ'),('ЗаписейРегистров','Записей регистров'),('Констант','Констант'),('БайтДанных','Байт XML данных без оболочек')]])
                export += form.button('Опубликовать','Сформировать пакет') + form.field('ПутьПакета','Итоговый пакет',readonly=True)
                export += form.field('ИдентификаторФоновогоЗапуска','Идентификатор запуска выгрузки (для повторного подключения)')
                export += form.button('ПодключитьсяКВыгрузке','Подключиться к запуску выгрузки')
                export += form.field('РазмерПакета','Размер ZIP, байт',readonly=True) + form.button('ОткрытьПапкуПакета','Открыть папку пакета')
                export += form.field('ГраницаРеализации', 'Поддерживаемая среда', readonly=True)
                items = form.field('Состояние', 'Проект и состояние', readonly=True)
                loading = form.field('ПакетДляЗагрузки','Пакет для загрузки: путь, доступный серверу')
                loading += form.field('СохраненныйПланЗагрузки','Сохранённый план: серверный путь') + form.button('ОткрытьПланЗагрузки','Открыть сохранённый план для проверки / продолжения')
                loading += form.button('СписокПлановЗагрузки','Выбрать сохранённый план')
                loading += form.field('ЗагрузкаВФоне','Подготовка и запись в фоне БСП',kind='boolean')
                loading += form.button('ПоказатьЗамерыЗагрузки','Показать технические замеры') + form.field('ЗамерыЗагрузкиJSON','Технические замеры загрузки (JSON)',readonly=True,multiline=True)
                loading += form.field('ИдентификаторЗагрузки','Идентификатор запуска (для подключения после закрытия)')
                loading += form.horizontal('УправлениеФономЗагрузки',form.button('ПодключитьсяКЗагрузке','Подключиться к запуску')+form.button('ОстановитьЗагрузку','Остановить на безопасной границе'))
                form.field('ФазаФонаЗагрузки','Фаза фона')
                form.field('АдресКонтекстаЗагрузки','Адрес контекста')
                loading += form.button('ПодготовитьЗагрузку','Сопоставить весь пакет / пересчитать план')
                loading += form.field('СостояниеЗагрузки','Статус, фаза и диагностика загрузки',readonly=True,multiline=True)
                summary = form.table('СводкаЗагрузки',[(n,l) for n,l in [('Объект','Объект метаданных'),('Тип','Полное имя'),('Всего','Всего'),('Найдено','Найдено (включая обновление)'),('Создание','Создание'),('Обновление','Обновление'),('БезЗаписи','Без записи'),('Проблемы','Проблемы')]])
                details = form.field('ОтборЗагрузки','Отбор')
                details += form.table('СопоставленияЗагрузки',[(n,l) for n,l in [('Ключ','Идентичность / назначение'),('ТипИсточника','Тип источника'),('UUIDИсточника','UUID источника'),('ТипПриемника','Тип приёмника'),('UUIDПриемника','UUID цели'),('Источник','Источник'),('Приемник','Приёмник'),('Действие','Действие'),('Статус','Статус поиска'),('Причина','Диагностика'),('РучнойUUID','Ручное соответствие'),('КлючЗаписи','Ключ независимой записи'),('Наборы','Полная замена: было → будет')]])
                details += form.horizontal('ПорцииЗагрузки',form.button('ПредыдущаяПорцияЗагрузки','Назад')+form.button('СледующаяПорцияЗагрузки','Далее'))
                details += form.field('СтраницаЗагрузки','Порция',readonly=True)
                details += form.horizontal('РучноеРешениеЗагрузки',form.button('ВыбратьЦельЗагрузки','Выбрать существующий объект')+form.button('ОчиститьЦельЗагрузки','Очистить ручное соответствие')+form.button('ПоляОперацииЗагрузки','Просмотреть поля'))
                details += form.field('РучнойUUIDЗагрузки','UUID цели (технический ввод)') + form.button('ПрименитьUUIDЗагрузки','Применить UUID к выбранной строке')
                details += form.button('УниверсальныйВыборЦели','Выбрать элемент или группу справочника')
                details += form.field('ПодтверждаюРазличияСтруктурыУчета','Подтверждаю различия в структуре учёта выбранной пары счетов',kind='boolean')
                details += form.horizontal('РешениеПоСтруктуреСчета',form.button('ПодтвердитьРазличияСчета','Сохранить подтверждение различий выбранной пары')+form.button('ОтменитьПодтверждениеСчета','Отменить подтверждение выбранной пары'))
                details += form.table('ПоляЗагрузки', [('Поле','Поле'),('Было','Было'),('Будет','Будет')])
                loading += form.horizontal('ПланЗагрузки',summary+form.page('ДеталиЗагрузки','Детализация',details).replace('<Page ', '<UsualGroup ').replace('</Page>', '</UsualGroup>'))
                loading += form.field('ПодтвержденаЗагрузка','Подтверждаю запись всего подготовленного плана',kind='boolean')
                loading += form.button('ВыполнитьЗагрузку','Выполнить подготовленный план')
                for stored_loading in ('АдресПроекцииЗагрузки','ТипДетализацииЗагрузки','СмещениеЗагрузки','ВсегоДеталейЗагрузки'):
                    form.field(stored_loading,'Служебное состояние загрузки')
                pages = form.page('Проект','Проект обмена',project) + form.page('Правила','Правила обмена',rules) + form.page('Объекты','Объекты обмена',objects) + form.page('Выгрузка','Выгрузка',export) + form.page('Загрузка','Загрузка',loading)
                items += f'<Pages name="СтраницыПроекта" id="{form.id()}"><ChildItems>{pages}</ChildItems></Pages>'
                content = form.xml(name, items).replace('</Events>', '<Event name="BeforeClose">ПередЗакрытием</Event></Events>')
                source = ROOT / 'src_next/forms/Проект.bsl'
            elif form_name == 'Арт_Значение':
                items = form.field('ЗначениеЗадано', 'Значение задано', kind='boolean')
                items += form.button('Применить', 'Применить') + form.button('Отменить', 'Отмена')
                content = form.xml(name, items)
                source = ROOT / 'src_next/forms/Значение.bsl'
            elif form_name == 'Арт_ВыборОбъекта':
                items = form.table('Варианты', [('Вид','Вид объекта'),('Представление','Наименование'),('Имя','Полное имя'),('Возможности','Доступные возможности')])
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
                for stored in ['АдресЧерновикаМастера','АдресРедактированияМастера','ТокенРедактированияМастера','АдресРедактораНабора','ВерсияЧерновика','ИдентификаторПравила','Способ','КореньПроекта','UUIDПриемника','ИсходноеПолеОтбора','ИсходныйОператорОтбора','ПроекцияИсточникаJSON']:
                    form.field(stored, stored)
                types = form.field('ИсточникТип','Объект источника (необязательно для запроса)').replace('</InputField>', '<TextEdit>true</TextEdit><ClearButton>true</ClearButton></InputField>') + form.button('ВыбратьИсточник','Выбрать объект источника')
                types += form.field('ПриемникТип','Объект приёмника') + form.button('ВыбратьЦель','Выбрать объект из схемы приёмника')
                types += form.button('СоздатьЧерновик','Начать настройку объекта')
                types += form.button('ПрименитьПереносКонстанты','Применить фиксированный перенос значения константы')
                types += form.button('ИсключитьПрежниеОтборы','Исключить прежние обычные отборы query-шапки')
                form.field('ПоляИзменены','ПоляИзменены',kind='boolean')
                form.field('ПоляЗагружены','ПоляЗагружены',kind='boolean')
                form.field('ОтборыЗагружены','ОтборыЗагружены',kind='boolean')
                form.field('ПредыдущийНаборПолей','ПредыдущийНаборПолей')
                fields = form.field('ВыбранныйНаборПолей','Набор данных') + form.field('СлужебныеКолонки','Служебные колонки',readonly=True)
                fields += form.field('Политика','Участие в обмене') + form.field('РежимЗаписи','Режим записи приёмника')
                fields += form.field('ПолитикаКода','Код / номер при создании') + form.field('СохранятьUUID','Сохранять UUID источника при создании',kind='boolean')
                fields += form.field('РазрешитьРежимЗагрузки','Использовать режим ОбменДанными.Загрузка',kind='boolean')
                fields += form.editable_table('Поля',[(c,l,k,e) for c,l,k,e in [
                    ('Имя','Поле / колонка источника','string',False),('ПолеКонтракта','Служебное имя поля','string',False),('ТипИсточника','Тип источника','string',False),('ЦелевоеПоле','Поле приёмника','string',True),('ТипПриемника','Тип приёмника','string',False),
                    ('ПравилоСсылки','Правило разрешения ссылки','string',True),('ПустоеЗначение','Пустое значение','string',True),('Выгружать','Выгружать','boolean',True),('Искать','В ключах поиска','boolean',False),('Записывать','Записывать','boolean',True),('Стандартное','Стандартное','boolean',False),('ОбязательнаяПередача','ОбязательнаяПередача','boolean',False),('МожноЗаписывать','МожноЗаписывать','boolean',False),('МожноВыбиратьПравилоСсылки','МожноВыбиратьПравилоСсылки','boolean',False),('СлужебноеПоле','СлужебноеПоле','boolean',False),('Диагностика','Особенности поля','string',False)]])
                fields += form.horizontal('МассовоВыгружать',form.button('ВыгружатьУстановитьВсем','Установить всем') + form.button('ВыгружатьСнятьВсем','Снять всем') + form.button('ВыгружатьУстановитьВыделенным','Установить выделенным') + form.button('ВыгружатьСнятьВыделенным','Снять выделенным'))
                fields += form.horizontal('МассовоЗаписывать',form.button('ЗаписыватьУстановитьВсем','Установить всем') + form.button('ЗаписыватьСнятьВсем','Снять всем') + form.button('ЗаписыватьУстановитьВыделенным','Установить выделенным') + form.button('ЗаписыватьСнятьВыделенным','Снять выделенным'))
                fields += form.field('ПояснениеКлючей','Ключи поиска объектов в приёмнике',readonly=True,multiline=True)
                fields += form.editable_table('РолиПризнаковУчета',[('Признак','Машинное имя признака учёта','string',True),('Роль','Количественный / валютный учёт (явная настройка)','string',True)],rows=True)
                fields += form.editable_table('Ключи',[('Номер','Номер ключа','string',True),('Поле','Поле источника','string',True)],rows=True)
                fields += form.button('ПрименитьПоля','Проверить и применить поля и ключи к черновику')
                fields += form.button('ИсключитьПоле','Исключить выбранное нестандартное поле')
                filters = form.editable_table('Отборы',[('Поле','Поле источника','string',True),('Оператор','Оператор','string',True),('ИсточникЗначения','Источник значения','string',True),('ОбщийПараметр','Общий параметр','string',True),('Представление','Значения','string',False),('Данные','Служебное значение','string',False)],rows=True)
                filters += form.button('РедактироватьОтбор','Задать типизированные значения текущего условия') + form.button('ПрименитьОтборы','Применить отборы')
                datasets = form.table('НаборыПравила',[('Имя','Идентификатор набора'),('Название','Набор'),('Роль','Назначение'),('Провайдер','Получение'),('Полнота','Полнота')])
                datasets += form.button('ИзменитьНабор','Настроить выбранный набор') + form.button('ДобавитьНабор','Добавить набор данных')
                datasets += form.button('ПоляНабора','Настроить поля выбранного набора') + form.button('ИсключитьНабор','Исключить выбранный набор')
                dependencies = form.table('Зависимости',[('Поле','Поле'),('Тип','Тип зависимости'),('Правило','Идентификатор правила'),('ИмяПравила','Правило обмена'),('Состояние','Состояние'),('Диагностика','Пояснение')])
                dependencies += form.button('ПроверитьЗависимости','Найти потенциальные зависимости') + form.button('ДобавитьЗависимость','Добавить правило зависимости')
                form.field('МаршрутМастера','МаршрутМастера')
                form.field('ТекущийШагМастера','ТекущийШагМастера')
                enum_values = form.editable_table('СоответствияЗначений',[('Источник','Значение источника','string',False),('Приемник','Значение приёмника','string',True)])
                pages = form.page('Типы','Объект',types) + form.page('Наборы','Запросы и наборы',datasets) + form.page('ПоляИКлючи','Поля и ключи',fields) + form.page('Условия','Отборы',filters) + form.page('ЗависимостиПравила','Зависимости',dependencies) + form.page('ЗначенияПеречисления','Соответствия значений',enum_values)
                items = form.field('Статус','Диагностика',readonly=True,multiline=True) + form.pages('Шаги',pages)
                items += form.horizontal('КомандыМастера',form.button('Применить','Завершить мастер') + form.button('Отменить','Отмена'))
                items += form.field('ЗамерятьПроекциюПолей', 'Замерять построение полей', kind='boolean')
                items += form.field('ЗамерПолейJSON', 'Последний замер построения полей (JSON)', readonly=True, multiline=True)
                content = form.xml(name,items)
                content = content.replace("</Events>", '<Event name="OnClose">ПриЗакрытии</Event></Events>')
                source = ROOT / 'src_next/forms/МастерПравила.bsl'
            elif form_name == 'Арт_Набор':
                form.field('ВиртуальныйОбъект','ВиртуальныйОбъект',kind='boolean')
                form.field('ЗамерятьПредпросмотр','ЗамерятьПредпросмотр',kind='boolean')
                for stored in ['АдресСеансаНабора','ТокенСеансаНабора','АдресСамостоятельногоНабора','ИдентификаторПравила','ИсходныйНаборJSON','ОписаниеКолонокJSON','ПодписьПредпросмотра','БазоваяПодписьЗапроса']:
                    form.field(stored,stored)
                query = form.field('ИмяНабора','Табличная часть приёмника') + form.field('Роль','Назначение набора') + form.field('Провайдер','Способ получения')
                query += form.field('ИсточникТЧ','Табличная часть источника')
                query += form.field('ТипНабора','Регистр приёмника')
                query += form.field('КолонкиИдентичности','Естественный ключ независимого регистра (поля приёмника)',readonly=True)
                query += form.field('ТекстЗапроса','Текст запроса',multiline=True) + form.button('Конструктор','Конструктор запроса')
                params = form.editable_table('ПараметрыЗапроса',[('Имя','Параметр запроса','string',False),('Режим','Внутренний источник','string',False),('Общий','Общий параметр','string',True),('Представление','Значение','string',False),('Данные','Служебное значение','string',False),('Тип','Сохранённое описание типа','string',False)],rows=True)
                params += form.button('НайтиПараметры','Найти параметры платформенным механизмом') + form.button('ЗначениеПараметра','Задать собственное значение / список')
                columns = form.button('Предпросмотр','Выполнить предпросмотр запроса')
                columns += form.editable_table('Колонки',[(c,l,k,e) for c,l,k,e in [
                    ('Колонка','Колонка результата','string',False),('Тип','Тип и квалификаторы','string',False),('ПолеИсточника','Поле контракта','string',False),('ПолеПриемника','Поле приёмника','string',False),
                    ('Выгружать','Выгружать','boolean',False),('Искать','В ключах поиска','boolean',False),('Записывать','Записывать','boolean',False)]])
                columns += form.field('ПояснениеПросмотра','Первые 20 строк; ограничение не сокращает исполнение запроса',readonly=True)
                columns += form.table('ПросмотрСтрок', [])
                columns += form.field('ЗамерПредпросмотраJSON', 'Последний замер предпросмотра (JSON)', readonly=True, multiline=True)
                columns += form.field('ЗаменаПривязокПодтверждена','Разрешаю исключить прежние привязки, отсутствующие в новом результате',kind='boolean')
                identity = form.field('ПояснениеСвязей','Назначение виртуальных связей',readonly=True,multiline=True)
                identity += form.editable_table('ВиртуальныеСвязи',[('Поле','Поле набора','string',True),('Правило','Правило связанного объекта','string',True),('Колонки','Колонка UUID','string',True)],rows=True)
                pages = form.page('Запрос','1. Набор и запрос',query) + form.page('Параметры','2. Параметры',params) + form.page('КолонкиРезультата','3. Описание результата',columns) + form.page('Идентичность','Виртуальные связи',identity)
                items = form.field('Статус','Диагностика',readonly=True,multiline=True) + form.pages('Шаги',pages) + form.button('Применить','Применить набор к черновику правила') + form.button('Отменить','Отмена')
                content = form.xml(name,items); source = ROOT / 'src_next/forms/Набор.bsl'
            elif form_name == 'Арт_Параметр':
                for stored in ['ИсходныйJSON','ЗначенияJSON','Контекст']:
                    form.field(stored,stored)
                items = form.field('ИмяПараметра','Имя параметра') + form.field('ТипПараметра','Тип')
                items += form.field('ЭтоСписок','Список значений',kind='boolean') + form.field('ЗначениеЗадано','Значение задано (включая пустое)',kind='boolean')
                items += form.horizontal('ВводПараметра','') + form.button('Сгенерировать','Сгенерировать UUID')
                items += form.field('Статус','Состояние',readonly=True)
                items += form.button('Применить','Применить параметр') + form.button('Отменить','Отмена')
                content = form.xml(name,items); source = ROOT / 'src_next/forms/Параметр.bsl'
            elif form_name == 'Арт_ВыборСтроки':
                for stored in ('Вид','Корень','Приемник','АдресПроекции','Ключ','Смещение','ПослеUUID'):
                    form.field(stored,stored)
                items = form.field('Поиск','Начало наименования') + form.button('НайтиСтроки','Найти')
                items += form.table('СтрокиВыбора',[('Идентификатор','Идентификатор'),('Представление','Объект / пакет'),('Состояние','Состояние'),('Дата','UTC'),('Единицы','Выполнено / всего / осталось'),('Причина','Диагностика')])
                items += form.button('Далее','Следующая порция') + form.button('Выбрать','Выбрать') + form.button('Отменить','Отмена')
                content = form.xml(name,items); source = ROOT / 'src_next/forms/ВыборСтроки.bsl'
            elif form_name == 'Арт_ОбщиеПараметры':
                for stored in ['ПравилаJSON','ЧерновикJSON','Контекст']:
                    form.field(stored,stored)
                items = form.table('ПараметрыОбмена',[('Имя','Имя'),('Тип','Тип'),('Представление','Значение')])
                items += form.button('Добавить','Добавить общий параметр') + form.button('Изменить','Изменить / ввести значение')
                items += form.button('Применить','Применить') + form.button('Отменить','Отмена')
                content = form.xml(name,items); source = ROOT / 'src_next/forms/ОбщиеПараметры.bsl'
            write(destination / name / f'Forms/{form_name}/Ext/Form.xml', content)
            source_text = source.read_text(encoding='utf-8-sig')
            if testing is True and form_name == 'Арт_Форма':
                source_text += '\n' + (ROOT / 'tests/feedback/ФормаПроекта.bsl').read_text(encoding='utf-8-sig')
            if testing:
                source_text = source_text.replace('ВнешняяОбработка.' + NAME + '.', 'ВнешняяОбработка.' + name + '.')
            write(destination / name / f'Forms/{form_name}/Ext/Form/Module.bsl', source_text)


if __name__ == '__main__':
    generate()
