"""Structural boundaries, paired with native regressions; no UI acceptance claims."""
import hashlib,json,re,sys
from pathlib import Path
R=Path(__file__).resolve().parents[1]
def read(p): return (R/p).read_text(encoding='utf-8-sig')
def blocks(p):
 return {m[1]:m[0] for m in re.finditer(r'(?ms)^(?:Функция|Процедура)\s+(\w+)\s*\([^\n]*\n.*?^Конец(?:Функции|Процедуры)',read(p))}
f=blocks('src_next/forms/Проект.bsl');b=blocks('src_next/modules/ФоноваяПодготовкаБСП.bsl');c=blocks('src_next/modules/КаналФоновойПодготовки.bsl')
worker=b['ВыполнитьФоновуюПодготовкуСостава'];start=b['НачатьФоновуюПодготовкуБСП']
checks={
 'binary_epf_without_registration':'Описание.Данные = ДанныеEPF' in start and 'ВнешняяОбработка.Арт_ПроектОбменаДанными.МодульОбъекта.ВыполнитьФоновуюПодготовкуСостава' in start,
 'forced_background_zero_wait':all(x in start for x in ('ЗапуститьВФоне = Истина','ЗапуститьНеВФоне = Ложь','ОжидатьЗавершение = 0')),
 'actual_background_before_heavy_init':worker.index('ПолучитьФоновоеЗадание()')<worker.index('НачатьПодготовкуПроекта(') and 'background.required' in worker,
 'one_full_worker_result_transfer':worker.count('ПоместитьВоВременноеХранилище(')==1,
 'snapshot_separate_from_full_state':'composition,diagnostics' in c['ЗаписатьСнимокФоновойПодготовки'] and 'УдалитьФайлы(ФайлСнимка.ПолноеИмя)' in c['ЗаписатьСнимокФоновойПодготовки'],
 'result_identity_checked':all(x in b['ПолучитьСостояниеФоновойПодготовкиБСП'] for x in ('Оболочка.runId','Оболочка.token','Оболочка.jobId')),
 'clock_is_client_only':'НаСервере(' not in f['ЧасыПодготовки'] and 'ТекущаяУниверсальнаяДатаВМиллисекундах' in f['ЧасыПодготовки'],
 'ready_owner_renewed':'АдресЗадания' in f['ПоддерживатьВладениеПодготовкой'] and 'АктивнаяФазаПодготовки' not in f['ПоддерживатьВладениеПодготовкой'],
 'late_form_mutations_guarded':all('ПроверитьВозможностьИзмененияПравилНаСервере();' in f[n] for n in ('ПрименитьРезультатМастераНаСервере','УдалитьПравилоНаСервере','ЗадатьИмяПравилаНаСервере','СброситьКонтекстНаСервере')),
 'background_poll_not_sync_core': 'ПродолжитьПодготовкуПроекта(' not in f['ПолучитьФоновуюПодготовкуНаСервере'],
 'renewal_and_expiry_serialized':'БлокировкаКанала = ОткрытьКаналФона' in c['ОчиститьЗавершенныеРесурсыПодготовки'] and 'expired.json' in c['ЗаменитьСлужебныйДокументФона'],
 'rules_save_shared_reserve':'ПроверитьРезервФоновойПодготовки(Корень)' in blocks('src_next/modules/РедакцииПроекта.bsl')['СохранитьПравилаПроекта'],
 'server_project_path_enabled':'project.environment' not in blocks('src_next/modules/ФайлыПроекта.bsl')['КореньКаталогаПроекта'],
}
new='\n'.join(read('src_next/modules/'+n+'.bsl') for n in ('ФоноваяПодготовкаБСП','КаналФоновойПодготовки','ИсполнениеПодготовки'))
checks['no_added_global_safety_disable']=not any(x in new for x in ('УстановитьОтключениеБезопасногоРежима','УстановитьПривилегированныйРежим','УстановитьБезопасныйРежим'))
checks['optional_bsp_fixed_dynamic_module']='Вычислить("ДлительныеОперации")' in new and 'ДлительныеОперации.' not in new
result=dict(passed=all(checks.values()),checks=checks,formsOpened=False,realBspRuntime='USER_ACCEPTANCE_PENDING',
 objectModuleSha256=hashlib.sha256((R/'src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl').read_bytes()).hexdigest())
out=R/'evidence/background046/background-source-gates.json';out.parent.mkdir(parents=True,exist_ok=True);out.write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False));assert result['passed']
