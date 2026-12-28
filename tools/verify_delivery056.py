"""Read-only independent delivery closure: hashes, source identity, ZIP CRC, exact runtime evidence."""
import hashlib,json
from zipfile import ZipFile
from generate_next import ROOT,NAME
sha=lambda b:hashlib.sha256(b).hexdigest()
p=ROOT/'releases/stages7-9-056-20261226-01'
release=json.loads((p/'release.json').read_text(encoding='utf-8-sig'))
summary=json.loads((p/'verification/summary.json').read_text(encoding='utf-8-sig'))
assert release['sha256']==summary['productSha256']==sha((p/'UDE-Next.epf').read_bytes())
assert release['fullV1Complete'] is False and summary['userAcceptance']=='NOT RUN'
manifest={n:h for h,n in (s.split('  ',1) for s in (p/'SHA256SUMS.txt').read_text(encoding='utf-8').splitlines())}
assert set(manifest)=={f.relative_to(p).as_posix() for f in p.rglob('*') if f.is_file() and f.name!='SHA256SUMS.txt'}
for n,h in manifest.items():assert sha((p/n).read_bytes())==h,n
for f in [p/'UDE-Next-056-source.zip',p/'verification/protocols.zip',p/'verification/lab-configs.zip']:
    with ZipFile(f) as z:assert z.testzip() is None
raw=json.loads((p/'verification/source-sha256.json').read_text(encoding='utf-8'))
author=json.loads((p/'verification/author-core-sha256.json').read_text(encoding='utf-8'))
assert sha(json.dumps(author['files'],ensure_ascii=False,sort_keys=True,separators=(',',':')).encode())==author['sha256']==summary['authorCoreSha256']
with ZipFile(p/'UDE-Next-056-source.zip') as z:
    assert set(raw)==set(z.namelist())
    for n,h in raw.items():assert sha(z.read(n))==h,n
    for n,h in author['files'].items():assert sha(z.read(n))==h,n
    core=z.read(f'src_next/epf/{NAME}/Ext/ObjectModule.bsl').decode('utf-8-sig').replace('\r\n','\n')
    assert sha(core.encode())==summary['coreSha256']
with ZipFile(p/'verification/protocols.zip') as z:
    for key,prefix in [('paired055','exchange055'),('paired056','exchange056')]:
        suite=summary[key]; base=f'evidence/{prefix}-{suite["case"]}/'
        assert json.loads(z.read(base+'binary.json').decode('utf-8-sig'))['sha256']==release['sha256']
        for mode in suite['modes']:
            text=z.read(base+f'runtime-{mode}.txt').decode('utf-8-sig')
            assert f'END|PASS|{mode}' in text and 'END|FAIL|' not in text,mode
    assert all(c['status']=='PASS' for c in summary['final']['checks'])
    assert all(c['status']=='PASS' for c in summary['regression']['checks'])
assert summary['counts']['FAIL']==0 and all(r['status'] in ['PASS','FAIL','BLOCKED','NOT RUN'] for r in summary['matrix'])
result=dict(status='PASS',release=str(p),epfSha256=release['sha256'],checkedManifestFiles=len(manifest),sourceFiles=len(raw),authorFiles=len(author['files']),pairedModes=sum(len(summary[k]['modes']) for k in ['paired055','paired056']),formsOpened=False)
(ROOT/'evidence/completion056-delivery-verification.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False))
