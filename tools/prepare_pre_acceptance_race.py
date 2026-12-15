"""Generate a separate timing probe from authored executor plus a test-only hook.
Never edit product sources, product EPF or its generated ObjectModule.
"""
import hashlib
import json
from pathlib import Path
import shutil
import sys

ROOT = Path(__file__).resolve().parents[1]
case = sys.argv[1]
if not case.startswith('audit-') or any(c not in 'abcdefghijklmnopqrstuvwxyz0123456789-' for c in case):
    raise ValueError('Own audit case required')
out = ROOT / f'build/race-probe-{case}'
if out.exists():
    raise ValueError('Never overwrite previous probe')
race = ROOT / f'evidence/race-{case}'
race.mkdir(exist_ok=False)
source = ROOT / 'src_next/epf'
shutil.copytree(source, out)
name = 'Арт_ПроектОбменаДанными'
module = out / name / 'Ext/ObjectModule.bsl'
executor = (ROOT / 'src_next/core/ИсполнениеЗагрузки.bsl').read_text(encoding='utf-8-sig')
anchor = '    Если ПробнаяОшибка = "afterCommit" Тогда ВызватьИсключение'
if executor.count(anchor) != 1:
    raise ValueError('Executor shape changed; review timing hook')
start = executor.index('Функция СохранитьЕдиницуЗагрузки(')
end = executor.index('КонецФункции', start) + len('КонецФункции')
original = executor[start:end]
instrumented = original.replace(anchor, '    ОкноАудитаПослеCommit(План, Единица, Индекс);\n' + anchor)
text = module.read_text(encoding='utf-8-sig')
if text.count(original) != 1:
    raise ValueError('Generated executor differs from authored source')
hook = (ROOT / 'tests/pre_acceptance/ОкноПослеCommit.bsl').read_text(encoding='utf-8-sig').replace('@RACE@', race.as_posix())
module.write_text(text.replace(original, instrumented) + '\n' + hook, encoding='utf-8-sig')
(race / 'instrumentation.json').write_text(json.dumps(dict(author='src_next/core/ИсполнениеЗагрузки.bsl', sourceSha256=hashlib.sha256(executor.encode()).hexdigest(),
    change='Test-only pause immediately after commit, before original afterCommit/done code; all checks retained', output=out.as_posix(), hook='tests/pre_acceptance/ОкноПослеCommit.bsl'), ensure_ascii=False, indent=2), encoding='utf-8')
print(out)
