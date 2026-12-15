"""Current-HEAD protection, manifest, form handlers and generation checks."""
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
manifest = json.loads((ROOT / 'src_next/core-manifest.json').read_text(encoding='utf-8-sig'))
sources = {r['path']: hashlib.sha256((ROOT / r['path']).read_bytes()).hexdigest() == r['sha256'] for r in manifest['modules']}
protected = subprocess.check_output(['git', 'diff', '--name-only', '638d8b88ac1231b3698aa90c6ccac995efa10896', '--', 'src', 'schemas', 'releases', 'tools/Invoke-Platform.ps1', 'src_next/modules/НезависимыеЗаписиNext.bsl'], cwd=ROOT).decode().splitlines()
handlers = {}
for path in (ROOT / 'src_next/epf').rglob('Form.xml'):
    text = (path.parent / 'Form/Module.bsl').read_text(encoding='utf-8-sig')
    definitions = {s.casefold() for s in re.findall(r'^(?:Функция|Процедура)\s+(\w+)\s*\(', text, re.M | re.I)}
    tree = ET.parse(path)
    callbacks = {node.text for node in tree.iter() if node.tag.endswith('}Action') or node.tag.endswith('}Event')}
    callbacks |= set(re.findall(r'(?:ОписаниеОповещения|ПодключитьОбработчикОжидания)\s*\(\s*"(\w+)"', text))
    handlers[path.relative_to(ROOT).as_posix()] = {name: name.casefold() in definitions for name in sorted(callbacks) if name}
original = subprocess.check_output(['git', 'show', '638d8b88ac1231b3698aa90c6ccac995efa10896:src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'], cwd=ROOT).decode('utf-8-sig')
current = (ROOT / 'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
def definitions(text):
    return {s.casefold() for s in re.findall(r'^(?:Функция|Процедура)\s+(\w+)\s*\(', text, re.M | re.I)}
removed = sorted(definitions(original) - definitions(current))
result = dict(passed=not protected and all(sources.values()) and all(all(v.values()) for v in handlers.values()) and not removed,
              base='638d8b88ac1231b3698aa90c6ccac995efa10896', protectedChanges=protected, manifestSources=sources,
              handlers=handlers, removedFunctions=removed, addedFunctions=sorted(definitions(current)-definitions(original)))
Path(sys.argv[1]).write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps(dict(passed=result['passed'], protectedChanges=protected, removedFunctions=removed, missingHandlers={p:[n for n, ok in v.items() if not ok] for p,v in handlers.items() if not all(v.values())}), ensure_ascii=False))
if not result['passed']:
    raise SystemExit(1)
