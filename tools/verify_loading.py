"""Independent facts, ZIPs, persistent mappings and journal verification."""
import hashlib
import json
import sys
from pathlib import Path
from verify_feedback_evidence import verify_package, validate, SCHEMA, require

ROOT = Path(__file__).resolve().parents[1]


def read(path):
    absolute = str(path.resolve())
    if len(absolute) >= 240 and absolute[1:3] == ':\\':
        path = Path('\\\\?\\' + absolute)
    return json.loads(path.read_text(encoding='utf-8-sig'))


def canonical(value):
    if isinstance(value, dict):
        return 'O' + ''.join(canonical(k)+canonical(value[k]) for k in sorted(value, key=lambda x:x.encode('utf-8'))) + 'E'
    if isinstance(value, list):
        return 'A'+''.join(canonical(x) for x in value)+'E'
    text = json.dumps(value,ensure_ascii=False,separators=(',',':'))
    return str(len(text))+':'+text


def check_facts(facts, version):
    expected={'Справочник.Арт_ОрганизацииЭтап4':1, 'Справочник.Арт_ЛицаЭтап4':3,
              'Справочник.Арт_СотрудникиЭтап4':1, 'Документ.Арт_Регистратор':2,
              'РегистрСведений.Арт_Значения':4, 'РегистрНакопления.Арт_Движения':2 if version<3 else 0, 'Константа.Арт_ТекстЭтап4':1}
    require({k:len(v) for k,v in facts.items()}==expected, 'actual database object counts')
    require(facts['Константа.Арт_ТекстЭтап4'][0]['Значение']['value']==(f'Текст{version}' if version<3 else ''),'constant write or clear')
    organization=facts['Справочник.Арт_ОрганизацииЭтап4'][0]
    require(organization['Наименование']['value']=='Приёмник54','source organization overwrote target')
    employee=facts['Справочник.Арт_СотрудникиЭтап4'][0]
    require(employee['Организация']['uuid']==organization['Ссылка']['uuid'],'employee organization assignment')
    persons={x['Наименование']['value']:x for x in facts['Справочник.Арт_ЛицаЭтап4']}
    require(employee['ФизическоеЛицо']['uuid']==persons['Существующее54']['Ссылка']['uuid'],'business key match of existing person')
    require(persons['Новое54']['Связь']['uuid']==persons['Цикл54']['Ссылка']['uuid'] and persons['Цикл54']['Связь']['uuid']==persons['Новое54']['Ссылка']['uuid'],'created SCC reference cycle')
    records={(x['Период']['value'],x['Ключ']['value']):x['Значение']['value'] for x in facts['РегистрСведений.Арт_Значения']}
    require(records=={('2024-01-01T00:00:00','Документ1'):'888',('2025-01-01T00:00:00','Документ1'):str(version*10+1),('2025-01-01T00:00:00','Документ2'):'12',('2025-01-01T00:00:00','ДругойДокумент'):'999'},'independent key/period preservation')
    documents=sorted(facts['Документ.Арт_Регистратор'],key=lambda x:x['Номер']['value'])
    require(documents[0]['tableParts']['Арт_ВторыеСтрокиЭтап52']==['Не трогать'],'excluded table part changed')
    require(documents[0]['tableParts']['Арт_СтрокиЭтап5']==([f'Версия{version}'] if version<3 else []),'replacement/empty table part')
    require(documents[1]['tableParts']['Арт_СтрокиЭтап5']==(['НовыйДок'] if version<3 else []),'created document table part')
    for row in facts['РегистрНакопления.Арт_Движения']:
        require(row['Значение']['value']==str(version*10),'movements appended instead of replaced')
        require(row['Начисление']['type']=='ПланВидовРасчета.Арт_Начисления54','calculation reference lost')
    return expected


