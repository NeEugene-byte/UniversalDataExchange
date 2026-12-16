"""Native no-form benchmark of exact generated modules plus test-only entry point."""
import json, hashlib
from generate_next import ROOT, write, document, uid
from generate_stage52_lab import generate
config=ROOT/'build/performance050-config'
if not config.exists(): generate(config)
out=ROOT/'evidence/performance050';out.mkdir(exist_ok=True)
probe='''
Процедура Проба050(Журнал, Версия) Экспорт
    Для Каждого Объем Из СтрРазделить("10,500", ",") Цикл
        Корень = "@OUT@/schema-" + Версия + "-" + Объем + "-" + Строка(Новый УникальныйИдентификатор); СоздатьКаталог(Корень);
        Приемник = "10000000-0000-0000-0000-000000000001"; Каталог = "Metadata/" + Приемник + "/v-000001-test";
        СоздатьКаталог(Корень + "/" + Каталог); Индексы = Новый Соответствие;
        Для Номер = 1 По Число(Объем) Цикл
            Имя = "Справочник.Тип" + Формат(Номер, "ЧГ=0"); Поля = Новый Массив;
            Для НомерПоля = 1 По 30 Цикл Поля.Добавить(Новый Структура("name,type", "Поле" + Формат(НомерПоля,"ЧГ=0"), Новый Структура("types", МассивИзОдногоЗначения("string")))); КонецЦикла;
            Объект = Новый Структура("name,kind,fields,tableParts,recorders", Имя, "Catalog", Поля, Новый Массив, Новый Массив);
            Файл = "object-" + Формат(Номер,"ЧГ=0") + ".json";
            ЗаписатьДокументПроекта(Корень, Каталог + "/" + Файл, Новый Структура("object,unsupported", Объект, Новый Массив));
            Запись = СведенияОФрагментеСхемы(Корень, Каталог, Файл); Запись.Вставить("name", Имя); Запись.Вставить("kind", "Catalog"); ЗаполнитьПроекциюМетаданных(Запись, Объект, "");
            Корзина = КорзинаИндексаСхемы(Имя); Индекс = Индексы.Получить(Корзина);
            Если Индекс = Неопределено Тогда Индекс = Новый Соответствие; Индексы.Вставить(Корзина, Индекс); КонецЕсли;
            Индекс.Вставить(Имя, Запись);
        КонецЦикла;
        Части = Новый Соответствие;
        Для Каждого Пара Из Индексы Цикл Файл = "index-" + Пара.Ключ + ".json"; ЗаписатьДокументПроекта(Корень, Каталог + "/" + Файл, Пара.Значение); Части.Вставить(Пара.Ключ, СведенияОФрагментеСхемы(Корень, Каталог, Файл)); КонецЦикла;
        Для Повтор = 1 По 3 Цикл
            Документ = Новый Структура("root,directory,storageFormat,schema,indexParts,objectsCount,recorderIndex", Корень, Каталог, "segmented-2", Новый Структура("participantId", Приемник), Части, Число(Объем), Новый Соответствие);
            Ядро = Новый Структура("phase,objects", "initializing", 0); ПодключитьТехническиеЗамеры(Ядро);
            Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
            Цель = КонтрактОбъектаПроекта(Документ, "Справочник.Тип1");
            ЦельМС = ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало;
            Начало = ТекущаяУниверсальнаяДатаВМиллисекундах(); ПроверитьФрагментыСхемыПроекта(Документ);
            ПроверкаМС = ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало;
            Для Правило = 1 По 10 Цикл Цель = КонтрактОбъектаПроекта(Документ, "Справочник.Тип1"); КонецЦикла;
            Журнал.ЗаписатьСтроку("SCHEMA050|" + Версия + "|" + Объем + "|" + XMLСтрока(Повтор) + "|" + XMLСтрока(ЦельМС) + "|" + XMLСтрока(ПроверкаМС) + "|" + ХешЗначенияЗагрузки(Цель));
            Журнал.ЗаписатьСтроку("REPORT050|" + ТехническийОтчетПодготовки(Новый Структура("core", Ядро)));
        КонецЦикла;
        // Corrupt an unused component: full integrity must reject it.
        Запись = Неопределено;
        Для Каждого Пара Из Индексы Цикл Для Каждого Элемент Из Пара.Значение Цикл Если Элемент.Ключ <> "Справочник.Тип1" Тогда Запись = Элемент.Значение; Прервать; КонецЕсли; КонецЦикла; Если Запись <> Неопределено Тогда Прервать; КонецЕсли; КонецЦикла;
        Текст = Новый ЗаписьТекста(Корень + "/" + Каталог + "/" + Запись.file, КодировкаТекста.UTF8); Текст.Записать("{}"); Текст.Закрыть(); Отказ = Ложь;
        Попытка ПроверитьФрагментыСхемыПроекта(Документ); Исключение Отказ = Истина; КонецПопытки;
        Если Не Отказ Тогда ВызватьИсключение НСтр("ru='Не отклонён повреждённый неиспользуемый фрагмент.'"); КонецЕсли;
        Журнал.ЗаписатьСтроку("UNUSED_TAMPER050|PASS|" + Версия + "|" + Объем);
    КонецЦикла;
КонецПроцедуры
'''.replace('@OUT@',out.as_posix())
names=[]; proofs=[]
for version,path in [('before',out/'before-src/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'),('after',ROOT/'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl')]:
 name='Арт_Проба050'+version;names.append(name)
 source=path.read_text(encoding='utf-8-sig');write(config/f'DataProcessors/{name}/Ext/ObjectModule.bsl',source+'\n'+probe)
 internal=''.join(f'<xr:GeneratedType name="DataProcessor{kind}.{name}" category="{kind}"><xr:TypeId>{uid(name+kind)}</xr:TypeId><xr:ValueId>{uid(name+kind+"value")}</xr:ValueId></xr:GeneratedType>' for kind in ('Object','Manager'))
 write(config/f'DataProcessors/{name}.xml',document(f'<DataProcessor uuid="{uid(name)}"><InternalInfo>{internal}</InternalInfo><Properties><Name>{name}</Name></Properties><ChildObjects/></DataProcessor>'))
 proofs.append(dict(version=version,sha256=hashlib.sha256(path.read_bytes()).hexdigest(),adaptation='Unchanged generated object module + test-only method; native metadata wrapper; no forms'))
