"""Fresh native no-form laboratory: exact baseline/current modules, never changes old tests."""
import sys, hashlib, json
from pathlib import Path
from zipfile import ZipFile
from generate_stage52_lab import generate
from generate_next import ROOT, NAME, write, document, uid

case = sys.argv[1]
mode = sys.argv[2] if len(sys.argv)>2 else 'Functional'
volume = sys.argv[3] if len(sys.argv)>3 else '10'
fixture = Path(sys.argv[4]).resolve() if len(sys.argv)>4 and sys.argv[4] else None
if fixture is not None:
    assert fixture.is_relative_to(ROOT/'evidence') and fixture.is_dir()
config = ROOT / f'build/lifecycle052-{case}'
out = ROOT / f'evidence/lifecycle052-{case}'
out.mkdir(parents=True, exist_ok=False)
generate(config)
with ZipFile(ROOT / 'evidence/lifecycle-052-baseline/workspace-before.zip') as archive:
    entry = next(n for n in archive.namelist() if n.replace('\\','/').endswith(f'epf/{NAME}/Ext/ObjectModule.bsl'))
    baseline = archive.read(entry).decode('utf-8-sig')
current = (ROOT / f'src_next/epf/{NAME}/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
bench = (ROOT/'tests/lifecycle052/Замеры.bsl').read_text(encoding='utf-8-sig').replace('@OUT@', out.as_posix())
bench = bench.replace('"10,500,1500"', '"'+volume+'"')
if fixture is not None:
    directory = next(fixture.glob('Metadata/*/v-*'))
    participant = directory.parent.name
    relative = directory.relative_to(fixture).as_posix()
    init = f'''Корень = "{fixture.as_posix()}"; Приемник = "{participant}"; Каталог = "{relative}";
        Части = Новый Соответствие;
        Для Каждого ФайлИндекса Из НайтиФайлы(Корень + "/" + Каталог, "index-*.json") Цикл Части.Вставить(Сред(ФайлИндекса.Имя, 7, 2), СведенияОФрагментеСхемы(Корень, Каталог, ФайлИндекса.Имя)); КонецЦикла;
        Документ = Новый Структура("root,directory,storageFormat,schema,indexParts,objectsCount,recorderIndex", Корень, Каталог, "segmented-2", Новый Структура("formatVersion,participantId,configuration,objects", 1, Приемник, СведенияОКонфигурацииВыгрузки(), Новый Массив), Части, Число(Объем), Новый Соответствие);
        '''
    a = bench.index('        Корень = ')
    b = bench.index('        Для Повтор = 1 По 3 Цикл')
    bench = bench[:a]+'        '+init+bench[b:]
    bench = bench.replace('@NEGATIVE@','')
    fingerprint = {p.relative_to(fixture).as_posix():hashlib.sha256(p.read_bytes()).hexdigest() for p in directory.glob('*.json')}
    (out/'fixture.json').write_text(json.dumps(dict(path=str(fixture),files=fingerprint),ensure_ascii=False,indent=2),encoding='utf-8')
tests = (ROOT/'tests/lifecycle052/Проверки.bsl').read_text(encoding='utf-8-sig').replace('@OUT@', out.as_posix())
cycle = (ROOT/'tests/lifecycle052/Цикл.bsl').read_text(encoding='utf-8-sig').replace('@OUT@', out.as_posix())
negative = '''Процедура Негативные052(Журнал, Документ)
    Файл = Неопределено;
    Для Каждого Пара Из Документ.integrity.files Цикл Если Лев(Пара.Ключ, 7) = "object-" Тогда Файл = Пара.Значение; Прервать; КонецЕсли; КонецЦикла;
    Путь = Документ.root + "/" + Документ.directory + "/" + Файл.file;
    Исходные = Новый ДвоичныеДанные(Путь); ДатаФайла = Новый Файл(Путь); ДатаИзменения = ДатаФайла.ПолучитьВремяИзменения();
    Текст = ПолучитьСтрокуИзДвоичныхДанных(Исходные, КодировкаТекста.UTF8);
    Новые = ПолучитьДвоичныеДанныеИзСтроки(СтрЗаменить(Текст, "Поле1", "ПолеX"), КодировкаТекста.UTF8); Новые.Записать(Путь); ДатаФайла.УстановитьВремяИзменения(ДатаИзменения);
    Требование052(Новые.Размер() = Исходные.Размер(), "test must retain exact size");
    Отказ = Ложь; Попытка ПроверитьИдентичностьРедакцииСхемы(Документ); Исключение Отказ = Истина; КонецПопытки;
    Требование052(Отказ, "same size/time unused tamper"); Исходные.Записать(Путь);
    ПроверитьИдентичностьРедакцииСхемы(Документ);
    ПереместитьФайл(Путь, Путь + ".held"); Отказ = Ложь;
    Попытка ПроверитьИдентичностьРедакцииСхемы(Документ); Исключение Отказ = Истина; КонецПопытки;
    ПереместитьФайл(Путь + ".held", Путь); Требование052(Отказ, "missing component");
    Основание = Документ.integrity.basis; Документ.integrity.basis = "invalid"; Отказ = Ложь;
    Попытка ПроверитьИдентичностьРедакцииСхемы(Документ); Исключение Отказ = Истина; КонецПопытки;
    Документ.integrity.basis = Основание; Требование052(Отказ, "invalid proof");
    ЗаписатьНовыйТекстФайла(Документ.root + "/" + Документ.directory + "/unexpected.json", "{}");
    Отказ = Ложь; Попытка ПроверитьИдентичностьРедакцииСхемы(Документ); Исключение Отказ = Истина; КонецПопытки;
    Требование052(Отказ, "unexpected component");
    Журнал.ЗаписатьСтроку("B02|PASS|unused changed bytes at same size/mtime; missing; invalid proof; unexpected file; " + XMLСтрока(Документ.objectsCount));
КонецПроцедуры
'''
proofs=[]
names=[]
for version,source in [('before',baseline),('after',current)]:
    name = 'Арт_Цикл052'+version; names.append(name)
    method = bench.replace('@PROOF@','ПодготовитьПаспортЦелостностиСхемы(Документ);' if version=='after' else '')
    if mode=='FastProfile' and version=='after':
        method = method.replace('Начало = ТекущаяУниверсальнаяДатаВМиллисекундах(); ПроверитьФрагментыСхемыПроекта(Документ); ПолнаяМС = ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало;', 'ПолнаяМС = 0; Если Повтор = 1 Тогда Начало = ТекущаяУниверсальнаяДатаВМиллисекундах(); ПроверитьФрагментыСхемыПроекта(Документ); ПолнаяМС = ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало; КонецЕсли;')
        method = method.replace('ПодготовитьПаспортЦелостностиСхемы(Документ);', 'Если Повтор = 1 Тогда ПодготовитьПаспортЦелостностиСхемы(Документ); КонецЕсли;')
    if version=='before':
        method = method.replace('Начало = ТекущаяУниверсальнаяДатаВМиллисекундах(); ПроверитьФрагментыСхемыПроекта(Документ); ПолнаяМС = ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало;', 'ПолнаяМС = 0;')
        method = method.replace('Журнал.ЗаписатьСтроку("SCHEMA052|"', 'ПолнаяМС = БыстраяМС; Журнал.ЗаписатьСтроку("SCHEMA052|"')
    method = method.replace('@VALIDATE@','ПроверитьИдентичностьРедакцииСхемы' if version=='after' else 'ПроверитьФрагментыСхемыПроекта')
    method = method.replace('@NEGATIVE@','Негативные052(Журнал, Документ);' if version=='after' else '')
    method = method.replace('@NEGATIVE_METHOD@',negative if version=='after' else '')
    repro = '''Процедура Воспроизвести052(Журнал) Экспорт
        Отказ = Ложь; Попытка ОписаниеОбъектаСхемыЦели("Перечисление.Арт_ТестовыеЗначения"); Исключение Отказ = СтрНайти(ОписаниеОшибки(), "query.schema") > 0; КонецПопытки;
        Если Не Отказ Тогда ВызватьИсключение НСтр("ru='Исходный дефект не воспроизведён.'"); КонецЕсли;
        Журнал.ЗаписатьСтроку("REPRO_ENUM|PASS|baseline rejects Enum");
    КонецПроцедуры'''
    write(config/f'DataProcessors/{name}/Ext/ObjectModule.bsl', source+'\n'+method+'\n'+cycle+'\n'+(tests if version=='after' else repro))
    internal=''.join(f'<xr:GeneratedType name="DataProcessor{k}.{name}" category="{k}"><xr:TypeId>{uid(name+k)}</xr:TypeId><xr:ValueId>{uid(name+k+"v")}</xr:ValueId></xr:GeneratedType>' for k in ('Object','Manager'))
    write(config/f'DataProcessors/{name}.xml',document(f'<DataProcessor uuid="{uid(name)}"><InternalInfo>{internal}</InternalInfo><Properties><Name>{name}</Name></Properties><ChildObjects/></DataProcessor>'))
    proofs.append(dict(version=version,sha256=hashlib.sha256(source.encode('utf-8')).hexdigest(),scope='exact generated module text + test entry; native wrapper; no forms or BSP'))
p=config/'Configuration.xml'
write(p,p.read_text(encoding='utf-8-sig').replace('<ChildObjects>','<ChildObjects>'+''.join(f'<DataProcessor>{n}</DataProcessor>' for n in names)+'<CommonModule>Арт_Цикл052</CommonModule>',1))
write(config/'CommonModules/Арт_Цикл052.xml',document(f'<CommonModule uuid="{uid("driver052")}"><Properties><Name>Арт_Цикл052</Name><Global>false</Global><ClientManagedApplication>false</ClientManagedApplication><Server>true</Server><ExternalConnection>false</ExternalConnection><ClientOrdinaryApplication>false</ClientOrdinaryApplication><ServerCall>true</ServerCall><Privileged>false</Privileged><ReturnValuesReuse>DontUse</ReturnValuesReuse></Properties></CommonModule>'))
calls = 'До.Воспроизвести052(Журнал); После.Проверить052(Журнал);' if mode=='Functional' else ('До.Замер052(Журнал, "before");' if mode=='Before' else 'После.Замер052(Журнал, "after");')
if mode=='ParallelRules': calls = 'После.ПроверитьПараллельныеНаборы052(Журнал);'
if mode=='Cycle': calls = 'До.ЗамерЦикла052(Журнал, "before"); После.ЗамерЦикла052(Журнал, "after");'
if mode=='Concurrency':
    (out/'shared').mkdir()
    calls = f'После.Конкуренция052(Журнал, Роль, "{out.as_posix()}/shared");'
corpus = [{}, [], None, True, 0, 123, {'b':1,'a':[None,True,'Ё\n"']}, {'А':1,'a':2,'я':3}]
corpus_bsl = '\n'.join('Тексты.Добавить("'+json.dumps(v,ensure_ascii=False).replace('"','""')+'");' for v in corpus)
logname = 'runtime-" + Роль + ".txt' if mode=='Concurrency' else 'runtime.txt'
write(config/'CommonModules/Арт_Цикл052/Ext/Module.bsl',f'''Процедура Прогнать(Роль) Экспорт
    Журнал = Новый ЗаписьТекста("{out.as_posix()}/{logname}", КодировкаТекста.UTF8);
    Попытка
        До = Обработки.Арт_Цикл052before.Создать(); После = Обработки.Арт_Цикл052after.Создать();
        {calls}
        Тексты = Новый Массив;
        {corpus_bsl}
        Для Каждого Текст Из Тексты Цикл
            Данные = До.ЗначениеИзJSON(Текст);
            Если До.КаноническийКлюч(Данные) <> После.КаноническийКлюч(Данные) Тогда ВызватьИсключение НСтр("ru='Нарушена эквивалентность канонизации.'"); КонецЕсли;
        КонецЦикла;
        Журнал.ЗаписатьСтроку("CANON052|PASS|exact baseline/current canonical strings equal");
        Журнал.ЗаписатьСтроку("END|PASS|lifecycle052");
    Исключение Журнал.ЗаписатьСтроку("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке())); КонецПопытки;
    Журнал.Закрыть();
КонецПроцедуры''')
driver=config/'CommonModules/Арт_Цикл052/Ext/Module.bsl'
write(driver,driver.read_text(encoding='utf-8-sig')+'''\nПроцедура РабочийФон(Параметры, АдресРезультата) Экспорт
    Обработки.Арт_Цикл052after.Создать().ВыполнитьФоновуюПодготовкуСостава(Параметры, АдресРезультата);
КонецПроцедуры

Процедура ПараллельнаяПодготовка(Контекст) Экспорт
    Обработки.Арт_Цикл052after.Создать().ПараллельныйИсполнитель052(Контекст);
КонецПроцедуры
''')
write(config/'Ext/ManagedApplicationModule.bsl','Процедура ПередНачаломРаботыСистемы(Отказ)\n Арт_Цикл052.Прогнать(ПараметрЗапуска); Отказ = Истина;\nКонецПроцедуры')
(out/'identity.json').write_text(json.dumps(proofs,ensure_ascii=False,indent=2),encoding='utf-8')
print(config)
