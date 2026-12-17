"""Own non-window native laboratory; no customer databases or global security changes."""
import sys, hashlib, json, re
from generate_stage52_lab import generate
from generate_next import ROOT, NAME, write, document, uid

case = sys.argv[1]
config = ROOT / f'build/stages055-{case}'
out = ROOT / f'evidence/stages055-{case}'
out.mkdir(parents=True, exist_ok=False)
generate(config)
monthly='Арт_Месячный055'
monthly_xml=(config/'InformationRegisters/Арт_Значения.xml').read_text(encoding='utf-8-sig').replace('Арт_Значения',monthly).replace('<InformationRegisterPeriodicity>Nonperiodical</InformationRegisterPeriodicity>','<InformationRegisterPeriodicity>Month</InformationRegisterPeriodicity>')
monthly_xml=re.sub(r'[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}',lambda m:uid('monthly055'+m[0]),monthly_xml)
write(config/f'InformationRegisters/{monthly}.xml',monthly_xml)
refkey='Арт_СсылочныйКлюч055'
refkey_xml=(config/'InformationRegisters/Арт_Значения.xml').read_text(encoding='utf-8-sig').replace('Арт_Значения',refkey)
refkey_xml=re.sub(r'[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}',lambda m:uid('refkey055'+m[0]),refkey_xml)
refkey_xml=re.sub(r'(<Dimension.*?<Name>Ключ</Name>.*?<Type>).*?(</Type>)',r'\1<v8:Type>cfg:CatalogRef.Арт_ЛицаЭтап4</v8:Type>\2',refkey_xml,count=1,flags=re.S)
write(config/f'InformationRegisters/{refkey}.xml',refkey_xml)
if 'compound' in case:
    text=(config/'AccumulationRegisters/Арт_Движения.xml').read_text(encoding='utf-8-sig').replace('Арт_Движения','Арт_Составной055').replace('<RegisterType>Turnovers</RegisterType>','<RegisterType>Balance</RegisterType>')
    text=re.sub(r'[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}',lambda m:uid('compound055'+m[0]),text)
    dimension=f'<Dimension uuid="{uid("compounddimension055")}"><Properties><Name>Аналитика055</Name><Type><v8:Type>cfg:CatalogRef.Арт_ЛицаЭтап4</v8:Type><v8:Type>cfg:CatalogRef.Арт_ОрганизацииЭтап4</v8:Type></Type></Properties></Dimension>'
    if 'simpledim' in case:
        dimension=dimension.replace('<v8:Type>cfg:CatalogRef.Арт_ОрганизацииЭтап4</v8:Type>','')
    if 'refresource' in case:
        dimension+=f'<Resource uuid="{uid("refresource055")}"><Properties><Name>СсылочныйРесурс055</Name><Type><v8:Type>cfg:CatalogRef.Арт_ЛицаЭтап4</v8:Type></Type></Properties></Resource>'
    if 'refattribute' in case:
        dimension+=f'<Attribute uuid="{uid("refattribute055")}"><Properties><Name>СсылочныйРеквизит055</Name><Type><v8:Type>cfg:CatalogRef.Арт_ЛицаЭтап4</v8:Type></Type></Properties></Attribute>'
    if 'turnover' in case:
        text=text.replace('<RegisterType>Balance</RegisterType>','<RegisterType>Turnovers</RegisterType>')
    write(config/'AccumulationRegisters/Арт_Составной055.xml',text.replace('</ChildObjects></AccumulationRegister>',dimension+'</ChildObjects></AccumulationRegister>'))
path = config / 'ChartsOfAccounts/Арт_Счета.xml'
text = path.read_text(encoding='utf-8-sig').replace('<CodeLength>10</CodeLength>', '<CodeLength>10</CodeLength><ExtDimensionTypes>ChartOfCharacteristicTypes.Арт_Свойства</ExtDimensionTypes><MaxExtDimensionCount>3</MaxExtDimensionCount>')
write(path, text)
if 'flags' in case:
    flags = ''.join(f'<AccountingFlag uuid="{uid(n)}"><Properties><Name>{n}</Name></Properties></AccountingFlag>' for n in ('Арт_Количественный055','Арт_Валютный055'))
    write(path,text.replace('</ChildObjects></ChartOfAccounts>',flags+'</ChildObjects></ChartOfAccounts>'))
