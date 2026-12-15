"""Prepend current front, retaining every byte of previous Markdown content after BOM."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
marker = '# Укрепление Next перед приёмкой — 15.12.2026'
front = '''Частичный результат утверждённого G0–G4: исправления A06/A14, измеримое A01, разделение корней A09, явные РН/РС A11. A05 BLOCKED ограничением подключений учебной платформы; P12 сохранён. Полнота G0–G4 не объявлена: непроверенные профили и пределы аудита перечислены в отчёте. Пользовательская приёмка 5.4 и 6/7.1/7.2 pending; стабильность, полный V1 и этапы 8/9 не объявлены.

Сохранены 002, сопоставление, постоянная карта, SCC, транзакции, журнал восстановления, полная замена и matchOnly. Новых возможностей 7.3–7.6/8/9 нет. Старые настройки не мигрируются. Ниже сохранена история предыдущих фронтов.
'''
links = '[Аудит A01–A15]({p}PRE-ACCEPTANCE-AUDIT.md) · [Изменения и проверки]({p}PRE-ACCEPTANCE-REFACTOR-REPORT.md) · [Ручная приёмка]({p}PRE-ACCEPTANCE-USER-CHECK.md) · [Границы 8/9]({p}PRE-ACCEPTANCE-ARCHITECTURE.md).'
for name in ('README.md','HANDOFF.md','AGENTS.md','docs/ROADMAP.md'):
    path = ROOT / name
    original = path.read_bytes()
    if marker.encode() in original:
        raise ValueError('Current front already present; do not duplicate')
    prefix = 'docs/' if '/' not in name else ''
    text = marker + '\n\n' + links.format(p=prefix) + '\n\n' + front
    text += '\nПоставка `releases/pre-acceptance-20261215-01`; точные SHA и результаты — release.json и машинная сводка. HEAD остаётся `638d8b88ac1231b3698aa90c6ccac995efa10896`; commit/push и удаления не выполнялись.\n'
    if name == 'AGENTS.md':
        text += '\nОконные тесты и старые оконные агрегаты запрещены. Только проверенные маршруты, собственные синтетические базы, точечное доверие фиксированным собственным EPF, последовательные запуски с конечными тайм-аутами. Двухсеансовый опыт A05 был отдельно разрешён владельцем, но заблокирован учебной платформой; это не общее разрешение параллельных запусков. P12 не обходить; аварийный Test=40 не запускать. Продуктовый core не зависит от тестовых корней; публичное чтение плана обязательно сохранять. Производные модули только через генератор. Историю и релизы не перезаписывать, чужие изменения не сбрасывать.\n'
    bom = b'\xef\xbb\xbf'
    body = original[len(bom):] if original.startswith(bom) else original
    path.write_bytes((bom if original.startswith(bom) else b'') + (text+'\n').encode() + body)
    print(name)
