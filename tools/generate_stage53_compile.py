"""Compile authored EPF forms as a native processor in a fresh lab, never open them."""
import json
import shutil
import sys
from pathlib import Path
from generate_stage52_lab import generate
from generate_next import NAME, ROOT, document, uid, write

destination = Path(sys.argv[1]).resolve()
generate(destination)
path = destination / 'Configuration.xml'
write(path, path.read_text(encoding='utf-8-sig').replace(
    '<ChildObjects>', f'<ChildObjects><DataProcessor>{NAME}</DataProcessor>', 1))
source = ROOT / 'src_next/epf' / NAME
target = destination / 'DataProcessors' / NAME
shutil.copytree(source, target)
for path in target.rglob('Form.xml'):
    write(path, path.read_text(encoding='utf-8-sig').replace(
        f'cfg:ExternalDataProcessorObject.{NAME}', f'cfg:DataProcessorObject.{NAME}'))
forms = [p.stem for p in (source / 'Forms').glob('*.xml')]
write(destination / 'DataProcessors' / f'{NAME}.xml', document(
    f'<DataProcessor uuid="{uid("stage53-compile-processor")}"><InternalInfo>'
    + ''.join(f'<xr:GeneratedType name="DataProcessor{kind}.{NAME}" category="{kind}"><xr:TypeId>{uid("stage53-compile-"+kind+"-type")}</xr:TypeId><xr:ValueId>{uid("stage53-compile-"+kind+"-value")}</xr:ValueId></xr:GeneratedType>' for kind in ('Object', 'Manager'))
    + f'</InternalInfo><Properties><Name>{NAME}</Name>'
    f'<DefaultForm>DataProcessor.{NAME}.Form.Арт_Форма</DefaultForm></Properties>'
    '<ChildObjects>' + ''.join(f'<Form>{name}</Form>' for name in forms) + '</ChildObjects></DataProcessor>'))
(destination / 'compile-adaptation.json').write_text(json.dumps({
    'purpose': 'Syntax compilation only; no forms instantiated or opened',
    'source': str(source), 'forms': forms,
    'changes': ['ExternalDataProcessor metadata wrapper -> DataProcessor',
                'Main form attribute ExternalDataProcessorObject -> DataProcessorObject'],
    'bslModulesChanged': False}, ensure_ascii=False, indent=2), encoding='utf-8')
