"""Independent standard-library validation of Next runtime evidence and package v2."""
import hashlib
import json
import re
import sys
import uuid
import xml.etree.ElementTree as ET
import zipfile
from decimal import Decimal
from pathlib import Path
from verify_next_evidence import diff

ROOT = Path(__file__).resolve().parents[1]
SCHEMA = json.loads((ROOT / 'src_next/schemas/contracts.schema.json').read_text(encoding='utf-8-sig'))


def require(condition, message):
    if not condition:
        raise ValueError(message)


def parse_control_integer(token):
    value = Decimal(token)
    require(value.is_finite() and 0 <= value <= 2147483647 and value == value.to_integral_value(),
            f'invalid JSON control integer: {token}')
    return int(value)


def read_contract_json(payload):
    return json.loads(payload, parse_int=parse_control_integer, parse_float=parse_control_integer,
                      parse_constant=parse_control_integer)


def validate(value, schema, path='$'):
    if '$ref' in schema:
        return validate(value, SCHEMA['$defs'][schema['$ref'].split('/')[-1]], path)
    if 'oneOf' in schema:
        matches = 0
        for variant in schema['oneOf']:
            try:
                validate(value, variant, path)
                matches += 1
            except ValueError:
                pass
        require(matches == 1, f'{path}: oneOf matched {matches}')
    if 'const' in schema:
        require(type(value) is type(schema['const']) and value == schema['const'], f'{path}: const')
    if 'enum' in schema:
        require(value in schema['enum'], f'{path}: enum')
    if 'type' in schema:
        types = {'object': dict, 'array': list, 'string': str, 'boolean': bool, 'integer': int}
        require(type(value) is types[schema['type']], f'{path}: {schema["type"]}')
    if isinstance(value, dict):
        require(set(schema.get('required', [])) <= value.keys(), f'{path}: required')
        props = schema.get('properties', {})
        extra = schema.get('additionalProperties', True)
        for key, child in value.items():
            if key in props:
                validate(child, props[key], path + '.' + key)
            elif extra is False:
                raise ValueError(f'{path}: unexpected {key}')
            elif isinstance(extra, dict):
                validate(child, extra, path + '.' + key)
    elif isinstance(value, list):
        require(len(value) >= schema.get('minItems', 0), f'{path}: minItems')
        for index, child in enumerate(value):
            validate(child, schema.get('items', {}), f'{path}[{index}]')
    elif isinstance(value, str):
        require(schema.get('minLength', 0) <= len(value) <= schema.get('maxLength', len(value)), f'{path}: length')
        if 'pattern' in schema:
            require(re.search(schema['pattern'], value) is not None, f'{path}: pattern')
    elif type(value) is int:
        require(schema.get('minimum', value) <= value <= schema.get('maximum', value), f'{path}: range')


