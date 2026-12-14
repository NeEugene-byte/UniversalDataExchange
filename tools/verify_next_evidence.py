"""Independent checks of stage 5.1 runtime artifacts; never substitutes for 1C execution."""
import argparse
import copy
import hashlib
import json
from pathlib import Path
import xml.etree.ElementTree as ET
import zipfile

ROOT=Path(__file__).resolve().parents[1]

def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))

def diff(a,b,path=''):
    if type(a) is not type(b): return [path]
    if isinstance(a,dict):
        result=[]
        for k in sorted(a.keys()|b.keys()):
            result += diff(a[k],b[k],path+'/'+k) if k in a and k in b else [path+'/'+k]
        return result
    if isinstance(a,list):
        if len(a)!=len(b): return [path]
        return [p for i,(x,y) in enumerate(zip(a,b)) for p in diff(x,y,path+'/'+str(i))]
    return [] if a==b else [path]

def verify(case):
    protocol=(case/'results.txt').read_text(encoding='utf-8-sig')
    assert 'END|PASS|foundation-only' in protocol and 'FAIL' not in protocol
    before=read(case/'n30-before.json'); after=read(case/'n30-after.json')
    expected=copy.deepcopy(before)
    matches=[(i,f) for i,f in enumerate(expected['objects'][0]['fields']) if f['source']=='Наименование']
    assert len(matches)==1
    index,field=matches[0]; assert not field['write']; field['write']=True
    assert diff(expected,after)==[], diff(expected,after)
    changes=diff(before,after); assert changes==[f'/objects/0/fields/{index}/write'],changes
    assert before['targetSchema'] and before['commonParameters'] and len(before['objects'][0]['matchKeys'])>=2
    objects=before['objects']; datasets=[d for o in objects for d in o['datasets']]
    assert any(o['identity']['kind']=='virtual' for o in objects)
    assert any(o['identity']['kind']=='sourceReference' for o in objects)
    assert {'query','auto'} <= {d['provider'] for d in datasets}
    assert any(d.get('referenceMappings') for d in datasets)
    assert any(d.get('parameterBindings') and 'resultIndex' in d and d.get('queryText') for d in datasets)
    assert any(d.get('ownerKeyColumns') and d.get('orderColumn') and d.get('confirmedComplete') for d in datasets)
    packages={}
    for path in case.rglob('*.zip'):
        with zipfile.ZipFile(path) as archive:
            assert archive.testzip() is None,path
            names=archive.namelist(); assert len(names)==len(set(names)),path
            assert all(not n.startswith(('/', '\\')) and '..' not in n.replace('\\','/').split('/') for n in names)
            manifest=ET.fromstring(archive.read('Manifest.xml')); files=manifest.findall('Files/File')
            assert {f.attrib['name'] for f in files} == set(names)-{'Manifest.xml'}
            for f in files:
                data=archive.read(f.attrib['name']); assert len(data)==int(f.attrib['size'])
                assert hashlib.sha256(data).hexdigest()==f.attrib['sha256']
            rules=json.loads(archive.read('Rules.json'))
            for parameter in rules.get('commonParameters',[]):
                if parameter.get('confidential'):
                    assert parameter['mode']=='prompt' and 'value' not in parameter and 'values' not in parameter
                    assert parameter['name'] not in rules.get('parameterSnapshot',{})
        packages[path.relative_to(case).as_posix()]=hashlib.sha256(path.read_bytes()).hexdigest()
    assert len(packages)>=2
    return {'passed':True,'runtime':case.relative_to(ROOT).as_posix(),'canonicalChanges':changes,'complexFixtureRules':len(objects),'independentPackages':packages}

if __name__=='__main__':
    parser=argparse.ArgumentParser(); parser.add_argument('case',type=Path); args=parser.parse_args()
    result=verify(args.case.resolve()); out=args.case/'independent-verification.json'
    out.write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8'); print(json.dumps(result,ensure_ascii=False))
