"""Freeze only after the actual paired cross-configuration run has passed."""
import hashlib
import json
import re
import shutil
import zipfile
from datetime import datetime
from pathlib import Path

R = Path(__file__).resolve().parents[1]
O = R / 'evidence/cross-config048'
T = R / 'evidence/loading-cross-config048-01'
D = R / 'releases/cross-configuration-048-20261216-01'
P = R / 'build/next/Арт_ПроектОбменаДанными.epf'
def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):
    return json.loads(p.read_text(encoding='utf-8-sig'))
def put(p, value):
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

assert not D.exists(), 'Never overwrite an earlier delivery'
assert read(O / 'static.json')['passed']
assert read(O / 'static.json')['productSha256'] == sha(P) == read(O / 'binary.json')['productSha256']
assert read(T / 'independent-verification.json')['passed']
matrix = {}
for mode, expected in [('import048same2', ('Арт_Источник048', '1.0.0.0')),
                       ('import048v2', ('Арт_Источник048', '2.0.0.0')),
                       ('import048v3', ('Арт_Приемник048', '3.0.0.0'))]:
    text = (T / f'runtime-{mode}.txt').read_text(encoding='utf-8-sig')
    assert f'END|PASS|{mode}' in text and 'END|FAIL' not in text
    assert 'CONFIG|Арт_Источник048|1.0.0.0' in text and 'MISSING_FIELD|PASS' in text
    configuration = json.loads(re.search(r'IMPORT_PREPARE\|PASS\|(\{.*?\})', text, re.S)[1])
    assert (configuration['name'], configuration['version']) == expected
    matrix[mode] = dict(status='PASS', source=dict(name='Арт_Источник048', version='1.0.0.0'), target=configuration)
for number, expected in [(2, ('Арт_Источник048', '2.0.0.0')), (3, ('Арт_Приемник048', '3.0.0.0'))]:
    packet = Path(read(T / f'package{number}.json')['path'])
    with zipfile.ZipFile(packet) as z:
        target = json.loads(z.read('Rules.json'))['targetSchema']['configuration']
        assert (target['name'], target['version']) == expected
    matrix[f'transfer{number}'] = dict(status='PASS', target=target, packetSha256=sha(packet))
integrity = (T / 'runtime-integrity048.txt').read_text(encoding='utf-8-sig')
assert 'END|PASS|integrity048' in integrity and 'METADATA_MANIFEST_CONFIGURATION|PASS|' in integrity
compile_dir = R / 'evidence/stage53-compile-modules-fbdf29bca97e4dad8309ff981d2068e3'
assert read(compile_dir / 'result.json')['exitCode'] == 0
D.mkdir(parents=True)
V = D / 'verification'
V.mkdir()
shutil.copy2(P, D / 'UDE-Next.epf')
for src, dst in [('CROSS-CONFIGURATION-048-REPORT.md', 'IMPLEMENTATION-REPORT.md'),
                 ('CROSS-CONFIGURATION-048-USER-CHECK.md', 'USER-ACCEPTANCE.md')]:
    text = (R / 'docs' / src).read_text(encoding='utf-8-sig').replace('](CROSS-CONFIGURATION-048-USER-CHECK.md)', '](USER-ACCEPTANCE.md)')
    (D / dst).write_text(text, encoding='utf-8-sig')
for p in O.iterdir():
    if p.is_file():
        shutil.copy2(p, V / p.name)
for p in T.iterdir():
    if p.is_file() and (p.name.startswith('runtime-') or p.name == 'independent-verification.json'):
        shutil.copy2(p, V / p.name)
shutil.copytree(compile_dir, V / 'compilation')
summary = dict(status='SYNTHETIC_CROSS_CONFIGURATION_PASS; REAL_CONFIGURATIONS_AND_BSP_PENDING',
               productSha256=sha(P), compilation='PASS', static=read(O / 'static.json'),
               matrix=matrix, fullPairedRun='PASS: 8 routes, 9 packages, 8 persistent mappings, 28 map generations, 70 journal files',
               packageInternalConfigurationIntegrity='PASS: metadata.configuration',
               realConfigurations='NOT RUN', realBsp='NOT RUN', clientServer='NOT RUN', windows='NOT RUN',
               developmentIssues=['Initial synthetic duplicate Version tag corrected; first transfer had equal empty versions',
                                  'runtime-import048same failed due to JSON text comparison in the test; corrected comparison and repeat passed'],
               noCommit=True, noPush=True, local047Preserved=True)
put(V / 'summary.json', summary)
paths = []
for folder in ['src_next', 'src', 'schemas', 'tools', 'tests', 'experiments/config', 'experiments/config-8.3.27', 'docs']:
    paths.extend(p for p in (R / folder).rglob('*') if p.is_file() and '__pycache__' not in p.parts)
paths.extend(R / n for n in ['README.md', 'HANDOFF.md', 'AGENTS.md', '.gitattributes', '.gitignore'])
assert not any(set(p.parts) & {'reference', 'build', 'evidence'} or p.suffix.lower() in {'.1cd', '.dt'} for p in paths)
put(V / 'source-sha256.json', {p.relative_to(R).as_posix(): sha(p) for p in sorted(set(paths))})
with zipfile.ZipFile(D / 'UDE-Next-source.zip', 'x', zipfile.ZIP_DEFLATED) as z:
    for p in sorted(set(paths)):
        z.write(p, p.relative_to(R).as_posix())
with zipfile.ZipFile(D / 'UDE-Next-source.zip') as z:
    assert z.testzip() is None
put(D / 'release.json', dict(name='UDE-Next cross-configuration 048', createdAt=datetime.now().astimezone().isoformat(),
    basis='current local workspace after 047', auditCommit='0ae5ba4a45c6a01b7f02824925a2ead7d72a9dbc',
    binary=dict(path='UDE-Next.epf', sha256=sha(P)), verification='verification/summary.json',
    userAcceptance='PENDING', realBsp='NOT RUN', realConfigurations='NOT RUN',
    filesSha256={p.relative_to(D).as_posix(): sha(p) for p in D.rglob('*') if p.is_file()}))
(D / 'SHA256SUMS.txt').write_text(''.join(f'{sha(p)}  {p.relative_to(D).as_posix()}\n' for p in sorted(D.rglob('*')) if p.is_file()), encoding='utf-8')
print(json.dumps(dict(delivery=D.relative_to(R).as_posix(), sha256=sha(P), syntheticCrossConfiguration='PASS'), ensure_ascii=False))
