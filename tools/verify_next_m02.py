"""Verify the narrow M02.4 fix against the first immutable review source."""
import hashlib
import json
from pathlib import Path
import zipfile

ROOT = Path(__file__).resolve().parents[1]
NAME = 'Арт_ПроектОбменаДанными'


def verify():
    initial = ROOT / 'releases/stage5.1-review-20261214'
    foundation = ROOT / 'evidence/next-foundation-a73ab8f4-5842-49d1-b470-e6f2062c53e1'
    prefix = f'src_next/epf/{NAME}/'
    module = prefix + 'Ext/ObjectModule.bsl'
    with zipfile.ZipFile(initial / 'UDE-Next-source.zip') as archive:
        core = archive.read(module)
        assert core == (ROOT / module).read_bytes(), 'Product core changed'
        unchanged = []
        for path in archive.namelist():
            if not path.startswith(prefix) or not path.endswith('Module.bsl') or path == module:
                continue
            previous = archive.read(path).decode('utf-8-sig').replace('\r\n', '\n')
            current = (ROOT / path).read_text(encoding='utf-8-sig')
            if path.endswith('Forms/Арт_Форма/Ext/Form/Module.bsl'):
                anchor = '            Если Режим <> "Выгрузка данных" Тогда ВызватьИсключение НСтр("ru=\'Наборы настраиваются в источнике в режиме выгрузки данных.\'"); КонецЕсли;\n'
                guard = '            Если ПустаяСтрока(ТекущийПриемник) Тогда ВызватьИсключение НСтр("ru=\'Сначала выберите приёмника: на странице «Проект обмена» выделите его строку и нажмите «Выбрать приёмника».\'"); КонецЕсли;\n'
                assert previous.count(anchor) == 1
                assert previous.replace(anchor, anchor + guard) == current, 'Unexpected main form changes'
            else:
                assert previous == current, f'Unexpected form changes: {path}'
                unchanged.append(path)
    assert len(unchanged) == 7
    forms = (foundation / 'forms.txt').read_text(encoding='utf-8-sig')
    assert 'M02_CREATE_EMPTY|PASS|' in forms and '|FAIL|' not in forms
    result = dict(passed=True, coreUnchanged=True, coreSha256=hashlib.sha256(core).hexdigest(),
                  unchangedForms=7, productChange='One precondition in newRules: reject empty target with a localized hint',
                  platformEvidence=str(foundation.relative_to(ROOT)),
                  priorFullCoreRegression='evidence/next-core-suite-c4a59e46f2384373a3258bd6b02b4fe3',
                  note='Full seven-group core regression retained for byte-identical core; foundation and M02 scenario rerun on this build. User window acceptance remains pending.')
    (ROOT / 'evidence/next-m02-fix.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
    return result


if __name__ == '__main__':
    print(json.dumps(verify(), ensure_ascii=False))
