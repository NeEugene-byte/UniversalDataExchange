"""Create delivery 054 from the exact tested local EPF; never overwrite a release."""
import hashlib
import json
import shutil
import subprocess
from datetime import datetime, timezone
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from generate_next import ROOT, NAME

sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
load = lambda p: json.loads((ROOT / p).read_text(encoding='utf-8-sig'))
read = lambda p: (ROOT / p).read_text(encoding='utf-8-sig')
release = ROOT / 'releases/improvement-054-20261216-01'
assert not release.exists(), 'Never overwrite an existing delivery'
reg = load('evidence/improvement054-regress-final04/summary.json')
static = load('evidence/improvement054-static.json')
report_validation = load('evidence/improvement054-report-validation.json')
assert report_validation['passed'] and report_validation['reportsChecked'] >= 12
native = load('evidence/improvement054-final-final04/identity.json')
transfer = load('evidence/uuid-timer053-transfer-improvement054-final02/identity.json')
product = ROOT / f'build/next/{NAME}.epf'
assert len(reg['checks']) == 7 and all(c['status'] == 'PASS' for c in reg['checks'])
assert reg.get('finished') and static['passed']
assert sha(product) == static['productSha256'] == reg['productSha256'] == transfer['productSha256']
core = ROOT / f'src_next/epf/{NAME}/Ext/ObjectModule.bsl'
assert hashlib.sha256(core.read_text(encoding='utf-8-sig').encode('utf-8')).hexdigest() == static['coreSha256'] == native['coreSha256']
assert 'END|PASS|improvement054' in read('evidence/improvement054-final-final04/runtime.txt')
assert 'G-BG|PASS|' in read('evidence/improvement054-final-final04/runtime.txt')
assert 'END|PASS|transfer053-source' in read('evidence/uuid-timer053-transfer-improvement054-final02/runtime-source.txt')
assert 'E2E054-TELEMETRY|PASS|' in read('evidence/uuid-timer053-transfer-improvement054-final02/runtime-target.txt')
subprocess.run(['git', 'diff', '--check'], cwd=ROOT, check=True)

validation = '''Итоговый прогон final04: все семь групп PASS — native054, uuid-timer, compile, roundtrip, query-single, lifecycle052, historical-non-window. В последнюю группу входят разрешённые неоконные маршруты прежних исправлений, stage53, загрузки и регистраторов. Контрольные № 2 и № 5 включены в uuid-timer и парный перенос.

Штатная сборка next.ps1 Build и сборка тестового продукта завершились успешно. Отдельная компиляция и roundtrip окончательной EPF — PASS. Статические ворота: экспортность API форм, воспроизводимость генерации, отсутствие регрессии таймера/приватного парсера пути, неизменность точного внутреннего канонического алгоритма, сохранение SHA-256 и локальный владелец карты — PASS. Оконные тесты не запускались.

Итоговая EPF SHA256: `{product}`. Нормализованное ядро UTF-8 SHA256: `{core}`. Отпечатки совпадают с текущими протоколами регрессии, нативной лаборатории и парного переноса; область каждого испытания записана в verification/summary.json.'''.format(product=sha(product), core=static['coreSha256'])
delivery = '''Новая поставка: releases/improvement-054-20261216-01. UDE-Next.epf — точная проверенная EPF; UDE-Next-054-source.zip — исходники; verification/protocols.zip — протоколы; CHANGED-FILES.md/source-files.json — реестр изменений; release.json и SHA256SUMS.txt — состав и контрольные суммы. Пользовательская приёмка остаётся pending. Базовый коммит a8545e5eebe7131f6cd190868b2c6ae889443cab не изменён; commit/push не выполнялись.'''
report = ROOT / 'docs/IMPROVEMENT-054-REPORT.md'
text = report.read_text(encoding='utf-8-sig')
assert '@@VALIDATION@@' in text and '@@DELIVERY@@' in text
report.write_text(text.replace('@@VALIDATION@@', validation).replace('@@DELIVERY@@', delivery), encoding='utf-8')
header = '''# Поставка 054 — комплексная доработка, 16.12.2026

Реализованы фронты А → Б → В → Г. [EPF](releases/improvement-054-20261216-01/UDE-Next.epf), [подробный отчёт и реестр 14 замечаний](docs/IMPROVEMENT-054-REPORT.md), [аудит производительности](docs/IMPROVEMENT-054-PERFORMANCE.md), [комплексная приёмка](docs/IMPROVEMENT-054-ACCEPTANCE.md), [состав поставки](releases/improvement-054-20261216-01/release.json).

Все семь групп final04 и парный перенос окончательной EPF прошли. Повтор того же сохранённого плана восстанавливает 36 единиц без повторной записи и лишних ревизий карты. Проверены рабочий метод схемы в нативном фоне и прежние исправления времени/UUID. Реальная БСП, окна, клиент-сервер и ЗУП требуют приёмки; лабораторные PASS её не заменяют. Не заявляется ускорение всего реального переноса или накладные расходы менее 5%.

Продолжать с существующим проектом, пакетами, журналами и картами. Сначала резервная копия и инструкция приёмки; схемы/правила перепроверить под новый функциональный контракт. Старые данные не удалять. Не переписывать неизменяемые планы; сохранять восстановление по журналу. База разработки — a8545e5eebe7131f6cd190868b2c6ae889443cab. История поставок сохранена, commit/push не выполнялись. Авторские изменения — src_next, генерация и сборка штатные.

---

'''
for name in ['README.md', 'HANDOFF.md']:
    p = ROOT / name
    old = p.read_text(encoding='utf-8-sig')
    assert not old.startswith('# Поставка 054')
    p.write_text(header + old, encoding='utf-8-sig')
