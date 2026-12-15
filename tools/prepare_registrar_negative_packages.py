"""Well-hashed hostile packets testing loader semantics beyond ZIP checksum rejection."""
import copy
import hashlib
import json
import sys
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path


def prepare(case, table_case=None):
    destination = case / 'negative'
    destination.mkdir(exist_ok=False)
    packets = list(case.glob('product-27*/Packages/*/*.exchange.zip'))
    tables = list(case.glob('product-2-*/Packages/*/*.exchange.zip'))
    def contains(path, selector):
        with zipfile.ZipFile(path) as archive:
            return any(ET.fromstring(archive.read(n)).find(selector) is not None for n in archive.namelist() if n.startswith('Data/'))
    packet = next(p for p in packets if contains(p, 'RegisterSets/RegisterSet/Rows/Row'))
    rows = []

    def generate(name, edit, source=packet):
        with zipfile.ZipFile(source) as archive:
            contents = {n: archive.read(n) for n in archive.namelist()}
        data_name = next(n for n, b in contents.items() if n.startswith('Data/') and ET.fromstring(b).find('Objects/Object') is not None)
        data = ET.fromstring(contents[data_name])
        rules = json.loads(contents['Rules.json'].decode('utf-8-sig'))
        edit(data, rules)
        contents[data_name] = ET.tostring(data, encoding='utf-8', xml_declaration=True)
        contents['Rules.json'] = json.dumps(rules, ensure_ascii=False).encode('utf-8')
        manifest = ET.fromstring(contents['Manifest.xml'])
        for entry in manifest.findall('Files/File'):
            b = contents[entry.attrib['name']]
            entry.set('size', str(len(b)))
            entry.set('sha256', hashlib.sha256(b).hexdigest())
            if entry.attrib['name'].startswith('Data/'):
                tree = ET.fromstring(b)
                entry.set('records', str(sum(len(tree.findall(group+'/*')) for group in ('Objects', 'RegisterSets', 'IndependentRecords', 'Constants'))))
        contents['Manifest.xml'] = ET.tostring(manifest, encoding='utf-8', xml_declaration=True)
        path = destination / (name + '.exchange.zip')
        with zipfile.ZipFile(path, 'x', compression=zipfile.ZIP_DEFLATED) as archive:
            for n, b in contents.items():
                archive.writestr(n, b)
        rows.append(dict(name=name, path=path.resolve().as_posix(), source=manifest.attrib['sourceParticipantId'], target=manifest.attrib['targetParticipantId']))

    def missing_set(data, rules):
        data.find('RegisterSets').clear()
    generate('missing-set', missing_set)
    def absent_required(data, rules):
        data.find('RegisterSets').clear()
        data.find('Objects/Object/RegisterSetIds').clear()
    generate('absent-required-set', absent_required)
    generate('orphan-set', lambda d, r: d.find('Objects/Object/RegisterSetIds').clear())
    generate('wrong-owner', lambda d, r: d.find('RegisterSets/RegisterSet/Owner/Ref').set('uuid', 'aaaaaaaa-1111-4111-8111-111111111111'))
    generate('incomplete-set', lambda d, r: d.find('RegisterSets/RegisterSet').set('complete', 'false'))
    for field in ('Период', 'Активность', 'ВидДвижения'):
        def remove(data, rules, field=field):
            fields = data.find('RegisterSets/RegisterSet/Rows/Row/Fields')
            fields.remove(fields.find(f"Field[@name='{field}']"))
        generate('missing-' + field, remove)
    def wrong_type(data, rules):
        field = data.find("RegisterSets/RegisterSet/Rows/Row/Fields/Field[@name='Ключ']")
        field.clear(); field.set('name', 'Ключ'); ET.SubElement(field, 'Boolean').text = 'true'
    generate('wrong-field-type', wrong_type)
    generate('unresolved-reference', lambda d, r: d.find("RegisterSets/RegisterSet/Rows/Row/Fields/Field[@name='Аналитика67']/Ref").set('uuid', 'bbbbbbbb-1111-4111-8111-111111111111'))
    generate('missing-posted', lambda d, r: d.find('Objects/Object/Fields').remove(d.find("Objects/Object/Fields/Field[@name='Проведен']")))
    def wrong_posted(data, rules):
        field = data.find("Objects/Object/Fields/Field[@name='Проведен']")
        field.clear(); field.set('name', 'Проведен'); ET.SubElement(field, 'String').text = 'true'
    generate('wrong-posted-type', wrong_posted)
    generate('loading-false', lambda d, r: r['objects'][0].update(useExchangeLoading=False))
    def wrong_register(data, rules):
        data.find('RegisterSets/RegisterSet').set('type', 'РегистрСведений.Арт_Значения')
    generate('incompatible-register', wrong_register)
    if not tables:
        core = Path(table_case).resolve() if table_case else case.parent / 'stage6-7-registrar-20261215-core-final02'
        tables = list(core.glob('product-2-*/Packages/*/*.exchange.zip'))
    table_packet = next(p for p in tables if contains(p, 'Objects/Object/TableParts/TablePart'))
    generate('missing-tablepart', lambda d, r: d.find('Objects/Object/TableParts').clear(), table_packet)
    (destination / 'inputs.json').write_text(json.dumps(rows, ensure_ascii=False, indent=2), encoding='utf-8')
    print(f'Prepared {len(rows)} semantic negative ZIPs')


if __name__ == '__main__':
    prepare(Path(sys.argv[1]).resolve(), sys.argv[2] if len(sys.argv) > 2 else None)
