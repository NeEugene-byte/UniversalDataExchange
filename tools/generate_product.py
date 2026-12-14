"""Compile own BSL source fragments into supported EPF XML; no runtime eval."""
import json
from pathlib import Path
from uuid import NAMESPACE_URL, uuid5
from xml.sax.saxutils import escape
ROOT=Path(__file__).resolve().parents[1]
MD='http://v8.1c.ru/8.3/MDClasses'; V8='http://v8.1c.ru/8.1/data/core'; XR='http://v8.1c.ru/8.3/xcf/readable'
def uid(key):return str(uuid5(NAMESPACE_URL,'UniversalDataExchange/product/v1/'+key))
def write(path,text):path.parent.mkdir(parents=True,exist_ok=True);path.write_text(text,encoding='utf-8-sig')
def document(body):
    return f'<?xml version="1.0" encoding="UTF-8"?><MetaDataObject xmlns="{MD}" xmlns:v8="{V8}" xmlns:xr="{XR}" xmlns:cfg="http://v8.1c.ru/8.1/data/enterprise/current-config" xmlns:xs="http://www.w3.org/2001/XMLSchema" version="2.18">'+body+'</MetaDataObject>'
def title(text):return '<Title><v8:item><v8:lang>ru</v8:lang><v8:content>'+escape(text)+'</v8:content></v8:item></Title>'
schema=json.loads((ROOT/'schemas/contracts.schema.json').read_text(encoding='utf-8'))
encoded=json.dumps(schema,ensure_ascii=False,separators=(',',':')).replace('"','""')
embedded='''Перем КэшСхемыКонтрактов;
Функция ВстроеннаяСхемаКонтрактов()
    Если КэшСхемыКонтрактов = Неопределено Тогда
        КэшСхемыКонтрактов = ЗначениеИзJSON("'''+encoded+'''");
    КонецЕсли;
    Возврат КэшСхемыКонтрактов;
КонецФункции
'''
modules=sorted((ROOT/'src/modules').glob('*.bsl'))
core=embedded+'\n'+'\n'.join(p.read_text(encoding='utf-8-sig') for p in modules)
counter=10
def identifier():
    global counter
    counter+=1
    return counter
attributes=[];commands=[];actions=[]
def field(name,label,readonly=False,multiline=False,height=12):
    attributes.append(f'<Attribute name="{name}" id="{identifier()}"><Type><v8:Type>xs:string</v8:Type><v8:StringQualifiers><v8:Length>0</v8:Length><v8:AllowedLength>Variable</v8:AllowedLength></v8:StringQualifiers></Type></Attribute>')
    return f'<InputField name="{name}" id="{identifier()}"><DataPath>{name}</DataPath>'+title(label)+(f'<ReadOnly>true</ReadOnly>' if readonly else '')+(f'<MultiLine>true</MultiLine><Height>{height}</Height>' if multiline else '')+'</InputField>'
def button(name,label):
    actions.append(name)
    commands.append(f'<Command name="{name}" id="{identifier()}">'+title(label)+f'<Action>{name}</Action></Command>')
    return f'<Button name="Кнопка{name}" id="{identifier()}"><Type>UsualButton</Type><CommandName>Form.Command.{name}</CommandName></Button>'
def label(name,text):return f'<Decoration name="{name}" id="{identifier()}"><Type>Label</Type>'+title(text)+'</Decoration>'
def horizontal_group(name,items):return f'<UsualGroup name="{name}" id="{identifier()}"><Group>Horizontal</Group><ShowTitle>false</ShowTitle><ChildItems>'+items+'</ChildItems></UsualGroup>'

def page(name,text,items):return f'<Page name="{name}" id="{identifier()}">'+title(text)+'<ChildItems>'+items+'</ChildItems></Page>'

def text_table(name, columns, editable_rows=False):
    definitions=[];items=[]
    for column,label_text,editable in columns:
        definitions.append(f'<Column name="{column}" id="{identifier()}"><Type><v8:Type>xs:string</v8:Type><v8:StringQualifiers><v8:Length>0</v8:Length><v8:AllowedLength>Variable</v8:AllowedLength></v8:StringQualifiers></Type></Column>')
        items.append(f'<InputField name="{name}{column}" id="{identifier()}"><DataPath>{name}.{column}</DataPath>'+title(label_text)+('' if editable else '<ReadOnly>true</ReadOnly>')+'</InputField>')
    attributes.append(f'<Attribute name="{name}" id="{identifier()}"><Type><v8:Type>v8:ValueTable</v8:Type></Type><Columns>'+''.join(definitions)+'</Columns></Attribute>')
    change='true' if editable_rows else 'false'
    return f'<Table name="{name}" id="{identifier()}"><AutoInsertNewRow>{change}</AutoInsertNewRow><ChangeRowSet>{change}</ChangeRowSet><DataPath>{name}</DataPath><ChildItems>'+''.join(items)+'</ChildItems></Table>'

