"""Give only the fresh synthetic receiver another configuration name/release."""
import re, json, hashlib
from generate_next import ROOT, write
case='lifecycle052-final02'
p=ROOT/f'build/loading-config-{case}-target/Configuration.xml'
before=p.read_bytes(); s=before.decode('utf-8-sig')
s=re.sub(r'<Name>[^<]+</Name>','<Name>Арт_ДругойПриемник052</Name>',s,count=1)
if re.search(r'<Version>[^<]*</Version>',s):
    s=re.sub(r'<Version>[^<]*</Version>','<Version>52.0.0.0</Version>',s,count=1)
elif '<Version/>' in s: s=s.replace('<Version/>','<Version>52.0.0.0</Version>',1)
else: s=s.replace('</Name>','</Name><Version>52.0.0.0</Version>',1)
write(p,s)
driver=ROOT/f'build/loading-config-{case}-target/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl'
t=driver.read_text(encoding='utf-8-sig')
t=t.replace('    Попытка','    Журнал.ЗаписатьСтроку("CONFIG052|" + Метаданные.Имя + "|" + Метаданные.Версия);\n    Попытка',1)
write(driver,t)
out=ROOT/f'evidence/loading-{case}/cross-target.json'
out.write_text(json.dumps(dict(name='Арт_ДругойПриемник052',version='52.0.0.0',configurationBeforeSha256=hashlib.sha256(before).hexdigest(),configurationAfterSha256=hashlib.sha256(p.read_bytes()).hexdigest(),scope='synthetic receiver only; no application metadata types/fields changed'),ensure_ascii=False,indent=2),encoding='utf-8')