p=config/'Configuration.xml'
if '<CommonModule>Арт_Замеры050</CommonModule>' not in p.read_text(encoding='utf-8-sig'):
 write(p,p.read_text(encoding='utf-8-sig').replace('<ChildObjects>','<ChildObjects>'+''.join(f'<DataProcessor>{n}</DataProcessor>' for n in names)+'<CommonModule>Арт_Замеры050</CommonModule>',1))
write(config/'CommonModules/Арт_Замеры050.xml',document(f'<CommonModule uuid="{uid("driver050")}"><Properties><Name>Арт_Замеры050</Name><Global>false</Global><ClientManagedApplication>false</ClientManagedApplication><Server>true</Server><ExternalConnection>false</ExternalConnection><ClientOrdinaryApplication>false</ClientOrdinaryApplication><ServerCall>true</ServerCall><Privileged>false</Privileged><ReturnValuesReuse>DontUse</ReturnValuesReuse></Properties></CommonModule>'))
driver='''Процедура Прогнать050() Экспорт
 Журнал = Новый ЗаписьТекста("@OUT@/schema-runtime.txt", КодировкаТекста.UTF8);
 Попытка
  Обработки.Арт_Проба050before.Создать().Проба050(Журнал, "before");
  Обработки.Арт_Проба050after.Создать().Проба050(Журнал, "after");
  Продукт = Обработки.Арт_Проба050after.Создать();
  Снимок = Новый Структура("formatVersion,runId,revision,phase,message,composition,diagnostics", 1, "test-run", 1, "initializing", "test", Новый Массив, Новый Массив);
  Продукт.ПроверитьКонтрактСнимкаФона(Снимок, "test-run");
  Таблица = Продукт.ДиагностикаИзСнимкаПроекта(Продукт.JSONИзЗначения(Снимок.diagnostics));
  Если Таблица.Количество() <> 0 Тогда ВызватьИсключение НСтр("ru='Ошибка пустой диагностики снимка.'"); КонецЕсли;
  Для Каждого Ключ Из СтрРазделить("runId,phase,revision,formatVersion,diagnostics", ",") Цикл
   Было = Снимок[Ключ]; Снимок[Ключ] = "invalid"; Отказ = Ложь;
   Попытка Продукт.ПроверитьКонтрактСнимкаФона(Снимок, "test-run"); Исключение Отказ = Истина; КонецПопытки;
   Если Не Отказ Тогда ВызватьИсключение НСтр("ru='Не отклонён повреждённый снимок.'"); КонецЕсли;
   Снимок[Ключ] = Было;
  КонецЦикла;
  Журнал.ЗаписатьСтроку("SNAPSHOT050|PASS|empty diagnostics; wrong run/phase/revision/version/diagnostics denied; no fabricated core");
  Старый = Обработки.Арт_Проба050before.Создать();
  Данные = Новый Структура; Массив = Новый Массив;
  Для Индекс = 1 По 5000 Цикл Массив.Добавить(Новый Структура("name,value,empty", "повтор" + Символы.ПС + """", Индекс, Неопределено)); КонецЦикла;
  Данные.Вставить("rows", Массив);
  Если Продукт.КаноническийКлюч(Данные) <> Старый.КаноническийКлюч(Данные) Тогда ВызватьИсключение НСтр("ru='Изменена канонизация.'"); КонецЕсли;
  Журнал.ЗаписатьСтроку("CANONICAL050|PASS|5000 objects; strings/escapes/numbers/null; byte equality");
  Журнал.ЗаписатьСтроку("END|PASS|schema050");
 Исключение Журнал.ЗаписатьСтроку("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке())); КонецПопытки;
 Журнал.Закрыть();
КонецПроцедуры'''.replace('@OUT@',out.as_posix())
write(config/'CommonModules/Арт_Замеры050/Ext/Module.bsl',driver)
write(config/'Ext/ManagedApplicationModule.bsl','Процедура ПередНачаломРаботыСистемы(Отказ)\n Арт_Замеры050.Прогнать050(); Отказ = Истина;\nКонецПроцедуры')
(out/'native-equivalence.json').write_text(json.dumps(proofs,ensure_ascii=False,indent=2),encoding='utf-8')
