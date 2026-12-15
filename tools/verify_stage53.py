"""Independent checks of the changed subset, preservation and actual ZIP data."""
import csv
import hashlib
import json
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path
from verify_feedback_evidence import verify_package, require

ROOT = Path(__file__).resolve().parents[1]


def verify(case, loading=False):
    protocol = (case / 'results.txt').read_text(encoding='utf-8-sig')
    require('END|PASS|stage53' in protocol and 'FAIL' not in protocol, 'Stage53 runtime not passed')
    packages = list(case.rglob('*.exchange.zip'))
    require(len(packages) == 1, 'Expected one published ZIP and no ZIP for invalid owner scenarios')
    package = verify_package(packages[0])
    order = {}
    with zipfile.ZipFile(packages[0]) as archive:
        rules = json.loads(archive.read('Rules.json'))
        for rule in rules['objects']:
            for dataset in rule['datasets']:
                require(not {'resultIndex','ownerKeyColumns','orderColumn','confirmedComplete'} & dataset.keys(), 'Legacy settings generated in new rule')
                require(dataset['completeness'] == 'complete', 'New dataset is not complete')
        for name in archive.namelist():
            if not name.startswith('Data/'):
                continue
            root = ET.fromstring(archive.read(name))
            for obj in root.findall('Objects/Object'):
                owner = obj.find('Identity/Ref').attrib['uuid']
                for part in obj.findall('TableParts/TablePart'):
                    texts = [row.find("Field[@name='Арт_Текст']/String").text for row in part.findall('Rows/Row')]
                    order[(owner, part.attrib['name'])] = texts
    require(len(order) == 4, 'Two owners with two table parts expected')
    expected = {
        ('11111111-2222-4333-8444-555555555555','Арт_СтрокиЭтап5'): ['A1','A2'],
        ('22222222-2222-4333-8444-555555555555','Арт_СтрокиЭтап5'): ['B1','B2'],
        ('11111111-2222-4333-8444-555555555555','Арт_ВторыеСтрокиЭтап52'): ['C1','C2'],
        ('22222222-2222-4333-8444-555555555555','Арт_ВторыеСтрокиЭтап52'): ['B1','B2']}
    require(order == expected, 'Physical XML row order differs from expected: ' + str(order))
    preserved = {}
    with (ROOT / 'evidence/stage53-baseline-20261215/protected-sha256.csv').open(encoding='utf-8-sig', newline='') as stream:
        for row in csv.DictReader(stream):
            path = Path(row['Path'])
            preserved[str(path.relative_to(ROOT))] = path.exists() and hashlib.sha256(path.read_bytes()).hexdigest().upper() == row['Hash']
    require(all(preserved.values()), 'Protected historical files changed')
    code = (ROOT / 'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl').read_bytes()
    test_code = (ROOT / 'build/next-tests-src/Арт_ПроектОбменаДаннымиТесты/Ext/ObjectModule.bsl').read_bytes()
    require(test_code.startswith(code), 'Product and testing cores differ')
    forms = '\n'.join(path.read_text(encoding='utf-8-sig') for path in (ROOT / 'src_next/epf').rglob('Form.xml'))
    checks = {
        'noRemovedControls': not any(f'name="{name}"' in forms for name in ['ИндексРезультата','ПолнотаПодтверждена','КолонкиВладельца','КолонкаПорядка','КнопкаБезОбъектаИсточника']),
        'newDatasetLabel': 'Добавить набор данных' in forms,
        'immediateTargetTypeEvent': 'ЦелевоеПолеПриИзменении' in (ROOT / 'src_next/forms/МастерПравила.bsl').read_text(encoding='utf-8-sig'),
        'singleQueryMechanism': 'ИндексЕдинственногоРезультатаЗапроса(Набор)' in code.decode('utf-8-sig'),
        'loaderScope': bool(re.search(r'^(?:Функция|Процедура)\s+(?:ВыполнитьПланЗагрузки|ПодготовитьПланЗагрузки)\(', code.decode('utf-8-sig'), re.M)) == loading,
    }
    require(all(checks.values()), 'Static contract checks failed: ' + str(checks))
    result = dict(passed=True, scope='export checks only; loading requires separate paired evidence' if loading else 'implemented subset only; not the complete 5.3/5.4 gate', runtime=str(case),
        groups=sum('|PASS|' in line for line in protocol.splitlines() if not line.startswith('END|')),
        package=package, rowOrder=[dict(owner=k[0], tablePart=k[1], rows=v) for k,v in order.items()],
        checks=checks, preservedHistoricalFiles=preserved,
        productCoreSha256=hashlib.sha256(code).hexdigest())
    (case / 'stage53-independent-verification.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps(dict(passed=True, groups=result['groups'], protected=len(preserved), rowGroups=len(order)), ensure_ascii=False))


if __name__ == '__main__':
    verify(Path(sys.argv[1]).resolve(), loading='--loading' in sys.argv[2:])
