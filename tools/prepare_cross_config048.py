"""Reuse the existing paired loading lab; change only test Configuration name/version."""
import json
import re
import sys
import zipfile
from generate_loading_lab import generate
from generate_next import ROOT, write

case = 'cross-config048-01'
out = ROOT / f'evidence/loading-{case}'
stage = sys.argv[1]
if stage == 'init':
    out.mkdir(exist_ok=False)
    for side in ('source', 'target'):
        config = ROOT / f'build/loading-config-{case}-{side}'
        assert not config.exists()
        generate(config, out / side, out)
        path = config / 'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl'
        text = path.read_text(encoding='utf-8-sig').replace('Процедура Прогнать(Режим) Экспорт',
            'Процедура Прогнать(Режим) Экспорт\n    Если СтрНайти(Режим, "048") > 0 Тогда Прогнать048(Режим); Возврат; КонецЕсли;')
        text += '\n' + (ROOT / 'tests/feedback/Межконфигурационный048.bsl').read_text(encoding='utf-8-sig')
        text = text.replace('@EVIDENCE048@', out.as_posix()).replace('@PRODUCT048@', (ROOT / 'build/next/Арт_ПроектОбменаДанными.epf').as_posix())
        write(path, text)
elif stage == 'tamper':
    packet = json.loads((out / 'package1.json').read_text(encoding='utf-8-sig'))['path']
    with zipfile.ZipFile(packet) as src, zipfile.ZipFile(out / 'inconsistent-configuration.exchange.zip', 'x', zipfile.ZIP_DEFLATED) as dst:
        for item in src.infolist():
            data = src.read(item.filename)
            if item.filename == 'Manifest.xml':
                text = data.decode('utf-8-sig')
                text, count = re.subn(r'(<Configuration\b[^>]*\bname=")[^"]*(")', r'\g<1>Арт_Несогласованная048\2', text, count=1)
                assert count == 1
                data = text.encode('utf-8')
            dst.writestr(item.filename, data)
    sys.exit()
elif stage not in ('v2', 'v3'):
    raise ValueError(stage)

for side in ('source', 'target'):
    if stage != 'init' and side == 'source':
        continue
    name = 'Арт_Приемник048' if stage == 'v3' else 'Арт_Источник048'
    version = {'init': '1.0.0.0', 'v2': '2.0.0.0', 'v3': '3.0.0.0'}[stage]
    path = ROOT / f'build/loading-config-{case}-{side}/Configuration.xml'
    text = path.read_text(encoding='utf-8-sig')
    text = re.sub(r'<Name>[^<]+</Name>', '<Name>' + name + '</Name>', text, count=1)
    if '<Version/>' in text:
        text = re.sub(r'<Version>[^<]*</Version>', '', text)
        text = text.replace('<Version/>', '<Version>' + version + '</Version>', 1)
    elif '<Version>' in text:
        text = re.sub(r'<Version>[^<]*</Version>', '<Version>' + version + '</Version>', text, count=1)
    else:
        text = text.replace('</Name>', '</Name><Version>' + version + '</Version>', 1)
    write(path, text)
print(stage)
