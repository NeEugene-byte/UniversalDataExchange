"""Validate the persisted segmented-2 projection against real synthetic fragments."""
import hashlib
import json
from collections import defaultdict
from generate_next import ROOT
import verify_feedback_evidence as validator
from verify_loading import canonical

def read(p):
    value=json.loads(p.read_text(encoding='utf-8-sig'))
    if set(value)=={'formatVersion','data','sha256'}:
        assert value['formatVersion']==1
        assert hashlib.sha256(canonical(value['data']).encode('utf-8')).hexdigest()==value['sha256']
        return value['data']
    return value
base=ROOT/'evidence/stage6-7-registrar-feedback007-027-01'
roots=[p for p in base.glob('metadata-*') if p.is_dir() and not p.name.endswith('-baseline')]
root=max(roots,key=lambda p:p.stat().st_mtime_ns)
header=max(root.glob('Metadata/*/schema-*.json'),key=lambda p:p.name)
doc=read(header)
schema=read(ROOT/'src_next/schemas/project-schema.schema.json')
original=validator.SCHEMA
validator.SCHEMA=schema
validator.validate(doc,schema)
directory=root/doc['directory']
names=set(); reverse=defaultdict(set)
for part in doc['indexParts'].values():
    raw=(directory/part['file']).read_bytes()
    assert len(raw)==part['bytes'] and hashlib.sha256(raw).hexdigest()==part['sha256']
    for name,entry in read(directory/part['file']).items():
        validator.validate(entry,schema['$defs']['fragment'])
        validator.validate(entry,schema['$defs']['projection'])
        assert name==entry['name'] and name not in names
        names.add(name)
        raw=(directory/entry['file']).read_bytes()
        assert len(raw)==entry['bytes'] and hashlib.sha256(raw).hexdigest()==entry['sha256']
        obj=read(directory/entry['file'])['object']
        assert entry['name']==obj['name'] and entry['kind']==obj['kind']
        assert entry['recorders']==obj.get('recorders',[])
        assert entry['tableParts']==[dict(name=p['name']) for p in obj.get('tableParts',[])]
        assert entry['independent']==(obj['kind']=='InformationRegister' and not obj.get('recorders',[]))
        if obj['kind'] in {'InformationRegister','AccumulationRegister'}:
            for recorder in obj.get('recorders',[]): reverse[recorder].add(name)
assert len(names)==doc['objectsCount']
assert dict(reverse)=={k:set(v) for k,v in doc['recorderIndex'].items()}
validator.SCHEMA=original
result=dict(passed=True,root=str(root.relative_to(ROOT)),schema=str(header.relative_to(ROOT)),objects=len(names),indexParts=len(doc['indexParts']),recorderDocuments=len(reverse),revision=doc['revision'],scope='persisted synthetic schema only; no managed forms')
(ROOT/'evidence/feedback027/schema.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False))
