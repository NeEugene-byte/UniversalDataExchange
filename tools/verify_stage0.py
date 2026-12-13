"""Validate explicitly selected evidence, not the newest or first successful log."""
import argparse
import hashlib
import json
from pathlib import Path

parser = argparse.ArgumentParser()
for name in ['runtime', 'roundtrip', 'cancel', 'ok', 'output']:
    parser.add_argument('--'+name, required=True, type=Path)
args = parser.parse_args()
root = Path(__file__).resolve().parents[1]
lines = args.runtime.read_text(encoding='utf-8-sig').splitlines()
expected = {'E01-SHA256','E02-XML','E03-ZIP','E04-QUERY','E05-REFS','E06-CYCLE',
            'E07-ROLLBACK','E08-INDEPENDENT','E09-RECORDER','E10-TYPES',
            'E13-CYCLE-HANDLER','E14-UUID-COLLISION'}
checks = {key: sum(line.startswith(key+'|PASS|') for line in lines) == 1 for key in expected}
checks['runtime-complete'] = 'END|COMPLETE|' in lines
checks['runtime-no-fail'] = not any('|FAIL|' in line for line in lines)
checks['constructor-cancel'] = args.cancel.read_text(encoding='utf-8-sig').strip() == 'CANCEL|PASS'
checks['constructor-ok'] = args.ok.read_text(encoding='utf-8-sig').strip() == 'OK|PASS'
roundtrip = json.loads(args.roundtrip.read_text(encoding='utf-8-sig'))
checks['roundtrip-canonical'] = roundtrip['canonicalDumpEqual'] is True
checks['roundtrip-modules'] = bool(roundtrip['authoredModulesPreserved']) and all(roundtrip['authoredModulesPreserved'].values())
unchanged = {}
for name in ['SPECIFICATION.md','ARCHITECTURE.md','EXCHANGE_FORMAT.md','TEST_PLAN.md']:
    original = Path('C:/Users/jason/Downloads') / name
    unchanged[name] = original.read_bytes() == (root / 'docs' / name).read_bytes()
checks['normative-documents-unchanged'] = all(unchanged.values())
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
inputs = {name: {'path': str(path), 'sha256': sha(path)}
          for name, path in vars(args).items() if name != 'output'}
result = {'date': '2026-12-13', 'passed': all(checks.values()), 'checks': checks,
          'inputs': inputs, 'normativeDocumentsUnchanged': unchanged,
          'scope': 'Synthetic thick-client experiments only; stage 0 remains open.'}
args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps({'passed':result['passed'], 'checks':checks}, ensure_ascii=False))
raise SystemExit(0 if result['passed'] else 1)
