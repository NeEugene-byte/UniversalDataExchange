import re
from generate_next import ROOT,write
out=ROOT/'evidence/loading-feedback027-performance050'
for side in ('source','target'):
 config=ROOT/f'build/loading-config-feedback027-performance050-{side}'
 p=config/'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl'
 s=p.read_text(encoding='utf-8-sig');write(ROOT/f'evidence/performance050/loading-driver-before048-{side}.bsl',s)
 s=s.replace('Процедура Прогнать(Режим) Экспорт','Процедура Прогнать(Режим) Экспорт\n Если СтрНайти(Режим, "048") > 0 Тогда Прогнать048(Режим); Возврат; КонецЕсли;',1)
 extra=(ROOT/'tests/feedback/Межконфигурационный048.bsl').read_text(encoding='utf-8-sig').replace('@EVIDENCE048@',out.as_posix()).replace('@PRODUCT048@',(ROOT/'build/next/Арт_ПроектОбменаДанными.epf').as_posix())
 write(p,s+'\n'+extra)
 if side=='target':
  p=config/'Configuration.xml';s=p.read_text(encoding='utf-8-sig');s=re.sub(r'<Name>[^<]+</Name>','<Name>Арт_ДругойПриемник050</Name>',s,count=1)
  s=re.sub(r'<Version>[^<]*</Version>','',s);s=s.replace('<Version/>','<Version>50.0.0.0</Version>',1)
  if '<Version>' not in s:s=s.replace('</Name>','</Name><Version>50.0.0.0</Version>',1)
  write(p,s)
