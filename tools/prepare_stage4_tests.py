"""Create a separate synthetic stage-4 model. Never modify earlier labs or ZUP."""
from pathlib import Path
import re
import shutil
from uuid import uuid5,NAMESPACE_URL
ROOT=Path(__file__).resolve().parents[1]
CFG=ROOT/'experiments/config-stage4'
if not CFG.exists(): shutil.copytree(ROOT/'experiments/config-8.3.27',CFG)
def uid(key):return str(uuid5(NAMESPACE_URL,'UniversalDataExchange/stage4/'+key))
base=(CFG/'Catalogs/Арт_Узлы.xml').read_text(encoding='utf-8-sig')
names=['Арт_ЛицаЭтап4','Арт_ОрганизацииЭтап4','Арт_СотрудникиЭтап4']
for name in names:
    text=base.replace('Арт_Узлы',name)
    text=re.sub(r'[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}',lambda m:uid(name+'/'+m[0]),text)
    if name==names[2]:
        fields=''
        for field,target in [('ФизическоеЛицо',names[0]),('Организация',names[1])]:
            fields+=f'<Attribute uuid="{uid(name+field)}"><Properties><Name>{field}</Name><Type><v8:Type>cfg:CatalogRef.{target}</v8:Type></Type></Properties></Attribute>'
        text=text.replace('</ChildObjects>',fields+'</ChildObjects>')
    (CFG/'Catalogs'/(name+'.xml')).write_text(text,encoding='utf-8-sig')
p=CFG/'Configuration.xml';text=p.read_text(encoding='utf-8-sig')
for name in names:
    entry=f'<Catalog>{name}</Catalog>'
    if entry not in text:text=text.replace('</ChildObjects>',entry+'</ChildObjects>')
text=re.sub(r'<DataLockControlMode>.*?</DataLockControlMode>','<DataLockControlMode>Managed</DataLockControlMode>',text)
p.write_text(text,encoding='utf-8-sig')
print(CFG)
