"""Check explicit experiment evidence, fixture hashes and actual crash markers."""
import argparse
import hashlib
import json
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument('--runtime', type=Path, required=True)
parser.add_argument('--roundtrip', type=Path, required=True)
parser.add_argument('--cases', type=Path, nargs=3, required=True)
parser.add_argument('--output', type=Path, required=True)
args = parser.parse_args()
root = Path(__file__).resolve().parents[1]
checks = {}
inputs = {}
def read(path):
    inputs[str(path.relative_to(root))] = hashlib.sha256(path.read_bytes()).hexdigest()
    return json.loads(path.read_text(encoding='utf-8-sig'))
lines = args.runtime.read_text(encoding='utf-8-sig').splitlines()
inputs[str(args.runtime.relative_to(root))] = hashlib.sha256(args.runtime.read_bytes()).hexdigest()
groups = ['E01-SHA256','E02-XML','E03-ZIP','E04-QUERY','E05-REFS','E06-CYCLE','E07-ROLLBACK',
          'E08-INDEPENDENT','E09-RECORDER','E10-TYPES','E13-CYCLE-HANDLER','E14-UUID-COLLISION',
          'E15-ZIP-PREFLIGHT','E16-XML-PREFLIGHT','E17-HASH-MISMATCH','E18-FILE-WRITER','E19-FILE-PUBLISH']
checks['runtime-groups'] = all(sum(line.startswith(group+'|PASS|') for line in lines) == 1 for group in groups)
checks['runtime-complete'] = 'END|COMPLETE|' in lines and not any('|FAIL|' in line for line in lines)
fixtures = root / 'experiments/safety-fixtures/v1'
manifest = read(fixtures / 'manifest.json')
checks['fixture-hashes'] = all(hashlib.sha256((fixtures/name).read_bytes()).hexdigest() == item['sha256']
                              for name, item in manifest.items())
for extension, prefix in [('zip','E15'),('xml','E16')]:
    checks[prefix+'-cases'] = all(f"{prefix}-{Path(name).stem}|PASS|{item['expected']}" in lines
                                for name, item in manifest.items() if name.endswith('.'+extension))
roundtrip = read(args.roundtrip)
checks['roundtrip'] = roundtrip['canonicalDumpEqual'] and all(roundtrip['authoredModulesPreserved'].values())
phases = set()
for directory in args.cases:
    summary = read(directory / 'summary.json')
    intent = read(directory / 'intent.json')
    ready = read(directory / 'ready.json')
    phase = summary['phase']
    phases.add(phase)
    expected_initial = 0 if phase == 'before' else 1
    expected_first = {'before':'RETRY-CREATED','after':'RELINKED','ambiguous':'BLOCKED'}[phase]
    expected_second = 'BLOCKED' if phase == 'ambiguous' else 'ALREADY-MAPPED'
    expected_map = phase != 'ambiguous'
    actual = summary['checks']
    checks[phase+'-state'] = summary['passed'] and len(actual) == 2 and actual[0] == {
        'decision':expected_first,'initialCount':expected_initial,'finalCount':1,'mappingExists':expected_map} and actual[1] == {
        'decision':expected_second,'initialCount':1,'finalCount':1,'mappingExists':expected_map}
    raw_checks = [read(path) for path in directory.glob('check-*.json')]
    checks[phase+'-raw-checks'] = sorted(json.dumps(item,sort_keys=True) for item in raw_checks) == sorted(json.dumps(item,sort_keys=True) for item in actual)
    checks[phase+'-identity'] = intent['targetUuid'] == ready['targetUuid'] == summary['caseId'] and intent['phase'] == ready['phase'] == phase
    crashes = []
    for path in (root/'evidence').glob('crash-*/result.json'):
        result = json.loads(path.read_text(encoding='utf-8-sig'))
        if result.get('ready',{}).get('targetUuid') == summary['caseId']:
            crashes.append(read(path))
    checks[phase+'-process-stopped'] = len(crashes) == 1 and crashes[0]['status'] == 'stopped-after-ready' and not (directory/'not-stopped.json').exists()
    checks[phase+'-map'] = (directory/'mapping.json').exists() == expected_map
    if expected_map:
        checks[phase+'-map-content'] = read(directory/'mapping.json') == {'targetUuid':summary['caseId'],'revision':1}
checks['three-phases'] = phases == {'before','after','ambiguous'}
for name in ['SPECIFICATION.md','ARCHITECTURE.md','EXCHANGE_FORMAT.md','TEST_PLAN.md']:
    checks[name+'-unchanged'] = (root/'docs'/name).read_bytes() == (Path('C:/Users/jason/Downloads')/name).read_bytes()
result = {'date':'2026-12-13','passed':all(checks.values()),'checks':checks,'inputsSha256':inputs,
          'scope':'17 routine groups and 3 synthetic process-crash scenarios. No power-loss, production security or client-server guarantee.'}
args.output.write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'passed':result['passed'],'checks':checks},ensure_ascii=False))
raise SystemExit(0 if result['passed'] else 1)
