"""Verified immutable delivery of the approved loading scope."""
import csv
import hashlib
import json
import subprocess
import sys
import zipfile
from datetime import datetime
from pathlib import Path
from verify_loading import verify as verify_loading, read
from verify_stage53 import verify as verify_stage53
from verify_destinations import verify as verify_destinations
from verify_feedback_evidence import verify as verify_feedback, verify_package, require
from verify_stage52 import verify as verify_stage52

ROOT=Path(__file__).resolve().parents[1]


def native(path):
    text=str(path.resolve())
    return Path('\\\\?\\'+text) if len(text)>=240 and text[1:3]==':\\' else path


def sha(path):
    return hashlib.sha256(native(path).read_bytes()).hexdigest()


def rel(path):
    return path.relative_to(ROOT).as_posix()


def git(*args):
    return subprocess.check_output(['git','-c','core.quotepath=false',*args],cwd=ROOT).decode('utf-8')


def archive(path, files):
    with zipfile.ZipFile(path,'x',compression=zipfile.ZIP_DEFLATED,compresslevel=9) as output:
        for item in sorted(set(files)):
            output.writestr(rel(item),native(item).read_bytes())
    with zipfile.ZipFile(path) as output:
        require(output.testzip() is None,'delivery archive CRC')


def package(inputs):
    settings=read(inputs); out=ROOT/settings['out']; release=ROOT/settings['release']
    require(not out.exists() and not release.exists(),'never overwrite a checkpoint')
    require(git('rev-parse','HEAD').strip()==settings['baseHead'],'HEAD changed')
    loading=ROOT/settings['loading']; tests=ROOT/settings['stage53']; destinations=ROOT/settings['destinations']; regression=ROOT/settings['regression']
    verify_loading(loading); verify_stage53(tests,loading=True); verify_destinations(destinations); verify_feedback(regression); verify_stage52(regression)
    core=ROOT/'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'
    fingerprint_checks={}
    for driver_name in settings['runtimeDrivers']:
        driver=ROOT/driver_name
        require(read(driver/'result.json')['exitCode']==0,'failed final runtime driver')
        with (driver/'source-sha256.csv').open(encoding='utf-8-sig',newline='') as stream:
            hashes={str(Path(row['Path'])).casefold():row['Hash'].lower() for row in csv.DictReader(stream)}
        fingerprint_checks[driver_name]=hashes[str(core).casefold()]==sha(core)
    require(all(fingerprint_checks.values()),'runtime tested another core')
    compiled=ROOT/settings['compiled']; authored=core.parent.parent
    compiled_checks={rel(path):sha(path)==sha(compiled/path.relative_to(authored)) for path in authored.rglob('*.bsl')}
    require(all(compiled_checks.values()),'compiled modules differ from delivery')
    rt=read(ROOT/settings['roundtrip']); require(rt['canonicalDumpEqual'] and all(rt['authoredModulesPreserved'].values()),'roundtrip failed')
    require((ROOT/'build/next-tests-src/Арт_ПроектОбменаДаннымиТесты/Ext/ObjectModule.bsl').read_bytes().startswith(core.read_bytes()),'test/product core differs')
    def generated():
        paths=[p for p in (ROOT/'src_next/epf').rglob('*') if p.is_file()]
        paths+=list((ROOT/'src_next/schemas').glob('*.json'))+[ROOT/'src_next/core-manifest.json',ROOT/'src_next/dependency-manifest.json']
        return {rel(p):sha(p) for p in paths}
    first=generated()
    subprocess.run([sys.executable,str(ROOT/'tools/generate_next.py')],cwd=ROOT,check=True); second=generated()
    subprocess.run([sys.executable,str(ROOT/'tools/generate_next.py')],cwd=ROOT,check=True); third=generated()
    require(first==second==third,'generation changed authored release inputs')
    subprocess.run(['git','diff','--check'],cwd=ROOT,check=True)
    previous={}
    for old in ('stage5.3-partial-20261215-01','stage5.3-destinations-20261215-01'):
        folder=ROOT/'releases'/old
        for name,description in read(folder/'release.json')['artifacts'].items():
            previous[old+'/'+name]=sha(folder/name)==description['sha256']
    require(all(previous.values()),'previous release changed')
    product_text=(ROOT/settings['productRuntime']).read_text(encoding='utf-8-sig')
    product_package=Path(next(line.split('|',1)[1] for line in product_text.splitlines() if line.startswith('PRODUCT_ZIP|')))
    product_check=verify_package(product_package)
    out.mkdir(); release.mkdir()
    (release/'UDE-Next.epf').write_bytes((ROOT/'build/next/Арт_ПроектОбменаДанными.epf').read_bytes())
    (release/'README.md').write_text(
        '# UDE-Next: загрузка по согласованному объёму\n\n'
        'Продуктовая обработка — UDE-Next.epf. Реализованы сопоставление/карта, справочники, '
        'документы без проведения, полная замена переносимых ТЧ/движений и обновление независимого РС по ключу. '
        'Синтетический E2E и экспортная регрессия PASS. Прикладная и пользовательская приёмка pending; '
        'оконные тесты не запускались.\n\n'
        'Отчёт: docs/LOADING-IMPLEMENTATION-REPORT.md; инструкция: docs/LOADING-USER-CHECK.md. '
        'Исходники и доказательства — в двух ZIP рядом. Ограничения: проведённые документы, режим '
        'useExchangeLoading менеджера независимой записи, ограниченные роли/клиент-сервер/реальная ЗУП '
        'не выдаются за проверенные возможности. Период и зарплатные правила настраивает пользователь.\n',encoding='utf-8')
    (out/'git-status.txt').write_text(git('status','--short'),encoding='utf-8')
    (out/'git-diff-stat.txt').write_text(git('diff','--stat'),encoding='utf-8')
    (out/'git-diff-check.txt').write_text('PASS: git diff --check; exit=0\n',encoding='utf-8')
    summary=dict(created=datetime.now().astimezone().isoformat(),baseHead=settings['baseHead'],
        status='approved loading scope implemented and verified on synthetic paired databases; application/user acceptance pending',
        scope='docs/LOADING-IMPLEMENTATION-SCOPE.md',userAcceptance='pending',windowTests='NOT RUN',
        tests=dict(loading=dict(evidence=settings['loading'],independent=rel(loading/'independent-verification.json'),phases=8,positivePackages=9,negativePackages=6),
                   export=dict(groups=52,positivePackages=28,stage53=settings['stage53'],destinations=settings['destinations'],regression=settings['regression']),
                   productSmoke=product_check,roundtrip=settings['roundtrip'],exactCompiledBsl=compiled_checks,runtimeCoreSha256=fingerprint_checks,
                   reproducibleGeneration=dict(passed=True,generated=third),previousReleasesPreserved=previous),
        limitations=['No user/window acceptance','No real application DB use or ZUP handlers test','Restricted roles and client-server NOT RUN',
                     'Posted documents and automatic posting unsupported','Independent record manager useExchangeLoading=True rejected',
                     'Calculation plan references match existing values only','Working average-earnings queries, period and keys configured by user'],
        productCoreSha256=sha(core),productSha256=sha(release/'UDE-Next.epf'),inputs=settings,
        git=dict(commit=False,push=False,headUnchanged=True,diffCheck='PASS',status=rel(out/'git-status.txt')))
    (out/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
    source_files=[]
    for name in ('src','schemas','src_next','tools','tests','docs','experiments/config-stage4'):
        source_files += [p for p in (ROOT/name).rglob('*') if p.is_file() and '__pycache__' not in p.parts]
    source_files += [ROOT/name for name in ('README.md','HANDOFF.md','AGENTS.md','.gitattributes','.gitignore')]
    archive(release/'UDE-Next-source.zip',source_files)
    evidence_folders=[loading,tests,destinations,regression,out]+[ROOT/name for name in settings['evidenceFolders']]
    evidence_files=[p for folder in evidence_folders for p in folder.rglob('*') if native(p).is_file() and '__pycache__' not in p.parts]
    evidence_files += [inputs,ROOT/settings['roundtrip'],product_package]
    archive(release/'UDE-Next-evidence.zip',evidence_files)
    delivery=dict(id=release.name,status=summary['status'],baseHead=settings['baseHead'],product='UDE-Next.epf',
        userAcceptance='pending',summary=rel(out/'summary.json'),report='docs/LOADING-IMPLEMENTATION-REPORT.md',
        userCheck='docs/LOADING-USER-CHECK.md',archiveCrc='PASS',
        artifacts={p.name:dict(bytes=p.stat().st_size,sha256=sha(p)) for p in release.iterdir() if p.is_file()})
    (release/'release.json').write_text(json.dumps(delivery,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(dict(release=str(release),productSha256=summary['productSha256'],exportGroups=52,verifiedPositivePackages=37,negativePackages=6),ensure_ascii=False))


if __name__=='__main__':
    package(Path(sys.argv[1]).resolve())
