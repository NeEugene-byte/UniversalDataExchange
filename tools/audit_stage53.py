"""Read-only cross-layer inventory; no claim that the v2 loader is implemented."""
import hashlib
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'evidence/stage53-20261215-02'
TERMS = ('sourceType', 'targetType', 'ruleId', 'metadataMappings', 'КлючСсылкиСопоставления',
         'queryHeaders', 'ownerKeyColumns', 'orderColumn', 'resultIndex', 'requiresConfirmation')
MODULES = ('Контейнер', 'Пакет', 'КартаМетаданныхПакета', 'ПредпросмотрПакета',
           'СопоставлениеСправочника', 'ПакетноеСопоставление', 'ПодтверждениеСоответствий',
           'ПредпросмотрСправочника', 'ПланЗаписиСправочников', 'ИсполнениеЗагрузки',
           'ЖурналЗагрузки', 'КонстантыОбмена', 'ИсторияВиртуальныхКлючей')


def main():
    OUT.mkdir(exist_ok=True)
    manifest = json.loads((ROOT / 'src_next/core-manifest.json').read_text(encoding='utf-8-sig'))
    shipped = {m['path']: m['functions'] for m in manifest['modules']}
    inventory = {}
    for name in MODULES:
        path = ROOT / f'src/modules/{name}.bsl'
        source = path.read_text(encoding='utf-8-sig')
        inventory[name] = dict(path=path.relative_to(ROOT).as_posix(), sha256=hashlib.sha256(path.read_bytes()).hexdigest(),
            functions=re.findall(r'^(?:Функция|Процедура)\s+(\w+)', source, re.M),
            shippedHistoricalFunctions=shipped.get(path.relative_to(ROOT).as_posix(), []),
            adaptedFunctions=shipped.get(f'src_next/core/{name}.bsl', []))
    locations = []
    for folder in ('src/modules', 'src_next/core', 'src_next/modules', 'src_next/forms', 'tools'):
        for path in sorted((ROOT / folder).glob('*')):
            if path.suffix not in ('.bsl', '.py'):
                continue
            for number, line in enumerate(path.read_text(encoding='utf-8-sig').splitlines(), 1):
                terms = [term for term in TERMS if term in line]
                if terms:
                    locations.append(dict(path=path.relative_to(ROOT).as_posix(), line=number, terms=terms, text=line.strip()))
    result = dict(status='inventory-only; UDE-5.3-002 and loader adaptation incomplete',
        identity={'ruleId': 'settings identity; never an object UUID',
                  'participant': 'direction envelope / project / pair directory',
                  'sourceReference': 'type + uuid; optional predefinedName excluded by Next export',
                  'virtual': 'target-type namespace + developer UUID in current implementation',
                  'preparation': 'type + uuid shared by queryHeaders, visited and child indexes',
                  'mapping': 'source participant + type + uuid -> target type + uuid (no destination discriminator)',
                  'graph': 'operation source key type + uuid within directional pair'},
        loaderModules=inventory, locations=locations)
    (OUT / 'cross-layer-audit.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps({'loaderModules': len(inventory), 'crossLayerLocations': len(locations)}, ensure_ascii=False))


if __name__ == '__main__':
    main()
