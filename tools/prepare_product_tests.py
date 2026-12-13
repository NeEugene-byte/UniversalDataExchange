from pathlib import Path
from uuid import uuid5,NAMESPACE_URL
ROOT=Path(__file__).resolve().parents[1]
config=ROOT/'experiments/config-8.3.27'
name='Арт_ТестовыеЗначения'
def uid(key):return str(uuid5(NAMESPACE_URL,'UniversalDataExchange/test-enum/'+key))
types=''.join(f'<xr:GeneratedType name="Enum{category}.{name}" category="{category}"><xr:TypeId>{uid(category+"type")}</xr:TypeId><xr:ValueId>{uid(category+"value")}</xr:ValueId></xr:GeneratedType>' for category in ['Ref','Manager','List'])
values=''.join(f'<EnumValue uuid="{uid(value)}"><Properties><Name>{value}</Name></Properties></EnumValue>' for value in ['Альфа','Бета'])
xml=f'<?xml version="1.0" encoding="UTF-8"?><MetaDataObject xmlns="http://v8.1c.ru/8.3/MDClasses" xmlns:xr="http://v8.1c.ru/8.3/xcf/readable" version="2.18"><Enum uuid="{uid(name)}"><InternalInfo>{types}</InternalInfo><Properties><Name>{name}</Name></Properties><ChildObjects>{values}</ChildObjects></Enum></MetaDataObject>'
(config/'Enums').mkdir(exist_ok=True)
(config/'Enums'/(name+'.xml')).write_text(xml,encoding='utf-8-sig')
path=config/'Configuration.xml'
text=path.read_text(encoding='utf-8-sig')
item=f'<Enum>{name}</Enum>'
if item not in text:path.write_text(text.replace('</ChildObjects>',item+'</ChildObjects>'),encoding='utf-8-sig')
print('Synthetic enum fixture prepared')