path = config / 'Catalogs/Арт_ЛицаЭтап4.xml'
text = path.read_text(encoding='utf-8-sig')
attrs = f'''<Attribute uuid="{uid('property055')}"><Properties><Name>Свойство055</Name><Type><v8:Type>cfg:ChartOfCharacteristicTypesRef.Арт_Свойства</v8:Type></Type></Properties></Attribute><Attribute uuid="{uid('value055')}"><Properties><Name>Значение055</Name><Type><v8:Type>cfg:Characteristic.Арт_Свойства</v8:Type></Type><LinkByType><v8:DataPath>Свойство055</v8:DataPath><v8:LinkItem>0</v8:LinkItem></LinkByType></Properties></Attribute>'''
attrs = attrs.replace('<v8:DataPath>Свойство055</v8:DataPath><v8:LinkItem>0</v8:LinkItem>', '<xr:DataPath>Catalog.Арт_ЛицаЭтап4.Attribute.Свойство055</xr:DataPath><xr:LinkItem>0</xr:LinkItem>')
write(path, text.replace('</ChildObjects></Catalog>', attrs+'</ChildObjects></Catalog>'))
path = config / 'ChartsOfCharacteristicTypes/Арт_Свойства.xml'
text = path.read_text(encoding='utf-8-sig').replace('<v8:Type>xs:string</v8:Type>', '<v8:Type>xs:string</v8:Type><v8:Type>xs:decimal</v8:Type><v8:Type>cfg:CatalogRef.Арт_ЛицаЭтап4</v8:Type>')
text = text.replace('<v8:StringQualifiers>', '<v8:NumberQualifiers><v8:Digits>15</v8:Digits><v8:FractionDigits>2</v8:FractionDigits><v8:AllowedSign>Any</v8:AllowedSign></v8:NumberQualifiers><v8:StringQualifiers>')
write(path, text)
registers = []
for correspondence, name in [(True, 'Арт_Проводки055'), (False, 'Арт_Записи055')]:
    internal = ''.join(f'<xr:GeneratedType name="AccountingRegister{k}.{name}" category="{k}"><xr:TypeId>{uid(name+k)}</xr:TypeId><xr:ValueId>{uid(name+k+"v")}</xr:ValueId></xr:GeneratedType>' for k in ('Record','ExtDimensions','RecordSet','RecordKey','Selection','List','Manager'))
    write(config / f'AccountingRegisters/{name}.xml', document(f'''<AccountingRegister uuid="{uid(name)}"><InternalInfo>{internal}</InternalInfo><Properties><Name>{name}</Name><ChartOfAccounts>ChartOfAccounts.Арт_Счета</ChartOfAccounts><Correspondence>{str(correspondence).lower()}</Correspondence></Properties><ChildObjects><Resource uuid="{uid(name+'sum')}"><Properties><Name>Сумма</Name><Type><v8:Type>xs:decimal</v8:Type><v8:NumberQualifiers><v8:Digits>15</v8:Digits><v8:FractionDigits>2</v8:FractionDigits><v8:AllowedSign>Any</v8:AllowedSign></v8:NumberQualifiers></Type><Balance>true</Balance></Properties></Resource></ChildObjects></AccountingRegister>'''))
    registers.append(name)
    register_path = config / f'AccountingRegisters/{name}.xml'
    write(register_path, register_path.read_text(encoding='utf-8-sig').replace('<MetaDataObject ', '<MetaDataObject xmlns:xs="http://www.w3.org/2001/XMLSchema" '))
    if 'flags' in case:
        additions=''
        for field, flag, digits, scale in [('Количество','Арт_Количественный055',12,3),('ВалютнаяСумма','Арт_Валютный055',15,2)]:
            additions+=f'<Resource uuid="{uid(name+field)}"><Properties><Name>{field}</Name><Type><v8:Type>xs:decimal</v8:Type><v8:NumberQualifiers><v8:Digits>{digits}</v8:Digits><v8:FractionDigits>{scale}</v8:FractionDigits><v8:AllowedSign>Any</v8:AllowedSign></v8:NumberQualifiers></Type><Balance>false</Balance><AccountingFlag>ChartOfAccounts.Арт_Счета.AccountingFlag.{flag}</AccountingFlag></Properties></Resource>'
        additions+=f'<Dimension uuid="{uid(name+"currency")}"><Properties><Name>Валюта</Name><Type><v8:Type>cfg:CatalogRef.Арт_ОрганизацииЭтап4</v8:Type></Type><Balance>false</Balance><AccountingFlag>ChartOfAccounts.Арт_Счета.AccountingFlag.Арт_Валютный055</AccountingFlag><FillChecking>ShowError</FillChecking></Properties></Dimension>'
        text=register_path.read_text(encoding='utf-8-sig').replace('<MetaDataObject ', '<MetaDataObject xmlns:cfg="http://v8.1c.ru/8.1/data/enterprise/current-config" ')
        write(register_path,text.replace('</ChildObjects></AccountingRegister>',additions+'</ChildObjects></AccountingRegister>'))
