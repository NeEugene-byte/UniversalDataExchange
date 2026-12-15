"""Fresh pre-acceptance delivery. Never imports historical PASS into current gates."""
import json
from pathlib import Path
import shutil
import subprocess
import sys
from datetime import datetime
from package_loading import ROOT, native, sha, rel, archive, git
from package_registrar import verify_runtime, protected_head
from verify_loading import read, verify as verify_loading, canonical
from verify_stage53 import verify as verify_stage53
from verify_destinations import verify as verify_destinations
from verify_feedback_evidence import require, verify_package, verify as verify_feedback


def files_below(path):
    # Journal filenames can exceed MAX_PATH; include them in evidence as well.
    absolute = str(path.resolve())
    extended = Path('\\\\?\\' + absolute) if absolute[1:3] == ':\\' else path
    if extended.is_file():
        return [path]
    return [path / p.relative_to(extended) for p in extended.rglob('*') if p.is_file() and '__pycache__' not in p.parts]


def fresh_audit(case, mode, digest):
    fingerprints = [p for p in case.glob(f'binary-final-{mode}-*.json') if read(p)['product'] == digest]
    require(fingerprints, 'No final binary fingerprint: '+mode)
    fingerprint = max(fingerprints, key=lambda p:p.stat().st_mtime_ns)
    started = datetime.fromisoformat(read(fingerprint)['started']).timestamp()
    protocols = [p for p in case.glob(f'audit-{mode}-*.txt') if p.stat().st_mtime >= started]
    require(len(protocols) == 1, 'No unique fresh final audit protocol: '+mode)
    text = protocols[0].read_text(encoding='utf-8-sig')
    require(f'END|PASS|{mode}' in text and 'END|FAIL' not in text, 'Audit driver failed')
    if mode == 'audit-plan':
        rows = [line for line in text.splitlines() if line.startswith('A06|')]
        require(len(rows) == 15 and all('|REJECTED|' in row for row in rows), 'Mutated plan accepted')
    elif mode == 'audit-size':
        require('A14|writeRejected=Да|readRejected=Нет' in text and 'load.journal.size' in text, 'Oversized journal was not rejected by expected guard')
        run = protocols[0].stem.removeprefix('audit-audit-size-')
        require(not list((case/f'size-{run}').rglob('plan-*.json')), 'Oversized plan file published')
    return dict(protocol=rel(protocols[0]), fingerprint=rel(fingerprint), sha256=sha(protocols[0]))


