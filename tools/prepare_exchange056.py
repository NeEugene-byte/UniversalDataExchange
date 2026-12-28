"""Own paired 056 test; actual built product, no UI and no customer configuration."""
import sys,subprocess,hashlib,json,time
from generate_next import ROOT,write
case=sys.argv[1]; update='--driver' in sys.argv; out=ROOT/f'evidence/exchange056-{case}'; out.mkdir(parents=True,exist_ok=update)
product=ROOT/'build/next/Арт_ПроектОбменаДанными.epf'
product_sha=hashlib.sha256(product.read_bytes()).hexdigest()
if update: assert json.loads((out/'binary.json').read_text(encoding='utf-8-sig'))['sha256']==product_sha,'Resume cannot change the tested product identity'
for side in ['source','target']:
    subcase=case+'-'+side
    if not update: subprocess.run([sys.executable,str(ROOT/'tools/prepare_completion056.py'),subcase],check=True)
    config=ROOT/f'build/stages055-{subcase}'
    p=config/'ChartsOfCharacteristicTypes/Арт_Свойства.xml'; text=p.read_text(encoding='utf-8-sig')
    text=text.replace('<v8:Type>xs:string</v8:Type>','<v8:Type>xs:string</v8:Type><v8:Type>xs:boolean</v8:Type><v8:Type>xs:dateTime</v8:Type><v8:Type>cfg:CatalogRef.Арт_ОрганизацииЭтап4</v8:Type><v8:Type>cfg:EnumRef.Арт_ТестовыеЗначения</v8:Type>')
    if not update: write(p,text)
    driver=(ROOT/'tests/stages055/Обмен.bsl').read_text(encoding='utf-8-sig').replace('Процедура ПрогнатьОбмен() Экспорт','Процедура ПрогнатьОбмен055() Экспорт')
    driver=driver.replace('"@OUT@/loading"','"@OUT@/project/Loading"')
    driver+='\n'+(ROOT/'tests/completion056/Обмен.bsl').read_text(encoding='utf-8-sig')
    driver=driver.replace('@OUT@',out.as_posix()).replace('@PRODUCT@',product.as_posix())
    write(config/'CommonModules/Арт_Испытания055/Ext/Module.bsl',driver)
    subprocess.run([sys.executable,str(ROOT/'tools/verify_registrar_no_forms.py'),str(out/f'routes-{side}{"-resume" if update else ""}.json'),str(config/'CommonModules/Арт_Испытания055/Ext/Module.bsl'),'ПрогнатьОбмен'],check=True)
    write(config/'Ext/ManagedApplicationModule.bsl','Процедура ПередНачаломРаботыСистемы(Отказ)\n Арт_Испытания055.ПрогнатьОбмен(); Отказ = Истина;\nКонецПроцедуры')
    for register in ['Арт_Проводки055','Арт_Записи055']:
        write(config/f'AccountingRegisters/{register}/Ext/RecordSetModule.bsl',f'''Процедура ПередЗаписью(Отказ, Замещение)
 Счетчик = РегистрыСведений.Арт_Значения.СоздатьМенеджерЗаписи(); Счетчик.Ключ = "writes055-{register}"; Счетчик.Прочитать();
 Счетчик.Ключ = "writes055-{register}"; Счетчик.Значение = Счетчик.Значение + 1; Счетчик.Записать();
КонецПроцедуры''')
if not update: (out/'binary.json').write_text(json.dumps(dict(sha256=product_sha,formsOpened=False),indent=2),encoding='utf-8')
versions=out/'driver-identities'; versions.mkdir(exist_ok=True)
files={p.relative_to(ROOT).as_posix():hashlib.sha256(p.read_bytes()).hexdigest() for side in ['source','target'] for p in (ROOT/f'build/stages055-{case}-{side}').rglob('*') if p.is_file()}
(versions/f'{time.time_ns()}.json').write_text(json.dumps(dict(productSha256=product_sha,resume=update,files=files),ensure_ascii=False,indent=2),encoding='utf-8')
print(out)
