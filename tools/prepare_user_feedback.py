"""Own no-form laboratory for the corrective iteration, including baseline replay."""
import sys
from pathlib import Path
from generate_stage53_lab import prepare
from generate_next import ROOT, write

case = sys.argv[1]
destination = ROOT / f'build/stage53-config-{case}'
evidence = ROOT / f'evidence/user-feedback-{case}'
module = destination / 'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl'
if '--sync' in sys.argv:
    source = module.read_text(encoding='utf-8-sig').split('// Executed in the own laboratory')[0]
    source += (ROOT / 'tests/feedback/КорректирующаяИтерация.bsl').read_text(encoding='utf-8-sig').replace('@EVIDENCE@', str(evidence).replace('\\', '/'))
    write(module, source)
    raise SystemExit(0)
prepare(destination, evidence)
source = module.read_text(encoding='utf-8-sig')
source = source.replace('        Если Режим = "product" Тогда', '''        Если Режим = "baseline" Или Режим = "corrective" Тогда
            Если Режим = "baseline" Тогда
                Продукт = ВнешниеОбработки.Создать("@BASELINE@", Ложь, Защита);
            КонецЕсли;
            ПроверитьКорректирующуюИтерацию(Продукт, Журнал, Режим);
        ИначеЕсли Режим = "product" Тогда'''.replace('@BASELINE@', str(ROOT / 'releases/pre-acceptance-20261215-01/UDE-Next.epf').replace('\\', '/')))
source += '\n' + (ROOT / 'tests/feedback/КорректирующаяИтерация.bsl').read_text(encoding='utf-8-sig').replace('@EVIDENCE@', str(evidence).replace('\\', '/'))
write(module, source)
print(evidence)
