"""Package current corrective evidence, keeping provisional and historical deliveries."""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
from datetime import datetime
import uuid
from package_loading import ROOT, native, sha, rel, archive, git
from package_registrar import verify_runtime, protected_head
from package_pre_acceptance import files_below, fresh_audit
from verify_loading import verify as verify_loading, read, canonical
from verify_stage53 import verify as verify_stage53
from verify_destinations import verify as verify_destinations
from verify_feedback_evidence import verify as verify_feedback, verify_package, require
from verify_stage52 import verify as verify_stage52

BASE = '86c61bbf3a3271be85d4c5c25011aae5d7e5266d'

def package(settings_path):
    settings = read(settings_path)
    out = ROOT / 'evidence/user-feedback-feedback-20261215-01'
    release = ROOT / 'releases/user-feedback-001-006-20261215-02'
    product = ROOT / 'build/next/Арт_ПроектОбменаДанными.epf'
    digest = sha(product)
    require(git('rev-parse', 'HEAD').strip() == BASE, 'HEAD changed')
    require({p.name for p in release.iterdir()} == {'UDE-Next.epf'}, 'Never overwrite completed delivery')
    require(sha(release / 'UDE-Next.epf') == digest, 'Different product in delivery')
    static = read(out / 'static.json')
    require(static['passed'], 'Current static check failed')
    rt = read(ROOT / settings['roundtrip'])
    require(rt['canonicalDumpEqual'] and all(rt['authoredModulesPreserved'].values()), 'Roundtrip failed')
    authored = ROOT / 'src_next/epf/Арт_ПроектОбменаДанными'
    compiled = ROOT / 'build/stage53-compile-config-feedback-20261215-final02/DataProcessors/Арт_ПроектОбменаДанными'
    exact = {rel(p):p.read_bytes() == (compiled / p.relative_to(authored)).read_bytes() for p in authored.rglob('*.bsl')}
    require(len(exact) == 9 and all(exact.values()), 'Compiled BSL differs')
    ui = ROOT / 'build/user-feedback-ui-exact-02/Арт_ПроектОбменаДанными'
    ui_exact = {rel(p):p.read_bytes() == (ui / p.relative_to(authored)).read_bytes() for p in authored.rglob('*.bsl')}
    require(all(ui_exact.values()), 'UI harness author modules differ')
    ui_checks = {
        'newAuto': 'custom Ссылка Поле / колонка источника' in (out / 'ui-new-auto-created-fields.txt').read_text(encoding='utf-8'),
        'auto': 'custom Ссылка Поле / колонка источника' in (out / 'ui-author-exact-auto-pass.txt').read_text(encoding='utf-8'),
        'virtual': 'custom Наименование Поле / колонка источника' in (out / 'ui-author-exact-virtual.txt').read_text(encoding='utf-8'),
        'realQuery': 'custom Наименование Поле / колонка источника' in (out / 'ui-author-exact-real.txt').read_text(encoding='utf-8'),
        'preview': 'custom UI Проверка Наименование' in (out / 'ui-author-exact-preview.txt').read_text(encoding='utf-8'),
        'zeroAndMissingUuid': 'показано 0 строк' in (out / 'ui-preview-zero-new-schema.txt').read_text(encoding='utf-8'),
        'staleRowsCleared': 'custom UI Проверка Наименование' not in (out / 'ui-preview-cleared-after-edit.txt').read_text(encoding='utf-8'),
    }
    require(all(ui_checks.values()), 'UI evidence incomplete')
    mode_results = {}
    evidence_roots = {rel(out)}
    for mode in ('corrective', 'stage53', 'destinations', 'regression', 'product'):
        fingerprints = sorted(out.glob(f'binary-{mode}-*.json'), key=lambda p:p.stat().st_mtime_ns)
        fingerprint = next(p for p in reversed(fingerprints) if read(p)['product'] == digest)
        stamp = fingerprint.stem.removeprefix('binary-' + mode + '-')
        protocol = out / f'{mode}-{stamp}.txt'
        text = protocol.read_text(encoding='utf-8-sig')
        require('END|FAIL' not in text and f'END|PASS|{mode}' in text, 'Runtime failed: ' + mode)
        mode_results[mode] = dict(protocol=rel(protocol), fingerprint=rel(fingerprint), productSha256=digest)
    core_case = ROOT / 'evidence/stage6-7-registrar-audit-feedback-core-20261215-02'
    reference_case = ROOT / 'evidence/stage6-7-registrar-feedback-refs-20261215-02'
    core = verify_runtime(core_case, list(range(1,27)) + list(range(30,35)) + [36,37,39,44], digest)
    references = verify_runtime(reference_case, [27,28,29,35,38,41,42,43], digest)
    audits = {mode:fresh_audit(core_case,mode,digest) for mode in ('audit-plan','audit-size')}
    for key in ('stage53', 'destinations', 'regression', 'loading'):
        evidence_roots.add(settings[key])
    verify_stage53(ROOT / settings['stage53'], loading=True)
    verify_destinations(ROOT / settings['destinations'])
    verify_feedback(ROOT / settings['regression'])
    verify_stage52(ROOT / settings['regression'])
    loading = ROOT / settings['loading']
    require(read(loading / 'binary.json')['product'] == digest, 'Loading binary differs')
    verify_loading(loading)
    negatives = read(reference_case / 'semantic-negatives.json')
    require(len(negatives) == 15 and all(row['error'] for row in negatives), 'Negative semantic packets not rejected')
    packages, receipts = {}, {}
    for case in (core_case, reference_case):
        for path in case.glob('product-*/Packages/*/*.exchange.zip'):
            packages[rel(path)] = verify_package(path)
        for path in files_below(case):
            if not path.name.startswith(('plan-','intent-','prepared-','done-','rollback-')) or path.suffix != '.json':
                continue
            data = read(native(path))
            require(hashlib.sha256(canonical(data['data']).encode()).hexdigest() == data['hash'], 'Receipt checksum mismatch')
            receipts[rel(path)] = sha(path)
    protection = protected_head(BASE)
    generated = [p for folder in ('src_next/epf','src_next/schemas') for p in files_below(ROOT / folder)]
    generated += [ROOT / 'src_next/core-manifest.json', ROOT / 'src_next/dependency-manifest.json']
    before = {rel(p):sha(p) for p in generated}
    for iteration in range(2):
        subprocess.run([sys.executable,str(ROOT / 'tools/generate_next.py')],cwd=ROOT,check=True)
        require(before == {rel(p):sha(p) for p in generated}, 'Generation changed source')
    require(sha(product) == digest, 'Product changed')
    subprocess.run(['git','diff','--check'],cwd=ROOT,check=True)
    summary = dict(created=datetime.now().astimezone().isoformat(), baseHead=BASE, headAtPackaging=git('rev-parse','HEAD').strip(),
        productSha256=digest, status='PRELIMINARY; owner acceptance pending', stable=False, userAcceptance='pending',
        issue001=dict(rootCause='Repeated row activation after server-side link-choice control updates; unchanged-row context now guarded before the call',
                      control='same 7 form rows before/after; disabling activation or guarding the unchanged context restores visible rows',
                      secondaryDefect='empty query table erased two saved fields in baseline; now rejected before mutation'),
        modes=mode_results, coreTests=core, referenceTests=references, audits=audits, semanticNegatives=negatives,
        packages=packages, journalSha256=receipts, compiledExactBsl=exact, uiHarnessExactBsl=ui_exact, uiChecks=ui_checks,
        uiMechanism='Temporary wrapper adds only a driver form; all nine product BSL modules unchanged; native managed forms plus Sky observation',
        roundtrip=settings['roundtrip'], reproducibleGeneration=True, protectedBaselineFiles=protection,
        routeChecks={name:read(out / (name + '.json'))['passed'] for name in ('routes','registrar-routes','loading-source','loading-target')},
        stage53=settings['stage53'], destinations=settings['destinations'], regression=settings['regression'], loading=settings['loading'],
        limitations=['P12 retained; unsafe native Test=40 NOT RUN','A05 two-session race NOT RUN; previous connection limit retained',
                     'full owner acceptance pending','restricted roles, client-server and target business handlers NOT RUN',
                     'UI multi-set unsaved edits, cancellation and all long-type/large-preview combinations not exhaustively accepted'],
        commit=False,push=False)
    if (out / 'owner-acceptance.json').exists():
        summary['ownerChecks'] = read(out / 'owner-acceptance.json')
    require(all(summary['routeChecks'].values()), 'A non-window route failed')
    (out / 'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
    for name,args in {'git-status.txt':['status','--short'], 'git-diff-stat.txt':['diff','--stat'], 'git-diff.patch':['diff','--binary']}.items():
        (out / name).write_text(git(*args),encoding='utf-8')
    evidence_roots |= {rel(core_case),rel(reference_case)}
    for path in (ROOT / 'evidence').iterdir():
        command = path / 'command.json'
        if command.exists() and any('feedback-' in str(arg) for arg in read(command)['arguments']):
            evidence_roots.add(rel(path))
    staging = ROOT / ('build/user-feedback-package-' + uuid.uuid4().hex)
    staging.mkdir()
    source_files = []
    for folder in ('src','schemas','src_next','tools','tests','docs','experiments/config-stage4'):
        source_files += files_below(ROOT / folder)
    source_files += [ROOT / p for p in ('README.md','HANDOFF.md','AGENTS.md','.gitignore','.gitattributes')]
    archive(staging / 'UDE-Next-source.zip', source_files)
    evidence_files = [settings_path, ROOT / settings['roundtrip']]
    for folder in evidence_roots:
        evidence_files += files_below(ROOT / folder)
    for folder in settings['laboratoryConfigs']:
        evidence_files += files_below(ROOT / folder)
    evidence_files += [ROOT / path for path in settings.get('additionalFiles', [])]
    archive(staging / 'UDE-Next-evidence.zip', evidence_files)
    for name in ('UDE-Next-source.zip','UDE-Next-evidence.zip'):
        shutil.copyfile(staging / name, release / name)
    (release / 'README.md').write_text('# UDE-Next: корректирующая поставка 001–006\n\nПредварительная сборка; полная пользовательская приёмка pending. Первопричина 001 локализована и исправлена, строки показаны оконной регрессией точных модулей в собственной лаборатории.\n\nУстанавливать только UDE-Next.epf этой папки. Отчёт: docs/USER-FEEDBACK-001-006-REPORT.md; приёмка: docs/USER-FEEDBACK-001-006-USER-CHECK.md. P12/A05 сохранены, стабильность не объявляется. Поставка …-01 сохранена как неудачная предварительная проверка 001.\n',encoding='utf-8')
    manifest = dict(id=release.name,status=summary['status'],baseHead=BASE,headAtPackaging=summary['headAtPackaging'],commit=False,push=False,
        stable=False,userAcceptance='pending',report='docs/USER-FEEDBACK-001-006-REPORT.md',userCheck='docs/USER-FEEDBACK-001-006-USER-CHECK.md',
        summary=rel(out / 'summary.json'),archiveCrc='PASS',issue001='root cause corrected; author-exact UI regression PASS; owner checks separately recorded',
        artifacts={p.name:dict(bytes=p.stat().st_size,sha256=sha(p)) for p in release.iterdir() if p.is_file()})
    (release / 'release.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(dict(release=rel(release),productSha256=digest,productGroups=len(core)+len(references),ui=ui_checks),ensure_ascii=False))

if __name__ == '__main__':
    package(Path(sys.argv[1]).resolve())
