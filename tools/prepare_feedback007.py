"""Extend only a fresh own registrar lab with non-window correction tests."""
import sys
from generate_next import ROOT, write
case = sys.argv[1]
assert case.startswith('feedback007-')
path = ROOT / f'build/registrar-config-{case}/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl'
source = (ROOT / 'tests/registrar/ПлатформенныеЭксперименты67.bsl').read_text(encoding='utf-8-sig')
source = source.replace('    Журнал = Новый ЗаписьТекста("@EVIDENCE@/runtime-platform.txt"', '    Если Лев(Режим, 7) = "product" Тогда ПрогнатьПродукт67(Режим); Возврат; КонецЕсли;\n    Журнал = Новый ЗаписьТекста("@EVIDENCE@/runtime-platform.txt"')
source += '\n' + (ROOT / 'tests/registrar/ПродуктовыеПроверки67.bsl').read_text(encoding='utf-8-sig')
source = '\n'.join(line for line in source.splitlines() if 'Тогда ПрогнатьКоррекцию007(Режим);' not in line)
source = source.replace('Процедура Прогнать(Режим) Экспорт', '\n'.join(['Процедура Прогнать(Режим) Экспорт', '    Если СтрРазделить("baseline007,correction007,code007,natural007,bench007", ",").Найти(Режим) <> Неопределено Тогда ПрогнатьКоррекцию007(Режим); Возврат; КонецЕсли;']))
source += '\n// Correction 007\n' + (ROOT / 'tests/feedback/НаборыРегистратора007.bsl').read_text(encoding='utf-8-sig')
source += '\n' + (ROOT / 'tests/feedback/КоррекцияПараметровПолитик007.bsl').read_text(encoding='utf-8-sig')
source = source.replace('@EVIDENCE@', (ROOT / f'evidence/stage6-7-registrar-{case}').as_posix()).replace('@PRODUCT@', (ROOT / 'build/next/Арт_ПроектОбменаДанными.epf').as_posix()).replace('@BASELINE@', (ROOT / 'releases/user-feedback-001-006-20261215-02/UDE-Next.epf').as_posix())
write(path, source)
