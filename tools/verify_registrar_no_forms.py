"""Conservative source call graph for the exact non-window test entry points."""
import json
import re
import sys
from pathlib import Path
from generate_next import ROOT


def verify(output, driver=None, entry_points=None):
    paths = [ROOT/'build/next-tests-src/Арт_ПроектОбменаДаннымиТесты/Ext/ObjectModule.bsl',
             Path(driver).resolve() if driver else ROOT/'build/registrar-config-20261215-core-final02/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl']
    pattern = r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)'
    blocks = {}
    for path in paths:
        for match in re.finditer(pattern,path.read_text(encoding='utf-8-sig')):
            key = match[1].casefold()
            if key in blocks:
                raise ValueError('Duplicate definition '+key)
            blocks[key] = (path,match[0])
    roots = {'прогнатьпродукт67','прогнатьзагрузкутест54','проверитьдоработкиэтап53','проверитьмножественныеправила53','проверитьобратнуюсвязь'}
    if 'прогнатькоррекцию007' in blocks:
        roots.add('прогнатькоррекцию007')
    if 'прогнатькоррекцию027' in blocks:
        roots.add('прогнатькоррекцию027')
    if entry_points:
        roots = {name.casefold() for name in entry_points}
    forbidden = {'открытьформу','получитьформу','создатьформу','вопрос','предупреждение','показатьвопрос','показатьпредупреждение'}
    pending = list(roots); included = set(); violations = []
    while pending:
        key = pending.pop()
        if key in included:
            continue
        if key not in blocks:
            raise ValueError('Unknown entry/call '+key)
        included.add(key)
        text = re.sub(r'"(?:[^"]|"")*"|//[^\n]*','',blocks[key][1])
        calls = {m.casefold() for m in re.findall(r'(\w+)\s*\(',text)}
        violations += [dict(function=key,call=call) for call in sorted(calls & forbidden)]
        pending.extend((calls & blocks.keys())-included)
    result = dict(passed=not violations,entryPoints=sorted(roots),reachableFunctions=sorted(included),violations=violations,
                  sources=[str(p.relative_to(ROOT)) for p in paths],
                  limitation='Static conservative name-based call graph; paired with native BeforeStart runtime drivers and no form entry points. Does not claim UI acceptance.')
    output.write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(dict(passed=result['passed'],reachableFunctions=len(included),violations=violations),ensure_ascii=False))
    if violations:
        raise ValueError('Window call reachable')


if __name__ == '__main__':
    verify(Path(sys.argv[1]).resolve(), sys.argv[2] if len(sys.argv) > 2 else None, sys.argv[3:] or None)
