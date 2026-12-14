"""Verify authored/generated delivery consistency without starting 1C Enterprise.

This is not a replacement for the pending runtime and UI checks.
"""
import hashlib
import json
import re
import sys
from collections import Counter
from pathlib import Path
import xml.etree.ElementTree as ET
import zipfile

ROOT = Path(__file__).resolve().parents[1]
checks = {}
details = {}

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))

schema = read(ROOT/'schemas/contracts.schema.json')
definitions = schema['$defs']
unresolved = []

def references(node):
    if isinstance(node, dict):
        if '$ref' in node:
            target = node['$ref']
            if not target.startswith('#/$defs/') or target.removeprefix('#/$defs/') not in definitions:
                unresolved.append(target)
        for value in node.values():
            references(value)
    elif isinstance(node, list):
        for value in node:
            references(value)

references(schema)
checks['local-schema-references-resolved'] = not unresolved
details['unresolvedReferences'] = unresolved
checks['standalone-schema-definitions-equal'] = all(
    read(path)['$defs'] == definitions for path in (ROOT/'schemas').glob('*.schema.json')
)
normative = ['SPECIFICATION.md','ARCHITECTURE.md','EXCHANGE_FORMAT.md','TEST_PLAN.md']
details['normativeHashes'] = {name:sha(ROOT/'docs'/name) for name in normative}
checks['agreed-documents-byte-identical'] = all(
    (ROOT/'docs'/name).read_bytes() == (Path('C:/Users/jason/Downloads')/name).read_bytes()
    for name in normative
)
core = '\n'.join(path.read_text(encoding='utf-8-sig') for path in sorted((ROOT/'src/modules').glob('*.bsl')))
name = 'Арт_УправляемыйОбменДанными'
product = (ROOT/f'src/epf/{name}/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
testing = (ROOT/f'build/product-tests-src/{name}Тесты/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
checks['identical-authored-core-in-both-epf-sources'] = core in product and core in testing
schema_literal = json.dumps(schema, ensure_ascii=False, separators=(',',':')).replace('"','""')
checks['embedded-schema-current'] = schema_literal in product and schema_literal in testing
names = re.findall(r'^(?:Процедура|Функция)\s+(\w+)\(', testing, re.M | re.I)
checks['no-duplicate-object-module-routines'] = len(names) == len(set(n.lower() for n in names))
readonly_core = '\n'.join(path.read_text(encoding='utf-8-sig') for path in sorted((ROOT/'src/modules').glob('*.bsl')) if path.name != 'ИсполнениеЗагрузки.bsl')
checks['application-write-api-isolated-in-executor'] = re.search(
    r'НачатьТранзакцию\s*\(|РежимЗаписиДокумента\.|РежимЗаписиНабораЗаписей\.|УстановитьСсылкуНового\s*\(|СоздатьЭлемент\s*\(|СоздатьНаборЗаписей\s*\(', readonly_core
) is None
form = ET.parse(ROOT/f'src/epf/{name}/Forms/Арт_Форма/Ext/Form.xml')
ns = {'f':'http://v8.1c.ru/8.3/xcf/logform'}
checks['six-required-pages'] = [page.attrib['name'] for page in form.findall('./f:ChildItems/f:Pages/f:ChildItems/f:Page',ns)] == [
    'Выгрузка','Загрузка','Правила','Соответствия','Метаданные','Журнал'
]
checks['packet-matching-ui-controls'] = {'ПравилаПакетаВРедактор','ПодтвердитьОднозначные','СохранитьПодтвержденные'}.issubset(
    {command.attrib['name'] for command in form.findall('./f:Commands/f:Command',ns)})
checks['no-split-uuid-property-names'] = re.search(r'\["UUID"\][А-Яа-яЁё]', core) is None
examples = ROOT/'tests/stage1/examples'
expected = read(examples/'expected.json')
checks['example-hashes'] = all(sha(examples/name) == item['sha256'] for name,item in expected.items())
positive_packages = []
for filename, expectation in expected.items():
    if expectation['result'] != 'accept':
        continue
    with zipfile.ZipFile(examples/filename) as archive:
        assert archive.testzip() is None
        manifest = ET.fromstring(archive.read('Manifest.xml'))
        members = manifest.find('Files').findall('File')
        assert {entry.attrib['name'] for entry in members} == set(archive.namelist()) - {'Manifest.xml'}
        for entry in members:
            payload = archive.read(entry.attrib['name'])
            assert len(payload) == int(entry.attrib['size'])
            assert hashlib.sha256(payload).hexdigest() == entry.attrib['sha256']
            if entry.attrib['name'].endswith('.xml'):
                ET.fromstring(payload)
            else:
                json.loads(payload.decode('utf-8'))
    positive_packages.append(filename)
checks['independent-python-positive-zip-integrity-and-syntax'] = len(positive_packages) == 4
details['positivePackages'] = positive_packages
details['exampleKinds'] = dict(Counter(entry['result'] for entry in expected.values()))
roundtrips = sorted((ROOT/'build/product').glob('roundtrip-*/verification.json'),key=lambda p:p.stat().st_mtime)
roundtrip = read(roundtrips[-1])
checks['roundtrip-canonical-and-authored-modules'] = roundtrip['canonicalDumpEqual'] and all(roundtrip['authoredModulesPreserved'].values())
details['roundtrip'] = str(roundtrips[-1].relative_to(ROOT))
details['epfHashes'] = {path.name:sha(path) for path in (ROOT/'build/product').glob('*.epf')}
details['sourceHashes'] = {str(path.relative_to(ROOT)):sha(path) for directory in ['src/modules','src/forms','tests/stage1','tests/stage2','tests/stage3','tests/stage4','tests/stage5']
                         for path in (ROOT/directory).rglob('*.bsl')}
result = {'date':'2026-12-14','passed':all(checks.values()),'checks':checks,'details':details,
          'runtimeGate':'Functional and UI results are recorded separately in the stage reports; this report is static only',
          'scope':'Static delivery consistency, package fixture integrity, Designer roundtrip. Not complete JSON Schema conformance or runtime acceptance.'}
output = Path(sys.argv[1]) if len(sys.argv)>1 else ROOT/'evidence/stage2-complete-static-2026-12-13.json'
output.write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'passed':result['passed'],'checks':checks,'runtimeGate':result['runtimeGate']},ensure_ascii=False))
raise SystemExit(0 if result['passed'] else 1)
