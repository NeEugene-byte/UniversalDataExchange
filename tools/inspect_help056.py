"""Read exact installed platform contracts relevant to remaining 7-9 work."""
import html,re
from read_help import archive
from generate_next import ROOT
source=r'C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\shcntx_ru.hbk'
out=ROOT/'evidence/completion056-help'
out.mkdir(parents=True,exist_ok=True)
matches=[]
with archive(source) as pages:
    for n in pages.namelist():
        if not n.endswith('.html'): continue
        raw=pages.read(n)
        try: t=raw.decode('utf-8-sig')
        except UnicodeDecodeError: t=raw.decode('cp1251')
        plain=re.sub(r'\s+',' ',html.unescape(re.sub('<[^>]+>',' ',t)))
        if any(s in n.lower() for s in ['accountingflag','extdimensionaccounting','typeadjustment','typelink','linkbytype']):
            matches.append(n+'\n'+plain+'\n')
(out/'contracts.txt').write_text('\n'.join(matches),encoding='utf-8')
print('help pages',len(matches))
for s in matches:
    print(s[:420])
