"""Minimal non-window availability probe; only its own synthetic database/files."""
import sys,re
from generate_stage52_lab import generate
from generate_next import ROOT,write
case=sys.argv[1]; assert re.fullmatch(r'[a-z0-9-]+',case)
config=ROOT/f'build/session056-{case}'; out=ROOT/f'evidence/session056-{case}'; out.mkdir(parents=True,exist_ok=False)
generate(config)
write(config/'Ext/ManagedApplicationModule.bsl',f'''Процедура ПередНачаломРаботыСистемы(Отказ)
 Имя = ?(ПараметрЗапуска = "hold056", "hold-ready", "second-started");
 Запись = Новый ЗаписьТекста("{out.as_posix()}/" + Имя + ".txt", КодировкаТекста.UTF8); Запись.ЗаписатьСтроку("STARTED"); Запись.Закрыть();
 Если ПараметрЗапуска = "hold056" Тогда
  Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
  Пока ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало < 14000 Цикл КонецЦикла;
 КонецЕсли;
 Отказ = Истина;
КонецПроцедуры''')
print(config)
