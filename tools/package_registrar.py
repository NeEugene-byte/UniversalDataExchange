"""Verify actual final registrar delivery; retain explicit platform BLOCKED status."""
import hashlib
import json
import re
import shutil
import subprocess
import sys
from datetime import datetime
from pathlib import Path
from package_loading import ROOT, archive, git, native, rel, sha
from verify_loading import read, canonical, verify as verify_loading
from verify_stage53 import verify as verify_stage53
from verify_destinations import verify as verify_destinations
from verify_feedback_evidence import require, verify_package, verify as verify_feedback


def files_below(path):
    if path.is_file():
        return [path]
    return [p for p in path.rglob('*') if p.is_file() and '__pycache__' not in p.parts]


def verify_runtime(case, numbers, product_hash):
    result = {}
    for number in numbers:
        protocols = list(case.glob(f'runtime-product-{number}-*.txt'))
        require(protocols, f'missing runtime {case.name}/{number}')
        protocol = max(protocols, key=lambda p:p.stat().st_mtime_ns)
        text = protocol.read_text(encoding='utf-8-sig')
        require(f'PRODUCT{number}|PASS' in text and 'FAIL' not in text, f'latest test did not pass: {protocol}')
        fingerprints = sorted(case.glob(f'binary-product-{number}-*.json'), key=lambda p:p.stat().st_mtime_ns)
        require(fingerprints and read(fingerprints[-1])['product'] == product_hash, f'wrong binary tested: {number}')
        require(fingerprints[-1].stat().st_mtime_ns <= protocol.stat().st_mtime_ns, 'fingerprint newer than protocol')
        result[str(number)] = dict(protocol=rel(protocol), sha256=sha(protocol), binary=rel(fingerprints[-1]))
    return result


def protected_head(base):
    result = {}
    command = ['git','-c','core.quotepath=false','ls-tree','-r',base,'--','src','schemas','releases',
               'tools/Invoke-Platform.ps1','src_next/modules/НезависимыеЗаписиNext.bsl']
    for row in subprocess.check_output(command,cwd=ROOT).decode('utf-8').splitlines():
        info, name = row.split('\t',1)
        data = native(ROOT/name).read_bytes()
        result[name] = hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest() == info.split()[2]
    require(result and all(result.values()), 'initial source/history changed')
    return result


