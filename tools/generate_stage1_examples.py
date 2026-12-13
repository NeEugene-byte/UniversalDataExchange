import copy
import hashlib
import io
import json
import random
import struct
import zlib
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'tests/stage1/examples';OUT.mkdir(parents=True,exist_ok=True)
SOURCE='22222222-2222-4222-8222-222222222222';TARGET='33333333-3333-4333-8333-333333333333'
RULES='44444444-4444-4444-8444-444444444444';RULE='55555555-5555-4555-8555-555555555555'
def js(data):return json.dumps(data,ensure_ascii=False,separators=(',',':')).encode('utf-8')
def xml(node):return ET.tostring(node,encoding='utf-8',xml_declaration=True)
def value(kind,**extra):return {'kind':kind,**extra}
def desc(*types):return {'types':list(types),'number':{'digits':15,'scale':2,'sign':'any'},'string':{'length':100,'lengthKind':'variable'},'date':{'part':'dateTime'},'binary':{'length':0,'lengthKind':'variable'}}
def envelope(tag,data):
    root=ET.Element(tag,formatVersion='1');ET.SubElement(root,'Definition').text=js(data).decode('utf-8');return xml(root)
rules={'formatVersion':1,'rulesId':RULES,'revision':1,'sourceParticipantId':SOURCE,'targetParticipantId':TARGET,'commonParameters':[],
       'objects':[{'ruleId':RULE,'sourceType':'Справочник.Арт_Узлы','targetType':'Справочник.Арт_Узлы','identity':{'kind':'sourceReference'},'selection':'explicit',
       'writeMode':'createOrUpdate','uuidMatch':False,'preserveSourceUuid':False,'fields':[{'source':'Наименование','target':'Наименование','export':True,'write':True}],
       'matchKeys':[['Наименование']],'datasets':[{'role':'header','name':'header','provider':'query','queryText':'ВЫБРАТЬ 1 КАК ТолькоТекстНеИсполнять','resultIndex':0,'completeness':'complete'}]}]}
metadata={'formatVersion':1,'participantId':SOURCE,'configuration':{'name':'СинтетическаяМодель','version':'1','platform':'8.3.27.2490'},'objects':[]}
def meta(kind,name,fields=None,special=None):return {'kind':kind,'name':name,'fields':fields or [],'tableParts':[],'ownerTypes':[],'hierarchy':'none','predefined':[],
    'recorders':[],'keyFields':[],'specialProperties':special or {},'contractOrigin':'manualTarget'}
