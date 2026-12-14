"""Own version-1 physical contracts; no reference code is copied."""
import json
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'schemas'
OUT.mkdir(exist_ok=True)
def ref(name): return {'$ref':'#/$defs/'+name}
def array(item, **extra): return {'type':'array','items':item, **extra}
def obj(properties, required=None, extra=False):
    return {'type':'object','properties':properties,'required':list(properties) if required is None else required,'additionalProperties':extra}
string = {'type':'string','maxLength':1000000}
name = {'type':'string','minLength':1,'maxLength':250}
uuid = {'type':'string','pattern':'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'}
integer = {'type':'integer','minimum':0,'maximum':2147483647}
boolean = {'type':'boolean'}
def enum(*values): return {'type':'string','enum':list(values)}
def tagged(kind, properties=None): return obj({'kind':{'const':kind}, **(properties or {})})
d = {}
d['typeName'] = {'type':'string','minLength':1,'maxLength':250,'pattern':r'^(String|Number|Boolean|Date|Undefined|Null|UUID|Binary|Type|TypeDescription|SystemEnum\.ВидДвиженияНакопления|Справочник\.[^.]+|Документ\.[^.]+|ПланВидовХарактеристик\.[^.]+|ПланСчетов\.[^.]+|Перечисление\.[^.]+)$'}
d['typeDescription'] = obj({
    'types':array(ref('typeName')),
    'number':obj({'digits':{'type':'integer','minimum':0,'maximum':38},'scale':{'type':'integer','minimum':0,'maximum':38},'sign':enum('any','nonnegative')}),
    'string':obj({'length':integer,'lengthKind':enum('variable','fixed')}),
    'date':obj({'part':enum('dateTime','date','time')}),
    'binary':obj({'length':integer,'lengthKind':enum('variable','fixed')})})
d['referenceIdentity'] = {'oneOf':[
    obj({'type':name,'uuid':uuid,'predefinedName':name},['type','uuid']),
    obj({'type':name,'ruleId':uuid,'typedKey':array(ref('value'),minItems=1)})]}
d['value'] = {'oneOf':[
    tagged('Undefined'),tagged('Null'),tagged('String',{'value':string}),tagged('Boolean',{'value':boolean}),
    tagged('Number',{'value':{'type':'string','pattern':r'^-?(0|[1-9][0-9]*)(\.[0-9]+)?$','maxLength':1000000}}),
    tagged('Date',{'value':{'type':'string','pattern':r'^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}$'}}),
    tagged('UUID',{'value':uuid}),tagged('SystemEnum',{'type':{'const':'SystemEnum.ВидДвиженияНакопления'},'name':enum('receipt','expense')}),tagged('EmptyRef',{'type':name}),
    obj({'kind':{'const':'Ref'},'type':name,'uuid':uuid,'predefinedName':name},['kind','type','uuid']),
    tagged('Ref',{'type':name,'ruleId':uuid,'typedKey':array(ref('value'),minItems=1)}),
    tagged('Enum',{'type':name,'name':name}),tagged('Type',{'name':ref('typeName')}),
    tagged('TypeDescription',{'description':ref('typeDescription')}),
    tagged('Binary',{'value':{'type':'string','pattern':r'^([A-Za-z0-9+/]{4})*([A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$','maxLength':1400000}})]}
d['profile'] = obj({'formatVersion':{'const':1},'participantId':uuid,'name':{'type':'string','minLength':1,'maxLength':150}})
d['fieldRule'] = obj({'source':name,'target':name,'export':boolean,'search':boolean,'write':boolean,
    'emptyPolicy':enum('keep','clear'),'codeNumberPolicy':enum('preserve','generate')},['source','target','export','write'])
d['binding'] = {'oneOf':[obj({'commonName':name}),obj({'literal':ref('value')}),obj({'literals':array(ref('value'))})]}
d['filter'] = obj({'field':name,'operator':enum('equal','notEqual','in','greater','less','greaterOrEqual','lessOrEqual'),
                   'values':array(ref('value'),minItems=1)})
