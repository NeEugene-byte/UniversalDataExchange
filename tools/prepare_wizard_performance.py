"""Build the native, form-free wizard benchmark using the existing synthetic lab."""
import re
import sys
import subprocess

from generate_next import ROOT, assemble_core, document, uid, write
from generate_stage52_lab import generate

case = sys.argv[1]
if not re.fullmatch(r"[a-z0-9-]+", case):
    raise ValueError("Invalid case")
config = ROOT / f"build/wizard-performance/{case}"
out = ROOT / f"evidence/wizard-performance-{case}"
out.mkdir(parents=True, exist_ok=False)
generate(config)
name = "Арт_ЗамерыМастера"
core = assemble_core(testing=True)
baseline = case.startswith("baseline-")
if baseline:
    revision = "8bd9f0dfa3b62b293920caf2ed5164876c1df60e"
    source = "src_next/modules/ПоляНаборовПроекта.bsl"
    original = subprocess.check_output(
        ["git", "show", f"{revision}:{source}"], cwd=ROOT
    ).decode("utf-8-sig")
    for function in ("ПодписьОписанияРезультата", "ПоляВыбранногоНабора"):
        pattern = rf"(?ms)^Функция {function}\(.*?^КонецФункции"
        block = re.search(pattern, original)[0].replace(") Экспорт", ", Замеры = Неопределено) Экспорт", 1)
        if function == "ПодписьОписанияРезультата":
            block = block.replace("    Привязки =", "    Начало = НачалоЗамераМастера(Замеры);\n    Привязки =", 1)
            block = block.replace("JSONИзЗначения(Правила), Поле", "JSONПравил, Поле", 1)
            block = block.replace(
                "            Общий =",
                '            НачалоПараметра = НачалоЗамераМастера(Замеры);\n'
                '            JSONПравил = JSONИзЗначения(Правила);\n'
                '            УчестьЗамерМастера(Замеры, "rulesRoundTrip", НачалоПараметра, СтрДлина(JSONПравил));\n'
                '            Общий =', 1,
            )
            block = block.replace("            Значение = Общий;",
                                  '            УчестьЗамерМастера(Замеры, "commonParameter", НачалоПараметра);\n            Значение = Общий;')
            block = block.replace("    Возврат ХешЗначенияЗагрузки", "    Подпись = ХешЗначенияЗагрузки")
            block = block.replace("КонецФункции", '    УчестьЗамерМастера(Замеры, "signature", Начало);\n    Возврат Подпись;\nКонецФункции')
        else:
            block = block.replace(") Экспорт", ") Экспорт\n    Начало = НачалоЗамераМастера(Замеры);", 1)
            block = block.replace("    ПоляЦели = ", "    НачалоЦели = НачалоЗамераМастера(Замеры);\n    ПоляЦели = ", 1)
            block = block.replace("    Колонки = ", '    УчестьЗамерМастера(Замеры, "targetFields", НачалоЦели);\n    Колонки = ', 1)
            block = block.replace("ОписаниеРезультатаАктуально(Правила, Набор, Правило)", "ОписаниеРезультатаАктуально(Правила, Набор, Правило, Замеры)")
            block = block.replace("    Возврат Таблица;", '    УчестьЗамерМастера(Замеры, "fieldProjection", Начало, 0, Таблица.Количество());\n    Возврат Таблица;')
        core, count = re.subn(pattern, lambda _: block, core)
        if count != 1:
            raise ValueError(f"Missing function: {function}")
module = ROOT / "tests/wizard_performance/Замеры.bsl"
master = (ROOT / "src_next/forms/МастерПравила.bsl").read_text(encoding="utf-8-sig")
fast_path = re.search(r"(?ms)^    БезПерестроения = .*?;\n", master)[0]
model = (
    "Функция БыстрыйПутьНавигацииВМодели(ИдентификаторПравила, ПоляИзменены, Контекст, "
    "ВыбранныйНаборПолей, ТекущийШагМастера, ПоляЗагружены)\n"
    + fast_path + "    Возврат БезПерестроения;\nКонецФункции\n"
)
internal = "".join(
    f'<xr:GeneratedType name="DataProcessor{kind}.{name}" category="{kind}">'
    f'<xr:TypeId>{uid(name + kind)}</xr:TypeId><xr:ValueId>{uid(name + kind + "v")}</xr:ValueId></xr:GeneratedType>'
    for kind in ("Object", "Manager")
)
write(config / f"DataProcessors/{name}.xml", document(
    f'<DataProcessor uuid="{uid(name)}"><InternalInfo>{internal}</InternalInfo>'
    f'<Properties><Name>{name}</Name></Properties><ChildObjects/></DataProcessor>'
))
write(config / f"DataProcessors/{name}/Ext/ObjectModule.bsl", core + "\n" + model + module.read_text(encoding="utf-8-sig"))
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
        Обработки.{name}.Создать().ПроверитьПроекциюМастера(Журнал, {"Истина" if baseline else "Ложь"}, "{out.as_posix()}/project");
        Журнал.Добавить("END|PASS");
    Исключение
        Журнал.Добавить("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке()));
    КонецПопытки;
    Документ = Новый ТекстовыйДокумент; Документ.УстановитьТекст(СтрСоединить(Журнал, Символы.ПС));
    Документ.Записать("{out.as_posix()}/profile.jsonl", КодировкаТекста.UTF8);
КонецПроцедуры
'''.lstrip())
metadata = config / "Configuration.xml"
write(metadata, metadata.read_text(encoding="utf-8-sig").replace(
    "<ChildObjects>", f"<ChildObjects><DataProcessor>{name}</DataProcessor><CommonModule>{name}</CommonModule>", 1
))
write(config / "Ext/ManagedApplicationModule.bsl", f'''
Процедура ПередНачаломРаботыСистемы(Отказ)
    {name}.Прогнать();
    Отказ = Истина;
КонецПроцедуры
'''.lstrip())
