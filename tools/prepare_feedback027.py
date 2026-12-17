"""Extend the existing own non-window lab; never opens or creates a form."""
import re
import sys
from generate_next import ROOT, write
case=sys.argv[1]
assert re.fullmatch(r'feedback007-027-[a-z0-9-]+',case)
path=ROOT/f'build/registrar-config-{case}/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl'
source=path.read_text(encoding='utf-8-sig')
assert 'ПрогнатьКоррекцию027' not in source
source=source.replace('Процедура Прогнать(Режим) Экспорт','Процедура Прогнать(Режим) Экспорт\n    Если Режим = "correction027" Тогда ПрогнатьКоррекцию027(); Возврат; КонецЕсли;',1)
source+='\n'+(ROOT/'tests/feedback/МетаданныеИРедактор027.bsl').read_text(encoding='utf-8-sig')
master=(ROOT/'src_next/forms/МастерПравила.bsl').read_text(encoding='utf-8-sig')
bulk=re.search(r'(?ms)^Процедура ВыполнитьМассовоеДействие\([^\n]*\n.*?^КонецПроцедуры',master)[0]
# Exact client body, adapted only from form bindings to server ValueTable arguments.
bulk=bulk.replace('Процедура ВыполнитьМассовоеДействие(Флаг, ЗначениеФлага, ТолькоВыделенные)', 'Процедура КлиентскийАлгоритм027(Таблица, Флаг, ЗначениеФлага, ТолькоВыделенные, Индексы)')
bulk=bulk.replace('Для Каждого Данные Из Поля Цикл','Для Каждого Данные Из Таблица Цикл').replace('Элементы.Поля.ВыделенныеСтроки.Найти(Данные.ПолучитьИдентификатор())','Индексы.Найти(Таблица.Индекс(Данные))').replace('    Модифицированность = Истина;','')
# 054 added a form dirty/refresh callback. This non-window test covers field values only.
bulk=bulk.replace('    Если Изменено Тогда Модифицированность = Истина; ПоляПриИзменении(Неопределено); КонецЕсли;', '    // Form dirty/refresh callback intentionally excluded from ValueTable-only test.')
source+='\n'+bulk
write(ROOT/f'evidence/stage6-7-registrar-{case}/bulk-adaptation027.bsl',bulk)
source=source.replace('@EVIDENCE@',(ROOT/f'evidence/stage6-7-registrar-{case}').as_posix()).replace('@PRODUCT@',(ROOT/'build/next/Арт_ПроектОбменаДанными.epf').as_posix()).replace('@BASELINE027@',(ROOT/'releases/user-feedback-007-026-20261215-01/UDE-Next.epf').as_posix())
write(path,source)
