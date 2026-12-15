"""Package exact verified binary and evidence in a new immutable release folder."""
import hashlib
import json
import re
import shutil
import subprocess
import zipfile
from datetime import datetime
from generate_next import ROOT

BASE = 'bd09dcc37ab47b57b3363d0aadb966f7538d991a'
RELEASE = ROOT / 'releases/user-feedback-040-044-20261215-01'
OUT = ROOT / 'evidence/feedback040'
PRODUCT = ROOT / 'build/next/Арт_ПроектОбменаДанными.epf'
BASELINE = ROOT / 'releases/user-feedback-027-039-20261215-01/UDE-Next.epf'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text(encoding='utf-8-sig'))
def txt(p): return p.read_text(encoding='utf-8-sig')
def rel(p): return p.relative_to(ROOT).as_posix()
def latest(paths): return max(paths, key=lambda p: p.stat().st_mtime_ns)

digest = sha(PRODUCT)
assert digest in txt(ROOT / 'docs/USER-FEEDBACK-040-044-REPORT.md')
assert sha(BASELINE) == 'cd22d0cde6c5d2d67b1d0253fc763d089ade826072a77c6622225caec4da9f19'
assert not RELEASE.exists(), 'Choose a new release; never overwrite a release.'
assert read(OUT / 'regressions-final02/binary.json')['product'] == digest
assert read(OUT / 'regressions-final02/result.json')['status'] == 'PASS'
checks = {}; evidence = set()
def passed(key, path, marker=None):
    if marker:
        value = txt(path)
        assert marker in value and not re.search(r'(?:END|PRODUCT\d+)\|FAIL', value), str(path)
    else:
        assert read(path)['passed'], str(path)
    checks[key] = dict(status='PASS', protocol=rel(path), sha256=sha(path)); evidence.add(path)
def fingerprinted(key, folder, mode, marker):
    fp = latest(p for p in folder.glob(f'binary-{mode}-*.json') if read(p)['product'] == digest)
    stamp = fp.stem.removeprefix('binary-' + mode + '-')
    protocol = folder / f'{mode}-{stamp}.txt'
    passed(key, protocol, marker)
    checks[key]['fingerprint'] = rel(fp); evidence.add(fp)

for size in ('small', 'large', 'matrix'):
    folder = ROOT / f'evidence/stage6-7-registrar-feedback040-{size}-01'
    fingerprinted('040-044-' + size, folder, 'current040', 'END|PASS|current040')
    evidence.update(folder.glob('routes*.json')); evidence.update(folder.glob('*adapted.bsl'))
    evidence.update(folder.glob('*.txt'))  # includes failed attempts and prior probe series
    if size != 'matrix':
        passed('043-baseline-' + size, folder / 'baseline040.txt', 'END|PASS|baseline040')
        passed('043-counters-' + size, folder / 'probe043.txt', 'END|PASS|probe043')
    if size == 'matrix':
        assert '041|PASS|' in txt(folder / 'current040.txt')
        assert '040TABLEPART|PASS|Справочник.Арт_ОрганизацииЭтап4|auto|' in txt(folder / 'current040.txt')
        assert '040TABLEPART|PASS|Справочник.Арт_ОрганизацииЭтап4|query|' in txt(folder / 'current040.txt')
for mode in ('correction027', 'correction007'):
    fingerprinted(mode, ROOT / 'evidence/stage6-7-registrar-feedback007-027-01', mode, 'END|PASS|' + mode)
for name in ('static', 'generation', 'schema'):
    passed(name, OUT / f'{name}.json')
assert all(p['passed'] for p in read(OUT / 'powershell-parser.json'))
evidence.add(OUT / 'powershell-parser.json')

reg = OUT / 'regressions-final02'
for action, key, tool in [('Test', 'stage53', 'verify_stage53.py'), ('Destinations', 'destinations', 'verify_destinations.py'), ('Regression', 'regression', 'verify_feedback_evidence.py')]:
    log = reg / f'stage53-{action}.log'
    marker = {'Test': 'stage53', 'Destinations': 'destinations', 'Regression': 'regression'}[action]
    passed(key, log, 'END|PASS|' + marker)
    text = txt(log)
    prefix = {'Test': 'stage53-tests-', 'Destinations': 'stage53-destinations-', 'Regression': 'feedback-run-'}[action]
    path = __import__('pathlib').Path(re.search(r'D:/[^\r\n]*evidence/' + prefix + r'[a-f0-9-]+', text)[0])
    suffix = 'stage53-independent-verification.json' if action == 'Test' else 'independent-verification.json'
    passed(key + '-independent', path / suffix)

