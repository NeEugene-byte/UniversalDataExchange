"""Package the verified 002 checkpoint without replacing any previous release."""
import csv
import hashlib
import json
import shutil
import subprocess
import sys
import zipfile
from datetime import datetime
from pathlib import Path
from verify_destinations import verify as verify_destinations
from verify_feedback_evidence import verify as verify_feedback, verify_package, require
from verify_stage52 import verify as verify_stage52
from verify_stage53 import verify as verify_stage53

ROOT = Path(__file__).resolve().parents[1]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def rel(path):
    return path.relative_to(ROOT).as_posix()


def git(*args):
    return subprocess.check_output(['git', '-c', 'core.quotepath=false', *args], cwd=ROOT).decode('utf-8')


def archive(path, files):
    with zipfile.ZipFile(path, 'x', compression=zipfile.ZIP_DEFLATED, compresslevel=9) as output:
        for item in sorted(set(files)):
            output.write(item, rel(item))
    with zipfile.ZipFile(path) as output:
        require(output.testzip() is None, 'release archive CRC')


def main(inputs):
    settings = read(inputs)
    out = ROOT / settings['out']
    release = ROOT / settings['release']
    require(not out.exists() and not release.exists(), 'checkpoint must be new')
    require(git('rev-parse', 'HEAD').strip() == settings['baseHead'], 'HEAD changed')
    cases = {key: ROOT / settings[key] for key in ('destinations', 'stage53', 'regression')}
    verify_destinations(cases['destinations'])
    verify_stage53(cases['stage53'])
    verify_feedback(cases['regression'])
    verify_stage52(cases['regression'])
    roundtrip = read(ROOT / settings['roundtrip'])
    require(roundtrip['canonicalDumpEqual'] and all(roundtrip['authoredModulesPreserved'].values()), 'roundtrip failed')
    product_source = ROOT / 'src_next/epf/Арт_ПроектОбменаДанными'
    core = product_source / 'Ext/ObjectModule.bsl'
    compiled = ROOT / settings['compiled']
    compilation = {rel(path): sha(path) == sha(compiled / path.relative_to(product_source)) for path in product_source.rglob('*.bsl')}
    require(all(compilation.values()), 'compiled BSL differs')
    for driver_name in settings['runtimeDrivers']:
        driver = ROOT / driver_name
        require(read(driver / 'result.json')['exitCode'] == 0, 'driver failed')
        with (driver / 'source-sha256.csv').open(encoding='utf-8-sig', newline='') as stream:
            fingerprints = {str(Path(row['Path'])).casefold(): row['Hash'].lower() for row in csv.DictReader(stream)}
        require(fingerprints[str(core).casefold()] == sha(core), 'runtime tested another core')
    driver_text = (ROOT / settings['productRuntime']).read_text(encoding='utf-8-sig')
    require('PRODUCT|PASS|' in driver_text and 'FAIL' not in driver_text, 'product smoke failed')
    package_line = next(line for line in driver_text.splitlines() if line.startswith('PRODUCT_ZIP|'))
    product_zip = Path(package_line.split('|', 1)[1])
    product_check = verify_package(product_zip)
    previous = ROOT / 'releases/stage5.3-partial-20261215-01'
    previous_check = {name: sha(previous / name) == description['sha256'] for name, description in read(previous / 'release.json')['artifacts'].items()}
    require(all(previous_check.values()), 'previous checkpoint changed')
    def generated():
        files = [p for p in (ROOT / 'src_next/epf').rglob('*') if p.is_file()]
        files += list((ROOT / 'src_next/schemas').glob('*.json'))
        files += [ROOT / 'src_next/core-manifest.json', ROOT / 'src_next/dependency-manifest.json']
        return {rel(p): sha(p) for p in files}
    first = generated()
    subprocess.run([sys.executable, str(ROOT / 'tools/generate_next.py')], cwd=ROOT, check=True)
    second = generated()
    subprocess.run([sys.executable, str(ROOT / 'tools/generate_next.py')], cwd=ROOT, check=True)
    third = generated()
    require(first == second == third, 'generation is not reproducible')
    require((ROOT / 'build/next-tests-src/Арт_ПроектОбменаДаннымиТесты/Ext/ObjectModule.bsl').read_bytes().startswith(core.read_bytes()), 'testing core differs')
    subprocess.run(['git', 'diff', '--check'], cwd=ROOT, check=True)
    out.mkdir()
    release.mkdir()
    shutil.copyfile(ROOT / 'build/next/Арт_ПроектОбменаДанными.epf', release / 'UDE-Next.epf')
    (release / 'README.md').write_text(
        '# UDE-Next: множественные назначения 002\n\n'
        'Реализован экспортный контракт 002 и проверена привязка ТЧ 006. '
        '18 групп назначений, 7 групп остальных доработок и 27 групп экспортной регрессии прошли. '
        'Формы скомпилированы без открытия; пользовательская приёмка pending.\n\n'
        'Продуктовая EPF — UDE-Next.epf. Отчёт: docs/STAGE5-3-002-REPORT.md; '
        'контракт: docs/STAGE5-3-002-CONTRACT.md; инструкция: docs/STAGE5-3-002-USER-CHECK.md. '
        'Архивы содержат исходники и фактические доказательства. '
        'Прикладной загрузчик Next 5.4 и двухбазовый E2E ещё не реализованы; этап 6 не начат.\n', encoding='utf-8')
    (out / 'git-status.txt').write_text(git('status', '--short'), encoding='utf-8')
    (out / 'git-diff-stat.txt').write_text(git('diff', '--stat'), encoding='utf-8')
    (out / 'git-diff-check.txt').write_text('PASS: git diff --check; exit=0\n', encoding='utf-8')
    summary = dict(created=datetime.now().astimezone().isoformat(), baseHead=settings['baseHead'],
        status='002 export implementation verified; 5.4 remains unimplemented; user acceptance pending',
        requirements={name: 'implemented; available non-window checks PASS; user UI check pending' for name in ('001','002','003','004','005','006')},
        stage54='not implemented', stage6='not started', userAcceptance='pending',
        tests={
            'destinations': dict(groups=18, packages=12, runtime=rel(cases['destinations'] / 'results.txt'), independent=rel(cases['destinations'] / 'independent-verification.json')),
            'stage53': dict(groups=7, packages=1, runtime=rel(cases['stage53'] / 'results.txt'), independent=rel(cases['stage53'] / 'stage53-independent-verification.json')),
            'regression': dict(groups=27, packages=14, runtime=rel(cases['regression'] / 'results.txt'), independent=rel(cases['regression'] / 'independent-verification.json')),
            'product': dict(passed=True, runtime=settings['productRuntime'], package=rel(product_zip), verification=product_check),
            'roundtrip': settings['roundtrip'], 'compiledExactModules': compilation,
            'reproducibility': dict(passed=True, generatedSha256=third), 'previousReleasePreserved': previous_check,
            'windowTests': 'NOT RUN', 'driverInputs': settings},
        productCoreSha256=sha(core), productSha256=sha(release / 'UDE-Next.epf'),
        git=dict(commit=False, push=False, diffCheck='PASS', status=rel(out / 'git-status.txt')))
    (out / 'summary.json').write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding='utf-8')
    source_files = []
    for folder in ('src', 'schemas', 'src_next', 'tools', 'tests', 'docs', 'experiments/config-stage4'):
        source_files += [p for p in (ROOT / folder).rglob('*') if p.is_file() and '__pycache__' not in p.parts]
    source_files += [ROOT / name for name in ('README.md','HANDOFF.md','AGENTS.md','.gitattributes','.gitignore')]
    archive(release / 'UDE-Next-source.zip', source_files)
    evidence_folders = list(cases.values()) + [ROOT / folder for folder in settings['evidenceFolders']] + [out]
    evidence_files = [p for folder in evidence_folders for p in folder.rglob('*') if p.is_file() and '__pycache__' not in p.parts]
    evidence_files += [inputs, ROOT / settings['roundtrip'], product_zip]
    archive(release / 'UDE-Next-evidence.zip', evidence_files)
    delivery = dict(id=release.name, status=summary['status'], baseHead=settings['baseHead'], product='UDE-Next.epf',
        userAcceptance='pending', stage54='not implemented', stage6='not started', summary=rel(out / 'summary.json'),
        report='docs/STAGE5-3-002-REPORT.md', userCheck='docs/STAGE5-3-002-USER-CHECK.md', archiveCrc='PASS',
        artifacts={p.name: dict(bytes=p.stat().st_size, sha256=sha(p)) for p in release.iterdir() if p.is_file()})
    (release / 'release.json').write_text(json.dumps(delivery, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps(dict(release=str(release), productSha256=summary['productSha256'], groups=52, packages=28, status=summary['status']), ensure_ascii=False))


if __name__ == '__main__':
    main(Path(sys.argv[1]).resolve())
