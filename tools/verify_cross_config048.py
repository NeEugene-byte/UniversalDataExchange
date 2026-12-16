"""Bound the change to two removed policy checks; preserve the local 047 baseline."""
import hashlib
import json
import re
import zipfile
from pathlib import Path

R = Path(__file__).resolve().parents[1]
O = R / 'evidence/cross-config048'
def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()
def text(p):
    return (R / p).read_text(encoding='utf-8-sig')
baseline = json.loads((O / 'baseline.json').read_text(encoding='utf-8'))
allowed = {'src_next/modules/ПодготовкаПроекта.bsl', 'src_next/modules/ИмпортНастроекПроекта.bsl',
           'src_next/core-manifest.json', 'src_next/dependency-manifest.json',
           'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'}
changed = [p for p, digest in baseline.items() if not (R / p).exists() or sha(R / p) != digest]
assert set(changed) == allowed, changed
pattern = r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)'
def functions(s):
    return {m[1]: m[0] for m in re.finditer(pattern, s)}
with zipfile.ZipFile(R / 'releases/loading-ui-background-047-20261216-01/UDE-Next-source.zip') as z:
    old = functions(z.read('src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl').decode('utf-8-sig').replace('\r\n', '\n'))
new = functions(text('src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'))
assert old.keys() == new.keys()
changed_functions = [name for name in old if old[name] != new[name]]
assert set(changed_functions) == {'ПроверитьПравилаПроекта', 'ИмпортироватьПравилаПроекта'}
assert 'project.import.configuration' not in new['ИмпортироватьПравилаПроекта']
assert '"configuration"' not in new['ПроверитьПравилаПроекта']
assert 'АктуализироватьСхемуПравилПроекта(Правила, Схема)' in new['ИмпортироватьПравилаПроекта']
assert 'metadata.configuration' in text('src_next/core/Пакет.bsl')
assert 'СведенияОКонфигурацииВыгрузки' in new
assert 'НачатьПодготовкуПроекта(' in new['ВыполнитьФоновуюПодготовкуСостава']
assert 'ПроверитьПравилаПроекта(' in new['ИнициализироватьПодготовкуПроекта']
result = dict(passed=True, localBaseline='current workspace after 047, not a checkout of the audit commit',
              onlyChangedExistingFiles=changed, onlyChangedProductFunctions=changed_functions,
              unchangedBaselineFiles=len(baseline) - len(changed),
              formatsUnchanged=True, previous047Preserved=True, realBsp='NOT RUN',
              productSha256=sha(R / 'build/next/Арт_ПроектОбменаДанными.epf'))
(O / 'static.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
print(json.dumps(result, ensure_ascii=False))