def query_columns_table():
    name='КолонкиЗапроса';definitions=[];items=[]
    for column,label_text,kind,readonly in [('Колонка','Колонка результата','string',True),('Тип','Тип и квалификаторы','string',True),('ПолеИсточника','Поле контракта','string',False),('ПолеПриемника','Поле приёмника','string',False),('Выгружать','Выгружать','boolean',False),('Искать','В ключ поиска','boolean',False),('Записывать','Записывать','boolean',False)]:
        qualifiers='<v8:StringQualifiers><v8:Length>0</v8:Length><v8:AllowedLength>Variable</v8:AllowedLength></v8:StringQualifiers>' if kind=='string' else ''
        definitions.append(f'<Column name="{column}" id="{identifier()}"><Type><v8:Type>xs:{kind}</v8:Type>{qualifiers}</Type></Column>')
        tag='CheckBoxField' if kind=='boolean' else 'InputField'
        items.append(f'<{tag} name="{name}{column}" id="{identifier()}"><DataPath>{name}.{column}</DataPath>'+title(label_text)+('<ReadOnly>true</ReadOnly>' if readonly else '')+f'</{tag}>')
    attributes.append(f'<Attribute name="{name}" id="{identifier()}"><Type><v8:Type>v8:ValueTable</v8:Type></Type><Columns>'+''.join(definitions)+'</Columns></Attribute>')
    return f'<Table name="{name}" id="{identifier()}"><AutoInsertNewRow>false</AutoInsertNewRow><ChangeRowSet>false</ChangeRowSet><DataPath>{name}</DataPath><ChildItems>'+''.join(items)+'</ChildItems></Table>'

def export_tree():
    columns=[];items=[]
    for name,label_text,kind,readonly in [
        ('Имя','Объект / поле','string',True),('Представление','Наименование','string',True),('Тип','Тип','string',True),
        ('Объект','Полное имя объекта','string',True),('Вид','Узел','string',True),('Стандартное','Стандартное','boolean',True),
        ('Выбран','Выбрать объект','boolean',False),('Политика','Участие в обмене','string',False),
        ('Выгружать','Выгружать','boolean',False),('Искать','В ключ поиска','boolean',False),('Записывать','Записывать','boolean',False)]:
        qualifiers='<v8:StringQualifiers><v8:Length>0</v8:Length><v8:AllowedLength>Variable</v8:AllowedLength></v8:StringQualifiers>' if kind=='string' else ''
        columns.append(f'<Column name="{name}" id="{identifier()}"><Type><v8:Type>xs:{kind}</v8:Type>{qualifiers}</Type></Column>')
        tag='CheckBoxField' if kind=='boolean' else 'InputField'
        items.append(f'<{tag} name="ДеревоЭкспорта{name}" id="{identifier()}"><DataPath>ДеревоЭкспорта.{name}</DataPath>'+title(label_text)+('<ReadOnly>true</ReadOnly>' if readonly else '')+f'</{tag}>')
    attributes.append(f'<Attribute name="ДеревоЭкспорта" id="{identifier()}"><Type><v8:Type>v8:ValueTree</v8:Type></Type><Columns>'+''.join(columns)+'</Columns></Attribute>')
    return f'<Table name="ДеревоЭкспорта" id="{identifier()}"><Representation>Tree</Representation><AutoInsertNewRow>false</AutoInsertNewRow><ChangeRowSet>false</ChangeRowSet><DataPath>ДеревоЭкспорта</DataPath><ChildItems>'+''.join(items)+'</ChildItems></Table>'

