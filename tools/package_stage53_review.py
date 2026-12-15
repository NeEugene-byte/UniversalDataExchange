"""Package the verified partial implementation; never overwrite a release."""
import csv
import hashlib
import json
import shutil
import subprocess
import zipfile
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'evidence/stage53-20261215-02'
RELEASE = ROOT / 'releases/stage5.3-partial-20261215-01'
NEXT = ROOT / 'src_next/epf/Арт_ПроектОбменаДанными'
NEW_TESTS = ROOT / 'evidence/stage53-tests-bca44424-aa27-422c-a0a4-2f0e56bdd3b3'
REGRESSION = ROOT / 'evidence/feedback-run-b893c7d2-35be-458f-9cf9-3c3376fdc887'
ROUNDTRIP = ROOT / 'build/next/stage53-roundtrip-ad07b2be93c4412694e9b30af1e1332d/verification.json'
COMPILE = ROOT / 'build/stage53-compile-config-20261215-02/DataProcessors/Арт_ПроектОбменаДанными'
TEST_RUN = ROOT / 'evidence/stage53-stage53-413ef557f0eb4400aab65cd5c48efe6e'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def relative(path):
    return path.relative_to(ROOT).as_posix()


def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def git(*args):
    return subprocess.check_output(['git', '-c', 'core.quotepath=false', *args], cwd=ROOT).decode('utf-8')


def archive(path, files):
    with zipfile.ZipFile(path, 'x', compression=zipfile.ZIP_DEFLATED, compresslevel=9) as output:
        for item in sorted(set(files)):
            output.write(item, relative(item))
    with zipfile.ZipFile(path) as output:
        assert output.testzip() is None, path


