"""Independent stage 5.2 package/counter audit using only Python's standard library."""
import hashlib
import json
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path
from verify_feedback_evidence import verify_package, require

ROOT = Path(__file__).resolve().parents[1]
BASE = 'f3c56b9c1c645baa59b8516b8cebaa2b97b64eda'

def inspect(path):
    result = verify_package(path)
    counts = dict(objects=0, roots=0, dependencies=0, tableRows=0, emptyTableParts=0,
                  registerRows=0, constants=0, references=0, fragmentBytes=0, parts=0)
    with zipfile.ZipFile(path) as archive:
        rules = json.loads(archive.read('Rules.json'))
        by_id = {r['ruleId']:r for r in rules['objects']}
        require(all(not r.get('sourceType','').startswith('Перечисление.') for r in rules['objects']), 'Enum must not be a data object')
        pairs = {r['source']:r['target'] for r in rules.get('metadataMappings', [])}
        mappings = {(r['sourceType'],r['sourceValue']):(r['targetType'],r['targetValue']) for r in rules.get('enumMappings', [])}
        targets = {r['name']:r for r in rules.get('targetSchema',{}).get('objects',[])}
        for name in archive.namelist():
            if not name.startswith('Data/'):
                continue
            data = archive.read(name)
            counts['parts'] += 1
            require(b'predefinedName=' not in data, 'Predefined identity hint in new data')
            root = ET.fromstring(data)
            for obj in root.findall('Objects/Object'):
                counts['objects'] += 1
                counts['roots' if by_id[obj.attrib['ruleId']]['selection']=='explicit' else 'dependencies'] += 1
                for part in obj.findall('TableParts/TablePart'):
                    rows = part.findall('Rows/Row')
                    counts['tableRows'] += len(rows)
                    counts['emptyTableParts'] += not rows
            counts['registerRows'] += len(root.findall('RegisterSets/RegisterSet/Rows/Row')) + len(root.findall('IndependentRecords/Record'))
            counts['constants'] += len(root.findall('Constants/Constant'))
            for group, tag in [('Objects','Object'),('RegisterSets','RegisterSet'),('IndependentRecords','Record'),('Constants','Constant')]:
                # Count the actual UTF-8 fragments, preserving the platform's XML spelling.
                group_bytes = re.search(rb'<' + group.encode() + rb'>(.*?)</' + group.encode() + rb'>', data, re.S)
                if group_bytes:
                    counts['fragmentBytes'] += sum(len(v) for v in re.findall(rb'<' + tag.encode() + rb'\b.*?</' + tag.encode() + rb'>', group_bytes[1], re.S))
            for enum in root.iter('Enum'):
                key = (enum.attrib['type'],enum.attrib['name'])
                require(key in mappings, 'Actually used enum has no explicit mapping')
                target_type, target_value = mappings[key]
                require(pairs.get(key[0]) == target_type, 'Enum type/value pair mismatch')
                require(target_value in targets[target_type]['enumValues'], 'Missing target enum value')
            for empty in root.iter('EmptyRef'):
                source_type = empty.attrib['type']
                if source_type.startswith('Перечисление.'):
                    require(source_type in pairs and pairs[source_type] in targets, 'Empty enum has no typed target')
        references = json.loads(ET.fromstring(archive.read('References.xml')).findtext('Definition'))
        counts['references'] = len(references['entries'])
        require(all('predefinedName' not in row for row in references['entries']), 'Predefined hint in matching references')
    result['counts'] = counts
    result['zipBytes'] = path.stat().st_size
    return result

def verify(case):
    protocol = (case/'results.txt').read_text(encoding='utf-8-sig')
    require('FAIL' not in protocol and '|PASS|' in protocol, 'Runtime must pass')
    packages = {p.relative_to(case).as_posix():inspect(p) for p in case.rglob('*.exchange.zip')}
    require(packages, 'No packages')
    composition_path = case/'stage52-composition.json'
    if not composition_path.exists():
        composition_path = case/'composition.json'
    if composition_path.exists():
        rows = json.loads(composition_path.read_text(encoding='utf-8-sig'))
        expected = next(v for k,v in packages.items() if Path(k).name == ('Этап52 Документы.exchange.zip' if composition_path.name.startswith('stage52') else 'Продукт.exchange.zip'))['counts']
        names = {'ВсегоОбъектов':'objects','Самостоятельно':'roots','ПоЗависимостям':'dependencies','СтрокТЧ':'tableRows','ЗаписейРегистров':'registerRows','Констант':'constants','БайтДанных':'fragmentBytes'}
        for column, key in names.items():
            require(sum(r[column] for r in rows) == expected[key], f'Counter mismatch: {column}: {sum(r[column] for r in rows)} != {expected[key]}')
    protected = {}
    output = subprocess.run(['git','-c','core.quotepath=false','ls-tree','-r',BASE,'--','src','schemas','releases'],cwd=ROOT,capture_output=True,check=True).stdout.decode('utf-8')
    for row in output.splitlines():
        info, name = row.split('\t',1)
        data=(ROOT/name).read_bytes()
        protected[name]=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==info.split()[2]
    require(all(protected.values()), 'Historical sources/releases changed')
    product=(ROOT/'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl').read_bytes()
    testing=(ROOT/'build/next-tests-src/Арт_ПроектОбменаДаннымиТесты/Ext/ObjectModule.bsl').read_bytes()
    require(testing.startswith(product), 'Test/product authoring cores differ')
    result=dict(passed=True,packages=packages,protected=protected,productCoreSha256=hashlib.sha256(product).hexdigest())
    destination=case/'stage52-independent-verification.json'
    destination.write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(dict(passed=True,packages=len(packages),protected=len(protected),evidence=str(destination)),ensure_ascii=False))

if __name__=='__main__':
    verify(Path(sys.argv[1]).resolve())
