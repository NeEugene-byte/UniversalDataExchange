"""Read-only platform probe for stage 5.2, independent of production core."""
from generate_next import ROOT, Form, document, uid, write

name = 'Арт_ОпытЭтап52'
dest = ROOT / 'build/stage52-probe-src'
template = (ROOT / 'src_next/epf/Арт_ПроектОбменаДанными.xml').read_text(encoding='utf-8-sig')
start, end = template.index('<ChildObjects>'), template.index('</ChildObjects>') + len('</ChildObjects>')
template = template[:start] + '<ChildObjects><Form>Арт_Форма</Form></ChildObjects>' + template[end:]
write(dest / (name + '.xml'), template.replace('Арт_ПроектОбменаДанными', name))
write(dest / name / 'Ext/ObjectModule.bsl', '')
write(dest / name / 'Forms/Арт_Форма.xml', document(f'<Form uuid="{uid(name)}"><Properties><Name>Арт_Форма</Name><FormType>Managed</FormType></Properties></Form>'))
write(dest / name / 'Forms/Арт_Форма/Ext/Form.xml', Form().xml(name, '', 'OnOpen', 'ПриОткрытии'))
write(dest / name / 'Forms/Арт_Форма/Ext/Form/Module.bsl', (ROOT / 'experiments/stage52-probe/Module.bsl').read_text(encoding='utf-8-sig'))