loading = ROOT / 'evidence/loading-feedback027-040-final02'
assert read(loading / 'binary.json')['product'] == digest
for action in ('source1', 'target1', 'source2', 'target2', 'source3', 'target3', 'checks', 'modes'):
    passed('loading-' + action, loading / f'runtime-{action}.txt', 'END|PASS|' + action)
passed('loading-independent', loading / 'independent-verification.json')
evidence.update(loading.glob('routes*.json')); evidence.add(loading / 'binary.json')
for suffix, numbers in [('core', list(range(1, 27)) + list(range(30, 35)) + [36, 37, 39, 44]), ('refs', [27, 28, 29, 35, 38, 41, 42, 43])]:
    folder = ROOT / f'evidence/stage6-7-registrar-feedback027-040-final02-{suffix}'
    assert 40 not in numbers
    for number in numbers:
        fp = latest(p for p in folder.glob(f'binary-product-{number}-*.json') if read(p)['product'] == digest)
        protocol = latest(folder.glob(f'runtime-product-{number}-*.txt'))
        assert protocol.stat().st_mtime >= datetime.fromisoformat(read(fp)['started']).timestamp() - 2
        passed(f'registrar-{number}', protocol, f'PRODUCT{number}|PASS')
        checks[f'registrar-{number}']['fingerprint'] = rel(fp); evidence.add(fp)
    evidence.update(folder.glob('routes*.json'))

compile_dir = latest(p for p in (ROOT / 'evidence').glob('stage53-compile-modules-*') if 'feedback040-final02' in txt(p / 'command.json'))
assert read(compile_dir / 'result.json')['exitCode'] == 0
checks['compile'] = dict(status='PASS', protocol=rel(compile_dir / 'result.json'), scope='ThinClient/Server/HandlersExistence; no forms created')
compiled = ROOT / 'build/stage53-compile-config-feedback040-final02/DataProcessors/Арт_ПроектОбменаДанными'
for p in (ROOT / 'src_next/epf/Арт_ПроектОбменаДанными').rglob('*.bsl'):
    assert p.read_bytes() == (compiled / p.relative_to(ROOT / 'src_next/epf/Арт_ПроектОбменаДанными')).read_bytes()
rtlog = txt(reg / 'stage53-Roundtrip.log')
roundtrip = __import__('pathlib').Path(re.search(r'D:\\[^\r\n]*stage53-roundtrip-[a-f0-9]+(?=\r?\n|$)', rtlog)[0]) / 'verification.json'
rt = read(roundtrip)
assert rt['canonicalDumpEqual'] and all(rt['authoredModulesPreserved'].values())
checks['roundtrip'] = dict(status='PASS', protocol=rel(roundtrip)); evidence.add(roundtrip)
for key in ('managedForms040', 'managedForms041', 'managedForms042', 'managedForms044', 'ZUPBusinessAcceptance', 'ZUPFullSchemaPerformance', 'clientServer', 'A05'):
    checks[key] = dict(status='NOT RUN')
checks['P12'] = dict(status='BLOCKED', scope='historical native platform limitation preserved; no bypass or prohibited crash reproduction')

