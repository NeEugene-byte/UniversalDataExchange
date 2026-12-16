"""Freeze a new delivery without overwriting earlier releases or runtime evidence."""
import hashlib
import json
import shutil
import subprocess
import zipfile
from datetime import datetime
from pathlib import Path

R = Path(__file__).resolve().parents[1]
O = R / 'evidence/loading047'
PAIR = R / 'evidence/loading-loading047-pair-01'
D = R / 'releases/loading-ui-background-047-20261216-01'
P = R / 'build/next/Арт_ПроектОбменаДанными.epf'
C = R / 'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'
def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):
    return json.loads(p.read_text(encoding='utf-8-sig'))
def put(p, value):
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
def relative(p):
    return p.relative_to(R).as_posix()

assert not D.exists(), 'Never overwrite a delivery'
assert read(O / 'static.json')['passed']
audit = read(O / 'audit.json')
assert audit['generatorIdempotent'] and all(audit['criticalFunctionsUnchangedFromHead'].values())
equivalence = read(O / 'core-equivalence.json')
assert equivalence['identicalCore'] and equivalence['finalCore'] == sha(C)
assert equivalence['finalBinary'] == sha(P)
assert read(PAIR / 'independent-verification.json')['passed']
assert read(PAIR / 'binary.json')['productSha256'] == sha(P)
assert read(O / 'static.json')['productSha256'] == sha(P)
records = {}
for path in sorted(O.glob('verified-*.json'), key=lambda p: p.stat().st_mtime):
    item = read(path)
    records[item['mode']] = (path, item)
modes = ['projection047', 'prepare047', 'stop047', 'product1', 'product2', 'product15', 'product16', 'product17', 'product18', 'product19', 'product21', 'product22', 'product44']
for mode in modes:
    _, item = records[mode]
    assert item['passed'] and item['productSha256'] in (sha(P), equivalence['previousBinary'])
    text = Path(item['protocol']).read_text(encoding='utf-8-sig')
    assert f'END|PASS|{mode}' in text and 'END|FAIL' not in text
for mode in modes[:3]:
    assert records[mode][1]['productSha256'] == sha(P)

compile_dir = R / 'evidence/stage53-compile-modules-57a0976dee4e490db624b683bb1fdaf0'
assert read(compile_dir / 'result.json')['exitCode'] == 0
D.mkdir(parents=True)
V = D / 'verification'
V.mkdir()
shutil.copy2(P, D / 'UDE-Next.epf')
docmap = {'LOADING-047-REPORT.md': 'IMPLEMENTATION-REPORT.md', 'LOADING-047-AUDIT.md': 'AUDIT.md',
          'LOADING-047-USER-CHECK.md': 'USER-ACCEPTANCE.md', 'UDE-Next-Loading-UI-Background-Plan.md': 'PLAN.md'}
for src, dst in docmap.items():
    text = (R / 'docs' / src).read_text(encoding='utf-8-sig')
    for old, new in docmap.items():
        text = text.replace('](' + old + ')', '](' + new + ')')
    (D / dst).write_text(text, encoding='utf-8-sig')

native = {}
for mode in modes:
    fingerprint, item = records[mode]
    protocol = Path(item['protocol'])
    shutil.copy2(fingerprint, V / fingerprint.name)
    shutil.copy2(protocol, V / protocol.name)
    native[mode] = dict(status='PASS', testedBinary=item['productSha256'],
                        exactDeliveredBinary=item['productSha256'] == sha(P),
                        identicalObjectModule=True, protocol=protocol.name)
for name in ['static.json', 'routes-final.json', 'audit.json', 'core-equivalence.json', 'platform-form-api.txt']:
    shutil.copy2(O / name, V / name)
shutil.copytree(compile_dir, V / 'compilation')
for name in ['binary.json', 'routes.json', 'independent-verification.json', 'runtime-source1.txt', 'runtime-target1.txt',
             'runtime-source2.txt', 'runtime-target2.txt', 'runtime-source3.txt', 'runtime-target3.txt', 'runtime-checks.txt', 'runtime-modes.txt']:
    target = V / 'paired-runtime' / name
    target.parent.mkdir(exist_ok=True)
    shutil.copy2(PAIR / name, target)
