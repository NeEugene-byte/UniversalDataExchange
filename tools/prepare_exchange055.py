"""Two independent own databases, actual built EPF, reviewed BeforeStart driver."""
import sys, subprocess, json, hashlib
from generate_next import ROOT, write
case=sys.argv[1]
out=ROOT/f'evidence/exchange055-{case}'
out.mkdir(parents=True,exist_ok=False)
product=ROOT/'build/next/Арт_ПроектОбменаДанными.epf'
for side in ('source','target'):
    subcase=f'{case}-{side}'
    subprocess.run([sys.executable,str(ROOT/'tools/prepare_stages055.py'),subcase],check=True)
    config=ROOT/f'build/stages055-{subcase}'
    driver=(ROOT/'tests/stages055/Обмен.bsl').read_text(encoding='utf-8-sig').replace('@OUT@',out.as_posix()).replace('@PRODUCT@',product.as_posix())
    write(config/'CommonModules/Арт_Испытания055/Ext/Module.bsl',driver)
    write(config/'Ext/ManagedApplicationModule.bsl','Процедура ПередНачаломРаботыСистемы(Отказ)\n Арт_Испытания055.ПрогнатьОбмен(); Отказ = Истина;\nКонецПроцедуры')
    for register in ('Арт_Проводки055','Арт_Записи055'):
        write(config/f'AccountingRegisters/{register}/Ext/RecordSetModule.bsl',f'''Процедура ПередЗаписью(Отказ, Замещение)
 Счетчик = РегистрыСведений.Арт_Значения.СоздатьМенеджерЗаписи(); Счетчик.Ключ = "writes055-{register}"; Счетчик.Прочитать();
 Счетчик.Ключ = "writes055-{register}"; Счетчик.Значение = Счетчик.Значение + 1; Счетчик.Записать();
КонецПроцедуры''')
(out/'binary.json').write_text(json.dumps(dict(product=str(product),sha256=hashlib.sha256(product.read_bytes()).hexdigest(),formsOpened=False),indent=2),encoding='utf-8')
print(out)
