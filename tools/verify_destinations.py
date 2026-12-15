"""Independent checks of the published 002 ZIPs, not just runtime PASS text."""
import json
import sys
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path
from verify_feedback_evidence import verify_package, require


def verify(case):
    protocol = (case / 'results.txt').read_text(encoding='utf-8-sig')
    require('END|PASS|destinations' in protocol and 'FAIL' not in protocol, 'runtime did not pass')
    groups = [line.split('|')[0] for line in protocol.splitlines() if '|PASS|' in line and not line.startswith('END|')]
    require(len(groups) == 18 and len(set(groups)) == 18, 'missing 002 scenarios')
    packages = {path.relative_to(case).as_posix(): verify_package(path) for path in case.rglob('*.exchange.zip')}
    expected_names = {'АвтоЗапрос', 'ДваРегистра', 'ДвеКонстанты', 'ДочерниеНазначения', 'Непересечение',
                      'ПустаяТипизированная', 'РазныеИсходныеВиды', 'РазныеКлючиРегистра', 'РазныеЦели',
                      'ФактическиОдин', 'Цикл002', 'ЯвноеЛицо'}
    require({Path(name).name.removesuffix('.exchange.zip') for name in packages} == expected_names,
            'positive ZIP inventory differs or a negative scenario was published')
    child_rows = []
    for path in case.rglob('*.exchange.zip'):
        if 'ДочерниеНазначения' not in str(path):
            continue
        with zipfile.ZipFile(path) as archive:
            for name in archive.namelist():
                if not name.startswith('Data/'):
                    continue
                for obj in ET.fromstring(archive.read(name)).findall('Objects/Object'):
                    identity = obj.find('Identity/Ref').attrib
                    for part in obj.findall('TableParts/TablePart'):
                        texts = [row.find("Field[@name='Арт_Текст']/String").text for row in part.findall('Rows/Row')]
                        prefix = identity['destinationType'] + ':' + part.attrib['name']
                        require(texts == [prefix + '1', prefix + '2'], 'child assignment or row order differs')
                        child_rows.append(dict(identity=identity, tablePart=part.attrib['name'], rows=texts))
    require(len(child_rows) == 4, 'expected 2 destinations with 2 table parts')
    result = dict(passed=True, groups=groups, packages=packages, childRows=child_rows,
                  checks=['ZIP CRC', 'manifest inventory, sizes, SHA256', 'rules/metadata/references schemas',
                          'direction', 'UUID and destination identities', 'all exported references close',
                          'natural key assignments', 'constant singleton destinations', 'physical XML child order'])
    (case / 'independent-verification.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps(dict(passed=True, groups=len(groups), packages=len(packages), childRowGroups=len(child_rows))))


if __name__ == '__main__':
    verify(Path(sys.argv[1]).resolve())
