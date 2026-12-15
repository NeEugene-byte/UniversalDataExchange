"""Repeat official generation and compare all derived artifacts."""
import hashlib
import json
import subprocess
import sys
from generate_next import ROOT

def snapshot():
    paths = list((ROOT / 'src_next/epf').rglob('*'))
    paths += [ROOT / 'src_next/core-manifest.json', ROOT / 'src_next/dependency-manifest.json']
    paths += list((ROOT / 'src_next/schemas').rglob('*'))
    return {p.relative_to(ROOT).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths if p.is_file()}

before = snapshot()
subprocess.run([sys.executable, str(ROOT / 'tools/generate_next.py')], cwd=ROOT, check=True)
after = snapshot()
changes = sorted(k for k in before.keys() | after.keys() if before.get(k) != after.get(k))
result = dict(passed=not changes, files=len(after), differences=changes, generator='tools/generate_next.py')
(ROOT / 'evidence/feedback040/generation.json').write_text(json.dumps(result, indent=2), encoding='utf-8')
print(result)
assert result['passed']
