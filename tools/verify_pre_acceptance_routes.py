"""Conservative check of exact synthetic BeforeStart and EPF code; no execution."""
import hashlib
import json
from pathlib import Path
import re
import sys
from audit_pre_acceptance import PATTERN, stripped

ROOT = Path(__file__).resolve().parents[1]
case, output = sys.argv[1:3]
paths = [ROOT / f'build/registrar-config-{case}/Ext/ManagedApplicationModule.bsl',
         ROOT / f'build/registrar-config-{case}/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl',
         ROOT / 'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl']
probe = ROOT / f'build/race-probe-{case}/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'
if probe.exists():
    paths.append(probe)
blocks = {}
for path in paths:
    for match in PATTERN.finditer(path.read_text(encoding='utf-8-sig')):
        blocks.setdefault(match[1].casefold(), []).append(match[0])
pending = ['передначаломработысистемы']
seen, violations = set(), []
forbidden = {'открытьформу', 'получитьформу', 'создатьформу', 'вопрос', 'предупреждение', 'показатьвопрос', 'показатьпредупреждение', 'показатьвводстроки', 'показатьвводзначения', 'запуститьприложение', 'вычислить'}
while pending:
    name = pending.pop()
    if name in seen:
        continue
    seen.add(name)
    for body in blocks.get(name, []):
        calls = {s.casefold() for s in re.findall(r'(\w+)\s*\(', stripped(body))}
        violations += [dict(function=name, call=call) for call in sorted(calls & forbidden)]
        pending.extend(calls & blocks.keys() - seen)
result = dict(passed=not violations, reachable=sorted(seen), violations=violations,
              sources={p.relative_to(ROOT).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},
              limitation='Name graph including both original and instrumented executors. No claim about UI acceptance or dynamically computed callbacks.')
Path(output).write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps(dict(passed=result['passed'], functions=len(seen), violations=violations)))
if violations:
    raise SystemExit(1)
