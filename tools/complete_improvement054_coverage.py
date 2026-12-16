raise SystemExit("Архивный однократный редактор уже применён. Для сборки используйте tools/next.ps1 -Action Build.")
"""One-shot instrumentation additions; normal builds use generate_next.py."""
from implement_improvement054 import wrap

for path,name,stage,metric in [
 ('core/ПланЗаписиСправочников.bsl','КомпонентыПланаЗагрузки','prepare','planUnits'),
 ('core/КонстантыОбмена.bsl','СнимокОперацииЗагрузки','shared','targetSnapshotOperation'),
 ('core/КонстантыОбмена.bsl','СнимокКонстантыЗагрузки','shared','constantSnapshot'),
 ('modules/НезависимыеЗаписиNext.bsl','СнимокНезависимойЗаписиNext','shared','registerSnapshot'),
 ('core/Кодек.bsl','ПрочитатьXMLДерево','shared','xmlDeserialize')]: wrap('src_next/'+path,name,stage,metric)
