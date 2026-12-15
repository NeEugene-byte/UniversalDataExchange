"""Collect exact non-window evidence and create a new provisional delivery."""
import json
import re
import shutil
import statistics
import subprocess
from datetime import datetime
from pathlib import Path
from package_loading import ROOT, native, sha, rel, archive
from verify_feedback_evidence import verify_package, require

CASE = 'feedback007-20261215-01'
CORE = ROOT / f'evidence/stage6-7-registrar-{CASE}'
REFS = ROOT / 'evidence/stage6-7-registrar-feedback007-refs-20261215-01'
REGRESSION = ROOT / 'evidence/stage53-feedback007-regression-01'
LOADING = ROOT / 'evidence/loading-feedback007-20261215-01'
RELEASE = ROOT / 'releases/user-feedback-007-026-20261215-01'
PRODUCT = ROOT / 'build/next/Арт_ПроектОбменаДанными.epf'
BASE = '72149f259bdd9965d7f05f34d9394b7387602a56'

def read(path):
    return json.loads(native(path).read_text(encoding='utf-8-sig'))

def text(path):
    return native(path).read_text(encoding='utf-8-sig')

def latest(paths):
    return max(paths, key=lambda p:p.stat().st_mtime_ns)

def below(path):
    return [p for p in path.rglob('*') if p.is_file()]

def suite_directory(mode, pattern):
    protocols = [p for p in REGRESSION.glob('runtime*.txt') if p.stat().st_mtime >= PRODUCT.stat().st_mtime and f'END|PASS|{mode}' in text(p)]
    protocol = latest(protocols)
    match = re.search(pattern, text(protocol), re.M)
    require(match is not None, 'Missing suite directory: '+mode)
    return Path(match[1].strip())

def runtime_test(folder, number, digest):
    fingerprints = [p for p in folder.glob(f'binary-product-{number}-*.json') if read(p)['product'] == digest]
    require(bool(fingerprints), f'No exact-binary fingerprint for product {number}')
    fingerprint = latest(fingerprints)
    protocol = latest(folder.glob(f'runtime-product-{number}-*.txt'))
    require(protocol.stat().st_mtime >= datetime.fromisoformat(read(fingerprint)['started']).timestamp() - 2, 'Stale product protocol')
    require(f'PRODUCT{number}|PASS' in text(protocol) and f'PRODUCT{number}|FAIL' not in text(protocol), f'Product {number} failed')
    return dict(status='PASS', protocol=rel(protocol), fingerprint=rel(fingerprint))

