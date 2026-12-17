"""Verify current author/generated contracts and record exact binary identity; no UI."""
import hashlib
import json
import re
import subprocess
import sys
from generate_next import ROOT, NAME

sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: (ROOT / p).read_text(encoding='utf-8-sig')
core = read(f'src_next/epf/{NAME}/Ext/ObjectModule.bsl')
files = [p for d in ['src_next/epf', 'src_next/schemas', 'schemas_next'] for p in (ROOT / d).rglob('*') if p.is_file()]
files += [ROOT / 'src_next/core-manifest.json', ROOT / 'src_next/dependency-manifest.json']
before = {p: sha(p) for p in files}
subprocess.run([sys.executable, str(ROOT / 'tools/generate_next.py')], check=True)
exported = {m[1].casefold() for m in re.finditer(r'(?m)^(?:Функция|Процедура)\s+(\w+)\([^\n]*\) Экспорт', core)}
missing = []
for p in (ROOT / 'src_next/forms').glob('*.bsl'):
    for m in re.finditer(r'(?:Обработка|Продукт|РеквизитФормыВЗначение\("Объект"\))\.(\w+)\s*\(', p.read_text(encoding='utf-8-sig')):
        if m[1].casefold() not in exported:
            missing.append({'file': p.name, 'method': m[1]})
old = subprocess.check_output(['git', 'show', 'HEAD:src_next/core/Семантика.bsl'], cwd=ROOT).decode('utf-8-sig').replace('\r\n', '\n')
block = lambda s: re.search(r'(?ms)^Функция КаноническийКлючСКонтекстом\([^\n]*\n.*?^КонецФункции', s)[0]
checks = dict(deterministicGeneration=all(sha(p) == h for p, h in before.items()),
              exportedFormAPIs=not missing, canonicalAlgorithmUnchanged=block(old) == block(read('src_next/core/Семантика.bsl')),
              noTrackedDeletion=not subprocess.check_output(['git', 'diff', '--name-only', '--diff-filter=D'], cwd=ROOT).strip())
subprocess.run(['git', 'diff', '--check'], cwd=ROOT, check=True)
result = dict(passed=all(checks.values()), checks=checks, missingFormAPIs=missing,
              head=subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip(),
              productSha256=sha(ROOT / f'build/next/{NAME}.epf'), coreSha256=hashlib.sha256(core.encode('utf-8')).hexdigest(),
              generatedFileCount=len(files), formsOpened=False)
(ROOT / 'evidence/stages055-static.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps(result, ensure_ascii=False))
if not result['passed']:
    sys.exit(1)