RELEASE.mkdir(); verification = RELEASE / 'verification'; verification.mkdir()
def output(name, value):
    (verification / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
shutil.copy2(PRODUCT, RELEASE / 'UDE-Next.epf')
for source, target in [('docs/USER-FEEDBACK-040-044-REPORT.md', 'IMPLEMENTATION-REPORT.md'), ('docs/USER-FEEDBACK-040-044-USER-CHECK.md', 'USER-ACCEPTANCE.md'), ('docs/UDE-Next-040-044-Implementation-Plan.md', 'IMPLEMENTATION-PLAN.md')]:
    shutil.copy2(ROOT / source, RELEASE / target)
for path in OUT.rglob('*'):
    if path.is_file() and path.suffix in ('.json', '.log', '.txt'): evidence.add(path)
cutoff = read(ROOT / 'evidence/stage53-feedback040-create-c65d02398dbb4c7b8440519d95211e5d/command.json')['started']
commands = []
for path in (ROOT / 'evidence').glob('*/command.json'):
    command = read(path)
    if command['started'] < cutoff: continue
    result_path = path.with_name('result.json')
    result = read(result_path) if result_path.exists() else None
    commands.append(dict(directory=rel(path.parent), command=command, result=result))
    assert 'product40' not in command['arguments']
    for name in ('command.json', 'result.json', 'platform.log', 'stderr.log'):
        p = path.with_name(name)
        if p.exists(): evidence.add(p)
commands.sort(key=lambda c: c['command']['started'])
output('commands.json', commands)
output('measurements043.json', read(OUT / 'measurements043.json'))
for path in evidence:
    target = verification / 'protocols' / path.relative_to(ROOT)
    target.parent.mkdir(parents=True, exist_ok=True); shutil.copy2(path, target)
summary = dict(status='PASS for executed non-window checks; user acceptance pending', productSha256=digest, baseCommit=BASE,
               implemented=['040', '041', '042', '043', '044'], checks=checks, windowsTestsRun=False, globalSecurityChanged=False,
               Test40Run=False, A05Run=False, stable=False, commitPush=False, failedAttemptsPreserved=True,
               limitations=['managed forms and ZUP payroll calculation NOT RUN', 'exact UI causes 042/044 not established', 'P12 preserved', 'compact index still scales with schema size'])
output('summary.json', summary)
paths = []
for name in ('src_next', 'src', 'schemas', 'tools', 'tests', 'experiments/config', 'experiments/config-8.3.27'):
    paths += [p for p in (ROOT / name).rglob('*') if p.is_file() and '__pycache__' not in p.parts]
paths += [ROOT / n for n in ('README.md', 'AGENTS.md', 'HANDOFF.md', 'docs/USER-FEEDBACK-040-044-REPORT.md', 'docs/USER-FEEDBACK-040-044-USER-CHECK.md', 'docs/UDE-Next-040-044-Implementation-Plan.md')]
output('source-sha256.json', {rel(p): sha(p) for p in paths})
with zipfile.ZipFile(RELEASE / 'UDE-Next-source.zip', 'w', compression=zipfile.ZIP_DEFLATED) as archive:
    for p in paths: archive.write(p, rel(p))
with zipfile.ZipFile(RELEASE / 'UDE-Next-source.zip') as archive: assert archive.testzip() is None
for args, name in [(['diff', '--stat'], 'git-diff-stat.txt'), (['diff', '--check'], 'git-diff-check.txt'), (['status', '--short'], 'git-status.txt'), (['diff', '--name-only'], 'changed-files.txt')]:
    process = subprocess.run(['git', '-c', 'core.quotepath=false'] + args, cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    (verification / name).write_bytes(process.stdout)
    if args == ['diff', '--check']: assert process.returncode == 0
changed = subprocess.check_output(['git', '-c', 'core.quotepath=false', 'diff', '--name-only'], cwd=ROOT).decode('utf-8').splitlines()
changed += subprocess.check_output(['git', '-c', 'core.quotepath=false', 'ls-files', '--others', '--exclude-standard'], cwd=ROOT).decode('utf-8').splitlines()
(verification / 'changed-files.txt').write_text('\n'.join(sorted(set(changed))) + '\n', encoding='utf-8')
release = dict(name='UDE-Next 040–044', status='provisional-user-acceptance-pending', stable=False, baseCommit=BASE,
               artifact='UDE-Next.epf', sha256=digest, bytes=PRODUCT.stat().st_size, source='UDE-Next-source.zip', sourceSha256=sha(RELEASE / 'UDE-Next-source.zip'),
               baselineArtifact=rel(BASELINE), baselineSha256=sha(BASELINE), planSha256=sha(ROOT / 'docs/UDE-Next-040-044-Implementation-Plan.md'),
               platform='8.3.27.2490', schemaStorage='segmented-2', oldSettingsMigration=False, manualAcceptance='NOT RUN',
               verification='verification/summary.json', measurements='verification/measurements043.json', createdAt=datetime.now().astimezone().isoformat())
(RELEASE / 'release.json').write_text(json.dumps(release, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
(RELEASE / 'SHA256SUMS.txt').write_text(digest + '  UDE-Next.epf\n' + sha(RELEASE / 'release.json') + '  release.json\n' + sha(RELEASE / 'UDE-Next-source.zip') + '  UDE-Next-source.zip\n', encoding='utf-8')
(RELEASE / 'README.md').write_text('# UDE-Next 040–044\n\nПредварительная поставка; приёмка pending. Начните с нового проекта.\n\n[Приёмка](USER-ACCEPTANCE.md) · [Отчёт](IMPLEMENTATION-REPORT.md) · [Проверки](verification/summary.json) · [SHA256](SHA256SUMS.txt).\n\nОкна и прикладной расчёт ЗУП не проверены автоматически. Стабильность не объявляется.\n', encoding='utf-8')
assert sha(RELEASE / 'UDE-Next.epf') == digest
print(json.dumps(dict(release=rel(RELEASE), sha256=digest, checks=len(checks), commands=len(commands), protocols=len(evidence)), ensure_ascii=False))
