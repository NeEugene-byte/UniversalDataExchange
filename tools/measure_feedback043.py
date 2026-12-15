"""Summarize real native measurements; instrumented probes are explicitly separate."""
import json
import re
import statistics
from generate_next import ROOT

out = ROOT / 'evidence/feedback040'
result = dict(platform='8.3.27.2490', mode='synthetic file databases; native BeforeStart server driver',
              selectedRules=1, selectedKind='Enum', osCache='not flushed',
              coldDefinition='fresh external processor per repeat; same application process; explicit passport read before routes; schema re-read within each diagnostic call',
              warmDefinition='same processor, second sequence; no cache shared across diagnostic operations',
              routes={'1': 'selected enum', '2': 'all configured rules (one enum)', '3': 'full final gate'}, schemas={})
for size in ('small', 'large'):
    folder = ROOT / f'evidence/stage6-7-registrar-feedback040-{size}-01'
    schema = {}
    for version, mode in [('baseline', 'baseline040'), ('current', 'current040')]:
        text = (folder / f'{mode}.txt').read_text(encoding='utf-8-sig')
        assert f'END|PASS|{mode}' in text
        count, path = re.search(r'^SCHEMA\|(\d+)\|([^\r\n]+)', text, re.M).groups()
        root = __import__('pathlib').Path(path)
        rows = [dict(zip(('repeat', 'temperature', 'route', 'ms', 'passportMs'), map(int, match)))
                for match in re.findall(r'^BENCH043\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)', text, re.M)]
        assert len(rows) == 18
        medians = {f'{route}-{temperature}': statistics.median(r['ms'] for r in rows if r['route'] == route and r['temperature'] == temperature)
                   for route in (1, 2, 3) for temperature in (1, 2)}
        schema[version] = dict(objects=int(count), jsonBytes=sum(p.stat().st_size for p in (root / 'Metadata').rglob('*.json')),
                               samples=rows, medianMs=medians, source=(folder / f'{mode}.txt').relative_to(ROOT).as_posix())
    text = (folder / 'probe043.txt').read_text(encoding='utf-8-sig')
    assert 'END|PASS|probe043' in text
    probes = [dict(version=v, repeat=int(repeat), route=int(route), **json.loads(data))
              for v, repeat, route, data in re.findall(r'COUNTERS043\|(baseline|current)\|(\d+)\|(\d+)\|(\{.*?\})', text, re.S)]
    assert len(probes) == 18
    schema['instrumentedSamples'] = probes
    schema['probeNote'] = 'Build-only copies of exact baseline/current object modules with local accessCounters attachment and phase timers; not shipping EPFs and not substituted for native end-to-end times.'
    schema['probeMedians'] = {f'{version}-{route}': {key: statistics.median(p[key] for p in probes if p['version'] == version and p['route'] == route)
                                               for key in ('indexReads', 'contractReads', 'deserializations', 'initialMs', 'integrityMs', 'rulesMs', 'indexReadMs', 'contractReadMs', 'fileCheckMs', 'parseMs', 'snapshotMs')}
                             for version in ('baseline', 'current') for route in (1, 2, 3)}
    result['schemas'][size] = schema
result['notRun'] = ['managed form refresh/painting', 'full ZUP scheme', 'client-server', 'OS cold cache', 'nonempty diagnostic snapshot scaling']
(out / 'measurements043.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
for size, s in result['schemas'].items():
    print(size, 'baseline', s['baseline']['medianMs'], 'current', s['current']['medianMs'], 'manualCounters', s['probeMedians']['current-1'])
