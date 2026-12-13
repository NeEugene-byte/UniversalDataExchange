"""Add own constant fixtures to the stage-4 model without replacing other metadata."""
from pathlib import Path
from uuid import NAMESPACE_URL, uuid5
ROOT=Path(__file__).resolve().parents[1]
MODEL=ROOT/'experiments/config-stage4'
def uid(key):return str(uuid5(NAMESPACE_URL,'UniversalDataExchange/constants/'+key))
types={
    'Арт_ФлагЭтап4':'<v8:Type>xs:boolean</v8:Type>',
    'Арт_ТекстЭтап4':'<v8:Type>xs:string</v8:Type><v8:StringQualifiers><v8:Length>100</v8:Length><v8:AllowedLength>Variable</v8:AllowedLength></v8:StringQualifiers>',
    'Арт_ЛицоЭтап4':'<v8:Type>cfg:CatalogRef.Арт_ЛицаЭтап4</v8:Type>'}
config=MODEL/'Configuration.xml';text=config.read_text(encoding='utf-8-sig')
for name,value_type in types.items():
    generated=''.join(f'<xr:GeneratedType name="Constant{kind}.{name}" category="{kind}"><xr:TypeId>{uid(name+kind+"type")}</xr:TypeId><xr:ValueId>{uid(name+kind+"value")}</xr:ValueId></xr:GeneratedType>' for kind in ['Manager','ValueManager','ValueKey'])
    xml=f'''<?xml version="1.0" encoding="UTF-8"?>
<MetaDataObject xmlns="http://v8.1c.ru/8.3/MDClasses" xmlns:v8="http://v8.1c.ru/8.1/data/core" xmlns:xr="http://v8.1c.ru/8.3/xcf/readable" xmlns:cfg="http://v8.1c.ru/8.1/data/enterprise/current-config" xmlns:xs="http://www.w3.org/2001/XMLSchema" version="2.18"><Constant uuid="{uid(name)}"><InternalInfo>{generated}</InternalInfo><Properties><Name>{name}</Name><Type>{value_type}</Type><FillChecking>DontCheck</FillChecking><DataLockControlMode>Managed</DataLockControlMode></Properties></Constant></MetaDataObject>'''
    path=MODEL/'Constants'/f'{name}.xml';path.parent.mkdir(exist_ok=True)
    if path.exists():assert path.read_text(encoding='utf-8-sig')==xml
    else:path.write_text(xml,encoding='utf-8-sig')
    entry=f'<Constant>{name}</Constant>'
    if entry not in text:text=text.replace('</ChildObjects>',entry+'</ChildObjects>')
config.write_text(text,encoding='utf-8-sig')
print('Own constant fixtures prepared in config-stage4; no database updated by this script.')
