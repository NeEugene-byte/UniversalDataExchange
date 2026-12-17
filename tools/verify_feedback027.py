"""Static source/route/structure gates; never instantiates a managed form."""
import hashlib
import json
import re
import subprocess
import xml.etree.ElementTree as ET
from generate_next import ROOT

BASE='daf6898e6449a416838beff112ac3935dbfb9d9b'
OUT=ROOT/'evidence/feedback027'
OUT.mkdir(exist_ok=True)
def read(p): return (ROOT/p).read_text(encoding='utf-8-sig')
pattern=r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)'
def stripped(s): return re.sub(r'"(?:[^"]|"")*"|//[^\n]*','',s)
forms={}
illegal=[]
missing={}
for path in (ROOT/'src_next/forms').glob('*.bsl'):
    text=path.read_text(encoding='utf-8-sig')
    functions={m[1]:m[0] for m in re.finditer(pattern,text)}
    forms[path.stem]=functions
    for m in re.finditer(pattern,text):
        directive=text[:m.start()].rstrip().splitlines()[-1]
        if directive=='&НаСервере' and re.search(r'\.\s*(ТекущиеДанные|ТекущаяСтрока|ВыделенныеСтроки)\b',stripped(m[0])):
            illegal.append(f'{path.name}:{m[1]}')
    xml=ROOT/f'src_next/epf/Арт_ПроектОбменаДанными/Forms/Арт_{"Форма" if path.stem=="Проект" else path.stem}/Ext/Form.xml'
    tree=ET.parse(xml)
    names={n.attrib['name'] for n in tree.iter() if 'name' in n.attrib}
    actions={n.text for n in tree.iter() if n.tag.endswith('}Action') or n.tag.endswith('}Event')}
    actions|=set(re.findall(r'УстановитьДействие\("\w+",\s*"(\w+)"\)',text))
    dynamic=set(re.findall(r'Элементы\.Добавить\("(\w+)"',text))
    missing[path.name]=sorted((set(re.findall(r'Элементы\.(\w+)',text))-names-dynamic)-{'Найти','Добавить','Удалить','Переместить'})
    assert not (actions-functions.keys()),(path,actions-functions.keys())
master=forms['МастерПравила']; dataset=forms['Набор']
checks={'baseline_head':subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT).decode().strip()==BASE,
        'no_server_current_table_properties':not illegal,
        'form_elements_exist':not any(missing.values())}

# Resolve authored calls transitively and reject server edges from hot client paths.
server_names=set()
for path in (ROOT/'src_next/forms').glob('*.bsl'):
    text=path.read_text(encoding='utf-8-sig')
    server_names|={m[1] for m in re.finditer(pattern,text) if text[:m.start()].rstrip().splitlines()[-1]=='&НаСервере'}
hot={'МастерПравила':['ПоляПриАктивизацииСтроки','ВыполнитьМассовоеДействие']+[n for n in master if n.startswith(('ВыгружатьУстановить','ВыгружатьСнять','ЗаписыватьУстановить','ЗаписыватьСнять'))],
     'Набор':['КонтекстНабораПриИзменении','ЗапросПриИзменении','ИсточникТЧПриИзменении']}
edges={}
for form,roots in hot.items():
    blocks=forms[form]; visited=set(); pending=list(roots); forbidden=[]
    while pending:
        name=pending.pop()
        if name in visited: continue
        visited.add(name)
        calls=set(re.findall(r'(\w+)\s*\(',stripped(blocks[name]))) - {name}
        forbidden+=sorted(calls & server_names)
        pending.extend(calls & blocks.keys() - visited)
    checks['zero_server_edges_'+form]=not forbidden
    edges[form]=dict(roots=roots,reachable=sorted(visited),serverEdges=forbidden)
checks['uuid_not_form_property']=not re.search(r'\bUUID\s*=',master.get('Сгенерировать','')+read('src_next/forms/Параметр.bsl'))
checks['lazy_master_open']='ЗагрузитьПоляВыбранногоНабора();' not in master['ЗагрузитьЧерновикВФорму'] and 'ДопустимыеЦелиДочернихНаборов' not in master['ЗагрузитьЧерновикВФорму']
checks['lazy_unloaded_not_applied']='И ПоляЗагружены Тогда' in master['ПрименитьТекущийШагНаСервере'] and 'И ОтборыЗагружены Тогда' in master['ПрименитьТекущийШагНаСервере']
checks['one_new_dataset_targets']=dataset['ПриСозданииНаСервере'].count('ДопустимыеЦелиДочернихНаборов(')==1
checks['header_no_register_scan']='СписокОбъектовСхемыПроекта' not in dataset['ПриСозданииНаСервере']
checks['effective_name_all_preview_paths']=all('ЭффективноеИмяНаСервере()' in dataset[name] for name in ['ПредпросмотрНаСервере','АвтопривязкаНаСервере','РезультатНаСервере','ПодписьНаСервере'])
checks['recorders_use_reverse_index']='РегистрыДокументаСхемы' in read('src_next/modules/КонтекстНаборовРедактора.bsl')
checks['no_selection_contract_reads']='КонтрактОбъектаПроекта' not in forms.get('ВыборОбъекта',{}).get('ПриСозданииНаСервере','') and 'КонтрактОбъектаПроекта(Документ, Имя)' not in read('src_next/modules/МастерПравила.bsl').split('Функция КонтрактОбъектаПроекта')[0]
checks['full_gate_preserved']='ПроверитьФрагментыСхемыПроекта(Документ)' in read('src_next/modules/ПодготовкаПроекта.bsl')
checks['P12_numeric_resource_guard']='load.set.resource.type' in read('src_next/modules/ЗагрузкаNext.bsl')
checks['no_private_cache_in_rules_schema']=not any(n in read('src_next/schemas/rules.schema.json') for n in ['МожноЗаписывать','compactIndex','sessionIndex'])
manifest=json.loads(read('src_next/core-manifest.json'))
checks['generated_manifest_current']=all(hashlib.sha256((ROOT/r['path']).read_bytes()).hexdigest()==r['sha256'] for r in manifest['modules'])
protected=[]
for row in subprocess.check_output(['git','ls-tree','-r','-z',BASE,'--','src','schemas','releases'],cwd=ROOT).split(b'\0'):
    if not row: continue
    info,name=row.split(b'\t',1); name=name.decode(); data=(ROOT/name).read_bytes()
    if hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()!=info.split()[2].decode(): protected.append(name)
checks['history_unchanged']=not protected
result=dict(passed=all(checks.values()),checks=checks,illegalServerProperties=illegal,missingElements=missing,hotRoutes=edges,protectedDifferences=protected,ui='NOT RUN')
(OUT/'static.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(dict(passed=result['passed'],checks=checks),ensure_ascii=False))
assert result['passed']