d['dataset'] = obj({'role':enum('header','tablePart','registerSet','independentRegister','constant'),
    'name':name,'provider':enum('auto','query'),'queryText':string,
    'parameterBindings':{'type':'object','additionalProperties':ref('binding')},
    'resultIndex':integer,'columnMappings':{'type':'object','additionalProperties':name},
    'identityColumns':array(name),'ownerKeyColumns':array(name),'orderColumn':name,
    'completeness':enum('complete','absent','requiresConfirmation'),'filters':array(ref('filter')),
    'objectType':name,'confirmedComplete':boolean,'referenceMappings':{'type':'object','additionalProperties':obj({'ruleId':uuid,'columns':array(name,minItems=1)})}},
    ['role','name','provider','completeness'])
d['objectRule'] = obj({'ruleId':uuid,'sourceType':name,'targetType':name,
    'identity':{'oneOf':[obj({'kind':{'const':'constant'}}),obj({'kind':{'const':'sourceReference'}}),obj({'kind':{'const':'virtual'},'columns':array(name,minItems=1)})]},
    'selection':enum('explicit','matchOnly','fullDependency','savedMapping'),
    'writeMode':enum('createOrUpdate','createOnly','updateOnly','matchOnly','fillEmpty','skip'),
    'uuidMatch':boolean,'preserveSourceUuid':boolean,
    'fields':array(ref('fieldRule')),'matchKeys':array(array(name,minItems=1)),
    'datasets':array(ref('dataset'),minItems=1),
    'tablePartMode':enum('keep','replace'),'allowPartialReplacement':boolean,
    'documentMode':enum('writeOnly','post','readyRecords'),'allowExchangeLoading':boolean,
    'allowDeletionMarkChange':boolean,'allowAccountStructureChange':boolean,
    'codeNumberPolicy':enum('preserve','generate'),'filters':array(ref('filter'))},
    ['ruleId','targetType','identity','selection','writeMode','uuidMatch','preserveSourceUuid','fields','matchKeys','datasets'])
d['commonParameter'] = obj({'name':name,'type':ref('typeDescription'),'mode':enum('fixed','prompt'),
                          'value':ref('value'),'values':array(ref('value')),'confidential':boolean},['name','type','mode'])
d['rules'] = obj({'formatVersion':{'const':1},'rulesId':uuid,'revision':{'type':'integer','minimum':1,'maximum':2147483647},
    'sourceParticipantId':uuid,'targetParticipantId':uuid,'commonParameters':array(ref('commonParameter')),
    'objects':array(ref('objectRule')),
    'metadataMappings':array(obj({'source':name,'target':name})),
    'enumMappings':array(obj({'sourceType':name,'sourceValue':name,'targetType':name,'targetValue':name})),
    'parameterSnapshot':{'type':'object','additionalProperties':{'oneOf':[ref('value'),array(ref('value'))]}},'targetSchema':ref('metadata')},
    ['formatVersion','rulesId','revision','sourceParticipantId','targetParticipantId','commonParameters','objects'])
d['mappingEntry'] = obj({'source':ref('referenceIdentity'),'target':obj({'type':name,'uuid':uuid}),
    'method':enum('manual','savedMapping','predefined','uuid','businessKey','created'),'lastPackageId':uuid})
d['mappings'] = obj({'formatVersion':{'const':1},'revision':{'type':'integer','minimum':1,'maximum':2147483647},
    'sourceParticipantId':uuid,'targetParticipantId':uuid,'entries':array(ref('mappingEntry'))})