def verify(case):
    protocols={mode:(case/f'runtime-{mode}.txt').read_text(encoding='utf-8-sig') for mode in ('source1','target1','source2','target2','source3','target3','checks','modes')}
    require(all(f'END|PASS|{mode}' in text and 'FAIL' not in text for mode,text in protocols.items()),'final paired run did not pass')
    packages={}
    facts={}
    for version in (1,2,3):
        packet=Path(read(case/f'package{version}.json')['path']); packages[str(packet.relative_to(ROOT))]=verify_package(packet)
        paths=list(case.glob(f'target-facts-{version}-*.json')); require(len(paths)==1,'ambiguous or missing final facts')
        facts[str(version)]=check_facts(read(paths[0]),version)
    check_facts(read(case/'checks-facts.json'),3)
    mode_packages=read(case/'mode-packages.json'); mode_facts=read(case/'mode-facts.json')
    require(set(mode_packages)=={x['mode'] for x in mode_facts}=={'matchOnly','createOnly','updateOnly','fillEmpty','skip','createOrUpdate'},'mode evidence')
    for path in mode_packages.values():
        packet=Path(path); packages[str(packet.relative_to(ROOT))]=verify_package(packet)
    predefined=read(case/'predefined-platform.json')
    require(predefined['source']['uuid']==predefined['target']['uuid'] and predefined['predefined'] is False,'ordinary item UUID experiment')
    fixture=read(case/'fixture.json'); store=case/'project/Loading'/f'{fixture["source"]}-{fixture["target"]}'
    maps=sorted((read(p) for p in store.glob('map-*.json')),key=lambda x:x['revision'])
    require(maps and [m['revision'] for m in maps]==list(range(1,len(maps)+1)),'mapping generation gaps')
    targets={}
    for mapping in maps:
        validate(mapping,SCHEMA['$defs']['mappings'])
        require(mapping['sourceParticipantId']==fixture['source'] and mapping['targetParticipantId']==fixture['target'],'mapping direction')
        destination_keys=set()
        for entry in mapping['entries']:
            source=entry['source']; target=entry['target']
            require(source['destinationType']==target['type'],'mapping destination')
            key=(source['type'],source['uuid'],source['destinationType'])
            require(key not in targets or targets[key]==target,'persistent target silently changed')
            targets[key]=target
            physical=(target['type'],target['uuid']); require(physical not in destination_keys,'implicit merge')
            destination_keys.add(physical)
    require(len(targets)==8,'expected mappings for 8 source references including calculation type')
    receipts={}
    for path in store.glob('*.json'):
        if path.name.startswith(('map-','mapping-export-')):
            continue
        envelope=read(path)
        require(envelope['formatVersion']==1,'journal envelope')
        digest=hashlib.sha256(canonical(envelope['data']).encode('utf-8')).hexdigest()
        require(digest==envelope['hash'],'journal SHA256: '+path.name)
        receipts[path.name]=digest
    require(any(n.startswith('rollback-') for n in receipts) and any(n.startswith('prepared-') for n in receipts),'failure/recovery receipts missing')
    require(len(list((case/'negative').glob('*.exchange.zip')))==6,'negative ZIP inventory')
    protected=read(ROOT/'evidence/loading-baseline-20261215-01/sha256.json')
    history={name:hashlib.sha256((ROOT/name).read_bytes()).hexdigest()==digest for name,digest in protected.items() if name.startswith(('src/','schemas/','releases/'))}
    require(all(history.values()),'historical source or delivery changed')
    result=dict(passed=True,scope='own synthetic paired databases; actual product EPF; user acceptance pending', protocols=list(protocols),packages=packages,
                facts=facts,persistentReferences=len(targets),mappingGenerations=len(maps),journalSha256=receipts,protectedFiles=len(history),
                negatives=['preview no write','confirmation','tampered plan','rollback','retry','after-commit recovery','reopened plan','6 malformed ZIPs','wrong direction','stale plan','ambiguous key'])
    (case/'independent-verification.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(dict(passed=True,packages=len(packages),persistentReferences=8,mappingGenerations=len(maps),journalFiles=len(receipts),protected=len(history))))


if __name__ == '__main__':
    verify(Path(sys.argv[1]).resolve())
