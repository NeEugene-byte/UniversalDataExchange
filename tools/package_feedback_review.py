"""Create a new immutable review delivery of the standalone Next product."""
import argparse
import hashlib
import json
from pathlib import Path
import zipfile

ROOT = Path(__file__).resolve().parents[1]


def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def write_once(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists():
        if path.read_bytes() != data:
            raise FileExistsError('Existing artifact differs: ' + str(path))
    else:
        with path.open('xb') as stream:
            stream.write(data)


def pack(runtime, roundtrip, stress, concurrency, directory):
    binary = ROOT / 'build/next/Арт_ПроектОбменаДанными.epf'
    test = ROOT / 'build/next/Арт_ПроектОбменаДаннымиТесты.epf'
    complete = read(runtime / 'complete.json')
    product_source = (ROOT / 'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
    test_source = (ROOT / 'build/next-tests-src/Арт_ПроектОбменаДаннымиТесты/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
    if not test_source.startswith(product_source):
        raise ValueError('Test and product core differ')
    if not complete['passed'] or complete['epfSha256'].lower() != sha(test):
        raise ValueError('Runtime does not belong to the current test EPF')
    if not read(runtime / 'independent-verification.json')['passed']:
        raise ValueError('Independent package validation did not pass')
    rt = read(roundtrip / 'verification.json')
    if not rt['canonicalDumpEqual'] or not all(rt['authoredModulesPreserved'].values()):
        raise ValueError('Roundtrip did not preserve authored modules')
    if not read(ROOT / 'evidence/feedback-20261214/final-static.json')['passed']:
        raise ValueError('Next static gates did not pass')
    for path in [stress / 'results.txt', concurrency / 'holder.txt', concurrency / 'contender.txt']:
        text = path.read_text(encoding='utf-8-sig')
        if 'FAIL' in text or 'PASS' not in text:
            raise ValueError(str(path))
    destination = ROOT / 'releases' / directory
    if destination.exists():
        raise FileExistsError('Choose a new release directory: ' + str(destination))
    write_once(destination / 'UDE-Next.epf', binary.read_bytes())
    paths = {ROOT / name for name in ['README.md', 'AGENTS.md', 'HANDOFF.md']}
    for prefix in ['src/modules', 'src_next', 'schemas', 'tools', 'tests/feedback', 'docs', 'experiments/config-stage4', 'experiments/config-8.3.27', 'experiments/uuid-next']:
        paths.update(p for p in (ROOT / prefix).rglob('*') if p.is_file() and '__pycache__' not in p.parts and p.suffix.lower() not in {'.pyc', '.1cd', '.log'})
    paths.update(p for p in runtime.rglob('*') if p.is_file())
    paths.update(p for p in (ROOT / 'evidence/feedback-20261214').glob('*') if p.is_file() and p.suffix in {'.json', '.txt'})
    paths.add(roundtrip / 'verification.json')
    paths.add(ROOT / 'evidence/uuid-next-0b6dbcbd-646f-4083-b17b-45ff72011797.txt')
    for folder in [stress, concurrency]:
        paths.update(p for p in folder.iterdir() if p.is_file() and p.suffix in {'.txt', '.json', '.log'})
    archive_path = destination / 'UDE-Next-source.zip'
    with zipfile.ZipFile(archive_path, 'x', compression=zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        for path in sorted(paths):
            info = zipfile.ZipInfo(path.relative_to(ROOT).as_posix(), date_time=(2026, 12, 14, 0, 0, 0))
            info.compress_type = zipfile.ZIP_DEFLATED
            archive.writestr(info, path.read_bytes())
    with zipfile.ZipFile(archive_path) as archive:
        if archive.testzip() is not None or any(archive.read(p.relative_to(ROOT).as_posix()) != p.read_bytes() for p in paths):
            raise ValueError('Source archive verification failed')
    result = dict(kind='review', stage='5.1-feedback', requirements='001-010', date='2026-12-14', baseline='155080f675d1baeb0447e58b11d2234206f036a6', rulesVersion=2, packageVersion=2, userAcceptance='pending', stage6Started=False, workingCopyCommitted=False,
                  epf=dict(file='UDE-Next.epf', sha256=sha(binary)), sources=dict(file=archive_path.name, sha256=sha(archive_path), files=len(paths)), testEpfSha256=sha(test),
                  evidence=dict(runtime=str(runtime.relative_to(ROOT)), roundtrip=str(roundtrip.relative_to(ROOT)), schemaStress=str(stress.relative_to(ROOT)), concurrency=str(concurrency.relative_to(ROOT))),
                  instructions='docs/STAGE5-1-USER-CHECK.md', report='docs/STAGE5-1-FEEDBACK-REPORT.md')
    write_once(destination / 'release.json', (json.dumps(result, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
    print(json.dumps(result, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    for name in ['runtime', 'roundtrip', 'stress', 'concurrency']:
        parser.add_argument('--' + name, type=Path, required=True)
    parser.add_argument('--directory', default='stage5.1-feedback-20261214-02')
    args = parser.parse_args()
    pack(args.runtime.resolve(), args.roundtrip.resolve(), args.stress.resolve(), args.concurrency.resolve(), args.directory)
