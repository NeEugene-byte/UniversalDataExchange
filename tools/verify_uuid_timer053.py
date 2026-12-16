"""053 source boundaries, deterministic generation and final evidence identities."""
import hashlib, json, re, subprocess, sys
from pathlib import Path
from zipfile import ZipFile
from generate_next import ROOT, NAME

sha=lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p: (ROOT/p).read_text(encoding='utf-8-sig')
out=ROOT/'evidence/uuid-timer053-final'
out.mkdir(exist_ok=True)
before=json.loads(read('evidence/uuid-timer053-baseline/sha256.json'))
protected=['src_next/core/ПланЗаписиСправочников.bsl','src_next/modules/ЗагрузкаNext.bsl',
 'src_next/core/ЗаписьСправочников.bsl']
protected=[p for p in protected if p in before]
checks={p:sha(ROOT/p)==before[p] for p in protected}
form=read('src_next/forms/Проект.bsl')
checks['timer_no_string_number_conversion']='Число(НачалоЧасовПодготовки)' not in form and 'ПустаяСтрока(НачалоЧасовПодготовки)' not in form
assignments=re.findall(r'НачалоЧасовПодготовки\s*=\s*([^;]+);',form)
checks['all_timer_assignments_numeric']=all(x.startswith(('ТекущаяУниверсальнаяДатаВМиллисекундах()', '0')) for x in assignments)
checks['timer_stops_before_terminal_update']=form.index('Если Не АктивнаяФазаПодготовки(ФазаПодготовки) Тогда Возврат;',form.index('Процедура ЧасыПодготовки')) < form.index('ВремяПодготовки =',form.index('Процедура ЧасыПодготовки'))
xml=read(f'src_next/epf/{NAME}/Forms/Арт_Форма/Ext/Form.xml')
attr=re.search(r'<Attribute name="НачалоЧасовПодготовки".*?</Attribute>',xml)[0]
checks['timer_decimal_20_0']='xs:decimal' in attr and '<v8:Digits>20</v8:Digits>' in attr and '<v8:FractionDigits>0</v8:FractionDigits>' in attr
checks['generated_form_is_authored']=read(f'src_next/epf/{NAME}/Forms/Арт_Форма/Ext/Form/Module.bsl')==form
for name in ['ПодготовкаПроекта','ФоноваяПодготовкаБСП','КаналФоновойПодготовки']:
 checks['utc_job_dates_'+name]='ТекущаяДата()' not in read(f'src_next/modules/{name}.bsl')
for name in ['ПакетноеСопоставление','СопоставлениеСправочника']:
 text=read(f'src_next/core/{name}.bsl')
 checks['explicit_uuid_evidence_'+name]='uuidChecked' in text and '"matchKeys").Количество() = 0' in text
manifest=json.loads(read('src_next/dependency-manifest.json'))
checks['live_batch_route']='выполнитьпакетноесопоставление' in manifest['included']
checks['historical_catalog_route_excluded']=all(n in manifest['excluded'] for n in ['выполнитьсопоставлениесправочника','применитьначальноесопоставление','сопоставитьпоключам'])
with ZipFile(ROOT/'evidence/uuid-timer053-baseline/workspace-before.zip') as archive:
 old_core=archive.read(f'src_next/epf/{NAME}/Ext/ObjectModule.bsl').decode('utf-8-sig').replace('\r\n','\n')
current=read(f'src_next/epf/{NAME}/Ext/ObjectModule.bsl')
pattern=r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)'
old_blocks={m[1]:m[0] for m in re.finditer(pattern,old_core)}
new_blocks={m[1]:m[0] for m in re.finditer(pattern,current)}
# Relevant existing guards are byte-identical functions, not inferred from PASS history.
guard_words=['Актуаль','Коллиз','Предопредел','КомпонентыПлана','ЗаписатьОбъектИНаборы','ВыполнитьПланЗагрузки','РазрешитьЗначениеПакета','СнимокОбъектаЗагрузки']
guards={k:old_blocks[k]==new_blocks.get(k) for k in old_blocks if any(w in k for w in guard_words)}
checks['existing_guards_unchanged']=all(guards.values()) and len(guards)>0
generated=[p for p in (ROOT/'src_next/epf').rglob('*') if p.is_file()]+[ROOT/'src_next/core-manifest.json',ROOT/'src_next/dependency-manifest.json']
fingerprints={p.relative_to(ROOT).as_posix():sha(p) for p in generated}
subprocess.run([sys.executable,str(ROOT/'tools/generate_next.py')],check=True)
checks['deterministic_generation']=all(sha(ROOT/p)==v for p,v in fingerprints.items())
product=ROOT/f'build/next/{NAME}.epf'
identity=json.loads(read('evidence/uuid-timer053-transfer-final02/identity.json'))
checks['transfer_matches_final_epf']=identity['productSha256']==sha(product)
checks['transfer_source_pass']='END|PASS|transfer053-source' in read('evidence/uuid-timer053-transfer-final02/runtime-source.txt')
checks['transfer_target_pass']='END|PASS|transfer053-target' in read('evidence/uuid-timer053-transfer-final02/runtime-target.txt')
schemas=[json.loads(p.read_text(encoding='utf-8-sig'))['data'] for p in (ROOT/'evidence/uuid-timer053-transfer-final02/project/Metadata').rglob('schema-*.json')]
checks['transfer_uses_segmented3_integrity']=bool(schemas) and all(s.get('storageFormat')=='segmented-3' and s.get('integrity') for s in schemas)
native=json.loads(read('evidence/uuid-timer053-final-final02/identity.json'))
checks['native_matches_final_core']=native[1]['coreSha256']==hashlib.sha256(current.encode('utf-8')).hexdigest()
result=dict(passed=all(checks.values()),checks=checks,unchangedGuards=guards,productSha256=sha(product),coreSha256=sha(ROOT/f'src_next/epf/{NAME}/Ext/ObjectModule.bsl'),timerAssignments=assignments,formsOpened=False,realBSP='NOT RUN',realZUP='NOT RUN')
(out/'static.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False,indent=2))
assert result['passed']
