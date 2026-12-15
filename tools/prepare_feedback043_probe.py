"""Instrument isolated build-only copies; shipping EPF and authored sources untouched.

Native timing of shipping EPFs is measured separately. These probes expose the
existing operation-local accessCounters and phase timings for the exact algorithm.
"""
import json
import hashlib
import re
import shutil
import subprocess
from generate_next import ROOT, write

base = 'bd09dcc37ab47b57b3363d0aadb966f7538d991a'
records = []
for version in ('baseline', 'current'):
    destination = ROOT / f'build/probe043-{version}'
    shutil.copytree(ROOT / 'src_next/epf', destination, dirs_exist_ok=True)
    relative = 'Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl'
    path = destination / relative
    original = (subprocess.check_output(['git', 'show', f'{base}:src_next/epf/{relative}'], cwd=ROOT).decode('utf-8-sig')
                if version == 'baseline' else path.read_text(encoding='utf-8-sig'))
    pattern = r'(?ms)^Функция ПроверитьПравилаПроекта\([^\n]*\n.*?^КонецФункции'
    block = re.search(pattern, original)[0]
    changed = block.replace('\n', '\n    Начало043 = ТекущаяУниверсальнаяДатаВМиллисекундах();\n'
                            '    Метрики043 = Новый Структура("indexReads,contractReads,deserializations,initialMs,integrityMs,rulesMs,indexReadMs,contractReadMs,fileCheckMs,parseMs", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);\n', 1)
    before = next(line for line in block.splitlines() if 'Тогда ПроверитьФрагментыСхемыПроекта(Документ)' in line)
    changed = changed.replace(before, '    Документ.Вставить("accessCounters", Метрики043);\n'
                              '    Метрики043.initialMs = ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало043;\n'
                              '    Целостность043 = ТекущаяУниверсальнаяДатаВМиллисекундах();\n' + before + '\n'
                              '    Метрики043.integrityMs = ТекущаяУниверсальнаяДатаВМиллисекундах() - Целостность043;\n'
                              '    Правила043 = ТекущаяУниверсальнаяДатаВМиллисекундах();')
    assert changed.count('Возврат Диагностика;') == 1
    changed = changed.replace('Возврат Диагностика;', 'Метрики043.rulesMs = ТекущаяУниверсальнаяДатаВМиллисекундах() - Правила043;\n    Возврат Диагностика;')
    source = 'Перем Метрики043;\n' + original.replace(block, changed)
    read_block = re.search(r'(?ms)^Функция ПрочитатьФрагментСхемыПроекта\([^\n]*\n.*?^КонецФункции', source)[0]
    read_changed = read_block.replace('\n', '\n    НачалоЧтения043 = ТекущаяУниверсальнаяДатаВМиллисекундах();\n', 1)
    read_changed = read_changed.replace('    Возврат ПрочитатьДокументПроекта(Поле(Документ, "root"), Поле(Документ, "directory") + "/" + Поле(Запись, "file"));',
        '    ПроверкаФайла043 = ТекущаяУниверсальнаяДатаВМиллисекундах() - НачалоЧтения043;\n'
        '    Результат043 = ПрочитатьДокументПроекта(Поле(Документ, "root"), Поле(Документ, "directory") + "/" + Поле(Запись, "file"));\n'
        '    Если ЕстьПоле(Документ, "accessCounters") Тогда\n'
        '        Всего043 = ТекущаяУниверсальнаяДатаВМиллисекундах() - НачалоЧтения043;\n'
        '        Ключ043 = ?(Лев(Поле(Запись, "file"), 6) = "index-", "indexReadMs", "contractReadMs");\n'
        '        Счетчики.Вставить(Ключ043, Поле(Счетчики, Ключ043) + Всего043);\n'
        '        Счетчики.Вставить("fileCheckMs", Поле(Счетчики, "fileCheckMs") + ПроверкаФайла043);\n'
        '        Счетчики.Вставить("parseMs", Поле(Счетчики, "parseMs") + Всего043 - ПроверкаФайла043);\n'
        '    КонецЕсли;\n'
        '    Возврат Результат043;')
    assert read_changed != read_block and 'Возврат ПрочитатьДокументПроекта' not in read_changed
    source = source.replace(read_block, read_changed)
    source += '\nФункция СтатистикаДиагностики043() Экспорт\n    Возврат Метрики043;\nКонецФункции\n'
    write(path, source)
    records.append(dict(version=version, changes='only local counters attachment and phase/read timers; exported getter', directory=str(destination),
                        originalModuleTextSha256=hashlib.sha256(original.encode('utf-8')).hexdigest(),
                        instrumentedModuleFileSha256=hashlib.sha256(path.read_bytes()).hexdigest()))
out = ROOT / 'evidence/feedback040'
out.mkdir(exist_ok=True)
write(out / 'probe-instrumentation.json', json.dumps(records, ensure_ascii=False, indent=2))
