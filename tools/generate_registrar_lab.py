"""Fresh synthetic registrar laboratory. Native BeforeStart, no forms or EPF needed."""
import re
import sys
import uuid
from pathlib import Path
from generate_stage53_lab import prepare
from generate_next import ROOT, write, uid


def reference_fields(destination):
    for folder, name, kind in [('AccumulationRegisters', 'Арт_Остатки67', 'AccumulationRegister'), ('InformationRegisters', 'Арт_РС67Second', 'InformationRegister')]:
        path = destination / folder / (name + '.xml')
        text = path.read_text(encoding='utf-8-sig')
        if '<Name>Аналитика67</Name>' in text:
            continue
        text = text.replace('<Name>Значение</Name>', '<Name>Значение</Name><FillChecking>ShowError</FillChecking>')
        fields = ''
        for field_kind, field_name in [('Dimension', 'Аналитика67'), ('Resource', 'РесурсСсылка67'), ('Attribute', 'РеквизитСсылка67')]:
            # 055: RN resources accumulate numbers. The former reference resource
            # caused SDBL on replacement; preserve the historical field alias as
            # an attribute in fresh RN labs. RS retains an actual reference resource.
            metadata_kind = 'Attribute' if folder == 'AccumulationRegisters' and field_kind == 'Resource' else field_kind
            types = '<v8:Type>cfg:CatalogRef.Арт_ЛицаЭтап4</v8:Type>'
            if field_kind == 'Dimension':
                types += '<v8:Type>cfg:CatalogRef.Арт_ОрганизацииЭтап4</v8:Type>'
            fields += f'<{metadata_kind} uuid="{uid(name+field_name)}"><Properties><Name>{field_name}</Name><Type>{types}</Type></Properties></{metadata_kind}>'
        ending = f'</ChildObjects></{kind}>'
        write(path, text.replace(ending, fields + ending))


def clone(text, old, new):
    text = text.replace(old, new)
    return re.sub(r'[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}',
                  lambda m: str(uuid.uuid5(uuid.NAMESPACE_URL, new + m[0])), text)


def generate(case, include_reference_fields=True):
    destination = ROOT / f'build/registrar-config-{case}'
    evidence = ROOT / f'evidence/stage6-7-registrar-{case}'
    prepare(destination, evidence)
    configuration = destination / 'Configuration.xml'
    config = configuration.read_text(encoding='utf-8-sig')
    registers = []
    original = (destination / 'AccumulationRegisters/Арт_Движения.xml').read_text(encoding='utf-8-sig')
    for name, kind in [('Арт_Остатки67', 'Balance'), ('Арт_Обороты67', 'Turnovers')]:
        write(destination / f'AccumulationRegisters/{name}.xml', clone(original, 'Арт_Движения', name).replace('<RegisterType>Turnovers</RegisterType>', f'<RegisterType>{kind}</RegisterType>'))
        config = config.replace('<ChildObjects>', f'<ChildObjects><AccumulationRegister>{name}</AccumulationRegister>', 1)
        registers.append(('AccumulationRegister', name))
    original = (destination / 'InformationRegisters/Арт_Значения.xml').read_text(encoding='utf-8-sig')
    for periodicity in ['Nonperiodical', 'Second', 'Day', 'Month', 'Quarter', 'Year', 'RecorderPosition']:
        name = 'Арт_РС67' + periodicity
        content = clone(original, 'Арт_Значения', name).replace('<WriteMode>Independent</WriteMode>', '<WriteMode>RecorderSubordinate</WriteMode>')
        content = content.replace('<InformationRegisterPeriodicity>Nonperiodical</InformationRegisterPeriodicity>', f'<InformationRegisterPeriodicity>{periodicity}</InformationRegisterPeriodicity>')
        write(destination / f'InformationRegisters/{name}.xml', content)
        config = config.replace('<ChildObjects>', f'<ChildObjects><InformationRegister>{name}</InformationRegister>', 1)
        registers.append(('InformationRegister', name))
    path = destination / 'Documents/Арт_Регистратор.xml'
    content = path.read_text(encoding='utf-8-sig')
    items = ''.join(f'<xr:Item xsi:type="xr:MDObjectRef">{kind}.{name}</xr:Item>' for kind, name in registers)
    write(path, content.replace('</RegisterRecords>', items + '</RegisterRecords>'))
    deny = clone(content, 'Арт_Регистратор', 'Арт_Запрет67').replace('<Posting>Allow</Posting>', '<Posting>Deny</Posting>')
    write(destination / 'Documents/Арт_Запрет67.xml', deny)
    config = config.replace('<ChildObjects>', '<ChildObjects><Document>Арт_Запрет67</Document>', 1)
    write(configuration, config)
    if include_reference_fields:
        reference_fields(destination)
    handlers = (ROOT / 'tests/registrar/МодульДокумента67.bsl').read_text(encoding='utf-8-sig')
    write(destination / 'Documents/Арт_Регистратор/Ext/ObjectModule.bsl', handlers)
    write(destination / 'Documents/Арт_Запрет67/Ext/ObjectModule.bsl', handlers.replace('    Движения.Арт_Движения.Записывать = Истина;\n    Движения.Арт_Движения.Очистить();\n', ''))
    module = (ROOT / 'tests/registrar/ПлатформенныеЭксперименты67.bsl').read_text(encoding='utf-8-sig')
    module = module.replace('    Журнал = Новый ЗаписьТекста("@EVIDENCE@/runtime-platform.txt"', '    Если Лев(Режим, 7) = "product" Тогда ПрогнатьПродукт67(Режим); Возврат; КонецЕсли;\n    Журнал = Новый ЗаписьТекста("@EVIDENCE@/runtime-platform.txt"')
    module += '\n' + (ROOT / 'tests/registrar/ПродуктовыеПроверки67.bsl').read_text(encoding='utf-8-sig')
    module = module.replace('@EVIDENCE@', evidence.as_posix())
    module = module.replace('@PRODUCT@', (ROOT / 'build/next/Арт_ПроектОбменаДанными.epf').as_posix())
    write(destination / 'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl', module)
    print(destination)


if __name__ == '__main__':
    if len(sys.argv) > 2 and sys.argv[2] == '--reference-fields':
        reference_fields(ROOT / f'build/registrar-config-{sys.argv[1]}')
    else:
        generate(sys.argv[1], '--core' not in sys.argv[2:])
