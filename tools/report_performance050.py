"""Summarize measured protocols, without reclassifying synthetic evidence as BSP."""
import json,re,statistics,hashlib
from pathlib import Path
R=Path(__file__).resolve().parents[1]; O=R/'evidence/performance050'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def summarize(path):
 text=path.read_text(encoding='utf-8-sig'); assert 'END|PASS' in text and 'END|FAIL' not in text
 rows=[dict(version=m[1],objects=int(m[2]),run=int(m[3]),targetMs=int(m[4]),integrityMs=int(m[5]),contractHash=m[6]) for m in re.finditer(r'SCHEMA050\|(before|after)\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|([a-f0-9]+)',text)]
 assert len(rows)==12 and len({r['contractHash'] for r in rows})==1
 decoder=json.JSONDecoder();reports=[]
 for m in re.finditer(r'REPORT050\|',text):reports.append(decoder.raw_decode(text[m.end():].lstrip())[0])
 result=[]
 for count in (10,500):
  for version in ('before','after'):
   group=[r for r in rows if r['objects']==count and r['version']==version]
   indices=[i for i,r in enumerate(rows) if r in group]
   calls={key:statistics.median(sum(m['calls'] for m in reports[i]['metrics'] if m['phase']==key) for i in indices) for key in ('jsonWrite','jsonRead','hash')}
   result.append(dict(objects=count,version=version,targetMedianMs=statistics.median(r['targetMs'] for r in group),integrityMedianMs=statistics.median(r['integrityMs'] for r in group),calls=calls))
 return dict(raw=rows,summary=result,scope='Native no-form exact generated module plus test-only method; separate BSP session NOT RUN; first run and repetitions use fresh parsed metadata context; filesystem cache not flushed')
data=summarize(O/'schema-runtime.txt');(O/'comparison.json').write_text(json.dumps(data,ensure_ascii=False,indent=2),encoding='utf-8')
before=R/'evidence/preparation045/current045-20261216T123704963.txt'
after=R/'evidence/preparation045/current045-20261216T124049518.txt'
small=[]
for version,path in [('before',before),('interim-after',after)]:
 text=path.read_text(encoding='utf-8-sig')
 for count,batch,run,start,total,objects in re.findall(r'BENCH045\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)\|(\d+)',text):small.append(dict(version=version,rows=int(count),batch=int(batch),run=int(run),startMs=int(start),totalMs=int(total),objects=int(objects)))
(O/'preparation-comparison.json').write_text(json.dumps(small,indent=2),encoding='utf-8')
# Restore byte identity of untouched authored files; do not overwrite logical changes.
for p in (R/'src_next').rglob('*.bsl'):
 if 'epf' in p.parts:continue
 b=O/'before-src'/p.relative_to(R/'src_next')
 if b.exists() and p.read_text(encoding='utf-8-sig')==b.read_text(encoding='utf-8-sig') and p.read_bytes()!=b.read_bytes():p.write_bytes(b.read_bytes())
changes=[]
for p in (R/'src_next').rglob('*'):
 if not p.is_file():continue
 b=O/'before-src'/p.relative_to(R/'src_next')
 if not b.exists() or sha(b)!=sha(p):changes.append(p.relative_to(R).as_posix())
(O/'changed-files.json').write_text(json.dumps(changes,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(data['summary'],ensure_ascii=False))
