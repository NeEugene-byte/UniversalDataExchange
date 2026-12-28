"""Next contracts are authored separately; historical v1 artifacts stay unchanged."""
import copy
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def generate():
    schema = json.loads((ROOT / 'schemas/contracts.schema.json').read_text(encoding='utf-8-sig'))
    schema = copy.deepcopy(schema)
    schema['$id'] = 'urn:ude-next:contracts:development'
    schema['$defs']['rules']['properties']['revision']['minimum'] = 0
    schema['$defs']['manifest']['properties']['rulesRevision']['minimum'] = 0
    definitions = schema['$defs']
    definitions['fieldDescription']['properties']['typeLink'] = {'type':'object', 'properties': {
        'path': {'type':'string'}, 'item': {'type':'integer', 'minimum':0, 'maximum':2147483647}},
        'required':['path','item'], 'additionalProperties':False}
    definitions['mappingEntry']['properties']['accountingApproval'] = {'type': 'string', 'pattern': '^([0-9a-f]{64})?$'}
    definitions['typeName']['pattern'] = definitions['typeName']['pattern'].replace('SystemEnum\\.ВидДвиженияНакопления', 'SystemEnum\\.(ВидДвиженияНакопления|ВидСчета|ВидДвиженияБухгалтерии)')
    definitions['value']['oneOf'].append({'type': 'object', 'properties': {
        'kind': {'const': 'SystemEnum'}, 'type': {'const': 'SystemEnum.ВидДвиженияБухгалтерии'},
        'name': {'enum': ['debit', 'credit']}},
        'required': ['kind', 'type', 'name'], 'additionalProperties': False})
    definitions['value']['oneOf'].append({'type': 'object', 'properties': {
        'kind': {'const': 'SystemEnum'}, 'type': {'const': 'SystemEnum.ВидСчета'},
        'name': {'enum': ['active', 'passive', 'activePassive']}},
        'required': ['kind', 'type', 'name'], 'additionalProperties': False})
    definitions['parameterType'] = copy.deepcopy(definitions['typeDescription'])
    definitions['parameterType']['properties']['types']['minItems'] = 1
    definitions['parameterType']['properties']['types']['maxItems'] = 1
    definitions['typeName']['pattern'] = definitions['typeName']['pattern'].replace('ПланСчетов', 'ПланВидовРасчета\\.[^.]+|ПланСчетов')
    definitions['metadataObject']['properties']['kind']['enum'].append('CalculationPlan')
    for collection in ('independentRecords', 'constants'):
        record = definitions['data']['properties'][collection]['items']
        record['properties']['ruleId'] = {'type':'string','pattern':'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'}
        record['properties']['destinationType'] = copy.deepcopy(record['properties']['type'])
    definitions['fieldRule']['properties']['referenceRuleId'] = {'type':'string','pattern':'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'}
    for binding in definitions['binding']['oneOf']:
        if 'commonName' not in binding.get('properties', {}):
            binding['properties']['type'] = {'$ref': '#/$defs/parameterType'}
    definitions['rules']['properties']['formatVersion']['const'] = 2
    definitions['rules']['properties']['objectIdentityVersion'] = {'const': 2}
    definitions['fieldRule']['properties'].pop('codeNumberPolicy')
    rule = definitions['objectRule']
    for prop in ['uuidMatch', 'allowDeletionMarkChange', 'allowExchangeLoading']:
        rule['properties'].pop(prop)
        if prop in rule['required']:
            rule['required'].remove(prop)
    rule['properties']['useExchangeLoading'] = {'type': 'boolean'}
    rule['properties']['accountingFlagRoles'] = {'type': 'object', 'additionalProperties': {'enum': ['quantity', 'currency']}}
    rule['properties']['selection']['enum'] = ['explicit', 'fullDependency']
    rule['properties']['identity']['oneOf'][2]['properties'].pop('columns')
    rule['properties']['identity']['oneOf'][2]['required'].remove('columns')
    rule['properties']['identity']['oneOf'].append({'type': 'object', 'properties': {'kind': {'const': 'naturalKey'}}, 'required': ['kind'], 'additionalProperties': False})
    parameter = definitions['commonParameter']
    parameter['properties']['type'] = {'$ref': '#/$defs/parameterType'}
    for prop in ['mode', 'confidential']:
        parameter['properties'].pop(prop, None)
        if prop in parameter['required']:
            parameter['required'].remove(prop)
    parameter['properties']['description'] = {'type': 'string', 'maxLength': 1000000}
    definitions['referenceIdentity']['oneOf'] = definitions['referenceIdentity']['oneOf'][:1]
    definitions['value']['oneOf'] = [variant for variant in definitions['value']['oneOf'] if 'typedKey' not in variant.get('properties', {})]
    for variant in definitions['referenceIdentity']['oneOf'] + definitions['value']['oneOf']:
        props = variant.get('properties', {})
        if 'uuid' in props or props.get('kind', {}).get('const') == 'EmptyRef':
            props['destinationType'] = copy.deepcopy(props['type'])
    filter_schema = definitions['filter']
    filter_schema['properties']['commonName'] = {'type': 'string', 'minLength': 1, 'maxLength': 250}
    filter_schema['properties']['values']['minItems'] = 0
    filter_schema['required'].remove('values')
    mapping = definitions['dataset']['properties']['referenceMappings']['additionalProperties']
    mapping['properties'].pop('columns')
    mapping['properties']['column'] = {'type': 'string', 'minLength': 1, 'maxLength': 250}
    mapping['required'] = ['ruleId', 'column']
    header = copy.deepcopy(definitions['dataset'])
    header['properties']['role'] = {'const': 'header'}
    header['properties'].pop('identityColumns')
    other_dataset = copy.deepcopy(definitions['dataset'])
    other_dataset['properties']['role']['enum'].remove('header')
    # Additive v2 editor metadata; no preview rows or native source values.
    for dataset_schema in (header, other_dataset):
        dataset_schema['properties']['sourceName'] = {'type':'string','minLength':1,'maxLength':250}
        dataset_schema['properties']['fields'] = {'type':'array','items':{'$ref':'#/$defs/fieldRule'},'maxItems':10000}
        dataset_schema['properties']['resultDescription'] = {
            'type':'object', 'properties': {
                'signature':{'type':'string','pattern':'^[a-f0-9]{64}$'},
                'columns':{'type':'array','maxItems':10000,'items':{
                    'type':'object','properties':{'name':{'type':'string','minLength':1,'maxLength':250},'type':{'$ref':'#/$defs/typeDescription'}},
                    'required':['name','type'],'additionalProperties':False}}},
            'required':['signature','columns'],'additionalProperties':False}
    definitions['dataset'] = {'oneOf': [header, other_dataset]}
    definitions['manifest']['properties']['formatVersion']['const'] = 2
    schema['$id'] = 'urn:ude-next:contracts:v2'
    out = ROOT / 'src_next/schemas'
    out.mkdir(exist_ok=True)
    (out / 'contracts.schema.json').write_text(json.dumps(schema, ensure_ascii=False, indent=2), encoding='utf-8')
    for kind in ['profile', 'rules', 'mappings', 'metadata', 'references', 'data', 'manifest', 'value']:
        wrapper = {'$schema': schema['$schema'], '$defs': schema['$defs'], '$ref': '#/$defs/' + kind}
        (out / (kind + '.schema.json')).write_text(json.dumps(wrapper, ensure_ascii=False, indent=2), encoding='utf-8')
    return schema


if __name__ == '__main__':
    generate()
