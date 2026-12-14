"""Freeze an immutable stage 5.1 review bundle; never overwrite a different artifact."""
import argparse
import hashlib
import json
from pathlib import Path
import zipfile

ROOT=Path(__file__).resolve().parents[1]
NAME='Арт_ПроектОбменаДанными'

def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def write_once(path,data):
    if path.exists():
        if path.read_bytes()!=data:
            raise FileExistsError(f'Existing artifact differs; choose another review directory: {path}')
        return
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open('xb') as stream: stream.write(data)

def pack(foundation,regression,roundtrip,directory):
    static=read(ROOT/'evidence/next-static.json'); assert static['passed']
    complete=read(foundation/'complete.json'); assert complete['passed']
    binary=ROOT/f'build/next/{NAME}.epf'; test=ROOT/f'build/next/{NAME}Тесты.epf'
    assert complete['testEpfHash'].lower()==sha(test)
    checks=read(regression/'results.json')
    assert len(checks)==7 and all(x['passed'] for x in checks)
    assert {x['action'] for x in checks}=={'Stage5Test','ConstantsTest','Stage4Test','Stage3Test','Stage2Test','MatchTest','Test'}
    rt=read(roundtrip/'verification.json')
    assert rt['canonicalDumpEqual'] and all(rt['authoredModulesPreserved'].values())
    product_source=(ROOT/f'src_next/epf/{NAME}/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
    test_source=(ROOT/f'build/next-tests-src/{NAME}Тесты/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
    assert test_source.startswith(product_source),'Test and product object modules differ'
    manifest=read(ROOT/'src_next/core-manifest.json')
    assert all(sha(ROOT/x['path'])==x['sha256'] for x in manifest['modules'])
    independent=read(foundation/'independent-verification.json'); assert independent['passed']
    destination=ROOT/'releases'/directory
    write_once(destination/'UDE-Next.epf',binary.read_bytes())
    source_paths=set()
    for prefix in ['src','src_next','schemas','tools','tests','docs','experiments/epf','experiments/config-stage4','experiments/config-8.3.27']:
        source_paths.update(p for p in (ROOT/prefix).rglob('*') if p.is_file() and '__pycache__' not in p.parts and p.suffix.lower() not in {'.pyc','.1cd','.log'})
    source_paths.update(ROOT/name for name in ['README.md','HANDOFF.md','AGENTS.md','releases/0.8.0/UDE.epf'])
    paths=sorted(source_paths,key=lambda p:p.relative_to(ROOT).as_posix())
    zip_path=destination/'UDE-Next-source.zip'
    if not zip_path.exists():
        with zipfile.ZipFile(zip_path,'x',compression=zipfile.ZIP_DEFLATED,compresslevel=9) as archive:
            for path in paths:
                info=zipfile.ZipInfo(path.relative_to(ROOT).as_posix(),date_time=(2026,12,14,0,0,0))
                info.compress_type=zipfile.ZIP_DEFLATED
                archive.writestr(info,path.read_bytes(),compresslevel=9)
    with zipfile.ZipFile(zip_path) as archive:
        assert archive.testzip() is None
        assert set(archive.namelist())=={p.relative_to(ROOT).as_posix() for p in paths}
        assert all(archive.read(p.relative_to(ROOT).as_posix())==p.read_bytes() for p in paths)
    result=dict(stage='5.1',kind='review',date='2026-12-14',sharedCoreVersion='0.8.0',packageContractVersion=1,
                internalName=NAME,userAcceptance='pending',windowTests='assigned-to-user',stageComplete=False,stage6Started=False,
                automatedChecksPassed=True,epf=dict(file='UDE-Next.epf',sha256=sha(destination/'UDE-Next.epf')),
                sources=dict(file=zip_path.name,sha256=sha(zip_path),files=len(paths)),testEpfSHA256=sha(test),
                checks=dict(foundation=str(foundation.relative_to(ROOT)),regressions=str(regression.relative_to(ROOT)),roundtrip=str(roundtrip.relative_to(ROOT)),
                            independentPackages=independent['independentPackages'],protectedBaselineFiles=len(static['protectedBaselineFiles'])),
                reuse=dict(reused=sum(x['status']=='reused' for x in manifest['modules']),new=sum(x['status']=='new' for x in manifest['modules']),adapted=manifest['adapted']),
                instructions='docs/STAGE5-1-USER-CHECK.md',report='docs/STAGE5-1-REPORT.md',
                limitations=['Full window acceptance pending','File databases and local Windows paths verified','Unsupported metadata diagnosed','4 MiB per local schema fragment; no 32 MiB sum cap','No stage 6 adapters','Binary rebuild bytes may differ; canonical Designer roundtrip checked'])
    write_once(destination/'release.json',(json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
    write_once(destination/'README.md',b'Stage 5.1 review build. User window acceptance is pending. See docs/STAGE5-1-USER-CHECK.md and docs/STAGE5-1-REPORT.md in the project or source archive.\n')
    print(json.dumps({'directory':str(destination),'epfSHA256':result['epf']['sha256'],'sourceFiles':len(paths),'windowAcceptance':'pending'},ensure_ascii=False))

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--foundation',type=Path,required=True);parser.add_argument('--regression',type=Path,required=True);parser.add_argument('--roundtrip',type=Path,required=True);parser.add_argument('--directory',default='stage5.1-review-20261214');args=parser.parse_args()
    pack(args.foundation.resolve(),args.regression.resolve(),args.roundtrip.resolve(),args.directory)
