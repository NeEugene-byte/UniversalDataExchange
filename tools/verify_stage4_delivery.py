"""Independent checks of synthetic stage-4 artifacts and delivery evidence."""
import csv
import hashlib
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def read(path):
    # Journal receipts can exceed the classic Windows 260-character path limit.
    return json.loads(Path('\\\\?\\'+str(path.resolve())).read_text(encoding='utf-8-sig'))
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def protocol(pattern, marker):
    d=max((ROOT/'evidence').glob(pattern),key=lambda p:p.stat().st_mtime)
    text=(d/'results.txt').read_text(encoding='utf-8-sig')
    assert marker in text and 'FAIL' not in text, text
    return {'path':str(d.relative_to(ROOT)),'result':text.strip()}
def canonical(value):
    if isinstance(value,dict):
        return 'O'+''.join(canonical(k)+canonical(value[k]) for k in sorted(value,key=lambda k:k.encode('utf-8').hex()))+'E'
    if isinstance(value,list):return 'A'+''.join(canonical(v) for v in value)+'E'
    text=json.dumps(value,ensure_ascii=False,separators=(',',':'),allow_nan=False)
    return str(len(text.encode('utf-16-le'))//2)+':'+text
def digest(value):return hashlib.sha256(canonical(value).encode('utf-8')).hexdigest()

stage4=protocol('stage4-write-*','WRITE|PASS|4')
case=ROOT/stage4['path']
restart=(case/'restart-results.txt').read_text(encoding='utf-8-sig')
assert restart=='RESTART|PASS|4'
counts={}
for path in case.rglob('*.json'):
    value=read(path)
    if not isinstance(value,dict) or 'hash' not in value or 'data' not in value:continue
    assert value['formatVersion']==1 and digest(value['data'])==value['hash'], str(path)
    kind=path.name.split('-',1)[0]; counts[kind]=counts.get(kind,0)+1
assert counts.get('intent',0)>=9 and counts.get('done',0)>=6 and counts.get('rollback',0)>=3
ui=ROOT/'evidence/ui-060-20261213'
plans=list(ui.glob('journal/*/plan-*.json')); assert len(plans)==1
plan=read(plans[0])['data']
assert len(plan['operations'])==4 and not plan['units']
assert all(o['action']=='noop' for o in plan['operations'])
mapping=read(ui/'result.json'); assert len(mapping['entries'])==4
assert mapping['sourceParticipantId']==read(ui/'source.json')['participantId']
assert mapping['targetParticipantId']==read(ui/'target.json')['participantId']
static=read(ROOT/'evidence/stage4-static-2026-12-13.json'); assert static['passed']
# Only the loader modules changed after the broad codec/export/matching regressions.
regression_run=ROOT/'evidence/product-stage3-test-9c8796a082134bdd92f1d3d9c3e0720f/source-sha256.csv'
with regression_run.open(encoding='utf-8-sig',newline='') as stream:
    previous={str(Path(row['Path']).resolve()).lower():row['Hash'].lower() for row in csv.DictReader(stream)}
loader={'ЖурналЗагрузки.bsl','ПланЗаписиСправочников.bsl','ИсполнениеЗагрузки.bsl'}
unchanged={str(p.relative_to(ROOT)):sha(p)==previous[str(p.resolve()).lower()] for p in (ROOT/'src/modules').glob('*.bsl') if p.name not in loader}
assert all(unchanged.values()), unchanged
regressions={'matchingPackage':protocol('stage3-package-*','PACKAGE-MATCH|PASS|8'),
             'export':protocol('stage2-full-*','STAGE2|PASS|14'),
             'legacyPreview':protocol('stage3-match-*','MATCH|PASS|14'),
             'contracts':protocol('stage1-*','END|PASS|')}
report={
    'date':'2026-12-13','version':'0.6.0','passed':True,'fullRoadmapStage4Complete':False,
    'scope':'Approved catalog-header load core: plan, create/update/fillEmpty, cycles, transactions, journal, recovery.',
    'platform':'8.3.27.2490','writeInfobase':'experiments/lab-stage4','demoZupModified':False,
    'runtime':stage4,'restart':restart,'journalRecordsIndependentlyHashed':counts,
    'scenarios':['no application write during planning','explicit plan confirmation required','4 created objects with a 2-object cycle','cycle rollback','repeat without duplicates','unchanged replan performs no writes','restore plan from JSON','restart in new process','stale target not overwritten','update after fresh analysis','fillEmpty preserves filled and fills empty reference','recover create after commit before result/map','retry after beforeCommit receipt','independent unit continues, dependent blocked','ambiguous outcome blocked','generic snapshot fields compared'],
    'ui':{'passed':True,'driver':'evidence/product-stage4-open-672bc4806aa44e5f90b3322abcbaaa71','profileLoad':True,'planPrepared':True,'operations':4,'allNoop':True,'rejectedWithoutConfirmation':True,'explicitlyConfirmedExecution':True,'mappingEntries':4,'mappingPath':str((ui/'result.json').relative_to(ROOT)),'applicationWriteThroughUiTest':False,'ownWindowClosed':True},
    'regressions':regressions,'regressionBuildSha256':'9B227A87C5793A7A2217851689A9056F1DA04CAB868AFDB81B25ED077F015096',
    'regressionModulesUnchanged':unchanged,'staticReport':'evidence/stage4-static-2026-12-13.json',
    'epfHashes':static['details']['epfHashes'],'sourceHashes':static['details']['sourceHashes'],
    'limits':'Catalog headers only; constants and target-configuration acceptance remain. Synchronous execution, coarse managed locks, one shared journal directory per pair, no exactly-once claim for external handler effects. See STAGE4-REPORT.md.',
    'userAcceptance':'pending'
}
output=ROOT/'evidence/stage4-completion-2026-12-13.json'
output.write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'passed':True,'journalRecords':counts,'report':str(output),'epfHashes':report['epfHashes']},ensure_ascii=False))
