import hashlib
import json
import sys
from pathlib import Path
import xml.etree.ElementTree as ET

def normalized(path):
    if path.suffix.lower() == '.xml':
        tree = ET.fromstring(path.read_text(encoding='utf-8-sig'))
        for element in tree.iter():
            if element.text is not None and not element.text.strip():
                element.text = None
            if element.tail is not None and not element.tail.strip():
                element.tail = None
        return ET.canonicalize(ET.tostring(tree, encoding='unicode')).encode('utf-8')
    if path.suffix.lower() == '.bsl':
        return path.read_text(encoding='utf-8-sig').replace('\r\n', '\n').rstrip().encode('utf-8')
    return path.read_bytes()

first, second, authored, output = map(Path, sys.argv[1:])
def manifest(directory):
    return {str(p.relative_to(directory)): hashlib.sha256(normalized(p)).hexdigest()
            for p in directory.rglob('*') if p.is_file()}
a, b = manifest(first), manifest(second)
modules = {str(p.relative_to(authored)): normalized(p) for p in authored.rglob('*.bsl')}
preserved = {name: (first/name).exists() and normalized(first/name) == value for name, value in modules.items()}
result = {'canonicalDumpEqual': a == b, 'authoredModulesPreserved': preserved,
          'first': a, 'second': b, 'note': 'Checks source stability, not binary reproducibility or functional correctness.'}
output.write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps({k:v for k,v in result.items() if k not in ('first','second')}, ensure_ascii=False))
sys.exit(0 if a == b and all(preserved.values()) else 1)
