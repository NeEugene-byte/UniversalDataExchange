"""Package the verified stage 5.2 product into a new immutable review directory."""
import argparse
import hashlib
import json
import uuid
import zipfile
from pathlib import Path
from package_feedback_review import write_once

ROOT = Path(__file__).resolve().parents[1]
def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def pack(summary_path, directory):
    evidence = read(summary_path)
    product = ROOT/'build/next/Арт_ПроектОбменаДанными.epf'
    testing = ROOT/'build/next/Арт_ПроектОбменаДаннымиТесты.epf'
    if sha(product) != evidence['productSha256'].lower() or sha(testing) != evidence['testSha256'].lower():
        raise ValueError('The final evidence does not belong to these binaries')
    runtime = Path(evidence['runtime'])
    complete = read(runtime/'complete.json')
    if not complete['passed'] or complete['epfSha256'].lower() != sha(testing):
        raise ValueError('Runtime/form gate did not pass on this test build')
    for key in ('runtime','product','isolated'):
        if not read(Path(evidence[key])/'stage52-independent-verification.json')['passed']:
            raise ValueError('Independent package gate failed: '+key)
    product_protocol=(Path(evidence['product'])/'results.txt').read_text(encoding='utf-8-sig')
    if sha(product) not in product_protocol or 'PRODUCT|PASS' not in product_protocol or 'FAIL' in product_protocol:
        raise ValueError('Actual product EPF execution did not pass')
    rt=read(Path(evidence['roundtrip'])/'verification.json')
    if not rt['canonicalDumpEqual'] or not all(rt['authoredModulesPreserved'].values()):
        raise ValueError('Designer roundtrip gate failed')
    for name in ('static.json','feedback-static.json','source-reproducibility.json'):
        if not read(summary_path.parent/name)['passed']:
            raise ValueError('Source/static gate failed: '+name)
    for key, names in [('stress',['results.txt']),('concurrency',['holder.txt','contender.txt'])]:
        for name in names:
            text=(Path(evidence[key])/name).read_text(encoding='utf-8-sig')
            if 'PASS' not in text or 'FAIL' in text:
                raise ValueError('Platform gate failed: '+str(name))
    destination=ROOT/'releases'/directory
    if destination.exists():
        raise FileExistsError('Select a new release directory')
    working=ROOT/'build'/('stage52-package-'+uuid.uuid4().hex)
    working.mkdir()
    paths={ROOT/name for name in ['README.md','AGENTS.md','HANDOFF.md']}
    for prefix in ['src/modules','src_next','schemas','tools','tests/feedback','docs','experiments/config-stage4','experiments/stage52-probe']:
        paths.update(p for p in (ROOT/prefix).rglob('*') if p.is_file() and '__pycache__' not in p.parts and p.suffix.lower() not in {'.pyc','.1cd','.log'})
    for key in ('runtime','product','isolated'):
        paths.update(p for p in Path(evidence[key]).rglob('*') if p.is_file() and p.suffix.lower() not in {'.1cd','.cfl','.1cl'})
    for key in ('stress','concurrency'):
        paths.update(p for p in Path(evidence[key]).iterdir() if p.is_file() and p.suffix in {'.json','.txt','.log'})
    paths.update(p for p in summary_path.parent.iterdir() if p.is_file())
    paths.add(Path(evidence['roundtrip'])/'verification.json')
    source=working/'UDE-Next-source.zip'
    with zipfile.ZipFile(source,'x',compression=zipfile.ZIP_DEFLATED,compresslevel=9) as archive:
        for path in sorted(paths):
            entry=zipfile.ZipInfo(path.relative_to(ROOT).as_posix(),date_time=(2026,12,14,0,0,0))
            entry.compress_type=zipfile.ZIP_DEFLATED
            archive.writestr(entry,path.read_bytes())
    with zipfile.ZipFile(source) as archive:
        if archive.testzip() is not None or any(archive.read(p.relative_to(ROOT).as_posix())!=p.read_bytes() for p in paths):
            raise ValueError('Source archive CRC/content mismatch')
    result=dict(kind='review',stage='5.2-feedback',requirements='011-017',date='2026-12-14',baseline='f3c56b9c1c645baa59b8516b8cebaa2b97b64eda',
                rulesVersion=2,packageVersion=2,platform='8.3.27.2490',configurationCompatibility='Version8_3_27',runtimeCompatibilityReported='НеИспользовать',
                userAcceptance='pending',loader54Started=False,stage6Started=False,workingCopyCommitted=False,
                epf=dict(file='UDE-Next.epf',sha256=sha(product),bytes=product.stat().st_size),
                sources=dict(file=source.name,sha256=sha(source),files=len(paths)),testEpfSha256=sha(testing),
                evidence={key:Path(evidence[key]).relative_to(ROOT).as_posix() for key in ['runtime','product','roundtrip','stress','concurrency','isolated']},
                instructions='docs/STAGE5-2-USER-CHECK.md',report='docs/STAGE5-2-FEEDBACK-REPORT.md',acceptance='docs/STAGE5-2-USER-RESULT.md',
                limitations='See report and R01-R32 coverage; automatic checks are not complete GUI acceptance.')
    # Publication is last, after every gate and the source archive have passed.
    write_once(destination/'UDE-Next.epf',product.read_bytes())
    write_once(destination/source.name,source.read_bytes())
    write_once(destination/'release.json',(json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
    print(json.dumps(result,ensure_ascii=False,indent=2))

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--summary',type=Path,required=True)
    parser.add_argument('--directory',default='stage5.2-feedback-20261214-01')
    args=parser.parse_args()
    pack(args.summary.resolve(),args.directory)