with (ROOT / 'docs/IMPROVEMENT-054-CHECKPOINTS.md').open('a', encoding='utf-8') as f:
    f.write('\n## Итоговая контрольная точка 054\n\nfinal04: семь групп PASS. Контрольный перенос improvement054-final02: PASS, включая повтор того же плана без записи/ревизий карты. Нативный фон и строгий строковый формат абсолютных миллисекунд проверены. Итоговый статический контроль и roundtrip — PASS. Отпечатки и ограничения находятся в verification/summary.json поставки. Реальная пользовательская приёмка pending.\n')

release.mkdir(parents=True)
verification = release / 'verification'
verification.mkdir()
shutil.copyfile(product, release / 'UDE-Next.epf')
for p in sorted((ROOT / 'docs').glob('IMPROVEMENT-054-*.md')):
    shutil.copyfile(p, release / p.name)
shutil.copyfile(ROOT / 'docs/UDE_full_improvement_plan_053.md', release / 'UDE_full_improvement_plan_053.md')
(release / 'README.md').write_text('''# UniversalDataExchange — поставка 054

Открывайте UDE-Next.epf. Все четыре фронта реализованы; сначала прочитайте IMPROVEMENT-054-REPORT.md и IMPROVEMENT-054-ACCEPTANCE.md. Реальные БСП, формы и ЗУП требуют приёмки. Не удаляйте существующие данные, пакеты, планы, журналы и карты. Старые настройки не мигрируются автоматически.

Исходники — UDE-Next-054-source.zip; подробные результаты — verification/summary.json и protocols.zip. Контрольные суммы — SHA256SUMS.txt. Прежние поставки сохранены.\n''', encoding='utf-8')

def git_lines(args):
    return subprocess.check_output(['git', '-c', 'core.quotepath=false'] + args, cwd=ROOT, text=True, encoding='utf-8').splitlines()

changes = sorted(set(git_lines(['diff', '--name-only']) + git_lines(['ls-files', '--others', '--exclude-standard'])))
changes = [p for p in changes if not p.startswith(('releases/', 'build/', 'evidence/', 'experiments/lab-')) and '__pycache__' not in p]
assert not git_lines(['diff', '--name-only', '--diff-filter=D']), 'Deletion is not authorized'
(release / 'CHANGED-FILES.md').write_text('# Изменённые и добавленные файлы 054\n\n' + '\n'.join('- `' + p + '`' for p in changes) + '\n\nАвторские исходники — src_next/core, modules и forms; src_next/epf и манифесты получены штатной генерацией. Новые проверки — tests/improvement054 и tools/*improvement054*. Изменённые прежние тесты сохраняют контроль № 2/5 и расширены разрешённым контрактом предопределённых данных и повторным исполнением плана. build/evidence — отдельные результаты, предыдущие releases не изменены. Удалений нет.\n', encoding='utf-8')
(release / 'source-files.json').write_text(json.dumps({p: {'sha256': sha(ROOT / p), 'bytes': (ROOT / p).stat().st_size} for p in changes if (ROOT / p).is_file()}, ensure_ascii=False, indent=2), encoding='utf-8')
source_files = []
for folder in ['src', 'src_next', 'schemas', 'schemas_next', 'tools', 'tests', 'docs', 'experiments/config-stage4']:
    source_files.extend(p for p in (ROOT / folder).rglob('*') if p.is_file() and '__pycache__' not in p.parts)
source_files += [ROOT / n for n in ['README.md', 'HANDOFF.md', 'AGENTS.md', '.gitattributes', '.gitignore'] if (ROOT / n).is_file()]
source_files += [ROOT / p for p in ['evidence/uuid-timer053-baseline/workspace-before.zip', 'evidence/lifecycle-052-baseline/workspace-before.zip']]
assert all(p.is_file() for p in source_files)
with ZipFile(release / 'UDE-Next-054-source.zip', 'w', ZIP_DEFLATED) as z:
    for p in sorted(set(source_files)):
        z.write(p, p.relative_to(ROOT).as_posix())
