"""Execute the extracted callback on structures in a native processor with no forms."""
import hashlib
import json
import re
from generate_next import ROOT, document, uid, write
from generate_stage52_lab import generate

out = ROOT / 'evidence/navigation049'
config = ROOT / 'build/navigation049-config'
generate(config)
name = 'Арт_ПробаНавигации049'
path = config / 'Configuration.xml'
write(path, path.read_text(encoding='utf-8-sig').replace('<ChildObjects>', f'<ChildObjects><DataProcessor>{name}</DataProcessor><CommonModule>Арт_Навигация049</CommonModule>', 1))
generated = ''.join(f'<xr:GeneratedType name="DataProcessor{kind}.{name}" category="{kind}"><xr:TypeId>{uid(name+kind)}</xr:TypeId><xr:ValueId>{uid(name+kind+"value")}</xr:ValueId></xr:GeneratedType>' for kind in ('Object', 'Manager'))
write(config / f'DataProcessors/{name}.xml', document(f'<DataProcessor uuid="{uid(name)}"><InternalInfo>{generated}</InternalInfo><Properties><Name>{name}</Name></Properties><ChildObjects/></DataProcessor>'))
pattern = r'(?ms)^Процедура ШагиПриСменеСтраницы\([^\n]*\n.*?^КонецПроцедуры'
authored = ROOT / 'src_next/forms/МастерПравила.bsl'
current = re.search(pattern, authored.read_text(encoding='utf-8-sig'))[0]
previous = re.search(pattern, (out / 'master-before.bsl').read_text(encoding='utf-8-sig'))[0].replace('ШагиПриСменеСтраницы(', 'ПрежнийОбработчик(', 1)
model = (ROOT / 'tests/navigation049/МодельСобытия.bsl').read_text(encoding='utf-8-sig')
probe = model + '\n' + current + '\n' + previous
write(config / f'DataProcessors/{name}/Ext/ObjectModule.bsl', probe)
write(config / 'CommonModules/Арт_Навигация049.xml', document(f'<CommonModule uuid="{uid("driver049")}"><Properties><Name>Арт_Навигация049</Name><Global>false</Global><ClientManagedApplication>false</ClientManagedApplication><Server>true</Server><ExternalConnection>false</ExternalConnection><ClientOrdinaryApplication>false</ClientOrdinaryApplication><ServerCall>true</ServerCall><Privileged>false</Privileged><ReturnValuesReuse>DontUse</ReturnValuesReuse></Properties></CommonModule>'))
driver = f'''
Процедура Прогнать049() Экспорт
    Журнал = Новый ЗаписьТекста("{out.as_posix()}/runtime.txt", КодировкаТекста.UTF8);
    Попытка
        Обработки.{name}.Создать().ПроверитьНавигацию049();
        Журнал.ЗаписатьСтроку("MODEL|PASS|old-first-argument=pages-group;new-second-argument=page;six-pages;repeat;dirty-return");
        Журнал.ЗаписатьСтроку("END|PASS|navigation049");
    Исключение Журнал.ЗаписатьСтроку("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке())); КонецПопытки;
    Журнал.Закрыть();
КонецПроцедуры
'''
write(config / 'CommonModules/Арт_Навигация049/Ext/Module.bsl', driver)
write(config / 'Ext/ManagedApplicationModule.bsl', 'Процедура ПередНачаломРаботыСистемы(Отказ)\n    Арт_Навигация049.Прогнать049(); Отказ = Истина;\nКонецПроцедуры\n')
write(out / 'routes-source.bsl', driver + '\n' + probe)
(out / 'model-source.json').write_text(json.dumps(dict(authorSha256=hashlib.sha256(authored.read_bytes()).hexdigest(), extractedHandler=current, contextAdaptation='Removed client directive; form elements replaced with structures; navigation request replaced with a recording stub', formsCreated=False, actualPlatformEventDispatch='NOT RUN'), ensure_ascii=False, indent=2), encoding='utf-8')
