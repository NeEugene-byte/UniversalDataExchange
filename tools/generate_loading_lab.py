"""Own paired synthetic databases, native BeforeStart server tests, no forms."""
import sys
from pathlib import Path
from generate_stage53_lab import prepare
from generate_next import ROOT, write, document, uid


def generate(destination, evidence, case):
    prepare(destination, evidence)
    calculation_name = 'Арт_Начисления54'
    generated = ''.join(f'<xr:GeneratedType name="ChartOfCalculationTypes{kind}.{calculation_name}" category="{kind}"><xr:TypeId>{uid("loading-calculation-type-"+kind)}</xr:TypeId><xr:ValueId>{uid("loading-calculation-value-"+kind)}</xr:ValueId></xr:GeneratedType>' for kind in ('Object','Manager','Ref','Selection','List'))
    generated += ''.join(f'<xr:GeneratedType name="{kind}.{calculation_name}" category="{kind}"><xr:TypeId>{uid("loading-calculation-type-"+kind)}</xr:TypeId><xr:ValueId>{uid("loading-calculation-value-"+kind)}</xr:ValueId></xr:GeneratedType>' for kind in ('DisplacingCalculationTypes','DisplacingCalculationTypesRow','BaseCalculationTypes','BaseCalculationTypesRow','LeadingCalculationTypes','LeadingCalculationTypesRow'))
    write(destination / f'ChartsOfCalculationTypes/{calculation_name}.xml', document(
        f'<ChartOfCalculationTypes uuid="{uid("loading-calculation")}"><InternalInfo>{generated}</InternalInfo><Properties><Name>{calculation_name}</Name><CodeLength>9</CodeLength><DescriptionLength>100</DescriptionLength></Properties><ChildObjects/></ChartOfCalculationTypes>'))
    path = destination / 'Configuration.xml'
    write(path, path.read_text(encoding='utf-8-sig').replace('<ChildObjects>', f'<ChildObjects><ChartOfCalculationTypes>{calculation_name}</ChartOfCalculationTypes>', 1))
    path = destination / 'AccumulationRegisters/Арт_Движения.xml'
    write(path, path.read_text(encoding='utf-8-sig').replace('<ChildObjects>', f'<ChildObjects><Dimension uuid="{uid("loading-calculation-dimension")}"><Properties><Name>Начисление</Name><Type><v8:Type>cfg:ChartOfCalculationTypesRef.{calculation_name}</v8:Type></Type></Properties></Dimension>', 1))
    path = destination / 'InformationRegisters/Арт_Значения.xml'
    write(path, path.read_text(encoding='utf-8-sig').replace('<InformationRegisterPeriodicity>Nonperiodical</InformationRegisterPeriodicity>', '<InformationRegisterPeriodicity>Day</InformationRegisterPeriodicity>'))
    body = f'''
Процедура Прогнать(Режим) Экспорт
    Журнал = Новый ЗаписьТекста("{str(case).replace(chr(92), '/')}" + "/runtime-" + Режим + ".txt", КодировкаТекста.UTF8);
    Попытка
        Защита = Новый ОписаниеЗащитыОтОпасныхДействий; Защита.ПредупреждатьОбОпасныхДействиях = Ложь;
        Продукт = ВнешниеОбработки.Создать("{str(ROOT / 'build/next/Арт_ПроектОбменаДанными.epf').replace(chr(92), '/')}", Ложь, Защита);
        Проверки = ВнешниеОбработки.Создать("{str(ROOT / 'build/next/Арт_ПроектОбменаДаннымиТесты.epf').replace(chr(92), '/')}", Ложь, Защита);
        Журнал.ЗаписатьСтроку(Проверки.ПрогнатьЗагрузкуТест54("{str(case).replace(chr(92), '/')}", Режим, Продукт));
        Журнал.ЗаписатьСтроку("END|PASS|" + Режим);
    Исключение Журнал.ЗаписатьСтроку("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке())); КонецПопытки;
    Журнал.Закрыть();
КонецПроцедуры
'''
    write(destination / 'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl', body)


if __name__ == '__main__':
    generate(*(Path(x).resolve() for x in sys.argv[1:]))
