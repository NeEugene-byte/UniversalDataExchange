"""Independent integrity check and evidence index for the 0.4.0 delivery."""
import hashlib
import json
from pathlib import Path
import xml.etree.ElementTree as ET
import zipfile

ROOT = Path(__file__).resolve().parents[1]
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
def latest(pattern):
    return max((ROOT/'evidence').glob(pattern), key=lambda p:p.stat().st_mtime)
def protocol(pattern, marker):
    directory = latest(pattern)
    result = (directory/'results.txt').read_text(encoding='utf-8-sig')
    assert marker in result and 'FAIL' not in result, result
    return {'directory': str(directory.relative_to(ROOT)), 'results':result.strip()}

stage2 = protocol('stage2-full-*', 'STAGE2|PASS|14')
stage1 = protocol('stage1-*', 'END|PASS|')
restart = (ROOT/stage1['directory']/'restart.txt').read_text(encoding='utf-8-sig')
assert 'S09|PASS|' in restart
matching = protocol('stage3-match-*', 'MATCH|PASS|14')
zup = protocol('stage2-zup-*', 'ZUP|PASS|3')
ui_directory = ROOT/'evidence/stage2-ui-input-5b55b5db-1648-4b82-b5c5-90a778551c2b'
packages = sorted((ROOT/stage2['directory']).glob('*.zip'))
packages += sorted((ROOT/zup['directory']).glob('*.zip'))
packages.append(ui_directory/'result.exchange.zip')
integrity = []
for path in packages:
    with zipfile.ZipFile(path) as archive:
        assert archive.testzip() is None
        assert len(archive.namelist()) == len(set(archive.namelist()))
        manifest = ET.fromstring(archive.read('Manifest.xml'))
        members = manifest.find('Files').findall('File')
        assert {m.attrib['name'] for m in members} == set(archive.namelist())-{'Manifest.xml'}
        records = {}
        for member in members:
            name = member.attrib['name']
            payload = archive.read(name)
            assert len(payload) == int(member.attrib['size'])
            assert hashlib.sha256(payload).hexdigest() == member.attrib['sha256']
            records[name] = int(member.attrib['records'])
            if name.endswith('.xml'):
                ET.fromstring(payload)
            else:
                json.loads(payload.decode('utf-8-sig'))
        integrity.append({'path':str(path.relative_to(ROOT)), 'sha256':sha(path), 'records':records})
assert len(packages) >= 8
static = json.loads((ROOT/'evidence/stage2-complete-static-2026-12-13.json').read_text(encoding='utf-8'))
assert static['passed']
report = {
    'date':'2026-12-13', 'version':'0.4.0', 'stage2Completed':True,
    'platform':'8.3.27.2490', 'runtime':{'stage2':stage2,'contracts':stage1,'profileRestart':restart.strip(),'matching':matching,'zup':zup},
    'zupDriver':{'directory':'evidence/product-stage2-zup-56ff9756dfef44d687414c373f61eddd','status':'timeout-process-not-stopped','functionalResult':'ZUP|PASS|3','applicationWrites':False},
    'ui':{'passedOnBuild':'919A97F3770E9C9153D8DCE484ECCC6981B37E039E476599DFE7EAE3644CAC2A','profilesOpened':True,'treeRestored':True,'asynchronousPreparationReady':True,'noOutputBeforeConfirmation':True,'publishedAfterConfirmation':True,'objects':1,'references':6,'parts':1,'finalBuildFullUiRerun':False,'laterChanges':'Confirmation button moved above composition; standalone schema command and tree flag restoration checked by runtime suite.'},
    'packageIntegrity':integrity, 'staticReport':'evidence/stage2-complete-static-2026-12-13.json',
    'sourceHashes':static['details']['sourceHashes'], 'epfHashes':static['details']['epfHashes'],
    'limitations':'File-base managed application. No business import, no complete stage 3, no large-volume/server/web acceptance. See docs/STAGE2-REPORT.md.'
}
output = ROOT/'evidence/stage2-completion-2026-12-13.json'
output.write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'passed':True,'packages':len(packages),'report':str(output),'epfHashes':report['epfHashes']},ensure_ascii=False))
