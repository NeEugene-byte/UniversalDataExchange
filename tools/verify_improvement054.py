"""Current delivery gates; historical hash-equality gates belong to their old releases."""
import re, json, hashlib, subprocess, sys
from generate_next import ROOT, NAME

read=lambda p:p.read_text(encoding='utf-8-sig')
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
core=read(ROOT/f'src_next/epf/{NAME}/Ext/ObjectModule.bsl')
baselineCanonical=subprocess.check_output(['git','show','HEAD:src_next/core/Семантика.bsl'],cwd=ROOT).decode('utf-8-sig').replace('\r\n','\n')
canonicalBlock=lambda s:re.search(r'(?ms)^Функция КаноническийКлючСКонтекстом\([^\n]*\n.*?^КонецФункции',s)[0]
exported={m[1].casefold() for m in re.finditer(r'(?m)^(?:Функция|Процедура)\s+(\w+)\([^\n]*\) Экспорт',core)}
missing=[]
for path in (ROOT/'src_next/forms').glob('*.bsl'):
    for m in re.finditer(r'(?:Обработка|Продукт|РеквизитФормыВЗначение\("Объект"\))\.(\w+)\s*\(',read(path)):
        if m[1].casefold() not in exported: missing.append(dict(file=path.name,method=m[1]))
files=[p for p in (ROOT/'src_next/epf').rglob('*') if p.is_file()]+[ROOT/'src_next/core-manifest.json',ROOT/'src_next/dependency-manifest.json']
before={p:sha(p) for p in files}
subprocess.run([sys.executable,str(ROOT/'tools/generate_next.py')],check=True)
checks=dict(formAPIsExported=not missing,deterministicGeneration=all(sha(p)==v for p,v in before.items()),
 noTimerRegression='Число(НачалоЧасовПодготовки)' not in read(ROOT/'src_next/forms/Проект.bsl'),
 noInternalPathParserCall='.СегментыПутиПроекта(' not in read(ROOT/'src_next/forms/Проект.bsl'),
 exactCanonicalAlgorithm=canonicalBlock(read(ROOT/'src_next/core/Семантика.bsl'))==canonicalBlock(baselineCanonical),
 sha256Retained='ХешФункция.SHA256' in read(ROOT/'src_next/core/ЖурналЗагрузки.bsl'),
 noGlobalMapCache='РабочаяКарта054 = ПрочитатьПоследнююКартуЗагрузки' in read(ROOT/'src_next/core/ИсполнениеЗагрузки.bsl'))
result=dict(passed=all(checks.values()),checks=checks,missingFormMethods=missing,productSha256=sha(ROOT/f'build/next/{NAME}.epf'),coreSha256=hashlib.sha256(core.encode('utf-8')).hexdigest())
out=ROOT/'evidence/improvement054-static.json'
out.write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False))
if not result['passed']:sys.exit(1)