def package(settings_path):
    settings = read(settings_path)
    out, release = ROOT/settings['out'], ROOT/settings['release']
    require(not out.exists() and not release.exists(), 'never overwrite delivery or evidence')
    require(git('rev-parse','HEAD').strip() == settings['baseHead'], 'HEAD changed')
    product = ROOT/'build/next/Арт_ПроектОбменаДанными.epf'
    product_hash = sha(product)
    core_case, reference_case = ROOT/settings['core'], ROOT/settings['references']
    core = verify_runtime(core_case, settings['coreTests'], product_hash)
    references = verify_runtime(reference_case, settings['referenceTests'], product_hash)
    packages, receipts = {}, {}
    for case in (core_case, reference_case):
        for path in case.glob('product-*/Packages/*/*.exchange.zip'):
            packages[rel(path)] = verify_package(path)
        for path in case.rglob('*.json'):
            if not path.name.startswith(('plan-','intent-','prepared-','done-','rollback-')):
                continue
            envelope = read(path)
            digest = hashlib.sha256(canonical(envelope['data']).encode('utf-8')).hexdigest()
            require(digest == envelope['hash'], 'journal checksum: '+str(path))
            receipts[rel(path)] = digest
    require(any('/prepared-' in p for p in receipts) and any('/rollback-' in p for p in receipts), 'missing transaction evidence')
    negatives = read(reference_case/'semantic-negatives.json')
    require(len(negatives) == 15 and all(row['error'] for row in negatives), 'semantic negative diagnostics')
    require(len(list((reference_case/'negative').glob('*.exchange.zip'))) == 15, 'negative ZIP inventory')
    verify_loading(ROOT/settings['loading'])
    verify_stage53(ROOT/settings['stage53'], loading=True)
    verify_destinations(ROOT/settings['destinations'])
    verify_feedback(ROOT/settings['regression'])
    protection = protected_head(settings['baseHead'])
    authored = ROOT/'src_next/epf/Арт_ПроектОбменаДанными'
    compiled = ROOT/settings['compileConfig']/'DataProcessors/Арт_ПроектОбменаДанными'
    compiled_bsl = {p.relative_to(authored).as_posix():p.read_bytes() == (compiled/p.relative_to(authored)).read_bytes() for p in authored.rglob('*.bsl')}
    require(compiled_bsl and all(compiled_bsl.values()), 'compiled BSL differs from product sources')
    compile_runs = []
    for command in (ROOT/'evidence').glob('stage53-compile-*/command.json'):
        arguments = read(command)['arguments']
        if '/CheckConfig' in arguments and any(settings['compileCase'] in a for a in arguments):
            require(read(command.parent/'result.json')['exitCode'] == 0, 'module compilation failed')
            compile_runs.append(rel(command.parent))
    require(len(compile_runs) == 1, 'no unique fresh module compilation')
    roundtrip = read(ROOT/settings['roundtrip'])
    require(roundtrip['canonicalDumpEqual'] and all(roundtrip['authoredModulesPreserved'].values()), 'roundtrip failed')
    before = {rel(p):sha(p) for p in files_below(ROOT/'src_next/epf')}
    subprocess.run([sys.executable,str(ROOT/'tools/generate_next.py')],cwd=ROOT,check=True)
    after = {rel(p):sha(p) for p in files_below(ROOT/'src_next/epf')}
    require(before == after, 'source generation not reproducible')
    product_source = (authored/'Ext/ObjectModule.bsl').read_bytes()
    test_source = (ROOT/'build/next-tests-src/Арт_ПроектОбменаДаннымиТесты/Ext/ObjectModule.bsl').read_bytes()
    require(test_source.startswith(product_source), 'test/product core differs')
    source_text = product_source.decode('utf-8-sig')
    require('РежимЗаписиДокумента.Проведение' not in source_text and 'РежимЗаписиДокумента.ОтменаПроведения' not in source_text, 'posting route introduced')
    manifest = read(ROOT/'src_next/core-manifest.json')
    require(all(sha(ROOT/item['path']) == item['sha256'] for item in manifest['modules']), 'manifest source hash')
    native_protocol = (ROOT/'evidence/stage6-7-registrar-20261215-01/runtime-platform.txt').read_text(encoding='utf-8-sig')
    require(all(f'P{n}|PASS' in native_protocol for n in range(1,11)) and 'FAIL' not in native_protocol, 'P01-P10 not passed')
    native_failure = ROOT/'evidence/stage53-registrar-product40-d5f8551f8e7445d590fda2820a8ec76d'
    require(read(native_failure/'result.json')['exitCode'] == 1, 'native limitation not evidenced')
    require('SDBL' in (native_failure/'platform.log').read_text(encoding='utf-8-sig'), 'missing native SDBL')
    no_forms = read(ROOT/settings['noForms'])
    require(no_forms['passed'] and not no_forms['violations'], 'form call reachable from tests')
    require(sha(product) == product_hash, 'binary changed while checking')
    subprocess.run(['git','diff','--check'],cwd=ROOT,check=True)
    out.mkdir(); release.mkdir()
    for name,args in [('git-status.txt',('status','--short')),('git-diff-stat.txt',('diff','--stat'))]:
        (out/name).write_text(git(*args),encoding='utf-8')
    summary = dict(created=datetime.now().astimezone().isoformat(), baseHead=settings['baseHead'],finalHead=git('rev-parse','HEAD').strip(),
        status='PARTIAL; BLOCKED: native empty accumulation record set with compound dimension', userAcceptance='pending',
        windowTests='NOT RUN',commit=False,push=False,productSha256=product_hash,productCoreSha256=sha(authored/'Ext/ObjectModule.bsl'),
        coreTests=core,referenceTests=references,verifiedPositivePackages=packages,semanticNegatives=negatives,
        nativeExperiments=dict(P01_P10='PASS',P11='PASS; native duplicate rejection and transactional product rejection',P12='BLOCKED',P13='PASS; explicit document number generation in exchange loading',nativeFailure=rel(native_failure)),
        journalSha256=receipts,protectedInitialHeadFiles=protection,compiledExactBsl=compiled_bsl,compileRuns=compile_runs,
        roundtrip=settings['roundtrip'],reproducibleGeneration=True,sharedProductTestCore=True,noFormsCallGraph=no_forms,
        exportGroups=52,loadingIndependent=rel(ROOT/settings['loading']/'independent-verification.json'),
        notRun=['window/user acceptance','restricted roles','client-server','concurrent independent sessions','load and operational Stage 10'],
        readyForFullAcceptance=False,inputs=settings)
    (out/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
    verified = f'Окончательная EPF SHA-256: `{product_hash}`. Проверены {len(core)+len(references)} продуктовых групп на этом бинарнике; 52 экспортные группы; 15 семантически несовместимых ZIP и 6 базовых отрицательных ZIP. Положительные ZIP и журналы независимо проверены. Компиляция {len(compiled_bsl)} точных модулей без открытия форм, roundtrip и повторная генерация PASS. P01–P10 PASS; P12 BLOCKED. [Машинная сводка](../{rel(out)}/summary.json).'
    report = ROOT/'docs/STAGE6-7-REGISTRAR-REPORT.md'
    report.write_text(report.read_text(encoding='utf-8-sig').replace('<!-- VERIFIED_RESULTS -->',verified),encoding='utf-8-sig')
    shutil.copyfile(product, release/'UDE-Next.epf')
    (release/'README.md').write_text('# UDE-Next: 6 / 7.1 / 7.2, matchOnly\n\nЧастичная поставка с платформенным блокером P12; весь фронт не закрыт. Пользовательская приёмка pending.\n\nОтчёт и инструкция находятся в docs/STAGE6-7-REGISTRAR-REPORT.md и docs/STAGE6-7-REGISTRAR-USER-CHECK.md исходного архива. Хеши — release.json.\n',encoding='utf-8')
    (out/'git-status.txt').write_text(git('status','--short'),encoding='utf-8')
    sources = []
    for name in ('src','schemas','src_next','tools','tests','docs','experiments/config-stage4'):
        sources.extend(files_below(ROOT/name))
    sources += [ROOT/n for n in ('README.md','HANDOFF.md','AGENTS.md','.gitattributes','.gitignore')]
    archive(release/'UDE-Next-source.zip',sources)
    evidence = files_below(out)+[settings_path]
    evidence_roots = set(settings.get('additionalEvidence',[])) | {settings[k] for k in ('core','references','loading','stage53','destinations','regression')}
    for path in (ROOT/'evidence').glob('stage53-registrar-*'):
        evidence_roots.add(rel(path))
    for path in (ROOT/'evidence').glob('stage6-7-registrar-*'):
        if path != out:
            evidence_roots.add(rel(path))
    for name in evidence_roots:
        evidence.extend(files_below(ROOT/name))
    evidence += [ROOT/settings['roundtrip']]
    for name in settings.get('laboratoryConfigs',[]):
        evidence.extend(files_below(ROOT/name))
    archive(release/'UDE-Next-evidence.zip',evidence)
    delivery = dict(id=release.name,status=summary['status'],baseHead=settings['baseHead'],finalHead=summary['finalHead'],userAcceptance='pending',
        report='docs/STAGE6-7-REGISTRAR-REPORT.md',userCheck='docs/STAGE6-7-REGISTRAR-USER-CHECK.md',summary=rel(out/'summary.json'),archiveCrc='PASS',
        artifacts={p.name:dict(bytes=p.stat().st_size,sha256=sha(p)) for p in release.iterdir() if p.is_file()})
    (release/'release.json').write_text(json.dumps(delivery,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(dict(release=str(release),productSha256=product_hash,productGroups=len(core)+len(references),positivePackages=len(packages),status=summary['status']),ensure_ascii=False))


if __name__ == '__main__':
    package(Path(sys.argv[1]).resolve())
