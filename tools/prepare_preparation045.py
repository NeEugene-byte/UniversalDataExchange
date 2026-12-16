"""Isolated native BeforeStart regression/benchmark; no form entry points."""
from generate_next import ROOT, write
from generate_registrar_lab import generate

case = 'preparation045-01'
config = ROOT / f'build/registrar-config-{case}'
if not config.exists():
    generate(case)
source = (ROOT / 'tests/registrar/ПлатформенныеЭксперименты67.bsl').read_text(encoding='utf-8-sig')
source = source.replace('Процедура Прогнать(Режим) Экспорт', 'Процедура Прогнать(Режим) Экспорт\n    Прогнать045(Режим); Возврат;')
source += '\n' + (ROOT / 'tests/registrar/ПродуктовыеПроверки67.bsl').read_text(encoding='utf-8-sig')
source += '\n' + (ROOT / 'tests/feedback/Подготовка045.bsl').read_text(encoding='utf-8-sig')
source = source.replace('@EVIDENCE@', (ROOT / 'evidence/preparation045').as_posix())
source = source.replace('@PRODUCT@', (ROOT / 'build/next/Арт_ПроектОбменаДанными.epf').as_posix())
source = source.replace('@BASE045@', (ROOT / 'evidence/preparation045/baseline-c066aa0.epf').as_posix())
write(config / 'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl', source)
