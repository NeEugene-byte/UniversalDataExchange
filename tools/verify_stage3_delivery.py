"""Verify the tested 0.5.0 artifacts and record an evidence index, without 1C."""
import hashlib
import json
from pathlib import Path
import xml.etree.ElementTree as ET
import zipfile

ROOT=Path(__file__).resolve().parents[1]
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))
def protocol(pattern, marker):
    directory=max((ROOT/'evidence').glob(pattern),key=lambda p:p.stat().st_mtime)
    text=(directory/'results.txt').read_text(encoding='utf-8-sig')
    assert marker in text and 'FAIL' not in text, text
    return {'path':str(directory.relative_to(ROOT)), 'results':text.strip()}

stage3=protocol('stage3-package-*','PACKAGE-MATCH|PASS|8')
stage2=protocol('stage2-full-*','STAGE2|PASS|14')
legacy=protocol('stage3-match-*','MATCH|PASS|14')
contracts=protocol('stage1-*','END|PASS|')
restart=(ROOT/contracts['path']/'restart.txt').read_text(encoding='utf-8-sig')
assert 'S09|PASS|' in restart
static=read(ROOT/'evidence/stage3-complete-static-2026-12-13.json')
assert static['passed']
core=(ROOT/'src/modules/Основа.bsl').read_text(encoding='utf-8-sig')
assert 'Возврат "0.5.0";' in core
packages=[]
for path in sorted((ROOT/stage3['path']).glob('*.zip')):
    with zipfile.ZipFile(path) as archive:
        assert archive.testzip() is None
        assert len(archive.namelist())==len(set(archive.namelist()))
        manifest=ET.fromstring(archive.read('Manifest.xml'))
        members=manifest.find('Files').findall('File')
        assert {m.attrib['name'] for m in members}==set(archive.namelist())-{'Manifest.xml'}
        for member in members:
            name=member.attrib['name']; data=archive.read(name)
            assert len(data)==int(member.attrib['size'])
            assert hashlib.sha256(data).hexdigest()==member.attrib['sha256']
            assert int(member.attrib['records'])>=0
            if name.endswith('.xml'): ET.fromstring(data)
            else: json.loads(data.decode('utf-8-sig'))
    packages.append({'path':str(path.relative_to(ROOT)),'sha256':sha(path)})
assert packages
ui=ROOT/'evidence/ui-050-20261213'
mapping=read(ui/'confirmed.json')
assert len(mapping['entries'])==8
assert mapping['sourceParticipantId']==read(ui/'source.json')['participantId']
assert mapping['targetParticipantId']==read(ui/'target.json')['participantId']
keys={(e['source']['type'],e['source']['uuid']) for e in mapping['entries']}
assert len(keys)==8
expected=read(ROOT/stage3['path']/'confirmed.mappings.json')
assert mapping==expected
metrics=read(ROOT/stage3['path']/'metrics.json')
assert metrics['queries']==8 and metrics['keyBatches']==5
report={
    'date':'2026-12-13','version':'0.5.0','passed':True,
    'stage3Scope':'Catalog-header packets and matching references of Catalog/Document/CharacteristicPlan/AccountPlan. Later write adapters and full V1 acceptance remain.',
    'platform':'8.3.27.2490','environment':'own synthetic file infobase, managed application',
    'runtime':{'package':stage3,'exportRegression':stage2,'legacyPreviewRegression':legacy,'contracts':contracts,'profileRestart':restart.strip()},
    'basePackageMetrics':metrics,
    'assertedRuntimeScenarios':['401 source rows use 3 key batches and 3 engine queries','all automatic many-to-one members blocked','key cycle waits','UUID versus key conflict','stale saved mapping','manual many-to-one allowed only with matchOnly','reference composite key fixed point','receiver rules invalidate analysis','missing target field blocked, explicit exclusion accepted','TypeDescription roundtrip','mapped empty reference type','mapped enum value','confirmed mapping reuse'],
    'ui':{'passed':True,'driver':'evidence/product-open-dac6fc6a6a4a44f5a557a1e34f804d09','profileLoad':True,'packageAnalysisRows':8,'metadataMapViewed':True,'confirmUnambiguous':True,'savedMappingEntries':8,'mappingPath':str((ui/'confirmed.json').relative_to(ROOT)),'mappingSha256':sha(ui/'confirmed.json'),'ownWindowClosed':True,'allUiCombinationsTested':False},
    'independentPackageIntegrity':packages,
    'staticReport':'evidence/stage3-complete-static-2026-12-13.json',
    'epfHashes':static['details']['epfHashes'],'sourceHashes':static['details']['sourceHashes'],
    'normativeHashes':static['details']['normativeHashes'],
    'applicationWrites':False,'demoZupUsedInThisStage':False,'userAcceptance':'pending',
    'limitations':'No application load/plan execution, no full document/register/accounting adapters, no production or server/web/large-volume acceptance. See docs/STAGE3-REPORT.md.'
}
path=ROOT/'evidence/stage3-completion-2026-12-13.json'
path.write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'passed':True,'report':str(path),'uiMappings':8,'epfHashes':report['epfHashes']},ensure_ascii=False))
