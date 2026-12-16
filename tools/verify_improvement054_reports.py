"""Validate emitted final technical reports, independently of the BSL assertions."""
import json
from generate_next import ROOT

roots = ['improvement054-final-final04', 'uuid-timer053-transfer-improvement054-final02']
paths = sorted(p for name in roots for p in (ROOT / 'evidence' / name).rglob('report-*.json'))
assert paths, 'No actual emitted reports'
reports = []
for path in paths:
    report = json.loads(path.read_text(encoding='utf-8-sig'))
    assert report['operation'] == 'loading'
    assert report['reportFinal'] and not report['incomplete']
    assert all(report[k] >= 0 for k in ['elapsedMs', 'queueMs', 'activeOperationMs'])
    assert report['startedAt'].endswith('Z') and report['finishedAt'].endswith('Z')
    assert len(report['metrics']) <= 513
    for metric in report['metrics']:
        assert 0 <= metric['maxMs'] <= metric['ms']
        assert 0 <= metric['errors'] <= metric['calls']
        assert all(metric[k] >= 0 for k in ['calls', 'ms', 'rows', 'bytes', 'units', 'objects'])
    assert all(value >= 0 for value in report['counters'].values())
    reports.append(dict(file=path.relative_to(ROOT).as_posix(), runId=report['runId'], kind=report['kind'], phase=report['phase'], counters=report['counters']))
assert len({r['runId'] for r in reports}) == len(reports)
assert any(r['counters']['writtenUnits'] == 36 for r in reports)
assert any(r['counters']['recoveredUnits'] == 36 and r['counters']['writtenUnits'] == 0 and r['counters']['committedUnfinalizedUnits'] == 0 for r in reports)
result = dict(passed=True, reportsChecked=len(reports), reports=reports)
(ROOT / 'evidence/improvement054-report-validation.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps(dict(passed=True, reportsChecked=len(reports))))
