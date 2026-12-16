"""Separate synthetic BeforeStart driver. Never instantiates a managed form."""
from generate_next import ROOT,write
from generate_registrar_lab import generate
case='background046-01'
config=ROOT/f'build/registrar-config-{case}'
if not config.exists(): generate(case)
s=(ROOT/'tests/registrar/ПлатформенныеЭксперименты67.bsl').read_text(encoding='utf-8-sig')
s=s.replace('Процедура Прогнать(Режим) Экспорт','Процедура Прогнать(Режим) Экспорт\n    Прогнать046(Режим); Возврат;')
s+='\n'+(ROOT/'tests/registrar/ПродуктовыеПроверки67.bsl').read_text(encoding='utf-8-sig')
s+='\n'+(ROOT/'tests/background046/Проверки046.bsl').read_text(encoding='utf-8-sig')
out=ROOT/'evidence/background046';out.mkdir(exist_ok=True)
s=s.replace('@EVIDENCE046@',out.as_posix()).replace('@PRODUCT@',(ROOT/'build/next/Арт_ПроектОбменаДанными.epf').as_posix())
write(config/'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl',s)