(verification / 'source-sha256.json').write_text(json.dumps({p.relative_to(ROOT).as_posix(): sha(p) for p in sorted(set(source_files))}, ensure_ascii=False, indent=2), encoding='utf-8')

for source, target in [
    ('evidence/improvement054-static.json', 'static.json'),
    ('evidence/improvement054-report-validation.json', 'report-validation.json'),
    ('evidence/improvement054-regress-final04/summary.json', 'regression-summary.json'),
    ('evidence/improvement054-final-final04/runtime.txt', 'native-runtime.txt'),
    ('evidence/improvement054-final-final04/identity.json', 'native-identity.json'),
    ('evidence/uuid-timer053-transfer-improvement054-final02/runtime-source.txt', 'transfer-source.txt'),
    ('evidence/uuid-timer053-transfer-improvement054-final02/runtime-target.txt', 'transfer-target.txt'),
    ('evidence/uuid-timer053-transfer-improvement054-final02/identity.json', 'transfer-identity.json'),
    ('evidence/improvement054-benchmark01/runtime.txt', 'benchmark-runtime.txt')]:
    shutil.copyfile(ROOT / source, verification / target)

# Own synthetic protocol files only; exclude databases and full project/package payloads.
start = (ROOT / 'evidence/next-build-8a02be83787d44e6ace0bdb862bf005e/command.json').stat().st_mtime
protocols = set()
for folder in (ROOT / 'evidence').iterdir():
    if folder.is_dir() and folder.stat().st_mtime >= start:
        protocols.update(p for p in folder.iterdir() if p.is_file() and p.suffix.lower() in {'.txt', '.log', '.json', '.csv'})
for name in ['improvement054-regress-final04', 'feedback040/regressions-improvement054-final04', 'improvement054-final-final04', 'improvement054-benchmark01', 'uuid-timer053-transfer-improvement054-final02', 'next-build-8a02be83787d44e6ace0bdb862bf005e', 'next-test-build-d6f29cfec2d44a1ea8de4666bef649b8']:
    protocols.update(p for p in (ROOT / 'evidence' / name).iterdir() if p.is_file() and p.suffix.lower() in {'.txt', '.log', '.json', '.csv'})
for name in ['improvement054-final-final04', 'uuid-timer053-transfer-improvement054-final02']:
    protocols.update((ROOT / 'evidence' / name).rglob('report-*.json'))
with ZipFile(verification / 'protocols.zip', 'w', ZIP_DEFLATED) as z:
    for p in sorted(protocols):
        z.write(p, p.relative_to(ROOT).as_posix())
summary = dict(status='PASS_WITH_NOT_RUN', delivery='054', userAcceptance='pending', platform='8.3.27.2490 educational', productSha256=sha(product), coreSha256=static['coreSha256'], static=static, emittedReports=report_validation, regressions=reg,
    transfer=dict(status='PASS', scope='exact shipping EPF; two own fresh synthetic bases; 36 owned hierarchical objects; same saved plan recovery; zero repeated commits/map revisions; six modes'),
    background=dict(status='PASS', scope='native background job calling product schema worker; NOT installed BSP adapter'),
    benchmark=dict(scope='contract lookup and scalar validation only; warmed 3 repeats', count1000=dict(oldMedianMs=7046,newMedianMs=6418), overallTransferSpeedClaim=False),
    build=['next.ps1 Build', 'stage53_compile.ps1', 'next.ps1 Roundtrip'],
    notRun=['real BSP adapter', 'managed forms runtime', 'real ZUP and payroll calculation', 'client-server', 'real 28+18 interrupted transfer', 'profiler overhead target 5%', 'two-process A05 race', 'Test=40'],
    limits=['inclusive timings must not be summed', 'old saved plan path must match exact stored planFile', 'source archive excludes file databases and pre-existing historical labs'])
(verification / 'summary.json').write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding='utf-8')
record = dict(delivery='054', baselineCommit='a8545e5eebe7131f6cd190868b2c6ae889443cab', createdAt=datetime.now(timezone.utc).isoformat(), status='ready-for-user-acceptance', productSha256=sha(product), files={p.relative_to(release).as_posix():dict(sha256=sha(p),bytes=p.stat().st_size) for p in sorted(release.rglob('*')) if p.is_file()})
(release / 'release.json').write_text(json.dumps(record, ensure_ascii=False, indent=2), encoding='utf-8')
(release / 'SHA256SUMS.txt').write_text('\n'.join(sha(p) + '  ' + p.relative_to(release).as_posix() for p in sorted(release.rglob('*')) if p.is_file() and p.name != 'SHA256SUMS.txt') + '\n', encoding='utf-8')
for name in ['UDE-Next-054-source.zip', 'verification/protocols.zip']:
    with ZipFile(release / name) as z:
        assert z.testzip() is None
assert sha(release / 'UDE-Next.epf') == sha(product)
subprocess.run(['git', 'diff', '--check'], cwd=ROOT, check=True)
print(release)
print(sha(product))
