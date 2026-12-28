"""Extend own 055 configuration for remaining native platform experiments; no UI."""
import sys,subprocess,re,hashlib,json
from generate_next import ROOT,NAME,write,uid
case=sys.argv[1]
assert re.fullmatch(r'[a-z0-9-]+',case)
subprocess.run([sys.executable,str(ROOT/'tools/prepare_stages055.py'),case],check=True)
config=ROOT/f'build/stages055-{case}'; out=ROOT/f'evidence/stages055-{case}'
path=config/'Catalogs/Арт_ЛицаЭтап4.xml'
text=path.read_text(encoding='utf-8-sig')
def attr(name,typexml,path='',item=0):
    link=f'<LinkByType><xr:DataPath>{path}</xr:DataPath><xr:LinkItem>{item}</xr:LinkItem></LinkByType>' if path else ''
    return f'<Attribute uuid="{uid(name)}"><Properties><Name>{name}</Name><Type>{typexml}</Type>{link}</Properties></Attribute>'
pvh='<v8:Type>cfg:ChartOfCharacteristicTypesRef.Арт_Свойства</v8:Type>'
val='<v8:Type>cfg:Characteristic.Арт_Свойства</v8:Type>'
base='Catalog.Арт_ЛицаЭтап4'
attrs=attr('Счет056','<v8:Type>cfg:ChartOfAccountsRef.Арт_Счета</v8:Type>')
attrs+=attr('Аналитика056',val,base+'.Attribute.Счет056',1)
tab=attr('Свойство056',pvh)+attr('Значение056',val,base+'.TabularSection.Арт_Свойства056.Attribute.Свойство056')
tab+=attr('ПоШапке056',val,base+'.Attribute.Свойство055')
internal=''.join(f'<xr:GeneratedType name="Catalog{k}.Арт_ЛицаЭтап4.Арт_Свойства056" category="{k}"><xr:TypeId>{uid("dynamicTab056"+k)}</xr:TypeId><xr:ValueId>{uid("dynamicTab056"+k+"v")}</xr:ValueId></xr:GeneratedType>' for k in ['TabularSection','TabularSectionRow'])
section=f'<TabularSection uuid="{uid("Арт_Свойства056")}"><InternalInfo>{internal}</InternalInfo><Properties><Name>Арт_Свойства056</Name></Properties><ChildObjects>{tab}</ChildObjects></TabularSection>'
write(path,text.replace('</ChildObjects></Catalog>',attrs+section+'</ChildObjects></Catalog>'))
path=config/'InformationRegisters/Арт_Значения.xml'
text=path.read_text(encoding='utf-8-sig').replace('Арт_Значения','Арт_Динамический056')
text=re.sub(r'[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}',lambda m:uid('dynamic056'+m[0]),text)
text=re.sub(r'(<Resource.*?<Name>Значение</Name>.*?<Type>).*?(</Type>)',r'\1'+val+r'\2',text,count=1,flags=re.S)
text=text.replace('<Name>Значение</Name><Type>'+val+'</Type>', '<Name>Значение</Name><Type>'+val+'</Type><LinkByType><xr:DataPath>InformationRegister.Арт_Динамический056.Attribute.Свойство056</xr:DataPath><xr:LinkItem>0</xr:LinkItem></LinkByType>')
text=text.replace('</ChildObjects></InformationRegister>',attr('Свойство056',pvh)+'</ChildObjects></InformationRegister>')
write(config/'InformationRegisters/Арт_Динамический056.xml',text)
path=config/'Configuration.xml'; text=path.read_text(encoding='utf-8-sig').replace('<ChildObjects>','<ChildObjects><InformationRegister>Арт_Динамический056</InformationRegister>',1); write(path,text)
if 'predef' in case:
    write(config/'ChartsOfAccounts/Арт_Счета/Ext/Predefined.xml',f'''<?xml version="1.0" encoding="UTF-8"?><PredefinedData xmlns="http://v8.1c.ru/8.3/xcf/predef" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:type="ChartOfAccountsPredefinedItems" version="2.18"><Item id="{uid('predefined056-'+case)}"><Name>Арт_Предопределенный056</Name><Code>P056</Code><Description>Предопределенный056</Description><AccountType>Active</AccountType><IsFolder>false</IsFolder></Item></PredefinedData>''')
tests=(ROOT/'tests/completion056/Эксперименты.bsl').read_text(encoding='utf-8-sig')
path=config/'DataProcessors/Арт_Испытания055/Ext/ObjectModule.bsl'
write(path,path.read_text(encoding='utf-8-sig')+'\n'+tests)
path=config/'CommonModules/Арт_Испытания055/Ext/Module.bsl'
text=path.read_text(encoding='utf-8-sig').replace('.Проверить055(','.Проверить056(')
write(path,text)
(out/'experiments056.json').write_text(json.dumps(dict(case=case,coreSha256=hashlib.sha256((ROOT/f'src_next/epf/{NAME}/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig').encode()).hexdigest(),testSha256=hashlib.sha256(tests.encode()).hexdigest(),formsOpened=False),indent=2),encoding='utf-8')