def export_fields_table():
    columns=[];items=[]
    for name,label_text,kind,readonly in [
        ('Имя','Поле','string',True),('Представление','Наименование','string',True),('Тип','Тип','string',True),
        ('Стандартное','Стандартное','boolean',True),('Выгружать','Выгружать','boolean',False),
        ('Искать','В ключ поиска','boolean',False),('Записывать','Записывать','boolean',False)]:
        qualifiers='<v8:StringQualifiers><v8:Length>0</v8:Length><v8:AllowedLength>Variable</v8:AllowedLength></v8:StringQualifiers>' if kind=='string' else ''
        columns.append(f'<Column name="{name}" id="{identifier()}">'+title(label_text)+f'<Type><v8:Type>xs:{kind}</v8:Type>{qualifiers}</Type></Column>')
        tag='CheckBoxField' if kind=='boolean' else 'InputField'
        items.append(f'<{tag} name="ПоляВыгрузки{name}" id="{identifier()}"><DataPath>ПоляВыгрузки.{name}</DataPath>'+title(label_text)+('<ReadOnly>true</ReadOnly>' if readonly else '')+f'</{tag}>')
    attributes.append(f'<Attribute name="ПоляВыгрузки" id="{identifier()}"><Type><v8:Type>v8:ValueTable</v8:Type></Type><Columns>'+''.join(columns)+'</Columns></Attribute>')
    return f'<Table name="ПоляВыгрузки" id="{identifier()}"><AutoInsertNewRow>false</AutoInsertNewRow><ChangeRowSet>false</ChangeRowSet><DataPath>ПоляВыгрузки</DataPath><ChildItems>'+''.join(items)+'</ChildItems></Table>'
profiles=''
for role in ['Источник','Приемник']:
    profiles+=field('Имя'+role,'Наименование '+('источника' if role=='Источник' else 'приёмника'))
    profiles+=field('Идентификатор'+role,'UUID '+('источника' if role=='Источник' else 'приёмника'),True)
    profiles+=field('Файл'+role,'Файл профиля '+('источника' if role=='Источник' else 'приёмника'))
    profiles+=button('Создать'+role,'Новый профиль '+('источника' if role=='Источник' else 'приёмника'))
    profiles+=button('Прочитать'+role,'Открыть профиль '+('источника' if role=='Источник' else 'приёмника'))
    profiles+=button('Сохранить'+role,'Сохранить профиль '+('источника' if role=='Источник' else 'приёмника'))