def main():
    digest = sha(PRODUCT)
    require(subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT).decode().strip() == BASE, 'HEAD changed')
    require(read(CORE/'static.json')['passed'], 'Static check failed')
    require(read(CORE/'static.json')['productSha256'] == digest, 'Static evidence binary mismatch')
    fingerprints = [p for p in CORE.glob('binary-correction007-*.json') if read(p)['product'] == digest]
    fingerprint = latest(fingerprints)
    stamp = fingerprint.stem.removeprefix('binary-correction007-')
    protocol = CORE / f'correction007-{stamp}.txt'
    current = text(protocol)
    require('END|PASS|correction007' in current and 'END|FAIL|' not in current, 'Correction matrix failed')
    core_numbers = list(range(1,27)) + list(range(30,35)) + [36,37,39,44]
    ref_numbers = [27,28,29,35,38,41,42,43]
    registrar = {str(n):runtime_test(CORE if n in core_numbers else REFS,n,digest) for n in core_numbers+ref_numbers}
    # The latest final suite records are explicit; older runs remain in evidence.
    feedback = suite_directory('regression', r'REGRESSION_EVIDENCE\|([^\r\n]+)')
    stage53 = suite_directory('stage53', r'^([A-Za-z]:[^\r\n]*evidence/stage53-tests-[^\r\n]+)$')
    destinations = suite_directory('destinations', r'^([A-Za-z]:[^\r\n]*evidence/stage53-destinations-[^\r\n]+)$')
    require(read(REGRESSION/'final-binaries.json')['product'] == digest, 'Final regression fingerprint differs')
    for folder, name in [(feedback,'independent-verification.json'), (stage53,'stage53-independent-verification.json'),(destinations,'independent-verification.json'),(LOADING,'independent-verification.json')]:
        require(read(folder/name)['passed'], 'Independent verification failed: '+rel(folder))
    require(read(LOADING/'binary-final.json')['product'] == digest, 'Loading binary mismatch')
    compiled = ROOT/'build/stage53-compile-config-feedback007-20261215-06/DataProcessors/Арт_ПроектОбменаДанными'
    authored = ROOT/'src_next/epf/Арт_ПроектОбменаДанными'
    exact = {rel(p):p.read_bytes() == (compiled/p.relative_to(authored)).read_bytes() for p in authored.rglob('*.bsl')}
    require(len(exact) == 9 and all(exact.values()), 'Compiled modules differ from delivery')
    roundtrip = latest((ROOT/'build/next').glob('stage53-roundtrip-*/verification.json'))
    rt = read(roundtrip)
    require(rt['canonicalDumpEqual'] and all(rt['authoredModulesPreserved'].values()), 'Roundtrip failed')
    before = [int(re.sub(r'\D','',s)) for s in re.findall(r'BENCH-BEFORE\|100\|([^\r\n]+)', current)]
    after = [int(re.sub(r'\D','',s)) for s in re.findall(r'BENCH-AFTER\|100\|([^\r\n]+)', current)]
    require(len(before) == len(after) == 3, 'Missing repeated measurements')
    summary = dict(status='PASS', stable=False, userAcceptance='NOT RUN', baseCommit=BASE, productSha256=digest, platform='8.3.27.2490 training', configuration='own synthetic labs; ZUP 3.1.38.169 application tests NOT RUN', correction=dict(status='PASS',protocol=rel(protocol),fingerprint=rel(fingerprint),groups=re.findall(r'^([^|\r\n]+)\|PASS\|',current,re.M)),
        registrar=registrar, regression=dict(status='PASS',groups=27,path=rel(feedback)),stage53=dict(status='PASS',groups=7,path=rel(stage53)),destinations=dict(status='PASS',groups=18,path=rel(destinations)),loading=dict(status='PASS',path=rel(LOADING)),compile=dict(status='PASS',exactAuthoredModules=exact,formsOpened=False),roundtrip=dict(status='PASS',verification=rel(roundtrip)),static=read(CORE/'static.json'),
        performance=dict(status='PASS',beforeMilliseconds=before,afterMilliseconds=after,beforeMedian=statistics.median(before),afterMedian=statistics.median(after),scope='same 100 rules; baseline static validation + projection versus new projection; not UI latency',uiMeasurement='NOT RUN'),
        restrictions=dict(A05=dict(status='BLOCKED',reason='Historical training-platform concurrency limitation; no new two-session test'),P12=dict(status='BLOCKED',reason='Compound accumulation-set clearing guard retained; unsafe native Test=40 NOT RUN'),UI=dict(status='NOT RUN',reason='User prohibits automated window testing'),ZUP=dict(status='NOT RUN',reason='No real user databases modified; application calculation requires manual acceptance'),uiRuntimeCounters=dict(status='NOT RUN',reason='No running forms; static call graph only')))
    evidence_roots = [CORE,REFS,REGRESSION,LOADING,feedback,stage53,destinations,ROOT/'evidence/user-feedback-feedback007-regression-01']
    for command in (ROOT/'evidence').glob('*/command.json'):
        if 'feedback007' in text(command):
            evidence_roots.append(command.parent)
    evidence_files = {p for folder in evidence_roots if folder.exists() for p in below(folder)}
    evidence_files.update(below(roundtrip.parent))
    # Verify positive actual packages independently; negative ZIPs are explicitly
    # malformed test inputs and are accounted for by native rejection checks.
    package_results=[]
    for path in sorted(evidence_files):
        if path.name.endswith('.exchange.zip') and '/negative/' not in rel(path).lower():
            package_results.append(verify_package(path))
    summary['independentPackages']=dict(count=len(package_results),scope='CRC, SHA256, schema, XML and internal identities; does not imply successful application load for semantic-negative test inputs')
    (CORE/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
    evidence_files.add(CORE/'summary.json')
    RELEASE.mkdir(exist_ok=False)
    shutil.copyfile(PRODUCT,RELEASE/'UDE-Next.epf')
    (RELEASE/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
    for source_name,target_name in [('USER-FEEDBACK-007-026-REPORT.md','IMPLEMENTATION-REPORT.md'),('USER-FEEDBACK-007-026-USER-CHECK.md','USER-ACCEPTANCE.md'),('UDE-Next-User-Feedback-007-026-Implementation-Plan-v2.md','IMPLEMENTATION-PLAN.md')]:
        shutil.copyfile(ROOT/'docs'/source_name,RELEASE/target_name)
    (RELEASE/'README.md').write_text('# UDE-Next 007–026\n\nПредварительная сборка. Сначала прочитайте IMPLEMENTATION-REPORT.md и USER-ACCEPTANCE.md. Создать новый проект с нуля; миграции нет.\n\nНеоконная регрессия — PASS в указанной в summary.json области. Интерфейс и прикладной расчёт ЗУП — NOT RUN; A05/P12 сохранены. Стабильность — после пользовательской приёмки.\n\nSHA256 артефактов — в release.json. Архив исходников содержит канонические модули, генератор и тесты; архив доказательств — фактические протоколы, синтетические пакеты и журнал.\n',encoding='utf-8')
    tracked = subprocess.check_output(['git','ls-files','-z','--cached','--others','--exclude-standard'],cwd=ROOT).decode().split('\0')
    sources = [ROOT/name for name in tracked if name and not name.startswith(('releases/','reference/','build/','evidence/','.git/')) and (ROOT/name).is_file()]
    archive(RELEASE/'UDE-Next-source.zip',sources)
    archive(RELEASE/'UDE-Next-evidence.zip',evidence_files)
    release = dict(formatVersion=1,delivery=RELEASE.name,createdAt=datetime.now().astimezone().isoformat(),baseCommit=BASE,status='preliminary',stable=False,userAcceptance='NOT RUN',checks='summary.json',artifacts={p.name:dict(bytes=p.stat().st_size,sha256=sha(p)) for p in RELEASE.iterdir() if p.is_file()})
    (RELEASE/'release.json').write_text(json.dumps(release,ensure_ascii=False,indent=2),encoding='utf-8')
    require(sha(RELEASE/'UDE-Next.epf') == digest, 'Delivery binary changed')
    print(json.dumps(dict(release=rel(RELEASE),productSha256=digest,registrarTests=len(registrar),positivePackages=len(package_results),sourceFiles=len(sources),evidenceFiles=len(evidence_files)),ensure_ascii=False))

if __name__ == '__main__':
    main()
