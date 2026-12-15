"""Compare actual repeated platform measurements and complete plan snapshots."""
import hashlib
import json
from pathlib import Path
import re
import statistics
import sys

case, output = map(Path, sys.argv[1:])
def native(path):
    absolute = str(path.resolve())
    return Path('\\\\?\\' + absolute) if len(absolute) >= 240 and absolute[1:3] == ':\\' else path
def read(path):
    return json.loads(native(path).read_text(encoding='utf-8-sig'))
results = {}
plans = [(p, read(p)['data']) for p in case.rglob('plan-*.json')]
for size in (100, 1000):
    row = {}
    for mode, label in [(f'bench-{size}', 'before'), (f'repeat-{size}', 'after')]:
        path = max(case.glob(f'audit-{mode}-*.txt'), key=lambda p:p.stat().st_mtime_ns)
        text = path.read_text(encoding='utf-8-sig')
        values = [int(m[1]) for m in re.finditer(r'BENCH\|\d+\|\d+\|(\d+)\|rows-order-values=PASS', text)]
        if len(values) != 3 or f'END|PASS|{mode}' not in text:
            raise ValueError('Missing three actual measurements: '+str(path))
        row[label] = dict(milliseconds=values, median=statistics.median(values), minimum=min(values), maximum=max(values), protocol=path.as_posix(), sha256=hashlib.sha256(path.read_bytes()).hexdigest())
    input_data = read(case / f'bench-input-{size}.json')
    selected = [(p,d) for p,d in plans if d['path'] == input_data['path']]
    baseline = [(p,d) for p,d in selected if f'bench-bench-{size}-' in p.as_posix()]
    final = [(p,d) for p,d in selected if f'bench-repeat-{size}-' in p.as_posix()]
    if len(baseline) != 3 or len(final) < 3:
        raise ValueError('Missing plans for the identical input')
    reference = baseline[0][1]
    compared = ['operations','bindings','units','rules','schemaHash','signature']
    equivalent = all(all(d[k] == reference[k] for k in compared) for p,d in baseline + final)
    if not equivalent:
        raise ValueError('Complete plan semantics differ')
    row['equivalent'] = equivalent
    row['comparedFields'] = compared
    row['inputSha256'] = hashlib.sha256(native(Path(input_data['path'])).read_bytes()).hexdigest()
    row['reductionPercent'] = round((1-row['after']['median']/row['before']['median'])*100, 2)
    results[str(size)] = row
results['10000'] = dict(status='BLOCKED', reason='Training platform rejected writing 10000 rows into the synthetic document table part; no timing claimed')
results['unmeasured'] = ['Peak memory', '1k/10k objects and SCC load profiles', 'map generations/bytes performance', 'large rule/parameter profiles', 'runtime query/GetObject/Unload counters']
output.write_text(json.dumps(results, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps({k:dict(reductionPercent=v.get('reductionPercent'),equivalent=v.get('equivalent'),status=v.get('status')) for k,v in results.items() if isinstance(v,dict)}, ensure_ascii=False))