metadata['objects'].append(meta('Catalog','Справочник.Арт_Узлы',[{'name':'Наименование','type':desc('String'),'standard':True,'readOnly':False,'required':False}]))
metadata['objects'].append(meta('CharacteristicPlan','ПланВидовХарактеристик.Арт_Свойства',special={'valueType':value('TypeDescription',description=desc('String','Number'))}))
metadata['objects'].append(meta('AccountPlan','ПланСчетов.Арт_Счета',special={'offBalance':value('Boolean',value=False)}))
metadata['objects'].append(meta('AccountingRegister','РегистрБухгалтерии.Учебный',special={'correspondence':value('Boolean',value=True),'accountPlan':value('Type',name='ПланСчетов.Арт_Счета')}))
references={'formatVersion':1,'entries':[]}
root=ET.Element('Data',formatVersion='1');objects=ET.SubElement(root,'Objects')
obj=ET.SubElement(objects,'Object',type='Справочник.Арт_Узлы',ruleId=RULE)
ET.SubElement(ET.SubElement(obj,'Identity'),'Ref',type='Справочник.Арт_Узлы',uuid='77777777-7777-4777-8777-777777777777')
fields=ET.SubElement(obj,'Fields')
ET.SubElement(ET.SubElement(fields,'Field',name='Наименование'),'String').text='Синтетический элемент <&>'
ET.SubElement(ET.SubElement(fields,'Field',name='НеПередано'),'Undefined')
ET.SubElement(ET.SubElement(fields,'Field',name='ПустаяСтрока'),'String').text=''
ET.SubElement(ET.SubElement(fields,'Field',name='ТочноеЧисло'),'Number').text='123456789012345678901234567890123456789'
parts=ET.SubElement(obj,'TableParts');part=ET.SubElement(parts,'TablePart',name='ЯвноПустая',complete='true');ET.SubElement(part,'Rows')
ET.SubElement(obj,'RegisterSetIds')
sets=ET.SubElement(root,'RegisterSets');reg=ET.SubElement(sets,'RegisterSet',id='set-1',type='РегистрНакопления.Арт_Движения',complete='true')
ET.SubElement(ET.SubElement(reg,'Owner'),'Ref',type='Документ.Арт_Регистратор',uuid='88888888-8888-4888-8888-888888888888');ET.SubElement(reg,'Rows')
independent=ET.SubElement(root,'IndependentRecords');record=ET.SubElement(independent,'Record',type='РегистрСведений.Арт_Значения')
ET.SubElement(ET.SubElement(ET.SubElement(record,'Key'),'Field',name='Ключ'),'String').text='synthetic-key'
ET.SubElement(ET.SubElement(ET.SubElement(record,'Fields'),'Field',name='Значение'),'Number').text='1.25'
constants=ET.SubElement(root,'Constants');ET.SubElement(ET.SubElement(constants,'Constant',type='Константа.Учебная'),'Null')
base={'Rules.json':js(rules),'Metadata.xml':envelope('Metadata',metadata),'References.xml':envelope('References',references),'Data/part-000001.xml':xml(root)}
def manifest(files):
    node=ET.Element('Manifest',formatVersion='1',packageId='66666666-6666-4666-8666-666666666666',sourceParticipantId=SOURCE,targetParticipantId=TARGET,
        createdAt='2026-12-13T00:00:00Z',rulesId=RULES,rulesRevision='1')
    ET.SubElement(node,'Configuration',**metadata['configuration']);items=ET.SubElement(node,'Files')
    counts={'Rules.json':1,'Metadata.xml':4,'References.xml':0,'Data/part-000001.xml':4}
    for name,data in files.items():ET.SubElement(items,'File',name=name,size=str(len(data)),records=str(counts[name]),sha256=hashlib.sha256(data).hexdigest())
    return xml(node)
def full(files):return {'Manifest.xml':manifest(files),**files}
def zip_bytes(files,method=zipfile.ZIP_DEFLATED,attributes=None):
    output=io.BytesIO()
    with zipfile.ZipFile(output,'w',compression=method) as archive:
        for name,data in files.items():
            item=zipfile.ZipInfo(name,(2026,12,13,0,0,0));item.compress_type=method
            if attributes and name in attributes:item.create_system=3;item.external_attr=attributes[name]
            archive.writestr(item,data)
    return output.getvalue()
expected={}
def save(name,data,result):
    (OUT/name).write_bytes(data);expected[name]={'result':result,'sha256':hashlib.sha256(data).hexdigest()}
save('valid.exchange.zip',zip_bytes(full(base)),'accept')
save('valid-stored.exchange.zip',zip_bytes(full(base),zipfile.ZIP_STORED),'accept')
save('sample.rules.json',base['Rules.json'],'rules')
save('sample.metadata.json',js(metadata),'metadata')
save('source.profile.json',js({'formatVersion':1,'participantId':SOURCE,'name':'Учебный источник'}),'profile')
save('target.profile.json',js({'formatVersion':1,'participantId':TARGET,'name':'Учебный приёмник'}),'profile')
changed=dict(base);changed['Metadata.xml']=base['Metadata.xml']+b'\n'
save('wrong-hash.exchange.zip',zip_bytes({'Manifest.xml':manifest(base),**changed}),'reject')
changed=dict(base);changed['Metadata.xml']=b'<!DOCTYPE Metadata [<!ENTITY x SYSTEM "file:///never-read">]><Metadata>&x;</Metadata>'
save('dtd.exchange.zip',zip_bytes(full(changed)),'reject')
wrong=full(base);wrong['Manifest.xml']=wrong['Manifest.xml'].replace(b'formatVersion="1"',b'formatVersion="2"',1)
save('wrong-version.exchange.zip',zip_bytes(wrong),'reject')
wrong=full(base);wrong['../outside.txt']=b'synthetic'
save('path.exchange.zip',zip_bytes(wrong),'reject')
save('symlink.exchange.zip',zip_bytes(full(base),attributes={'Metadata.xml':0o120777<<16}),'reject')
raw=bytearray(zip_bytes(full(base)))
central=raw.index(b'PK\x01\x02')
local=raw.index(b'PK\x03\x04')
raw[local+30]=ord('X')
save('header-name.exchange.zip',bytes(raw),'reject')
raw=bytearray(zip_bytes(full(base)))
position=0
while True:
    position=raw.find(b'PK\x01\x02',position)
    if position<0:break
    name_size=struct.unpack_from('<H',raw,position+28)[0]
    if raw[position+46:position+46+name_size]==b'Data/part-000001.xml':
        offset=struct.unpack_from('<I',raw,position+42)[0]
        struct.pack_into('<I',raw,position+24,1);struct.pack_into('<I',raw,offset+22,1);break
    position+=4
