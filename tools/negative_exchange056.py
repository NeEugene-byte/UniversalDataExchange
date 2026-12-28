"""Well-hashed own negative RB packets; no production files or weakened verification."""
import copy,hashlib,json,sys,time,zipfile,xml.etree.ElementTree as ET
from generate_next import ROOT
out=ROOT/f'evidence/exchange056-{sys.argv[1]}'; dest=out/f'negative056-{time.time_ns()}'; dest.mkdir(exist_ok=False)
source=json.loads((out/'package.json').read_text(encoding='utf-8-sig'))['path']; results=[]
for mode in ['mode','duplicate-kind','missing-account']:
    with zipfile.ZipFile(source) as z: content={n:z.read(n) for n in z.namelist()}
    data_name=next(n for n,b in content.items() if n.startswith('Data/') and ET.fromstring(b).find('RegisterSets/RegisterSet/Rows/Row/Analytics/Debit') is not None)
    data=ET.fromstring(content[data_name]); row=data.find('RegisterSets/RegisterSet/Rows/Row'); a=row.find('Analytics')
    if mode=='mode':
        a.set('mode','single'); single=ET.Element('Single')
        for p in list(a.find('Debit')): single.append(copy.deepcopy(p))
        for p in list(a): a.remove(p)
        a.append(single)
    elif mode=='duplicate-kind': a.find('Debit').append(copy.deepcopy(list(a.find('Debit'))[0]))
    else: row.find('Fields').remove(row.find("Fields/Field[@name='СчетДт']"))
    content[data_name]=ET.tostring(data,encoding='utf-8',xml_declaration=True)
    manifest=ET.fromstring(content['Manifest.xml'])
    for e in manifest.findall('Files/File'):
        b=content[e.attrib['name']]; e.set('size',str(len(b))); e.set('sha256',hashlib.sha256(b).hexdigest())
    content['Manifest.xml']=ET.tostring(manifest,encoding='utf-8',xml_declaration=True)
    path=dest/f'{mode}.exchange.zip'
    with zipfile.ZipFile(path,'x',zipfile.ZIP_DEFLATED) as z:
        for n,b in content.items():z.writestr(n,b)
    results.append(dict(name=mode,path=path.as_posix()))
(out/'negative056.json').write_text(json.dumps(results,ensure_ascii=False,indent=2),encoding='utf-8')
