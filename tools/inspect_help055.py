"""Read installed help, preserving exact excerpts in evidence; read only."""
import re, html
from read_help import archive
from generate_next import ROOT
source = r'C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\shcntx_ru.hbk'
result=[]
with archive(source) as pages:
    for name in pages.namelist():
        if not name.endswith('.html'):
            continue
        raw=pages.read(name)
        try: text=raw.decode('utf-8-sig')
        except UnicodeDecodeError: text=raw.decode('cp1251')
        clean=re.sub(r'\s+', ' ', html.unescape(re.sub('<[^>]+>', ' ', text)))
        if ('СвязьПоТипу (' in clean and ('ПутьКДанным' in clean or 'ПутьКРеквизиту' in clean or 'Свойства:' in clean)) or 'ВидСчета (' in clean or 'ВидДвиженияБухгалтерии (' in clean:
            result.append(name+'\n'+clean+'\n')
out=ROOT/'build/ude055-help-excerpts.txt'
out.write_text('\n'.join(result),encoding='utf-8')
print(out)