def package(settings_path):
    settings = read(settings_path)
    release, out = ROOT/settings['release'], ROOT/settings['out']
    require(not release.exists() and not out.exists(), 'Never overwrite delivery or summary')
    require(git('rev-parse','HEAD').strip() == settings['baseHead'], 'HEAD changed')
    product = ROOT/'build/next/Арт_ПроектОбменаДанными.epf'
    digest = sha(product)
    core_case, reference_case, audit_case = [ROOT/settings[k] for k in ('core','references','audit')]
    core = verify_runtime(core_case, settings['coreTests'], digest)
    references = verify_runtime(reference_case, settings['referenceTests'], digest)
    audit = {mode:fresh_audit(audit_case,mode,digest) for mode in ('audit-plan','audit-size')}
    metrics = read(ROOT/settings['metrics'])
    require(all(metrics[str(n)]['equivalent'] for n in (100,1000)), 'Plan semantics changed')
    require(metrics['1000']['reductionPercent'] > 0, 'No measured improvement for A01')
    static = read(ROOT/settings['static'])
    require(static['passed'] and not static['removedFunctions'], 'Static protection failed')
    no_forms = read(ROOT/settings['noForms'])
    require(no_forms['passed'] and not no_forms['violations'], 'Window call reachable')
    roundtrip = read(ROOT/settings['roundtrip'])
    require(roundtrip['canonicalDumpEqual'] and all(roundtrip['authoredModulesPreserved'].values()), 'Roundtrip failed')
    authored = ROOT/'src_next/epf/Арт_ПроектОбменаДанными'
    compiled = ROOT/settings['compileConfig']/'DataProcessors/Арт_ПроектОбменаДанными'
    exact = {p.relative_to(authored).as_posix():p.read_bytes() == (compiled/p.relative_to(authored)).read_bytes() for p in authored.rglob('*.bsl')}
    require(exact and all(exact.values()), 'Compiled BSL differs')
    compile_runs = []
    evidence_roots = set(settings.get('additionalEvidence', []))
    for path in (ROOT/'evidence').iterdir():
        if not path.is_dir():
            continue
        command = path/'command.json'
        if command.exists():
            arguments = read(command)['arguments']
            if any('audit-' in str(arg) for arg in arguments):
                evidence_roots.add(rel(path))
            if '/CheckConfig' in arguments and any(settings['compileCase'] in str(arg) for arg in arguments):
                require(read(path/'result.json')['exitCode'] == 0, 'Final compilation failed')
                compile_runs.append(rel(path))
        if path.name.startswith(('stage53-audit-','stage53-preaccept-')):
            evidence_roots.add(rel(path))
    require(len(compile_runs) == 1, 'No unique final compile')
    packages, receipts = {}, {}
    for case in (core_case, reference_case):
        for path in case.glob('product-*/Packages/*/*.exchange.zip'):
            packages[rel(path)] = verify_package(path)
        for path in case.rglob('*.json'):
            if not path.name.startswith(('plan-','intent-','prepared-','done-','rollback-')):
                continue
            data = read(path)
            import hashlib
            require(hashlib.sha256(canonical(data['data']).encode()).hexdigest() == data['hash'], 'Journal checksum mismatch')
            receipts[rel(path)] = sha(path)
    negatives = read(reference_case/'semantic-negatives.json')
    require(len(negatives) == 15 and all(row['error'] for row in negatives), 'Semantic negative packets did not fail')
    verify_loading(ROOT/settings['loading'])
    verify_stage53(ROOT/settings['stage53'], loading=True)
    verify_destinations(ROOT/settings['destinations'])
    regression = ROOT/settings['regression']
    verify_feedback(regression)
    protection = protected_head(settings['baseHead'])
    generated = [p for folder in ('src_next/epf','src_next/schemas') for p in files_below(ROOT/folder)]
    generated += [ROOT/'src_next/core-manifest.json', ROOT/'src_next/dependency-manifest.json']
    before = {rel(p):sha(p) for p in generated}
    for iteration in range(2):
        subprocess.run([sys.executable,str(ROOT/'tools/generate_next.py')],cwd=ROOT,check=True)
        require(before == {rel(p):sha(p) for p in generated}, 'Generation changed source')
    subprocess.run(['git','diff','--check'],cwd=ROOT,check=True)
    require(sha(product) == digest, 'Final binary changed')
    out.mkdir()
    summary = dict(created=datetime.now().astimezone().isoformat(), baseHead=settings['baseHead'], finalHead=git('rev-parse','HEAD').strip(),
        status='PARTIAL / PRE-ACCEPTANCE; A05 BLOCKED; P12 retained; user acceptance pending', productSha256=digest,
        coreTests=core, referenceTests=references, audit=audit, metrics=settings['metrics'], static=settings['static'], noForms=settings['noForms'],
        verifiedPositivePackages=packages, journalSha256=receipts, semanticNegatives=negatives, compiledExactBsl=exact, compileRuns=compile_runs,
        roundtrip=settings['roundtrip'], reproducibleGeneration=True, protectedInitialHeadFiles=protection,
        exportVerification=rel(ROOT/settings['stage53']/'stage53-independent-verification.json'),
        destinationsVerification=rel(ROOT/settings['destinations']/'independent-verification.json'),
        loadingVerification=rel(ROOT/settings['loading']/'independent-verification.json'),
        regression=settings['regression'], userAcceptance='pending', readyForFullAcceptance=False, stable=False, commit=False, push=False,
        notRun=['window tests and user acceptance','restricted roles','client-server','full semantic line-by-line audit of every historical module','large map and parameter profiles','peak memory','10k-object SCC load'],
        blocked=['A05 two-session race: training platform connection limit','10000-row benchmark: training platform table-part limit','P12 native compound accumulation clear'], inputs=settings)
    (out/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
    (out/'git-status.txt').write_text(git('status','--short'),encoding='utf-8')
    (out/'git-diff-stat.txt').write_text(git('diff','--stat'),encoding='utf-8')
    release.mkdir()
    shutil.copyfile(product, release/'UDE-Next.epf')
    (release/'README.md').write_text('# Next перед приёмкой\n\nТестовая частичная поставка. A05 BLOCKED, P12 сохранён. Не стабильный выпуск; приёмка pending.\n\nОтчёт: docs/PRE-ACCEPTANCE-REFACTOR-REPORT.md; ручная проверка: docs/PRE-ACCEPTANCE-USER-CHECK.md. Устанавливать только UDE-Next.epf этой поставки.\n',encoding='utf-8')
    source_files = []
    for folder in ('src','schemas','src_next','tools','tests','docs','experiments/config-stage4'):
        source_files += [p for p in files_below(ROOT/folder) if '__pycache__' not in p.parts]
    source_files += [ROOT/p for p in ('README.md','HANDOFF.md','AGENTS.md','.gitignore','.gitattributes')]
    archive(release/'UDE-Next-source.zip', source_files)
    evidence_roots |= {settings[k] for k in ('core','references','audit','loading','stage53','destinations','regression','out')}
    evidence_files = [settings_path, ROOT/settings['roundtrip']]
    for folder in evidence_roots:
        evidence_files += files_below(ROOT/folder)
    for folder in settings.get('laboratoryConfigs', []):
        evidence_files += files_below(ROOT/folder)
    archive(release/'UDE-Next-evidence.zip', evidence_files)
    delivery = dict(id=release.name,status=summary['status'],baseHead=settings['baseHead'],finalHead=summary['finalHead'],userAcceptance='pending',stable=False,
        report='docs/PRE-ACCEPTANCE-REFACTOR-REPORT.md',userCheck='docs/PRE-ACCEPTANCE-USER-CHECK.md',summary=rel(out/'summary.json'),archiveCrc='PASS',
        artifacts={p.name:dict(bytes=p.stat().st_size,sha256=sha(p)) for p in release.iterdir() if p.is_file()})
    (release/'release.json').write_text(json.dumps(delivery,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(dict(release=rel(release),productSha256=digest,groups=len(core)+len(references),status=summary['status']),ensure_ascii=False))


if __name__ == '__main__':
    package(Path(sys.argv[1]).resolve())