def main():
    assert git('rev-parse', 'HEAD').strip() == 'fe1a4b1d7ad66b679262b619466b244043a95925'
    new = read(NEW_TESTS / 'stage53-independent-verification.json')
    old = read(REGRESSION / 'independent-verification.json')
    counters = read(REGRESSION / 'stage52-independent-verification.json')
    assert new['passed'] and old['passed'] and counters['passed']
    assert read(ROUNDTRIP)['canonicalDumpEqual']
    assert read(OUT / 'reproducibility.json')['passed']
    compiled = {relative(path): sha(path) == sha(COMPILE / path.relative_to(NEXT))
                for path in NEXT.rglob('*.bsl')}
    assert all(compiled.values()), 'The exact current BSL modules must be covered by compilation'
    with (TEST_RUN / 'source-sha256.csv').open(encoding='utf-8-sig', newline='') as stream:
        hashes = {str(Path(row['Path'])).casefold(): row['Hash'].lower() for row in csv.DictReader(stream)}
    core = NEXT / 'Ext/ObjectModule.bsl'
    assert hashes[str(core).casefold()] == sha(core), 'Final product core differs from tested core'
    diff_check = subprocess.run(['git', 'diff', '--check'], cwd=ROOT, capture_output=True)
    assert diff_check.returncode == 0, diff_check.stdout.decode('utf-8')
    RELEASE.mkdir(exist_ok=False)
    shutil.copyfile(ROOT / 'build/next/Арт_ПроектОбменаДанными.epf', RELEASE / 'UDE-Next.epf')
    (RELEASE / 'README.md').write_text(
        '# UDE-Next, промежуточная поставка 5.3\n\n'
        'Полный фронт 5.3–5.4 не завершён: 002 не реализовано, 006 частично, загрузчик 5.4 BLOCKED. '
        'Приёмка pending; этап 6 не начат.\n\n'
        'Продуктовая EPF — UDE-Next.epf. Тестовая EPF не включена как продукт. '
        'Результаты: 7 новых и 27 регрессионных групп, 14 ZIP, компиляция 8 форм без их открытия, '
        'продуктовый экспорт/reader и обратная сборка.\n\n'
        'Отчёт: docs/STAGE5-3-IMPLEMENTATION-REPORT.md; ручная проверка: docs/STAGE5-3-USER-CHECK.md. '
        'Документы и воспроизводимые исходники — в UDE-Next-source.zip; фактические протоколы — в UDE-Next-evidence.zip.\n', encoding='utf-8')
    (OUT / 'git-status.txt').write_text(git('status', '--short'), encoding='utf-8')
    (OUT / 'git-diff-stat.txt').write_text(git('diff', '--stat'), encoding='utf-8')
    (OUT / 'git-diff-check.txt').write_text('PASS: git diff --check; exit=0; output empty\n', encoding='utf-8')
    platforms = {}
    for path in sorted((ROOT / 'evidence').glob('stage53-*')):
        if not (path / 'command.json').exists():
            continue
        platforms[relative(path)] = dict(command=read(path / 'command.json'),
            result=read(path / 'result.json') if (path / 'result.json').exists() else None)
    summary = dict(created=datetime.now().astimezone().isoformat(), baseHead=git('rev-parse', 'HEAD').strip(),
        status='PARTIAL; complete 5.3/5.4 export gate BLOCKED',
        requirements={
            'UDE-5.3-001': dict(status='PASS', scope='implemented core + syntax compilation; window checks NOT RUN'),
            'UDE-5.3-002': dict(status='BLOCKED', reason='cross-layer implementation of destination identities and reference resolution is incomplete; sourceType restriction retained'),
            'UDE-5.3-003': dict(status='PASS', scope='implemented service + syntax compilation; window checks NOT RUN'),
            'UDE-5.3-004': dict(status='PASS', scope='implemented typed bindings; executed scenarios listed in results; application-specific reference/UI cases NOT RUN'),
            'UDE-5.3-005': dict(status='PASS', scope='core + syntax compilation; context behavior in live UI NOT RUN; legacy fields are read-only compatibility input'),
            'UDE-5.3-006': dict(status='BLOCKED', implemented='UUID owner, service column, row order, two owners/two table parts, negatives PASS', reason='multiple-destination rule assignment depends on 002')},
        stages={'5.3':'BLOCKED / partial implementation; user acceptance pending',
                '5.4':'BLOCKED / adaptation not performed before complete export gate',
                '6':'NOT RUN / not started'},
        tests={
            'new': dict(status='PASS', groups=new['groups'], protocol=relative(NEW_TESTS / 'results.txt'), verification=relative(NEW_TESTS / 'stage53-independent-verification.json')),
            'regression': dict(status='PASS', groups=sum('|PASS|' in s for s in (REGRESSION / 'results.txt').read_text(encoding='utf-8-sig').splitlines() if not s.startswith('END|')), packages=len(old['packages']), protocol=relative(REGRESSION / 'results.txt'), verification=relative(REGRESSION / 'stage52-independent-verification.json')),
            'compile': dict(status='PASS', protocol='evidence/stage53-compile-modules-93cb8c33d92f4756a18af7fe0a1d80c3/platform.log', exactBsl=compiled),
            'roundtrip': dict(status='PASS', protocol=relative(ROUNDTRIP)),
            'generation': dict(status='PASS', protocol=relative(OUT / 'reproducibility.json')),
            'timeout': dict(status='PASS', protocol='evidence/stage53-timeout-proof-7fbb780a0d924b42acd4206977c2e9b5/proof.json'),
            'product': dict(status='PASS', protocol='evidence/stage53-product-0396be529db741d2a602a031e65489de/result.json', scope='actual product export -> ZIP -> native reader; no target data write'),
            'windows': dict(status='NOT RUN', reason='explicit user prohibition'),
            'loadEndToEnd': dict(status='BLOCKED', reason='002 and complete export gate unfinished; loader not adapted'),
            'historicalPreservation': dict(status='PASS', files=len(new['preservedHistoricalFiles']))},
        productCoreSha256=sha(core), productSha256=sha(RELEASE / 'UDE-Next.epf'),
        git=dict(headUnchanged=True, commit=False, push=False, diffCheck='PASS', status=relative(OUT / 'git-status.txt')),
        platformAttempts=platforms)
    (OUT / 'summary.json').write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding='utf-8')
    source_files = []
    for folder in ('src','schemas','src_next','tools','tests','docs','experiments/config-stage4'):
        source_files += [p for p in (ROOT / folder).rglob('*') if p.is_file() and '__pycache__' not in p.parts]
    source_files += [ROOT / name for name in ('README.md','HANDOFF.md','AGENTS.md','.gitattributes','.gitignore')]
    archive(RELEASE / 'UDE-Next-source.zip', source_files)
    evidence_dirs = [p for p in (ROOT / 'evidence').glob('stage53-*') if p.is_dir()]
    evidence_dirs += [NEW_TESTS, REGRESSION]
    for name in ('138992c3-03df-47b9-810b-aa60e04459ba','458d2c67-45cd-484c-9f94-f9ba9626ba7e',
                 '7f0c5fc0-1cd6-49d7-822e-1329c0f2186b','0ca8a587-c40a-431d-b96f-17e28c65b414',
                 'c72d9008-7766-4a16-84be-1bfb83abba7d'):
        evidence_dirs.append(ROOT / f'evidence/feedback-run-{name}')
    evidence_files = [p for folder in evidence_dirs for p in folder.rglob('*') if p.is_file()]
    evidence_files += [ROUNDTRIP]
    for folder in ('build/stage53-config-20261215-02','build/stage53-compile-config-20261215-02'):
        evidence_files += [p for p in (ROOT / folder).rglob('*') if p.is_file()]
    archive(RELEASE / 'UDE-Next-evidence.zip', evidence_files)
    delivery = dict(id=RELEASE.name, status='partial implementation; 5.3/5.4 not technically complete',
        baseHead=summary['baseHead'], userAcceptance='pending', stage6='not started',
        product='UDE-Next.epf', productCoreSha256=sha(core), summary=relative(OUT / 'summary.json'),
        report='docs/STAGE5-3-IMPLEMENTATION-REPORT.md', userCheck='docs/STAGE5-3-USER-CHECK.md',
        artifacts={p.name:dict(bytes=p.stat().st_size, sha256=sha(p)) for p in RELEASE.iterdir() if p.is_file()},
        archiveCrc='PASS', generated='src_next/epf, src_next/schemas, core-manifest.json, dependency-manifest.json')
    (RELEASE / 'release.json').write_text(json.dumps(delivery, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps(dict(release=str(RELEASE), productSha256=summary['productSha256'], newGroups=new['groups'], regressionGroups=summary['tests']['regression']['groups'], status=delivery['status']), ensure_ascii=False))


if __name__ == '__main__':
    main()