path = config / 'Documents/Арт_Регистратор.xml'
text = path.read_text(encoding='utf-8-sig').replace('</RegisterRecords>', ''.join(f'<xr:Item xsi:type="xr:MDObjectRef">AccountingRegister.{name}</xr:Item>' for name in registers)+'</RegisterRecords>')
write(path, text)
if 'compound' in case:
    write(path,text.replace('</RegisterRecords>','<xr:Item xsi:type="xr:MDObjectRef">AccumulationRegister.Арт_Составной055</xr:Item></RegisterRecords>'))
name = 'Арт_Испытания055'
core = (ROOT / f'src_next/epf/{NAME}/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
tests = (ROOT / 'tests/stages055/Проверки.bsl').read_text(encoding='utf-8-sig')
internal = ''.join(f'<xr:GeneratedType name="DataProcessor{k}.{name}" category="{k}"><xr:TypeId>{uid(name+k)}</xr:TypeId><xr:ValueId>{uid(name+k+"v")}</xr:ValueId></xr:GeneratedType>' for k in ('Object','Manager'))
write(config / f'DataProcessors/{name}.xml', document(f'<DataProcessor uuid="{uid(name)}"><InternalInfo>{internal}</InternalInfo><Properties><Name>{name}</Name></Properties><ChildObjects/></DataProcessor>'))
write(config / f'DataProcessors/{name}/Ext/ObjectModule.bsl', core+'\n'+tests)
write(config / f'CommonModules/{name}.xml', document(f'<CommonModule uuid="{uid(name+"driver")}"><Properties><Name>{name}</Name><Global>false</Global><ClientManagedApplication>false</ClientManagedApplication><Server>true</Server><ExternalConnection>false</ExternalConnection><ClientOrdinaryApplication>false</ClientOrdinaryApplication><ServerCall>true</ServerCall><Privileged>false</Privileged><ReturnValuesReuse>DontUse</ReturnValuesReuse></Properties></CommonModule>'))
test_entry='ПроверитьСоставнойРН055' if 'compound' in case else 'Проверить055'
write(config / f'CommonModules/{name}/Ext/Module.bsl', f'''Процедура Прогнать() Экспорт
 Журнал = Новый ЗаписьТекста("{out.as_posix()}/runtime.txt", КодировкаТекста.UTF8);
 Попытка Обработки.{name}.Создать().{test_entry}(Журнал, "{out.as_posix()}");
 Журнал.ЗаписатьСтроку("END|PASS|stages055");
 Исключение Журнал.ЗаписатьСтроку("END|FAIL|" + ПодробноеПредставлениеОшибки(ИнформацияОбОшибке())); КонецПопытки;
 Журнал.Закрыть();
КонецПроцедуры''')
path = config / 'Configuration.xml'
text = path.read_text(encoding='utf-8-sig').replace('<ChildObjects>', f'<ChildObjects><InformationRegister>{monthly}</InformationRegister><InformationRegister>{refkey}</InformationRegister>'+''.join(f'<AccountingRegister>{n}</AccountingRegister>' for n in registers)+f'<DataProcessor>{name}</DataProcessor><CommonModule>{name}</CommonModule>',1)
if 'compound' in case:
    text=text.replace('<ChildObjects>','<ChildObjects><AccumulationRegister>Арт_Составной055</AccumulationRegister>',1)
write(path, text)
write(config / 'Ext/ManagedApplicationModule.bsl', f'Процедура ПередНачаломРаботыСистемы(Отказ)\n {name}.Прогнать(); Отказ = Истина;\nКонецПроцедуры')
(out / 'identity.json').write_text(json.dumps(dict(coreSha256=hashlib.sha256(core.encode('utf-8')).hexdigest(), formsOpened=False),indent=2),encoding='utf-8')
print(config)
