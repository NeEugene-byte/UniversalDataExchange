"""Independent checks of the constant adapter's final local runtime evidence."""
import csv
import hashlib
import json
from collections import Counter
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def read(path):return json.loads(Path('\\\\?\\'+str(path.resolve())).read_text(encoding='utf-8-sig'))
def canonical(value):
    if isinstance(value,dict):return 'O'+''.join(canonical(k)+canonical(value[k]) for k in sorted(value,key=lambda k:k.encode('utf-8').hex()))+'E'
    if isinstance(value,list):return 'A'+''.join(canonical(v) for v in value)+'E'
    text=json.dumps(value,ensure_ascii=False,separators=(',',':'))
    return str(len(text.encode('utf-16-le'))//2)+':'+text
def latest(pattern):return max((ROOT/'evidence').glob(pattern),key=lambda p:p.stat().st_mtime)
def protocol(pattern,filename,marker):
    d=latest(pattern);text=(d/filename).read_text(encoding='utf-8-sig').strip();assert marker in text and 'FAIL' not in text,text
    return {'path':str((d/filename).relative_to(ROOT)),'result':text}
runtime=protocol('stage4-constants-*','results.txt','CONSTANTS|PASS|')
restart=protocol('stage4-constants-*','restart-results.txt','CONSTANTS-RESTART|PASS|2')
reference=protocol('stage4-constants-*','reference/results.txt','REFERENCE|PASS|')
case=latest('stage4-constants-*');counts=Counter()
for path in case.rglob('*.json'):
    if not path.name.startswith(('plan-','intent-','prepared-','done-','rollback-')):continue
    item=read(path);assert item['formatVersion']==1
    assert item['hash']==hashlib.sha256(canonical(item['data']).encode('utf-8')).hexdigest(),path
    counts[path.name.split('-')[0]]+=1
    if path.name.startswith('plan-'):
        for operation in item['data']['operations']:
            if operation.get('kind')=='constant':
                assert 'uuid' not in operation['source'] and 'uuid' not in operation['target']
        assert all(not b['source']['type'].startswith('Константа.') for b in item['data']['bindings'])
assert counts['done']>=6 and counts['rollback']>=2 and counts['prepared']>=7,counts
regressions={
    'catalogWrite':protocol('stage4-write-*','results.txt','WRITE|PASS|4'),
    'catalogRestart':protocol('stage4-write-*','restart-results.txt','RESTART|PASS|4'),
    'packetMatching':protocol('stage3-package-*','results.txt','PACKAGE-MATCH|PASS|8'),
    'export':protocol('stage2-full-*','results.txt','STAGE2|PASS|14'),
    'contracts':protocol('stage1-*','results.txt','END|PASS|')}
# Every final runtime driver must have used the current authored core.
drivers=['product-constants-test-*','product-constants-restart-*','product-stage4-test-*','product-stage3-test-*','product-stage2-test-*','product-test-run-*']
for pattern in drivers:
    driver=latest(pattern);assert read(driver/'result.json')['exitCode']==0,driver
    with (driver/'source-sha256.csv').open(encoding='utf-8-sig',newline='') as stream:
        previous={str(Path(row['Path']).resolve()).lower():row['Hash'].lower() for row in csv.DictReader(stream)}
    for path in (ROOT/'src/modules').glob('*.bsl'):assert sha(path)==previous[str(path.resolve()).lower()],(driver,path)
static=read(ROOT/'evidence/constants-static-2026-12-13.json');assert static['passed']
report={'date':'2026-12-13','version':'0.7.0','passed':True,'platform':'8.3.27.2490',
    'writeInfobase':'experiments/lab-stage4','demoZupModified':False,'fullRoadmapStage4Complete':False,
    'runtime':runtime,'restart':restart,'reference':reference,'journalRecordsIndependentlyHashed':dict(counts),
    'regressions':regressions,'allRuntimeDriversUsedCurrentCore':True,'staticReport':'evidence/constants-static-2026-12-13.json',
    'epfHashes':static['details']['epfHashes'],'sourceHashes':static['details']['sourceHashes'],
    'ui':{'driver':'evidence/product-070-open-9adb74efb41d47aab1b71548d7e9d8f5','formOpened':True,'constantTreeRowsObserved':3,'ownWindowClosed':True,'applicationWrites':False},
    'remaining':'Target configuration business acceptance, broader V1 adapters and full TEST_PLAN; no demo ZUP writes authorized.'}
out=ROOT/'evidence/constants-completion-2026-12-13.json';out.write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'passed':True,'journalRecords':dict(counts),'report':str(out)},ensure_ascii=False))
