"""Verify the one-line correction and preserve every other existing product file."""
import hashlib
import json
import shutil
import subprocess
import zipfile
from pathlib import Path

R = Path(__file__).resolve().parents[1]
O = R / 'evidence/navigation049'
D = R / 'releases/navigation-049-20261216-01'
author = 'src_next/forms/МастерПравила.bsl'
derived = 'src_next/epf/Арт_ПроектОбменаДанными/Forms/Арт_МастерПравила/Ext/Form/Module.bsl'
P = R / 'build/next/Арт_ПроектОбменаДанными.epf'
def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):
    return json.loads(p.read_text(encoding='utf-8-sig'))
def put(p, value):
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

assert not D.exists(), 'Never overwrite a delivery'
before = (O / 'master-before.bsl').read_text(encoding='utf-8-sig')
after = (R / author).read_text(encoding='utf-8-sig')
assert before.replace('Процедура ШагиПриСменеСтраницы(ТекущаяСтраница)', 'Процедура ШагиПриСменеСтраницы(Элемент, ТекущаяСтраница)') == after
assert after == (R / derived).read_text(encoding='utf-8-sig')
baseline = read(O / 'baseline.json')
changed = [p for p, digest in baseline.items() if not (R / p).exists() or sha(R / p) != digest]
assert set(changed) == {author, derived}, changed
assert sha(R / author) == read(O / 'model-source.json')['authorSha256']
assert 'END|PASS|navigation049' in (O / 'runtime.txt').read_text(encoding='utf-8-sig')
assert 'END|FAIL' not in (O / 'runtime.txt').read_text(encoding='utf-8-sig')
assert read(O / 'routes.json')['passed']
base = (O / 'base-head.txt').read_text(encoding='utf-8')
assert subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=R).decode().strip() == base
compile_dir = R / 'evidence/stage53-compile-modules-84d635a8a50f44bfb4245de56ba6eb51'
assert read(compile_dir / 'result.json')['exitCode'] == 0
D.mkdir(parents=True)
V = D / 'verification'
V.mkdir()
shutil.copy2(P, D / 'UDE-Next.epf')
shutil.copy2(R / 'docs/NAVIGATION-049.md', D / 'REPORT-AND-USER-CHECK.md')
for p in O.iterdir():
    if p.is_file():
        shutil.copy2(p, V / p.name)
shutil.copytree(compile_dir, V / 'compilation')
summary = dict(status='BUILD_COMPILATION_AND_NON_WINDOW_MODEL_PASS; WINDOW_ACCEPTANCE_PENDING',
    baseHead=base, productSha256=sha(P), changedExistingProductFiles=changed,
    unchangedExistingProductFiles=len(baseline) - len(changed),
    authoredChange='One added parameter: Элемент before ТекущаяСтраница',
    previous047048Preserved=True, objectModuleUnchanged=True,
    compilation='PASS: thin client, server, handlers', nativeModel='PASS: six pages, repeat, dirty return, old argument binding',
    actualWindowEventDispatch='NOT RUN', actualDialog='NOT RUN', realZup='NOT RUN', realBsp='NOT RUN')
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
put(D / 'release.json', dict(name='UDE-Next navigation 049', baseHead=base,
    binary=dict(path='UDE-Next.epf', sha256=sha(P)), verification='verification/summary.json',
    userAcceptance='PENDING', commitPerformed=False, pushPerformed=False,
    filesSha256={p.relative_to(D).as_posix(): sha(p) for p in D.rglob('*') if p.is_file()}))
(D / 'SHA256SUMS.txt').write_text(''.join(f'{sha(p)}  {p.relative_to(D).as_posix()}\n' for p in sorted(D.rglob('*')) if p.is_file()), encoding='utf-8')
print(json.dumps(summary, ensure_ascii=False))