field('ИсходныеПравилаJSON','Исходная редакция') # stored form attribute, no visible editor
field('СправочникНастроек','Справочник загруженных настроек')
export_items=field('СправочникВыгрузки','Справочник')+button('ОбновитьСправочники','Получить список справочников')
export_items+=button('ПолучитьПоляВыгрузки','Получить поля справочника')+export_fields_table()
export_items+=label('СтандартныеПоля','Стандартные поля включаются всегда. Ключ поиска — совместно отмеченные поля. Табличные части на этом шаге не передаются.')
export_items+=button('ПравилоИзВыбора','Создать новое правило из выбора')+button('ПредпросмотрВыгрузки','Предпросмотр первых 20 записей')
export_items+=field('ФайлВыгрузки','Новый файл пакета')+button('ВыгрузитьСправочник','Выгрузить все записи выбранного справочника')
export_items+=field('Предпросмотр','Предпросмотр (типизированные значения)',True,True)
tree_items=label('МногоОбъектов','Выберите объекты и поля. explicit — явный перенос, matchOnly — поиск, fullDependency — полный перенос зависимостей, savedMapping — по карте.')
tree_items+=button('ПолучитьДеревоЭкспорта','Получить дерево объектов и полей')+button('ПравилаВДерево','Загрузить текущие правила в дерево')+export_tree()
filter_items=text_table('ОтборыЭкспорта',[(c,l,True) for c,l in [('Объект','Полное имя объекта'),('Поле','Поле'),('Оператор','equal / notEqual / in / greater / less / greaterOrEqual / lessOrEqual'),('Значения','Массив типизированных значений (JSON)')]],True)
filter_items+=button('ДеревоВПравила','Применить дерево и отборы к правилам')
job_items=f'<InputField name="ФайлОбщейВыгрузки" id="{identifier()}"><DataPath>ФайлВыгрузки</DataPath>'+title('Новый файл пакета')+'</InputField>'
job_items+=field('РазмерПорции','Записей в порции (1–1000)')+field('РазмерЧастиКиБ','Предел части, КиБ (1–16384)')
job_items+=button('ПодготовитьСоставЭкспорта','Подготовить состав по правилам')+button('ОстановитьЭкспорт','Остановить подготовку')
job_items+=field('СтатусЭкспорта','Ход подготовки',True)
job_items+=button('ПодтвердитьСоставЭкспорта','Подтвердить состав и сформировать пакет')
job_items+=field('СоставЭкспорта','Подготовленный состав',True,True)
field('АдресАвтовыгрузки','Временное задание');field('ФазаЭкспорта','Фаза задания')
subpages=page('УчастникиВыгрузки','Участники',profiles)+page('БыстрыйЭкспорт','Один справочник',export_items)
subpages+=page('ВыборЭкспорта','Объекты и поля',tree_items)+page('УсловияЭкспорта','Отборы',filter_items)+page('ПубликацияЭкспорта','Подготовка пакета',job_items)
pages=page('Выгрузка','Выгрузка',f'<Pages name="ШагиВыгрузки" id="{identifier()}"><ChildItems>'+subpages+'</ChildItems></Pages>')
field('ПодписьПредпросмотра','Основание последнего анализа')
load_items=field('ФайлПакета','Пакет обмена')+button('ПроверитьПакет','Проверить пакет')
load_items+=field('ФайлПравилПриемника','Правила приёмника (необязательно)')+button('ПравилаПакетаВРедактор','Открыть правила пакета в редакторе')
load_items+=field('РежимПредпросмотра','Режим предпросмотра')
load_items+=button('ПостроитьПредпросмотр','Сопоставить и построить предпросмотр')+button('СброситьПредпросмотр','Сбросить прежнее сопоставление')
load_items+=field('СтатусПредпросмотра','Статус предпросмотра',True)
load_items+=text_table('РазличияЗагрузки',[(c,l,False) for c,l in [('ТипИсточника','Тип источника'),('UUIDИсточника','UUID источника'),('Поле','Поле приёмника'),('Было','В приёмнике'),('Будет','Передано / после разрешения'),('Решение','Решение')]])
load_items+=label('СтатусЗагрузки','Анализ выполняется в базе приёмника. Запись ниже требует отдельного плана и явного подтверждения.')
plan_items=field('КаталогЗагрузки','Устойчивый рабочий каталог загрузки')+button('ПодготовитьПланЗаписи','Подготовить план записи')
plan_items+=field('ФайлПланаЗагрузки','Файл сохранённого плана')+button('ОткрытьПланЗаписи','Открыть сохранённый план')
plan_items+=field('ИдентификаторПланаЗагрузки','Идентификатор подтверждаемого плана',True)
plan_items+=text_table('ОперацииЗагрузки',[(c,l,False) for c,l in [('ТипИсточника','Тип источника'),('UUIDИсточника','UUID источника'),('ТипПриемника','Тип приёмника'),('UUIDПриемника','UUID приёмника'),('Действие','Действие'),('Было','Текущие поля'),('Будет','Назначаемые поля'),('Причина','Причина')]])
execute_items=f'<InputField name="ПланДляЗаписи" id="{identifier()}"><DataPath>ИдентификаторПланаЗагрузки</DataPath><ReadOnly>true</ReadOnly>'+title('Подтверждаемый план')+'</InputField>'
execute_items+=f'<InputField name="ИтогКартаЗагрузки" id="{identifier()}"><DataPath>НоваяКартаСоответствий</DataPath>'+title('Новый файл итоговой карты')+'</InputField>'
execute_items+=field('ПодтверждениеЗаписи','Подтверждаю запись указанного плана (Да)')+field('ПродолжатьНезависимые','Продолжать независимые единицы при ошибке (Да / Нет)')
execute_items+=button('ВыполнитьПланЗаписи','Записать по подтверждённому плану')+field('СтатусЗаписи','Результат загрузки',True,True)
field('АдресПланаЗагрузки','Серверный план')
load_subpages=page('АнализЗагрузки','Анализ',load_items)+page('ПланЗагрузки','План записи',plan_items)+page('ИсполнениеЗагрузки','Исполнение',execute_items)
pages+=page('Загрузка','Загрузка',f'<Pages name="ШагиЗагрузки" id="{identifier()}"><ChildItems>'+load_subpages+'</ChildItems></Pages>')
rules_file=field('ФайлПравил','Файл правил')+button('СоздатьПравило','Новое правило')+button('ПрочитатьПравило','Открыть правило')+button('ПроверитьПравило','Проверить правило')+button('СохранитьПравило','Сохранить правило')+field('ТекстПравил','Правило обмена (JSON)',False,True)
query_items=horizontal_group('ВыборНабораЗапроса',field('ИдентификаторПравилаЗапроса','Правило')+field('ИмяНабораЗапроса','Имя набора'))
query_items+=horizontal_group('ЧтениеНабораЗапроса',button('ОбновитьСписокНаборов','Обновить список правил и наборов')+button('ПрочитатьНастройкиНабора','Прочитать выбранный набор'))
query_items+=horizontal_group('ПровайдерИРезультатЗапроса',field('ПровайдерНабораЗапроса','Способ получения')+field('РольНабораЗапроса','Роль набора')+field('ИндексРезультатаЗапроса','Индекс результата (с 0)'))
query_items+=field('ТекстЗапроса','Текст запроса',False,True,5)
query_items+=horizontal_group('ДействияРедактораЗапроса',button('ОткрытьКонструкторЗапроса','Конструктор запроса')+button('НайтиПараметрыЗапроса','Найти параметры')+button('ПредпросмотрНабораЗапроса','Выполнить в источнике: показ 20 строк'))
query_items+=label('ПределПросмотраЗапроса','Просмотр ограничивает число показанных строк. Сам пакет запросов выполняется платформой полностью, с правами текущего пользователя.')
query_items+=field('ПривязкиПараметровЗапросаJSON','Явные привязки параметров (JSON)',False,True,3)+field('СтатусЗапроса','Диагностика запроса',True)
query_items+=f'<Button name="КнопкаПрименитьТекстЗапроса" id="{identifier()}"><Type>UsualButton</Type><CommandName>Form.Command.ПрименитьНастройкиНабора</CommandName></Button>'
column_items=button('АвтопривязкаКолонокЗапроса','Привязать совпадающие имена с проверкой типов')+query_columns_table()+button('ПрименитьНастройкиНабора','Применить настройки и колонки')
column_items+=label('КлючКолонокЗапроса','Отмеченные поисковые поля образуют составной ключ. Прежние альтернативные ключи сохраняются, если состав флагов не менялся.')
column_items+=field('РезультатЗапросаJSON','Первые строки (типизированные значения)',True,True,8)
column_items+=f'<InputField name="ДиагностикаКолонокЗапроса" id="{identifier()}"><DataPath>СтатусЗапроса</DataPath><ReadOnly>true</ReadOnly></InputField>'
identity_items=field('КолонкиИдентичностиЗапросаJSON','Колонки идентичности / виртуального ключа (JSON)')+field('КолонкиВладельцаЗапросаJSON','Колонки ключа владельца (JSON)')+field('КолонкаПорядкаЗапроса','Колонка порядка строк')
identity_items+=field('ТипОбъектаНабораЗапроса','Полное имя регистра набора')+field('ПолнотаНабораЗапроса','Полнота набора')+field('ПодтвержденаПолнотаЗапроса','Подтверждаю полноту требует-подтверждения (Да)')
identity_items+=field('ВиртуальныеСсылкиЗапросаJSON','Привязки виртуальных ссылок: поле → ruleId и columns (JSON)',False,True)+field('ПривязкиКолонокЗапросаJSON','Привязки колонок: колонка → поле (JSON)',False,True)
identity_items+=label('РолиНаборов','Шапка, каждая табличная часть и каждый регистр настраиваются отдельно. absent не выполняет запрос и не передаёт набор. Применение настроек — на вкладке Запросы.')
parameter_items=field('ОбщиеПараметрыЗапросовJSON','Общие параметры: имя, тип, fixed/prompt, значение, confidential (JSON)',False,True)+button('СохранитьОбщиеПараметры','Применить общие параметры')+field('ЗначенияПараметровЗапросовJSON','Ввод перед выгрузкой: имя → типизированное значение или массив (JSON)',False,True)
schema_items=f'<InputField name="ПутьСхемыЦели" id="{identifier()}"><DataPath>ФайлМетаданных</DataPath>'+title('Файл схемы приёмника')+'</InputField>'
schema_items+=field('ОбъектыСхемыЦелиJSON','Полные имена выбранных объектов (массив JSON)',False,True)+button('ЭкспортироватьСхемуПриемника','В базе приёмника: сохранить фактическую схему')+button('ИмпортироватьСхемуВПравила','В источнике: включить схему в правила')+field('ЦелевойТипЗапроса','Целевой тип виртуального объекта')+button('СоздатьВиртуальныйОбъект','Добавить виртуальное правило из схемы')
schema_items+=label('ВиртуальныйКлючПамятка','Перед добавлением задайте колонки виртуального ключа на вкладке Идентичность и наборы. Постоянный ID нового правила сохраняется в файле правил.')
for stored in ['ОписаниеКолонокЗапросаJSON','РедакцияЗапросаJSON','ЗагруженноеПравилоЗапроса','ЗагруженныйНаборЗапроса']:field(stored,stored)
rule_pages=page('ФайлПравилРедактора','Файл и JSON',rules_file)+page('РедакторЗапросов','Запросы',query_items)+page('КолонкиИРезультатЗапроса','Колонки и результат',column_items)+page('ИдентичностьНаборов','Идентичность и наборы',identity_items)+page('ПараметрыПравил','Параметры',parameter_items)+page('КонтрактЦели','Схема цели',schema_items)
pages+=page('Правила','Правила',f'<Pages name="ШагиПравил" id="{identifier()}"><ChildItems>'+rule_pages+'</ChildItems></Pages>')
match_items=field('ФайлСоответствий','Файл сохранённых соответствий (необязательно)')+button('ПроверитьСоответствия','Проверить формат и направление')
match_items+=text_table('Сопоставление',[(c,l,c in ['РучнойUUID','Подтверждено']) for c,l in [('Роль','Роль'),('ТипИсточника','Тип источника'),('UUIDИсточника','UUID источника'),('ИдентичностьИсточника','Идентичность источника'),('ТипПриемника','Тип приёмника'),('Статус','Статус'),('Метод','Основание'),('UUIDПриемника','UUID приёмника'),('РучнойUUID','Ручной UUID приёмника'),('Кандидаты','Кандидаты (до двух на ключ)'),('Ключи','Проверенные ключи'),('ИсходныеДанные','Исходные данные'),('Подтверждено','Подтверждено (Да)'),('Действие','Предварительное действие'),('Причина','Причина')]])
match_items+=button('ПовторитьСопоставление','Повторить поиск с ручными UUID')+button('ПодтвердитьОднозначные','Отметить однозначные соответствия')
match_items+=field('НоваяКартаСоответствий','Новый файл подтверждённых соответствий')+button('СохранитьПодтвержденные','Сохранить отмеченные соответствия')
match_items+=label('СтатусСоответствий','Перед сохранением поиск выполняется повторно. Прикладные данные не изменяются; существующий файл не заменяется.')
pages+=page('Соответствия','Соответствия',match_items)
pages+=page('Метаданные','Метаданные',field('ФайлМетаданных','Файл схемы метаданных')+button('СхемаВсехПравил','Сохранить схему объектов текущих правил')+button('ВыгрузитьМетаданные','Сохранить схему выбранных полей справочника')+button('ПроверитьМетаданные','Проверить схему')+text_table('КартаМетаданных',[(c,l,False) for c,l in [('ТипИсточника','Тип источника'),('ПолеИсточника','Поле источника'),('ТипПриемника','Тип приёмника'),('ПолеПриемника','Поле приёмника'),('Статус','Статус'),('Причина','Причина')]]))
pages+=page('Журнал','Журнал',field('Журнал','Результаты действий',True,True))
for testing in [False,True]:
    name='Арт_УправляемыйОбменДанными'+('Тесты' if testing else '')
    dest=ROOT/('build/product-tests-src' if testing else 'src/epf')
    write(dest/(name+'.xml'),document(f'<ExternalDataProcessor uuid="{uid(name)}"><InternalInfo><xr:ContainedObject><xr:ClassId>c3831ec8-d8d5-4f93-8a22-f9bfae07327f</xr:ClassId><xr:ObjectId>{uid(name+"contained")}</xr:ObjectId></xr:ContainedObject><xr:GeneratedType name="ExternalDataProcessorObject.{name}" category="Object"><xr:TypeId>{uid(name+"type")}</xr:TypeId><xr:ValueId>{uid(name+"value")}</xr:ValueId></xr:GeneratedType></InternalInfo><Properties><Name>{name}</Name><Synonym><v8:item><v8:lang>ru</v8:lang><v8:content>Управляемый обмен данными</v8:content></v8:item></Synonym><DefaultForm>ExternalDataProcessor.{name}.Form.Арт_Форма</DefaultForm></Properties><ChildObjects><Form>Арт_Форма</Form></ChildObjects></ExternalDataProcessor>'))
    write(dest/name/'Forms/Арт_Форма.xml',document(f'<Form uuid="{uid(name+"form")}"><Properties><Name>Арт_Форма</Name><FormType>Managed</FormType></Properties></Form>'))
    mainattr=f'<Attribute name="Объект" id="1"><Type><v8:Type>cfg:ExternalDataProcessorObject.{name}</v8:Type></Type><MainAttribute>true</MainAttribute></Attribute>'
    content=f'<?xml version="1.0" encoding="UTF-8"?><Form xmlns="http://v8.1c.ru/8.3/xcf/logform" xmlns:v8="{V8}" xmlns:cfg="http://v8.1c.ru/8.1/data/enterprise/current-config" xmlns:xs="http://www.w3.org/2001/XMLSchema" version="2.18"><AutoCommandBar name="КоманднаяПанель" id="-1"/>'
    if testing:
        content+='<Events><Event name="OnOpen">ПриОткрытии</Event></Events><Attributes>'+mainattr+'</Attributes></Form>'
        form=(ROOT/'tests/stage1/МодульТестовойФормы.bsl').read_text(encoding='utf-8-sig')
        objectmodule=core+'\n'+(ROOT/'tests/stage1/Проверки.bsl').read_text(encoding='utf-8-sig')
        objectmodule+='\n'+(ROOT/'tests/stage2/ПроверкаВыгрузки.bsl').read_text(encoding='utf-8-sig')
        objectmodule+='\n'+(ROOT/'tests/stage2/ПроверкаЭтапа2.bsl').read_text(encoding='utf-8-sig')
        objectmodule+='\n'+(ROOT/'tests/stage2/ЗависимостиЭтапа2.bsl').read_text(encoding='utf-8-sig')
        objectmodule+='\n'+(ROOT/'tests/stage2/ПроверкаЗУПЭтап2.bsl').read_text(encoding='utf-8-sig')
        objectmodule+='\n'+(ROOT/'tests/stage3/ПроверкаСопоставления.bsl').read_text(encoding='utf-8-sig')
        objectmodule+='\n'+(ROOT/'tests/stage3/ПроверкаПакета.bsl').read_text(encoding='utf-8-sig')
        objectmodule+='\n'+(ROOT/'tests/stage4/ПроверкаЗаписи.bsl').read_text(encoding='utf-8-sig')
        objectmodule+='\n'+(ROOT/'tests/stage4/ПроверкаКонстант.bsl').read_text(encoding='utf-8-sig')
        objectmodule+='\n'+(ROOT/'tests/stage5/ПроверкаЗапросов.bsl').read_text(encoding='utf-8-sig')
    else:
        content+='<Events><Event name="OnCreateAtServer">ПриСозданииНаСервере</Event></Events><ChildItems><Pages name="Разделы" id="2"><ChildItems>'+pages+'</ChildItems></Pages></ChildItems><Attributes>'+mainattr+''.join(attributes)+'</Attributes><Commands>'+''.join(commands)+'</Commands></Form>'
        form=(ROOT/'src/forms/МодульФормы.bsl').read_text(encoding='utf-8-sig')
        form+='\n'+(ROOT/'src/forms/АвтовыгрузкаФормы.bsl').read_text(encoding='utf-8-sig')
        form+='\n'+(ROOT/'src/forms/ЗаписьФормы.bsl').read_text(encoding='utf-8-sig')
        form+='\n'+(ROOT/'src/forms/ЗапросыФормы.bsl').read_text(encoding='utf-8-sig')
        for action in actions:
            if action=='ОткрытьКонструкторЗапроса':continue
            form+=f'\n&НаКлиенте\nПроцедура {action}(Команда)\n    ДействиеНаСервере("{action}");\nКонецПроцедуры\n'
            if action=='ПодготовитьСоставЭкспорта':
                form=form.rsplit('КонецПроцедуры',1)[0]+'    Если ФазаЭкспорта = "read" Тогда ПодключитьОбработчикОжидания("ПродолжитьЭкспортНаКлиенте", 0.1, Истина); КонецЕсли;\nКонецПроцедуры\n'
        objectmodule=core
    write(dest/name/'Forms/Арт_Форма/Ext/Form.xml',content)
    write(dest/name/'Forms/Арт_Форма/Ext/Form/Module.bsl',form)
    write(dest/name/'Ext/ObjectModule.bsl',objectmodule)
print('Product and test EPF sources generated from identical core modules')
