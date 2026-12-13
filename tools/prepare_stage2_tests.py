"""Add own stage-2 fixtures to the isolated model; preserve all existing objects."""
from pathlib import Path
from uuid import uuid5,NAMESPACE_URL
import re
ROOT=Path(__file__).resolve().parents[1]
CFG=ROOT/'experiments/config-8.3.27'
def uid(key):return str(uuid5(NAMESPACE_URL,'UniversalDataExchange/stage2/'+key))
base=(CFG/'Catalogs/Арт_Узлы.xml').read_text(encoding='utf-8-sig')
def attribute(name,typ,qual=''):
    return f'<Attribute uuid="{uid(name)}"><Properties><Name>{name}</Name><Type><v8:Type>{typ}</v8:Type>{qual}</Type></Properties></Attribute>'
for name in ['Арт_Этап2Группы','Арт_Этап2Элементы']:
    text=base.replace('Арт_Узлы',name)
    text=re.sub(r'[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}',lambda m:uid(name+'/'+m[0]),text)
    if name.endswith('Группы'):
        text=text.replace('<CodeLength>','<Hierarchical>true</Hierarchical><HierarchyType>HierarchyFoldersAndItems</HierarchyType><CodeLength>')
        folder=CFG/'Catalogs'/name/'Ext';folder.mkdir(parents=True,exist_ok=True)
        (folder/'Predefined.xml').write_text(f'''<?xml version="1.0" encoding="UTF-8"?>
<PredefinedData xmlns="http://v8.1c.ru/8.3/xcf/predef" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:type="CatalogPredefinedItems" version="2.18">
<Item id="{uid('predefined')}"><Name>Арт_Предопределенный</Name><Code>PREDEF</Code><Description>STAGE2-PREDEFINED</Description><IsFolder>false</IsFolder></Item></PredefinedData>''',encoding='utf-8-sig')
    else:
        extras=attribute('Категория','cfg:CatalogRef.Арт_Этап2Группы')+attribute('ПредопределенныйЭлемент','cfg:CatalogRef.Арт_Этап2Группы')
        extras+=attribute('Вариант','cfg:EnumRef.Арт_ТестовыеЗначения')
        extras+=attribute('ДатаАктуальности','xs:dateTime','<v8:DateQualifiers><v8:DateFractions>DateTime</v8:DateFractions></v8:DateQualifiers>')
        extras+=attribute('Сумма','xs:decimal','<v8:NumberQualifiers><v8:Digits>15</v8:Digits><v8:FractionDigits>2</v8:FractionDigits><v8:AllowedSign>Any</v8:AllowedSign></v8:NumberQualifiers>')
        extras+=attribute('ДокументОснование','cfg:DocumentRef.Арт_Регистратор')
        extras+=attribute('Характеристика','cfg:ChartOfCharacteristicTypesRef.Арт_Свойства')+attribute('Счет','cfg:ChartOfAccountsRef.Арт_Счета')
        text=text.replace('</ChildObjects>',extras+'</ChildObjects>')
    (CFG/'Catalogs'/(name+'.xml')).write_text(text,encoding='utf-8-sig')
shared='Арт_ОбщаяМетка'
(CFG/'CommonAttributes').mkdir(exist_ok=True)
(CFG/'CommonAttributes'/(shared+'.xml')).write_text(f'''<?xml version="1.0" encoding="UTF-8"?>
<MetaDataObject xmlns="http://v8.1c.ru/8.3/MDClasses" xmlns:v8="http://v8.1c.ru/8.1/data/core" xmlns:xr="http://v8.1c.ru/8.3/xcf/readable" xmlns:xs="http://www.w3.org/2001/XMLSchema" version="2.18">
<CommonAttribute uuid="{uid(shared)}"><Properties><Name>{shared}</Name><Type><v8:Type>xs:string</v8:Type><v8:StringQualifiers><v8:Length>50</v8:Length><v8:AllowedLength>Variable</v8:AllowedLength></v8:StringQualifiers></Type>
<Content><xr:Item><xr:Metadata>Catalog.Арт_Этап2Элементы</xr:Metadata><xr:Use>Use</xr:Use><xr:ConditionalSeparation/></xr:Item></Content><AutoUse>DontUse</AutoUse><DataSeparation>DontUse</DataSeparation></Properties></CommonAttribute></MetaDataObject>''',encoding='utf-8-sig')
p=CFG/'Configuration.xml';text=p.read_text(encoding='utf-8-sig')
for tag,name in [('Catalog','Арт_Этап2Группы'),('Catalog','Арт_Этап2Элементы'),('CommonAttribute',shared)]:
    item=f'<{tag}>{name}</{tag}>'
    if item not in text:text=text.replace('</ChildObjects>',item+'</ChildObjects>')
p.write_text(text,encoding='utf-8-sig')
print('Own stage-2 fixtures added; existing model objects preserved')
