"""Compare released 045 and current 046 synchronously, with the same native fixture."""
from generate_next import ROOT,write
from generate_registrar_lab import generate
case='background046-bench-01'
config=ROOT/f'build/registrar-config-{case}'
if not config.exists(): generate(case)
s=(ROOT/'tests/registrar/ПлатформенныеЭксперименты67.bsl').read_text(encoding='utf-8-sig')
s=s.replace('Процедура Прогнать(Режим) Экспорт','Процедура Прогнать(Режим) Экспорт\n    Прогнать045(Режим); Возврат;')
s+='\n'+(ROOT/'tests/registrar/ПродуктовыеПроверки67.bsl').read_text(encoding='utf-8-sig')
s+='\n'+(ROOT/'tests/feedback/Подготовка045.bsl').read_text(encoding='utf-8-sig')
out=ROOT/'evidence/background046/benchmark';out.mkdir(parents=True,exist_ok=True)
s=s.replace('@EVIDENCE@',out.as_posix()).replace('@PRODUCT@',(ROOT/'build/next/Арт_ПроектОбменаДанными.epf').as_posix())
s=s.replace('@BASE045@',(ROOT/'releases/preparation-045-20261216-01/UDE-Next.epf').as_posix())
write(config/'CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl',s)
