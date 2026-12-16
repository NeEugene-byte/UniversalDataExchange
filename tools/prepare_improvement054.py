"""Non-window native tests: current generated product core, isolated file base."""
import sys, hashlib, json, subprocess, re
from generate_stage52_lab import generate
from generate_next import ROOT, NAME, write, document, uid

case=sys.argv[1]
config=ROOT/f'build/improvement054-{case}'
out=ROOT/f'evidence/improvement054-{case}'
out.mkdir(parents=True,exist_ok=False)
generate(config)
name='Арт_Испытания054'
core=(ROOT/f'src_next/epf/{NAME}/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
benchmark=len(sys.argv)>2 and sys.argv[2]=='Benchmark'
tests=(ROOT/('tests/improvement054/Замеры.bsl' if benchmark else 'tests/improvement054/Проверки.bsl')).read_text(encoding='utf-8-sig')
if benchmark:
    baseline=subprocess.check_output(['git','show','a8545e5eebe7131f6cd190868b2c6ae889443cab:src_next/core/КонтрактПровайдеров.bsl'],cwd=ROOT).decode('utf-8-sig')
    for function in ('КонтрактПоляПровайдера','ПроверитьЗначениеКонтрактаПровайдера'):
        block=re.search(r'(?ms)^(?:Функция|Процедура) '+function+r'\([^\n]*\n.*?^Конец(?:Функции|Процедуры)',baseline)[0]
        tests+='\n'+block.replace(function+'(',function+'053(')
else:
    publication053=subprocess.check_output(['git','show','a8545e5eebe7131f6cd190868b2c6ae889443cab:src_next/modules/ФайлыПроекта.bsl'],cwd=ROOT).decode('utf-8-sig')
    block=re.search(r'(?ms)^Процедура ЗаписатьДокументПроекта\([^\n]*\n.*?^КонецПроцедуры',publication053)[0]
    tests+='\n'+block.replace('ЗаписатьДокументПроекта(', 'ЗаписатьДокументПроекта053(')
write(config/f'DataProcessors/{name}/Ext/ObjectModule.bsl',core+'\n'+tests)
internal=''.join(f'<xr:GeneratedType name="DataProcessor{k}.{name}" category="{k}"><xr:TypeId>{uid(name+k)}</xr:TypeId><xr:ValueId>{uid(name+k+"v")}</xr:ValueId></xr:GeneratedType>' for k in ('Object','Manager'))
write(config/f'DataProcessors/{name}.xml',document(f'<DataProcessor uuid="{uid(name)}"><InternalInfo>{internal}</InternalInfo><Properties><Name>{name}</Name></Properties><ChildObjects/></DataProcessor>'))
p=config/'Configuration.xml'
write(p,p.read_text(encoding='utf-8-sig').replace('<ChildObjects>','<ChildObjects><DataProcessor>'+name+'</DataProcessor><CommonModule>Арт_Испытания054</CommonModule>',1))
write(config/'CommonModules/Арт_Испытания054.xml',document(f'<CommonModule uuid="{uid("driver054")}"><Properties><Name>Арт_Испытания054</Name><Global>false</Global><ClientManagedApplication>false</ClientManagedApplication><Server>true</Server><ExternalConnection>false</ExternalConnection><ClientOrdinaryApplication>false</ClientOrdinaryApplication><ServerCall>true</ServerCall><Privileged>false</Privileged><ReturnValuesReuse>DontUse</ReturnValuesReuse></Properties></CommonModule>'))
write(config/'CommonModules/Арт_Испытания054/Ext/Module.bsl',f'''Процедура Прогнать() Экспорт
    Журнал = Новый ЗаписьТекста("{out.as_posix()}/runtime.txt", КодировкаТекста.UTF8);
    Попытка
        Обработки.Арт_Испытания054.Создать().Проверить054(Журнал, "{out.as_posix()}");
        Журнал.ЗаписатьСтроку("END|PASS|improvement054");
    Исключение Журнал.ЗаписатьСтроку("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке())); КонецПопытки;
    Журнал.Закрыть();
КонецПроцедуры

Процедура РабочаяСхема054(Контекст) Экспорт
    Обработки.Арт_Испытания054.Создать().ВыполнитьФоновуюЗагрузку(Контекст, Неопределено);
КонецПроцедуры''')
write(config/'Ext/ManagedApplicationModule.bsl','Процедура ПередНачаломРаботыСистемы(Отказ)\n Арт_Испытания054.Прогнать(); Отказ = Истина;\nКонецПроцедуры')
(out/'identity.json').write_text(json.dumps(dict(coreSha256=hashlib.sha256(core.encode('utf-8')).hexdigest(),formsOpened=False),indent=2),encoding='utf-8')
print(config)