save('false-inflated-size.exchange.zip',bytes(raw),'reject')
save('corrupt.exchange.zip',b'PK\x03\x04broken','reject')
wrong=full(base);wrong['Manifest.xml']=wrong['Manifest.xml'].replace(SOURCE.encode(),TARGET.encode(),1)
save('foreign-pair.exchange.zip',zip_bytes(wrong),'reject')
wrong=full(base);wrong['Manifest.xml']=wrong['Manifest.xml'].replace(b'records="4"',b'records="5"',1)
save('wrong-count.exchange.zip',zip_bytes(wrong),'reject')
changed=dict(base);duplicate=copy.deepcopy(metadata);duplicate['objects'].append(copy.deepcopy(duplicate['objects'][0]))
changed['Metadata.xml']=envelope('Metadata',duplicate)
save('duplicate-metadata.exchange.zip',zip_bytes(full(changed)),'reject')
changed=dict(base);changed['Rules.json']=base['Rules.json']+b'\xff'
save('invalid-utf8.exchange.zip',zip_bytes(full(changed)),'reject')
output=io.BytesIO()
with zipfile.ZipFile(output,'w') as archive:
    for name,data in full(base).items():archive.writestr(name,data)
    archive.writestr('Rules.json',base['Rules.json'])
save('duplicate-name.exchange.zip',output.getvalue(),'reject')
raw=bytearray(zip_bytes(full(base)));position=raw.index(b'PK\x01\x02')
struct.pack_into('<H',raw,position+8,64)
save('unknown-flags.exchange.zip',bytes(raw),'reject')
raw=bytearray(zip_bytes(full(base)));position=raw.index(b'PK\x01\x02')
struct.pack_into('<I',raw,position+24,0x7fffffff)
save('oversize.exchange.zip',bytes(raw),'reject')
raw=bytearray(zip_bytes(full(base)));position=0
while True:
    position=raw.find(b'PK\x01\x02',position)
    if position<0:raise AssertionError('missing Data')
    name_size=struct.unpack_from('<H',raw,position+28)[0]
    if raw[position+46:position+46+name_size]==b'Data/part-000001.xml':
        offset=struct.unpack_from('<I',raw,position+42)[0]
        length,extra=struct.unpack_from('<HH',raw,offset+26)
        raw[offset+30+length+extra]=7 # BFINAL=1, reserved BTYPE=3
        break
    position+=4
save('invalid-deflate.exchange.zip',bytes(raw),'reject')
save('sample.mappings.json',js({'formatVersion':1,'revision':1,'sourceParticipantId':SOURCE,'targetParticipantId':TARGET,'entries':[]}), 'mappings')

# Physical accounting contracts only; no application API or business writes.
def subconto(parent):
    pair=ET.SubElement(parent,'Subconto')
    ET.SubElement(ET.SubElement(pair,'Kind'),'Ref',type='ПланВидовХарактеристик.Арт_Свойства',uuid='99999999-9999-4999-8999-999999999999')
    ET.SubElement(ET.SubElement(pair,'Value'),'String').text='Синтетическая аналитика'
