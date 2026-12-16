"""Fresh non-window native laboratory; exact product core plus test entry points.
Also executes the shipping EPF through its exported API in the E2E driver.
"""
import sys, re, json, hashlib
from zipfile import ZipFile
from generate_stage52_lab import generate
from generate_next import ROOT, NAME, write, document, uid

case = sys.argv[1]
config = ROOT / f'build/uuid-timer053-{case}'
out = ROOT / f'evidence/uuid-timer053-{case}'
out.mkdir(parents=True, exist_ok=False)
generate(config)
pattern = r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)'
proofs = []
tests = (ROOT/'tests/uuid_timer053/Проверки.bsl').read_text(encoding='utf-8-sig')
with ZipFile(ROOT/'evidence/uuid-timer053-baseline/workspace-before.zip') as z:
    baseline = z.read(f'src_next/epf/{NAME}/Ext/ObjectModule.bsl').decode('utf-8-sig')
    old_files = {n:z.read(n).decode('utf-8-sig') for n in z.namelist() if n.startswith('src_next/core/') and n.endswith('.bsl')}
names = []
for version in ('before', 'after'):
    name = 'Арт_Испытания053'+version
    names.append(name)
    core = baseline if version == 'before' else (ROOT/f'src_next/epf/{NAME}/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
    files = old_files.values() if version == 'before' else (p.read_text(encoding='utf-8-sig') for p in (ROOT/'src_next/core').glob('*.bsl'))
    blocks = {m[1].casefold():m[0] for s in files for m in re.finditer(pattern,s)}
    present = {m[1].casefold() for m in re.finditer(pattern, core)}
    extra = ''
    pending = ['НоваяСтрокаСопоставления', 'ПрименитьНачальноеСопоставление', 'СопоставитьПоКлючам']
    while pending:
        key = pending.pop().casefold()
        if key in present or key not in blocks: continue
        block = blocks[key]; present.add(key); extra += '\n'+block
        code = re.sub(r'"(?:[^"]|"")*"|//[^\n]*','',block)
        pending.extend(re.findall(r'(\w+)\s*\(',code))
    current_tests = tests
    if version == 'before':
        current_tests = tests[:tests.index('Процедура ПроверитьКонтракт053')]
    core_hash = hashlib.sha256(core.encode('utf-8')).hexdigest()
    write(config/f'DataProcessors/{name}/Ext/ObjectModule.bsl',core+extra+'\n'+current_tests)
    internal = ''.join(f'<xr:GeneratedType name="DataProcessor{k}.{name}" category="{k}"><xr:TypeId>{uid(name+k)}</xr:TypeId><xr:ValueId>{uid(name+k+"v")}</xr:ValueId></xr:GeneratedType>' for k in ('Object','Manager'))
    write(config/f'DataProcessors/{name}.xml',document(f'<DataProcessor uuid="{uid(name)}"><InternalInfo>{internal}</InternalInfo><Properties><Name>{name}</Name></Properties><ChildObjects/></DataProcessor>'))
    proofs.append(dict(version=version,coreSha256=core_hash,scope='exact generated core; additional historical catalog closure; no form, BSP or ZUP execution'))
p=config/'Configuration.xml'
write(p,p.read_text(encoding='utf-8-sig').replace('<ChildObjects>','<ChildObjects>'+''.join(f'<DataProcessor>{n}</DataProcessor>' for n in names)+'<CommonModule>Арт_Испытания053</CommonModule>',1))
write(config/'CommonModules/Арт_Испытания053.xml',document(f'<CommonModule uuid="{uid("driver053")}"><Properties><Name>Арт_Испытания053</Name><Global>false</Global><ClientManagedApplication>false</ClientManagedApplication><Server>true</Server><ExternalConnection>false</ExternalConnection><ClientOrdinaryApplication>false</ClientOrdinaryApplication><ServerCall>true</ServerCall><Privileged>false</Privileged><ReturnValuesReuse>DontUse</ReturnValuesReuse></Properties></CommonModule>'))
write(config/'CommonModules/Арт_Испытания053/Ext/Module.bsl',f'''Процедура Прогнать() Экспорт
    Журнал = Новый ЗаписьТекста("{out.as_posix()}/runtime.txt", КодировкаТекста.UTF8);
    Попытка
        Обработки.Арт_Испытания053before.Создать().ПроверитьИсходныйДефект053(Журнал);
        После = Обработки.Арт_Испытания053after.Создать(); После.ПроверитьКонтракт053(Журнал); После.ПроверитьВремя053(Журнал);
        Журнал.ЗаписатьСтроку("END|PASS|uuid-timer053");
    Исключение Журнал.ЗаписатьСтроку("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке())); КонецПопытки;
    Журнал.Закрыть();
КонецПроцедуры''')
write(config/'Ext/ManagedApplicationModule.bsl','Процедура ПередНачаломРаботыСистемы(Отказ)\n Арт_Испытания053.Прогнать(); Отказ = Истина;\nКонецПроцедуры')
(out/'identity.json').write_text(json.dumps(proofs,ensure_ascii=False,indent=2),encoding='utf-8')
print(config)
