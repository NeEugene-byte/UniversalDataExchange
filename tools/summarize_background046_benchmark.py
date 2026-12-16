import json,re,statistics
from pathlib import Path
R=Path(__file__).resolve().parents[1];out=R/'evidence/background046/benchmark'
raw={}
for tag,mode in [('045','baselineprofile045'),('046','profile045')]:
 rows=[]
 for trial in range(1,4):
  p=out/f'{mode}-trial{trial}.txt';s=p.read_text(encoding='utf-8-sig');assert 'END|FAIL' not in s
  m=re.search(r'BENCH045\|200\|50\|1\|(\d+)\|(\d+)\|201',s);assert m,p
  folders=list((R/'evidence').glob(f'stage53-background046-bench-{mode}-{trial}-*'));assert len(folders)==1,folders
  native=json.loads((folders[0]/'result.json').read_text(encoding='utf-8-sig'));assert native['exitCode']==0 and native['memoryMeasured']
  (out/f'{mode}-trial{trial}-platform.json').write_text(json.dumps(native,ensure_ascii=False,indent=2),encoding='utf-8')
  rows.append(dict(trial=trial,initializationMs=int(m[1]),totalMs=int(m[2]),objects=201,protocol=p.name,peakWorkingSetBytes=native['peakWorkingSetBytes'],sampledPeakPrivateBytes=native['sampledPeakPrivateBytes'],memorySamples=native['memorySamples']))
 raw[tag]=dict(runs=rows,medianTotalMs=statistics.median(x['totalMs'] for x in rows),medianInitializationMs=statistics.median(x['initializationMs'] for x in rows),medianPeakWorkingSetBytes=statistics.median(x['peakWorkingSetBytes'] for x in rows))
result=dict(scope='synchronous preparation only; no forms or BSP execution',documents=200,tablePartRows=800,virtualQueryRows=1,batchSize=50,partLimitBytes=2097152,
 runs=raw,changePercent=round((raw['046']['medianTotalMs']/raw['045']['medianTotalMs']-1)*100,2),
 limitations='Three trials each; alternating order; OS cache not reset; schema warmed by project creation. Timings exclude fixture/project creation, form, temporary job storage between calls and report serialization. New reserve/workspace overhead included. Memory is process-wide peak including fixture/project creation, sampled once a second; not isolated phase or cluster memory. Not a real ZUP or background performance claim.')
(out/'measurements.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8');print(json.dumps(result,ensure_ascii=False))
