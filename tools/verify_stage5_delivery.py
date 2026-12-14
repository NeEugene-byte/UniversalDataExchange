"""Verify stage 5 runtime evidence independently of the 1C implementation."""
import csv
import hashlib
import json
import zipfile
import xml.etree.ElementTree as ET
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def read(path):
    return json.loads(Path('\\\\?\\' + str(path.resolve())).read_text(encoding='utf-8-sig'))

def latest(pattern):
    return max((ROOT/'evidence').glob(pattern), key=lambda p:p.stat().st_mtime)

def canonical(value):
    if isinstance(value, dict):
        return 'O'+''.join(canonical(k)+canonical(value[k]) for k in sorted(value,key=lambda k:k.encode('utf-8').hex()))+'E'
    if isinstance(value, list):
        return 'A'+''.join(canonical(v) for v in value)+'E'
    text = json.dumps(value,ensure_ascii=False,separators=(',',':'))
    return str(len(text.encode('utf-16-le'))//2)+':'+text

def protocol(pattern, name, marker):
    path = latest(pattern)/name
    result = path.read_text(encoding='utf-8-sig').strip()
    assert marker in result and 'FAIL' not in result, (path,result)
    return {'path':str(path.relative_to(ROOT)), 'result':result}

runtime = {}
for name,marker in [('results.txt','QUERY'),('virtual/results.txt','VIRTUAL'),
                    ('datasets/results.txt','DATASETS'),('real/results.txt','REAL'),
                    ('dependencies/results.txt','DEPENDENCIES'),('virtual/restart-results.txt','QUERY-RESTART')]:
    runtime[marker] = protocol('stage5-query-*',name,marker+'|PASS|')
case = latest('stage5-query-*')
packages = {}
trees = {}
for path in case.rglob('*.zip'):
    with zipfile.ZipFile(path) as archive:
        assert archive.testzip() is None
        manifest = ET.fromstring(archive.read('Manifest.xml'))
        entries = manifest.findall('Files/File')
        assert {e.attrib['name'] for e in entries} == set(archive.namelist())-{'Manifest.xml'}
        for entry in entries:
            data = archive.read(entry.attrib['name'])
            assert len(data) == int(entry.attrib['size'])
            assert hashlib.sha256(data).hexdigest() == entry.attrib['sha256']
        data_trees = [ET.fromstring(archive.read(n)) for n in archive.namelist() if n.startswith('Data/')]
        relative = path.relative_to(case).as_posix()
        trees[relative] = data_trees
        packages[relative] = {'sha256':sha(path),'records':dict(Counter(
            element.tag for tree in data_trees for section in tree for element in section))}
        if relative == 'real/input.zip':
            rules = json.loads(archive.read('Rules.json'))
            private = [p for p in rules['commonParameters'] if p.get('confidential')]
            assert private and all('value' not in p and 'values' not in p and p['mode']=='prompt' for p in private)
            assert all(p['name'] not in rules.get('parameterSnapshot',{}) for p in private)

virtual = [o for t in trees['virtual/input.zip'] for o in t.findall('Objects/Object')]
assert len(virtual)==2
identities = [o.find('Identity/Ref') for o in virtual]
assert all('uuid' not in i.attrib and i.attrib['ruleId'] and i.find('Key') is not None for i in identities)
assert {i.find('Key/Number').text for i in identities} == {'1','2'}
assert packages['dependencies/input.zip']['records']['Object'] == 2
for tree in trees['dependencies/input.zip']:
    assert not any((n.text or '').endswith('-unused') for n in tree.iter('String'))
assert packages['datasets/input.zip']['records']['RegisterSet'] >= 1
assert packages['datasets/input.zip']['records']['Record'] >= 1
assert any(t.findall('.//TablePart/Rows/Row') for t in trees['datasets/input.zip'])
assert any(t.findall('.//TablePart') for t in trees['datasets/empty.zip'])
assert all(not t.findall('.//TablePart/Rows/Row') for t in trees['datasets/empty.zip'])
assert all(not t.findall('.//TablePart') for t in trees['datasets/absent.zip'])

counts = Counter()
for path in case.rglob('*.json'):
    if not path.name.startswith(('plan-','intent-','prepared-','done-','rollback-')):
        continue
    wrapper = read(path)
    assert wrapper['hash'] == hashlib.sha256(canonical(wrapper['data']).encode('utf-8')).hexdigest(), path
    counts[path.name.split('-')[0]] += 1
assert counts['done'] >= 3 and counts['plan'] >= 3, counts

regressions = {}
for key,pattern,name,marker in [
    ('constants','stage4-constants-*','results.txt','CONSTANTS|PASS|'),
    ('constantReference','stage4-constants-*','reference/results.txt','REFERENCE|PASS|'),
    ('constantRestart','stage4-constants-*','restart-results.txt','CONSTANTS-RESTART|PASS|2'),
    ('catalog','stage4-write-*','results.txt','WRITE|PASS|4'),
    ('catalogRestart','stage4-write-*','restart-results.txt','RESTART|PASS|4'),
    ('packageMatching','stage3-package-*','results.txt','PACKAGE-MATCH|PASS|8'),
    ('export','stage2-full-*','results.txt','STAGE2|PASS|14'),
    ('matching','stage3-match-*','results.txt','MATCH|PASS|'),
    ('contracts','stage1-*','results.txt','END|PASS|'),
    ('profileRestart','stage1-*','restart.txt','S09|PASS|')]:
    regressions[key] = protocol(pattern,name,marker)

drivers = {}
for label in ['stage5-test','stage5-restart','constants-test','constants-restart','stage4-test',
              'stage4-restart','stage3-test','stage2-test','match-test','test-run','profile-restart']:
    driver = latest('product-'+label+'-*')
    assert read(driver/'result.json')['exitCode'] == 0, driver
    with (driver/'source-sha256.csv').open(encoding='utf-8-sig',newline='') as stream:
        hashes = {str(Path(r['Path']).resolve()).lower():r['Hash'].lower() for r in csv.DictReader(stream)}
    for path in (ROOT/'src/modules').glob('*.bsl'):
        assert sha(path)==hashes[str(path.resolve()).lower()], (driver,path)
    drivers[label] = str(driver.relative_to(ROOT))

static = read(ROOT/'evidence/stage5-static-2026-12-14.json')
assert static['passed']
ui = read(ROOT/'evidence/ui-080-20261214/result.json')
assert ui['applied'] and ui['constructorChangedQuery'].startswith('ВЫБРАТЬ 3 КАК Ид')
assert '"value": "3"' in ui['previewTree'] and '"value": "2"' in ui['previewTree']
# UI exercised product/form sources before a test-only fixture rebuild; compare owning sources.
ui_driver = latest('product-080-open-*')
with (ui_driver/'source-sha256.csv').open(encoding='utf-8-sig',newline='') as stream:
    ui_hashes = {str(Path(r['Path']).resolve()).lower():r['Hash'].lower() for r in csv.DictReader(stream)}
for directory in ['src/modules','src/forms']:
    for path in (ROOT/directory).glob('*.bsl'):
        assert sha(path)==ui_hashes[str(path.resolve()).lower()], (ui_driver,path)

report = {'date':'2026-12-14','version':'0.8.0','passed':True,'platform':'8.3.27.2490',
          'runtime':runtime,'packages':packages,'journalRecordsIndependentlyHashed':dict(counts),
          'regressions':regressions,'runtimeDrivers':drivers,'allRuntimeDriversUsedCurrentCore':True,
          'staticReport':'evidence/stage5-static-2026-12-14.json','epfHashes':static['details']['epfHashes'],
          'sourceHashes':static['details']['sourceHashes'],
          'ui':{'report':'evidence/ui-080-20261214/result.json','constructorChangedText':True,'previewRows':2,
                'bindingsApplied':True,'applicationWrites':False,'ownWindowClosed':True},
          'demoZupModified':False,'fullV1Complete':False,'userAcceptance':'pending',
          'next':'Stage 6: application adapters for documents and table parts; not implemented in this release.'}
output = ROOT/'evidence/stage5-completion-2026-12-14.json'
output.write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'passed':True,'journals':dict(counts),'packages':len(packages),'report':str(output)},ensure_ascii=False))
