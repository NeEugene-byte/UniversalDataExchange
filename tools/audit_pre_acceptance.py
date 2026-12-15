"""Read-only G0 inventory and conservative call graph; never launches 1C."""
import hashlib
import json
import re
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
PATTERN = re.compile(r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)')


def stripped(text):
    return re.sub(r'"(?:[^"]|"")*"|//[^\n]*', '', text)


def audit(output):
    output.mkdir(parents=True, exist_ok=False)
    inventory = []
    roots = ['src_next', 'src/modules', 'src/forms', 'schemas', 'tools', 'tests']
    for folder in roots:
        for path in sorted((ROOT / folder).rglob('*')):
            if not path.is_file() or path.suffix not in {'.bsl', '.py', '.ps1', '.json', '.xml'}:
                continue
            data = path.read_bytes()
            text = data.decode('utf-8-sig')
            record = dict(path=path.relative_to(ROOT).as_posix(), bytes=len(data), lines=len(text.splitlines()), sha256=hashlib.sha256(data).hexdigest())
            if path.suffix == '.json':
                json.loads(text)
            elif path.suffix == '.xml':
                ET.fromstring(text)
            if path.suffix == '.bsl':
                record['definitions'] = [m[1] for m in PATTERN.finditer(text)]
                record['dynamicLines'] = [i for i, line in enumerate(text.splitlines(), 1) if re.search(r'ОписаниеОповещения|Вычислить\(|Выполнить\(|ОткрытьФорму|ПолучитьФорму|ПодключитьОбработчик', line, re.I)]
            inventory.append(record)
    overrides = {p.name: p for p in (ROOT / 'src_next/core').glob('*.bsl')}
    sources = [overrides.get(p.name, p) for p in sorted((ROOT / 'src/modules').glob('*.bsl'))]
    additions = sorted((ROOT / 'src_next/modules').glob('*.bsl'))
    blocks, duplicates = {}, []
    for path in sources + additions:
        text = path.read_text(encoding='utf-8-sig')
        for match in PATTERN.finditer(text):
            key = match[1].casefold()
            if key in blocks:
                duplicates.append(key)
            blocks[key] = dict(path=path.relative_to(ROOT).as_posix(), line=text.count('\n', 0, match.start()) + 1, text=match[0])
    def calls(text):
        return {s.casefold() for s in re.findall(r'(\w+)\s*\(', stripped(text))} & blocks.keys()
    product = {key for key, block in blocks.items() if ROOT / block['path'] in additions}
    for path in (ROOT / 'src_next/forms').glob('*.bsl'):
        product |= calls(path.read_text(encoding='utf-8-sig'))
    testing = set()
    for path in (ROOT / 'tests/feedback').glob('*.bsl'):
        testing |= calls(path.read_text(encoding='utf-8-sig'))
    edges = {key: sorted(calls(block['text']) - {key}) for key, block in blocks.items()}
    def reachable(roots):
        pending, seen = list(roots), set()
        while pending:
            key = pending.pop()
            if key in seen:
                continue
            seen.add(key)
            pending.extend(set(edges[key]) - seen)
        return seen
    prod, tests = reachable(product), reachable(product | testing)
    graph = dict(productRoots=sorted(product), testRoots=sorted(testing), productReachable=sorted(prod), testOnly=sorted(tests-prod), excluded=sorted(blocks.keys()-tests), duplicates=duplicates, edges=edges,
                 definitions={key:{k:v for k,v in block.items() if k != 'text'} for key,block in blocks.items()},
                 limitation='Conservative name graph, not AST or proof of dead code. All additions remain product roots. XML/callbacks require manual review; no deletion authorization.')
    for name, value in [('inventory.json', inventory), ('call-graph.json', graph)]:
        (output / name).write_text(json.dumps(value, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps(dict(files=len(inventory), bsl=sum(p['path'].endswith('.bsl') for p in inventory), definitions=len(blocks), productReachable=len(prod), testOnly=len(tests-prod), duplicates=duplicates), ensure_ascii=False))


if __name__ == '__main__':
    audit(Path(sys.argv[1]))
