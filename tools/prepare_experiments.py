"""Generate synthetic metadata and EPF scaffolding, never modify references."""
from pathlib import Path
import sys
from uuid import uuid5, NAMESPACE_URL
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
MD = 'http://v8.1c.ru/8.3/MDClasses'
V8 = 'http://v8.1c.ru/8.1/data/core'
XR = 'http://v8.1c.ru/8.3/xcf/readable'
def uid(key):
    return str(uuid5(NAMESPACE_URL, 'UniversalDataExchange/stage0/' + key))
def write(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding='utf-8-sig')
def document(body):
    return ('<?xml version="1.0" encoding="UTF-8"?>\n'
        f'<MetaDataObject xmlns="{MD}" xmlns:v8="{V8}" xmlns:xr="{XR}" '
        'xmlns:cfg="http://v8.1c.ru/8.1/data/enterprise/current-config" '
        'xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" version="2.18">'
        + body + '</MetaDataObject>')
def generated(name, categories):
    return '<InternalInfo>' + ''.join(
        f'<xr:GeneratedType name="{type_name}.{name}" category="{category}">'
        f'<xr:TypeId>{uid(name+category+"type")}</xr:TypeId>'
        f'<xr:ValueId>{uid(name+category+"value")}</xr:ValueId></xr:GeneratedType>'
        for type_name, category in categories) + '</InternalInfo>'

config = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / 'experiments/config'
tree = ET.parse(config / 'Configuration.xml')
children = tree.find(f'.//{{{MD}}}Configuration/{{{MD}}}ChildObjects')
objects = [
    ('Catalog', 'Catalogs', 'Арт_Узлы', 'Catalog',
     '<CodeLength>9</CodeLength><DescriptionLength>100</DescriptionLength><CodeType>String</CodeType>',
     f'<Attribute uuid="{uid("peer")}"><Properties><Name>Связь</Name><Type><v8:Type>cfg:CatalogRef.Арт_Узлы</v8:Type></Type></Properties></Attribute>'),
    ('Document', 'Documents', 'Арт_Регистратор', 'Document', '<NumberLength>9</NumberLength><NumberType>String</NumberType><Posting>Allow</Posting>'
     '<RegisterRecords><xr:Item xsi:type="xr:MDObjectRef">AccumulationRegister.Арт_Движения</xr:Item></RegisterRecords>', ''),
    ('ChartOfCharacteristicTypes', 'ChartsOfCharacteristicTypes', 'Арт_Свойства', 'ChartOfCharacteristicTypes',
     '<CodeLength>9</CodeLength><DescriptionLength>100</DescriptionLength><CharacteristicExtValues/>'
     '<Type><v8:Type>xs:string</v8:Type><v8:StringQualifiers><v8:Length>100</v8:Length><v8:AllowedLength>Variable</v8:AllowedLength></v8:StringQualifiers></Type>', ''),
    ('ChartOfAccounts', 'ChartsOfAccounts', 'Арт_Счета', 'ChartOfAccounts',
     '<CodeLength>10</CodeLength><DescriptionLength>100</DescriptionLength>', ''),
    ('InformationRegister', 'InformationRegisters', 'Арт_Значения', 'InformationRegister',
     '<InformationRegisterPeriodicity>Nonperiodical</InformationRegisterPeriodicity><WriteMode>Independent</WriteMode>', ''),
    ('AccumulationRegister', 'AccumulationRegisters', 'Арт_Движения', 'AccumulationRegister',
     '<RegisterType>Turnovers</RegisterType>', ''),
]
for kind, directory, name, prefix, properties, child in objects:
    if not any(el.tag == f'{{{MD}}}{kind}' and el.text == name for el in children):
        ET.SubElement(children, f'{{{MD}}}{kind}').text = name
    categories = [(prefix+cat, cat) for cat in ['Object','Ref','Selection','List','Manager']]
    if kind == 'ChartOfCharacteristicTypes':
        categories.append(('Characteristic', 'Characteristic'))
    if kind == 'ChartOfAccounts':
        categories.extend((prefix+cat, cat) for cat in ['ExtDimensionTypes','ExtDimensionTypesRow'])
    if kind in ['InformationRegister', 'AccumulationRegister']:
        categories = [(prefix+cat, cat) for cat in ['Record','Manager','Selection','List','RecordSet','RecordKey']]
        if kind == 'InformationRegister':
            categories.append((prefix+'RecordManager', 'RecordManager'))
        child = (f'<Dimension uuid="{uid(name+"key")}"><Properties><Name>Ключ</Name><Type>'
            '<v8:Type>xs:string</v8:Type><v8:StringQualifiers><v8:Length>50</v8:Length>'
            '<v8:AllowedLength>Variable</v8:AllowedLength></v8:StringQualifiers></Type></Properties></Dimension>')
        for field in ['Значение','Дополнение']:
            child += (f'<Resource uuid="{uid(name+field)}"><Properties><Name>{field}</Name><Type>'
                '<v8:Type>xs:decimal</v8:Type><v8:NumberQualifiers><v8:Digits>15</v8:Digits>'
                '<v8:FractionDigits>2</v8:FractionDigits><v8:AllowedSign>Any</v8:AllowedSign>'
                '</v8:NumberQualifiers></Type></Properties></Resource>')
    write(config / directory / (name+'.xml'), document(
        f'<{kind} uuid="{uid(name)}">' + generated(name, categories)
        + f'<Properties><Name>{name}</Name>{properties}</Properties><ChildObjects>{child}</ChildObjects></{kind}>'))
