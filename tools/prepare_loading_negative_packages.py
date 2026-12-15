"""Synthetic hostile inputs: generated locally, never execute packet contents."""
import copy
import hashlib
import json
import sys
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path


def prepare(case):
    package = Path(json.loads((case/'package1.json').read_text(encoding='utf-8-sig'))['path'])
    with zipfile.ZipFile(package) as archive:
        original = {name: archive.read(name) for name in archive.namelist()}
    out = case/'negative'
    out.mkdir(exist_ok=False)
    def save(name, changes, manifest_update=False):
        if manifest_update:
            manifest = ET.fromstring(changes['Manifest.xml'])
            for entry in manifest.findall('Files/File'):
                content = changes[entry.attrib['name']]
                entry.set('size', str(len(content)))
                entry.set('sha256', hashlib.sha256(content).hexdigest())
                if entry.attrib['name'].startswith('Data/'):
                    data = ET.fromstring(content)
                    entry.set('records', str(sum(len(data.findall(group+'/*')) for group in ('Objects','Constants','RegisterSets','IndependentRecords'))))
            changes['Manifest.xml'] = ET.tostring(manifest, encoding='utf-8', xml_declaration=True)
        with zipfile.ZipFile(out/(name+'.exchange.zip'), 'x', compression=zipfile.ZIP_DEFLATED) as archive:
            for path, content in changes.items():
                archive.writestr(path,content)
    changed = dict(original); changed['../outside.xml'] = b'not executable'; save('traversal',changed)
    changed = dict(original); changed.pop('References.xml'); save('missing-part',changed)
    part = next(name for name, content in original.items() if name.startswith('Data/') and ET.fromstring(content).find('Objects/Object') is not None)
    changed = dict(original); changed[part] += b' '; save('checksum',changed)
    changed = dict(original); rules=json.loads(changed['Rules.json']); rules['formatVersion']=999; changed['Rules.json']=json.dumps(rules,ensure_ascii=False).encode(); save('version',changed,True)
    changed = dict(original); data=ET.fromstring(changed[part]); data.find('Objects/Object/Identity/Ref').set('destinationType','Справочник.НесуществующееНазначение'); changed[part]=ET.tostring(data,encoding='utf-8',xml_declaration=True); save('destination',changed,True)
    changed = dict(original); data=ET.fromstring(changed[part]); objects=data.find('Objects'); objects.append(copy.deepcopy(objects[0])); changed[part]=ET.tostring(data,encoding='utf-8',xml_declaration=True); save('duplicate-identity',changed,True)
    (out/'expected.json').write_text(json.dumps({'expected':'native reader rejection before application writes', 'cases':sorted(p.name for p in out.glob('*.zip'))},ensure_ascii=False,indent=2),encoding='utf-8')
    print('Prepared 6 negative ZIPs')


if __name__ == '__main__':
    prepare(Path(sys.argv[1]).resolve())
