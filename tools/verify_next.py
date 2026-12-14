"""Independent checks of frozen baseline bytes and the new generated source tree."""
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
BASE = '9c644ff58122f11cece887818f8b9c3599fb3519'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def verify():
    protected = {}
    rows = subprocess.run(['git', '-c', 'core.quotepath=false', 'ls-tree', '-r', BASE, '--', 'src', 'schemas', 'tools', 'tests', 'releases'], cwd=ROOT, capture_output=True, check=True).stdout.decode('utf-8').splitlines()
    for row in rows:
        info, path = row.split('\t', 1)
        data = (ROOT / path).read_bytes()
        actual = hashlib.sha1(b'blob ' + str(len(data)).encode('ascii') + b'\0' + data).hexdigest()
        protected[path] = actual == info.split()[2]
    manifest = json.loads((ROOT / 'src_next/core-manifest.json').read_text(encoding='utf-8-sig'))
    fragments = {item['path']: sha(ROOT / item['path']) == item['sha256'] for item in manifest['modules']}
    core = (ROOT / 'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
    names = re.findall(r'^(?:Функция|Процедура)\s+(\w+)\s*\(', core, re.M | re.I)
    unique = len(names) == len({s.casefold() for s in names})
    forms = {}
    for path in (ROOT / 'src_next/epf').rglob('Form.xml'):
        tree = ET.parse(path)
        actions = [node.text for node in tree.iter() if node.tag.endswith('}Action')]
        module = (path.parent / 'Form/Module.bsl').read_text(encoding='utf-8-sig')
        defined = {s.casefold() for s in re.findall(r'^(?:Функция|Процедура)\s+(\w+)\s*\(', module, re.M | re.I)}
        forms[str(path.relative_to(ROOT))] = {action: action.casefold() in defined for action in actions}
    result = dict(baseline=BASE, protectedBaselineFiles=protected, manifestSources=fragments, uniqueCoreDefinitions=unique, formCommandHandlers=forms)
    result['passed'] = all(protected.values()) and all(fragments.values()) and unique and all(all(v.values()) for v in forms.values())
    output = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / 'evidence/next-static.json'
    output.write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps(dict(passed=result['passed'], protected=len(protected), fragments=len(fragments), forms=len(forms), changedBaseline=[p for p,v in protected.items() if not v]), ensure_ascii=False))
    return result['passed']


if __name__ == '__main__':
    sys.exit(0 if verify() else 1)