def verify_package(path):
    with zipfile.ZipFile(path) as archive:
        require(archive.testzip() is None, 'CRC failed')
        names = archive.namelist()
        require(len(names) == len(set(names)), 'duplicate ZIP entry')
        require(all('..' not in n.replace('\\', '/').split('/') and not n.startswith(('/', '\\')) for n in names), 'unsafe ZIP path')
        manifest = ET.fromstring(archive.read('Manifest.xml'))
        require(manifest.attrib['formatVersion'] == '2', 'manifest version')
        files = manifest.findall('Files/File')
        require({f.attrib['name'] for f in files} == set(names) - {'Manifest.xml'}, 'manifest inventory')
        rules = read_contract_json(archive.read('Rules.json'))
        validate(rules, SCHEMA['$defs']['rules'])
        require(str(rules['revision']) == manifest.attrib['rulesRevision'] and rules['rulesId'] == manifest.attrib['rulesId'], 'rules snapshot')
        require(rules['sourceParticipantId'] == manifest.attrib['sourceParticipantId'] and rules['targetParticipantId'] == manifest.attrib['targetParticipantId'], 'direction')
        rule_ids = {r['ruleId'] for r in rules['objects']}
        rules_by_id = {r['ruleId']: r for r in rules['objects']}
        for rule in rules['objects']:
            for field in rule['fields']:
                require(field.get('search', False) == any(field['source'] in key for key in rule['matchKeys']), 'derived search indicator')
            for dataset in rule['datasets']:
                for mapping in dataset.get('referenceMappings', {}).values():
                    require(mapping['ruleId'] in rule_ids, 'dangling rule reference')
        for parameter in rules['commonParameters']:
            require(('value' in parameter) != ('values' in parameter), 'parameter cardinality')
            require(rules['parameterSnapshot'][parameter['name']] == parameter.get('value', parameter.get('values')), 'parameter snapshot')
        identities = set()
        references = []
        object_count = 0
        record_keys = set()
        constant_targets = set()
        for entry in files:
            name = entry.attrib['name']
            content = archive.read(name)
            require(len(content) == int(entry.attrib['size']), 'size: ' + name)
            require(hashlib.sha256(content).hexdigest() == entry.attrib['sha256'], 'SHA256: ' + name)
            if name in ('Metadata.xml', 'References.xml'):
                data = read_contract_json(ET.fromstring(content).findtext('Definition'))
                validate(data, SCHEMA['$defs']['metadata' if name == 'Metadata.xml' else 'references'])
            if not name.startswith('Data/'):
                continue
            data = ET.fromstring(content)
            records = sum(len(data.findall(group + '/*')) for group in ('Objects', 'RegisterSets', 'IndependentRecords', 'Constants'))
            require(records == int(entry.attrib['records']), 'record count: ' + name)
            for obj in data.findall('Objects/Object'):
                obj_id = obj.find('Identity/Ref')
                require(obj_id is not None and set(obj_id.attrib) <= {'type', 'uuid', 'predefinedName', 'destinationType'}, 'UUID identity structure')
                object_uuid = obj_id.attrib['uuid']
                require(str(uuid.UUID(object_uuid)) == object_uuid and uuid.UUID(object_uuid).int != 0, 'canonical nonzero UUID')
                key = (obj_id.attrib['type'], object_uuid, obj_id.attrib.get('destinationType',''))
                require(key not in identities, 'duplicate object identity')
                identities.add(key)
                require(obj.attrib['ruleId'] in rule_ids and obj.attrib['type'] == key[0], 'object contract')
                rule = rules_by_id[obj.attrib['ruleId']]
                require(rule['sourceType'] == key[0], 'object source rule')
                if rules.get('objectIdentityVersion') == 2:
                    require(key[2] == rule['targetType'], 'object destination rule')
                object_count += 1
                for node in obj.findall('.//Fields//Ref'):
                    require('ruleId' not in node.attrib and node.find('Key') is None, 'legacy virtual reference')
                    references.append((node.attrib['type'], node.attrib['uuid'], node.attrib.get('destinationType','')))
            if rules.get('objectIdentityVersion') == 2:
                for node in data.findall('.//Ref'):
                    require('destinationType' in node.attrib, 'missing destination in new identity')
                    references.append((node.attrib['type'], node.attrib['uuid'], node.attrib['destinationType']))
                for tag, identity_kind in (('IndependentRecords/Record', 'naturalKey'), ('Constants/Constant', 'constant')):
                    for node in data.findall(tag):
                        require(set(node.attrib) == {'type', 'ruleId', 'destinationType'}, 'non-reference assignment attributes')
                        rule = rules_by_id[node.attrib['ruleId']]
                        require(rule['identity']['kind'] == identity_kind and rule['sourceType'] == node.attrib['type'] and rule['targetType'] == node.attrib['destinationType'], 'non-reference assignment rule')
                        if identity_kind == 'constant':
                            key = node.attrib['destinationType']
                            require(key not in constant_targets, 'duplicate destination constant')
                            constant_targets.add(key)
                        else:
                            natural_key = tuple(sorted((f.attrib['name'], ET.tostring(f[0], encoding='unicode')) for f in node.findall('Key/Field')))
                            require(natural_key, 'empty natural key')
                            key = (node.attrib['type'], node.attrib['destinationType'], natural_key)
                            require(key not in record_keys, 'duplicate natural key destination')
                            record_keys.add(key)
        require(all(ref in identities for ref in references), 'unresolved exported object reference')
    return {'sha256': hashlib.sha256(path.read_bytes()).hexdigest(), 'objects': object_count, 'identities': sorted(identities)}


def verify(case):
    protocol = (case / 'results.txt').read_text(encoding='utf-8-sig')
    require('END|PASS|feedback' in protocol and 'FAIL' not in protocol, 'runtime did not pass')
    packages = {p.relative_to(case).as_posix(): verify_package(p) for p in case.rglob('*.exchange.zip')}
    require(len(packages) >= 4, 'missing package scenarios')
    changes = []
    if (case / 'n30-before.json').exists():
        before = json.loads((case / 'n30-before.json').read_text(encoding='utf-8-sig'))
        after = json.loads((case / 'n30-after.json').read_text(encoding='utf-8-sig'))
        changes = diff(before, after)
        require(len(changes) == 1 and changes[0].endswith('/write'), 'N30 changed other settings: ' + str(changes))
    result = {'passed': True, 'runtime': str(case), 'packages': packages, 'n30Changes': changes}
    (case / 'independent-verification.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps({'passed': True, 'packages': len(packages), 'n30Changes': changes}, ensure_ascii=False))


if __name__ == '__main__':
    verify(Path(sys.argv[1]).resolve())
