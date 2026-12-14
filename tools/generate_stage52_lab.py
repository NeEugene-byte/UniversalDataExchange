"""Create a fresh synthetic 8.3.27 configuration; never change stage4 sources."""
import copy
import shutil
import sys
import uuid
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MD = 'http://v8.1c.ru/8.3/MDClasses'
def tag(name):
    return '{' + MD + '}' + name

def generate(destination):
    if destination.exists():
        raise ValueError('The laboratory configuration destination must be new')
    shutil.copytree(ROOT / 'experiments/config-stage4', destination)
    path = destination / 'Documents/Арт_Регистратор.xml'
    root = ET.parse(path)
    document = root.getroot().find(tag('Document'))
    children = document.find(tag('ChildObjects'))
    original = children.find(tag('TabularSection'))
    additional = copy.deepcopy(original)
    for node in additional.iter():
        for key in ('uuid',):
            if key in node.attrib:
                node.attrib[key] = str(uuid.uuid5(uuid.NAMESPACE_URL, 'ude-stage52/' + node.attrib[key]))
        if node.text:
            node.text = node.text.replace('Арт_СтрокиЭтап5', 'Арт_ВторыеСтрокиЭтап52')
            try:
                uuid.UUID(node.text)
            except ValueError:
                pass
            else:
                node.text = str(uuid.uuid5(uuid.NAMESPACE_URL, 'ude-stage52/' + node.text))
        for key, value in list(node.attrib.items()):
            node.attrib[key] = value.replace('Арт_СтрокиЭтап5', 'Арт_ВторыеСтрокиЭтап52')
    # Keep the original root namespace declarations: cfg/xs are also used in
    # text and xsi:type values and would otherwise be discarded by ElementTree.
    text = path.read_text(encoding='utf-8-sig')
    closing = '</ChildObjects></Document>'
    offset = text.rindex(closing)
    text = text[:offset] + ET.tostring(additional, encoding='unicode') + text[offset:]
    path.write_text(text, encoding='utf-8-sig')
    print(destination)

if __name__ == '__main__':
    generate(Path(sys.argv[1]).resolve())
