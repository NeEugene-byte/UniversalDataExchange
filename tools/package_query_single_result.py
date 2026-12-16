"""Freeze this local delivery after exact-module and binary regressions pass."""
import hashlib
import json
import re
import shutil
import subprocess
from datetime import datetime
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from generate_next import ROOT as R, NAME

O = R / 'evidence/query-single-final03'
S = R / 'evidence/feedback040/regressions-query-single-20261216'
D = R / 'releases/query-single-result-20261216-01'
P = R / f'build/next/{NAME}.epf'
C = R / f'src_next/epf/{NAME}/Ext/ObjectModule.bsl'
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
txt = lambda p: p.read_text(encoding='utf-8-sig')
obj = lambda p: json.loads(txt(p))

def put(p, value):
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

assert not D.exists(), 'Never overwrite a delivery'
assert obj(O / 'verification.json')['passed']
assert obj(O / 'preparation-static/static.json')['passed']
assert obj(O / 'background-source-gates.json')['passed']
assert obj(O / 'verification.json')['productSha256'] == sha(P)
assert obj(O / 'verification.json')['productModuleSha256'] == sha(C)
assert obj(S / 'result.json')['status'] == 'PASS'
assert obj(S / 'binary.json')['product'] == sha(P)
for name, marker in [('007.log', 'END|PASS|correction007'), ('027.log', 'END|PASS|correction027'), ('stage53-Test.log', 'END|PASS|stage53'), ('stage53-Destinations.log', 'END|PASS|destinations'), ('stage53-Regression.log', 'END|PASS|feedback')]:
    assert marker in txt(S / name) and 'END|FAIL' not in txt(S / name), name
assert '"passed": true' in txt(S / 'loading.log')
assert 'FAIL' not in txt(S / 'registrar.log')
assert {int(n) for n in re.findall(r'PRODUCT(\d+)\|PASS', txt(S / 'registrar.log'))} == set(range(1, 45)) - {40}
roundtrip = re.search(r'D:[^\r\n]*[\\/]build[\\/]next[\\/]stage53-roundtrip-[a-f0-9]+', txt(S / 'stage53-Roundtrip.log'))
assert roundtrip
rt = obj(Path(roundtrip[0].strip()) / 'verification.json')
assert rt['canonicalDumpEqual'] and all(rt['authoredModulesPreserved'].values())
assert subprocess.run(['git', 'diff', '--check'], cwd=R, capture_output=True).returncode == 0
D.mkdir(parents=True)
V = D / 'verification'
shutil.copytree(O, V / 'query-single')
shutil.copytree(R / 'evidence/query-single-runner-final', V / 'reproducible-driver')
shutil.copytree(S, V / 'runtime-core-suite')
shutil.copytree(R / 'evidence/query-single-probe', V / 'api-probe')
for name in ('stage53-compile-create-1bed44e86ddc4662ae7cfae5b7f2fdd7', 'stage53-compile-load-14e8ca008d6f4021a6408a7ae55e95ee', 'stage53-compile-modules-2581239e9cec4f71a0ae98e0d008a25d'):
    shutil.copytree(R / 'evidence' / name, V / 'compilation' / name)
shutil.copy2(P, D / 'UDE-Next.epf')
for path in re.findall(r'^ZIP\|([^\r\n]+)', txt(O / 'runtime.txt'), re.M):
    (V / 'sample-packages').mkdir(exist_ok=True)
    shutil.copy2(path, V / 'sample-packages' / Path(path).name)
for src, dst in [('QUERY-SINGLE-RESULT-REPORT.md', 'IMPLEMENTATION-REPORT.md'), ('QUERY-SINGLE-RESULT-AUDIT.md', 'AUDIT.md'), ('QUERY-SINGLE-RESULT-USER-CHECK.md', 'USER-ACCEPTANCE.md'), ('UDE_query_single_result_plan.md', 'ORIGINAL-PLAN.md')]:
    text = txt(R / 'docs' / src)
    for a, b in [('QUERY-SINGLE-RESULT-REPORT.md', 'IMPLEMENTATION-REPORT.md'), ('QUERY-SINGLE-RESULT-AUDIT.md', 'AUDIT.md'), ('QUERY-SINGLE-RESULT-USER-CHECK.md', 'USER-ACCEPTANCE.md')]:
        text = text.replace('](' + a + ')', '](' + b + ')')
    (D / dst).write_text(text, encoding='utf-8-sig')
summary = dict(status='AUTOMATED_CHECKS_PASS; USER_ACCEPTANCE_PENDING',
               binarySha256=sha(P), objectModuleSha256=sha(C),
               querySingle=obj(O / 'verification.json'), static045=obj(O / 'preparation-static/static.json'),
               static046=obj(O / 'background-source-gates.json'),
               runtimeCore='PASS: 007, 027, 5.3, destinations, feedback, loading, registrar',
               roundtrip=rt, compilation='PASS: server, thin client, handlers; no forms opened',
               historical040Static='FAIL: obsolete fixed HEAD and old lazy apply assertion; unchanged source outside this task',
               notRun=['managed forms', 'real BSP background', 'client-server', 'parallel sessions', 'real ZUP', 'A05', 'Test=40'])
put(V / 'summary.json', summary)
paths = []
for name in ('src_next', 'src', 'schemas', 'tools', 'tests', 'docs', 'experiments/config', 'experiments/config-8.3.27', 'experiments/config-stage4'):
    paths += [p for p in (R / name).rglob('*') if p.is_file() and '__pycache__' not in p.parts]
paths += [R / n for n in ('README.md', 'HANDOFF.md', 'AGENTS.md')]
assert all(p.suffix.lower() != '.1cd' and 'reference' not in p.relative_to(R).parts for p in paths)
put(V / 'source-sha256.json', {p.relative_to(R).as_posix(): sha(p) for p in paths})
with ZipFile(D / 'UDE-Next-source.zip', 'w', ZIP_DEFLATED) as z:
    for p in paths:
        z.write(p, p.relative_to(R).as_posix())
with ZipFile(D / 'UDE-Next-source.zip') as z:
    assert z.testzip() is None
release = dict(name='UDE-Next single query result', status='TEST_DELIVERY; USER_ACCEPTANCE_PENDING',
               baseCommit='232cafa3a7746c4e4531fb4a62a51e6886054cfe', sourceOfTruth='local workspace',
               artifact='UDE-Next.epf', sha256=sha(P), objectModuleSha256=sha(C),
               source='UDE-Next-source.zip', sourceSha256=sha(D / 'UDE-Next-source.zip'),
               platformTested='8.3.27.2490 teaching; synthetic file databases',
               createdAt=datetime.now().astimezone().isoformat(), verification='verification/summary.json')
put(D / 'release.json', release)
(D / 'SHA256SUMS.txt').write_text('\n'.join(sha(D / n) + '  ' + n for n in ('UDE-Next.epf', 'UDE-Next-source.zip', 'release.json')) + '\n', encoding='utf-8')
(D / 'README.md').write_text('# UDE-Next: единственная выборка\n\nТестовая поставка. [Отчёт](IMPLEMENTATION-REPORT.md) · [Приёмка](USER-ACCEPTANCE.md) · [Аудит](AUDIT.md) · [Проверки](verification/summary.json).\n', encoding='utf-8')
print(json.dumps(release, ensure_ascii=False))
