"""Own lab only: genuine BSP from a separate demo copy; no UI entry points."""
import hashlib
import json
import re
from pathlib import Path
from uuid import uuid5,NAMESPACE_URL
from generate_next import ROOT,write,document,uid,NAME

config=ROOT/'build/background046-zup-config'
out=ROOT/'evidence/background046'
out.mkdir(parents=True,exist_ok=True)
module='Арт_ПроверкаФона046'
path=config/'Configuration.xml'
s=path.read_text(encoding='utf-8-sig')
assert f'<CommonModule>{module}</CommonModule>' not in s
write(path,s.replace('<ChildObjects>',f'<ChildObjects><CommonModule>{module}</CommonModule>',1))
write(config/f'CommonModules/{module}.xml',document(f'<CommonModule uuid="{uid(module)}"><Properties><Name>{module}</Name><Global>false</Global><ClientManagedApplication>false</ClientManagedApplication><Server>true</Server><ExternalConnection>false</ExternalConnection><ClientOrdinaryApplication>false</ClientOrdinaryApplication><ServerCall>true</ServerCall><Privileged>false</Privileged><ReturnValuesReuse>DontUse</ReturnValuesReuse></Properties></CommonModule>'))
app=config/'Ext/ManagedApplicationModule.bsl'
s=app.read_text(encoding='utf-8-sig')
assert 'Процедура ПередНачаломРаботыСистемы()' in s
write(app,s.replace('Процедура ПередНачаломРаботыСистемы()',f'''Процедура ПередНачаломРаботыСистемы(Отказ)
    Если Лев(ПараметрЗапуска, 13) = "background046" Тогда
        {module}.Прогнать(ПараметрЗапуска);
        Отказ = Истина; Возврат;
    КонецЕсли;''',1))
driver=(ROOT/'tests/background046/ДрайверБСП.bsl').read_text(encoding='utf-8-sig')
driver=driver.replace('@EVIDENCE@',out.as_posix()).replace('@ROOT@',ROOT.as_posix())
write(config/f'CommonModules/{module}/Ext/Module.bsl',driver)
prototype='Арт_ПробаФона046'
metadata=(ROOT/f'src_next/epf/{NAME}.xml').read_text(encoding='utf-8-sig').replace(NAME,prototype)
metadata=re.sub(r'<DefaultForm>.*?</DefaultForm>','',metadata)
metadata=re.sub(r'<ChildObjects>.*?</ChildObjects>','<ChildObjects/>',metadata,flags=re.S)
for value in set(re.findall(r'[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}',metadata)):
    if value!='c3831ec8-d8d5-4f93-8a22-f9bfae07327f':metadata=metadata.replace(value,str(uuid5(NAMESPACE_URL,'background046/'+value)))
write(ROOT/f'build/background046-probe-src/{prototype}.xml',metadata)
write(ROOT/f'build/background046-probe-src/{prototype}/Ext/ObjectModule.bsl',(ROOT/'tests/background046/ПробаФона.bsl').read_text(encoding='utf-8-sig'))
bsp=config/'CommonModules/ДлительныеОперации/Ext/Module.bsl'
(out/'lab-source.json').write_text(json.dumps(dict(bspSha256=hashlib.sha256(bsp.read_bytes()).hexdigest(),
    source='isolated copy of user-designated demo; application entry replaced only in own lab; actual BSP unmodified',
    windowsTestsRun=False,sourceDatabaseChanged=False),ensure_ascii=False,indent=2),encoding='utf-8')