for mode in ['correspondent','single']:
    accounting=copy.deepcopy(root)
    register=accounting.find('RegisterSets/RegisterSet')
    register.set('type','РегистрБухгалтерии.Учебный')
    row=ET.SubElement(register.find('Rows'),'Row');ET.SubElement(row,'Fields')
    analytics=ET.SubElement(row,'Analytics',mode=mode)
    for side in (['Debit','Credit'] if mode=='correspondent' else ['Single']):subconto(ET.SubElement(analytics,side))
    changed=dict(base);changed['Data/part-000001.xml']=xml(accounting)
    save('accounting-'+mode+'.exchange.zip',zip_bytes(full(changed)),'accept')
accounting=copy.deepcopy(root)
account=accounting.find('Objects/Object');account.set('type','ПланСчетов.Арт_Счета')
account.find('Identity/Ref').set('type','ПланСчетов.Арт_Счета')
special=ET.SubElement(account,'SpecialProperties')
ET.SubElement(ET.SubElement(special,'Field',name='Забалансовый'),'Boolean').text='false'
kind=ET.SubElement(ET.SubElement(account,'SubcontoKinds'),'Subconto')
ET.SubElement(ET.SubElement(kind,'Kind'),'Ref',type='ПланВидовХарактеристик.Арт_Свойства',uuid='99999999-9999-4999-8999-999999999999')
properties=ET.SubElement(kind,'Properties')
ET.SubElement(ET.SubElement(properties,'Field',name='Количественный'),'Boolean').text='true'
save('sample.account.data.xml',xml(accounting),'data-xml')

# Differential DEFLATE fixtures: ordinary ZIP headers, independent zlib encoder.
def custom_zip(payload,strategy,level):
    files={'Manifest.xml':b'<x/>','Metadata.xml':b'<x/>','Rules.json':b'{}','References.xml':b'<x/>','Data/part-000001.xml':payload}
    local=bytearray();central=bytearray()
    for name,data in files.items():
        encoder=zlib.compressobj(level,zlib.DEFLATED,-15,8,strategy);compressed=encoder.compress(data)+encoder.flush()
        encoded=name.encode('ascii');crc=zlib.crc32(data)&0xffffffff;offset=len(local)
        local+=struct.pack('<IHHHHHIIIHH',0x04034b50,20,0,8,0,0,crc,len(compressed),len(data),len(encoded),0)+encoded+compressed
        central+=struct.pack('<IHHHHHHIIIHHHHHII',0x02014b50,20,20,0,8,0,0,crc,len(compressed),len(data),len(encoded),0,0,0,0,0,offset)+encoded
    result=bytes(local+central+struct.pack('<IHHHHIIH',0x06054b50,0,0,len(files),len(files),len(central),len(local),0))
    with zipfile.ZipFile(io.BytesIO(result)) as verification:
        assert verification.read('Data/part-000001.xml')==payload
    return result
rng=random.Random(20261213)
strategies=[zlib.Z_DEFAULT_STRATEGY,zlib.Z_FIXED,zlib.Z_HUFFMAN_ONLY]
for index in range(24):
    payload=bytes(rng.randrange(16 if index%2 else 256) for _ in range(50+index*110))
    save(f'deflate-{index:02}.zip',custom_zip(payload,strategies[index%3],0 if index%4==0 else 6),'preflight-accept')
save('deflate-repeat.zip',custom_zip(b'abcde'*4000,zlib.Z_DEFAULT_STRATEGY,6),'preflight-accept')
(OUT/'expected.json').write_text(json.dumps(expected,ensure_ascii=False,indent=2),encoding='utf-8')
try:
    import jsonschema
except ImportError:
    print('External Python jsonschema check skipped: module unavailable; 1C contract checks run separately')
else:
    definitions=json.loads((ROOT/'schemas/contracts.schema.json').read_text(encoding='utf-8'))['$defs']
    for kind,data in [('rules',rules),('metadata',metadata),('references',references)]:
        jsonschema.Draft202012Validator({'$defs':definitions,'$ref':'#/$defs/'+kind}).validate(data)
    print('Python schema validation: PASS')
print(f'{len(expected)} synthetic example files generated')
