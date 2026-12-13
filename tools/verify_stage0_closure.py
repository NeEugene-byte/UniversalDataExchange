"""Evidence for the finite stage-0 gate, without treating later acceptance as done."""
import csv
import hashlib
import json
import re
from pathlib import Path
import xml.etree.ElementTree as ET

root = Path(__file__).resolve().parents[1]
evidence = root / 'evidence'
export = evidence / 'export-zup-c8d657df9a244d729d872c8cbe180418'
def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))
summary = read(export/'configuration-summary.json')
source = Path(summary['destination'])
checks = {
    'zup-export-exit':read(export/'result.json')['exitCode'] == 0,
    'zup-version':summary['version'] == '3.1.38.169',
    'zup-compatibility':summary['compatibilityMode'] == 'Version8_3_27',
    'zup-managed':summary['defaultRunMode'] == 'ManagedApplication',
    'new-platform-selected':r'8.3.27.2490\bin\1cv8t.exe' in summary['platform'],
}
with (export/'source-sha256.csv').open(encoding='utf-8-sig',newline='') as stream:
    manifest = list(csv.DictReader(stream))
checks['source-manifest-count'] = len(manifest) == summary['files'] == 39300
hashes = {Path(item['Path']):item['Hash'].lower() for item in manifest}
bsp = source / 'CommonModules/ОбновлениеИнформационнойБазыБСП/Ext/Module.bsl'
module = bsp.read_text(encoding='utf-8-sig')
version = re.search(r'Описание\.Версия\s*=\s*"([0-9.]+)"', module).group(1)
checks['bsp-version'] = version == '3.1.12.381'
for path in [source/'Configuration.xml',bsp]:
    checks[path.name+'-hash'] = hashes[path] == hashlib.sha256(path.read_bytes()).hexdigest()
model_path = root/'experiments/config-8.3.27/Configuration.xml'
model = ET.parse(model_path)
compatibility = model.find('.//{http://v8.1c.ru/8.3/MDClasses}CompatibilityMode').text
checks['model-compatibility'] = compatibility == 'Version8_3_27'
checks['model-loaded'] = read(evidence/'load-model-1f48488cf70440ab935ca58e3e57a06b/result.json')['exitCode'] == 0
checks['routine-and-crash-results'] = read(evidence/'stage0-platform-8.3.27.2490-compatibility27.json')['passed']
runtime = (evidence/'runtime-f3e367b9-f0c9-4083-a98b-135cfa6675ee/results.txt').read_text(encoding='utf-8-sig')
checks['runtime-version'] = 'ENV|INFO|8.3.27.2490' in runtime
for name, filename in [('CANCEL','CANCEL-a0675c2b-14a6-4610-8c65-a926e58f974b.txt'),('OK','OK-cb2f94f1-cc33-468a-9795-dc31ccba7ec0.txt')]:
    checks['constructor-'+name] = (evidence/'constructor'/filename).read_text(encoding='utf-8-sig').strip() == name+'|PASS'
checks['constructor-platform'] = r'8.3.27.2490\bin\1cv8t.exe' in read(evidence/'constructor-6130e53d67244a3091bea05ca1f05619/command.json')['platform']
result = {'date':'2026-12-13','passed':all(checks.values()),'checks':checks,'configuration':summary,
          'bspVersion':version,'modelCompatibility':compatibility,
          'scope':'Stage-0 preparation complete for the selected educational thick-client environment. Product acceptance remains pending.'}
(evidence/'stage0-closure-2026-12-13.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'passed':result['passed'],'checks':checks},ensure_ascii=False))
raise SystemExit(0 if result['passed'] else 1)
