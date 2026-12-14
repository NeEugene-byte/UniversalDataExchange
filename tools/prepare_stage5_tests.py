"""Add only an own tabular section to the own stage-4 laboratory document."""
from pathlib import Path
from uuid import NAMESPACE_URL,uuid5
ROOT=Path(__file__).resolve().parents[1]
def uid(key):return str(uuid5(NAMESPACE_URL,'UniversalDataExchange/stage5/'+key))
name='Арт_СтрокиЭтап5';document='Арт_Регистратор'
info=''.join(f'<xr:GeneratedType name="Document{kind}.{document}.{name}" category="{kind}"><xr:TypeId>{uid(kind+"type")}</xr:TypeId><xr:ValueId>{uid(kind+"value")}</xr:ValueId></xr:GeneratedType>' for kind in ['TabularSection','TabularSectionRow'])
fields=''
for field,value_type in [('Арт_Текст','<v8:Type>xs:string</v8:Type><v8:StringQualifiers><v8:Length>100</v8:Length><v8:AllowedLength>Variable</v8:AllowedLength></v8:StringQualifiers>'),('Арт_Количество','<v8:Type>xs:decimal</v8:Type><v8:NumberQualifiers><v8:Digits>15</v8:Digits><v8:FractionDigits>3</v8:FractionDigits><v8:AllowedSign>Any</v8:AllowedSign></v8:NumberQualifiers>')]:
    fields+=f'<Attribute uuid="{uid(field)}"><Properties><Name>{field}</Name><Type>{value_type}</Type></Properties></Attribute>'
section=f'<TabularSection uuid="{uid(name)}"><InternalInfo>{info}</InternalInfo><Properties><Name>{name}</Name></Properties><ChildObjects>{fields}</ChildObjects></TabularSection>'
path=ROOT/f'experiments/config-stage4/Documents/{document}.xml';text=path.read_text(encoding='utf-8-sig')
if f'<Name>{name}</Name>' not in text:
    assert '<ChildObjects></ChildObjects>' in text
    path.write_text(text.replace('<ChildObjects></ChildObjects>','<ChildObjects>'+section+'</ChildObjects>'),encoding='utf-8-sig')
else:assert section in text
print('Own stage-5 tabular-section fixture prepared; no database updated by this script.')

# A separate catalog keeps generated numeric codes independent from stage-4 tests
# which intentionally preserve arbitrary source codes.
name='Арт_ОбъектыЭтап5'
generated=''.join(f'<xr:GeneratedType name="Catalog{kind}.{name}" category="{kind}"><xr:TypeId>{uid(name+kind+"type")}</xr:TypeId><xr:ValueId>{uid(name+kind+"value")}</xr:ValueId></xr:GeneratedType>' for kind in ['Object','Ref','Selection','List','Manager'])
xml=f'<?xml version="1.0" encoding="UTF-8"?><MetaDataObject xmlns="http://v8.1c.ru/8.3/MDClasses" xmlns:v8="http://v8.1c.ru/8.1/data/core" xmlns:xr="http://v8.1c.ru/8.3/xcf/readable" xmlns:cfg="http://v8.1c.ru/8.1/data/enterprise/current-config" xmlns:xs="http://www.w3.org/2001/XMLSchema" version="2.18"><Catalog uuid="{uid(name)}"><InternalInfo>{generated}</InternalInfo><Properties><Name>{name}</Name><CodeLength>9</CodeLength><DescriptionLength>100</DescriptionLength><CodeType>String</CodeType><Autonumbering>true</Autonumbering></Properties><ChildObjects><Attribute uuid="{uid(name+"link")}"><Properties><Name>Арт_Связь</Name><Type><v8:Type>cfg:CatalogRef.{name}</v8:Type></Type></Properties></Attribute></ChildObjects></Catalog></MetaDataObject>'
path=ROOT/f'experiments/config-stage4/Catalogs/{name}.xml'
if path.exists():assert path.read_text(encoding='utf-8-sig')==xml
else:path.write_text(xml,encoding='utf-8-sig')
p=ROOT/'experiments/config-stage4/Configuration.xml';text=p.read_text(encoding='utf-8-sig');entry=f'<Catalog>{name}</Catalog>'
if entry not in text:p.write_text(text.replace('</ChildObjects>',entry+'</ChildObjects>'),encoding='utf-8-sig')