d['fieldDescription'] = obj({'name':name,'type':ref('typeDescription'),'standard':boolean,'readOnly':boolean,'required':boolean})
d['metadataObject'] = obj({'kind':enum('Catalog','Document','Constant','Enum','CharacteristicPlan','AccountPlan','InformationRegister','AccumulationRegister','AccountingRegister'),
    'name':name,'fields':array(ref('fieldDescription')),
    'tableParts':array(obj({'name':name,'fields':array(ref('fieldDescription'))})),
    'ownerTypes':array(name),'hierarchy':enum('none','items','groups'),
    'predefined':array(name),'enumValues':array(name),'recorders':array(name),'periodicity':name,'keyFields':array(name),
    'specialProperties':{'type':'object','additionalProperties':ref('value')},
    'contractOrigin':enum('actualSource','importedTarget','manualTarget')},
    ['kind','name','fields','tableParts','ownerTypes','hierarchy','predefined','recorders','keyFields','specialProperties','contractOrigin'])
d['metadata'] = obj({'formatVersion':{'const':1},'participantId':uuid,'configuration':obj({'name':string,'version':string,'platform':name}),
    'objects':array(ref('metadataObject'))})
d['references'] = obj({'formatVersion':{'const':1},'entries':array(obj({'identity':ref('referenceIdentity'),
    'presentation':string,'searchFields':{'type':'object','additionalProperties':ref('value')},'predefinedName':name},['identity','presentation','searchFields']))})
d['tablePart'] = obj({'name':name,'complete':boolean,'rows':array({'type':'object','additionalProperties':ref('value')})})
d['typedFields'] = {'type':'object','additionalProperties':ref('value')}
d['subcontoPair'] = obj({'kind':ref('value'),'value':ref('value')})
d['accountingAnalytics'] = {'oneOf':[
    obj({'mode':{'const':'correspondent'},'debit':array(ref('subcontoPair')),'credit':array(ref('subcontoPair'))}),
    obj({'mode':{'const':'single'},'single':array(ref('subcontoPair'))})]}
d['registerRow'] = obj({'fields':ref('typedFields'),'analytics':ref('accountingAnalytics')},['fields'])
d['dataObject'] = obj({'type':name,'id':ref('referenceIdentity'),'ruleId':uuid,
    'fields':{'type':'object','additionalProperties':ref('value')},'tableParts':array(ref('tablePart')),
    'specialProperties':ref('typedFields'),
    'subcontoKinds':array(obj({'kind':ref('value'),'properties':ref('typedFields')})),
    'registerSetIds':array(name)},['type','id','ruleId','fields','tableParts','registerSetIds'])
d['registerSet'] = obj({'id':name,'type':name,'owner':ref('referenceIdentity'),'complete':boolean,
    'rows':array(ref('registerRow'))})
d['data'] = obj({'formatVersion':{'const':1},'objects':array(ref('dataObject')),'registerSets':array(ref('registerSet')),
    'independentRecords':array(obj({'type':name,'key':{'type':'object','additionalProperties':ref('value')},
        'fields':{'type':'object','additionalProperties':ref('value')}})),
    'constants':array(obj({'type':name,'value':ref('value')}))})
d['manifest'] = obj({'formatVersion':{'const':1},'packageId':uuid,'sourceParticipantId':uuid,'targetParticipantId':uuid,
    'createdAt':{'type':'string','pattern':r'^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(Z|[+-]\d{2}:\d{2})$'},
    'configuration':obj({'name':string,'version':string,'platform':name}),'rulesId':uuid,'rulesRevision':{'type':'integer','minimum':1,'maximum':2147483647},
    'files':array(obj({'name':name,'size':integer,'records':integer,'sha256':{'type':'string','pattern':'^[0-9a-f]{64}$'}}),minItems=4)})
schema = {'$schema':'https://json-schema.org/draft/2020-12/schema','$id':'urn:ude:contracts:v1','$defs':d}
(OUT/'contracts.schema.json').write_text(json.dumps(schema,ensure_ascii=False,indent=2),encoding='utf-8')
for kind in ['profile','rules','mappings','metadata','references','data','manifest','value']:
    wrapper = {'$schema':schema['$schema'],'$defs':d,'$ref':'#/$defs/'+kind}
    (OUT/(kind+'.schema.json')).write_text(json.dumps(wrapper,ensure_ascii=False,indent=2),encoding='utf-8')
print('Version-1 schema artifacts generated')
