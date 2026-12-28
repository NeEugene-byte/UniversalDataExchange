"""Generate a form-free BSP monitoring lab with a controllable in-process test double."""
import re
import sys
import subprocess

from generate_next import ROOT, NAME, assemble_core, document, uid, write
from generate_stage52_lab import generate

case = sys.argv[1]
if not re.fullmatch(r"[a-z0-9-]+", case):
    raise ValueError("Invalid case")
config = ROOT / f"build/bsp-monitoring/{case}"
out = ROOT / f"evidence/bsp-monitoring-{case}"
out.mkdir(parents=True, exist_ok=False)
generate(config)
baseline = case.startswith("baseline-")
if baseline:
    revision = "8bd9f0dfa3b62b293920caf2ed5164876c1df60e"
    source = f"src_next/epf/{NAME}/Ext/ObjectModule.bsl"
    core = subprocess.check_output(["git", "show", f"{revision}:{source}"], cwd=ROOT).decode("utf-8-sig")
else:
    core = assemble_core(testing=True)
name = "Арт_МониторингБСП"
double = "Арт_ДвойникМониторингаБСП"
tests = ROOT / "tests/bsp_monitoring"
suite = "ИсходныйКанал.bsl" if baseline else "Проверки.bsl"
entry = "ПроверитьИсходныйКаналБСП" if baseline else "ПроверитьМониторингБСП"
native_call = (
    f'Продукт.ПроверитьНативныйФонМониторинга(Журнал, "{out.as_posix()}/native");'
    if case.startswith("native-") else ""
)
for processor, body in (
    (name, core + "\n" + (tests / suite).read_text(encoding="utf-8-sig")),
    (double, (tests / "ДвойникБСП.bsl").read_text(encoding="utf-8-sig")),
):
    internal = "".join(
        f'<xr:GeneratedType name="DataProcessor{kind}.{processor}" category="{kind}">'
        f'<xr:TypeId>{uid(processor + kind)}</xr:TypeId>'
        f'<xr:ValueId>{uid(processor + kind + "v")}</xr:ValueId></xr:GeneratedType>'
        for kind in ("Object", "Manager")
    )
    write(config / f"DataProcessors/{processor}.xml", document(
        f'<DataProcessor uuid="{uid(processor)}"><InternalInfo>{internal}</InternalInfo>'
        f'<Properties><Name>{processor}</Name></Properties><ChildObjects/></DataProcessor>'
    ))
    write(config / f"DataProcessors/{processor}/Ext/ObjectModule.bsl", body)
write(config / f"CommonModules/{name}.xml", document(
    f'<CommonModule uuid="{uid(name + "driver")}"><Properties><Name>{name}</Name>'
    '<Global>false</Global><ClientManagedApplication>false</ClientManagedApplication><Server>true</Server>'
    '<ExternalConnection>false</ExternalConnection><ClientOrdinaryApplication>false</ClientOrdinaryApplication>'
    '<ServerCall>true</ServerCall><Privileged>false</Privileged><ReturnValuesReuse>DontUse</ReturnValuesReuse>'
    '</Properties></CommonModule>'
))
write(config / f"CommonModules/{name}/Ext/Module.bsl", f'''
Процедура Прогнать() Экспорт
    Журнал = Новый Массив;
    Попытка
        Продукт = Обработки.{name}.Создать();
        Продукт.{entry}(Журнал, "{out.as_posix()}/project");
        {native_call}
        Журнал.Добавить("END|PASS");
    Исключение
        Журнал.Добавить("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке()));
    КонецПопытки;
    Документ = Новый ТекстовыйДокумент;
    Документ.УстановитьТекст(СтрСоединить(Журнал, Символы.ПС));
    Документ.Записать("{out.as_posix()}/runtime.txt", КодировкаТекста.UTF8);
КонецПроцедуры

Процедура НативныйИсполнитель(Вид, Контекст) Экспорт
    Продукт = Обработки.{name}.Создать();
    Если Вид = "export" Тогда Продукт.ВыполнитьФоновуюПодготовкуСостава(Контекст, "");
    Иначе Продукт.ВыполнитьФоновуюЗагрузку(Контекст, ""); КонецЕсли;
КонецПроцедуры
'''.lstrip())
metadata = config / "Configuration.xml"
write(metadata, metadata.read_text(encoding="utf-8-sig").replace(
    "<ChildObjects>", f"<ChildObjects><DataProcessor>{name}</DataProcessor><DataProcessor>{double}</DataProcessor><CommonModule>{name}</CommonModule>", 1
))
write(config / "Ext/ManagedApplicationModule.bsl", f'''
Процедура ПередНачаломРаботыСистемы(Отказ)
    {name}.Прогнать();
    Отказ = Истина;
КонецПроцедуры
'''.lstrip())
