from pathlib import Path
import re
R=Path(__file__).resolve().parents[1]
for name in ['КаналФоновойПодготовки','ФоноваяПодготовкаБСП']:
 p=R/f'src_next/modules/{name}.bsl';s=p.read_text(encoding='utf-8-sig')
 s=re.sub(r'\(Новый Файл\(([^\n]*?)\)\)\.Существует\(\)',r'СуществуетФайлПодготовки(\1)',s)
 p.write_text(s,encoding='utf-8-sig')
p=R/'src_next/forms/Проект.bsl';s=p.read_text(encoding='utf-8-sig')
s=re.sub(r'&НаКлиентеНаСервере\nФункция ПодготовкаАктивна\(\).*?КонецФункции\n\n','',s,flags=re.S)
s=s.replace('ПодготовкаАктивна()', 'АктивнаяФазаПодготовки(ФазаПодготовки)')
p.write_text(s,encoding='utf-8-sig')
