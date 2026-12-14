"""Standalone read-only platform experiment, no UDE core dependencies."""
from generate_next import ROOT, Form, document, uid, write

name = 'Арт_ОпытUUIDNext'
dest = ROOT / 'build/uuid-next-src'
# Use the proven metadata envelope; only the object and default form names differ.
template = (ROOT / 'src_next/epf/Арт_ПроектОбменаДанными.xml').read_text(encoding='utf-8-sig')
start = template.index('<ChildObjects>')
end = template.index('</ChildObjects>') + len('</ChildObjects>')
template = template[:start] + '<ChildObjects><Form>Арт_Форма</Form></ChildObjects>' + template[end:]
write(dest / (name + '.xml'), template.replace('Арт_ПроектОбменаДанными', name))
write(dest / name / 'Ext/ObjectModule.bsl', '')
write(dest / name / 'Forms/Арт_Форма.xml', document(f'<Form uuid="{uid(name)}"><Properties><Name>Арт_Форма</Name><FormType>Managed</FormType></Properties></Form>'))
write(dest / name / 'Forms/Арт_Форма/Ext/Form.xml', Form().xml(name, '', 'OnOpen', 'ПриОткрытии'))
write(dest / name / 'Forms/Арт_Форма/Ext/Form/Module.bsl', (ROOT / 'experiments/uuid-next/Module.bsl').read_text(encoding='utf-8-sig'))