# Preserve original namespace declarations and source formatting of the platform dump.
config_path = config / 'Configuration.xml'
original = config_path.read_text(encoding='utf-8-sig')
additions = ''.join(f'<{kind}>{name}</{kind}>' for kind, _, name, *_ in objects if f'<{kind}>{name}</{kind}>' not in original)
if additions:
    write(config_path, original.replace('</ChildObjects>', additions+'</ChildObjects>'))

epf = ROOT / 'experiments/epf'
name = 'Арт_ИсследованияПлатформы'
write(epf / (name+'.xml'), document(
    f'<ExternalDataProcessor uuid="{uid(name)}">'
    '<InternalInfo><xr:ContainedObject><xr:ClassId>c3831ec8-d8d5-4f93-8a22-f9bfae07327f</xr:ClassId>'
    f'<xr:ObjectId>{uid("epf-contained")}</xr:ObjectId></xr:ContainedObject>'
    f'<xr:GeneratedType name="ExternalDataProcessorObject.{name}" category="Object">'
    f'<xr:TypeId>{uid("epf-type")}</xr:TypeId><xr:ValueId>{uid("epf-value")}</xr:ValueId>'
    '</xr:GeneratedType></InternalInfo>'
    f'<Properties><Name>{name}</Name><DefaultForm>ExternalDataProcessor.{name}.Form.Арт_Форма</DefaultForm></Properties>'
    '<ChildObjects><Form>Арт_Форма</Form></ChildObjects></ExternalDataProcessor>'))
write(epf / name / 'Forms/Арт_Форма.xml', document(
    f'<Form uuid="{uid("form")}"><Properties><Name>Арт_Форма</Name><FormType>Managed</FormType></Properties></Form>'))
write(epf / name / 'Forms/Арт_Форма/Ext/Form.xml',
    '<?xml version="1.0" encoding="UTF-8"?>'
    '<Form xmlns="http://v8.1c.ru/8.3/xcf/logform" '
    f'xmlns:v8="{V8}" xmlns:cfg="http://v8.1c.ru/8.1/data/enterprise/current-config" version="2.18">'
    '<AutoCommandBar name="КоманднаяПанель" id="-1"><ChildItems>'
    '<Button name="ОткрытьКонструктор" id="10"><Type>CommandBarButton</Type>'
    '<CommandName>Form.Command.ОткрытьКонструктор</CommandName></Button>'
    '</ChildItems></AutoCommandBar>'
    '<Events><Event name="OnOpen">ПриОткрытии</Event></Events>'
    f'<Attributes><Attribute name="Объект" id="1"><Type><v8:Type>cfg:ExternalDataProcessorObject.{name}</v8:Type>'
    '</Type><MainAttribute>true</MainAttribute></Attribute></Attributes>'
    '<Commands><Command name="ОткрытьКонструктор" id="1"><Title><v8:item><v8:lang>ru</v8:lang>'
    '<v8:content>Проверить конструктор</v8:content></v8:item></Title>'
    '<Action>ПроверитьКонструктор</Action></Command></Commands></Form>')
print('Synthetic metadata and EPF scaffold prepared')