failed = []
for path in O.glob('runtime-*.txt'):
    text = path.read_text(encoding='utf-8-sig')
    if 'END|FAIL' in text:
        reason = 'KNOWN_COMPOUND_DIMENSION_GUARD' if 'load.set.compound.undefined' in text else 'CORRECTED_DEVELOPMENT_ATTEMPT'
        target = V / 'failed-attempts' / path.name
        target.parent.mkdir(exist_ok=True)
        shutil.copy2(path, target)
        failed.append(dict(protocol=target.relative_to(D).as_posix(), classification=reason))

summary = dict(status='PRELIMINARY; NON_WINDOW_CHECKS_PASS; REAL_BSP_AND_USER_ACCEPTANCE_PENDING',
               deliveredBinary=sha(P), objectModuleSha256=sha(C),
               native=native, pairedRuntime=dict(status='PASS', exactDeliveredBinary=True,
                   independentVerification='paired-runtime/independent-verification.json'),
               compilation='PASS: thin client, server, handlers; no forms opened',
               staticChecks=read(O / 'static.json'), audit=audit,
               failedDevelopmentAttempts=failed,
               realBsp='NOT RUN', realZup='NOT RUN', managedForms='NOT RUN',
               clientServer='NOT RUN', realConnectionLoss='NOT RUN',
               measurements=dict(projectionProtocol=native['projection047']['protocol'],
                   preparationProtocol=native['prepare047']['protocol'],
                   fullExecutionComparison='NOT RUN', packetNetworkBytes='NOT RUN',
                   note='JSON characters are payload proxies, not measured network bytes. 10000-operation projection is in-memory, not a persisted plan.'),
               preservedLimits=dict(journalJsonCharacters=4194304, journalUtf8Bytes=16777216),
               excluded=['Automated window tests', 'Real databases', 'A05 race', 'Test=40 crash', 'commit', 'push'])
put(V / 'summary.json', summary)

paths = []
for folder in ['src_next', 'src', 'schemas', 'tools', 'tests', 'experiments/config', 'experiments/config-8.3.27', 'docs']:
    paths.extend(p for p in (R / folder).rglob('*') if p.is_file() and '__pycache__' not in p.parts)
paths.extend(R / name for name in ['README.md', 'HANDOFF.md', 'AGENTS.md', '.gitattributes', '.gitignore'])
assert not any(set(p.parts) & {'reference', 'build', 'evidence'} or p.suffix.lower() in {'.1cd', '.dt'} for p in paths)
put(V / 'source-sha256.json', {relative(p): sha(p) for p in sorted(set(paths))})
with zipfile.ZipFile(D / 'UDE-Next-source.zip', 'x', zipfile.ZIP_DEFLATED) as z:
    for p in sorted(set(paths)):
        z.write(p, relative(p))
with zipfile.ZipFile(D / 'UDE-Next-source.zip') as z:
    assert z.testzip() is None
changed = subprocess.check_output(['git', '-c', 'core.quotepath=false', 'diff', '--name-only'], cwd=R).decode('utf-8').splitlines()
new = subprocess.check_output(['git', '-c', 'core.quotepath=false', 'ls-files', '--others', '--exclude-standard'], cwd=R).decode('utf-8').splitlines()
changed = sorted(set(changed + [p for p in new if not p.startswith('releases/')]))
put(V / 'changed-files.json', changed)
hashes = {p.relative_to(D).as_posix(): sha(p) for p in D.rglob('*') if p.is_file()}
release = dict(name='UDE-Next loading UI/background 047', createdAt=datetime.now().astimezone().isoformat(),
               baseHead=audit['baseHead'], provisional=True, commitPerformed=False, pushPerformed=False,
               binary=dict(path='UDE-Next.epf', sha256=sha(D / 'UDE-Next.epf')),
               verification='verification/summary.json', filesSha256=hashes,
               realBsp='NOT RUN', realZup='NOT RUN', userAcceptance='PENDING')
put(D / 'release.json', release)
(D / 'SHA256SUMS.txt').write_text(''.join(f'{sha(p)}  {p.relative_to(D).as_posix()}\n' for p in sorted(D.rglob('*')) if p.is_file()), encoding='utf-8')
assert sha(D / 'UDE-Next.epf') == sha(P)
print(json.dumps(dict(delivery=relative(D), binary=sha(P), runtimeModes=len(native), paired='PASS', sourceZipCRC='PASS'), ensure_ascii=False))
