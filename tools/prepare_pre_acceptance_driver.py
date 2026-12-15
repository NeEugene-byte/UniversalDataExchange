"""Append audit-only procedures to an own generated registrar lab. No 1C launch."""
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
case = sys.argv[1]
if not case.startswith('audit-') or any(c not in 'abcdefghijklmnopqrstuvwxyz0123456789-' for c in case):
    raise ValueError('Only own fixed audit lab names are allowed')
config = ROOT / f'build/registrar-config-{case}'
evidence = ROOT / f'evidence/stage6-7-registrar-{case}'
path = config / 'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl'
source = path.read_text(encoding='utf-8-sig')
if 'Процедура ПрогнатьАудитNext' in source:
    if '--refresh-own-driver' not in sys.argv:
        raise ValueError('Audit driver already appended; no overwrite')
    source = source.split('Процедура ПрогнатьАудитNext', 1)[0]
audit = (ROOT / 'tests/pre_acceptance/ПроверкиАудита.bsl').read_text(encoding='utf-8-sig')
audit = audit.replace('@PRODUCT@', (ROOT / 'build/next/Арт_ПроектОбменаДанными.epf').as_posix()).replace('@EVIDENCE@', evidence.as_posix())
audit = audit.replace('@RACE@', (ROOT / f'evidence/race-{case}').as_posix()).replace('@PROBE@', (ROOT / f'build/race-probe-{case}/probe.epf').as_posix())
path.write_text(source + '\n' + audit, encoding='utf-8-sig')
(config / 'Ext/ManagedApplicationModule.bsl').write_text('''
Процедура ПередНачаломРаботыСистемы(Отказ)
    Если Лев(ПараметрЗапуска, 7) = "product" Тогда
        Арт_ПрограммныеПроверки.Прогнать(ПараметрЗапуска);
    Иначе
        Арт_ПрограммныеПроверки.ПрогнатьАудитNext(ПараметрЗапуска);
    КонецЕсли;
    Отказ = Истина;
КонецПроцедуры
''', encoding='utf-8-sig')
print(config)
