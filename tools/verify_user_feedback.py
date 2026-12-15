"""Current baseline protection and conservative no-form runtime routes."""
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from generate_next import ROOT

BASE = '86c61bbf3a3271be85d4c5c25011aae5d7e5266d'
PATTERN = re.compile(r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)')

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def routes(case, side=None):
    paths = [ROOT / f'build/stage53-config-{case}/Ext/ManagedApplicationModule.bsl',
             ROOT / f'build/stage53-config-{case}/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl',
             ROOT / 'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl',
             ROOT / 'build/next-tests-src/Арт_ПроектОбменаДаннымиТесты/Ext/ObjectModule.bsl']
    if side:
        paths[:2] = [ROOT / f'build/loading-config-{case}-{side}/Ext/ManagedApplicationModule.bsl',
                     ROOT / f'build/loading-config-{case}-{side}/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl']
    blocks = {}
    for path in paths:
        for match in PATTERN.finditer(path.read_text(encoding='utf-8-sig')):
            blocks.setdefault(match[1].casefold(), []).append(match[0])
    pending = ['передначаломработысистемы']
    seen, violations = set(), []
    forbidden = {'открытьформу', 'получитьформу', 'создатьформу', 'вопрос', 'предупреждение', 'показатьвопрос', 'показатьпредупреждение', 'вычислить', 'запуститьприложение'}
    while pending:
        name = pending.pop()
        if name in seen:
            continue
        seen.add(name)
        for body in blocks.get(name, []):
            body = re.sub(r'"(?:[^"]|"")*"|//[^\n]*', '', body)
            calls = {s.casefold() for s in re.findall(r'(\w+)\s*\(', body)}
            violations += [dict(function=name, call=call) for call in sorted(calls & forbidden)]
            pending.extend(calls & blocks.keys() - seen)
    return dict(passed=not violations, reachable=sorted(seen), violations=violations,
                sources={str(p.relative_to(ROOT)): sha(p) for p in paths},
                limitation='Conservative name graph plus fixed native BeforeStart driver; no UI acceptance claim')

def static():
    protected_paths = ['src', 'schemas', 'releases', 'src_next/schemas', 'tools/Invoke-Platform.ps1', 'src_next/modules/НезависимыеЗаписиNext.bsl']
    differences = subprocess.check_output(['git', 'diff', '--name-only', BASE, '--', *protected_paths], cwd=ROOT).decode().splitlines()
    handlers = {}
    for path in (ROOT / 'src_next/epf').rglob('Form.xml'):
        source = (path.parent / 'Form/Module.bsl').read_text(encoding='utf-8-sig')
        names = {m[1].casefold() for m in PATTERN.finditer(source)}
        callbacks = {n.text for n in ET.parse(path).iter() if n.tag.endswith('}Action') or n.tag.endswith('}Event')}
        callbacks |= set(re.findall(r'(?:ОписаниеОповещения|УстановитьДействие)\([^\n]*?"(\w+)"\s*\)', source))
        handlers[str(path.relative_to(ROOT))] = {n: n.casefold() in names for n in callbacks if n}
    generated = '\n'.join(p.read_text(encoding='utf-8-sig') for p in (ROOT / 'src_next/epf').rglob('*.xml'))
    original = subprocess.check_output(['git', 'show', BASE + ':src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'], cwd=ROOT).decode('utf-8-sig')
    current = (ROOT / 'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl').read_text(encoding='utf-8-sig')
    removed = {m[1].casefold() for m in PATTERN.finditer(original)} - {m[1].casefold() for m in PATTERN.finditer(current)}
    manifests = json.loads((ROOT / 'src_next/core-manifest.json').read_text(encoding='utf-8-sig'))
    master = (ROOT / 'src_next/forms/МастерПравила.bsl').read_text(encoding='utf-8-sig')
    activation = next(m[0] for m in PATTERN.finditer(master) if m[1] == 'ПоляПриАктивизацииСтроки')
    checks = dict(protected=not differences, handlers=all(all(v.values()) for v in handlers.values()),
                  noRemovedFunctions=not removed, title='промежуточная 5.3' not in generated,
                  uuidCaption='Колонка UUID' in generated and 'Упорядоченные колонки ключа' not in generated,
                  activationGuardBeforeServerCall=activation.index('КонтекстСтрокиПолей = Новый Структура') < activation.index('Попытка ОбновитьВариантыПравилСсылкиНаСервере'),
                  activationContextComplete=all('КонтекстСтрокиПолей.' + name in activation for name in ('Идентификатор','Набор','Поле','Цель','Правило','Черновик')),
                  manifest=all(sha(ROOT / r['path']) == r['sha256'] for r in manifests['modules']))
    return dict(passed=all(checks.values()), baseline=BASE, checks=checks, protectedDifferences=differences,
                removedFunctions=sorted(removed), handlers=handlers)

if __name__ == '__main__':
    mode, case = sys.argv[1:3]
    result = routes(case, mode.removeprefix('loading-')) if mode.startswith('loading-') else routes(case) if mode == 'routes' else static()
    output = ROOT / f'evidence/user-feedback-{case}/{mode}.json'
    output.write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps({k: v for k, v in result.items() if k in ('passed', 'checks', 'violations', 'removedFunctions')}, ensure_ascii=False))
    if not result['passed']:
        raise SystemExit(1)
