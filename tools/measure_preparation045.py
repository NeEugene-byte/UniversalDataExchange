"""Summarize measured timings; verify native equivalence outputs against files."""
import hashlib
import json
import re
import statistics
from pathlib import Path
from generate_next import ROOT

OUT=ROOT/'evidence/preparation045'
def text(p): return p.read_text(encoding='utf-8-sig')
def read(p): return json.loads(text(p))
def decode_blocks(s,marker):
    return [json.JSONDecoder().raw_decode(t)[0] for t in s.split(marker)[1:]]
result=dict(platform='8.3.27.2490',mode='own synthetic file infobase; BeforeStart native driver; no forms',
            input='20 / 200 real synthetic documents × 4 table rows + one virtual query document',partLimit=2097152,
            repeats=3,batchSizes=[10,50],osCache='not flushed; no OS-cold claim',
            instance='one EPF object per process; schema warmed by project creation; preparation checks reread the saved schema',
            timing='start + all core continuations; excludes fixture/project creation, form, temporary storage and on-demand technical report',
            builds=read(OUT/'measured-build.json'),measurements={},equivalence=[])
for version,name in [('baseline','baseline045'),('current','current045')]:
    s=text(OUT/f'{name}.txt'); assert f'END|PASS|{name}' in s
    rows=[dict(zip(('documents','batch','repeat','initializationMs','totalMs','objects'),map(int,r))) for r in re.findall(r'^BENCH045\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)',s,re.M)]
    assert len(rows)==12
    medians={f'{n}/{b}':statistics.median(r['totalMs'] for r in rows if r['documents']==n and r['batch']==b) for n in (20,200) for b in (10,50)}
    assert all(r['objects']==r['documents']+1 for r in rows)
    result['measurements'][version]=dict(samples=rows,medianTotalMs=medians)
    if version=='current':
        reports=decode_blocks(s,'METRICS045|'); assert len(reports)==12
        result['technicalReports']=reports
        result['measurementOverhead']='Included in current core times. Preoptimization instrumented profile: 26460 ms for 200 documents/batch50 vs baseline median 25020 ms; a single observation, not an overhead confidence interval.'
result['changePercent']={key:round(100*(value/result['measurements']['baseline']['medianTotalMs'][key]-1),2) for key,value in result['measurements']['current']['medianTotalMs'].items()}
s=text(OUT/'regress045.txt'); assert 'END|PASS|regress045' in s and 'EQUIVALENCE045|PASS|' in s
for version,directory,tail in re.findall(r'^EQUIVALENCE045\|(baseline|current)\|([^|\r\n]+)\|([^\r\n]*)',s,re.M):
    start=s.index(f'EQUIVALENCE045|{version}|{directory}|')+len(f'EQUIVALENCE045|{version}|{directory}|')
    parts=json.JSONDecoder().raw_decode(s[start:])[0]
    folder=Path(directory); files=list(folder.rglob('*'))
    for p in parts:
        f=folder/'contents'/p['name']; assert f.stat().st_size==p['size']; assert hashlib.sha256(f.read_bytes()).hexdigest()==p['sha256'].lower()
    result['equivalence'].append(dict(version=version,parts=parts,intermediateFiles=sum(f.is_file() for f in files),diskBytes=sum(f.stat().st_size for f in files if f.is_file())))
assert len(result['equivalence'])==2 and result['equivalence'][0]['parts']==result['equivalence'][1]['parts']
result['memory']={}
for version,mode in [('baseline','baselineprofile045'),('current','profile045')]:
    runs=list((ROOT/'evidence').glob(f'stage53-preparation045-{mode}-*/result.json'))
    runs=[p for p in runs if read(p).get('memoryMeasured') and read(p).get('exitCode')==0]
    p=max(runs,key=lambda p:p.stat().st_mtime_ns); d=read(p)
    result['memory'][version]=dict(peakWorkingSetBytes=d['peakWorkingSetBytes'],sampledPeakPrivateBytes=d['sampledPeakPrivateBytes'],samples=d['memorySamples'],scope=d['memoryScope'],source=p.relative_to(ROOT).as_posix())
result['notRun']=['managed form performance/acceptance','real ZUP','client-server','OS cold cache','true background worker','server-cluster memory']
(OUT/'measurements.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({k:result[k] for k in ('changePercent','memory','equivalence')},ensure_ascii=False))
