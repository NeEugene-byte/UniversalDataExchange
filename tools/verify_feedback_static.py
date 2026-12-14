"""Next-specific release gates; legacy bytes are checked as preserved references."""
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def verify(output=None):
    code = (ROOT / 'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
    schema = json.loads((ROOT / 'src_next/schemas/contracts.schema.json').read_text(encoding='utf-8-sig'))['$defs']
    forms = '\n'.join(p.read_text(encoding='utf-8-sig') for p in (ROOT / 'src_next/forms').glob('*.bsl'))
    xml = '\n'.join(p.read_text(encoding='utf-8-sig') for p in (ROOT / 'src_next/epf').rglob('Form.xml'))
    checks = {
        'rulesV2': schema['rules']['properties']['formatVersion']['const'] == 2,
        'packageV2': schema['manifest']['properties']['formatVersion']['const'] == 2,
        'zeroRevision': schema['rules']['properties']['revision']['minimum'] == 0,
        'twoParticipationModes': schema['objectRule']['properties']['selection']['enum'] == ['explicit', 'fullDependency'],
        'noLegacyProperties': all(prop not in code for prop in ['typedKey', 'uuidMatch', 'allowDeletionMarkChange', 'allowExchangeLoading', 'confidential']),
        'noLegacyLoaderOrKeyHistory': all(name not in code for name in ['ПроверитьИсториюВиртуальныхКлючей', 'ИсполнитьПланЗаписи', 'НачатьТранзакцию', 'УстановитьСсылкуНового', 'УстановитьПометкуУдаления']),
        'noProfileImportOrSessionRoute': all(word not in code + forms + xml for word in ['ИмпортироватьПрофильПроекта', 'ИмпортИсточник', 'ИмпортПриемник', 'СеансовыеПараметры', 'ВводПараметровJSON']),
        'noCustomObjectSearch': all(word not in (ROOT / 'src_next/forms/ВыборОбъекта.bsl').read_text(encoding='utf-8-sig') for word in ['Обновить', 'Поиск']),
        'noFieldCodePolicy': 'codeNumberPolicy' not in schema['fieldRule']['properties'],
        'commonParametersHaveNoModes': not {'mode', 'confidential'} & schema['commonParameter']['properties'].keys(),
    }
    protected = {}
    rows = subprocess.run(['git', '-c', 'core.quotepath=false', 'ls-tree', '-r', '155080f675d1baeb0447e58b11d2234206f036a6', '--', 'src', 'schemas', 'releases'], cwd=ROOT, capture_output=True, check=True).stdout.decode('utf-8').splitlines()
    for row in rows:
        info, path = row.split('\t', 1)
        data = (ROOT / path).read_bytes()
        protected[path] = hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest() == info.split()[2]
    result = {'passed': all(checks.values()) and all(protected.values()), 'checks': checks, 'preservedHistoricalFiles': protected}
    target = Path(output) if output else ROOT / 'evidence/feedback-20261214/final-static.json'
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps({'passed': result['passed'], 'checks': checks, 'preserved': len(protected)}, ensure_ascii=False))
    if not result['passed']:
        raise SystemExit(1)


if __name__ == '__main__':
    verify(sys.argv[1] if len(sys.argv) > 1 else None)
