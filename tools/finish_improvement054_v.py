raise SystemExit("Архивный однократный редактор уже применён. Для сборки используйте tools/next.ps1 -Action Build.")
from implement_improvement054 import read, write, replace
p='src_next/core/ПакетноеСопоставление.bsl'
s=read(p)
start=s.index('            Если Назначение <> Неопределено И Назначение["method"] = "uuid"')
end=s.index('        Исключение СтрокаДанных["status"]',start)
write(p,s[:start]+s[end:])
script=read('tools/implement_improvement054_v.py')
exec(script[script.index('s=read(p)\nif s.count'):])
