Перем ПоследнийОтчетЗагрузки;
Перем АктивныеЗамерыПодготовки;
Перем КэшСхемыКонтрактов;
Перем КэшМетаданныхРедактора;
Перем КэшПравилРедактора;
Функция ВстроеннаяСхемаКонтрактов()
Если КэшСхемыКонтрактов = Неопределено Тогда
КэшСхемыКонтрактов = ЗначениеИзJSON("{""$schema"":""https://json-schema.org/draft/2020-12/schema"",""$id"":""urn:ude-next:contracts:v2"",""$defs"":{""typeName"":{""type"":""string"",""minLength"":1,""maxLength"":250,""pattern"":""^(String|Number|Boolean|Date|Undefined|Null|UUID|Binary|Type|TypeDescription|SystemEnum\\.(ВидДвиженияНакопления|ВидСчета|ВидДвиженияБухгалтерии)|Справочник\\.[^.]+|Документ\\.[^.]+|ПланВидовХарактеристик\\.[^.]+|ПланВидовРасчета\\.[^.]+|ПланСчетов\\.[^.]+|Перечисление\\.[^.]+)$""},""typeDescription"":{""type"":""object"",""properties"":{""types"":{""type"":""array"",""items"":{""$ref"":""#/$defs/typeName""}},""number"":{""type"":""object"",""properties"":{""digits"":{""type"":""integer"",""minimum"":0,""maximum"":38},""scale"":{""type"":""integer"",""minimum"":0,""maximum"":38},""sign"":{""type"":""string"",""enum"":[""any"",""nonnegative""]}},""required"":[""digits"",""scale"",""sign""],""additionalProperties"":false},""string"":{""type"":""object"",""properties"":{""length"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""lengthKind"":{""type"":""string"",""enum"":[""variable"",""fixed""]}},""required"":[""length"",""lengthKind""],""additionalProperties"":false},""date"":{""type"":""object"",""properties"":{""part"":{""type"":""string"",""enum"":[""dateTime"",""date"",""time""]}},""required"":[""part""],""additionalProperties"":false},""binary"":{""type"":""object"",""properties"":{""length"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""lengthKind"":{""type"":""string"",""enum"":[""variable"",""fixed""]}},""required"":[""length"",""lengthKind""],""additionalProperties"":false}},""required"":[""types"",""number"",""string"",""date"",""binary""],""additionalProperties"":false},""referenceIdentity"":{""oneOf"":[{""type"":""object"",""properties"":{""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""uuid"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""predefinedName"":{""type"":""string"",""minLength"":1,""maxLength"":250},""destinationType"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""type"",""uuid""],""additionalProperties"":false}]},""value"":{""oneOf"":[{""type"":""object"",""properties"":{""kind"":{""const"":""Undefined""}},""required"":[""kind""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Null""}},""required"":[""kind""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""String""},""value"":{""type"":""string"",""maxLength"":1000000}},""required"":[""kind"",""value""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Boolean""},""value"":{""type"":""boolean""}},""required"":[""kind"",""value""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Number""},""value"":{""type"":""string"",""pattern"":""^-?(0|[1-9][0-9]*)(\\.[0-9]+)?$"",""maxLength"":1000000}},""required"":[""kind"",""value""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Date""},""value"":{""type"":""string"",""pattern"":""^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}$""}},""required"":[""kind"",""value""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""UUID""},""value"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""}},""required"":[""kind"",""value""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""SystemEnum""},""type"":{""const"":""SystemEnum.ВидДвиженияНакопления""},""name"":{""type"":""string"",""enum"":[""receipt"",""expense""]}},""required"":[""kind"",""type"",""name""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""EmptyRef""},""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""destinationType"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""kind"",""type""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Ref""},""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""uuid"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""predefinedName"":{""type"":""string"",""minLength"":1,""maxLength"":250},""destinationType"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""kind"",""type"",""uuid""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Enum""},""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""name"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""kind"",""type"",""name""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Type""},""name"":{""$ref"":""#/$defs/typeName""}},""required"":[""kind"",""name""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""TypeDescription""},""description"":{""$ref"":""#/$defs/typeDescription""}},""required"":[""kind"",""description""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Binary""},""value"":{""type"":""string"",""pattern"":""^([A-Za-z0-9+/]{4})*([A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$"",""maxLength"":1400000}},""required"":[""kind"",""value""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""SystemEnum""},""type"":{""const"":""SystemEnum.ВидДвиженияБухгалтерии""},""name"":{""enum"":[""debit"",""credit""]}},""required"":[""kind"",""type"",""name""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""SystemEnum""},""type"":{""const"":""SystemEnum.ВидСчета""},""name"":{""enum"":[""active"",""passive"",""activePassive""]}},""required"":[""kind"",""type"",""name""],""additionalProperties"":false}]},""profile"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""participantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""name"":{""type"":""string"",""minLength"":1,""maxLength"":150}},""required"":[""formatVersion"",""participantId"",""name""],""additionalProperties"":false},""fieldRule"":{""type"":""object"",""properties"":{""source"":{""type"":""string"",""minLength"":1,""maxLength"":250},""target"":{""type"":""string"",""minLength"":1,""maxLength"":250},""export"":{""type"":""boolean""},""search"":{""type"":""boolean""},""write"":{""type"":""boolean""},""emptyPolicy"":{""type"":""string"",""enum"":[""keep"",""clear""]},""referenceRuleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""}},""required"":[""source"",""target"",""export"",""write""],""additionalProperties"":false},""binding"":{""oneOf"":[{""type"":""object"",""properties"":{""commonName"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""commonName""],""additionalProperties"":false},{""type"":""object"",""properties"":{""literal"":{""$ref"":""#/$defs/value""},""type"":{""$ref"":""#/$defs/parameterType""}},""required"":[""literal""],""additionalProperties"":false},{""type"":""object"",""properties"":{""literals"":{""type"":""array"",""items"":{""$ref"":""#/$defs/value""}},""type"":{""$ref"":""#/$defs/parameterType""}},""required"":[""literals""],""additionalProperties"":false}]},""filter"":{""type"":""object"",""properties"":{""field"":{""type"":""string"",""minLength"":1,""maxLength"":250},""operator"":{""type"":""string"",""enum"":[""equal"",""notEqual"",""in"",""greater"",""less"",""greaterOrEqual"",""lessOrEqual""]},""values"":{""type"":""array"",""items"":{""$ref"":""#/$defs/value""},""minItems"":0},""commonName"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""field"",""operator""],""additionalProperties"":false},""dataset"":{""oneOf"":[{""type"":""object"",""properties"":{""role"":{""const"":""header""},""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""provider"":{""type"":""string"",""enum"":[""auto"",""query""]},""queryText"":{""type"":""string"",""maxLength"":1000000},""parameterBindings"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/binding""}},""resultIndex"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""columnMappings"":{""type"":""object"",""additionalProperties"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""ownerKeyColumns"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""orderColumn"":{""type"":""string"",""minLength"":1,""maxLength"":250},""completeness"":{""type"":""string"",""enum"":[""complete"",""absent"",""requiresConfirmation""]},""filters"":{""type"":""array"",""items"":{""$ref"":""#/$defs/filter""}},""objectType"":{""type"":""string"",""minLength"":1,""maxLength"":250},""confirmedComplete"":{""type"":""boolean""},""referenceMappings"":{""type"":""object"",""additionalProperties"":{""type"":""object"",""properties"":{""ruleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""column"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""ruleId"",""column""],""additionalProperties"":false}},""sourceName"":{""type"":""string"",""minLength"":1,""maxLength"":250},""fields"":{""type"":""array"",""items"":{""$ref"":""#/$defs/fieldRule""},""maxItems"":10000},""resultDescription"":{""type"":""object"",""properties"":{""signature"":{""type"":""string"",""pattern"":""^[a-f0-9]{64}$""},""columns"":{""type"":""array"",""maxItems"":10000,""items"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""type"":{""$ref"":""#/$defs/typeDescription""}},""required"":[""name"",""type""],""additionalProperties"":false}}},""required"":[""signature"",""columns""],""additionalProperties"":false}},""required"":[""role"",""name"",""provider"",""completeness""],""additionalProperties"":false},{""type"":""object"",""properties"":{""role"":{""type"":""string"",""enum"":[""tablePart"",""registerSet"",""independentRegister"",""constant""]},""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""provider"":{""type"":""string"",""enum"":[""auto"",""query""]},""queryText"":{""type"":""string"",""maxLength"":1000000},""parameterBindings"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/binding""}},""resultIndex"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""columnMappings"":{""type"":""object"",""additionalProperties"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""identityColumns"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""ownerKeyColumns"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""orderColumn"":{""type"":""string"",""minLength"":1,""maxLength"":250},""completeness"":{""type"":""string"",""enum"":[""complete"",""absent"",""requiresConfirmation""]},""filters"":{""type"":""array"",""items"":{""$ref"":""#/$defs/filter""}},""objectType"":{""type"":""string"",""minLength"":1,""maxLength"":250},""confirmedComplete"":{""type"":""boolean""},""referenceMappings"":{""type"":""object"",""additionalProperties"":{""type"":""object"",""properties"":{""ruleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""column"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""ruleId"",""column""],""additionalProperties"":false}},""sourceName"":{""type"":""string"",""minLength"":1,""maxLength"":250},""fields"":{""type"":""array"",""items"":{""$ref"":""#/$defs/fieldRule""},""maxItems"":10000},""resultDescription"":{""type"":""object"",""properties"":{""signature"":{""type"":""string"",""pattern"":""^[a-f0-9]{64}$""},""columns"":{""type"":""array"",""maxItems"":10000,""items"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""type"":{""$ref"":""#/$defs/typeDescription""}},""required"":[""name"",""type""],""additionalProperties"":false}}},""required"":[""signature"",""columns""],""additionalProperties"":false}},""required"":[""role"",""name"",""provider"",""completeness""],""additionalProperties"":false}]},""objectRule"":{""type"":""object"",""properties"":{""ruleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""sourceType"":{""type"":""string"",""minLength"":1,""maxLength"":250},""targetType"":{""type"":""string"",""minLength"":1,""maxLength"":250},""identity"":{""oneOf"":[{""type"":""object"",""properties"":{""kind"":{""const"":""constant""}},""required"":[""kind""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""sourceReference""}},""required"":[""kind""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""virtual""}},""required"":[""kind""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""naturalKey""}},""required"":[""kind""],""additionalProperties"":false}]},""selection"":{""type"":""string"",""enum"":[""explicit"",""fullDependency""]},""writeMode"":{""type"":""string"",""enum"":[""createOrUpdate"",""createOnly"",""updateOnly"",""matchOnly"",""fillEmpty"",""skip""]},""preserveSourceUuid"":{""type"":""boolean""},""fields"":{""type"":""array"",""items"":{""$ref"":""#/$defs/fieldRule""}},""matchKeys"":{""type"":""array"",""items"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250},""minItems"":1}},""datasets"":{""type"":""array"",""items"":{""$ref"":""#/$defs/dataset""},""minItems"":1},""tablePartMode"":{""type"":""string"",""enum"":[""keep"",""replace""]},""allowPartialReplacement"":{""type"":""boolean""},""documentMode"":{""type"":""string"",""enum"":[""writeOnly"",""post"",""readyRecords""]},""allowAccountStructureChange"":{""type"":""boolean""},""codeNumberPolicy"":{""type"":""string"",""enum"":[""preserve"",""generate""]},""filters"":{""type"":""array"",""items"":{""$ref"":""#/$defs/filter""}},""useExchangeLoading"":{""type"":""boolean""},""accountingFlagRoles"":{""type"":""object"",""additionalProperties"":{""enum"":[""quantity"",""currency""]}}},""required"":[""ruleId"",""targetType"",""identity"",""selection"",""writeMode"",""preserveSourceUuid"",""fields"",""matchKeys"",""datasets""],""additionalProperties"":false},""commonParameter"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""type"":{""$ref"":""#/$defs/parameterType""},""value"":{""$ref"":""#/$defs/value""},""values"":{""type"":""array"",""items"":{""$ref"":""#/$defs/value""}},""description"":{""type"":""string"",""maxLength"":1000000}},""required"":[""name"",""type""],""additionalProperties"":false},""rules"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":2},""rulesId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""revision"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""sourceParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""targetParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""commonParameters"":{""type"":""array"",""items"":{""$ref"":""#/$defs/commonParameter""}},""objects"":{""type"":""array"",""items"":{""$ref"":""#/$defs/objectRule""}},""metadataMappings"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""source"":{""type"":""string"",""minLength"":1,""maxLength"":250},""target"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""source"",""target""],""additionalProperties"":false}},""enumMappings"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""sourceType"":{""type"":""string"",""minLength"":1,""maxLength"":250},""sourceValue"":{""type"":""string"",""minLength"":1,""maxLength"":250},""targetType"":{""type"":""string"",""minLength"":1,""maxLength"":250},""targetValue"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""sourceType"",""sourceValue"",""targetType"",""targetValue""],""additionalProperties"":false}},""parameterSnapshot"":{""type"":""object"",""additionalProperties"":{""oneOf"":[{""$ref"":""#/$defs/value""},{""type"":""array"",""items"":{""$ref"":""#/$defs/value""}}]}},""targetSchema"":{""$ref"":""#/$defs/metadata""},""objectIdentityVersion"":{""const"":2}},""required"":[""formatVersion"",""rulesId"",""revision"",""sourceParticipantId"",""targetParticipantId"",""commonParameters"",""objects""],""additionalProperties"":false},""mappingEntry"":{""type"":""object"",""properties"":{""source"":{""$ref"":""#/$defs/referenceIdentity""},""target"":{""type"":""object"",""properties"":{""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""uuid"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""}},""required"":[""type"",""uuid""],""additionalProperties"":false},""method"":{""type"":""string"",""enum"":[""manual"",""savedMapping"",""predefined"",""uuid"",""businessKey"",""created""]},""lastPackageId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""accountingApproval"":{""type"":""string"",""pattern"":""^([0-9a-f]{64})?$""}},""required"":[""source"",""target"",""method"",""lastPackageId""],""additionalProperties"":false},""mappings"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""revision"":{""type"":""integer"",""minimum"":1,""maximum"":2147483647},""sourceParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""targetParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""entries"":{""type"":""array"",""items"":{""$ref"":""#/$defs/mappingEntry""}}},""required"":[""formatVersion"",""revision"",""sourceParticipantId"",""targetParticipantId"",""entries""],""additionalProperties"":false},""fieldDescription"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""type"":{""$ref"":""#/$defs/typeDescription""},""standard"":{""type"":""boolean""},""readOnly"":{""type"":""boolean""},""required"":{""type"":""boolean""},""typeLink"":{""type"":""object"",""properties"":{""path"":{""type"":""string""},""item"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647}},""required"":[""path"",""item""],""additionalProperties"":false}},""required"":[""name"",""type"",""standard"",""readOnly"",""required""],""additionalProperties"":false},""metadataObject"":{""type"":""object"",""properties"":{""kind"":{""type"":""string"",""enum"":[""Catalog"",""Document"",""Constant"",""Enum"",""CharacteristicPlan"",""AccountPlan"",""InformationRegister"",""AccumulationRegister"",""AccountingRegister"",""CalculationPlan""]},""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""fields"":{""type"":""array"",""items"":{""$ref"":""#/$defs/fieldDescription""}},""tableParts"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""fields"":{""type"":""array"",""items"":{""$ref"":""#/$defs/fieldDescription""}}},""required"":[""name"",""fields""],""additionalProperties"":false}},""ownerTypes"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""hierarchy"":{""type"":""string"",""enum"":[""none"",""items"",""groups""]},""predefined"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""enumValues"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""recorders"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""periodicity"":{""type"":""string"",""minLength"":1,""maxLength"":250},""keyFields"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""specialProperties"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}},""contractOrigin"":{""type"":""string"",""enum"":[""actualSource"",""importedTarget"",""manualTarget""]}},""required"":[""kind"",""name"",""fields"",""tableParts"",""ownerTypes"",""hierarchy"",""predefined"",""recorders"",""keyFields"",""specialProperties"",""contractOrigin""],""additionalProperties"":false},""metadata"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""participantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""configuration"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""maxLength"":1000000},""version"":{""type"":""string"",""maxLength"":1000000},""platform"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""name"",""version"",""platform""],""additionalProperties"":false},""objects"":{""type"":""array"",""items"":{""$ref"":""#/$defs/metadataObject""}}},""required"":[""formatVersion"",""participantId"",""configuration"",""objects""],""additionalProperties"":false},""references"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""entries"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""identity"":{""$ref"":""#/$defs/referenceIdentity""},""presentation"":{""type"":""string"",""maxLength"":1000000},""searchFields"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}},""predefinedName"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""identity"",""presentation"",""searchFields""],""additionalProperties"":false}}},""required"":[""formatVersion"",""entries""],""additionalProperties"":false},""tablePart"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""complete"":{""type"":""boolean""},""rows"":{""type"":""array"",""items"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}}}},""required"":[""name"",""complete"",""rows""],""additionalProperties"":false},""typedFields"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}},""subcontoPair"":{""type"":""object"",""properties"":{""kind"":{""$ref"":""#/$defs/value""},""value"":{""$ref"":""#/$defs/value""}},""required"":[""kind"",""value""],""additionalProperties"":false},""accountingAnalytics"":{""oneOf"":[{""type"":""object"",""properties"":{""mode"":{""const"":""correspondent""},""debit"":{""type"":""array"",""items"":{""$ref"":""#/$defs/subcontoPair""}},""credit"":{""type"":""array"",""items"":{""$ref"":""#/$defs/subcontoPair""}}},""required"":[""mode"",""debit"",""credit""],""additionalProperties"":false},{""type"":""object"",""properties"":{""mode"":{""const"":""single""},""single"":{""type"":""array"",""items"":{""$ref"":""#/$defs/subcontoPair""}}},""required"":[""mode"",""single""],""additionalProperties"":false}]},""registerRow"":{""type"":""object"",""properties"":{""fields"":{""$ref"":""#/$defs/typedFields""},""analytics"":{""$ref"":""#/$defs/accountingAnalytics""}},""required"":[""fields""],""additionalProperties"":false},""dataObject"":{""type"":""object"",""properties"":{""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""id"":{""$ref"":""#/$defs/referenceIdentity""},""ruleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""fields"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}},""tableParts"":{""type"":""array"",""items"":{""$ref"":""#/$defs/tablePart""}},""specialProperties"":{""$ref"":""#/$defs/typedFields""},""subcontoKinds"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""kind"":{""$ref"":""#/$defs/value""},""properties"":{""$ref"":""#/$defs/typedFields""}},""required"":[""kind"",""properties""],""additionalProperties"":false}},""registerSetIds"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}}},""required"":[""type"",""id"",""ruleId"",""fields"",""tableParts"",""registerSetIds""],""additionalProperties"":false},""registerSet"":{""type"":""object"",""properties"":{""id"":{""type"":""string"",""minLength"":1,""maxLength"":250},""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""owner"":{""$ref"":""#/$defs/referenceIdentity""},""complete"":{""type"":""boolean""},""rows"":{""type"":""array"",""items"":{""$ref"":""#/$defs/registerRow""}}},""required"":[""id"",""type"",""owner"",""complete"",""rows""],""additionalProperties"":false},""data"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""objects"":{""type"":""array"",""items"":{""$ref"":""#/$defs/dataObject""}},""registerSets"":{""type"":""array"",""items"":{""$ref"":""#/$defs/registerSet""}},""independentRecords"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""key"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}},""fields"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}},""ruleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""destinationType"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""type"",""key"",""fields""],""additionalProperties"":false}},""constants"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""value"":{""$ref"":""#/$defs/value""},""ruleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""destinationType"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""type"",""value""],""additionalProperties"":false}}},""required"":[""formatVersion"",""objects"",""registerSets"",""independentRecords"",""constants""],""additionalProperties"":false},""manifest"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":2},""packageId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""sourceParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""targetParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""createdAt"":{""type"":""string"",""pattern"":""^\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}(Z|[+-]\\d{2}:\\d{2})$""},""configuration"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""maxLength"":1000000},""version"":{""type"":""string"",""maxLength"":1000000},""platform"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""name"",""version"",""platform""],""additionalProperties"":false},""rulesId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""rulesRevision"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""files"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""size"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""records"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""sha256"":{""type"":""string"",""pattern"":""^[0-9a-f]{64}$""}},""required"":[""name"",""size"",""records"",""sha256""],""additionalProperties"":false},""minItems"":4}},""required"":[""formatVersion"",""packageId"",""sourceParticipantId"",""targetParticipantId"",""createdAt"",""configuration"",""rulesId"",""rulesRevision"",""files""],""additionalProperties"":false},""parameterType"":{""type"":""object"",""properties"":{""types"":{""type"":""array"",""items"":{""$ref"":""#/$defs/typeName""},""minItems"":1,""maxItems"":1},""number"":{""type"":""object"",""properties"":{""digits"":{""type"":""integer"",""minimum"":0,""maximum"":38},""scale"":{""type"":""integer"",""minimum"":0,""maximum"":38},""sign"":{""type"":""string"",""enum"":[""any"",""nonnegative""]}},""required"":[""digits"",""scale"",""sign""],""additionalProperties"":false},""string"":{""type"":""object"",""properties"":{""length"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""lengthKind"":{""type"":""string"",""enum"":[""variable"",""fixed""]}},""required"":[""length"",""lengthKind""],""additionalProperties"":false},""date"":{""type"":""object"",""properties"":{""part"":{""type"":""string"",""enum"":[""dateTime"",""date"",""time""]}},""required"":[""part""],""additionalProperties"":false},""binary"":{""type"":""object"",""properties"":{""length"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""lengthKind"":{""type"":""string"",""enum"":[""variable"",""fixed""]}},""required"":[""length"",""lengthKind""],""additionalProperties"":false}},""required"":[""types"",""number"",""string"",""date"",""binary""],""additionalProperties"":false}}}");
КонецЕсли;
Возврат КэшСхемыКонтрактов;
КонецФункции
Функция ЗначениеОтбораИсточника(Узел, ПроверятьСуществованиеСсылок = Истина)
    Вид = Поле(Узел, "kind");
    Если Вид = "Ref" Или Вид = "EmptyRef" Или Вид = "Enum" Тогда
        ТипИсточника = Поле(Узел, "type");
        Части = СтрРазделить(ТипИсточника, ".");
        Менеджер = Неопределено;
        Если Части[0] = "Справочник" Тогда
            Менеджер = Справочники[Части[1]];
        ИначеЕсли Части[0] = "Документ" Тогда
            Менеджер = Документы[Части[1]];
        ИначеЕсли Части[0] = "ПланВидовХарактеристик" Тогда
            Менеджер = ПланыВидовХарактеристик[Части[1]];
        ИначеЕсли Части[0] = "ПланСчетов" Тогда
            Менеджер = ПланыСчетов[Части[1]];
        ИначеЕсли Части[0] = "ПланВидовРасчета" Тогда
            Менеджер = ПланыВидовРасчета[Части[1]];
        ИначеЕсли Части[0] = "Перечисление" Тогда
            Менеджер = Перечисления[Части[1]];
        КонецЕсли;
        Если Менеджер = Неопределено Тогда
            ОшибкаКонтракта("export.filter", НСтр("ru='Неподдерживаемый тип значения отбора.'"));
        КонецЕсли;
        Если Вид = "EmptyRef" Тогда
            Возврат Менеджер.ПустаяСсылка();
        ИначеЕсли Вид = "Enum" Тогда
            Возврат Менеджер[Поле(Узел, "name")];
        КонецЕсли;
        Ссылка = Менеджер.ПолучитьСсылку(Новый УникальныйИдентификатор(Поле(Узел, "uuid")));
        Если ПроверятьСуществованиеСсылок И Ссылка.ПолучитьОбъект() = Неопределено Тогда
            ОшибкаКонтракта("export.filter", НСтр("ru='Ссылка отбора больше не существует в источнике.'"));
        КонецЕсли;
        Возврат Ссылка;
    КонецЕсли;
    Если СтрРазделить("String,Number,Boolean,Date,UUID", ",").Найти(Вид) = Неопределено Тогда
        ОшибкаКонтракта("export.filter", НСтр("ru='Для этого значения не поддержан оператор отбора.'"));
    КонецЕсли;
    Возврат ВосстановитьПростоеЗначение(Узел);
КонецФункции
Функция РавныПравиламЗадания(Задание, JSONПравил, Источник, Приемник, Путь) Экспорт
    Возврат РавныЗначенияКонтракта(Задание.rules, ЗначениеИзJSON(JSONПравил))
        И Поле(Задание.rules, "sourceParticipantId") = Источник И Поле(Задание.rules, "targetParticipantId") = Приемник И Задание.output = Путь;
КонецФункции
Функция ПоляПравилаАвтовыгрузки(Правило, ТолькоПоиск = Ложь)
    Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType"));
    Поля = Новый Массив;
    Ключи = Новый Соответствие;
    Для Каждого Ключ Из Поле(Правило, "matchKeys") Цикл
        Для Каждого Имя Из Ключ Цикл
            Ключи.Вставить(Имя, Истина);
        КонецЦикла;
    КонецЦикла;
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        Имя = Поле(ПолеПравила, "source");
        Если (Не ТолькоПоиск И Поле(ПолеПравила, "export")) Или Поле(ПолеПравила, "search", Ложь) Или ЕстьПоле(Ключи, Имя) Тогда
            Поля.Добавить(ПолеАвтовыгрузки(Описание, Имя));
        ИначеЕсли Не ТолькоПоиск И Поле(ПолеПравила, "write") Тогда
            ОшибкаКонтракта("export.fields", НСтр("ru='Записываемое поле не включено в выгрузку.'"));
        КонецЕсли;
    КонецЦикла;
    Если Не ТолькоПоиск И Лев(Описание.ПолноеИмя(), 11) = "Справочник." Тогда
        Для Каждого Стандартное Из Описание.СтандартныеРеквизиты Цикл
            Если Не ПрименимоСтандартноеПолеВыгрузки(Описание, Стандартное.Имя) Тогда
                Продолжить;
            КонецЕсли;
            Найдено = Ложь;
            Для Каждого ПолеДанных Из Поля Цикл
                Если ПолеДанных.metadata.Имя = Стандартное.Имя Тогда
                    Найдено = Истина;
                КонецЕсли;
            КонецЦикла;
            Если Не Найдено Тогда
                Поля.Добавить(Новый Структура("metadata,standard", Стандартное, Истина));
                БылоПравило = Ложь;
                Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
                    Если Поле(ПолеПравила, "source") = Стандартное.Имя Тогда
                        ПолеПравила.Вставить("export", Истина); БылоПравило = Истина;
                    КонецЕсли;
                КонецЦикла;
                Если Не БылоПравило Тогда
                    Поле(Правило, "fields").Добавить(Новый Структура("source,target,export,search,write", Стандартное.Имя, Стандартное.Имя, Истина, Ложь, Ложь));
                КонецЕсли;
            КонецЕсли;
        КонецЦикла;
    КонецЕсли;
    Для Каждого Имя Из Ключи Цикл
        Найдено = Ложь;
        Для Каждого ПолеДанных Из Поля Цикл
            Если ПолеДанных.metadata.Имя = Имя.Ключ Тогда Найдено = Истина; КонецЕсли;
        КонецЦикла;
        Если Не Найдено Тогда
            ОшибкаКонтракта("export.key", НСтр("ru='Поле ключа не описано среди передаваемых полей.'"));
        КонецЕсли;
    КонецЦикла;
    Возврат Поля;
КонецФункции
Функция ЗапросПорцииАвтовыгрузки(Правило, После, Размер, ТолькоСсылка = Неопределено, ПрименятьОтбор = Истина, ТолькоПоиск = Ложь, ПроверятьСуществованиеСсылок = Истина, ИменаПолей = Неопределено)
    Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType"));
    Поля = Неопределено;
    Если ИменаПолей = Неопределено Тогда
        Поля = ПоляПравилаАвтовыгрузки(Правило, ТолькоПоиск);
        ИменаПолей = Новый Массив;
        Для Каждого ПолеДанных Из Поля Цикл ИменаПолей.Добавить(ПолеДанных.metadata.Имя); КонецЦикла;
    КонецЕсли;
    ТекстПолей = Новый Массив; ТекстПолей.Добавить("Данные.Ссылка КАК Идентификатор");
    Для Индекс = 0 По ИменаПолей.Количество() - 1 Цикл
        Имя = ИменаПолей[Индекс];
        Если Имя <> "ВерсияДанных" Тогда
            ТекстПолей.Добавить("Данные." + Имя + " КАК П" + Формат(Индекс, "ЧГ=0"));
        КонецЕсли;
    КонецЦикла;
    Запрос = Новый Запрос;
    Условия = Новый Массив;
    Если После <> Неопределено Тогда
        Условия.Добавить("Данные.Ссылка > &После"); Запрос.УстановитьПараметр("После", После);
    КонецЕсли;
    Если ТолькоСсылка <> Неопределено Тогда
        Если ТипЗнч(ТолькоСсылка) = Тип("Массив") Тогда
            Условия.Добавить("Данные.Ссылка В (&Ссылки)");
            Запрос.УстановитьПараметр("Ссылки", ТолькоСсылка);
        Иначе
            Условия.Добавить("Данные.Ссылка = &Ссылка");
            Запрос.УстановитьПараметр("Ссылка", ТолькоСсылка);
        КонецЕсли;
    КонецЕсли;
    Если ПрименятьОтбор Тогда
        Отборы = Новый Массив;
        Для Каждого Отбор Из Поле(Правило, "filters", Новый Массив) Цикл Отборы.Добавить(Отбор); КонецЦикла;
        Для Каждого Отбор Из Поле(Поле(Правило, "datasets")[0], "filters", Новый Массив) Цикл Отборы.Добавить(Отбор); КонецЦикла;
        Для Индекс = 0 По Отборы.Количество() - 1 Цикл
            Отбор = Отборы[Индекс]; Имя = Поле(Отбор, "field");
            Если Имя = "Ссылка" Тогда
                ТипПоля = Новый ОписаниеТипов(СтрРазделить(Описание.ПолноеИмя(), ".")[0] + "Ссылка." + Описание.Имя);
            Иначе
                ТипПоля = ПолеАвтовыгрузки(Описание, Имя).metadata.Тип;
            КонецЕсли;
            Значения = Новый Массив;
            Для Каждого Узел Из Поле(Отбор, "values") Цикл
                Значение = ЗначениеОтбораИсточника(Узел, ПроверятьСуществованиеСсылок);
                Если Не ТипПоля.СодержитТип(ТипЗнч(Значение)) Тогда
                    ОшибкаКонтракта("export.filter." + Имя, НСтр("ru='Тип значения отбора не соответствует полю.'"));
                КонецЕсли;
                Если Не ТочноРавныПереносимыеЗначения(НормализоватьЗначение(Значение), НормализоватьЗначение(ТипПоля.ПривестиЗначение(Значение))) Тогда
                    ОшибкаКонтракта("export.filter", НСтр("ru='Значение отбора не помещается в квалификаторы поля.'"));
                КонецЕсли;
                Значения.Добавить(Значение);
            КонецЦикла;
            Операторы = Новый Соответствие;
            Операторы.Вставить("equal", "="); Операторы.Вставить("notEqual", "<>"); Операторы.Вставить("in", "В");
            Операторы.Вставить("greater", ">"); Операторы.Вставить("less", "<");
            Операторы.Вставить("greaterOrEqual", ">="); Операторы.Вставить("lessOrEqual", "<=");
            Оператор = Поле(Отбор, "operator"); Параметр = "Отбор" + Формат(Индекс, "ЧГ=0");
            Если Оператор = "in" И Значения.Количество() = 0 Тогда Условия.Добавить("ЛОЖЬ"); Продолжить; КонецЕсли;
            Если Оператор <> "in" И Значения.Количество() <> 1 Тогда
                ОшибкаКонтракта("export.filter", НСтр("ru='Для сравнения нужно одно значение; для списка используйте in.'"));
            КонецЕсли;
            Условия.Добавить("Данные." + Имя + " " + Операторы.Получить(Оператор) + ?(Оператор = "in", " (&" + Параметр + ")", " &" + Параметр));
            Запрос.УстановитьПараметр(Параметр, ?(Оператор = "in", Значения, Значения[0]));
        КонецЦикла;
    КонецЕсли;
    Запрос.Текст = "ВЫБРАТЬ ПЕРВЫЕ " + Формат(Размер, "ЧГ=0") + " " + СтрСоединить(ТекстПолей, ", ")
        + " ИЗ " + Описание.ПолноеИмя() + " КАК Данные" + ?(Условия.Количество() > 0, " ГДЕ " + СтрСоединить(Условия, " И "), "")
        + " УПОРЯДОЧИТЬ ПО Данные.Ссылка";
    Возврат Новый Структура("query,fields", Запрос, Поля);
КонецФункции
Функция ПоляСтрокиСнимкаАвтовыгрузки(Выборка, ИменаПолей)
    Результат = Новый Соответствие;
    Для Индекс = 0 По ИменаПолей.Количество() - 1 Цикл
        Имя = ИменаПолей[Индекс];
        Если Имя = "ВерсияДанных" Тогда
            Объект = Выборка.Идентификатор.ПолучитьОбъект();
            Если Объект = Неопределено Тогда ОшибкаКонтракта("export.changed", НСтр("ru='Объект исчез во время чтения.'")); КонецЕсли;
            Значение = Объект[Имя];
        Иначе
            Значение = Выборка["П" + Формат(Индекс, "ЧГ=0")];
        КонецЕсли;
        Результат.Вставить(Имя, Значение);
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция НачатьАвтовыгрузку(JSONПравил, Источник, Приемник, ПутьПакета, РазмерПорции = 200, РазмерЧасти = 2097152, КаталогЗадания = "") Экспорт
    Правила = ЗначениеИзJSON(JSONПравил); ПроверитьКонтракт("rules", Правила); ПроверитьНаправление(Правила, Источник, Приемник);
    Если РазмерПорции < 1 Или РазмерПорции > 1000 Или РазмерПорции <> Цел(РазмерПорции) Или РазмерЧасти < 1024 Или РазмерЧасти > ЛимитыФормата().partBytes Тогда
        ОшибкаКонтракта("export.limits", НСтр("ru='Неверный размер порции или части.'"));
    КонецЕсли;
    Если ПустаяСтрока(ПутьПакета) Тогда ОшибкаКонтракта("export.path", НСтр("ru='Укажите новый файл пакета.'")); КонецЕсли;
    Выходной = Новый Файл(ПутьПакета);
    Если Выходной.Существует() Тогда ОшибкаКонтракта("export.path", НСтр("ru='Существующий файл не заменяется.'")); КонецЕсли;
    Если Поле(Правила, "objects").Количество() = 0 Тогда
        ОшибкаКонтракта("export.roots", НСтр("ru='Выберите хотя бы одно правило для переноса.'"));
    КонецЕсли;
    Возврат НачатьВыгрузкуЗапросами(Правила, Источник, Приемник, ПутьПакета, РазмерПорции, РазмерЧасти, КаталогЗадания);
КонецФункции
Функция МассивИзОдногоЗначения(Значение)
    Результат = Новый Массив; Результат.Добавить(Значение); Возврат Результат;
КонецФункции
Функция НачатьВыгрузкуЗапросами(Правила, Источник, Приемник, Путь, РазмерПорции, РазмерЧасти, КаталогЗадания = "")
    ИсходныеПравилаJSON = JSONИзЗначения(Правила);
    Общие = ПодготовитьПараметрыЗапросов(Правила);
    Схема = Новый Структура("formatVersion,participantId,configuration,objects", 1, Источник, СведенияОКонфигурацииВыгрузки(), Новый Массив);
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Имя = Поле(Правило, "sourceType", "");
        Если ПустаяСтрока(Имя) Тогда ОшибкаКонтракта("query.rules", НСтр("ru='Нужно уникальное устойчивое исходное имя каждого правила.'")); КонецЕсли;
        Виртуальный = Поле(Поле(Правило, "identity"), "kind") = "virtual";
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Если Поле(ПолеПравила, "write") И СлужебноеПолеСправочника(Поле(ПолеПравила, "target")) Тогда ОшибкаКонтракта("query.readonly", НСтр("ru='Служебное поле нельзя включить в обычную запись.'")); КонецЕсли;
        КонецЦикла;
        Если Виртуальный Тогда
            ДобавитьСхемуТипаПровайдера(Схема, СхемаВиртуальногоПравила(Правило, Правила));
        Иначе ДобавитьСхемуТипаПровайдера(Схема, ОписаниеОбъектаСхемыЦели(Имя)); КонецЕсли;
        Для Каждого Набор Из Поле(Правило, "datasets") Цикл
            Если Поле(Набор, "completeness") = "absent" Тогда Продолжить; КонецЕсли;
            Если Поле(Набор, "role") = "constant" И Не Поле(Поле(Правило, "fields")[0], "export") Тогда Продолжить; КонецЕсли;
            ПроверитьСтатическийКонтрактНабора(Правила, Правило, Набор);
            Если Поле(Набор, "role") = "registerSet" Тогда
                ТипРегистра = Поле(Набор, "objectType", Поле(Набор, "name")); БылоОписание = Ложь;
                Для Каждого Описание Из Схема.objects Цикл Если Поле(Описание, "name") = ТипРегистра Тогда БылоОписание = Истина; КонецЕсли; КонецЦикла;
                Если Не БылоОписание Тогда
                    ОписаниеРегистра = КопияДокументаПроекта(ЦелевоеОписаниеНабора(Правила, Правило, Набор));
                    ОписаниеРегистра.Вставить("contractOrigin", "importedTarget"); Схема.objects.Добавить(ОписаниеРегистра);
                КонецЕсли;
            КонецЕсли;
            Если Поле(Набор, "provider") = "query" Тогда
                Если Поле(Набор, "role") = "header" И Поле(Поле(Правило, "identity"), "kind") = "sourceReference" Тогда ДополнитьСтандартныеПравилаПровайдера(Правило); КонецЕсли;
                СвязатьПараметрыЗапроса(Набор, Общие); // Все параметры проверяются до выполнения первого запроса.
            ИначеЕсли Поле(Набор, "role") = "header" Тогда
                ПроверитьАвтоматическийВидКорня(Имя);
                Если Виртуальный Тогда ОшибкаКонтракта("query.provider", НСтр("ru='Виртуальная шапка требует пользовательского запроса.'")); КонецЕсли;
                ПоляПравилаАвтовыгрузки(Правило);
            ИначеЕсли Поле(Набор, "role") = "tablePart" Тогда ОписаниеАвтоматическойТЧ(Правило, Набор);
            ИначеЕсли Поле(Набор, "role") = "registerSet" Тогда ОписаниеАвтоматическогоРБ(Правило, Набор);
            ИначеЕсли Поле(Набор, "role") <> "constant" Тогда ОшибкаКонтракта("query.provider", НСтр("ru='Автоматический адаптер этого дочернего набора не поддержан. Для пользовательского набора выберите query.'")); КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл ДополнитьСхемуАвтоматическихТЧ(Схема, Правило); КонецЦикла;
    ПодготовитьРедакциюПравил(Правила, ИсходныеПравилаJSON);
    Каталог = КаталогРаботыЯдраПодготовки(КаталогЗадания, "ude-export-");
    СоздатьКаталог(Каталог + "/contents/Data");
    Задание = Новый Структура("phase,rules,batchSize,partLimit,directory,output,schema,refs,pending,pendingIndex,visited,parts,buffer,bufferBytes,bufferRecords,objects,message,constantBuffer,constantNames",
        "read", Правила, РазмерПорции, РазмерЧасти, Каталог, Путь, Схема, Новый Соответствие, Новый Массив, 0,
        Новый Соответствие, Новый Массив, Новый Массив, 0, 0, 0, НСтр("ru='Подготовка состава'"), Новый Массив, Новый Массив);
    Задание.Вставить("registerBuffer", Новый Массив);
    Задание.Вставить("independentBuffer", Новый Массив);
    Задание.Вставить("querySeen", Новый Соответствие);
    Задание.Вставить("queryMetrics", Новый Массив);
    Задание.Вставить("snapshotPlan", СкомпилироватьПланСостава(Задание, Общие));
    Возврат Задание;
КонецФункции
Процедура ДополнитьСтандартныеПравилаПровайдера(Правило)
    Если ЭтоМежвидовойЗапросПравила(Правило) Тогда Возврат; КонецЕсли;
    Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType"));
    Для Каждого Стандартное Из Описание.СтандартныеРеквизиты Цикл
        Имя = Стандартное.Имя; Если QueryШапкаПравила(Правило) <> Неопределено И ЕстьПоле(QueryШапкаПравила(Правило), "resultDescription") И Не СлужебноеПолеСправочника(Имя) Тогда Продолжить; КонецЕсли; Если Не ПрименимоСтандартноеПолеВыгрузки(Описание, Имя) Тогда Продолжить; КонецЕсли;
        Найдено = Ложь;
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл Если Поле(ПолеПравила, "source") = Имя Тогда ПолеПравила.Вставить("export", Истина); Найдено = Истина; КонецЕсли; КонецЦикла;
        Если Не Найдено Тогда Поле(Правило, "fields").Добавить(Новый Структура("source,target,export,search,write", Имя, Имя, Истина, Ложь, Ложь)); КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Функция ИдентичностьСтрокиПровайдера(Выборка, Правило, Колонки, Правила = Неопределено)
    Если Колонки.Количество() = 0 Тогда ИмяКолонки = "UUID";
    ИначеЕсли Колонки.Количество() = 1 Тогда ИмяКолонки = Колонки[0];
    Иначе ОшибкаКонтракта("query.uuid", НСтр("ru='UUID задаётся одной служебной колонкой.'")); КонецЕсли;
    Идентификатор = КаноническийUUIDОбъекта(Выборка[ИмяКолонки]);
    // Реальная шапка проверяется и читается один раз в ДополнитьСтандартныеПоляПровайдера.
    // UUID дочернего владельца затем проверяется по уже прочитанному индексу шапок.
    Узел = Новый Структура("type,uuid", Поле(Правило, "sourceType"), Идентификатор);
    Если Правила <> Неопределено Тогда Узел = ИдентичностьНазначения(Узел, Правило, Правила); КонецЕсли;
    Возврат Узел;
КонецФункции
Процедура ЗаписатьМанифестВыгрузки(Путь, Манифест)
    ПроверитьКонтракт("manifest", Манифест);
    Запись = Новый ЗаписьXML;
    Запись.ОткрытьФайл(Путь, "UTF-8");
    Попытка
        Запись.ЗаписатьОбъявлениеXML();
        Запись.ЗаписатьНачалоЭлемента("Manifest");
        Для Каждого Имя Из СтрРазделить("formatVersion,packageId,sourceParticipantId,targetParticipantId,createdAt,rulesId,rulesRevision", ",") Цикл
            Значение = Поле(Манифест, Имя);
            Запись.ЗаписатьАтрибут(Имя, ?(ТипЗнч(Значение) = Тип("Число"), XMLСтрока(Значение), Значение));
        КонецЦикла;
        Запись.ЗаписатьНачалоЭлемента("Configuration");
        Для Каждого Пара Из Манифест.configuration Цикл
            Запись.ЗаписатьАтрибут(Пара.Ключ, Пара.Значение);
        КонецЦикла;
        Запись.ЗаписатьКонецЭлемента();
        Запись.ЗаписатьНачалоЭлемента("Files");
        Для Каждого ФайлМанифеста Из Манифест.files Цикл
            Запись.ЗаписатьНачалоЭлемента("File");
            Для Каждого Имя Из СтрРазделить("name,size,records,sha256", ",") Цикл
                Значение = Поле(ФайлМанифеста, Имя);
                Запись.ЗаписатьАтрибут(Имя, ?(ТипЗнч(Значение) = Тип("Число"), XMLСтрока(Значение), Значение));
            КонецЦикла;
            Запись.ЗаписатьКонецЭлемента();
        КонецЦикла;
        Запись.ЗаписатьКонецЭлемента();
        Запись.ЗаписатьКонецЭлемента();
    Исключение
        Запись.Закрыть();
        ВызватьИсключение;
    КонецПопытки;
    Запись.Закрыть();
КонецПроцедуры
Процедура ЗаписатьОболочкуКонтракта(Путь, Корень, Вид, Данные)
    ПроверитьКонтракт(Вид, Данные);
    Запись = Новый ЗаписьXML;
    Запись.ОткрытьФайл(Путь, "UTF-8");
    Попытка
        Запись.ЗаписатьОбъявлениеXML();
        Запись.ЗаписатьНачалоЭлемента(Корень);
        Запись.ЗаписатьАтрибут("formatVersion", "1");
        Запись.ЗаписатьНачалоЭлемента("Definition");
        Запись.ЗаписатьТекст(JSONИзЗначения(Данные));
        Запись.ЗаписатьКонецЭлемента();
        Запись.ЗаписатьКонецЭлемента();
    Исключение
        Запись.Закрыть();
        ВызватьИсключение;
    КонецПопытки;
    Запись.Закрыть();
КонецПроцедуры
Процедура ЗаписатьПоляВыгрузкиXML(Запись, Поля)
    Для Каждого Пара Из Поля Цикл
        Запись.ЗаписатьНачалоЭлемента("Field");
        Запись.ЗаписатьАтрибут("name", Пара.Ключ);
        ЗаписатьXMLЗначение(Запись, Пара.Значение);
        Запись.ЗаписатьКонецЭлемента();
    КонецЦикла;
КонецПроцедуры
Функция ЗаписьСсылкиДляПоиска(Ссылка, Схема)
    Узел = НормализоватьЗначение(Ссылка);
    ТипИсточника = Поле(Узел, "type");
    Если Лев(ТипИсточника, 11) <> "Справочник." Тогда
        ОшибкаКонтракта("export.dependency", НСтр("ru='На этом шаге данные поиска поддержаны для ссылок справочников. Для другой непустой зависимости нужен следующий адаптер.'"));
    КонецЕсли;
    Описание = НайтиСправочникВыгрузки(ТипИсточника);
    ДанныеПоиска = Ссылка.ПолучитьОбъект();
    Если ДанныеПоиска = Неопределено Тогда
        ОшибкаКонтракта("export.dependency", НСтр("ru='Ссылочная зависимость не существует в источнике. Пакет не опубликован.'"));
    КонецЕсли;
    ПоляПоиска = Новый Соответствие;
    ОписанияПолей = Новый Массив;
    Для Каждого Имя Из СтрРазделить("Код,Наименование", ",") Цикл
        ПолеМетаданных = НайтиСтандартноеПолеВыгрузки(Описание, Имя);
        Если ПолеМетаданных <> Неопределено Тогда
            ПоляПоиска.Вставить(Имя, НормализоватьЗначение(ДанныеПоиска[Имя]));
            ОписанияПолей.Добавить(Новый Структура("metadata,standard", ПолеМетаданных, Истина));
        КонецЕсли;
    КонецЦикла;
    Если ПоляПоиска.Количество() = 0 Тогда
        ОшибкаКонтракта("export.dependency", НСтр("ru='Для ссылочной зависимости нет стандартных данных поиска. Требуется настройка или ручное сопоставление.'"));
    КонецЕсли;
    ЕстьОписание = Ложь;
    Для Каждого Существующее Из Схема.objects Цикл
        Если Поле(Существующее, "name") = ТипИсточника Тогда
            ЕстьОписание = Истина;
        КонецЕсли;
    КонецЦикла;
    Если Не ЕстьОписание Тогда
        Схема.objects.Добавить(ОписаниеСправочникаВыгрузки(Описание, ОписанияПолей));
    КонецЕсли;
    Идентичность = Новый Структура("type,uuid", ТипИсточника, Поле(Узел, "uuid"));
    ЗаписьСсылки = Новый Структура("identity,presentation,searchFields", Идентичность, Строка(Ссылка), ПоляПоиска);
    ПредопределенноеИмя = ИмяПредопределенногоИсточника(Ссылка);
    Если Не ПустаяСтрока(ПредопределенноеИмя) Тогда
        ЗаписьСсылки.Вставить("predefinedName", ПредопределенноеИмя);
        Для Каждого Существующее Из Схема.objects Цикл
            Если Поле(Существующее, "name") = ТипИсточника И Поле(Существующее, "predefined").Найти(ПредопределенноеИмя) = Неопределено Тогда
                Поле(Существующее, "predefined").Добавить(ПредопределенноеИмя);
            КонецЕсли;
        КонецЦикла;
    КонецЕсли;
    Возврат ЗаписьСсылки;
КонецФункции
Процедура УчестьЗависимостьВыгрузки(Значение, Узел, Ссылки, Схема)
    Вид = Поле(Узел, "kind");
    Если Вид = "Ref" Тогда
        Ключ = КаноническийКлюч(Новый Структура("type,uuid", Поле(Узел, "type"), Поле(Узел, "uuid")));
        Если Не ЕстьПоле(Ссылки, Ключ) Тогда
            Ссылки.Вставить(Ключ, ЗаписьСсылкиДляПоиска(Значение, Схема));
        КонецЕсли;
    ИначеЕсли Вид = "Enum" Или (Вид = "EmptyRef" И Лев(Поле(Узел, "type"), 13) = "Перечисление.") Тогда
        Описание = Метаданные.НайтиПоПолномуИмени(Поле(Узел, "type"));
        Для Каждого Существующее Из Схема.objects Цикл
            Если Поле(Существующее, "name") = Описание.ПолноеИмя() Тогда
                Возврат;
            КонецЕсли;
        КонецЦикла;
        Объект = КонтрактПеречисленияОбмена(Описание);
        Схема.objects.Добавить(Объект);
    КонецЕсли;
КонецПроцедуры
Функция СледующийБитДефлейт(Контекст)
    Если Контекст.bits = 0 Тогда
        Если Контекст.consumed >= Контекст.size Тогда
            ОшибкаКонтракта("zip.deflate", НСтр("ru='Обрезан поток DEFLATE.'"));
        КонецЕсли;
        Если Контекст.index >= Контекст.chunkSize Тогда
            Контекст.chunkSize = Мин(4096, Контекст.size - Контекст.consumed);
            Контекст.buffer = БайтыZIP(Контекст.stream, Контекст.start + Контекст.consumed, Контекст.chunkSize);
            Контекст.index = 0;
        КонецЕсли;
        Контекст.current = Контекст.buffer.Получить(Контекст.index);
        Контекст.index = Контекст.index + 1;
        Контекст.consumed = Контекст.consumed + 1;
        Контекст.bits = 8;
    КонецЕсли;
    Результат = Контекст.current - Цел(Контекст.current / 2) * 2;
    Контекст.current = Цел(Контекст.current / 2);
    Контекст.bits = Контекст.bits - 1;
    Возврат Результат;
КонецФункции
Функция БитыДефлейт(Контекст, Количество)
    Результат = 0;
    Множитель = 1;
    Для Индекс = 1 По Количество Цикл
        Результат = Результат + СледующийБитДефлейт(Контекст) * Множитель;
        Множитель = Множитель * 2;
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ТаблицаХаффмана(Длины)
    Счетчики = Новый Массив;
    Следующие = Новый Массив;
    Таблицы = Новый Массив;
    Для Индекс = 0 По 15 Цикл
        Счетчики.Добавить(0);
        Следующие.Добавить(0);
        Таблицы.Добавить(Новый Соответствие);
    КонецЦикла;
    Для Каждого Длина Из Длины Цикл
        Если Длина < 0 Или Длина > 15 Тогда
            ОшибкаКонтракта("zip.deflate", НСтр("ru='Недопустимая длина кода.'"));
        КонецЕсли;
        Если Длина > 0 Тогда
            Счетчики[Длина] = Счетчики[Длина] + 1;
        КонецЕсли;
    КонецЦикла;
    Код = 0;
    Емкость = 1;
    Для Длина = 1 По 15 Цикл
        Код = (Код + Счетчики[Длина - 1]) * 2;
        Емкость = Емкость * 2;
        Если Код + Счетчики[Длина] > Емкость Тогда
            ОшибкаКонтракта("zip.deflate", НСтр("ru='Переполнено дерево Хаффмана.'"));
        КонецЕсли;
        Следующие[Длина] = Код;
    КонецЦикла;
    Для СимволКода = 0 По Длины.Количество() - 1 Цикл
        Длина = Длины[СимволКода];
        Если Длина > 0 Тогда
            Таблицы[Длина].Вставить(Следующие[Длина], СимволКода);
            Следующие[Длина] = Следующие[Длина] + 1;
        КонецЕсли;
    КонецЦикла;
    Возврат Таблицы;
КонецФункции
Функция СимволДефлейт(Контекст, Таблицы)
    Код = 0;
    Для Длина = 1 По 15 Цикл
        Код = Код * 2 + СледующийБитДефлейт(Контекст);
        СимволКода = Таблицы[Длина].Получить(Код);
        Если СимволКода <> Неопределено Тогда
            Возврат СимволКода;
        КонецЕсли;
    КонецЦикла;
    ОшибкаКонтракта("zip.deflate", НСтр("ru='Некорректный код Хаффмана.'"));
КонецФункции
Функция ДеревьяДефлейт(Контекст, ТипБлока)
    Литералы = Новый Массив;
    Расстояния = Новый Массив;
    Если ТипБлока = 1 Тогда
        Для Индекс = 0 По 287 Цикл
            Длина = 8;
            Если Индекс >= 144 И Индекс <= 255 Тогда
                Длина = 9;
            ИначеЕсли Индекс >= 256 И Индекс <= 279 Тогда
                Длина = 7;
            КонецЕсли;
            Литералы.Добавить(Длина);
        КонецЦикла;
        Для Индекс = 0 По 31 Цикл
            Расстояния.Добавить(5);
        КонецЦикла;
    Иначе
        КоличествоЛитералов = БитыДефлейт(Контекст, 5) + 257;
        КоличествоРасстояний = БитыДефлейт(Контекст, 5) + 1;
        КоличествоДлин = БитыДефлейт(Контекст, 4) + 4;
        Если КоличествоЛитералов > 286 Тогда
            ОшибкаКонтракта("zip.deflate", НСтр("ru='Недопустимое число литералов.'"));
        КонецЕсли;
        Порядок = СтрРазделить("16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15", ",");
        ДлиныКодов = Новый Массив;
        Для Индекс = 0 По 18 Цикл
            ДлиныКодов.Добавить(0);
        КонецЦикла;
        Для Индекс = 0 По КоличествоДлин - 1 Цикл
            ДлиныКодов[Число(Порядок[Индекс])] = БитыДефлейт(Контекст, 3);
        КонецЦикла;
        ДеревоДлин = ТаблицаХаффмана(ДлиныКодов);
        Длины = Новый Массив;
        Всего = КоличествоЛитералов + КоличествоРасстояний;
        Пока Длины.Количество() < Всего Цикл
            СимволКода = СимволДефлейт(Контекст, ДеревоДлин);
            Если СимволКода < 16 Тогда
                Длины.Добавить(СимволКода);
            Иначе
                ЗначениеДлины = 0;
                Если СимволКода = 16 Тогда
                    Если Длины.Количество() = 0 Тогда
                        ОшибкаКонтракта("zip.deflate", НСтр("ru='Повтор длины без предыдущего кода.'"));
                    КонецЕсли;
                    ЗначениеДлины = Длины[Длины.Количество() - 1];
                    Повторы = 3 + БитыДефлейт(Контекст, 2);
                ИначеЕсли СимволКода = 17 Тогда
                    Повторы = 3 + БитыДефлейт(Контекст, 3);
                ИначеЕсли СимволКода = 18 Тогда
                    Повторы = 11 + БитыДефлейт(Контекст, 7);
                Иначе
                    ОшибкаКонтракта("zip.deflate", НСтр("ru='Недопустимый повтор длины.'"));
                КонецЕсли;
                Если Длины.Количество() + Повторы > Всего Тогда
                    ОшибкаКонтракта("zip.deflate", НСтр("ru='Повтор выходит за границы дерева.'"));
                КонецЕсли;
                Для Индекс = 1 По Повторы Цикл
                    Длины.Добавить(ЗначениеДлины);
                КонецЦикла;
            КонецЕсли;
        КонецЦикла;
        Для Индекс = 0 По КоличествоЛитералов - 1 Цикл
            Литералы.Добавить(Длины[Индекс]);
        КонецЦикла;
        Для Индекс = КоличествоЛитералов По Всего - 1 Цикл
            Расстояния.Добавить(Длины[Индекс]);
        КонецЦикла;
    КонецЕсли;
    Если Литералы[256] = 0 Тогда
        ОшибкаКонтракта("zip.deflate", НСтр("ru='Нет кода окончания блока.'"));
    КонецЕсли;
    Возврат Новый Структура("literal,distance", ТаблицаХаффмана(Литералы), ТаблицаХаффмана(Расстояния));
КонецФункции
Процедура ПроверитьРазмерДефлейт(Поток, Начало, РазмерСжатого, ОжидаемыйРазмер)
    Контекст = Новый Структура("stream,start,size,consumed,bits,current,buffer,index,chunkSize", Поток, Начало, РазмерСжатого, 0, 0, 0, Неопределено, 0, 0);
    БазовыеДлины = СтрРазделить("3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258", ",");
    БитыДлин = СтрРазделить("0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0", ",");
    БазовыеРасстояния = СтрРазделить("1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577", ",");
    БитыРасстояний = СтрРазделить("0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13", ",");
    Получено = 0;
    Блоков = 0;
    Пока Истина Цикл
        Блоков = Блоков + 1;
        Если Блоков > 100000 Тогда
            ОшибкаКонтракта("zip.deflate", НСтр("ru='Превышено допустимое число блоков.'"));
        КонецЕсли;
        Последний = БитыДефлейт(Контекст, 1);
        Вид = БитыДефлейт(Контекст, 2);
        Если Вид = 0 Тогда
            Контекст.bits = 0;
            Длина = БитыДефлейт(Контекст, 16);
            Дополнение = БитыДефлейт(Контекст, 16);
            Если Длина + Дополнение <> 65535 Или Контекст.consumed + Длина > РазмерСжатого Тогда
                ОшибкаКонтракта("zip.deflate", НСтр("ru='Повреждён несжатый блок.'"));
            КонецЕсли;
            Получено = Получено + Длина;
            Контекст.consumed = Контекст.consumed + Длина;
            Контекст.index = 0;
            Контекст.chunkSize = 0;
        ИначеЕсли Вид = 1 Или Вид = 2 Тогда
            Деревья = ДеревьяДефлейт(Контекст, Вид);
            Пока Истина Цикл
                Код = СимволДефлейт(Контекст, Деревья.literal);
                Если Код < 256 Тогда
                    Получено = Получено + 1;
                ИначеЕсли Код = 256 Тогда
                    Прервать;
                Иначе
                    Если Код > 285 Тогда
                        ОшибкаКонтракта("zip.deflate", НСтр("ru='Зарезервированный код длины.'"));
                    КонецЕсли;
                    Индекс = Код - 257;
                    Длина = Число(БазовыеДлины[Индекс]) + БитыДефлейт(Контекст, Число(БитыДлин[Индекс]));
                    КодРасстояния = СимволДефлейт(Контекст, Деревья.distance);
                    Если КодРасстояния > 29 Тогда
                        ОшибкаКонтракта("zip.deflate", НСтр("ru='Зарезервированный код расстояния.'"));
                    КонецЕсли;
                    Расстояние = Число(БазовыеРасстояния[КодРасстояния]) + БитыДефлейт(Контекст, Число(БитыРасстояний[КодРасстояния]));
                    Если Расстояние > Получено Тогда
                        ОшибкаКонтракта("zip.deflate", НСтр("ru='Ссылка DEFLATE за начало данных.'"));
                    КонецЕсли;
                    Получено = Получено + Длина;
                КонецЕсли;
                Если Получено > ОжидаемыйРазмер Тогда
                    ОшибкаКонтракта("zip.deflate", НСтр("ru='Фактический размер распаковки больше объявленного.'"));
                КонецЕсли;
            КонецЦикла;
        Иначе
            ОшибкаКонтракта("zip.deflate", НСтр("ru='Зарезервированный тип блока.'"));
        КонецЕсли;
        Если Получено > ОжидаемыйРазмер Тогда
            ОшибкаКонтракта("zip.deflate", НСтр("ru='Превышен размер выхода.'"));
        КонецЕсли;
        Если Последний = 1 Тогда
            Прервать;
        КонецЕсли;
    КонецЦикла;
    Если Получено <> ОжидаемыйРазмер Или Контекст.consumed <> РазмерСжатого Тогда
        ОшибкаКонтракта("zip.deflate", НСтр("ru='Размеры входа и выхода DEFLATE не согласованы.'"));
    КонецЕсли;
КонецПроцедуры
Функция ХешЗначенияЗагрузки(Значение)
    НачалоЗамера = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка Результат = ХешЗначенияЗагрузкиБезЗамера(Значение);
    Исключение УчестьТехническийЗамер("hash", НачалоЗамера, Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("hash", НачалоЗамера);
    Возврат Результат;
КонецФункции
Функция ХешЗначенияЗагрузкиБезЗамера(Значение)
    Хеш = Новый ХешированиеДанных(ХешФункция.SHA256); Хеш.Добавить(КаноническийКлюч(Значение));
    Возврат НРег(ПолучитьHexСтрокуИзДвоичныхДанных(Хеш.ХешСумма));
КонецФункции
Функция КаталогПарыЗагрузки(Каталог, Источник, Приемник)
    Если ПустаяСтрока(Каталог) Тогда ОшибкаКонтракта("load.store", НСтр("ru='Укажите устойчивый рабочий каталог загрузки.'")); КонецЕсли;
    Возврат Каталог + "/" + Источник + "-" + Приемник;
КонецФункции
Функция ОткрытьХранилищеЗагрузки(Каталог, Источник, Приемник)
    Путь = КаталогПарыЗагрузки(Каталог, Источник, Приемник); СоздатьКаталог(Путь);
    ФайлБлокировки = Новый Файл(Путь + "/load.lock");
    Поток = Новый ФайловыйПоток(ФайлБлокировки.ПолноеИмя, ?(ФайлБлокировки.Существует(), РежимОткрытияФайла.Открыть, РежимОткрытияФайла.СоздатьНовый), ДоступКФайлу.ЧтениеИЗапись);
    Возврат Новый Структура("directory,lock", Путь, Поток);
КонецФункции
Функция ПрочитатьПоследнююКартуЗагрузки(Каталог, Источник, Приемник)
    Метрика054 = НачатьМетрикуЗагрузки("mapping");
    Попытка Результат = ПрочитатьПоследнююКартуЗагрузкиБезПрофилирования(Каталог, Источник, Приемник);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "mappingScan", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "mappingScan");
    Возврат Результат;
КонецФункции
Функция ПрочитатьПоследнююКартуЗагрузкиБезПрофилирования(Каталог, Источник, Приемник)
    Карта = Новый Структура("formatVersion,revision,sourceParticipantId,targetParticipantId,entries", 1, 1, Источник, Приемник, Новый Массив);
    Поколение = 0;
    Для Каждого ФайлКарты Из НайтиФайлы(Каталог, "map-*.json") Цикл
        Текущая = ПрочитатьФайлКонтракта("mappings", ФайлКарты.ПолноеИмя); ПроверитьНаправление(Текущая, Источник, Приемник);
        Если Поле(Текущая, "revision") > Поколение Тогда Карта = Текущая; Поколение = Поле(Текущая, "revision"); КонецЕсли;
    КонецЦикла;
    Возврат Новый Структура("mapping,generation", Карта, Поколение);
КонецФункции
Функция ПрочитатьЗаписьЖурнала(Каталог, Вид, Идентификатор)
    Метрика054 = НачатьМетрикуЗагрузки("journal");
    Попытка Результат = ПрочитатьЗаписьЖурналаБезПрофилирования(Каталог, Вид, Идентификатор);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "journalRead", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "journalRead");
    Возврат Результат;
КонецФункции
Функция ПрочитатьЗаписьЖурналаБезПрофилирования(Каталог, Вид, Идентификатор)
    ФайлЗаписи = Новый Файл(Каталог + "/" + Вид + "-" + Идентификатор + ".json");
    Если Не ФайлЗаписи.Существует() Тогда Возврат Неопределено; КонецЕсли;
    Оболочка = ЗначениеИзJSON(ПрочитатьТекстФайла(ФайлЗаписи.ПолноеИмя, ЛимитыФормата().partBytes));
    Если Поле(Оболочка, "formatVersion") = 2 Тогда
        Оболочка = ПрочитатьЧастиЖурнала(ФайлЗаписи.ПолноеИмя, Оболочка);
    КонецЕсли;
    Если Поле(Оболочка, "formatVersion") <> 1 Или Поле(Оболочка, "hash") <> ХешЗначенияЗагрузки(Поле(Оболочка, "data")) Тогда
        ОшибкаКонтракта("load.journal", НСтр("ru='Рабочая запись журнала повреждена. Автоматический повтор запрещён.'"));
    КонецЕсли;
    Возврат Поле(Оболочка, "data");
КонецФункции
Процедура ЗаписатьЗаписьЖурнала(Каталог, Вид, Идентификатор, Данные)
    Метрика054 = НачатьМетрикуЗагрузки("journal");
    ВидЗамера054 = ?(СтрРазделить("plan,intent,prepared,done,rollback,result", ",").Найти(Вид) <> Неопределено, "journal." + Вид, "journal.other");
    Попытка ЗаписатьЗаписьЖурналаБезПрофилирования(Каталог, Вид, Идентификатор, Данные);
    Исключение УчестьТехническийЗамер(ВидЗамера054, Метрика054.started, Истина); ЗакончитьМетрикуЗагрузки(Метрика054, "journalWrite", Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер(ВидЗамера054, Метрика054.started);
    ЗакончитьМетрикуЗагрузки(Метрика054, "journalWrite");
КонецПроцедуры
Процедура ЗаписатьЗаписьЖурналаБезПрофилирования(Каталог, Вид, Идентификатор, Данные)
    Старое = ПрочитатьЗаписьЖурнала(Каталог, Вид, Идентификатор);
    Если Старое <> Неопределено Тогда
        Если Не ТочноРавныПереносимыеЗначения(Старое, Данные) Тогда ОшибкаКонтракта("load.journal", НСтр("ru='Рабочая запись уже существует с другим содержимым.'")); КонецЕсли;
        Возврат;
    КонецЕсли;
    Оболочка = Новый Структура("formatVersion,hash,data", 1, ХешЗначенияЗагрузки(Данные), Данные);
    Текст = JSONИзЗначения(Оболочка);
    Двоичные = ПолучитьДвоичныеДанныеИзСтроки(Текст, КодировкаТекста.UTF8);
    Путь = Каталог + "/" + Вид + "-" + Идентификатор + ".json";
    Лимиты = ЛимитыФормата();
    Если СтрДлина(Текст) <= Лимиты.jsonBytes И Двоичные.Размер() <= Лимиты.partBytes Тогда
        ОпубликоватьНовыйТекстЗагрузки(Путь, Текст);
    Иначе
        ЗаписатьЧастиЖурнала(Путь, Двоичные);
    КонецЕсли;
КонецПроцедуры
Процедура ЗаписатьЧастиЖурнала(Путь, Двоичные)
    Лимиты = ЛимитыФормата();
    Если Двоичные.Размер() > Лимиты.entries * Лимиты.jsonBytes Тогда
        ОшибкаКонтракта("load.journal.size", НСтр("ru='Превышено допустимое число частей записи журнала.'"));
    КонецЕсли;
    ИдентификаторЧастей = НРег(Строка(Новый УникальныйИдентификатор));
    КаталогЧастей = Путь + ".parts-" + ИдентификаторЧастей;
    СоздатьКаталог(КаталогЧастей);
    Части = Новый Массив;
    Источник = Двоичные.ОткрытьПотокДляЧтения();
    Попытка
        Осталось = Двоичные.Размер();
        Пока Осталось > 0 Цикл
            Размер = Мин(Осталось, Лимиты.jsonBytes);
            Буфер = Новый БуферДвоичныхДанных(Размер);
            Если Источник.Прочитать(Буфер, 0, Размер) <> Размер Тогда
                ОшибкаКонтракта("load.journal", НСтр("ru='Не удалось сформировать часть записи журнала.'"));
            КонецЕсли;
            ПутьЧасти = КаталогЧастей + "/" + XMLСтрока(Части.Количество() + 1) + ".bin";
            Приемник = Новый ФайловыйПоток(ПутьЧасти, РежимОткрытияФайла.СоздатьНовый, ДоступКФайлу.Запись);
            Попытка
                Приемник.Записать(Буфер, 0, Размер);
                Приемник.СброситьБуферы();
            Исключение
                Приемник.Закрыть();
                ВызватьИсключение;
            КонецПопытки;
            Приемник.Закрыть();
            Части.Добавить(ХешФайла(ПутьЧасти));
            Осталось = Осталось - Размер;
        КонецЦикла;
    Исключение
        Источник.Закрыть();
        ВызватьИсключение;
    КонецПопытки;
    Источник.Закрыть();
    // Пока нет описателя, незаконченная запись не видна чтению и восстановлению.
    Описание = Новый Структура("formatVersion,partsId,parts", 2, ИдентификаторЧастей, Части);
    ОпубликоватьНовыйТекстЗагрузки(Путь, JSONИзЗначения(Описание));
КонецПроцедуры
Функция ПрочитатьЧастиЖурнала(Путь, Описание)
    Лимиты = ЛимитыФормата();
    Части = Поле(Описание, "parts");
    Если ТипЗнч(Части) <> Тип("Массив") Или Части.Количество() < 2 Или Части.Количество() > Лимиты.entries Тогда
        ОшибкаКонтракта("load.journal", НСтр("ru='Некорректный описатель частей журнала. Автоматический повтор запрещён.'"));
    КонецЕсли;
    КаталогЧастей = Путь + ".parts-" + ПроверенныйUUIDПроекта(Поле(Описание, "partsId"));
    Поток = Новый ПотокВПамяти;
    Попытка
        Для Индекс = 0 По Части.Количество() - 1 Цикл
            ФайлЧасти = Новый Файл(КаталогЧастей + "/" + XMLСтрока(Индекс + 1) + ".bin");
            Если Не ФайлЧасти.Существует() Или ФайлЧасти.ЭтоКаталог() Тогда
                ОшибкаКонтракта("load.journal", НСтр("ru='Часть записи журнала отсутствует. Автоматический повтор запрещён.'"));
            КонецЕсли;
            Размер = ФайлЧасти.Размер();
            Если Размер < 1 Или Размер > Лимиты.jsonBytes Или (Индекс < Части.Количество() - 1 И Размер <> Лимиты.jsonBytes) Тогда
                ОшибкаКонтракта("load.journal", НСтр("ru='Неверный размер части записи журнала. Автоматический повтор запрещён.'"));
            КонецЕсли;
            ДанныеЧасти = Новый ДвоичныеДанные(ФайлЧасти.ПолноеИмя);
            Хеш = Новый ХешированиеДанных(ХешФункция.SHA256);
            Хеш.Добавить(ДанныеЧасти);
            Если ДанныеЧасти.Размер() <> Размер Или НРег(ПолучитьHexСтрокуИзДвоичныхДанных(Хеш.ХешСумма)) <> Части[Индекс] Тогда
                ОшибкаКонтракта("load.journal", НСтр("ru='Часть записи журнала повреждена. Автоматический повтор запрещён.'"));
            КонецЕсли;
            Буфер = ПолучитьБуферДвоичныхДанныхИзДвоичныхДанных(ДанныеЧасти);
            Поток.Записать(Буфер, 0, Размер);
        КонецЦикла;
    Исключение
        Поток.Закрыть();
        ВызватьИсключение;
    КонецПопытки;
    Двоичные = Поток.ЗакрытьИПолучитьДвоичныеДанные();
    // Размер ограничен для каждого файла. Правила разбора внутреннего JSON прежние.
    Возврат РазобратьТекстJSON(ПолучитьСтрокуИзДвоичныхДанных(Двоичные, КодировкаТекста.UTF8));
КонецФункции
Функция СнимокОбъектаЗагрузки(Ссылка, Имена)
    Метрика054 = НачатьМетрикуЗагрузки("shared");
    Попытка Результат = СнимокОбъектаЗагрузкиБезПрофилирования(Ссылка, Имена);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "targetSnapshot", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "targetSnapshot");
    Возврат Результат;
КонецФункции
Функция СнимокОбъектаЗагрузкиБезПрофилирования(Ссылка, Имена)
    Объект = Ссылка.ПолучитьОбъект();
    Если Объект = Неопределено Тогда Возврат Новый Структура("exists,version,fields", Ложь, Новый Структура("kind", "Undefined"), Новый Соответствие); КонецЕсли;
    Поля = Новый Соответствие;
    Для Каждого Имя Из Имена Цикл Поля.Вставить(Имя, НормализоватьЗначение(Объект[Имя])); КонецЦикла;
    Возврат Новый Структура("exists,version,fields", Истина, НормализоватьЗначение(Объект.ВерсияДанных), Поля);
КонецФункции
Функция СсылкаНазначенияЗагрузки(Назначение)
    Метрика054 = НачатьМетрикуЗагрузки("shared");
    Попытка Результат = СсылкаНазначенияЗагрузкиБезПрофилирования(Назначение);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "referenceResolve", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "referenceResolve");
    Возврат Результат;
КонецФункции
Функция СсылкаНазначенияЗагрузкиБезПрофилирования(Назначение)
    Возврат МенеджерСсылочногоТипа(Поле(Назначение, "type")).ПолучитьСсылку(Новый УникальныйИдентификатор(Поле(Назначение, "uuid")));
КонецФункции
Функция ЗаписатьКартуЗагрузки(План, Соответствия, РабочаяКарта = Неопределено)
    Метрика054 = НачатьМетрикуЗагрузки("mapping");
    Попытка Результат = ЗаписатьКартуЗагрузкиБезПрофилирования(План, Соответствия, РабочаяКарта);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "mappingWrite", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "mappingWrite");
    Возврат Результат;
КонецФункции
Функция ЗаписатьКартуЗагрузкиБезПрофилирования(План, Соответствия, РабочаяКарта = Неопределено)
    НачалоСлияния054 = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Если РабочаяКарта = Неопределено Тогда Текущее = ПрочитатьПоследнююКартуЗагрузки(План.directory, План.source, План.target);
    Иначе Текущее = РабочаяКарта; КонецЕсли;
    Изменено = Ложь;
    // Не менять проверенный снимок до успешной публикации новой ревизии.
    Карта = Новый Соответствие;
    Для Каждого ПараКарты Из Текущее.mapping Цикл Карта.Вставить(ПараКарты.Ключ, ПараКарты.Значение); КонецЦикла;
    Индекс = Поле(Текущее, "entryIndex054");
    Если Индекс = Неопределено Тогда
        Индекс = Новый Соответствие;
        Для Каждого Запись Из Поле(Карта, "entries") Цикл Индекс.Вставить(КлючСсылкиСопоставления(Поле(Запись, "source")), Запись); КонецЦикла;
        Если РабочаяКарта <> Неопределено Тогда РабочаяКарта.Вставить("entryIndex054", Индекс); КонецЕсли;
    КонецЕсли;
    Изменения054 = Новый Соответствие;
    Для Каждого Запись Из Соответствия Цикл
        Ключ = КлючСсылкиСопоставления(Поле(Запись, "source")); Старое = Изменения054.Получить(Ключ);
        Если Старое = Неопределено Тогда Старое = Индекс.Получить(Ключ); КонецЕсли;
        Если Старое <> Неопределено И ЕстьПоле(Старое, "accountingApproval") И Не ЕстьПоле(Запись, "accountingApproval")
            И ТочноРавныПереносимыеЗначения(Поле(Старое, "target"), Поле(Запись, "target")) Тогда
            Запись = КопияДокументаПроекта(Запись); Запись.Вставить("accountingApproval", Поле(Старое, "accountingApproval"));
        КонецЕсли;
        Если Старое <> Неопределено И Не ТочноРавныПереносимыеЗначения(Поле(Старое, "target"), Поле(Запись, "target")) Тогда
            РучнойUUID = Поле(План.manual, Ключ, "");
            Если ПустаяСтрока(РучнойUUID) Или НРег(РучнойUUID) <> Поле(Поле(Запись, "target"), "uuid") Тогда
                ОшибкаКонтракта("load.mapping", НСтр("ru='Новая цель противоречит устойчивой карте и не подтверждена ручным решением.'"));
            КонецЕсли;
        КонецЕсли;
        Если Старое = Неопределено Или Не ТочноРавныПереносимыеЗначения(Старое, Запись) Тогда Изменено = Истина; КонецЕсли;
        // Принятый снимок принадлежит хранилищу. Не оставляем в нём
        // изменяемые структуры вызывающей стороны; контракт записи содержит
        // скаляры и две идентичности со скалярными полями.
        Копия054 = Новый Соответствие;
        Для Каждого Поле054 Из Запись Цикл
            Если Поле054.Ключ = "source" Или Поле054.Ключ = "target" Тогда
                Идентичность054 = Новый Соответствие;
                Для Каждого Часть054 Из Поле054.Значение Цикл Идентичность054.Вставить(Часть054.Ключ, Часть054.Значение); КонецЦикла;
                Копия054.Вставить(Поле054.Ключ, Идентичность054);
            Иначе Копия054.Вставить(Поле054.Ключ, Поле054.Значение); КонецЕсли;
        КонецЦикла;
        Изменения054.Вставить(Ключ, Копия054);
    КонецЦикла;
    Если Не Изменено И Текущее.generation > 0 Тогда УчестьТехническийЗамер("mappingMerge", НачалоСлияния054); Возврат План.directory + "/map-" + XMLСтрока(Текущее.generation) + ".json"; КонецЕсли;
    Карта.Вставить("entries", Новый Массив);
    Для Каждого Пара Из Индекс Цикл
        Новая054 = Изменения054.Получить(Пара.Ключ);
        Карта["entries"].Добавить(?(Новая054 = Неопределено, Пара.Значение, Новая054));
    КонецЦикла;
    Для Каждого Пара Из Изменения054 Цикл Если Индекс.Получить(Пара.Ключ) = Неопределено Тогда Карта["entries"].Добавить(Пара.Значение); КонецЕсли; КонецЦикла;
    УчестьТехническийЗамер("mappingMerge", НачалоСлияния054);
    Карта.Вставить("revision", Текущее.generation + 1); НачалоПроверки054 = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка ПроверитьКоллизииЦелейСоответствий(Карта); ПроверитьКонтракт("mappings", Карта);
    Исключение УчестьТехническийЗамер("mappingValidation", НачалоПроверки054, Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("mappingValidation", НачалоПроверки054);
    Путь = План.directory + "/map-" + XMLСтрока(Карта["revision"]) + ".json";
    НачалоЗаписи054 = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка ОпубликоватьНовыйТекстЗагрузки(Путь, JSONИзЗначения(Карта));
    Исключение УчестьТехническийЗамер("mappingRevisionWrite", НачалоЗаписи054, Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("mappingRevisionWrite", НачалоЗаписи054);
    Если РабочаяКарта <> Неопределено Тогда
        Для Каждого Пара Из Изменения054 Цикл Индекс.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
        РабочаяКарта.mapping = Карта; РабочаяКарта.generation = Поле(Карта, "revision");
    КонецЕсли;
    Возврат Путь;
КонецФункции
Процедура ОпубликоватьНовыйТекстЗагрузки(Путь, Текст)
    Файл = Новый Файл(Путь);
    Если Файл.Существует() Тогда ОшибкаКонтракта("load.exists", НСтр("ru='Неизменяемая запись уже существует. Замена запрещена.'")); КонецЕсли;
    Временный = Путь + ".tmp-" + Строка(Новый УникальныйИдентификатор);
    ЗаписатьНовыйТекстФайла(Временный, Текст); ПереместитьФайл(Временный, Путь);
КонецПроцедуры
Функция ПрочитатьПланЗагрузки(Путь, Источник, Приемник) Экспорт
    Метрика054 = НачатьМетрикуЗагрузки("validate");
    Попытка Результат = ПрочитатьПланЗагрузкиБезПрофилирования(Путь, Источник, Приемник);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "planRead", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "planRead");
    Возврат Результат;
КонецФункции
Функция ПрочитатьПланЗагрузкиБезПрофилирования(Путь, Источник, Приемник)
    ФайлПлана = Новый Файл(Путь); Имя = ФайлПлана.Имя;
    Если Не СтрПодобнаПоРегулярномуВыражению(Имя, "^plan-[0-9a-f-]{36}\.json$") Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Укажите сохранённый план загрузки.'")); КонецЕсли;
    Данные = ПрочитатьЗаписьЖурнала(ФайлПлана.Путь, "plan", Сред(Имя, 6, 36));
    План = ПланИзДанныхNext(Данные);
    Если План.source <> Источник Или План.target <> Приемник Или План.planFile <> Путь Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Сохранённый план имеет другую пару или путь.'")); КонецЕсли;
    Возврат План;
КонецФункции
Функция ИндексОперацийЗагрузки(План)
    Индекс = Новый Соответствие;
    Для Каждого Операция Из План.operations Цикл Индекс.Вставить(Операция.key, Операция); КонецЦикла;
    Возврат Индекс;
КонецФункции
Процедура ПроверитьСохраненныйПланЗагрузки(План)
    Метрика054 = НачатьМетрикуЗагрузки("validate");
    Попытка ПроверитьСохраненныйПланЗагрузкиБезПрофилирования(План);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "planValidation", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "planValidation");
КонецПроцедуры
Процедура ПроверитьСохраненныйПланЗагрузкиБезПрофилирования(План)
    Сохраненный = ПрочитатьПланЗагрузки(План.planFile, План.source, План.target);
    Если Не ТочноРавныПереносимыеЗначения(План, Сохраненный) Тогда
        ОшибкаКонтракта("load.plan.saved", НСтр("ru='Переданный план отличается от сохранённого. Откройте исходный план или выполните новую подготовку; изменение подтверждённого состава запрещено.'"));
    КонецЕсли;
КонецПроцедуры
Процедура ПроверитьОснованиеПланаЗагрузки(План)
    Метрика054 = НачатьМетрикуЗагрузки("validate");
    Попытка ПроверитьОснованиеПланаЗагрузкиБезПрофилирования(План);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "planBasisValidation", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "planBasisValidation");
КонецПроцедуры
Процедура ПроверитьОснованиеПланаЗагрузкиБезПрофилирования(План)
    Основание = ПрочитатьОснованиеПакета(План.path, План.source, План.target, План.mapPath, План.rulesPath, План.signature);
    Если Не ПустаяСтрока(План.mode) Тогда Для Каждого Правило Из Поле(Основание.rules, "objects") Цикл Правило.Вставить("writeMode", План.mode); КонецЦикла; КонецЕсли;
    Если Не ТочноРавныПереносимыеЗначения(Основание.rules, План.rules) Или СнимокМетаданныхЗагрузки(План.rules) <> План.schemaHash Тогда
        ОшибкаКонтракта("load.changed", НСтр("ru='Правила или метаданные изменились после подготовки плана.'"));
    КонецЕсли;
    Источники = Новый Соответствие;
    Для Каждого Запись Из Основание.rows Цикл Источники.Вставить(КлючСсылкиСопоставления(Запись.identity), Запись); КонецЦикла;
    Для Каждого Запись Из Основание.constants Цикл Источники.Вставить("constant:" + Поле(Запись.rule, "ruleId"), Запись); КонецЦикла;
    ПроверитьНезависимыеОперацииNext(План, Основание);
    Разрешенные = НазначенияПланаЗагрузки(План);
    ПроверитьАктуальностьСовместимостиСчетовПлана(План, Разрешенные);
    Для Каждого Операция Из План.operations Цикл
        ПроверитьОтсутствиеЗаписиСтруктурыУчета(Операция);
        Если Поле(Операция, "kind", "") = "independent" Тогда Продолжить; КонецЕсли;
        Если СтрРазделить("skip,blocked,noop,create,update", ",").Найти(Операция.action) = Неопределено Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Неизвестное действие плана.'")); КонецЕсли;
        Если Операция.action <> "create" И Операция.action <> "update" Тогда Продолжить; КонецЕсли;
        Источник = Источники.Получить(Операция.key);
        Если Источник = Неопределено Или Не ТочноРавныПереносимыеЗначения(Источник.fields, Операция.sourceFields)
            Или Не ТочноРавныПереносимыеЗначения(Источник.rule, Операция.rule) Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Состав операции не соответствует исходному пакету и правилам.'")); КонецЕсли;
        ПроверитьНаборыОперацииNext(Операция, Источник, План);
        Если Поле(Операция.target, "type") <> Поле(Источник.rule, "targetType") Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Целевой тип операции изменён.'")); КонецЕсли;
        Режим = Поле(Операция.rule, "writeMode");
        Если ТолькоДвиженияNext(Операция) Тогда
            Если Операция.action <> "update" Или Операция.after.Количество() <> 0 Или Операция.sets.Количество() = 0 Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Некорректная операция записи только движений.'")); КонецЕсли;
            Продолжить;
        КонецЕсли;
        Если (Операция.action = "create" И СтрРазделить("createOrUpdate,createOnly", ",").Найти(Режим) = Неопределено)
            Или (Операция.action = "update" И СтрРазделить("createOrUpdate,updateOnly,fillEmpty", ",").Найти(Режим) = Неопределено) Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Действие не разрешено режимом правила.'")); КонецЕсли;
        После = ПоляНазначенияЗагрузки(Операция.sourceFields, Операция.rule, План.rules, Разрешенные, Операция.before, Операция.action = "create");
        Если Не ТочноРавныПереносимыеЗначения(После, Операция.after) Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Значения операции не соответствуют подтверждаемому правилу.'")); КонецЕсли;
    КонецЦикла;
    ПроверитьКонфликтыНаборовNext(План);
    Для Каждого Операция Из План.operations Цикл Если Операция.action = "blocked" Тогда ОшибкаКонтракта("load.plan", Операция.reason); КонецЕсли; КонецЦикла;
КонецПроцедуры
Функция СовпадаетСнимокЗагрузки(Операция, Снимок)
    Метрика054 = НачатьМетрикуЗагрузки("recovery");
    Попытка Результат = СовпадаетСнимокЗагрузкиБезПрофилирования(Операция, Снимок);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "snapshotCompare", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "snapshotCompare");
    Возврат Результат;
КонецФункции
Функция СовпадаетСнимокЗагрузкиБезПрофилирования(Операция, Снимок)
    Возврат ТочноРавныПереносимыеЗначения(СнимокОперацииЗагрузки(Операция), Снимок);
КонецФункции
Функция ПроверитьВосстановлениеЕдиницы(План, Единица, Идентификатор, Индекс)
    Метрика054 = НачатьМетрикуЗагрузки("recovery");
    Попытка Результат = ПроверитьВосстановлениеЕдиницыБезПрофилирования(План, Единица, Идентификатор, Индекс);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "recoveryCheck", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "recoveryCheck");
    Возврат Результат;
КонецФункции
Функция ПроверитьВосстановлениеЕдиницыБезПрофилирования(План, Единица, Идентификатор, Индекс)
    Намерение = ПрочитатьЗаписьЖурнала(План.directory, "intent", Идентификатор);
    Если Намерение = Неопределено Тогда Возврат "new"; КонецЕсли;
    Если Поле(Намерение, "planId") <> План.planId Тогда ОшибкаКонтракта("load.intent", НСтр("ru='Намерение относится к другому плану.'")); КонецЕсли;
    Завершение = ПрочитатьЗаписьЖурнала(План.directory, "done", Идентификатор);
    Подготовленные = Новый Массив;
    Если Завершение <> Неопределено Тогда Подготовленные.Добавить(Завершение);
    Иначе
        Для Каждого ФайлПодготовки Из НайтиФайлы(План.directory, "prepared-" + Идентификатор + "-*.json") Цикл
            Подготовленные.Добавить(ПрочитатьЗаписьЖурнала(План.directory, "prepared", Сред(ФайлПодготовки.Имя, 10, СтрДлина(ФайлПодготовки.Имя) - 14)));
        КонецЦикла;
    КонецЕсли;
    Для Каждого Подготовленное Из Подготовленные Цикл
        Совпадает = Истина; Доказуемо = Истина;
        Для Каждого Запись Из Поле(Подготовленное, "snapshots") Цикл
            Операция = Индекс.Получить(Поле(Запись, "key")); Снимок = Поле(Запись, "snapshot");
            Текущий = СнимокОперацииЗагрузки(Операция);
            Если Операция.action = "create" И Завершение = Неопределено Тогда
                Если Не Текущий.exists Тогда Совпадает = Ложь; КонецЕсли;
                // Версия нового объекта может отличаться между сеансами, но весь
                // переносимый и сохраняемый состав обязан совпасть с prepared.
                Для Каждого ИмяСнимка Из СтрРазделить("fields,sets,preservedSets,preservedFields", ",") Цикл
                    Если Не ТочноРавныПереносимыеЗначения(Поле(Текущий, ИмяСнимка), Поле(Снимок, ИмяСнимка)) Тогда Совпадает = Ложь; КонецЕсли;
                КонецЦикла;
            ИначеЕсли Не ТочноРавныПереносимыеЗначения(Текущий, Снимок) Тогда Совпадает = Ложь; КонецЕсли;
            Если Завершение = Неопределено И Операция.action = "update" И ТочноРавныПереносимыеЗначения(Поле(Операция.before, "version"), Поле(Снимок, "version")) Тогда
                Если Не ТолькоДвиженияNext(Операция) Или ТочноРавныПереносимыеЗначения(Операция.before, Снимок) Тогда Доказуемо = Ложь; КонецЕсли;
            КонецЕсли;
        КонецЦикла;
        Если Совпадает И Доказуемо Тогда
            Если Завершение = Неопределено Тогда
                Актуальные = Новый Массив;
                Для Каждого Ключ Из Единица Цикл Операция = Индекс.Получить(Ключ); Актуальные.Добавить(Новый Структура("key,snapshot", Ключ, СнимокОперацииЗагрузки(Операция))); КонецЦикла;
                ЗаписатьЗаписьЖурнала(План.directory, "done", Идентификатор, Новый Структура("snapshots", Актуальные));
            КонецЕсли;
            Возврат "committed";
        КонецЕсли;
        Если Завершение <> Неопределено Тогда ОшибкаКонтракта("load.changed", НСтр("ru='Ранее записанная цель изменилась или исчезла. Повтор по старому результату запрещён.'")); КонецЕсли;
    КонецЦикла;
    Для Каждого Ключ Из Единица Цикл
        Операция = Индекс.Получить(Ключ);
        Если Не СовпадаетСнимокЗагрузки(Операция, Операция.before) Тогда ОшибкаКонтракта("load.ambiguous", НСтр("ru='Исход транзакции неоднозначен. Автоматический повтор заблокирован.'")); КонецЕсли;
    КонецЦикла;
    Возврат "retry";
КонецФункции
Функция ЗначениеНазначенияЗаписи(Узел, Правила)
    Метрика054 = НачатьМетрикуЗагрузки("write");
    Попытка Результат = ЗначениеНазначенияЗаписиБезПрофилирования(Узел, Правила);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "valueDeserialize", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "valueDeserialize");
    Возврат Результат;
КонецФункции
Функция ЗначениеНазначенияЗаписиБезПрофилирования(Узел, Правила)
    Если Поле(Узел, "kind") = "Ref" Тогда Возврат СсылкаНазначенияЗагрузки(Узел); КонецЕсли;
    // after содержит уже целевые типы и имена Enum; повторное применение карты источника не требуется.
    ПустыеПравила = Новый Структура("objects", Новый Массив);
    Возврат РазрешитьЗначениеПакета(Узел, Новый Соответствие, ПустыеПравила).value;
КонецФункции
Процедура ПроверитьСвязиЕдиницыЗагрузки(План, Единица, Индекс)
    Метрика054 = НачатьМетрикуЗагрузки("write");
    Попытка ПроверитьСвязиЕдиницыЗагрузкиБезПрофилирования(План, Единица, Индекс);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "dependencyCheck", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "dependencyCheck");
КонецПроцедуры
Процедура ПроверитьСвязиЕдиницыЗагрузкиБезПрофилирования(План, Единица, Индекс)
    Для Каждого Связь Из План.bindings Цикл
        Ключ = КлючСсылкиСопоставления(Поле(Связь, "source"));
        Если Единица.Найти(Ключ) <> Неопределено Тогда Продолжить; КонецЕсли;
        Нужна = Ложь;
        Для Каждого КлючОперации Из Единица Цикл Если Индекс.Получить(КлючОперации).dependencies.Найти(Ключ) <> Неопределено Тогда Нужна = Истина; КонецЕсли; КонецЦикла;
        Если Не Нужна Тогда Продолжить; КонецЕсли;
        Ожидаемое = Поле(Связь, "before");
        Для Номер = 0 По План.units.Количество() - 1 Цикл
            Если План.units[Номер].Найти(Ключ) = Неопределено Тогда Продолжить; КонецЕсли;
            ЗаписьРезультата = ПрочитатьЗаписьЖурнала(План.directory, "done", План.planId + "-" + XMLСтрока(Номер));
            Если ЗаписьРезультата <> Неопределено Тогда
                Для Каждого Запись Из Поле(ЗаписьРезультата, "snapshots") Цикл
                    Если Поле(Запись, "key") = Ключ Тогда
                        ПолныйСнимок = Поле(Запись, "snapshot");
                        // Ссылка зависит от состояния объекта. Наборы проверяются своей операцией,
                        // их поля полного снимка нельзя сравнивать с объектным снимком связи.
                        Ожидаемое = Новый Структура("exists,version,fields", Поле(ПолныйСнимок, "exists"), Поле(ПолныйСнимок, "version"), Поле(ПолныйСнимок, "fields"));
                    КонецЕсли;
                КонецЦикла;
            КонецЕсли;
        КонецЦикла;
        Если Ожидаемое = Неопределено Или Не ТочноРавныПереносимыеЗначения(СнимокОбъектаЗагрузки(СсылкаНазначенияЗагрузки(Поле(Связь, "target")), Поле(Связь, "names")), Ожидаемое) Тогда
            ОшибкаКонтракта("load.dependency.changed", НСтр("ru='Целевая зависимость изменилась или не существует. Нужен новый анализ.'"));
        КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Функция СохранитьЕдиницуЗагрузки(План, Единица, Идентификатор, Индекс, ПробнаяОшибка = "")
    Метрика054 = НачатьМетрикуЗагрузки("write");
    Попытка Результат = СохранитьЕдиницуЗагрузкиБезПрофилирования(План, Единица, Идентификатор, Индекс, ПробнаяОшибка);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "unitTotal", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "unitTotal");
    Возврат Результат;
КонецФункции
Функция СохранитьЕдиницуЗагрузкиБезПрофилирования(План, Единица, Идентификатор, Индекс, ПробнаяОшибка = "")
    Намерение = Новый Структура("planId,planFile,keys", План.planId, План.planFile, Единица);
    ЗаписатьЗаписьЖурнала(План.directory, "intent", Идентификатор, Намерение);
    НачалоТранзакции054 = ТекущаяУниверсальнаяДатаВМиллисекундах(); ТранзакцияСЗамером054("transactionBegin");
    Попытка
        // Записываемые типы блокируются исключительным образом, зависимости — разделяемым.
        Блокировка = Новый БлокировкаДанных; Типы = Новый Соответствие;
        Для Каждого Связь Из План.bindings Цикл
            Имя = Поле(Поле(Связь, "target"), "type"); ОписаниеСсылочногоТипаВыгрузки(Имя); Типы.Вставить(Имя, Ложь);
        КонецЦикла;
        Для Каждого Ключ Из Единица Цикл
            Типы.Вставить(Поле(Индекс.Получить(Ключ).target, "type"), Истина);
            Для Каждого Набор Из Поле(Индекс.Получить(Ключ), "sets", Новый Массив) Цикл Если Поле(Набор, "role") = "registerSet" Тогда Типы.Вставить(Поле(Набор, "name"), Истина); КонецЕсли; КонецЦикла;
            Для Каждого Набор Из Поле(Индекс.Получить(Ключ).before, "preservedSets", Новый Массив) Цикл
                Если Поле(Набор, "role") = "registerSet" И Не ЕстьПоле(Типы, Поле(Набор, "name")) Тогда Типы.Вставить(Поле(Набор, "name"), Ложь); КонецЕсли;
            КонецЦикла;
        КонецЦикла;
        Сортировка = Новый ТаблицаЗначений; Сортировка.Колонки.Добавить("Имя", Новый ОписаниеТипов("Строка")); Сортировка.Колонки.Добавить("Запись", Новый ОписаниеТипов("Булево"));
        Для Каждого ПараТипа Из Типы Цикл СтрокаТипа = Сортировка.Добавить(); СтрокаТипа.Имя = ПараТипа.Ключ; СтрокаТипа.Запись = ПараТипа.Значение; КонецЦикла; Сортировка.Сортировать("Имя");
        Для Каждого СтрокаТипа Из Сортировка Цикл Блокировка.Добавить(СтрокаТипа.Имя).Режим = ?(СтрокаТипа.Запись, РежимБлокировкиДанных.Исключительный, РежимБлокировкиДанных.Разделяемый); КонецЦикла;
        Блокировка.Заблокировать();
        ПроверитьСвязиЕдиницыЗагрузки(План, Единица, Индекс);
        Для Каждого Ключ Из Единица Цикл
            Операция = Индекс.Получить(Ключ);
            Если Не СовпадаетСнимокЗагрузки(Операция, Операция.before) Тогда ОшибкаКонтракта("load.changed", НСтр("ru='Цель изменилась после подготовки плана.'")); КонецЕсли;
            Если ЕстьПоле(Операция.after, "Код") Тогда
                ИменаКода = Новый Массив; ИменаКода.Добавить("Код"); ЗначенияКода = Новый Массив; ЗначенияКода.Добавить(ЗначениеНазначенияЗаписи(Поле(Операция.after, "Код"), План.rules));
                Для Каждого Существующая Из КандидатыПоТочномуКлючу(ОписаниеСсылочногоТипаВыгрузки(Поле(Операция.target, "type")), ИменаКода, ЗначенияКода) Цикл
                    Если Существующая <> СсылкаНазначенияЗагрузки(Операция.target) Тогда ОшибкаКонтракта("load.code", НСтр("ru='Переданный код занят другой целью.'")); КонецЕсли;
                КонецЦикла;
                Для Каждого ДругойКлюч Из Единица Цикл
                    Другая = Индекс.Получить(ДругойКлюч);
                    Если ДругойКлюч <> Ключ И Поле(Другая.target, "type") = Поле(Операция.target, "type") И ЕстьПоле(Другая.after, "Код")
                        И ТочноРавныПереносимыеЗначения(Поле(Другая.after, "Код"), Поле(Операция.after, "Код")) Тогда ОшибкаКонтракта("load.code", НСтр("ru='В одной единице запланированы одинаковые коды разных целей.'")); КонецЕсли;
                КонецЦикла;
            КонецЕсли;
            Если Операция.action = "create" Или Операция.matchMethod = "businessKey" Или Операция.matchMethod = "uuid" Тогда
                Тест = НоваяСтрокаПакетногоСопоставления(Операция.source, Операция.sourceFields, "object", Операция.rule);
                ПодготовитьКлючиСтрокиПакета(Тест, НазначенияПланаЗагрузки(План), План.rules);
                Для НомерКлюча = 0 По Тест.keyRequests.Количество() - 1 Цикл
                    Если Не Тест.keyRequests[НомерКлюча].usable Тогда Продолжить; КонецЕсли;
                    Массив = Новый Массив; Массив.Добавить(Тест);
                    НайтиПорциюКлючейПакета(Массив, НомерКлюча, ОписаниеСсылочногоТипаВыгрузки(Поле(Операция.target, "type")), Новый Структура("queries,keyBatches", 0, 0));
                    Если Операция.action = "create" И Тест.keyRequests[НомерКлюча].candidates.Количество() > 0 Тогда ОшибкаКонтракта("load.race", НСтр("ru='После анализа появился кандидат. Создание отменено, пересчитайте план.'")); КонецЕсли;
                    Для Каждого Кандидат Из Тест.keyRequests[НомерКлюча].candidates Цикл
                        Если Кандидат <> СсылкаНазначенияЗагрузки(Операция.target) Тогда ОшибкаКонтракта("load.race", НСтр("ru='Состав кандидатов изменился после анализа.'")); КонецЕсли;
                    КонецЦикла;
                КонецЦикла;
            КонецЕсли;
        КонецЦикла;
        Записано = 0;
        Для Каждого Ключ Из Единица Цикл
            Операция = Индекс.Получить(Ключ);
            Если Поле(Операция, "kind", "") = "independent" Тогда
                ЗаписатьНезависимуюЗаписьNext(Операция, План); Записано = Записано + 1;
                Если ПробнаяОшибка = "during" Тогда ВызватьИсключение НСтр("ru='Синтетический сбой независимой записи.'"); КонецЕсли;
                Продолжить;
            КонецЕсли;
            Если Поле(Операция, "kind", "catalog") = "constant" Тогда
                ОписаниеКонстанты = ОписаниеКонстантыОбмена(Поле(Операция.target, "type"));
                НовоеЗначение = ЗначениеНазначенияЗаписи(Поле(Операция.after, "Значение"), План.rules);
                Если ОписаниеКонстанты.ПроверкаЗаполнения = ПроверкаЗаполнения.ВыдаватьОшибку И Не ЗначениеЗаполнено(НовоеЗначение) Тогда ОшибкаКонтракта("constant.required", НСтр("ru='Не заполнено обязательное значение константы.'")); КонецЕсли;
                УстановитьКонстантуСЗамером054(ОписаниеКонстанты.Имя, НовоеЗначение); Записано = Записано + 1;
                Если ПробнаяОшибка = "during" Тогда ВызватьИсключение НСтр("ru='Синтетический сбой внутри единицы'"); КонецЕсли;
                Продолжить;
            КонецЕсли;
            Ссылка = СсылкаНазначенияЗагрузки(Операция.target);
            Если ТолькоДвиженияNext(Операция) Тогда
                ЗаписатьДвиженияNext(Операция, План); Записано = Записано + 1;
                Если ПробнаяОшибка = "during" Тогда ВызватьИсключение НСтр("ru='Синтетический сбой внутри единицы'"); КонецЕсли;
                Продолжить;
            КонецЕсли;
            Если Операция.action = "create" Тогда
                Менеджер = МенеджерСсылочногоТипа(Поле(Операция.target, "type"));
                Объект = НовыйОбъектЗаписиNext(Менеджер, Операция); Объект.УстановитьСсылкуНового(Ссылка);
                Если Лев(Поле(Операция.target, "type"), 11) = "Справочник." И ПолитикаКодаЗагрузки(Операция.rule) = "generate" И Объект.Метаданные().ДлинаКода > 0 Тогда Объект.УстановитьНовыйКод(); КонецЕсли;
            Иначе Объект = Ссылка.ПолучитьОбъект(); КонецЕсли;
            Объект.ОбменДанными.Загрузка = Поле(Операция.rule, "useExchangeLoading", Ложь);
            ЗаполнитьРеквизитыСЗамером054(Объект, Операция, План);
            Если Операция.action = "create" И Лев(Поле(Операция.target, "type"), 9) = "Документ." И ПолитикаКодаЗагрузки(Операция.rule) = "generate" И Объект.Метаданные().ДлинаНомера > 0 Тогда Объект.УстановитьНовыйНомер(); КонецЕсли;
            Если Не Объект.ПроверитьЗаполнение() Тогда ОшибкаКонтракта("load.required", НСтр("ru='Проверка заполнения объекта не пройдена.'")); КонецЕсли;
            ЗаписатьОбъектИНаборыNext(Объект, Операция, План); Записано = Записано + 1;
            Если ПробнаяОшибка = "during" И Записано = 1 Тогда ВызватьИсключение НСтр("ru='Синтетический сбой внутри единицы'"); КонецЕсли;
        КонецЦикла;
        Снимки = Новый Массив;
        Для Каждого Ключ Из Единица Цикл
            Операция = Индекс.Получить(Ключ); Снимок = СнимокОперацииЗагрузки(Операция);
            Если Не Снимок.exists Тогда ОшибкаКонтракта("load.verify", НСтр("ru='Записанный объект не существует.'")); КонецЕсли;
            ПроверитьЗаписанныеНаборыNext(Операция, Снимок);
            ПроверитьСохранностьНаборовNext(Операция, Снимок);
            Для Каждого Пара Из Операция.after Цикл
                Если ТочноРавныПереносимыеЗначения(Пара.Значение, Поле(Снимок.fields, Пара.Ключ)) Тогда Продолжить; КонецЕсли;
                Если Поле(Операция, "kind", "") = "independent" Тогда
                    ОшибкаКонтракта("load.verify", СтрШаблон(НСтр("ru='Прикладная запись изменила ожидаемое значение. Единица отменена. Регистр %1, поле %2.%3, операция %4.'"),
                        Операция.target.type, Операция.target.type, Пара.Ключ, Операция.key));
                КонецЕсли;
                ОшибкаКонтракта("load.verify", НСтр("ru='Прикладная запись изменила ожидаемое значение. Единица отменена.'"));
            КонецЦикла;
            Снимки.Добавить(Новый Структура("key,snapshot", Ключ, Снимок));
        КонецЦикла;
        Подготовленное = Новый Структура("snapshots", Снимки); ЗаписатьЗаписьЖурнала(План.directory, "prepared", Идентификатор + "-" + ХешЗначенияЗагрузки(Подготовленное), Подготовленное);
        Если ПробнаяОшибка = "beforeCommit" Тогда ВызватьИсключение НСтр("ru='Синтетический сбой до commit'"); КонецЕсли;
        ТранзакцияСЗамером054("transactionCommit"); УчестьТехническийЗамер("transactionTotal", НачалоТранзакции054);
        СчетчикЗагрузки("writtenUnits"); СчетчикЗагрузки("committedUnfinalizedUnits");
    Исключение
        ТекстОшибки = ОписаниеОшибки(); ТранзакцияСЗамером054("transactionRollback"); УчестьТехническийЗамер("transactionTotal", НачалоТранзакции054, Истина);
        ЗаписатьЗаписьЖурнала(План.directory, "rollback", Идентификатор, Новый Структура("planId", План.planId)); ВызватьИсключение ТекстОшибки;
    КонецПопытки;
    Если ПробнаяОшибка = "afterCommit" Тогда ВызватьИсключение НСтр("ru='Синтетический сбой после commit до журнала результата'"); КонецЕсли;
    Снимки = Новый Массив;
    Для Каждого Ключ Из Единица Цикл Операция = Индекс.Получить(Ключ); Снимки.Добавить(Новый Структура("key,snapshot", Ключ, СнимокОперацииЗагрузки(Операция))); КонецЦикла;
    ЗаписатьЗаписьЖурнала(План.directory, "done", Идентификатор, Новый Структура("snapshots", Снимки));
    СчетчикЗагрузки("committedUnfinalizedUnits", -1);
    Возврат "committed";
КонецФункции
Функция ВыполнитьПланЗагрузки(План, Подтверждение, НовыйФайлКарты, ПродолжатьНезависимые = Ложь, ПробнаяОшибка = "", КонтекстФона = Неопределено) Экспорт
    Метрика054 = НачатьМетрикуЗагрузки("write");
    Попытка Результат = ВыполнитьПланЗагрузкиБезПрофилирования(План, Подтверждение, НовыйФайлКарты, ПродолжатьНезависимые, ПробнаяОшибка, КонтекстФона);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "writeTotal", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "writeTotal");
    Возврат Результат;
КонецФункции
Функция ВыполнитьПланЗагрузкиБезПрофилирования(План, Подтверждение, НовыйФайлКарты, ПродолжатьНезависимые = Ложь, ПробнаяОшибка = "", КонтекстФона = Неопределено)
    Если Подтверждение <> План.planId Тогда ОшибкаКонтракта("load.confirm", НСтр("ru='Нужно подтвердить конкретный подготовленный план.'")); КонецЕсли;
    Если Не ПустаяСтрока(ПробнаяОшибка) И Не РазрешенСинтетическийСбойЗагрузкиNext() Тогда ОшибкаКонтракта("load.test", НСтр("ru='Имитация сбоя разрешена только в собственной лаборатории.'")); КонецЕсли;
    Выходной = Новый Файл(НовыйФайлКарты); Если Выходной.Существует() Или ПустаяСтрока(НовыйФайлКарты) Тогда ОшибкаКонтракта("load.map", НСтр("ru='Укажите новый файл итоговой карты.'")); КонецЕсли;
    КаталогПлана = Новый Файл(План.directory);
    Хранилище = ОткрытьХранилищеЗагрузки(КаталогПлана.Путь, План.source, План.target);
    НачалоФинализации054 = Неопределено;
    Попытка
        // Полная проверка ВСЕЙ истории один раз после получения load.lock.
        РабочаяКарта054 = ПрочитатьПоследнююКартуЗагрузки(План.directory, План.source, План.target);
        ПроверитьСохраненныйПланЗагрузки(План);
        ПроверитьОснованиеПланаЗагрузки(План); Индекс = ИндексОперацийЗагрузки(План); Состояния = Новый Соответствие;
        Для Каждого Операция Из План.operations Цикл Состояния.Вставить(Операция.key, ?(Операция.action = "blocked", "failed", ?(Операция.action = "noop" Или Операция.action = "skip", "ready", "pending"))); КонецЦикла;
        Отчет = ТаблицаТекстаПредпросмотра("Единица,Статус,Причина"); ПоследняяКарта = "";
        Остановлено = Ложь;
        Для Номер = 0 По План.units.Количество() - 1 Цикл
            ПрогрессЗаписиЗагрузки(КонтекстФона, Номер, План.units.Количество());
            Если ОстановкаЗагрузкиЗапрошена(КонтекстФона) Тогда Остановлено = Истина; Прервать; КонецЕсли;
            Единица = План.units[Номер]; ID = План.planId + "-" + XMLСтрока(Номер); СтрокаОтчета = Отчет.Добавить(); СтрокаОтчета.Единица = ID;
            Попытка
                Для Каждого Ключ Из Единица Цикл
                    Для Каждого Зависимость Из Индекс.Получить(Ключ).dependencies Цикл
                        Если Единица.Найти(Зависимость) = Неопределено И Состояния.Получить(Зависимость) <> "ready" Тогда ОшибкаКонтракта("load.dependency", НСтр("ru='Зависимая единица не завершена успешно.'")); КонецЕсли;
                    КонецЦикла;
                КонецЦикла;
                СменитьФазуЗамеровЗагрузки("recovery");
                Состояние = ПроверитьВосстановлениеЕдиницы(План, Единица, ID, Индекс);
                СменитьФазуЗамеровЗагрузки("writing");
                Если Состояние = "committed" Тогда СчетчикЗагрузки("recoveredUnits"); КонецЕсли;
                Если Состояние <> "committed" Тогда СохранитьЕдиницуЗагрузки(План, Единица, ID, Индекс, ?(Номер = 0, ПробнаяОшибка, "")); КонецЕсли;
                Соответствия = Новый Массив;
                Для Каждого Ключ Из Единица Цикл
                    Операция = Индекс.Получить(Ключ); Состояния.Вставить(Ключ, "ready");
                    Если СтрРазделить("constant,independent", ",").Найти(Поле(Операция, "kind", "catalog")) <> Неопределено Тогда Продолжить; КонецЕсли;
                    Соответствия.Добавить(Новый Структура("source,target,method,lastPackageId", Операция.source, Операция.target, ?(Операция.action = "create", "created", Операция.matchMethod), План.packageId));
                КонецЦикла;
                ПоследняяКарта = ЗаписатьКартуЗагрузки(План, Соответствия, РабочаяКарта054); СтрокаОтчета.Статус = ?(Состояние = "committed", НСтр("ru='Восстановлено / уже выполнено'"), НСтр("ru='Записано'"));
            Исключение
                СчетчикЗагрузки("failedUnits");
                СтрокаОтчета.Статус = НСтр("ru='Ошибка'"); СтрокаОтчета.Причина = ОписаниеОшибки();
                Для Каждого Ключ Из Единица Цикл Состояния.Вставить(Ключ, "failed"); КонецЦикла;
                Если Не ПродолжатьНезависимые Тогда СчетчикЗагрузки("processedUnits"); Прервать; КонецЕсли;
            КонецПопытки;
            СчетчикЗагрузки("processedUnits");
        КонецЦикла;
        СменитьФазуЗамеровЗагрузки("finalizing");
        НачалоФинализации054 = ТекущаяУниверсальнаяДатаВМиллисекундах(); ОшибкиСвязей054 = Ложь;
        Найденные = Новый Массив;
        Для Каждого Связь Из План.bindings Цикл
            Если Поле(Связь, "created") Тогда Продолжить; КонецЕсли;
            Операция = Индекс.Получить(КлючСсылкиСопоставления(Поле(Связь, "source")));
            Если Операция.action <> "skip" И Операция.action <> "noop" Тогда Продолжить; КонецЕсли;
            Если Не ТочноРавныПереносимыеЗначения(СнимокОбъектаЗагрузки(СсылкаНазначенияЗагрузки(Поле(Связь, "target")), Поле(Связь, "names")), Поле(Связь, "before")) Тогда
                ОшибкиСвязей054 = Истина;
                СтрокаОтчета = Отчет.Добавить(); СтрокаОтчета.Статус = НСтр("ru='Ошибка'"); СтрокаОтчета.Причина = НСтр("ru='Неизменяемая цель сопоставления изменилась после анализа.'"); Продолжить;
            КонецЕсли;
            Найденные.Добавить(Новый Структура("source,target,method,lastPackageId", Поле(Связь, "source"), Поле(Связь, "target"), Операция.matchMethod, План.packageId));
        КонецЦикла;
        УчестьТехническийЗамер("unchangedBindingCheck", НачалоФинализации054, ОшибкиСвязей054);
        Если Найденные.Количество() > 0 Тогда ПоследняяКарта = ЗаписатьКартуЗагрузки(План, Найденные, РабочаяКарта054); КонецЕсли;
        Если План.units.Количество() = 0 Тогда Отчет.Добавить().Статус = НСтр("ru='Нет изменяющих операций'"); КонецЕсли;
        Если Не ПустаяСтрока(ПоследняяКарта) Тогда СкопироватьОграниченныйФайл(ПоследняяКарта, НовыйФайлКарты, ЛимитыФормата().jsonBytes); КонецЕсли;
        Результат054 = Новый Структура("results,mappingPath,stopped", Отчет, ?(ПустаяСтрока(ПоследняяКарта), "", НовыйФайлКарты), Остановлено);
        Итог054 = ИтогИсполненияЗагрузки(Результат054);
        ЗаписатьЗаписьЖурнала(План.directory, "result", План.planId + "-" + Строка(Новый УникальныйИдентификатор), Новый Структура("planId,phase,updatedAt,completed,failed,updatedMs", План.planId, ?(Остановлено, "stopped", ?(Итог054.failed > 0, "failed", "completed")), XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z", Итог054.completed, Итог054.failed, Формат(ТекущаяУниверсальнаяДатаВМиллисекундах(), "ЧГ=0")));
        УчестьТехническийЗамер("finalizeTotal", НачалоФинализации054, Итог054.failed > 0);
        Хранилище.lock.Закрыть(); Возврат Новый Структура("results,mappingPath,stopped", Отчет, ?(ПустаяСтрока(ПоследняяКарта), "", НовыйФайлКарты), Остановлено);
    Исключение
        Если НачалоФинализации054 <> Неопределено Тогда УчестьТехническийЗамер("finalizeTotal", НачалоФинализации054, Истина); КонецЕсли;
        Хранилище.lock.Закрыть(); ВызватьИсключение;
    КонецПопытки;
КонецФункции
Функция МенеджерСсылочногоТипа(Имя)
    Описание = ОписаниеСсылочногоТипаВыгрузки(Имя);
    Вид = СтрРазделить(Имя, ".")[0];
    Если Вид = "Справочник" Тогда Возврат Справочники[Описание.Имя];
    ИначеЕсли Вид = "Документ" Тогда Возврат Документы[Описание.Имя];
    ИначеЕсли Вид = "ПланВидовРасчета" Тогда Возврат ПланыВидовРасчета[Описание.Имя];
    ИначеЕсли Вид = "ПланВидовХарактеристик" Тогда Возврат ПланыВидовХарактеристик[Описание.Имя];
    Иначе Возврат ПланыСчетов[Описание.Имя]; КонецЕсли;
КонецФункции
Функция ТипПриемникаПоКарте(Имя, Правила)
    Назначения = ТипыНазначенияИсточника(Имя, Правила);
    Если Назначения.Количество() <> 1 Тогда ОшибкаКонтракта("schema.mapping.ambiguous", НСтр("ru='Тип имеет несколько назначений. Требуется контекст целевого поля или явное правило.'")); КонецЕсли;
    Возврат Назначения[0];
КонецФункции
Функция ТипыНазначенияИсточника(Имя, Правила)
    Результат = Новый Массив;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Если Поле(Правило, "sourceType", "") = Имя И Результат.Найти(Поле(Правило, "targetType")) = Неопределено Тогда Результат.Добавить(Поле(Правило, "targetType")); КонецЕсли;
    КонецЦикла;
    Если Результат.Количество() > 0 Тогда Возврат Результат; КонецЕсли;
    Для Каждого Запись Из Поле(Правила, "metadataMappings", Новый Массив) Цикл
        Если Поле(Запись, "source") = Имя И Результат.Найти(Поле(Запись, "target")) = Неопределено Тогда Результат.Добавить(Поле(Запись, "target")); КонецЕсли;
    КонецЦикла;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Если Поле(Правило, "sourceType", "") = Имя И Результат.Найти(Поле(Правило, "targetType")) = Неопределено Тогда Результат.Добавить(Поле(Правило, "targetType")); КонецЕсли;
    КонецЦикла;
    Если Результат.Количество() = 0 Тогда Результат.Добавить(Имя); КонецЕсли;
    Возврат Результат;
КонецФункции
Функция ПеренестиОписаниеТиповПакета(Описание, Правила)
    Результат = ЗначениеИзJSON(JSONИзЗначения(Описание));
    Типы = Новый Массив;
    Для Каждого Имя Из Поле(Описание, "types") Цикл
        Для Каждого Назначение Из ТипыНазначенияИсточника(Имя, Правила) Цикл Если Типы.Найти(Назначение) = Неопределено Тогда Типы.Добавить(Назначение); КонецЕсли; КонецЦикла;
    КонецЦикла;
    Результат.Вставить("types", Типы);
    Возврат Результат;
КонецФункции
Функция ПеренестиОписаниеТиповДляЦели(Описание, Цель, Правила, ЯвноеПравило = "", НазначенияРедактора = Неопределено) Экспорт
    Результат = КопияРазобранногоJSON(Описание); Типы = Новый Массив;
    Выбранное = Неопределено;
    Если Не ПустаяСтрока(ЯвноеПравило) Тогда
        Выбранное = ПравилоПоИдентификатору(Правила, ЯвноеПравило);
        Если Поле(Описание, "types").Найти(Поле(Выбранное, "sourceType")) = Неопределено Или Поле(Цель, "types").Найти(Поле(Выбранное, "targetType")) = Неопределено Тогда ОшибкаКонтракта("reference.rule.type", НСтр("ru='Явное правило разрешения ссылки несовместимо с типом источника или целевого поля.'")); КонецЕсли;
    КонецЕсли;
    Для Каждого Имя Из Поле(Описание, "types") Цикл
        Если Выбранное <> Неопределено И СтрНайти(Имя, ".") > 0 И Лев(Имя, 11) <> "SystemEnum." И Лев(Имя, 13) <> "Перечисление." Тогда
            // Составной тип описывает возможные варианты, а не фактическую ссылку.
            // Иной фактический тип отвергается при назначении, без выбора другого правила.
            Если Поле(Выбранное, "sourceType") <> Имя Тогда Продолжить; КонецЕсли;
            Варианты = МассивИзОдногоЗначения(Поле(Выбранное, "targetType"));
        ИначеЕсли НазначенияРедактора = Неопределено Тогда
            Варианты = ТипыНазначенияИсточника(Имя, Правила);
        Иначе
            Варианты = НазначенияРедактора.Получить(Имя);
            Если Варианты = Неопределено Тогда
                Варианты = ТипыНазначенияИсточника(Имя, Правила);
                НазначенияРедактора.Вставить(Имя, Варианты);
            КонецЕсли;
        КонецЕсли;
        Добавлено = Ложь;
        Для Каждого Вариант Из Варианты Цикл
            Если Поле(Цель, "types").Найти(Вариант) = Неопределено Тогда Продолжить; КонецЕсли;
            Если Типы.Найти(Вариант) = Неопределено Тогда Типы.Добавить(Вариант); КонецЕсли; Добавлено = Истина;
        КонецЦикла;
        Если Не Добавлено Тогда Типы.Добавить(Имя); КонецЕсли;
    КонецЦикла;
    Результат.Вставить("types", Типы); Возврат Результат;
КонецФункции
Функция ИмяТипаПлатформыПакета(Имя)
    Имена = Новый Соответствие;
    Имена.Вставить("String", "Строка"); Имена.Вставить("Number", "Число"); Имена.Вставить("Boolean", "Булево");
    Имена.Вставить("Date", "Дата"); Имена.Вставить("Undefined", "Неопределено"); Имена.Вставить("Null", "Null");
    Имена.Вставить("UUID", "УникальныйИдентификатор"); Имена.Вставить("Binary", "ДвоичныеДанные");
    Имена.Вставить("Type", "Тип"); Имена.Вставить("TypeDescription", "ОписаниеТипов");
    Имена.Вставить("SystemEnum.ВидДвиженияНакопления", "ВидДвиженияНакопления");
    Имена.Вставить("SystemEnum.ВидСчета", "ВидСчета");
    Имена.Вставить("SystemEnum.ВидДвиженияБухгалтерии", "ВидДвиженияБухгалтерии");
    Если Имена.Получить(Имя) <> Неопределено Тогда Возврат Имена.Получить(Имя); КонецЕсли;
    Части = СтрРазделить(Имя, ".");
    Если Части.Количество() <> 2 Или Метаданные.НайтиПоПолномуИмени(Имя) = Неопределено Тогда
        ОшибкаКонтракта("schema.type", НСтр("ru='Тип отсутствует в фактических метаданных приёмника.'"));
    КонецЕсли;
    Возврат Части[0] + "Ссылка." + Части[1];
КонецФункции
Функция РазрешитьЗначениеПакета(Узел, Разрешенные, Правила)
    Вид = Поле(Узел, "kind");
    Если Вид = "Ref" Тогда Возврат РазрешитьЗначениеПредпросмотра(Узел, Разрешенные); КонецЕсли;
    Если Вид = "EmptyRef" Или Вид = "Enum" Тогда
        Имя = ?(ЕстьПоле(Узел, "destinationType"), Поле(Узел, "destinationType"), ТипПриемникаПоКарте(Поле(Узел, "type"), Правила));
        ЗначениеПеречисления = Поле(Узел, "name", "");
        ИсходноеЗначение = ЗначениеПеречисления;
        Если Вид = "Enum" Тогда
            Найдено = Ложь;
            Для Каждого Карта Из Поле(Правила, "enumMappings", Новый Массив) Цикл
                Если Поле(Карта, "sourceType") = Поле(Узел, "type") И Поле(Карта, "sourceValue") = ИсходноеЗначение Тогда
                    Если Найдено Тогда ОшибкаКонтракта("schema.enum", НСтр("ru='Повторное соответствие значения перечисления.'")); КонецЕсли;
                    Имя = Поле(Карта, "targetType"); ЗначениеПеречисления = Поле(Карта, "targetValue"); Найдено = Истина;
                КонецЕсли;
            КонецЦикла;
        КонецЕсли;
        Части = СтрРазделить(Имя, ".");
        Если Части[0] = "Перечисление" Тогда
            Описание = Метаданные.НайтиПоПолномуИмени(Имя);
            Если Описание = Неопределено Тогда ОшибкаКонтракта("schema.enum", СтрШаблон(НСтр("ru='Разрешение Enum: тип %1 отсутствует в приёмнике.'"), Имя)); КонецЕсли;
            Менеджер = Перечисления[Описание.Имя];
            Если Вид = "EmptyRef" Тогда Значение = Менеджер.ПустаяСсылка();
            Иначе
                Если Описание.ЗначенияПеречисления.Найти(ЗначениеПеречисления) = Неопределено Тогда ОшибкаКонтракта("schema.enum", СтрШаблон(НСтр("ru='Разрешение Enum: тип %1, отсутствует значение %2.'"), Имя, ЗначениеПеречисления)); КонецЕсли;
                Значение = Менеджер[ЗначениеПеречисления];
            КонецЕсли;
        Иначе
            Если Вид = "Enum" Тогда ОшибкаКонтракта("schema.enum", НСтр("ru='Цель значения должна быть перечислением.'")); КонецЕсли;
            Значение = МенеджерСсылочногоТипа(Имя).ПустаяСсылка();
        КонецЕсли;
        Возврат Новый Структура("resolved,value", Истина, Значение);
    ИначеЕсли Вид = "Type" Тогда
        Возврат Новый Структура("resolved,value", Истина, Тип(ИмяТипаПлатформыПакета(ТипПриемникаПоКарте(Поле(Узел, "name"), Правила))));
    ИначеЕсли Вид = "TypeDescription" Тогда
        Описание = ПеренестиОписаниеТиповПакета(Поле(Узел, "description"), Правила);
        Типы = Новый Массив;
        Для Каждого Имя Из Описание["types"] Цикл Типы.Добавить(Тип(ИмяТипаПлатформыПакета(Имя))); КонецЦикла;
        Числа = Описание["number"]; Строки = Описание["string"]; Даты = Описание["date"]; Двоичные = Описание["binary"];
        Значение = Новый ОписаниеТипов(Типы,
            Новый КвалификаторыЧисла(Числа["digits"], Числа["scale"], ?(Числа["sign"] = "nonnegative", ДопустимыйЗнак.Неотрицательный, ДопустимыйЗнак.Любой)),
            Новый КвалификаторыСтроки(Строки["length"], ?(Строки["lengthKind"] = "fixed", ДопустимаяДлина.Фиксированная, ДопустимаяДлина.Переменная)),
            Новый КвалификаторыДаты(?(Даты["part"] = "date", ЧастиДаты.Дата, ?(Даты["part"] = "time", ЧастиДаты.Время, ЧастиДаты.ДатаВремя))),
            Новый КвалификаторыДвоичныхДанных(Двоичные["length"], ?(Двоичные["lengthKind"] = "fixed", ДопустимаяДлина.Фиксированная, ДопустимаяДлина.Переменная)));
        Возврат Новый Структура("resolved,value", Истина, Значение);
    КонецЕсли;
    Возврат Новый Структура("resolved,value", Истина, ВосстановитьПростоеЗначение(Узел));
КонецФункции
Функция АктивноПолеПравилаПакета(ПолеПравила, Правило)
    // search — производный индикатор matchKeys, не самостоятельный источник активности.
    Если Поле(ПолеПравила, "export") Или Поле(ПолеПравила, "write") Тогда Возврат Истина; КонецЕсли;
    Для Каждого Ключ Из Поле(Правило, "matchKeys") Цикл Если Ключ.Найти(Поле(ПолеПравила, "source")) <> Неопределено Тогда Возврат Истина; КонецЕсли; КонецЦикла;
    Возврат Ложь;
КонецФункции
Функция ОписаниеТипаВКонтракте(ЗначениеТипа)
    Имена = Новый Соответствие;
    Имена.Вставить(Тип("Строка"), "String");
    Имена.Вставить(Тип("Число"), "Number");
    Имена.Вставить(Тип("Булево"), "Boolean");
    Имена.Вставить(Тип("Дата"), "Date");
    Имена.Вставить(Тип("Неопределено"), "Undefined");
    Имена.Вставить(Тип("Null"), "Null");
    Имена.Вставить(Тип("УникальныйИдентификатор"), "UUID");
    Имена.Вставить(Тип("ДвоичныеДанные"), "Binary");
    Имена.Вставить(Тип("Тип"), "Type");
    Имена.Вставить(Тип("ОписаниеТипов"), "TypeDescription");
    Имена.Вставить(Тип("ВидДвиженияНакопления"), "SystemEnum.ВидДвиженияНакопления");
    Имена.Вставить(Тип("ВидСчета"), "SystemEnum.ВидСчета");
    Имена.Вставить(Тип("ВидДвиженияБухгалтерии"), "SystemEnum.ВидДвиженияБухгалтерии");
    Имя = Имена.Получить(ЗначениеТипа);
    Если Имя <> Неопределено Тогда
        Возврат Имя;
    КонецЕсли;
    ОписаниеМетаданных = Метаданные.НайтиПоТипу(ЗначениеТипа);
    Если ОписаниеМетаданных = Неопределено Тогда
        ОшибкаКонтракта("value", НСтр("ru='Тип значения не поддерживается.'"));
    КонецЕсли;
    ЧастиИмени = СтрРазделить(ОписаниеМетаданных.ПолноеИмя(), ".");
    ВидыСсылок = СтрРазделить("Справочник,Документ,ПланВидовХарактеристик,ПланСчетов,ПланВидовРасчета,Перечисление", ",");
    Если ВидыСсылок.Найти(ЧастиИмени[0]) = Неопределено Тогда
        ОшибкаКонтракта("value", НСтр("ru='Вид объекта не поддерживается.'"));
    КонецЕсли;
    Если ЗначениеТипа <> Тип(ЧастиИмени[0] + "Ссылка." + ЧастиИмени[1]) Тогда
        ОшибкаКонтракта("value", НСтр("ru='Перенос объектов платформы целиком запрещён. Передайте ссылку или отдельные поля.'"));
    КонецЕсли;
    Возврат ОписаниеМетаданных.ПолноеИмя();
КонецФункции
Функция КодироватьОписаниеТипов(Описание)
    Типы = Новый Массив;
    Для Каждого ЗначениеТипа Из Описание.Типы() Цикл
        Типы.Добавить(ОписаниеТипаВКонтракте(ЗначениеТипа));
    КонецЦикла;
    Число = Описание.КвалификаторыЧисла;
    Строка = Описание.КвалификаторыСтроки;
    Дата = Описание.КвалификаторыДаты;
    Двоичные = Описание.КвалификаторыДвоичныхДанных;
    Часть = "dateTime";
    Если Дата.ЧастиДаты = ЧастиДаты.Дата Тогда
        Часть = "date";
    ИначеЕсли Дата.ЧастиДаты = ЧастиДаты.Время Тогда
        Часть = "time";
    КонецЕсли;
    Возврат Новый Структура("types,number,string,date,binary", Типы,
        Новый Структура("digits,scale,sign", Число.Разрядность, Число.РазрядностьДробнойЧасти, ?(Число.ДопустимыйЗнак = ДопустимыйЗнак.Любой, "any", "nonnegative")),
        Новый Структура("length,lengthKind", Строка.Длина, ?(Строка.ДопустимаяДлина = ДопустимаяДлина.Переменная, "variable", "fixed")),
        Новый Структура("part", Часть),
        Новый Структура("length,lengthKind", Двоичные.Длина, ?(Двоичные.ДопустимаяДлина = ДопустимаяДлина.Переменная, "variable", "fixed")));
КонецФункции
Функция НормализоватьЗначение(Значение) Экспорт
    ИмяТипа = ОписаниеТипаВКонтракте(ТипЗнч(Значение));
    Если ИмяТипа = "SystemEnum.ВидДвиженияБухгалтерии" Тогда
        Узел = Новый Структура("kind,type,name", "SystemEnum", ИмяТипа, ?(Значение = ВидДвиженияБухгалтерии.Дебет, "debit", "credit"));
    ИначеЕсли ИмяТипа = "SystemEnum.ВидСчета" Тогда
        Узел = Новый Структура("kind,type,name", "SystemEnum", ИмяТипа, ?(Значение = ВидСчета.Активный, "active", ?(Значение = ВидСчета.Пассивный, "passive", "activePassive")));
    ИначеЕсли ИмяТипа = "SystemEnum.ВидДвиженияНакопления" Тогда
        Узел = Новый Структура("kind,type,name", "SystemEnum", ИмяТипа, ?(Значение = ВидДвиженияНакопления.Приход, "receipt", "expense"));
    ИначеЕсли ИмяТипа = "Undefined" Или ИмяТипа = "Null" Тогда
        Узел = Новый Структура("kind", ИмяТипа);
    ИначеЕсли ИмяТипа = "String" Или ИмяТипа = "Boolean" Тогда
        Узел = Новый Структура("kind,value", ИмяТипа, Значение);
    ИначеЕсли ИмяТипа = "Number" Или ИмяТипа = "Date" Тогда
        Узел = Новый Структура("kind,value", ИмяТипа, XMLСтрока(Значение));
    ИначеЕсли ИмяТипа = "UUID" Тогда
        Узел = Новый Структура("kind,value", ИмяТипа, НРег(Строка(Значение)));
    ИначеЕсли ИмяТипа = "Binary" Тогда
        Узел = Новый Структура("kind,value", ИмяТипа, СтрЗаменить(СтрЗаменить(Base64Строка(Значение), Символы.ВК, ""), Символы.ПС, ""));
    ИначеЕсли ИмяТипа = "Type" Тогда
        Узел = Новый Структура("kind,name", ИмяТипа, ОписаниеТипаВКонтракте(Значение));
    ИначеЕсли ИмяТипа = "TypeDescription" Тогда
        Узел = Новый Структура("kind,description", ИмяТипа, КодироватьОписаниеТипов(Значение));
    ИначеЕсли Значение.Пустая() Тогда
        Узел = Новый Структура("kind,type", "EmptyRef", ИмяТипа);
    ИначеЕсли Лев(ИмяТипа, 13) = "Перечисление." Тогда
        ОписаниеМетаданных = Метаданные.НайтиПоТипу(ТипЗнч(Значение));
        ИмяЗначения = "";
        Для Каждого Элемент Из ОписаниеМетаданных.ЗначенияПеречисления Цикл
            Если Перечисления[ОписаниеМетаданных.Имя][Элемент.Имя] = Значение Тогда
                ИмяЗначения = Элемент.Имя;
                Прервать;
            КонецЕсли;
        КонецЦикла;
        Узел = Новый Структура("kind,type,name", "Enum", ИмяТипа, ИмяЗначения);
    Иначе
        Узел = Новый Структура("kind,type,uuid", "Ref", ИмяТипа, НРег(Строка(Значение.УникальныйИдентификатор())));
    КонецЕсли;
    ПроверитьКонтракт("value", Узел);
    Возврат Узел;
КонецФункции
Процедура ПроверитьСемантикуЗначения(Узел)
    Вид = Поле(Узел, "kind");
    Если Вид = "Number" Тогда
        Текст = Поле(Узел, "value");
        Число = XMLЗначение(Тип("Число"), Текст);
        Если XMLСтрока(Число) <> Текст Тогда
            ОшибкаКонтракта("value.Number", НСтр("ru='Число не имеет точного канонического представления платформы.'"));
        КонецЕсли;
    ИначеЕсли Вид = "Date" Тогда
        Если XMLСтрока(XMLЗначение(Тип("Дата"), Поле(Узел, "value"))) <> Поле(Узел, "value") Тогда
            ОшибкаКонтракта("value.Date", НСтр("ru='Недопустимое календарное значение.'"));
        КонецЕсли;
    ИначеЕсли Вид = "Ref" Или Вид = "EmptyRef" Тогда
        Если Не СтрПодобнаПоРегулярномуВыражению(Поле(Узел, "type"), "^(Справочник|Документ|ПланВидовХарактеристик|ПланСчетов|ПланВидовРасчета|Перечисление)\.[^.]+$") Тогда
            ОшибкаКонтракта("value.Ref", НСтр("ru='Неподдерживаемый вид ссылочной зависимости.'"));
        КонецЕсли;
        Если Вид = "Ref" И Поле(Узел, "uuid", "") = "00000000-0000-0000-0000-000000000000" Тогда
            ОшибкаКонтракта("value.Ref", НСтр("ru='Пустая ссылка должна иметь отдельный тип EmptyRef.'"));
        КонецЕсли;
        Если Вид = "Ref" И Лев(Поле(Узел, "type"), 13) = "Перечисление." Тогда
            ОшибкаКонтракта("value.Ref", НСтр("ru='Непустое перечисление передаётся по имени значения тегом Enum.'"));
        КонецЕсли;
    ИначеЕсли Вид = "Enum" Тогда
        Если Не СтрПодобнаПоРегулярномуВыражению(Поле(Узел, "type"), "^Перечисление\.[^.]+$") Тогда
            ОшибкаКонтракта("value.Enum", НСтр("ru='Недопустимый вид перечисления.'"));
        КонецЕсли;
    ИначеЕсли Вид = "Binary" Тогда
        Текст = Поле(Узел, "value");
        Канонический = СтрЗаменить(СтрЗаменить(Base64Строка(Base64Значение(Текст)), Символы.ВК, ""), Символы.ПС, "");
        Если Текст <> Канонический Тогда
            ОшибкаКонтракта("value.Binary", НСтр("ru='Неверное каноническое представление двоичных данных.'"));
        КонецЕсли;
    ИначеЕсли Вид = "TypeDescription" Тогда
        Описание = Поле(Узел, "description");
        Квалификаторы = Поле(Описание, "number");
        Если Поле(Квалификаторы, "scale") > Поле(Квалификаторы, "digits") И Поле(Квалификаторы, "digits") <> 0 Тогда
            ОшибкаКонтракта("value.TypeDescription", НСтр("ru='Дробная часть превышает разрядность.'"));
        КонецЕсли;
    ИначеЕсли Вид = "String" Тогда
        Если СтрПодобнаПоРегулярномуВыражению(Поле(Узел, "value"), "[\x00-\x08\x0B\x0C\x0E-\x1F]") Тогда
            ОшибкаКонтракта("value.String", НСтр("ru='Строка содержит недопустимые символы XML 1.0.'"));
        КонецЕсли;
    КонецЕсли;
КонецПроцедуры
Функция ВосстановитьПростоеЗначение(Узел) Экспорт
    ПроверитьКонтракт("value", Узел);
    Вид = Поле(Узел, "kind");
    Если Вид = "Undefined" Тогда
        Возврат Неопределено;
    ИначеЕсли Вид = "Null" Тогда
        Возврат Null;
    ИначеЕсли Вид = "String" Или Вид = "Boolean" Тогда
        Возврат Поле(Узел, "value");
    ИначеЕсли Вид = "Number" Тогда
        Возврат XMLЗначение(Тип("Число"), Поле(Узел, "value"));
    ИначеЕсли Вид = "Date" Тогда
        Возврат XMLЗначение(Тип("Дата"), Поле(Узел, "value"));
    ИначеЕсли Вид = "UUID" Тогда
        Возврат Новый УникальныйИдентификатор(Поле(Узел, "value"));
    ИначеЕсли Вид = "Binary" Тогда
        Возврат Base64Значение(Поле(Узел, "value"));
    ИначеЕсли Вид = "SystemEnum" Тогда
        Если Поле(Узел, "type") = "SystemEnum.ВидДвиженияБухгалтерии" Тогда Возврат ?(Поле(Узел, "name") = "debit", ВидДвиженияБухгалтерии.Дебет, ВидДвиженияБухгалтерии.Кредит); КонецЕсли;
        Если Поле(Узел, "type") = "SystemEnum.ВидСчета" Тогда Возврат ?(Поле(Узел, "name") = "active", ВидСчета.Активный, ?(Поле(Узел, "name") = "passive", ВидСчета.Пассивный, ВидСчета.АктивноПассивный)); КонецЕсли;
        Возврат ?(Поле(Узел, "name") = "receipt", ВидДвиженияНакопления.Приход, ВидДвиженияНакопления.Расход);
    КонецЕсли;
    // Метаданные и ссылки разрешаются отдельным этапом. UUID источника не ссылка цели.
    Возврат Узел;
КонецФункции
Функция ПрочитатьXMLДерево(Путь, МаксимальныйРазмер)
    Метрика054 = НачатьМетрикуЗагрузки("shared");
    Попытка Результат = ПрочитатьXMLДеревоБезПрофилирования(Путь, МаксимальныйРазмер);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "xmlDeserialize", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "xmlDeserialize");
    Возврат Результат;
КонецФункции
Функция ПрочитатьXMLДеревоБезПрофилирования(Путь, МаксимальныйРазмер)
    Текст = ПрочитатьТекстФайла(Путь, МаксимальныйРазмер);
    Если Лев(Текст, 1) = Символ(65279) Тогда
        Текст = Сред(Текст, 2);
    КонецЕсли;
    Если СтрНайти(Текст, Символ(0)) > 0 Или СтрПодобнаПоРегулярномуВыражению(Текст, "<!\s*(DOCTYPE|ENTITY)", Истина) Тогда
        ОшибкаКонтракта("xml", НСтр("ru='DTD, сущности и нулевые символы XML запрещены.'"));
    КонецЕсли;
    Если СтрПодобнаПоРегулярномуВыражению(Текст, "<\?xml[^?]*encoding\s*=\s*['""][^'""]*['""]", Истина)
        И Не СтрПодобнаПоРегулярномуВыражению(Текст, "<\?xml[^?]*encoding\s*=\s*['""]UTF-8['""]", Истина) Тогда
        ОшибкаКонтракта("xml", НСтр("ru='Поддерживается только кодировка UTF-8.'"));
    КонецЕсли;
    Чтение = Новый ЧтениеXML;
    Стек = Новый Массив;
    Корень = Неопределено;
    Узлов = 0;
    Попытка
        Чтение.УстановитьСтроку(Текст);
        Чтение.ИгнорироватьПробелы = Ложь;
        Пока Чтение.Прочитать() Цикл
            Вид = Чтение.ТипУзла;
            Если Вид = ТипУзлаXML.НачалоЭлемента Тогда
                Узлов = Узлов + 1;
                Если Стек.Количество() >= 64 Или Узлов > 200000 Тогда
                    ОшибкаКонтракта("xml", НСтр("ru='Превышена вложенность или число узлов XML.'"));
                КонецЕсли;
                Если Чтение.URIПространстваИмен <> "" Тогда
                    ОшибкаКонтракта("xml", НСтр("ru='Неизвестное пространство имён XML.'"));
                КонецЕсли;
                Атрибуты = Новый Соответствие;
                Для Индекс = 0 По Чтение.КоличествоАтрибутов() - 1 Цикл
                    Атрибуты.Вставить(Чтение.ИмяАтрибута(Индекс), Чтение.ЗначениеАтрибута(Индекс));
                КонецЦикла;
                Узел = Новый Структура("name,attributes,children,text", Чтение.Имя, Атрибуты, Новый Массив, "");
                Если Стек.Количество() = 0 Тогда
                    Если Корень <> Неопределено Тогда
                        ОшибкаКонтракта("xml", НСтр("ru='Несколько корневых элементов.'"));
                    КонецЕсли;
                    Корень = Узел;
                Иначе
                    Стек[Стек.Количество() - 1].children.Добавить(Узел);
                КонецЕсли;
                Стек.Добавить(Узел);
            ИначеЕсли Вид = ТипУзлаXML.КонецЭлемента Тогда
                Стек.Удалить(Стек.Количество() - 1);
            ИначеЕсли Вид = ТипУзлаXML.Текст Или Вид = ТипУзлаXML.ПробельныеСимволы Или Вид = ТипУзлаXML.СекцияCDATA Тогда
                Если Стек.Количество() > 0 Тогда
                    Узел = Стек[Стек.Количество() - 1];
                    Узел.text = Узел.text + Чтение.Значение;
                ИначеЕсли Не ПустаяСтрока(Чтение.Значение) Тогда
                    ОшибкаКонтракта("xml", НСтр("ru='Текст вне корневого элемента.'"));
                КонецЕсли;
            ИначеЕсли Вид <> ТипУзлаXML.ОбъявлениеXML И Вид <> ТипУзлаXML.Комментарий Тогда
                ОшибкаКонтракта("xml", НСтр("ru='Непредусмотренный узел XML.'"));
            КонецЕсли;
        КонецЦикла;
    Исключение
        Чтение.Закрыть();
        ВызватьИсключение;
    КонецПопытки;
    Чтение.Закрыть();
    Если Корень = Неопределено Или Стек.Количество() <> 0 Тогда
        ОшибкаКонтракта("xml", НСтр("ru='Неполный XML-документ.'"));
    КонецЕсли;
    Возврат Корень;
КонецФункции
Процедура ПроверитьФормуXMLУзла(Узел, Атрибуты, ДопускатьТекст = Ложь)
    Для Каждого Пара Из Узел.attributes Цикл
        Если СтрРазделить(Атрибуты, ",").Найти(Пара.Ключ) = Неопределено Тогда
            ОшибкаКонтракта("xml." + Узел.name, НСтр("ru='Неизвестный атрибут XML.'"));
        КонецЕсли;
    КонецЦикла;
    Если Не ДопускатьТекст И Не ПустаяСтрока(Узел.text) Тогда
        ОшибкаКонтракта("xml." + Узел.name, НСтр("ru='Неожиданный текст XML.'"));
    КонецЕсли;
КонецПроцедуры
Процедура ЗаписатьXMLЗначение(Запись, Узел) Экспорт
    ПроверитьКонтракт("value", Узел);
    Вид = Поле(Узел, "kind");
    Запись.ЗаписатьНачалоЭлемента(Вид);
    Если ЕстьПоле(Узел, "value") Тогда
        Текст = ?(Вид = "Boolean", ?(Поле(Узел, "value"), "true", "false"), Поле(Узел, "value"));
        Запись.ЗаписатьТекст(Текст);
    ИначеЕсли Вид = "Ref" Или Вид = "EmptyRef" Или Вид = "Enum" Или Вид = "SystemEnum" Тогда
        Запись.ЗаписатьАтрибут("type", Поле(Узел, "type"));
        Если ЕстьПоле(Узел, "uuid") Тогда
            Запись.ЗаписатьАтрибут("uuid", Поле(Узел, "uuid"));
            // Поле прежних v2 читается, но новые Ref не передают подсказку предопределения.
        ИначеЕсли Вид = "Enum" Или Вид = "SystemEnum" Тогда
            Запись.ЗаписатьАтрибут("name", Поле(Узел, "name"));
        КонецЕсли;
        Если ЕстьПоле(Узел, "destinationType") Тогда Запись.ЗаписатьАтрибут("destinationType", Поле(Узел, "destinationType")); КонецЕсли;
    ИначеЕсли Вид = "Type" Тогда
        Запись.ЗаписатьАтрибут("name", Поле(Узел, "name"));
    ИначеЕсли Вид = "TypeDescription" Тогда
        // Квалификаторы структурированы по тому же строгому JSON-контракту.
        Запись.ЗаписатьНачалоЭлемента("Definition");
        Запись.ЗаписатьТекст(JSONИзЗначения(Поле(Узел, "description")));
        Запись.ЗаписатьКонецЭлемента();
    КонецЕсли;
    Запись.ЗаписатьКонецЭлемента();
КонецПроцедуры
Функция ПрочитатьXMLЗначение(Узел) Экспорт
    Вид = Узел.name;
    Результат = Новый Соответствие;
    Результат.Вставить("kind", Вид);
    Если Вид = "String" Или Вид = "Number" Или Вид = "Date" Или Вид = "UUID" Или Вид = "Binary" Или Вид = "Boolean" Тогда
        ПроверитьФормуXMLУзла(Узел, "", Истина);
        Если Узел.children.Количество() <> 0 Тогда
            ОшибкаКонтракта("xml.value", НСтр("ru='Вложенные элементы в скалярном значении запрещены.'"));
        КонецЕсли;
        Если Вид = "Boolean" Тогда
            Если Узел.text <> "true" И Узел.text <> "false" Тогда
                ОшибкаКонтракта("xml.Boolean", НСтр("ru='Недопустимое булево значение.'"));
            КонецЕсли;
            Результат.Вставить("value", Узел.text = "true");
        Иначе
            Результат.Вставить("value", Узел.text);
        КонецЕсли;
    ИначеЕсли Вид = "Ref" Или Вид = "EmptyRef" Или Вид = "Enum" Или Вид = "SystemEnum" Или Вид = "Type" Тогда
        ПроверитьФормуXMLУзла(Узел, "type,uuid,name,predefinedName,destinationType");
        Для Каждого Пара Из Узел.attributes Цикл
            Результат.Вставить(Пара.Ключ, Пара.Значение);
        КонецЦикла;
        Если Узел.children.Количество() > 0 Тогда ОшибкаКонтракта("xml.value", НСтр("ru='Неожиданные дочерние элементы значения.'")); КонецЕсли;
    ИначеЕсли Вид = "TypeDescription" Тогда
        ПроверитьФормуXMLУзла(Узел, "");
        Если Узел.children.Количество() <> 1 Или Узел.children[0].name <> "Definition" Тогда
            ОшибкаКонтракта("xml.TypeDescription", НСтр("ru='Отсутствует определение типов.'"));
        КонецЕсли;
        Определение = Узел.children[0];
        ПроверитьФормуXMLУзла(Определение, "", Истина);
        Если Определение.children.Количество() <> 0 Тогда
            ОшибкаКонтракта("xml.TypeDescription", НСтр("ru='Неожиданные дочерние элементы определения.'"));
        КонецЕсли;
        Результат.Вставить("description", ЗначениеИзJSON(Определение.text));
    Иначе
        ПроверитьФормуXMLУзла(Узел, "");
        Если Узел.children.Количество() > 0 Тогда
            ОшибкаКонтракта("xml.value", НСтр("ru='Неожиданные дочерние элементы.'"));
        КонецЕсли;
    КонецЕсли;
    ПроверитьКонтракт("value", Результат);
    Возврат Результат;
КонецФункции
Функция ЭтоИмяКонстанты(Имя)
    Возврат СтрПодобнаПоРегулярномуВыражению(Имя, "^Константа\.[^.]+$");
КонецФункции
Функция ОписаниеКонстантыОбмена(Имя)
    Описание = Метаданные.НайтиПоПолномуИмени(Имя);
    Если Не ЭтоИмяКонстанты(Имя) Или Описание = Неопределено Тогда
        ОшибкаКонтракта("constant.metadata", НСтр("ru='Константа отсутствует в фактических метаданных.'"));
    КонецЕсли;
    Возврат Описание;
КонецФункции
Функция ПолеЗначенияКонстанты(Описание)
    Возврат Новый Структура("Имя,Тип,ПроверкаЗаполнения", "Значение", Описание.Тип, Описание.ПроверкаЗаполнения);
КонецФункции
Функция СхемаКонстантыОбмена(Имя)
    Описание = ОписаниеКонстантыОбмена(Имя);
    Схема = Новый Структура("kind,name,fields,tableParts,ownerTypes,hierarchy,predefined,recorders,keyFields,specialProperties,contractOrigin",
        "Constant", Имя, Новый Массив, Новый Массив, Новый Массив, "none", Новый Массив, Новый Массив,
        Новый Массив, Новый Соответствие, "actualSource");
    Схема.fields.Добавить(ОписаниеПоляВыгрузки(ПолеЗначенияКонстанты(Описание), Ложь));
    Возврат Схема;
КонецФункции
Функция ПравилоКонстантыОбмена(Имя)
    ОписаниеКонстантыОбмена(Имя);
    Поля = Новый Массив; Поля.Добавить(Новый Структура("source,target,export,search,write,emptyPolicy", "Значение", "Значение", Истина, Ложь, Истина, "clear"));
    Наборы = Новый Массив; Наборы.Добавить(Новый Структура("role,name,provider,completeness", "constant", "constant", "auto", "complete"));
    Возврат Новый Структура("ruleId,sourceType,targetType,identity,selection,writeMode,preserveSourceUuid,fields,matchKeys,datasets",
        НРег(Строка(Новый УникальныйИдентификатор)), Имя, Имя, Новый Структура("kind", "constant"), "explicit", "updateOnly", Ложь, Поля, Новый Массив, Наборы);
КонецФункции
Процедура ПроверитьПравилоКонстанты(Правило)
    Поля = Поле(Правило, "fields"); Наборы = Поле(Правило, "datasets");
    Если Не ЭтоИмяКонстанты(Поле(Правило, "sourceType", "")) Или Не ЭтоИмяКонстанты(Поле(Правило, "targetType"))
        Или Поле(Поле(Правило, "identity"), "kind") <> "constant" Или Поле(Правило, "preserveSourceUuid")
        Или Поле(Правило, "matchKeys").Количество() <> 0 Или Поля.Количество() <> 1 Или Наборы.Количество() <> 1 Тогда
        ОшибкаКонтракта("constant.rule", НСтр("ru='Для константы нужны отдельная идентичность constant, одно поле Значение и один автоматический набор; UUID и ключи поиска неприменимы.'"));
    КонецЕсли;
    Если Поле(Поля[0], "source") <> "Значение" Или Поле(Поля[0], "target") <> "Значение" Или Поле(Поля[0], "search", Ложь)
        Или Поле(Наборы[0], "role") <> "constant" Или СтрРазделить("auto,query", ",").Найти(Поле(Наборы[0], "provider")) = Неопределено Или Поле(Наборы[0], "completeness") <> "complete"
        Или Поле(Правило, "filters", Новый Массив).Количество() > 0 Или Поле(Наборы[0], "filters", Новый Массив).Количество() > 0
        Или СтрРазделить("explicit,matchOnly", ",").Найти(Поле(Правило, "selection")) = Неопределено Или Поле(Правило, "useExchangeLoading", Ложь) Тогда
        ОшибкаКонтракта("constant.rule", НСтр("ru='Константа передаёт Значение без отбора и поиска UUID; режим ОбменДанными.Загрузка для констант не поддержан.'"));
    КонецЕсли;
КонецПроцедуры
Функция СнимокКонстантыЗагрузки(Имя)
    Метрика054 = НачатьМетрикуЗагрузки("shared");
    Попытка Результат = СнимокКонстантыЗагрузкиБезПрофилирования(Имя);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "constantSnapshot", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "constantSnapshot");
    Возврат Результат;
КонецФункции
Функция СнимокКонстантыЗагрузкиБезПрофилирования(Имя)
    Описание = ОписаниеКонстантыОбмена(Имя); Поля = Новый Соответствие;
    Поля.Вставить("Значение", НормализоватьЗначение(Константы[Описание.Имя].Получить()));
    // У значения константы нет используемой здесь версии данных. Это ограничивает доказательство commit-gap.
    Возврат Новый Структура("exists,version,fields", Истина, Новый Структура("kind", "Undefined"), Поля);
КонецФункции
Функция ПоляНазначенияКонстанты(ПоляИсточника, Правило, Правила, Разрешенные, До)
    ПроверитьПравилоКонстанты(Правило); Результат = Новый Соответствие;
    ПолеПравила = Поле(Правило, "fields")[0];
    Если Не Поле(ПолеПравила, "write") Тогда Возврат Результат; КонецЕсли;
    Новое = РазрешитьЗначениеПакета(Поле(ПоляИсточника, "Значение"), Разрешенные, Правила);
    Если Не Новое.resolved Тогда ОшибкаКонтракта("constant.dependency", НСтр("ru='Ссылочное значение константы не разрешено.'")); КонецЕсли;
    ПолеЦели = ПолеЗначенияКонстанты(ОписаниеКонстантыОбмена(Поле(Правило, "targetType")));
    ПроверитьЗначениеПоляЦели(ПолеЦели, Новое.value);
    Если Не ЗначениеЗаполнено(Новое.value) И Поле(ПолеПравила, "emptyPolicy", "keep") <> "clear" Тогда Возврат Результат; КонецЕсли;
    Старое = Поле(Поле(До, "fields"), "Значение"); Вид = Поле(Старое, "kind");
    Если Поле(Правило, "writeMode") = "fillEmpty" Тогда
        Если СтрРазделить("Ref,Enum,Type,TypeDescription", ",").Найти(Вид) <> Неопределено Тогда Возврат Результат; КонецЕсли;
        Если Вид <> "EmptyRef" И ЗначениеЗаполнено(ВосстановитьПростоеЗначение(Старое)) Тогда Возврат Результат; КонецЕсли;
    КонецЕсли;
    Нормальное = НормализоватьЗначение(Новое.value);
    Если Не ТочноРавныПереносимыеЗначения(Старое, Нормальное) Тогда Результат.Вставить("Значение", Нормальное); КонецЕсли;
    Возврат Результат;
КонецФункции
Функция СнимокОперацииЗагрузки(Операция)
    Метрика054 = НачатьМетрикуЗагрузки("shared");
    Попытка Результат = СнимокОперацииЗагрузкиБезПрофилирования(Операция);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "targetSnapshotOperation", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "targetSnapshotOperation");
    Возврат Результат;
КонецФункции
Функция СнимокОперацииЗагрузкиБезПрофилирования(Операция)
    Если Поле(Операция, "kind", "catalog") = "constant" Тогда Возврат СнимокКонстантыЗагрузки(Поле(Операция.target, "type")); КонецЕсли;
    Возврат СнимокОбъектаИНаборовNext(Операция);
КонецФункции
Процедура ДобавитьКонстантыВПлан(План, Основание, Разрешенные)
    Для Каждого Запись Из Основание.constants Цикл
        Правило = Запись.rule; Имя = Поле(Правило, "sourceType"); Имена = Новый Массив; Имена.Добавить("Значение");
        Операция = Новый Структура("kind,key,source,target,rule,sourceFields,action,reason,before,after,names,dependencies,isGroup,matchMethod",
            "constant", "constant:" + Поле(Правило, "ruleId"), Новый Структура("type", Имя), Новый Структура("type", Поле(Правило, "targetType")), Правило, Запись.fields,
            "skip", Запись.reason, Неопределено, Новый Соответствие, Имена, Новый Массив, Ложь, "");
        План.operations.Добавить(Операция);
        Если Не ПустаяСтрока(Запись.reason) Тогда Операция.action = "blocked"; Продолжить; КонецЕсли;
        Если Поле(Правило, "selection") = "matchOnly" Или СтрРазделить("skip,matchOnly,createOnly", ",").Найти(Поле(Правило, "writeMode")) <> Неопределено Тогда Продолжить; КонецЕсли;
        Попытка
            Операция.before = СнимокКонстантыЗагрузки(Поле(Правило, "targetType"));
            Операция.after = ПоляНазначенияКонстанты(Запись.fields, Правило, План.rules, Разрешенные, Операция.before);
            Операция.action = ?(Операция.after.Количество() = 0, "noop", "update");
            Для Каждого Пара Из Операция.after Цикл
                Если Поле(Пара.Значение, "kind") <> "Ref" Тогда Продолжить; КонецЕсли;
                Для Каждого Связь Из План.bindings Цикл
                    Если ТочноРавныПереносимыеЗначения(Поле(Связь, "target"), Новый Структура("type,uuid", Поле(Пара.Значение, "type"), Поле(Пара.Значение, "uuid"))) Тогда Операция.dependencies.Добавить(КлючСсылкиСопоставления(Поле(Связь, "source"))); КонецЕсли;
                КонецЦикла;
            КонецЦикла;
        Исключение Операция.action = "blocked"; Операция.reason = ОписаниеОшибки(); КонецПопытки;
    КонецЦикла;
КонецПроцедуры
Функция БайтыZIP(Поток, Смещение, Количество)
    Если Смещение < 0 Или Количество < 0 Или Количество > 4194304 Тогда
        ОшибкаКонтракта("zip", НСтр("ru='Недопустимый диапазон ZIP.'"));
    КонецЕсли;
    Буфер = Новый БуферДвоичныхДанных(Количество);
    Если Количество = 0 Тогда
        Возврат Буфер;
    КонецЕсли;
    Поток.Перейти(Смещение, ПозицияВПотоке.Начало);
    Если Поток.Прочитать(Буфер, 0, Количество) <> Количество Тогда
        ОшибкаКонтракта("zip", НСтр("ru='ZIP обрезан.'"));
    КонецЕсли;
    Возврат Буфер;
КонецФункции
Функция ЦелоеZIP(Буфер, Смещение, Количество)
    Результат = 0;
    Множитель = 1;
    Для Индекс = 0 По Количество - 1 Цикл
        Результат = Результат + Буфер.Получить(Смещение + Индекс) * Множитель;
        Множитель = Множитель * 256;
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ИмяZIPИзБайтов(Буфер)
    Имя = "";
    Для Индекс = 0 По Буфер.Размер - 1 Цикл
        Код = Буфер.Получить(Индекс);
        Если Код < 32 Или Код > 126 Тогда
            ОшибкаКонтракта("zip", НСтр("ru='Имена членов ZIP должны быть ASCII.'"));
        КонецЕсли;
        Имя = Имя + Символ(Код);
    КонецЦикла;
    Возврат Имя;
КонецФункции
Функция ДопустимоеИмяЧасти(Имя)
    Возврат СтрПодобнаПоРегулярномуВыражению(Имя, "^Data/part-[0-9]{6}\.xml$");
КонецФункции
Процедура ПроверитьИмяЧленаZIP(Имя)
    Если Имя <> "Manifest.xml" И Имя <> "Metadata.xml" И Имя <> "Rules.json" И Имя <> "References.xml" И Не ДопустимоеИмяЧасти(Имя) Тогда
        ОшибкаКонтракта("zip", НСтр("ru='Недопустимый путь или неизвестное имя члена пакета.'"));
    КонецЕсли;
КонецПроцедуры
Процедура ПроверитьДополнительныеПоляZIP(Буфер)
    Смещение = 0;
    Пока Смещение < Буфер.Размер Цикл
        Если Смещение + 4 > Буфер.Размер Тогда
            ОшибкаКонтракта("zip.extra", НСтр("ru='Обрезано дополнительное поле ZIP.'"));
        КонецЕсли;
        Вид = ЦелоеZIP(Буфер, Смещение, 2);
        Длина = ЦелоеZIP(Буфер, Смещение + 2, 2);
        Если (Вид <> 21589 И Вид <> 10) Или Смещение + 4 + Длина > Буфер.Размер Тогда
            ОшибкаКонтракта("zip.extra", НСтр("ru='Неизвестное дополнительное поле ZIP. Разрешены только метки времени.'"));
        КонецЕсли;
        Смещение = Смещение + 4 + Длина;
    КонецЦикла;
КонецПроцедуры
Функция ПроверитьСтруктуруZIP(Путь)
    Файл = Новый Файл(Путь);
    РазмерФайла = Файл.Размер();
    Если РазмерФайла < 22 Или РазмерФайла > ЛимитыФормата().totalBytes + 1048576 Тогда
        ОшибкаКонтракта("zip", НСтр("ru='Недопустимый размер контейнера.'"));
    КонецЕсли;
    Поток = Новый ФайловыйПоток(Путь, РежимОткрытияФайла.Открыть, ДоступКФайлу.Чтение);
    Записи = Новый Соответствие;
    Попытка
        РазмерХвоста = Мин(РазмерФайла, 65557);
        Хвост = БайтыZIP(Поток, РазмерФайла - РазмерХвоста, РазмерХвоста);
        КонецКаталога = -1;
        Смещение = РазмерХвоста - 22;
        Пока Смещение >= 0 Цикл
            Если ЦелоеZIP(Хвост, Смещение, 4) = 101010256 Тогда
                Если Смещение + 22 + ЦелоеZIP(Хвост, Смещение + 20, 2) = РазмерХвоста Тогда
                    КонецКаталога = РазмерФайла - РазмерХвоста + Смещение;
                    Прервать;
                КонецЕсли;
            КонецЕсли;
            Смещение = Смещение - 1;
        КонецЦикла;
        Если КонецКаталога < 0 Тогда
            ОшибкаКонтракта("zip", НСтр("ru='Отсутствует корректный конец центрального каталога.'"));
        КонецЕсли;
        Заголовок = БайтыZIP(Поток, КонецКаталога, 22);
        Количество = ЦелоеZIP(Заголовок, 10, 2);
        РазмерКаталога = ЦелоеZIP(Заголовок, 12, 4);
        НачалоКаталога = ЦелоеZIP(Заголовок, 16, 4);
        Если ЦелоеZIP(Заголовок, 4, 2) <> 0 Или ЦелоеZIP(Заголовок, 6, 2) <> 0
            Или ЦелоеZIP(Заголовок, 8, 2) <> Количество Или Количество < 5
            Или Количество > ЛимитыФормата().entries Или РазмерКаталога > 4194304
            Или НачалоКаталога + РазмерКаталога <> КонецКаталога Тогда
            ОшибкаКонтракта("zip", НСтр("ru='Многотомный, ZIP64 или некорректный каталог не поддерживается.'"));
        КонецЕсли;
        Позиция = НачалоКаталога;
        ОбщийРазмер = 0;
        Диапазоны = Новый ТаблицаЗначений;
        Диапазоны.Колонки.Добавить("Начало");
        Диапазоны.Колонки.Добавить("Конец");
        Для Индекс = 1 По Количество Цикл
            Центр = БайтыZIP(Поток, Позиция, 46);
            Если ЦелоеZIP(Центр, 0, 4) <> 33639248 Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Повреждён заголовок центрального каталога.'"));
            КонецЕсли;
            ДлинаИмени = ЦелоеZIP(Центр, 28, 2);
            ДополнительныйРазмер = ЦелоеZIP(Центр, 30, 2) + ЦелоеZIP(Центр, 32, 2);
            Если ДлинаИмени < 1 Или ДлинаИмени > 250 Или Позиция + 46 + ДлинаИмени + ДополнительныйРазмер > КонецКаталога Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Некорректное имя ZIP.'"));
            КонецЕсли;
            Имя = ИмяZIPИзБайтов(БайтыZIP(Поток, Позиция + 46, ДлинаИмени));
            ПроверитьИмяЧленаZIP(Имя);
            Если ЕстьПоле(Записи, Имя) Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Повторяющийся член ZIP.'"));
            КонецЕсли;
            Флаги = ЦелоеZIP(Центр, 8, 2);
            ДопустимыеФлаги = Флаги;
            Если ДопустимыеФлаги >= 2048 Тогда
                ДопустимыеФлаги = ДопустимыеФлаги - 2048;
            КонецЕсли;
            Если ДопустимыеФлаги < 0 Или ДопустимыеФлаги > 14 Или ДопустимыеФлаги / 2 <> Цел(ДопустимыеФлаги / 2) Тогда
                ОшибкаКонтракта("zip.flags", НСтр("ru='Неподдерживаемые флаги ZIP.'"));
            КонецЕсли;
            ПроверитьДополнительныеПоляZIP(БайтыZIP(Поток, Позиция + 46 + ДлинаИмени, ЦелоеZIP(Центр, 30, 2)));
            Метод = ЦелоеZIP(Центр, 10, 2);
            РазмерСжатого = ЦелоеZIP(Центр, 20, 4);
            РазмерНесжатого = ЦелоеZIP(Центр, 24, 4);
            Атрибуты = ЦелоеZIP(Центр, 38, 4);
            UnixТип = Цел(Цел(Атрибуты / 65536) / 4096);
            ЭтоКаталог = Цел(Атрибуты / 16) - Цел(Атрибуты / 32) * 2 = 1;
            ЭтоТочкаПовторногоАнализа = Цел(Атрибуты / 1024) - Цел(Атрибуты / 2048) * 2 = 1;
            Если Флаги - Цел(Флаги / 2) * 2 = 1 Или (Метод <> 0 И Метод <> 8)
                Или ЦелоеZIP(Центр, 34, 2) <> 0 Или (UnixТип <> 0 И UnixТип <> 8)
                Или ЭтоКаталог Или ЭтоТочкаПовторногоАнализа Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Ссылки, каталоги, шифрование или метод сжатия ZIP не поддерживаются.'"));
            КонецЕсли;
            ОбщийРазмер = ОбщийРазмер + РазмерНесжатого;
            Если РазмерНесжатого > ЛимитыФормата().partBytes Или ОбщийРазмер > ЛимитыФормата().totalBytes
                Или РазмерНесжатого > ЛимитыФормата().ratio * Макс(1, РазмерСжатого) Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Превышены лимиты распаковки ZIP.'"));
            КонецЕсли;
            ЛокальноеСмещение = ЦелоеZIP(Центр, 42, 4);
            Локальный = БайтыZIP(Поток, ЛокальноеСмещение, 30);
            ЛокальнаяДлина = ЦелоеZIP(Локальный, 26, 2);
            ПроверитьДополнительныеПоляZIP(БайтыZIP(Поток, ЛокальноеСмещение + 30 + ЛокальнаяДлина, ЦелоеZIP(Локальный, 28, 2)));
            НачалоДанных = ЛокальноеСмещение + 30 + ЛокальнаяДлина + ЦелоеZIP(Локальный, 28, 2);
            КонецДанных = НачалоДанных + РазмерСжатого;
            Если ЦелоеZIP(Локальный, 0, 4) <> 67324752 Или ЦелоеZIP(Локальный, 6, 2) <> Флаги
                Или ЦелоеZIP(Локальный, 8, 2) <> Метод Или ЛокальнаяДлина <> ДлинаИмени
                Или КонецДанных > НачалоКаталога Или НачалоДанных > НачалоКаталога Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Локальный и центральный заголовки не согласованы.'"));
            КонецЕсли;
            Если ИмяZIPИзБайтов(БайтыZIP(Поток, ЛокальноеСмещение + 30, ЛокальнаяДлина)) <> Имя Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Имена локального и центрального заголовков различаются.'"));
            КонецЕсли;
            Дескриптор = Цел(Флаги / 8) - Цел(Флаги / 16) * 2 = 1;
            CRC = ЦелоеZIP(Центр, 16, 4);
            Если Дескриптор Тогда
                ДанныеОРазмере = БайтыZIP(Поток, КонецДанных, 12);
                Сдвиг = 0;
                Если ЦелоеZIP(ДанныеОРазмере, 0, 4) = 134695760 Тогда
                    ДанныеОРазмере = БайтыZIP(Поток, КонецДанных, 16);
                    Сдвиг = 4;
                КонецЕсли;
                Если ЦелоеZIP(ДанныеОРазмере, Сдвиг, 4) <> CRC Или ЦелоеZIP(ДанныеОРазмере, Сдвиг + 4, 4) <> РазмерСжатого
                    Или ЦелоеZIP(ДанныеОРазмере, Сдвиг + 8, 4) <> РазмерНесжатого Тогда
                    ОшибкаКонтракта("zip", НСтр("ru='Повреждён дескриптор данных ZIP.'"));
                КонецЕсли;
                КонецДанных = КонецДанных + 12 + Сдвиг;
            ИначеЕсли ЦелоеZIP(Локальный, 14, 4) <> CRC Или ЦелоеZIP(Локальный, 18, 4) <> РазмерСжатого
                Или ЦелоеZIP(Локальный, 22, 4) <> РазмерНесжатого Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Размеры и CRC заголовков различаются.'"));
            КонецЕсли;
            Если КонецДанных > НачалоКаталога Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Данные перекрывают центральный каталог.'"));
            КонецЕсли;
            Если Метод = 0 Тогда
                Если РазмерСжатого <> РазмерНесжатого Тогда
                    ОшибкаКонтракта("zip", НСтр("ru='Размеры несжатого члена ZIP различаются.'"));
                КонецЕсли;
            Иначе
                ПроверитьРазмерДефлейт(Поток, НачалоДанных, РазмерСжатого, РазмерНесжатого);
            КонецЕсли;
            СтрокаДиапазона = Диапазоны.Добавить();
            СтрокаДиапазона.Начало = ЛокальноеСмещение;
            СтрокаДиапазона.Конец = КонецДанных;
            Записи.Вставить(Имя, Новый Структура("name,size,compressedSize", Имя, РазмерНесжатого, РазмерСжатого));
            Позиция = Позиция + 46 + ДлинаИмени + ДополнительныйРазмер;
        КонецЦикла;
        Если Позиция <> КонецКаталога Тогда
            ОшибкаКонтракта("zip", НСтр("ru='Некорректный размер центрального каталога.'"));
        КонецЕсли;
        Диапазоны.Сортировать("Начало");
        ПредыдущийКонец = 0;
        Для Каждого Диапазон Из Диапазоны Цикл
            Если Диапазон.Начало < ПредыдущийКонец Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Перекрывающиеся члены ZIP.'"));
            КонецЕсли;
            ПредыдущийКонец = Диапазон.Конец;
        КонецЦикла;
    Исключение
        Поток.Закрыть();
        ВызватьИсключение;
    КонецПопытки;
    Поток.Закрыть();
    Для Каждого Имя Из СтрРазделить("Manifest.xml,Metadata.xml,Rules.json,References.xml", ",") Цикл
        Если Не ЕстьПоле(Записи, Имя) Тогда
            ОшибкаКонтракта("zip", НСтр("ru='Нет обязательного файла пакета.'"));
        КонецЕсли;
    КонецЦикла;
    Возврат Записи;
КонецФункции
Функция КонтрактПоляПровайдера(Задание, Правило, Набор, Имя, Шапка)
    НачалоКонтракта = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Если Не ЕстьПоле(Задание, "fieldContracts054") Тогда Задание.Вставить("fieldContracts054", Новый Соответствие); КонецЕсли;
    КлючКонтракта = Поле(Правило, "ruleId") + ":" + Поле(Набор, "name") + ":" + Строка(Шапка) + ":" + Имя;
    Сохраненный = Задание.fieldContracts054.Получить(КлючКонтракта);
    Если Сохраненный <> Неопределено Тогда Возврат Сохраненный; КонецЕсли;
    ИмяПоля = Имя;
    Если Шапка Тогда
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл Если Поле(ПолеПравила, "source") = Имя Тогда ИмяПоля = Поле(ПолеПравила, "target"); КонецЕсли; КонецЦикла;
    КонецЕсли;
    Цель = ЦелевоеОписаниеНабора(Задание.rules, Правило, Набор);
    ТипПоля = Поле(ОписаниеПоляСхемы(Цель, ИмяПоля), "type");
    УчестьЗамерПодготовки(Задание, "fieldContract", НачалоКонтракта, Поле(Правило, "ruleId"), Поле(Набор, "name"));
    Задание.fieldContracts054.Вставить(КлючКонтракта, ТипПоля);
    Возврат ТипПоля;
КонецФункции
Процедура ПроверитьЗначениеКонтрактаПровайдера(Узел, ОписаниеТипов, Правила)
    Вид = Поле(Узел, "kind"); ИмяТипа = Вид;
    Если Вид = "Ref" И ЕстьПоле(Узел, "candidateDestinationTypes") Тогда Возврат; КонецЕсли;
    // Явные соответствия проверяются при активации значения общим конвейером зависимостей.
    Если Вид = "SystemEnum" Тогда ИмяТипа = Поле(Узел, "type"); КонецЕсли;
    Если Вид = "Ref" Или Вид = "EmptyRef" Или Вид = "Enum" Тогда ИмяТипа = ?(ЕстьПоле(Узел, "destinationType"), Поле(Узел, "destinationType"), ТипПриемникаПоКарте(Поле(Узел, "type"), Правила)); КонецЕсли;
    Если Поле(ОписаниеТипов, "types").Найти(ИмяТипа) = Неопределено Тогда ОшибкаКонтракта("query.value.type", НСтр("ru='Значение результата не соответствует типу целевого поля.'")); КонецЕсли;
    Если СтрРазделить("Ref,EmptyRef,Enum", ",").Найти(Вид) <> Неопределено Тогда Возврат; КонецЕсли;
    Значение = ЗначениеПараметраИсточника(Узел); Копия = Новый Соответствие;
    // Заменяется только массив types. Остальные ограничения читаются, вложенные узлы не меняются.
    Для Каждого ПараОписания Из ОписаниеТипов Цикл Копия.Вставить(ПараОписания.Ключ, ПараОписания.Значение); КонецЦикла;
    Копия.Вставить("types", МассивИзОдногоЗначения(ИмяТипа)); ТипСОграничениями = ЗначениеПараметраИсточника(Новый Структура("kind,description", "TypeDescription", Копия));
    ПроверитьЗначениеПоляЦели(Новый Структура("Тип", ТипСОграничениями), Значение);
КонецПроцедуры
Процедура ПроверитьКолонкиРезультатаПровайдера(РезультатПровайдера, Набор, Правило)
    Нужные = Новый Соответствие;
    Для Каждого Пара Из Поле(Набор, "columnMappings", Новый Соответствие) Цикл
        Если АктивнаЯвнаяСвязьНабора(Правило, Набор, Пара.Значение) Тогда Нужные.Вставить(Пара.Ключ, Истина); КонецЕсли;
    КонецЦикла;
    Для Каждого ИмяНастройки Из СтрРазделить("identityColumns,ownerKeyColumns", ",") Цикл
        Для Каждого Имя Из Поле(Набор, ИмяНастройки, Новый Массив) Цикл Нужные.Вставить(Имя, Истина); КонецЦикла;
    КонецЦикла;
    Для Каждого Пара Из Поле(Набор, "referenceMappings", Новый Соответствие) Цикл
        Если Не АктивнаЯвнаяСвязьНабора(Правило, Набор, Пара.Ключ) Тогда Продолжить; КонецЕсли;
        Нужные.Вставить(Поле(Пара.Значение, "column"), Истина);
    КонецЦикла;
    Порядок = Поле(Набор, "orderColumn", ""); Если Не ПустаяСтрока(Порядок) Тогда Нужные.Вставить(Порядок, Истина); КонецЕсли;
    Роль = Поле(Набор, "role");
    Если СтрРазделить("header,tablePart,registerSet", ",").Найти(Роль) <> Неопределено Тогда
        Нужные.Вставить("UUID", Истина);
        КолонкаUUID = РезультатПровайдера.Колонки.Найти("UUID");
        Если КолонкаUUID <> Неопределено Тогда
            ЕстьТипUUID = Ложь;
            Для Каждого ТипКолонки Из КолонкаUUID.ТипЗначения.Типы() Цикл
                Если ТипКолонки = Тип("УникальныйИдентификатор") Или ТипКолонки = Тип("Строка") Тогда ЕстьТипUUID = Истина;
                ИначеЕсли ТипКолонки <> Тип("Null") Тогда ОшибкаКонтракта("query.uuid.columnType", НСтр("ru='Колонка UUID должна содержать UUID или строки UUID.'")); КонецЕсли;
            КонецЦикла;
            Если Не ЕстьТипUUID Тогда ОшибкаКонтракта("query.uuid.columnType", НСтр("ru='Тип колонки UUID не допускает непустую идентичность.'")); КонецЕсли;
        КонецЕсли;
    КонецЕсли;
    Если Роль = "header" Или Роль = "constant" Тогда
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Если Не Поле(ПолеПравила, "export") Тогда Продолжить; КонецЕсли;
            Имя = Поле(ПолеПравила, "source"); Если ЕстьПоле(Поле(Набор, "referenceMappings", Новый Соответствие), Имя) Тогда Продолжить; КонецЕсли;
            Если Поле(Поле(Правило, "identity"), "kind") = "sourceReference" Тогда
                Если НайтиСтандартноеПолеВыгрузки(ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType")), Имя) <> Неопределено Тогда Продолжить; КонецЕсли;
            КонецЕсли;
            Колонка = Имя; Для Каждого Пара Из Поле(Набор, "columnMappings", Новый Соответствие) Цикл Если Пара.Значение = Имя Тогда Колонка = Пара.Ключ; КонецЕсли; КонецЦикла;
            Нужные.Вставить(Колонка, Истина);
        КонецЦикла;
    КонецЕсли;
    Для Каждого Пара Из Нужные Цикл Если РезультатПровайдера.Колонки.Найти(Пара.Ключ) = Неопределено Тогда ОшибкаКонтракта("query.column." + Пара.Ключ, НСтр("ru='Обязательная колонка отсутствует в результате, в том числе в пустом наборе.'")); КонецЕсли; КонецЦикла;
    Если Роль = "registerSet" Тогда
        ПроверитьКлючВладельцаНабора(Набор);
    КонецЕсли;
КонецПроцедуры
Функция СоответствуетТипуJSON(Значение, ОжидаемыйТип)
    Если ОжидаемыйТип = "object" Тогда
        Возврат ЭтоОбъектJSON(Значение);
    ИначеЕсли ОжидаемыйТип = "array" Тогда
        Возврат ТипЗнч(Значение) = Тип("Массив");
    ИначеЕсли ОжидаемыйТип = "string" Тогда
        Возврат ТипЗнч(Значение) = Тип("Строка");
    ИначеЕсли ОжидаемыйТип = "boolean" Тогда
        Возврат ТипЗнч(Значение) = Тип("Булево");
    ИначеЕсли ОжидаемыйТип = "integer" Тогда
        Если ТипЗнч(Значение) <> Тип("Число") Тогда
            Возврат Ложь;
        КонецЕсли;
        Возврат Значение = Цел(Значение);
    КонецЕсли;
    ОшибкаКонтракта("schema", НСтр("ru='Неизвестный тип схемы.'"));
КонецФункции
Процедура ПроверитьУзелСхемы(Данные, Схема, Корень, Путь, Глубина = 0)
    Если Глубина > 64 Тогда
        ОшибкаКонтракта(Путь, НСтр("ru='Превышена вложенность данных.'"));
    КонецЕсли;
    Если ЕстьПоле(Схема, "$ref") Тогда
        СсылкаСхемы = Поле(Схема, "$ref");
        Если Лев(СсылкаСхемы, 8) <> "#/$defs/" Тогда
            ОшибкаКонтракта("schema", НСтр("ru='Внешняя ссылка схемы запрещена.'"));
        КонецЕсли;
        ПроверитьУзелСхемы(Данные, Поле(Поле(Корень, "$defs"), Сред(СсылкаСхемы, 9)), Корень, Путь, Глубина + 1);
        Возврат;
    КонецЕсли;
    Если ЕстьПоле(Схема, "oneOf") Тогда
        Совпадений = 0;
        Для Каждого Вариант Из Поле(Схема, "oneOf") Цикл
            // Обязательный kind с const делает остальные варианты несовместимыми.
            // Не создаём исключения для доказуемо невозможных ветвей oneOf.
            // Варианты без такого дискриминатора проверяются полностью, как прежде.
            Если ЭтоОбъектJSON(Данные) И ЕстьПоле(Данные, "kind") Тогда
                СвойстваВарианта = Поле(Вариант, "properties", Новый Соответствие);
                ВидВарианта = Поле(СвойстваВарианта, "kind", Новый Соответствие);
                Если Поле(Вариант, "type", "") = "object"
                    И Поле(Вариант, "required", Новый Массив).Найти("kind") <> Неопределено
                    И ЕстьПоле(ВидВарианта, "const") Тогда
                    Если ТипЗнч(Поле(Данные, "kind")) <> ТипЗнч(Поле(ВидВарианта, "const"))
                        Или Поле(Данные, "kind") <> Поле(ВидВарианта, "const") Тогда Продолжить; КонецЕсли;
                КонецЕсли;
            КонецЕсли;
            Попытка
                ПроверитьУзелСхемы(Данные, Вариант, Корень, Путь, Глубина + 1);
                Совпадений = Совпадений + 1;
            Исключение
                Если СтрНайти(ОписаниеОшибки(), "UDE_CONTRACT:") = 0 Тогда
                    ВызватьИсключение;
                КонецЕсли;
            КонецПопытки;
        КонецЦикла;
        Если Совпадений <> 1 Тогда
            ОшибкаКонтракта(Путь, НСтр("ru='Данные не соответствуют единственному допустимому варианту.'"));
        КонецЕсли;
        Возврат;
    КонецЕсли;
    Если ЕстьПоле(Схема, "const") Тогда
        Константа = Поле(Схема, "const");
        Если ТипЗнч(Данные) <> ТипЗнч(Константа) Или Данные <> Константа Тогда
            ОшибкаКонтракта(Путь, НСтр("ru='Неизвестная версия или недопустимый признак.'"));
        КонецЕсли;
    КонецЕсли;
    Если ЕстьПоле(Схема, "enum") Тогда
        Если Поле(Схема, "enum").Найти(Данные) = Неопределено Тогда
            ОшибкаКонтракта(Путь, НСтр("ru='Недопустимый вариант значения.'"));
        КонецЕсли;
    КонецЕсли;
    Если ЕстьПоле(Схема, "type") Тогда
        Если Не СоответствуетТипуJSON(Данные, Поле(Схема, "type")) Тогда
            ОшибкаКонтракта(Путь, НСтр("ru='Неверный тип значения.'"));
        КонецЕсли;
    КонецЕсли;
    Если ТипЗнч(Данные) = Тип("Строка") Тогда
        Если СтрДлина(Данные) < Поле(Схема, "minLength", 0) Или СтрДлина(Данные) > Поле(Схема, "maxLength", 2147483647) Тогда
            ОшибкаКонтракта(Путь, НСтр("ru='Недопустимая длина строки.'"));
        КонецЕсли;
        Если ЕстьПоле(Схема, "pattern") Тогда
            Если Не СтрПодобнаПоРегулярномуВыражению(Данные, Поле(Схема, "pattern")) Тогда
                ОшибкаКонтракта(Путь, НСтр("ru='Неверный формат строки.'"));
            КонецЕсли;
        КонецЕсли;
    ИначеЕсли ТипЗнч(Данные) = Тип("Число") Тогда
        Если Данные < Поле(Схема, "minimum", 0) Или Данные > Поле(Схема, "maximum", 2147483647) Тогда
            ОшибкаКонтракта(Путь, НСтр("ru='Число вне допустимого диапазона.'"));
        КонецЕсли;
    ИначеЕсли ТипЗнч(Данные) = Тип("Массив") Тогда
        Если Данные.Количество() < Поле(Схема, "minItems", 0) Тогда
            ОшибкаКонтракта(Путь, НСтр("ru='Недостаточно элементов массива.'"));
        КонецЕсли;
        Индекс = 0;
        Для Каждого Элемент Из Данные Цикл
            ПроверитьУзелСхемы(Элемент, Поле(Схема, "items"), Корень, Путь + "[" + Строка(Индекс) + "]", Глубина + 1);
            Индекс = Индекс + 1;
        КонецЦикла;
    ИначеЕсли ЭтоОбъектJSON(Данные) Тогда
        Для Каждого Имя Из Поле(Схема, "required", Новый Массив) Цикл
            Если Не ЕстьПоле(Данные, Имя) Тогда
                ОшибкаКонтракта(Путь + "." + Имя, НСтр("ru='Отсутствует обязательное поле.'"));
            КонецЕсли;
        КонецЦикла;
        Свойства = Поле(Схема, "properties", Новый Соответствие);
        Для Каждого Пара Из Данные Цикл
            Если ЕстьПоле(Свойства, Пара.Ключ) Тогда
                ПроверитьУзелСхемы(Пара.Значение, Поле(Свойства, Пара.Ключ), Корень, Путь + "." + Пара.Ключ, Глубина + 1);
            Иначе
                Дополнительные = Поле(Схема, "additionalProperties", Ложь);
                Если ЭтоОбъектJSON(Дополнительные) Тогда
                    ПроверитьУзелСхемы(Пара.Значение, Дополнительные, Корень, Путь + "." + Пара.Ключ, Глубина + 1);
                ИначеЕсли Дополнительные <> Истина Тогда
                    ОшибкаКонтракта(Путь + "." + Пара.Ключ, НСтр("ru='Неизвестное поле.'"));
                КонецЕсли;
            КонецЕсли;
        КонецЦикла;
    КонецЕсли;
КонецПроцедуры
Процедура ПроверитьКонтракт(Вид, Данные) Экспорт
    Метрика054 = НачатьМетрикуЗагрузки("shared");
    Попытка ПроверитьКонтрактБезПрофилирования(Вид, Данные);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "contractValidation", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "contractValidation");
КонецПроцедуры
Процедура ПроверитьКонтрактБезПрофилирования(Вид, Данные)
    Схема = ВстроеннаяСхемаКонтрактов();
    Определения = Поле(Схема, "$defs");
    Если Не ЕстьПоле(Определения, Вид) Тогда
        ОшибкаКонтракта("schema", НСтр("ru='Неизвестный контракт.'"));
    КонецЕсли;
    ПроверитьУзелСхемы(Данные, Поле(Определения, Вид), Схема, Вид);
    Если Вид = "rules" Или Вид = "mappings" Или Вид = "manifest" Тогда
        Если Поле(Данные, "sourceParticipantId") = Поле(Данные, "targetParticipantId") Тогда
            ОшибкаКонтракта(Вид, НСтр("ru='Источник и приёмник должны иметь разные идентификаторы.'"));
        КонецЕсли;
    КонецЕсли;
    Если Вид = "rules" Тогда ОбновитьИндикаторыКлючей(Данные); КонецЕсли;
    ПроверитьВложенныеЗначения(Данные);
    ПроверитьСемантикуКонтракта(Вид, Данные);
КонецПроцедуры
Процедура ПроверитьВложенныеЗначения(Данные)
    Если ЭтоОбъектJSON(Данные) Тогда
        Вид = Поле(Данные, "kind", "");
        ЭтоОписаниеПеречисления = Вид = "Enum" И ЕстьПоле(Данные, "contractOrigin");
        // kind=Enum встречается и в схеме метаданных. Она уже проверена своим контрактом.
        Если Не ЭтоОписаниеПеречисления И СтрРазделить("Undefined,Null,String,Boolean,Number,Date,UUID,Binary,Ref,EmptyRef,Enum,SystemEnum,Type,TypeDescription", ",").Найти(Вид) <> Неопределено Тогда
            ПроверитьСемантикуЗначения(Данные);
        КонецЕсли;
        Для Каждого Пара Из Данные Цикл
            ПроверитьВложенныеЗначения(Пара.Значение);
        КонецЦикла;
    ИначеЕсли ТипЗнч(Данные) = Тип("Массив") Тогда
        Для Каждого Элемент Из Данные Цикл
            ПроверитьВложенныеЗначения(Элемент);
        КонецЦикла;
    КонецЕсли;
КонецПроцедуры
Функция ПрочитатьФайлКонтракта(Вид, Путь) Экспорт
    Метрика054 = НачатьМетрикуЗагрузки("shared");
    Попытка Результат = ПрочитатьФайлКонтрактаБезПрофилирования(Вид, Путь);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "contractRead", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "contractRead");
    Возврат Результат;
КонецФункции
Функция ПрочитатьФайлКонтрактаБезПрофилирования(Вид, Путь)
    Возврат РазобратьТекстКонтракта(Вид, ПрочитатьТекстФайла(Путь, ЛимитыФормата().jsonBytes));
КонецФункции
Функция РазобратьТекстКонтракта(Вид, Текст)
    Данные = ЗначениеИзJSON(Текст);
    ПроверитьКонтракт(Вид, Данные);
    Возврат Данные;
КонецФункции
Процедура ЗаписатьФайлКонтракта(Вид, Путь, Данные) Экспорт
    ПроверитьКонтракт(Вид, Данные);
    Если Вид = "mappings" И Поле(Данные, "entries").Количество() > 0 Тогда
        ОшибкаКонтракта(Вид, НСтр("ru='Сохранение непустой карты требует подтверждения существования целей. Оно будет доступно на этапе сопоставления.'"));
    КонецЕсли;
    ЗаписатьНовыйТекстФайла(Путь, JSONИзЗначения(Данные));
КонецПроцедуры
Функция СоздатьПрофиль(Наименование) Экспорт
    Профиль = Новый Структура("formatVersion,participantId,name", 1, НРег(Строка(Новый УникальныйИдентификатор)), Наименование);
    ПроверитьКонтракт("profile", Профиль);
    Возврат Профиль;
КонецФункции
Функция СоздатьПравила(Источник, Приемник) Экспорт
    Правила = Новый Структура("formatVersion,rulesId,revision,sourceParticipantId,targetParticipantId,commonParameters,objects",
        2, НРег(Строка(Новый УникальныйИдентификатор)), 0, Источник, Приемник, Новый Массив, Новый Массив);
    ПроверитьКонтракт("rules", Правила);
    Возврат Правила;
КонецФункции
Процедура ПроверитьНаправление(Данные, Источник, Приемник) Экспорт
    Если Поле(Данные, "sourceParticipantId") <> Источник Или Поле(Данные, "targetParticipantId") <> Приемник Тогда
        ОшибкаКонтракта("participants", НСтр("ru='Файл относится к другой паре участников или другому направлению.'"));
    КонецЕсли;
КонецПроцедуры
Функция НайтиСправочникВыгрузки(ПолноеИмя)
    Описание = Метаданные.НайтиПоПолномуИмени(ПолноеИмя);
    Если Описание = Неопределено Тогда
        ОшибкаКонтракта("export.catalog", НСтр("ru='Справочник не найден в текущей конфигурации.'"));
    КонецЕсли;
    Если Метаданные.Справочники.Найти(Описание.Имя) <> Описание Тогда
        ОшибкаКонтракта("export.catalog", НСтр("ru='На этом шаге выберите один справочник.'"));
    КонецЕсли;
    Возврат Описание;
КонецФункции
Функция ПоляСправочникаВыгрузки(ПолноеИмя) Экспорт
    Описание = НайтиСправочникВыгрузки(ПолноеИмя);
    Таблица = Новый ТаблицаЗначений;
    Для Каждого Имя Из СтрРазделить("Имя,Представление,Тип", ",") Цикл
        Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Строка"));
    КонецЦикла;
    Для Каждого Имя Из СтрРазделить("Стандартное,Выгружать,Искать,Записывать", ",") Цикл
        Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Булево"));
    КонецЦикла;
    Для Каждого ПолеМетаданных Из Описание.СтандартныеРеквизиты Цикл
        Если ПрименимоСтандартноеПолеВыгрузки(Описание, ПолеМетаданных.Имя) Тогда
            ДобавитьПолеВыбораВыгрузки(Таблица, ПолеМетаданных, Истина);
        КонецЕсли;
    КонецЦикла;
    Для Каждого ПолеМетаданных Из Описание.Реквизиты Цикл
        ДобавитьПолеВыбораВыгрузки(Таблица, ПолеМетаданных, Ложь);
    КонецЦикла;
    Для Каждого Общий Из ОбщиеПоляВыгрузки(Описание) Цикл
        ДобавитьПолеВыбораВыгрузки(Таблица, Общий, Ложь);
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Процедура ДобавитьПолеВыбораВыгрузки(Таблица, Описание, Стандартное)
    СтрокаПоля = Таблица.Добавить();
    СтрокаПоля.Имя = Описание.Имя;
    СтрокаПоля.Представление = Описание.Синоним;
    СтрокаПоля.Тип = Строка(Описание.Тип);
    СтрокаПоля.Стандартное = Стандартное;
    СтрокаПоля.Выгружать = Стандартное;
    СтрокаПоля.Искать = Ложь;
    СтрокаПоля.Записывать = Ложь;
КонецПроцедуры
Функция НайтиСтандартноеПолеВыгрузки(Описание, Имя)
    Если Не ПрименимоСтандартноеПолеВыгрузки(Описание, Имя) Тогда
        Возврат Неопределено;
    КонецЕсли;
    Для Каждого ПолеМетаданных Из Описание.СтандартныеРеквизиты Цикл
        Если ПолеМетаданных.Имя = Имя Тогда
            Возврат ПолеМетаданных;
        КонецЕсли;
    КонецЦикла;
    Возврат Неопределено;
КонецФункции
Функция ПрименимоСтандартноеПолеВыгрузки(Описание, Имя)
    Вид = СтрРазделить(Описание.ПолноеИмя(), ".")[0];
    Если Вид = "ПланВидовРасчета" И СтрРазделить("Родитель,ЭтоГруппа,Владелец", ",").Найти(Имя) <> Неопределено Тогда Возврат Ложь; КонецЕсли;
    Если Вид = "Документ" И СтрРазделить("Родитель,ЭтоГруппа,Владелец,Код,Наименование", ",").Найти(Имя) <> Неопределено Тогда Возврат Ложь; КонецЕсли;
    Если Вид = "ПланВидовХарактеристик" И (Имя = "Родитель" Или Имя = "ЭтоГруппа") Тогда Возврат Описание.Иерархический; КонецЕсли;
    Если Вид = "ПланСчетов" И Имя = "Родитель" Тогда Возврат Истина; КонецЕсли;
    Если Вид = "ПланСчетов" И Имя = "ЭтоГруппа" Тогда Возврат Ложь; КонецЕсли;
    Если Вид <> "Справочник" И Имя = "Владелец" Тогда Возврат Ложь; КонецЕсли;
    Если Имя = "Родитель" Тогда
        Возврат Описание.Иерархический;
    ИначеЕсли Имя = "ЭтоГруппа" Тогда
        Возврат Описание.Иерархический И Описание.ВидИерархии = Метаданные.СвойстваОбъектов.ВидИерархии.ИерархияГруппИЭлементов;
    ИначеЕсли Имя = "Владелец" Тогда
        Возврат Описание.Владельцы.Количество() > 0;
    ИначеЕсли Имя = "Код" Тогда
        Возврат Описание.ДлинаКода > 0;
    ИначеЕсли Имя = "Наименование" Тогда
        Возврат Описание.ДлинаНаименования > 0;
    КонецЕсли;
    Возврат Истина;
КонецФункции
Функция СлужебноеПолеСправочника(Имя)
    Возврат СтрРазделить("Ссылка,ВерсияДанных,Предопределенный,ИмяПредопределенныхДанных,ЭтоГруппа", ",").Найти(Имя) <> Неопределено;
КонецФункции
Функция ОписаниеПоляВыгрузки(ПолеМетаданных, Стандартное)
    ТолькоЧтение = СлужебноеПолеСправочника(ПолеМетаданных.Имя);
    Общий = Метаданные.ОбщиеРеквизиты.Найти(ПолеМетаданных.Имя);
    Если Общий = ПолеМетаданных Тогда
        ТолькоЧтение = ТолькоЧтение Или Общий.РазделениеДанных <> Метаданные.СвойстваОбъектов.РазделениеДанныхОбщегоРеквизита.НеИспользовать;
    КонецЕсли;
    Результат = Новый Структура("name,type,standard,readOnly,required", ПолеМетаданных.Имя,
        КодироватьОписаниеТипов(ПолеМетаданных.Тип), Стандартное, ТолькоЧтение,
        ПолеМетаданных.ПроверкаЗаполнения = ПроверкаЗаполнения.ВыдаватьОшибку);
    // У значения константы синтетическая структура поля, без динамической связи.
    Если Общий <> ПолеМетаданных И ТипЗнч(ПолеМетаданных) <> Тип("Структура") Тогда
        Связь = ПолеМетаданных.СвязьПоТипу;
        Если Не ПустаяСтрока(Связь.ПутьКДанным) Тогда Результат.Вставить("typeLink", Новый Структура("path,item", Связь.ПутьКДанным, Связь.ЭлементСвязи)); КонецЕсли;
    КонецЕсли;
    Возврат Результат;
КонецФункции
Функция ОписаниеСправочникаВыгрузки(Описание, Поля)
    Объект = Новый Структура("kind,name,fields,tableParts,ownerTypes,hierarchy,predefined,recorders,keyFields,specialProperties,contractOrigin",
        "Catalog", Описание.ПолноеИмя(), Новый Массив, Новый Массив, Новый Массив, "none", Новый Массив, Новый Массив,
        Новый Массив, Новый Соответствие, "actualSource");
    Для Каждого ПолеДанных Из Поля Цикл
        Объект.fields.Добавить(ОписаниеПоляВыгрузки(ПолеДанных.metadata, ПолеДанных.standard));
    КонецЦикла;
    Для Каждого Владелец Из Описание.Владельцы Цикл
        Объект.ownerTypes.Добавить(Владелец.ПолноеИмя());
    КонецЦикла;
    Если Описание.Иерархический Тогда
        Объект.hierarchy = ?(Описание.ВидИерархии = Метаданные.СвойстваОбъектов.ВидИерархии.ИерархияГруппИЭлементов, "groups", "items");
    КонецЕсли;
    Возврат Объект;
КонецФункции
Функция СведенияОКонфигурацииВыгрузки()
    Сведения = Новый СистемнаяИнформация;
    Возврат Новый Структура("name,version,platform", Метаданные.Имя, Метаданные.Версия, Сведения.ВерсияПриложения);
КонецФункции
Процедура ДобавитьФрагментПровайдера(Задание, Вид, Фрагмент)
    Байтов = ПолучитьДвоичныеДанныеИзСтроки(Фрагмент).Размер();
    Если Байтов + 512 > Задание.partLimit Тогда ОшибкаКонтракта("query.record.size", НСтр("ru='Один объект или набор превышает размер части пакета.'")); КонецЕсли;
    Если Задание.bufferBytes + Байтов + 512 > Задание.partLimit Тогда СохранитьЧастьАвтовыгрузки(Задание); КонецЕсли;
    Если Вид = "object" Тогда Задание.buffer.Добавить(Фрагмент);
    ИначеЕсли Вид = "constant" Тогда Задание.constantBuffer.Добавить(Фрагмент);
    ИначеЕсли Вид = "register" Тогда Задание.registerBuffer.Добавить(Фрагмент);
    Иначе Задание.independentBuffer.Добавить(Фрагмент); КонецЕсли;
    Задание.bufferBytes = Задание.bufferBytes + Байтов; Задание.bufferRecords = Задание.bufferRecords + 1;
    Если Вид <> "object" И ЕстьПоле(Задание, "currentRule") Тогда
        ПравилоСостава = Задание.snapshotPlan.rules.Получить(Задание.currentRule).rule;
        Состав = СтрокаСоставаПравила(Задание, ПравилоСостава);
        Состав.bytes = Состав.bytes + Байтов;
        Если Вид = "constant" Тогда Состав.constants = Состав.constants + 1; ИначеЕсли Вид = "independent" Тогда Состав.registerRows = Состав.registerRows + 1; КонецЕсли;
    КонецЕсли;
КонецПроцедуры
Процедура ЗаписатьИдентичностьПровайдераXML(Запись, Идентичность)
    Узел = ЗначениеИзJSON(JSONИзЗначения(Идентичность)); Узел.Вставить("kind", "Ref"); ЗаписатьXMLЗначение(Запись, Узел);
КонецПроцедуры
Функция XMLОбъектаПровайдера(Объект, Задание = Неопределено)
    НачалоXML = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Запись = Новый ЗаписьXML; Запись.УстановитьСтроку(); Запись.ЗаписатьНачалоЭлемента("Object"); Запись.ЗаписатьАтрибут("type", Поле(Объект, "type")); Запись.ЗаписатьАтрибут("ruleId", Поле(Объект, "ruleId"));
    Запись.ЗаписатьНачалоЭлемента("Identity"); ЗаписатьИдентичностьПровайдераXML(Запись, Поле(Объект, "id")); Запись.ЗаписатьКонецЭлемента();
    Запись.ЗаписатьНачалоЭлемента("Fields"); ЗаписатьПоляВыгрузкиXML(Запись, Поле(Объект, "fields")); Запись.ЗаписатьКонецЭлемента();
    Если ЕстьПоле(Объект, "accountShape") Тогда
        ЗаписатьСтруктуруСчетаXML(Запись, Поле(Объект, "accountShape"));
    КонецЕсли;
    Запись.ЗаписатьНачалоЭлемента("TableParts");
    Для Каждого Часть Из Поле(Объект, "tableParts") Цикл
        Запись.ЗаписатьНачалоЭлемента("TablePart"); Запись.ЗаписатьАтрибут("name", Поле(Часть, "name")); Запись.ЗаписатьАтрибут("complete", ?(Поле(Часть, "complete"), "true", "false"));
        ЗаписатьСтрокиПровайдераXML(Запись, Поле(Часть, "rows"), Ложь); Запись.ЗаписатьКонецЭлемента();
    КонецЦикла;
    Запись.ЗаписатьКонецЭлемента(); Запись.ЗаписатьНачалоЭлемента("RegisterSetIds");
    Для Каждого ИД Из Поле(Объект, "registerSetIds") Цикл Запись.ЗаписатьНачалоЭлемента("Set"); Запись.ЗаписатьАтрибут("id", ИД); Запись.ЗаписатьКонецЭлемента(); КонецЦикла;
    Запись.ЗаписатьКонецЭлемента(); Запись.ЗаписатьКонецЭлемента(); ТекстXML = Запись.Закрыть();
    Если Задание <> Неопределено Тогда УчестьЗамерПодготовки(Задание, "objectXML", НачалоXML, Поле(Объект, "ruleId"), "", 1, ПолучитьДвоичныеДанныеИзСтроки(ТекстXML).Размер()); КонецЕсли;
    Возврат ТекстXML;
КонецФункции
Процедура ЗаписатьСтрокиПровайдераXML(Запись, Строки, Регистр, РежимБухгалтерии = "")
    Запись.ЗаписатьНачалоЭлемента("Rows");
    Для Каждого СтрокаДанных Из Строки Цикл
        Запись.ЗаписатьНачалоЭлемента("Row"); Если Регистр Тогда Запись.ЗаписатьНачалоЭлемента("Fields"); КонецЕсли;
        ЗаписатьПоляВыгрузкиXML(Запись, СтрокаДанных);
        Если Регистр Тогда Запись.ЗаписатьКонецЭлемента(); КонецЕсли;
        Если Не ПустаяСтрока(РежимБухгалтерии) Тогда ЗаписатьАналитикуБухгалтерииXML(Запись, АналитикаБухгалтерииИзПолей(СтрокаДанных, РежимБухгалтерии = "correspondent")); КонецЕсли;
        Запись.ЗаписатьКонецЭлемента();
    КонецЦикла;
    Запись.ЗаписатьКонецЭлемента();
КонецПроцедуры
Функция ПолнотаНабораПровайдера(Набор)
    Если Поле(Набор, "completeness") = "requiresConfirmation" Тогда ОшибкаКонтракта("query.complete.legacy", НСтр("ru='Прежний набор требует подтверждения полноты. Явно перенастройте либо исключите его; автоматическое преобразование запрещено.'")); КонецЕсли;
    Возврат Поле(Набор, "completeness") = "complete";
КонецФункции
Процедура ПроверитьПривязкиКолонокПровайдера(Набор)
    Если (СтрРазделить("header,tablePart,registerSet", ",").Найти(Поле(Набор, "role")) <> Неопределено) И ЕстьПоле(Поле(Набор, "columnMappings", Новый Соответствие), "UUID") Тогда ОшибкаКонтракта("query.uuid.mapping", НСтр("ru='Служебную колонку UUID нельзя привязывать к обычному записываемому реквизиту.'")); КонецЕсли;
    ПроверитьКлючВладельцаНабора(Набор);
    Цели = Новый Соответствие;
    Для Каждого Пара Из Поле(Набор, "columnMappings", Новый Соответствие) Цикл ДобавитьУникальныйКлюч(Цели, Пара.Значение, "query.columns.duplicate"); КонецЦикла;
    Для Каждого Пара Из Поле(Набор, "referenceMappings", Новый Соответствие) Цикл
        Если СлужебнаяКолонкаНабора(Набор, Поле(Пара.Значение, "column")) Тогда ОшибкаКонтракта("query.uuid.mapping", НСтр("ru='Служебную колонку владельца нельзя использовать как обычную UUID-связь.'")); КонецЕсли;
        Если ЕстьПоле(Цели, Пара.Ключ) Тогда
            КолонкаСвязи = Поле(Пара.Значение, "column");
            Если Поле(Поле(Набор, "columnMappings", Новый Соответствие), КолонкаСвязи, "") <> Пара.Ключ Тогда ОшибкаКонтракта("query.columns.duplicate", НСтр("ru='Обычная привязка и UUID-связь противоречат друг другу.'")); КонецЕсли;
        Иначе Цели.Вставить(Пара.Ключ, Истина); КонецЕсли;
    КонецЦикла;
    Если Поле(Набор, "provider") = "query" И СтрРазделить("tablePart,registerSet,independentRegister", ",").Найти(Поле(Набор, "role")) <> Неопределено И Цели.Количество() = 0 Тогда
        ОшибкаКонтракта("query.columns", НСтр("ru='Для отдельного набора нужны явные привязки колонок к полям.'"));
    КонецЕсли;
КонецПроцедуры
Функция ЛимитыФормата() Экспорт
    Возврат Новый Структура("jsonBytes,partBytes,totalBytes,entries,ratio,depth", 4194304, 16777216, 67108864, 2048, 1000, 64);
КонецФункции
Процедура ОшибкаКонтракта(Путь, Причина)
    ВызватьИсключение СтрШаблон(НСтр("ru='UDE_CONTRACT: %1: %2'"), Путь, Причина);
КонецПроцедуры
Функция ЭтоОбъектJSON(Значение)
    Возврат ТипЗнч(Значение) = Тип("Структура") Или ТипЗнч(Значение) = Тип("Соответствие");
КонецФункции
Функция ЕстьПоле(Объект, Имя) Экспорт
    Если Не ЭтоОбъектJSON(Объект) Тогда
        Возврат Ложь;
    КонецЕсли;
    Если ТипЗнч(Объект) = Тип("Структура") Тогда
        // Произвольный JSON-ключ не может быть именем свойства структуры.
        Если ТипЗнч(Имя) <> Тип("Строка") Тогда Возврат Ложь; КонецЕсли;
        Попытка Возврат Объект.Свойство(Имя);
        Исключение Возврат Ложь; КонецПопытки;
    КонецЕсли;
    Если Объект.Получить(Имя) <> Неопределено Тогда Возврат Истина; КонецЕсли;
    // Получить не отличает отсутствующий ключ от существующего Неопределено.
    // В этом редком случае сохраняем точную прежнюю семантику наличия ключа.
    Для Каждого Пара Из Объект Цикл
        Если Пара.Ключ = Имя Тогда
            Возврат Истина;
        КонецЕсли;
    КонецЦикла;
    Возврат Ложь;
КонецФункции
Функция Поле(Объект, Имя, ПоУмолчанию = Неопределено) Экспорт
    Если ЕстьПоле(Объект, Имя) Тогда
        Возврат Объект[Имя];
    КонецЕсли;
    Возврат ПоУмолчанию;
КонецФункции
Функция ПрочитатьТекстФайла(Путь, МаксимальныйРазмер, ХешФайла = Неопределено)
    НачалоЗамера = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка Результат = ПрочитатьТекстФайлаБезЗамера(Путь, МаксимальныйРазмер, ХешФайла);
    Исключение УчестьТехническийЗамер("fileRead", НачалоЗамера, Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("fileRead", НачалоЗамера);
    Возврат Результат;
КонецФункции
Функция ПрочитатьТекстФайлаБезЗамера(Путь, МаксимальныйРазмер, ХешФайла = Неопределено)
    Файл = Новый Файл(Путь);
    Если Не Файл.Существует() Или Файл.ЭтоКаталог() Тогда
        ОшибкаКонтракта("file", НСтр("ru='Файл не найден.'"));
    КонецЕсли;
    Если Файл.Размер() > МаксимальныйРазмер Тогда
        ОшибкаКонтракта("file", НСтр("ru='Превышен допустимый размер файла.'"));
    КонецЕсли;
    Данные = Новый ДвоичныеДанные(Путь);
    Текст = ПолучитьСтрокуИзДвоичныхДанных(Данные, КодировкаТекста.UTF8);
    Если Лев(Текст, 1) = Символ(65279) Тогда
        Текст = Сред(Текст, 2);
    КонецЕсли;
    ХешДанных = Новый ХешированиеДанных(ХешФункция.SHA256);
    ХешДанных.Добавить(Данные);
    ХешТекста = Новый ХешированиеДанных(ХешФункция.SHA256);
    ХешТекста.Добавить(Текст);
    ХешСМаркерами = Новый ХешированиеДанных(ХешФункция.SHA256);
    ХешСМаркерами.Добавить(Base64Значение("77u/"));
    ХешСМаркерами.Добавить(Текст);
    ИсходныйХеш = ПолучитьHexСтрокуИзДвоичныхДанных(ХешДанных.ХешСумма);
    Если ИсходныйХеш <> ПолучитьHexСтрокуИзДвоичныхДанных(ХешТекста.ХешСумма)
        И ИсходныйХеш <> ПолучитьHexСтрокуИзДвоичныхДанных(ХешСМаркерами.ХешСумма) Тогда
        ОшибкаКонтракта("file", НСтр("ru='Файл не является корректным UTF-8.'"));
    КонецЕсли;
    ХешФайла = ИсходныйХеш;
    Возврат Текст;
КонецФункции
Процедура ЗаписатьНовыйТекстФайла(Путь, Текст)
    Метрика054 = НачатьМетрикуЗагрузки("shared");
    Попытка ЗаписатьНовыйТекстФайлаБезПрофилирования(Путь, Текст);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "fileWrite", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "fileWrite");
КонецПроцедуры
Процедура ЗаписатьНовыйТекстФайлаБезПрофилирования(Путь, Текст)
    Данные = ПолучитьДвоичныеДанныеИзСтроки(Текст, КодировкаТекста.UTF8);
    Источник = Данные.ОткрытьПотокДляЧтения();
    Приемник = Новый ФайловыйПоток(Путь, РежимОткрытияФайла.СоздатьНовый, ДоступКФайлу.Запись);
    Попытка
        Источник.КопироватьВ(Приемник);
        Приемник.СброситьБуферы();
    Исключение
        Источник.Закрыть();
        Приемник.Закрыть();
        ВызватьИсключение;
    КонецПопытки;
    Источник.Закрыть();
    Приемник.Закрыть();
КонецПроцедуры
Функция ХешФайла(Путь)
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Хеш = Новый ХешированиеДанных(ХешФункция.SHA256);
    Хеш.ДобавитьФайл(Путь);
    УчестьТехническийЗамер("fileSHA256", Начало);
    Возврат НРег(ПолучитьHexСтрокуИзДвоичныхДанных(Хеш.ХешСумма));
КонецФункции
Процедура СкопироватьОграниченныйФайл(Откуда, Куда, Максимум)
    Источник = Новый ФайловыйПоток(Откуда, РежимОткрытияФайла.Открыть, ДоступКФайлу.Чтение);
    Приемник = Новый ФайловыйПоток(Куда, РежимОткрытияФайла.СоздатьНовый, ДоступКФайлу.Запись);
    Попытка
        Всего = 0;
        Буфер = Новый БуферДвоичныхДанных(65536);
        Пока Истина Цикл
            Прочитано = Источник.Прочитать(Буфер, 0, 65536);
            Если Прочитано = 0 Тогда
                Прервать;
            КонецЕсли;
            Всего = Всего + Прочитано;
            Если Всего > Максимум Тогда
                ОшибкаКонтракта("file", НСтр("ru='Превышен размер файла при копировании.'"));
            КонецЕсли;
            Приемник.Записать(Буфер, 0, Прочитано);
        КонецЦикла;
        Приемник.СброситьБуферы();
    Исключение
        Источник.Закрыть();
        Приемник.Закрыть();
        ВызватьИсключение;
    КонецПопытки;
    Источник.Закрыть();
    Приемник.Закрыть();
КонецПроцедуры
Функция JSONИзЗначения(Значение) Экспорт
    НачалоЗамера = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка Результат = JSONИзЗначенияБезЗамера(Значение);
    Исключение УчестьТехническийЗамер("jsonWrite", НачалоЗамера, Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("jsonWrite", НачалоЗамера);
    Возврат Результат;
КонецФункции
Функция JSONИзЗначенияБезЗамера(Значение)
    Запись = Новый ЗаписьJSON;
    Запись.УстановитьСтроку();
    ЗаписатьJSON(Запись, Значение);
    Возврат Запись.Закрыть();
КонецФункции
Функция ЗначениеИзJSON(Текст) Экспорт
    НачалоЗамера = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка Результат = ЗначениеИзJSONБезЗамера(Текст);
    Исключение УчестьТехническийЗамер("jsonRead", НачалоЗамера, Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("jsonRead", НачалоЗамера);
    Возврат Результат;
КонецФункции
Процедура ПроверитьРазмерТекстаJSON(Текст)
    Если СтрДлина(Текст) > ЛимитыФормата().jsonBytes Тогда
        ОшибкаКонтракта("json", НСтр("ru='Превышен допустимый размер JSON.'"));
    КонецЕсли;
КонецПроцедуры
Функция ЗначениеИзJSONБезЗамера(Текст)
    ПроверитьРазмерТекстаJSON(Текст);
    Возврат РазобратьТекстJSON(Текст);
КонецФункции
Функция РазобратьТекстJSON(Текст)
    Чтение = Новый ЧтениеJSON;
    Стек = Новый Массив;
    Попытка
        Чтение.УстановитьСтроку(Текст);
        НачалоПроверки = ТекущаяУниверсальнаяДатаВМиллисекундах();
        Пока Чтение.Прочитать() Цикл
            Вид = Чтение.ТипТекущегоЗначения;
            Если Вид = ТипЗначенияJSON.НачалоОбъекта Или Вид = ТипЗначенияJSON.НачалоМассива Тогда
                Стек.Добавить(Новый Соответствие);
                Если Стек.Количество() > ЛимитыФормата().depth Тогда
                    ОшибкаКонтракта("json", НСтр("ru='Превышена допустимая вложенность JSON.'"));
                КонецЕсли;
            ИначеЕсли Вид = ТипЗначенияJSON.КонецОбъекта Или Вид = ТипЗначенияJSON.КонецМассива Тогда
                Стек.Удалить(Стек.Количество() - 1);
            ИначеЕсли Вид = ТипЗначенияJSON.ИмяСвойства Тогда
                Ключи = Стек[Стек.Количество() - 1];
                Ключ = Чтение.ТекущееЗначение;
                Если Ключи.Получить(Ключ) <> Неопределено Тогда
                    ОшибкаКонтракта("json", НСтр("ru='Повторяющееся имя свойства JSON.'"));
                КонецЕсли;
                Ключи.Вставить(Ключ, Истина);
            ИначеЕсли Вид = ТипЗначенияJSON.Число Тогда
                УправляющееЧисло = Чтение.ТекущееЗначение;
                Если УправляющееЧисло < 0 Или УправляющееЧисло > 2147483647 Или УправляющееЧисло <> Цел(УправляющееЧисло) Тогда
                    ОшибкаКонтракта("json", НСтр("ru='Управляющее число должно быть целым от 0 до 2147483647.'"));
                КонецЕсли;
            ИначеЕсли Вид = ТипЗначенияJSON.Комментарий Тогда
                ОшибкаКонтракта("json", НСтр("ru='Комментарии в файлах обмена запрещены.'"));
            КонецЕсли;
        КонецЦикла;
        Чтение.Закрыть();
        УчестьТехническийЗамер("jsonStructureLexical", НачалоПроверки);
        Чтение.УстановитьСтроку(Текст);
        НачалоРазбора = ТекущаяУниверсальнаяДатаВМиллисекундах();
        Значение = ПрочитатьJSON(Чтение, Истина);
        УчестьТехническийЗамер("jsonParse", НачалоРазбора);
    Исключение
        Чтение.Закрыть();
        ВызватьИсключение;
    КонецПопытки;
    Чтение.Закрыть();
    Возврат Значение;
КонецФункции
Функция ЕдинственныйXML(Узел, Имя)
    Найден = Неопределено;
    Для Каждого Ребенок Из Узел.children Цикл
        Если Ребенок.name = Имя Тогда
            Если Найден <> Неопределено Тогда
                ОшибкаКонтракта("xml." + Имя, НСтр("ru='Повторяющийся элемент.'"));
            КонецЕсли;
            Найден = Ребенок;
        КонецЕсли;
    КонецЦикла;
    Если Найден = Неопределено Тогда
        ОшибкаКонтракта("xml." + Имя, НСтр("ru='Отсутствует обязательный элемент.'"));
    КонецЕсли;
    Возврат Найден;
КонецФункции
Процедура ПроверитьДочерниеXML(Узел, Имена)
    Для Каждого Ребенок Из Узел.children Цикл
        Если СтрРазделить(Имена, ",").Найти(Ребенок.name) = Неопределено Тогда
            ОшибкаКонтракта("xml." + Ребенок.name, НСтр("ru='Неизвестный элемент.'"));
        КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Функция ЦелоеИзXML(Текст)
    Если ТипЗнч(Текст) <> Тип("Строка") Тогда
        ОшибкаКонтракта("xml", НСтр("ru='Нет обязательного числового атрибута.'"));
    КонецЕсли;
    Если Не СтрПодобнаПоРегулярномуВыражению(Текст, "^(0|[1-9][0-9]{0,9})$") Тогда
        ОшибкаКонтракта("xml", НСтр("ru='Недопустимый целый атрибут.'"));
    КонецЕсли;
    Результат = Число(Текст);
    Если Результат > 2147483647 Тогда
        ОшибкаКонтракта("xml", НСтр("ru='Атрибут вне диапазона.'"));
    КонецЕсли;
    Возврат Результат;
КонецФункции
Функция ПрочитатьМанифест(Путь)
    Корень = ПрочитатьXMLДерево(Путь, ЛимитыФормата().jsonBytes);
    Если Корень.name <> "Manifest" Тогда
        ОшибкаКонтракта("manifest", НСтр("ru='Некорректный корень манифеста.'"));
    КонецЕсли;
    ПроверитьФормуXMLУзла(Корень, "formatVersion,packageId,sourceParticipantId,targetParticipantId,createdAt,rulesId,rulesRevision");
    ПроверитьДочерниеXML(Корень, "Configuration,Files");
    Результат = Новый Соответствие;
    Для Каждого Пара Из Корень.attributes Цикл
        Результат.Вставить(Пара.Ключ, ?(Пара.Ключ = "formatVersion" Или Пара.Ключ = "rulesRevision", ЦелоеИзXML(Пара.Значение), Пара.Значение));
    КонецЦикла;
    Конфигурация = ЕдинственныйXML(Корень, "Configuration");
    ПроверитьФормуXMLУзла(Конфигурация, "name,version,platform");
    ПроверитьДочерниеXML(Конфигурация, "");
    Результат.Вставить("configuration", Конфигурация.attributes);
    Файлы = ЕдинственныйXML(Корень, "Files");
    ПроверитьФормуXMLУзла(Файлы, "");
    ПроверитьДочерниеXML(Файлы, "File");
    Список = Новый Массив;
    Для Каждого Файл Из Файлы.children Цикл
        ПроверитьФормуXMLУзла(Файл, "name,size,records,sha256");
        ПроверитьДочерниеXML(Файл, "");
        Элемент = Новый Соответствие;
        Для Каждого Пара Из Файл.attributes Цикл
            Элемент.Вставить(Пара.Ключ, ?(Пара.Ключ = "size" Или Пара.Ключ = "records", ЦелоеИзXML(Пара.Значение), Пара.Значение));
        КонецЦикла;
        Список.Добавить(Элемент);
    КонецЦикла;
    Результат.Вставить("files", Список);
    ПроверитьКонтракт("manifest", Результат);
    Возврат Результат;
КонецФункции
Функция ПрочитатьXMLКонтракт(Путь, ИмяКорня, Вид)
    Корень = ПрочитатьXMLДерево(Путь, ЛимитыФормата().partBytes);
    ПроверитьФормуXMLУзла(Корень, "formatVersion");
    Если Корень.name <> ИмяКорня Или Поле(Корень.attributes, "formatVersion") <> "1" Тогда
        ОшибкаКонтракта(Вид, НСтр("ru='Некорректный корень или версия XML-контракта.'"));
    КонецЕсли;
    ПроверитьДочерниеXML(Корень, "Definition");
    Определение = ЕдинственныйXML(Корень, "Definition");
    ПроверитьФормуXMLУзла(Определение, "", Истина);
    ПроверитьДочерниеXML(Определение, "");
    Данные = ЗначениеИзJSON(Определение.text);
    ПроверитьКонтракт(Вид, Данные);
    Возврат Данные;
КонецФункции
Функция ПрочитатьПоляXML(Узел)
    ПроверитьФормуXMLУзла(Узел, "");
    ПроверитьДочерниеXML(Узел, "Field");
    Поля = Новый Соответствие;
    Имена = Новый Соответствие;
    Для Каждого ПолеДанных Из Узел.children Цикл
        ПроверитьФормуXMLУзла(ПолеДанных, "name");
        Имя = Поле(ПолеДанных.attributes, "name");
        Если ТипЗнч(Имя) <> Тип("Строка") Или ПустаяСтрока(Имя) Или ПолеДанных.children.Количество() <> 1 Тогда
            ОшибкаКонтракта("xml.Field", НСтр("ru='Отсутствует имя или единственное значение поля.'"));
        КонецЕсли;
        Если Имена.Получить(НРег(Имя)) <> Неопределено Тогда
            ОшибкаКонтракта("xml.Field", НСтр("ru='Повторяющееся поле.'"));
        КонецЕсли;
        Имена.Вставить(НРег(Имя), Истина);
        Поля.Вставить(Имя, ПрочитатьXMLЗначение(ПолеДанных.children[0]));
    КонецЦикла;
    Возврат Поля;
КонецФункции
Функция ПрочитатьИдентичностьXML(Узел)
    ПроверитьФормуXMLУзла(Узел, "");
    Если Узел.children.Количество() <> 1 Тогда
        ОшибкаКонтракта("xml.Identity", НСтр("ru='Нет единственной идентичности.'"));
    КонецЕсли;
    Ссылка = ПрочитатьXMLЗначение(Узел.children[0]);
    Если Поле(Ссылка, "kind") <> "Ref" Тогда
        ОшибкаКонтракта("xml.Identity", НСтр("ru='Идентичность должна быть непустой ссылкой источника.'"));
    КонецЕсли;
    Ссылка.Удалить("kind");
    Возврат Ссылка;
КонецФункции
Функция НайтиXML(Узел, Имя)
    Для Каждого Ребенок Из Узел.children Цикл
        Если Ребенок.name = Имя Тогда
            Возврат ЕдинственныйXML(Узел, Имя);
        КонецЕсли;
    КонецЦикла;
    Возврат Неопределено;
КонецФункции
Функция ПрочитатьПарыСубконтоXML(Узел, СвойстваСчета = Ложь)
    ПроверитьФормуXMLУзла(Узел, "");
    ПроверитьДочерниеXML(Узел, "Subconto");
    Пары = Новый Массив;
    Для Каждого Пара Из Узел.children Цикл
        ПроверитьФормуXMLУзла(Пара, "");
        ИмяЗначения = ?(СвойстваСчета, "Properties", "Value");
        ПроверитьДочерниеXML(Пара, "Kind," + ИмяЗначения);
        Вид = ЕдинственныйXML(Пара, "Kind");
        ПроверитьФормуXMLУзла(Вид, "");
        Если Вид.children.Количество() <> 1 Тогда
            ОшибкаКонтракта("data.subconto", НСтр("ru='Нужен единственный вид субконто.'"));
        КонецЕсли;
        Запись = Новый Структура("kind", ПрочитатьXMLЗначение(Вид.children[0]));
        Значение = ЕдинственныйXML(Пара, ИмяЗначения);
        Если СвойстваСчета Тогда
            Запись.Вставить("properties", ПрочитатьПоляXML(Значение));
        Иначе
            ПроверитьФормуXMLУзла(Значение, "");
            Если Значение.children.Количество() <> 1 Тогда
                ОшибкаКонтракта("data.subconto", НСтр("ru='Нужно единственное значение субконто.'"));
            КонецЕсли;
            Запись.Вставить("value", ПрочитатьXMLЗначение(Значение.children[0]));
        КонецЕсли;
        Пары.Добавить(Запись);
    КонецЦикла;
    Возврат Пары;
КонецФункции
Функция ПрочитатьАналитикуXML(Узел)
    ПроверитьФормуXMLУзла(Узел, "mode");
    Режим = Поле(Узел.attributes, "mode");
    Имена = ?(Режим = "correspondent", "Debit,Credit", "Single");
    ПроверитьДочерниеXML(Узел, Имена);
    Результат = Новый Структура("mode", Режим);
    Для Каждого Имя Из СтрРазделить(Имена, ",") Цикл
        Результат.Вставить(НРег(Имя), ПрочитатьПарыСубконтоXML(ЕдинственныйXML(Узел, Имя)));
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ПрочитатьСтрокиXML(Узел, СтрокиРегистра = Ложь)
    ПроверитьФормуXMLУзла(Узел, "");
    ПроверитьДочерниеXML(Узел, "Row");
    Строки = Новый Массив;
    Для Каждого СтрокаДанных Из Узел.children Цикл
        Если Не СтрокиРегистра Тогда
            Строки.Добавить(ПрочитатьПоляXML(СтрокаДанных));
            Продолжить;
        КонецЕсли;
        ПроверитьФормуXMLУзла(СтрокаДанных, "");
        ПроверитьДочерниеXML(СтрокаДанных, "Fields,Analytics");
        Запись = Новый Структура("fields", ПрочитатьПоляXML(ЕдинственныйXML(СтрокаДанных, "Fields")));
        Аналитика = НайтиXML(СтрокаДанных, "Analytics");
        Если Аналитика <> Неопределено Тогда
            Запись.Вставить("analytics", ПрочитатьАналитикуXML(Аналитика));
        КонецЕсли;
        Строки.Добавить(Запись);
    КонецЦикла;
    Возврат Строки;
КонецФункции
Функция БулевоИзXML(Текст)
    Если Текст <> "true" И Текст <> "false" Тогда
        ОшибкаКонтракта("xml", НСтр("ru='Полнота набора должна быть указана явно.'"));
    КонецЕсли;
    Возврат Текст = "true";
КонецФункции
Функция ПрочитатьЧастьДанных(Путь) Экспорт
    Корень = ПрочитатьXMLДерево(Путь, ЛимитыФормата().partBytes);
    ПроверитьФормуXMLУзла(Корень, "formatVersion");
    Если Корень.name <> "Data" Или Поле(Корень.attributes, "formatVersion") <> "1" Тогда
        ОшибкаКонтракта("data", НСтр("ru='Неизвестная версия или корень части данных.'"));
    КонецЕсли;
    ПроверитьДочерниеXML(Корень, "Objects,RegisterSets,IndependentRecords,Constants");
    Результат = Новый Структура("formatVersion,objects,registerSets,independentRecords,constants", 1, Новый Массив, Новый Массив, Новый Массив, Новый Массив);
    Объекты = ЕдинственныйXML(Корень, "Objects");
    ПроверитьФормуXMLУзла(Объекты, "");
    ПроверитьДочерниеXML(Объекты, "Object");
    Для Каждого Объект Из Объекты.children Цикл
        ПроверитьФормуXMLУзла(Объект, "type,ruleId");
        ПроверитьДочерниеXML(Объект, "Identity,Fields,TableParts,RegisterSetIds,SpecialProperties,SubcontoKinds");
        СтрокаОбъекта = Новый Структура("type,id,ruleId,fields,tableParts,registerSetIds", Поле(Объект.attributes, "type"),
            ПрочитатьИдентичностьXML(ЕдинственныйXML(Объект, "Identity")), Поле(Объект.attributes, "ruleId"),
            ПрочитатьПоляXML(ЕдинственныйXML(Объект, "Fields")), Новый Массив, Новый Массив);
        Специальные = НайтиXML(Объект, "SpecialProperties");
        Если Специальные <> Неопределено Тогда
            СтрокаОбъекта.Вставить("specialProperties", ПрочитатьПоляXML(Специальные));
        КонецЕсли;
        ВидыСубконто = НайтиXML(Объект, "SubcontoKinds");
        Если ВидыСубконто <> Неопределено Тогда
            СтрокаОбъекта.Вставить("subcontoKinds", ПрочитатьПарыСубконтоXML(ВидыСубконто, Истина));
        КонецЕсли;
        Части = ЕдинственныйXML(Объект, "TableParts");
        ПроверитьФормуXMLУзла(Части, "");
        ПроверитьДочерниеXML(Части, "TablePart");
        Для Каждого Часть Из Части.children Цикл
            ПроверитьФормуXMLУзла(Часть, "name,complete");
            ПроверитьДочерниеXML(Часть, "Rows");
            СтрокаОбъекта.tableParts.Добавить(Новый Структура("name,complete,rows", Поле(Часть.attributes, "name"),
                БулевоИзXML(Поле(Часть.attributes, "complete")), ПрочитатьСтрокиXML(ЕдинственныйXML(Часть, "Rows"))));
        КонецЦикла;
        Наборы = ЕдинственныйXML(Объект, "RegisterSetIds");
        ПроверитьФормуXMLУзла(Наборы, "");
        ПроверитьДочерниеXML(Наборы, "Set");
        Для Каждого Набор Из Наборы.children Цикл
            ПроверитьФормуXMLУзла(Набор, "id");
            ПроверитьДочерниеXML(Набор, "");
            СтрокаОбъекта.registerSetIds.Добавить(Поле(Набор.attributes, "id"));
        КонецЦикла;
        Результат.objects.Добавить(СтрокаОбъекта);
    КонецЦикла;
    Регистры = ЕдинственныйXML(Корень, "RegisterSets");
    ПроверитьФормуXMLУзла(Регистры, "");
    ПроверитьДочерниеXML(Регистры, "RegisterSet");
    Для Каждого Набор Из Регистры.children Цикл
        ПроверитьФормуXMLУзла(Набор, "id,type,complete");
        ПроверитьДочерниеXML(Набор, "Owner,Rows");
        Результат.registerSets.Добавить(Новый Структура("id,type,owner,complete,rows", Поле(Набор.attributes, "id"), Поле(Набор.attributes, "type"),
            ПрочитатьИдентичностьXML(ЕдинственныйXML(Набор, "Owner")), БулевоИзXML(Поле(Набор.attributes, "complete")),
            ПрочитатьСтрокиXML(ЕдинственныйXML(Набор, "Rows"), Истина)));
    КонецЦикла;
    Независимые = ЕдинственныйXML(Корень, "IndependentRecords");
    ПроверитьФормуXMLУзла(Независимые, "");
    ПроверитьДочерниеXML(Независимые, "Record");
    Для Каждого Запись Из Независимые.children Цикл
        ПроверитьФормуXMLУзла(Запись, "type,ruleId,destinationType");
        ПроверитьДочерниеXML(Запись, "Key,Fields");
        Результат.independentRecords.Добавить(Новый Структура("type,key,fields", Поле(Запись.attributes, "type"),
            ПрочитатьПоляXML(ЕдинственныйXML(Запись, "Key")), ПрочитатьПоляXML(ЕдинственныйXML(Запись, "Fields"))));
        Для Каждого Атрибут Из СтрРазделить("ruleId,destinationType", ",") Цикл
            Если ЕстьПоле(Запись.attributes, Атрибут) Тогда Результат.independentRecords[Результат.independentRecords.Количество() - 1].Вставить(Атрибут, Поле(Запись.attributes, Атрибут)); КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    КонстантыДанных = ЕдинственныйXML(Корень, "Constants");
    ПроверитьФормуXMLУзла(КонстантыДанных, "");
    ПроверитьДочерниеXML(КонстантыДанных, "Constant");
    Для Каждого Константа Из КонстантыДанных.children Цикл
        ПроверитьФормуXMLУзла(Константа, "type,ruleId,destinationType");
        Если Константа.children.Количество() <> 1 Тогда
            ОшибкаКонтракта("data.constant", НСтр("ru='Нет единственного значения константы.'"));
        КонецЕсли;
        Результат.constants.Добавить(Новый Структура("type,value", Поле(Константа.attributes, "type"), ПрочитатьXMLЗначение(Константа.children[0])));
        Для Каждого Атрибут Из СтрРазделить("ruleId,destinationType", ",") Цикл
            Если ЕстьПоле(Константа.attributes, Атрибут) Тогда Результат.constants[Результат.constants.Количество() - 1].Вставить(Атрибут, Поле(Константа.attributes, Атрибут)); КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    ПроверитьКонтракт("data", Результат);
    Возврат Результат;
КонецФункции
Функция ПроверитьПакет(Путь, Источник, Приемник) Экспорт
    Метрика054 = НачатьМетрикуЗагрузки("prepare");
    Попытка Результат = ПроверитьПакетБезПрофилирования(Путь, Источник, Приемник);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "packageValidation", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "packageValidation");
    Возврат Результат;
КонецФункции
Функция ПроверитьПакетБезПрофилирования(Путь, Источник, Приемник)
    РабочийКаталог = КаталогВременныхФайлов() + "ude-check-" + Строка(Новый УникальныйИдентификатор);
    СоздатьКаталог(РабочийКаталог);
    Архив = Неопределено;
    Пути = Новый Соответствие;
    Попытка
        // Валидатор и платформенное извлечение читают один собственный снимок.
        Снимок = РабочийКаталог + "/container.exchange.zip";
        СкопироватьОграниченныйФайл(Путь, Снимок, ЛимитыФормата().totalBytes + 1048576);
        Записи = ПроверитьСтруктуруZIP(Снимок);
        Архив = Новый ЧтениеФайлаАрхива(Снимок);
        Если Архив.Элементы.Количество() <> Записи.Количество() Тогда
            ОшибкаКонтракта("zip", НСтр("ru='Список платформы отличается от проверенного каталога.'"));
        КонецЕсли;
        Для Каждого Элемент Из Архив.Элементы Цикл
            Имя = СтрЗаменить(Элемент.ИсходноеПолноеИмя, "\", "/");
            Если Не ЕстьПоле(Записи, Имя) Или ЕстьПоле(Пути, Имя) Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Имя платформенного списка не совпадает с проверенным.'"));
            КонецЕсли;
            НачалоИзвлечения054 = ТекущаяУниверсальнаяДатаВМиллисекундах();
            Попытка Архив.Извлечь(Элемент, РабочийКаталог, РежимВосстановленияПутейФайлаАрхива.НеВосстанавливать);
            Исключение УчестьТехническийЗамер("archiveExtract", НачалоИзвлечения054, Истина); ВызватьИсключение; КонецПопытки;
            УчестьТехническийЗамер("archiveExtract", НачалоИзвлечения054, Ложь, 1, Поле(Записи, Имя).size);
            ЧастиИмени = СтрРазделить(Имя, "/");
            ЛокальныйПуть = РабочийКаталог + "/" + ЧастиИмени[ЧастиИмени.Количество() - 1];
            ЛокальныйФайл = Новый Файл(ЛокальныйПуть);
            Если ЛокальныйФайл.Размер() <> Поле(Записи, Имя).size Тогда
                ОшибкаКонтракта("zip", НСтр("ru='Фактический размер члена ZIP отличается от проверенного.'"));
            КонецЕсли;
            Пути.Вставить(Имя, ЛокальныйПуть);
        КонецЦикла;
        Архив.Закрыть();
        Архив = Неопределено;
        Манифест = ПрочитатьМанифест(Пути.Получить("Manifest.xml"));
        ПроверитьНаправление(Манифест, Источник, Приемник);
        Если Поле(Манифест, "files").Количество() <> Записи.Количество() - 1 Тогда
            ОшибкаКонтракта("manifest", НСтр("ru='Состав манифеста не совпадает с ZIP.'"));
        КонецЕсли;
        Проверенные = Новый Соответствие;
        Для Каждого Описание Из Поле(Манифест, "files") Цикл
            Имя = Поле(Описание, "name");
            Если Имя = "Manifest.xml" Или Не ЕстьПоле(Записи, Имя) Или ЕстьПоле(Проверенные, Имя) Тогда
                ОшибкаКонтракта("manifest", НСтр("ru='Неизвестный или повторяющийся файл манифеста.'"));
            КонецЕсли;
            Если Поле(Описание, "size") <> Поле(Записи, Имя).size Или Поле(Описание, "sha256") <> ХешФайла(Пути.Получить(Имя)) Тогда
                ОшибкаКонтракта("manifest", НСтр("ru='Контрольная сумма или размер файла не совпадают.'"));
            КонецЕсли;
            Проверенные.Вставить(Имя, Описание);
        КонецЦикла;
        Правила = ПрочитатьФайлКонтракта("rules", Пути.Получить("Rules.json"));
        ПроверитьНаправление(Правила, Источник, Приемник);
        Если Поле(Правила, "rulesId") <> Поле(Манифест, "rulesId") Или Поле(Правила, "revision") <> Поле(Манифест, "rulesRevision") Тогда
            ОшибкаКонтракта("rules", НСтр("ru='Снимок правил отличается от манифеста.'"));
        КонецЕсли;
        СхемаМетаданных = ПрочитатьXMLКонтракт(Пути.Получить("Metadata.xml"), "Metadata", "metadata");
        Если Поле(СхемаМетаданных, "participantId") <> Источник Тогда
            ОшибкаКонтракта("metadata", НСтр("ru='Схема относится к другому источнику.'"));
        КонецЕсли;
        Ссылки = ПрочитатьXMLКонтракт(Пути.Получить("References.xml"), "References", "references");
        Если Поле(Проверенные, "Rules.json")["records"] <> Поле(Правила, "objects").Количество()
            Или Поле(Проверенные, "Metadata.xml")["records"] <> Поле(СхемаМетаданных, "objects").Количество()
            Или Поле(Проверенные, "References.xml")["records"] <> Поле(Ссылки, "entries").Количество() Тогда
            ОшибкаКонтракта("manifest.records", НСтр("ru='Число записей правил, метаданных или ссылок не совпадает с манифестом.'"));
        КонецЕсли;
        Для Каждого Имя Из СтрРазделить("name,version,platform", ",") Цикл
            Если Поле(Поле(СхемаМетаданных, "configuration"), Имя) <> Поле(Поле(Манифест, "configuration"), Имя) Тогда
                ОшибкаКонтракта("metadata.configuration", НСтр("ru='Описание конфигурации отличается от манифеста.'"));
            КонецЕсли;
        КонецЦикла;
        КлючиОбъектов = Новый Соответствие;
        КлючиНаборов = Новый Соответствие;
        КлючиЗаписей = Новый Соответствие; ЦелиКонстант = Новый Соответствие;
        ЧислоОбъектов = 0;
        ЧислоНаборов = 0;
        Для Каждого Пара Из Пути Цикл
            Если ДопустимоеИмяЧасти(Пара.Ключ) Тогда
                Часть = ПрочитатьЧастьДанных(Пара.Значение);
                Для Каждого Объект Из Часть.objects Цикл
                    ПравилоОбъекта = ПравилоПоИдентификатору(Правила, Поле(Объект, "ruleId"));
                    ИдентичностьОбъекта = НормализоватьНазначениеСсылкиПакета(Поле(Объект, "id"), Правила);
                    Если Поле(ИдентичностьОбъекта, "type") <> Поле(ПравилоОбъекта, "sourceType") Или Поле(ИдентичностьОбъекта, "destinationType") <> Поле(ПравилоОбъекта, "targetType") Тогда ОшибкаКонтракта("data.destination", НСтр("ru='Идентичность объекта не соответствует назначению его правила.'")); КонецЕсли;
                    ДобавитьУникальныйКлюч(КлючиОбъектов, КлючСсылкиСопоставления(ИдентичностьОбъекта), "data.objects");
                КонецЦикла;
                Для Каждого Набор Из Часть.registerSets Цикл
                    ДобавитьУникальныйКлюч(КлючиНаборов, Поле(Набор, "id"), "data.registerSets");
                КонецЦикла;
                Для Каждого Запись Из Часть.independentRecords Цикл
                    ПравилоЗаписи = ПравилоНессылочнойЗаписиПакета(Запись, Правила, "naturalKey");
                    ДобавитьУникальныйКлюч(КлючиЗаписей, КлючНазначенияЗаписи(ПравилоЗаписи, Поле(Запись, "key")), "data.independentRecords");
                КонецЦикла;
                Для Каждого Запись Из Часть.constants Цикл
                    ПравилоЗаписи = ПравилоНессылочнойЗаписиПакета(Запись, Правила, "constant");
                    ДобавитьУникальныйКлюч(ЦелиКонстант, Поле(ПравилоЗаписи, "targetType"), "constant.destination.collision");
                КонецЦикла;
                ЗаписейВЧасти = Часть.objects.Количество() + Часть.registerSets.Количество() + Часть.independentRecords.Количество() + Часть.constants.Количество();
                Если ЗаписейВЧасти <> Поле(Проверенные, Пара.Ключ)["records"] Тогда
                    ОшибкаКонтракта("data", НСтр("ru='Число записей не совпадает с манифестом.'"));
                КонецЕсли;
                ЧислоОбъектов = ЧислоОбъектов + Часть.objects.Количество();
                ЧислоНаборов = ЧислоНаборов + Часть.registerSets.Количество();
            КонецЕсли;
        КонецЦикла;
    Исключение
        Если Архив <> Неопределено Тогда
            Архив.Закрыть();
        КонецЕсли;
        ВызватьИсключение СтрШаблон(НСтр("ru='%1 Рабочие файлы сохранены: %2'"), ОписаниеОшибки(), РабочийКаталог);
    КонецПопытки;
    Возврат Новый Структура("packageId,objects,registerSets,workDirectory", Поле(Манифест, "packageId"), ЧислоОбъектов, ЧислоНаборов, РабочийКаталог);
КонецФункции
Функция НоваяСтрокаПакетногоСопоставления(Идентичность, Поля, Роль, Правило, ПредопределенноеИмя = "")
    Возврат Новый Структура("identity,fields,role,rule,targetType,predefinedName,status,reason,target,method,candidates,manual,keyDependencies,uuidTarget,keyRequests,keyEvidence,uuidTraits,uuidChecked",
        Идентичность, Поля, Роль, Правило, Поле(Правило, "targetType"), ПредопределенноеИмя,
        "pending", "", Неопределено, "", Новый Массив, "", Новый Массив, Неопределено, Новый Массив, Новый Массив, Неопределено, Ложь);
КонецФункции
Процедура ПринятьЦельПакета(СтрокаДанных, Признаки, Метод)
    Если ЕстьПоле(СтрокаДанных["fields"], "ЭтоГруппа") И Признаки["group"] <> Неопределено Тогда
        Если Не ТочноРавныПереносимыеЗначения(Поле(СтрокаДанных["fields"], "ЭтоГруппа"), НормализоватьЗначение(Признаки["group"])) Тогда
            ОшибкаКонтракта("match.group", НСтр("ru='Признаки группы источника и приёмника различаются.'"));
        КонецЕсли;
    КонецЕсли;
    СтрокаДанных["target"] = Признаки["reference"]; СтрокаДанных["method"] = Метод; СтрокаДанных["status"] = "matched"; СтрокаДанных["reason"] = "";
    Если Метод = "uuid" Тогда СтрокаДанных["uuidTarget"] = Признаки["reference"]; СтрокаДанных["uuidTraits"] = Признаки; КонецЕсли;
КонецПроцедуры
Функция ПрочитатьЦелиНачальногоСопоставления(ТипЦели, Строки, Ручные, Карта, Метрика)
    Метрика054 = НачатьМетрикуЗагрузки("prepare");
    Попытка Результат = ПрочитатьЦелиНачальногоСопоставленияБезПрофилирования(ТипЦели, Строки, Ручные, Карта, Метрика);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "matchUuid", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "matchUuid");
    Возврат Результат;
КонецФункции
Функция ПрочитатьЦелиНачальногоСопоставленияБезПрофилирования(ТипЦели, Строки, Ручные, Карта, Метрика)
    Описание = ОписаниеСсылочногоТипаВыгрузки(ТипЦели); Менеджер = МенеджерСсылочногоТипа(ТипЦели);
    Ссылки = Новый Массив; Имена = Новый Массив; Назначения = Новый Соответствие;
    Для Каждого СтрокаДанных Из Строки Цикл
        Если СтрокаДанных["targetType"] <> ТипЦели Или СтрокаДанных["status"] = "blocked" Тогда Продолжить; КонецЕсли;
        Ключ = КлючСсылкиСопоставления(СтрокаДанных["identity"]); UUID = Ручные.Получить(Ключ); Метод = "manual";
        Попытка
            Если UUID <> Неопределено Тогда СтрокаДанных["manual"] = UUID;
            ИначеЕсли ЕстьПоле(Карта, Ключ) Тогда
                Сохраненная = Карта.Получить(Ключ);
                Если Поле(Сохраненная, "type") <> ТипЦели Тогда ОшибкаКонтракта("match.mapping", НСтр("ru='Сохранённая связь имеет другой целевой тип.'")); КонецЕсли;
                UUID = Поле(Сохраненная, "uuid"); Метод = "savedMapping";
            Иначе UUID = Поле(СтрокаДанных["identity"], "uuid"); Метод = "uuid";
            КонецЕсли;
            Если UUID <> Неопределено Тогда
                Ссылка = Менеджер.ПолучитьСсылку(Новый УникальныйИдентификатор(UUID));
                Если Ссылка.Пустая() Тогда ОшибкаКонтракта("match.uuid", НСтр("ru='Пустой UUID не является доказательством отсутствия объекта.'")); КонецЕсли;
                Ссылки.Добавить(Ссылка);
                Назначения.Вставить(Ключ, Новый Структура("reference,method", Ссылка, Метод));
            КонецЕсли;
        Исключение СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = ОписаниеОшибки(); КонецПопытки;
    КонецЦикла;
    // Машинное имя уже передаётся служебным полем; представление не используется.
    Для Каждого СтрокаДанных Из Строки Цикл
        Если СтрокаДанных["targetType"] <> ТипЦели Тогда Продолжить; КонецЕсли;
        Имя054 = Поле(СтрокаДанных, "predefinedName", "");
        Если ПустаяСтрока(Имя054) Тогда Имя054 = Поле(СтрокаДанных["identity"], "predefinedName", ""); КонецЕсли;
        Если ПустаяСтрока(Имя054) Тогда Имя054 = Поле(Поле(СтрокаДанных["fields"], "ИмяПредопределенныхДанных"), "value", ""); КонецЕсли;
        СтрокаДанных["predefinedName"] = Имя054;
        Если Не ПустаяСтрока(Имя054) И Имена.Найти(Имя054) = Неопределено Тогда Имена.Добавить(Имя054); КонецЕсли;
    КонецЦикла;
    Найденные = Новый Соответствие; Предопределенные = Новый Соответствие;
    ЕстьПредопределенные = НайтиСтандартноеПолеВыгрузки(Описание, "ИмяПредопределенныхДанных") <> Неопределено;
    ЕстьГруппы = ПрименимоСтандартноеПолеВыгрузки(Описание, "ЭтоГруппа");
    Для Начало = 0 По Цел((Ссылки.Количество() + Имена.Количество()) / 200) Цикл
        ПорцияСсылок = Новый Массив; ПорцияИмен = Новый Массив;
        Для Индекс = Начало * 200 По Мин((Начало + 1) * 200 - 1, Ссылки.Количество() + Имена.Количество() - 1) Цикл
            Если Индекс < Ссылки.Количество() Тогда ПорцияСсылок.Добавить(Ссылки[Индекс]); Иначе ПорцияИмен.Добавить(Имена[Индекс - Ссылки.Количество()]); КонецЕсли;
        КонецЦикла;
        Если ПорцияСсылок.Количество() + ПорцияИмен.Количество() = 0 Тогда Продолжить; КонецЕсли;
        Запрос = Новый Запрос("ВЫБРАТЬ Данные.Ссылка КАК Ссылка, " + ?(ЕстьПредопределенные, "Данные.ИмяПредопределенныхДанных", """""")
            + " КАК Предопределенное, " + ?(ЕстьГруппы, "Данные.ЭтоГруппа", "NULL") + " КАК Группа ИЗ " + Описание.ПолноеИмя()
            // Сравнение ИмяПредопределенныхДанных В (&Имена) разрешает имена
            // средствами платформы и падает для отсутствующего имени. Читаем
            // только существующие предопределённые цели и сравниваем точно в BSL.
            + " КАК Данные ГДЕ Данные.Ссылка В (&Ссылки)" + ?(ЕстьПредопределенные И ПорцияИмен.Количество() > 0, " ИЛИ Данные.Предопределенный", ""));
        Запрос.УстановитьПараметр("Ссылки", ПорцияСсылок); Запрос.УстановитьПараметр("Имена", ПорцияИмен);
        Метрика["queries"] = Метрика["queries"] + 1; Выборка = Запрос.Выполнить().Выбрать();
        Пока Выборка.Следующий() Цикл
            Признаки = Новый Структура("reference,predefined,group", Выборка.Ссылка, Выборка.Предопределенное, ?(ЕстьГруппы, Выборка.Группа, Неопределено));
            Найденные.Вставить(Выборка.Ссылка, Признаки);
            Если Не ПустаяСтрока(Выборка.Предопределенное) Тогда
                КлючИмени = КаноническийКлюч(НормализоватьЗначение(Выборка.Предопределенное));
                Массив = Предопределенные.Получить(КлючИмени);
                Если Массив = Неопределено Тогда Массив = Новый Массив; Предопределенные.Вставить(КлючИмени, Массив); КонецЕсли;
                Если Массив.Найти(Выборка.Ссылка) = Неопределено Тогда Массив.Добавить(Выборка.Ссылка); КонецЕсли;
            КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Для Каждого СтрокаДанных Из Строки Цикл
        Если СтрокаДанных["targetType"] <> ТипЦели Или СтрокаДанных["status"] = "blocked" Тогда Продолжить; КонецЕсли;
        Назначение = Назначения.Получить(КлючСсылкиСопоставления(СтрокаДанных["identity"]));
        Попытка
            Если Назначение <> Неопределено Тогда
                Признаки = Найденные.Получить(Назначение["reference"]);
                Если Назначение["method"] = "uuid" Тогда СтрокаДанных["uuidChecked"] = Истина; КонецЕсли;
                Если Признаки <> Неопределено Тогда ПринятьЦельПакета(СтрокаДанных, Признаки, Назначение["method"]);
                ИначеЕсли Назначение["method"] <> "uuid" Тогда СтрокаДанных["status"] = "stale"; СтрокаДанных["reason"] = НСтр("ru='Ручная или сохранённая цель не существует.'"); КонецЕсли;
            КонецЕсли;
            Если Назначение <> Неопределено И Назначение["method"] = "uuid" И СтрокаДанных["status"] <> "blocked" Тогда
                КандидатыИмени054 = Предопределенные.Получить(КаноническийКлюч(НормализоватьЗначение(СтрокаДанных["predefinedName"])));
                Если КандидатыИмени054 <> Неопределено Тогда
                    Если КандидатыИмени054.Количество() <> 1 Тогда ОшибкаКонтракта("match.predefined", НСтр("ru='Машинное имя предопределённых данных неоднозначно.'")); КонецЕсли;
                    Кандидат054 = КандидатыИмени054[0];
                    Если СтрокаДанных["uuidTarget"] <> Неопределено И СтрокаДанных["uuidTarget"] <> Кандидат054 Тогда ОшибкаКонтракта("match.predefined.conflict", НСтр("ru='UUID и машинное имя предопределённых данных указывают на разные цели.'")); КонецЕсли;
                    Если СтрокаДанных["uuidTarget"] = Неопределено Тогда
                        ПринятьЦельПакета(СтрокаДанных, Найденные.Получить(Кандидат054), "predefined");
                        СтрокаДанных.Вставить("predefinedTarget054", Кандидат054); СтрокаДанных.Вставить("predefinedTraits054", Найденные.Получить(Кандидат054));
                    КонецЕсли;
                КонецЕсли;
            КонецЕсли;
        Исключение СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = ОписаниеОшибки(); КонецПопытки;
    КонецЦикла;
КонецФункции
Функция ПодготовитьКлючиСтрокиПакета(СтрокаДанных, Разрешенные, Правила)
    СтрокаДанных["keyRequests"] = Новый Массив; СтрокаДанных["keyDependencies"] = Новый Массив; СтрокаДанных["keyEvidence"] = Новый Массив;
    Ожидает = Ложь;
    Для Каждого Ключ Из Поле(СтрокаДанных["rule"], "matchKeys") Цикл
        Значения = Новый Массив; Имена = Новый Массив; Достаточен = Истина;
        Для Каждого Имя Из Ключ Цикл
            Если Не ЕстьПоле(СтрокаДанных["fields"], Имя) Тогда ОшибкаКонтракта("match.key", НСтр("ru='Компонент ключа отсутствует в пакете.'")); КонецЕсли;
            Узел = Поле(СтрокаДанных["fields"], Имя); Разрешение = РазрешитьЗначениеПакета(Узел, Разрешенные, Правила);
            Если Не Разрешение["resolved"] Тогда Ожидает = Истина; Достаточен = Ложь; Продолжить; КонецЕсли;
            Если Не ЗначениеЗаполнено(Разрешение["value"]) Тогда Достаточен = Ложь; КонецЕсли;
            Если Поле(Узел, "kind") = "Ref" Тогда СтрокаДанных["keyDependencies"].Добавить(КлючСсылкиСопоставления(Узел)); КонецЕсли;
            ИмяЦели = ПолеЦелиПравила(СтрокаДанных["rule"], Имя);
            ПроверитьЗначениеПоляЦели(МетаданныеПоляЦели(ОписаниеСсылочногоТипаВыгрузки(СтрокаДанных["targetType"]), ИмяЦели), Разрешение["value"]);
            Имена.Добавить(ИмяЦели); Значения.Добавить(Разрешение["value"]);
        КонецЦикла;
        СтрокаДанных["keyRequests"].Добавить(Новый Структура("usable,names,values,candidates,traits", Достаточен, Имена, Значения, Новый Массив, Новый Соответствие));
    КонецЦикла;
    Возврат Ожидает;
КонецФункции
Процедура НайтиПорциюКлючейПакета(Строки, НомерКлюча, Описание, Метрика)
    Метрика054 = НачатьМетрикуЗагрузки("prepare");
    Попытка НайтиПорциюКлючейПакетаБезПрофилирования(Строки, НомерКлюча, Описание, Метрика);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "matchKeys", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "matchKeys");
КонецПроцедуры
Процедура НайтиПорциюКлючейПакетаБезПрофилирования(Строки, НомерКлюча, Описание, Метрика)
    Если Строки.Количество() = 0 Тогда Возврат; КонецЕсли;
    Имена = Строки[0]["keyRequests"][НомерКлюча]["names"];
    Таблица = Новый ТаблицаЗначений; Таблица.Колонки.Добавить("Номер", Новый ОписаниеТипов("Число"));
    ВыборПолей = Новый Массив; Соединение = Новый Массив; ПоляРезультата = Новый Массив;
    Для Индекс = 0 По Имена.Количество() - 1 Цикл
        Имя = "К" + XMLСтрока(Индекс);
        Таблица.Колонки.Добавить(Имя, МетаданныеПоляЦели(Описание, Имена[Индекс]).Тип);
        ВыборПолей.Добавить("Вход." + Имя + " КАК " + Имя);
        Соединение.Добавить("Ключи." + Имя + " = Данные." + Имена[Индекс]);
        ПоляРезультата.Добавить("Данные." + Имена[Индекс] + " КАК " + Имя);
    КонецЦикла;
    Для Индекс = 0 По Строки.Количество() - 1 Цикл
        СтрокаКлюча = Таблица.Добавить(); СтрокаКлюча.Номер = Индекс;
        Для НомерПоля = 0 По Имена.Количество() - 1 Цикл СтрокаКлюча["К" + XMLСтрока(НомерПоля)] = Строки[Индекс]["keyRequests"][НомерКлюча]["values"][НомерПоля]; КонецЦикла;
    КонецЦикла;
    ЕстьПредопределенные = НайтиСтандартноеПолеВыгрузки(Описание, "ИмяПредопределенныхДанных") <> Неопределено;
    ЕстьГруппы = ПрименимоСтандартноеПолеВыгрузки(Описание, "ЭтоГруппа");
    Запрос = Новый Запрос("ВЫБРАТЬ Вход.Номер КАК Номер, " + СтрСоединить(ВыборПолей, ", ") + " ПОМЕСТИТЬ Ключи ИЗ &Вход КАК Вход; "
        + "ВЫБРАТЬ Ключи.Номер КАК Номер, Данные.Ссылка КАК Ссылка, " + ?(ЕстьПредопределенные, "Данные.ИмяПредопределенныхДанных", """""")
        + " КАК Предопределенное, " + ?(ЕстьГруппы, "Данные.ЭтоГруппа", "NULL") + " КАК Группа, " + СтрСоединить(ПоляРезультата, ", ")
        + " ИЗ Ключи КАК Ключи ВНУТРЕННЕЕ СОЕДИНЕНИЕ " + Описание.ПолноеИмя() + " КАК Данные ПО " + СтрСоединить(Соединение, " И "));
    Запрос.УстановитьПараметр("Вход", Таблица); Метрика["queries"] = Метрика["queries"] + 1; Метрика["keyBatches"] = Метрика["keyBatches"] + 1;
    Выборка = Запрос.Выполнить().Выбрать();
    Пока Выборка.Следующий() Цикл
        ЗапросКлюча = Строки[Выборка.Номер]["keyRequests"][НомерКлюча]; Совпадает = Истина;
        Для Индекс = 0 По Имена.Количество() - 1 Цикл
            Если Не ТочноРавныПереносимыеЗначения(НормализоватьЗначение(Выборка["К" + XMLСтрока(Индекс)]), НормализоватьЗначение(ЗапросКлюча["values"][Индекс])) Тогда Совпадает = Ложь; Прервать; КонецЕсли;
        КонецЦикла;
        Если Совпадает И ЗапросКлюча["candidates"].Количество() < 2 И ЗапросКлюча["candidates"].Найти(Выборка.Ссылка) = Неопределено Тогда
            ЗапросКлюча["candidates"].Добавить(Выборка.Ссылка);
            ЗапросКлюча["traits"].Вставить(Выборка.Ссылка, Новый Структура("reference,predefined,group", Выборка.Ссылка, Выборка.Предопределенное, ?(ЕстьГруппы, Выборка.Группа, Неопределено)));
        КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Процедура ЗавершитьКлючиСтрокиПакета(СтрокаДанных, Ожидает)
    АвтоЦель054 = Поле(СтрокаДанных, "predefinedTarget054", СтрокаДанных["uuidTarget"]);
    АвтоПризнаки054 = Поле(СтрокаДанных, "predefinedTraits054", СтрокаДанных["uuidTraits"]);
    АвтоМетод054 = ?(Поле(СтрокаДанных, "predefinedTarget054") = Неопределено, "uuid", "predefined");
    Кандидаты = Новый Массив; Достаточных = 0; Признаки = Новый Соответствие;
    Для Каждого ЗапросКлюча Из СтрокаДанных["keyRequests"] Цикл
        Если ЗапросКлюча["usable"] Тогда Достаточных = Достаточных + 1; КонецЕсли;
        СтрокаДанных["keyEvidence"].Добавить(Новый Структура("fields,usable,count", ЗапросКлюча["names"], ЗапросКлюча["usable"], ЗапросКлюча["candidates"].Количество()));
        Для Каждого Ссылка Из ЗапросКлюча["candidates"] Цикл Если Кандидаты.Найти(Ссылка) = Неопределено Тогда Кандидаты.Добавить(Ссылка); КонецЕсли; КонецЦикла;
        Для Каждого Пара Из ЗапросКлюча["traits"] Цикл Признаки.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
    КонецЦикла;
    СтрокаДанных["candidates"] = Кандидаты;
    Если Кандидаты.Количество() > 1 Тогда СтрокаДанных["status"] = "conflict"; СтрокаДанных["reason"] = НСтр("ru='Несколько кандидатов или противоречие альтернативных ключей.'");
    ИначеЕсли Ожидает Тогда СтрокаДанных["status"] = "waiting"; СтрокаДанных["reason"] = НСтр("ru='Ключ ожидает разрешения ссылочной зависимости.'");
    ИначеЕсли Кандидаты.Количество() = 1 Тогда
        Если АвтоЦель054 <> Неопределено И АвтоЦель054 <> Кандидаты[0] Тогда
            СтрокаДанных["status"] = "conflict"; СтрокаДанных["reason"] = НСтр("ru='UUID и ключ поиска указывают на разные объекты.'");
        Иначе ПринятьЦельПакета(СтрокаДанных, Признаки.Получить(Кандидаты[0]), ?(АвтоЦель054 = Неопределено, "businessKey", АвтоМетод054)); КонецЕсли;
    ИначеЕсли АвтоЦель054 <> Неопределено Тогда
        ПринятьЦельПакета(СтрокаДанных, АвтоПризнаки054, АвтоМетод054);
    ИначеЕсли Поле(СтрокаДанных["rule"], "matchKeys").Количество() = 0 И Поле(СтрокаДанных, "uuidChecked", Ложь) Тогда
        СтрокаДанных["status"] = "notFound"; СтрокаДанных["reason"] = НСтр("ru='Объект не найден по проверенному UUID и доступному машинному имени; дополнительные ключи не настроены.'");
    ИначеЕсли Достаточных = 0 Тогда СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = НСтр("ru='Нет достаточного непустого ключа; отсутствие объекта не доказано.'");
    Иначе СтрокаДанных["status"] = "notFound"; СтрокаДанных["reason"] = НСтр("ru='По достаточным точным ключам объект не найден.'"); КонецЕсли;
    Если СтрокаДанных["status"] <> "matched" Тогда СтрокаДанных["target"] = Неопределено; КонецЕсли;
КонецПроцедуры
Функция ВыполнитьПакетноеСопоставление(Основание, Ручные)
    Метрика054 = НачатьМетрикуЗагрузки("prepare");
    Попытка Результат = ВыполнитьПакетноеСопоставлениеБезПрофилирования(Основание, Ручные);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "matchTotal", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "matchTotal");
    Возврат Результат;
КонецФункции
Функция ВыполнитьПакетноеСопоставлениеБезПрофилирования(Основание, Ручные)
    Строки = Основание["rows"]; Метрика = Основание["metrics"]; Типы = Новый Соответствие;
    Для Каждого СтрокаДанных Из Строки Цикл Типы.Вставить(СтрокаДанных["targetType"], Истина); КонецЦикла;
    Для Каждого ТипЦели Из Типы Цикл
        Попытка ПрочитатьЦелиНачальногоСопоставления(ТипЦели.Ключ, Строки, Ручные, Основание["mappings"], Метрика);
        Исключение
            Для Каждого СтрокаДанных Из Строки Цикл Если СтрокаДанных["targetType"] = ТипЦели.Ключ Тогда СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = ОписаниеОшибки(); КонецЕсли; КонецЦикла;
        КонецПопытки;
    КонецЦикла;
    Для Проход = 1 По Строки.Количество() + 1 Цикл
        Разрешенные = РазрешенныеСсылкиСопоставления(Строки); Рабочие = Новый Массив; Ожидания = Новый Соответствие; Новых = 0;
        Для Каждого СтрокаДанных Из Строки Цикл
            Если СтрокаДанных["status"] <> "pending" И СтрокаДанных["status"] <> "waiting" И Не (Проход = 1 И СтрокаДанных["status"] = "matched" И (СтрокаДанных["method"] = "uuid" Или СтрокаДанных["method"] = "predefined")) Тогда Продолжить; КонецЕсли;
            Попытка
                Ожидания.Вставить(КлючСсылкиСопоставления(СтрокаДанных["identity"]), ПодготовитьКлючиСтрокиПакета(СтрокаДанных, Разрешенные, Основание["rules"]));
                Рабочие.Добавить(СтрокаДанных);
            Исключение СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = ОписаниеОшибки(); КонецПопытки;
        КонецЦикла;
        Для Каждого Правило Из Поле(Основание["rules"], "objects") Цикл
            Для НомерКлюча = 0 По Поле(Правило, "matchKeys").Количество() - 1 Цикл
                Порция = Новый Массив;
                Для Каждого СтрокаДанных Из Рабочие Цикл
                    Если СтрокаДанных["rule"]["ruleId"] <> Правило["ruleId"] Или Не СтрокаДанных["keyRequests"][НомерКлюча]["usable"] Тогда Продолжить; КонецЕсли;
                    Порция.Добавить(СтрокаДанных);
                    Если Порция.Количество() = 200 Тогда НайтиПорциюКлючейПакета(Порция, НомерКлюча, ОписаниеСсылочногоТипаВыгрузки(Правило["targetType"]), Метрика); Порция = Новый Массив; КонецЕсли;
                КонецЦикла;
                Если Порция.Количество() > 0 Тогда НайтиПорциюКлючейПакета(Порция, НомерКлюча, ОписаниеСсылочногоТипаВыгрузки(Правило["targetType"]), Метрика); КонецЕсли;
            КонецЦикла;
        КонецЦикла;
        Для Каждого СтрокаДанных Из Рабочие Цикл
            Попытка
                ЗавершитьКлючиСтрокиПакета(СтрокаДанных, Ожидания.Получить(КлючСсылкиСопоставления(СтрокаДанных["identity"])));
                Если СтрокаДанных["status"] = "matched" Тогда Новых = Новых + 1; КонецЕсли;
            Исключение СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = ОписаниеОшибки(); КонецПопытки;
        КонецЦикла;
        Метрика["passes"] = Проход;
        Если Новых = 0 Тогда Прервать; КонецЕсли;
    КонецЦикла;
    Использованные = Новый Соответствие;
    Для Каждого СтрокаДанных Из Строки Цикл
        Если СтрокаДанных["status"] <> "matched" Тогда Продолжить; КонецЕсли;
        Ключ = КлючСсылкиСопоставления(НормализоватьЗначение(СтрокаДанных["target"])); Группа = Использованные.Получить(Ключ);
        Если Группа = Неопределено Тогда Группа = Новый Массив; Использованные.Вставить(Ключ, Группа); КонецЕсли;
        Группа.Добавить(СтрокаДанных);
    КонецЦикла;
    Для Каждого Пара Из Использованные Цикл
        Если Пара.Значение.Количество() < 2 Тогда Продолжить; КонецЕсли;
        Допустимо = Истина;
        Для Каждого СтрокаДанных Из Пара.Значение Цикл
            Если СтрокаДанных["method"] <> "manual" Или Поле(СтрокаДанных["rule"], "writeMode") <> "matchOnly" Тогда Допустимо = Ложь; КонецЕсли;
        КонецЦикла;
        Если Не Допустимо Тогда Для Каждого СтрокаДанных Из Пара.Значение Цикл СтрокаДанных["status"] = "conflict"; СтрокаДанных["reason"] = НСтр("ru='Несколько источников указывают на одну цель.'"); КонецЦикла; КонецЕсли;
    КонецЦикла;
    Для Проход = 1 По Строки.Количество() Цикл
        Разрешенные = РазрешенныеСсылкиСопоставления(Строки); Изменено = Ложь;
        Для Каждого СтрокаДанных Из Строки Цикл
            Если СтрокаДанных["status"] <> "matched" Или (СтрокаДанных["method"] <> "businessKey" И СтрокаДанных["method"] <> "uuid") Тогда Продолжить; КонецЕсли;
            Для Каждого Зависимость Из СтрокаДанных["keyDependencies"] Цикл
                Если Не ЕстьПоле(Разрешенные, Зависимость) Тогда СтрокаДанных["status"] = "waiting"; СтрокаДанных["reason"] = НСтр("ru='Зависимость ключа утратила однозначное соответствие.'"); Изменено = Истина; Прервать; КонецЕсли;
            КонецЦикла;
        КонецЦикла;
        Если Не Изменено Тогда Прервать; КонецЕсли;
    КонецЦикла;
    Возврат Строки;
КонецФункции
Функция ЗначениеПараметраИсточника(Узел, ПроверятьСуществованиеСсылок = Истина)
    Если ТипЗнч(Узел) = Тип("Массив") Тогда
        Значения = Новый Массив;
        Для Каждого Элемент Из Узел Цикл Значения.Добавить(ЗначениеПараметраИсточника(Элемент, ПроверятьСуществованиеСсылок)); КонецЦикла;
        Возврат Значения;
    КонецЕсли;
    ПроверитьКонтракт("value", Узел);
    Если СтрРазделить("Ref,EmptyRef,Enum", ",").Найти(Поле(Узел, "kind")) <> Неопределено Тогда Возврат ЗначениеОтбораИсточника(Узел, ПроверятьСуществованиеСсылок); КонецЕсли;
    Возврат РазрешитьЗначениеПакета(Узел, Новый Соответствие, Новый Структура("objects", Новый Массив)).value;
КонецФункции
Функция ПодготовитьПараметрыЗапросов(Правила, ПроверятьСуществованиеСсылок = Истина) Экспорт
    Результат = Новый Соответствие;
    Для Каждого Параметр Из Поле(Правила, "commonParameters") Цикл
        Имя = Поле(Параметр, "name");
        ПроверитьЕдинственныйТипПараметра(Поле(Параметр, "type"));
        Если ЕстьПоле(Параметр, "value") = ЕстьПоле(Параметр, "values") Тогда ОшибкаКонтракта("query.parameter." + Имя, НСтр("ru='Задайте одно значение или один список значений общего параметра.'")); КонецЕсли;
        Узел = Поле(Параметр, ?(ЕстьПоле(Параметр, "value"), "value", "values"));
        Список = Новый Массив;
        Если ТипЗнч(Узел) = Тип("Массив") Тогда Список = Узел; Иначе Список.Добавить(Узел); КонецЕсли;
        Для Каждого Элемент Из Список Цикл
            Значение = ЗначениеПараметраИсточника(Элемент, ПроверятьСуществованиеСсылок);
            ПроверитьТипЗначенияПараметра(Поле(Параметр, "type"), Значение);
        КонецЦикла;
        Результат.Вставить(Имя, Узел);
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция СвязатьПараметрыЗапроса(Набор, Общие, ПроверятьСуществованиеСсылок = Истина)
    ЗапросДанных = Новый Запрос(Поле(Набор, "queryText"));
    Привязки = Поле(Набор, "parameterBindings", Новый Соответствие); Найденные = Новый Соответствие;
    Для Каждого Параметр Из ЗапросДанных.НайтиПараметры() Цикл
        Имя = Параметр.Имя; Привязка = Поле(Привязки, Имя);
        Если Привязка = Неопределено Тогда ОшибкаКонтракта("query.binding." + Имя, НСтр("ru='Параметр запроса не имеет явного значения или привязки.'")); КонецЕсли;
        Если ЕстьПоле(Привязка, "commonName") Тогда
            ОбщееИмя = Поле(Привязка, "commonName");
            Если Не ЕстьПоле(Общие, ОбщееИмя) Тогда ОшибкаКонтракта("query.binding." + Имя, НСтр("ru='Общий параметр не определён.'")); КонецЕсли;
            Узел = Поле(Общие, ОбщееИмя);
        Иначе Узел = Поле(Привязка, ?(ЕстьПоле(Привязка, "literal"), "literal", "literals")); КонецЕсли;
        Значение = ЗначениеПараметраИсточника(Узел, ПроверятьСуществованиеСсылок);
        Если ТипЗнч(Значение) = Тип("Массив") И Значение.Количество() > 0 Тогда
            ТипЭлемента = ТипЗнч(Значение[0]);
            Для Каждого Элемент Из Значение Цикл
                Если ТипЗнч(Элемент) <> ТипЭлемента Тогда ОшибкаКонтракта("query.binding." + Имя, НСтр("ru='Параметр запроса должен содержать однородный список одного типа.'")); КонецЕсли;
            КонецЦикла;
        КонецЕсли;
        Если ЕстьПоле(Привязка, "type") Тогда
            ПроверитьЕдинственныйТипПараметра(Поле(Привязка, "type"));
            Значения = ?(ТипЗнч(Значение) = Тип("Массив"), Значение, МассивИзОдногоЗначения(Значение));
            Для Каждого Элемент Из Значения Цикл ПроверитьТипЗначенияПараметра(Поле(Привязка, "type"), Элемент); КонецЦикла;
        КонецЕсли;
        ЗапросДанных.УстановитьПараметр(Имя, Значение); Найденные.Вставить(Имя, Истина);
    КонецЦикла;
    Для Каждого Пара Из Привязки Цикл
        Если Не ЕстьПоле(Найденные, Пара.Ключ) Тогда ОшибкаКонтракта("query.binding." + Пара.Ключ, НСтр("ru='Привязка указывает на отсутствующий параметр запроса.'")); КонецЕсли;
    КонецЦикла;
    Возврат ЗапросДанных;
КонецФункции
Функция ПолучитьРезультатПровайдера(Набор, Общие, ИдентификаторПравила = "")
    ПроверитьНовыеНастройкиНабора(Набор);
    Описание = ПроверенноеОписаниеЗапросаНабора(Набор, ИдентификаторПравила);
    Менеджер = Новый МенеджерВременныхТаблиц;
    Попытка
        ЗапросДанных = СвязатьПараметрыЗапроса(Набор, Общие);
        ЗапросДанных.МенеджерВременныхТаблиц = Менеджер;
        // ПОМЕСТИТЬ также возвращает РезультатЗапроса. Выбираем по схеме,
        // только после успешного выполнения ВСЕГО пакета, включая уничтожение.
        Результаты = ЗапросДанных.ВыполнитьПакет();
        Если Результаты.Количество() <> Описание.operationCount Или ТипЗнч(Результаты[Описание.resultIndex]) <> Тип("РезультатЗапроса") Тогда
            ОшибкаКонтракта("query.result", НСтр("ru='Результаты выполнения не соответствуют структуре пакета запроса.'"));
        КонецЕсли;
        Результат = Результаты[Описание.resultIndex];
    Исключение
        ТекстОшибки = ОписаниеОшибки();
        Менеджер.Закрыть();
        ВызватьИсключение КонтекстЗапросаНабора(Набор, ИдентификаторПравила) + ТекстОшибки;
    КонецПопытки;
    Менеджер.Закрыть();
    Возврат Результат;
КонецФункции
Функция КонтекстЗапросаНабора(Набор, ИдентификаторПравила)
    Возврат СтрШаблон(НСтр("ru='Правило: %1; набор: %2. '"), ИдентификаторПравила, Поле(Набор, "name", ""));
КонецФункции
Функция ОписаниеПакетаЗапроса(Текст)
    Схема = Новый СхемаЗапроса;
    Схема.УстановитьТекстЗапроса(Текст);
    Индекс = -1; Количество = 0; Номер = 0;
    Для Каждого Оператор Из Схема.ПакетЗапросов Цикл
        Если ТипЗнч(Оператор) = Тип("ЗапросВыбораСхемыЗапроса") Тогда
            Если ПустаяСтрока(Оператор.ТаблицаДляПомещения) И ПустаяСтрока(Оператор.ТаблицаДляДобавления) Тогда
                Количество = Количество + 1; Индекс = Номер;
            КонецЕсли;
        КонецЕсли;
        Номер = Номер + 1;
    КонецЦикла;
    Возврат Новый Структура("valid,resultCount,resultIndex,operationCount", Количество = 1, Количество, Индекс, Номер);
КонецФункции
Функция ПроверенноеОписаниеЗапросаНабора(Набор, ИдентификаторПравила = "")
    Контекст = КонтекстЗапросаНабора(Набор, ИдентификаторПравила);
    Попытка Описание = ОписаниеПакетаЗапроса(Поле(Набор, "queryText"));
    Исключение ОшибкаКонтракта("query.syntax", Контекст + ОписаниеОшибки()); КонецПопытки;
    Если Не Описание.valid Тогда
        ОшибкаКонтракта("query.result.count", Контекст + СтрШаблон(НСтр("ru='Запрос набора должен содержать ровно одну результирующую выборку. Обнаружено: %1. Операции с временными таблицами не считаются выборками.'"), Описание.resultCount));
    КонецЕсли;
    Если ЕстьПоле(Набор, "resultIndex") И Поле(Набор, "resultIndex") <> Описание.resultIndex Тогда
        ОшибкаКонтракта("query.result.legacy", Контекст + НСтр("ru='Прежний индекс выбирает другой результат. Исправьте запрос и явно перенастройте набор.'"));
    КонецЕсли;
    Возврат Описание;
КонецФункции
Функция ИндексЕдинственногоРезультатаЗапроса(Набор, ИдентификаторПравила = "") Экспорт
    Возврат ПроверенноеОписаниеЗапросаНабора(Набор, ИдентификаторПравила).resultIndex;
КонецФункции
Функция ПредпросмотрЗапроса(JSONПравил, ИдентификаторПравила, ИмяНабора, Предел = 20, Замер = Неопределено) Экспорт
    Если Предел < 1 Или Предел > 200 Тогда ОшибкаКонтракта("query.preview", НСтр("ru='Предел предпросмотра должен быть от 1 до 200 строк.'")); КонецЕсли;
    Начало = НачалоЗамераМастера(Замер);
    Правила = ЗначениеИзJSON(JSONПравил);
    УчестьЗамерМастера(Замер, "parseRules", Начало, СтрДлина(JSONПравил));
    Начало = НачалоЗамераМастера(Замер); ПроверитьКонтракт("rules", Правила);
    УчестьЗамерМастера(Замер, "rulesContract", Начало);
    Общие = ПодготовитьПараметрыЗапросов(Правила);
    Набор = НаборПравилаЗапроса(Правила, ИдентификаторПравила, ИмяНабора);
    Начало = НачалоЗамераМастера(Замер);
    РезультатЗапроса = ПолучитьРезультатПровайдера(Набор, Общие, ИдентификаторПравила);
    УчестьЗамерМастера(Замер, "queryProvider", Начало);
    Начало = НачалоЗамераМастера(Замер);
    Колонки = Новый Массив;
    Для Каждого Колонка Из РезультатЗапроса.Колонки Цикл Колонки.Добавить(Новый Структура("name,type", Колонка.Имя, КодироватьОписаниеТипов(Колонка.ТипЗначения))); КонецЦикла;
    Строки = Новый Массив; Выборка = РезультатЗапроса.Выбрать();
    Пока Строки.Количество() < Предел И Выборка.Следующий() Цикл
        СтрокаДанных = Новый Соответствие;
        Для Каждого Колонка Из Колонки Цикл СтрокаДанных.Вставить(Колонка.name, НормализоватьЗначение(Выборка[Колонка.name])); КонецЦикла;
        Строки.Добавить(СтрокаДанных);
    КонецЦикла;
    ДостигнутПредел = Строки.Количество() = Предел И Выборка.Следующий();
    УчестьЗамерМастера(Замер, "previewProjection", Начало, 0, Строки.Количество());
    Возврат Новый Структура("columns,rows,limitReached", Колонки, Строки, ДостигнутПредел);
КонецФункции
Функция НаборПравилаЗапроса(Правила, ИдентификаторПравила, ИмяНабора) Экспорт
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Если Поле(Правило, "ruleId") <> ИдентификаторПравила Тогда Продолжить; КонецЕсли;
        Для Каждого Набор Из Поле(Правило, "datasets") Цикл Если Поле(Набор, "name") = ИмяНабора Тогда Возврат Набор; КонецЕсли; КонецЦикла;
    КонецЦикла;
    ОшибкаКонтракта("query.dataset", НСтр("ru='Набор указанного правила не найден.'"));
КонецФункции
Функция ПараметрыТекстаЗапроса(Текст) Экспорт
    ЗапросДанных = Новый Запрос(Текст); Имена = Новый Массив;
    Для Каждого Параметр Из ЗапросДанных.НайтиПараметры() Цикл Имена.Добавить(Параметр.Имя); КонецЦикла;
    Возврат Имена;
КонецФункции
Функция ПравилаПубликацииЗапросов(Правила, Общие)
    Копия = КопияДокументаПроекта(Правила); Копия.Вставить("objectIdentityVersion", 2); Копия.Вставить("parameterSnapshot", КопияДокументаПроекта(Общие)); Возврат Копия;
КонецФункции
Функция СнимокМетаданныхЗагрузки(Правила)
    Метрика054 = НачатьМетрикуЗагрузки("prepare");
    Попытка Результат = СнимокМетаданныхЗагрузкиБезПрофилирования(Правила);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "schemaValidation", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "schemaValidation");
    Возврат Результат;
КонецФункции
Функция СнимокМетаданныхЗагрузкиБезПрофилирования(Правила)
    Схемы = Новый Массив;
    ПроверитьЦелевуюСхемуЗагрузкиNext(Правила);
    Для Каждого Описание Из Поле(Поле(Правила, "targetSchema"), "objects", Новый Массив) Цикл
        Если Поле(Описание, "kind") = "Enum" Тогда Схемы.Добавить(ОписаниеОбъектаСхемыЦели(Поле(Описание, "name"))); КонецЕсли;
    КонецЦикла;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Если ЭтоИмяКонстанты(Поле(Правило, "targetType")) Тогда Схемы.Добавить(СхемаКонстантыОбмена(Поле(Правило, "targetType"))); Продолжить; КонецЕсли;
        Схемы.Добавить(ОписаниеОбъектаСхемыЦели(Поле(Правило, "targetType")));
        Для Каждого Набор Из Поле(Правило, "datasets") Цикл
            Если Поле(Набор, "role") = "registerSet" Тогда Схемы.Добавить(ОписаниеОбъектаСхемыЦели(ТипПриемникаПоКарте(Поле(Набор, "objectType", Поле(Набор, "name")), Правила))); КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Возврат ХешЗначенияЗагрузки(Схемы);
КонецФункции
Функция ИменаСнимкаЗагрузки(Правило, Описание)
    Имена = Новый Массив;
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        Если АктивноПолеПравилаПакета(ПолеПравила, Правило) И Поле(ПолеПравила, "target") <> "ВерсияДанных" Тогда Имена.Добавить(Поле(ПолеПравила, "target")); КонецЕсли;
    КонецЦикла;
    Для Каждого Имя Из СтрРазделить("Предопределенный,ИмяПредопределенныхДанных,ЭтоГруппа,Родитель,Владелец,ПометкаУдаления,Код,Номер,Проведен", ",") Цикл
        Если НайтиСтандартноеПолеВыгрузки(Описание, Имя) <> Неопределено И Имена.Найти(Имя) = Неопределено Тогда Имена.Добавить(Имя); КонецЕсли;
    КонецЦикла;
    ДополнитьИменаДинамическихСвязей(Имена, Описание);
    Возврат Имена;
КонецФункции
Функция НазначенияПланаЗагрузки(План)
    Разрешенные = Новый Соответствие;
    Для Каждого Связь Из План.bindings Цикл Разрешенные.Вставить(КлючСсылкиСопоставления(Поле(Связь, "source")), СсылкаНазначенияЗагрузки(Поле(Связь, "target"))); КонецЦикла;
    Возврат Разрешенные;
КонецФункции
Функция ПолитикаКодаЗагрузки(Правило)
    Возврат Поле(Правило, "codeNumberPolicy", "");
КонецФункции
Функция ПоляНазначенияЗагрузки(ПоляИсточника, Правило, Правила, Разрешенные, До, Создание)
    Метрика054 = НачатьМетрикуЗагрузки("prepare");
    Попытка Результат = ПоляНазначенияЗагрузкиБезПрофилирования(ПоляИсточника, Правило, Правила, Разрешенные, До, Создание);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "planOperations", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "planOperations");
    Возврат Результат;
КонецФункции
Функция ПоляНазначенияЗагрузкиБезПрофилирования(ПоляИсточника, Правило, Правила, Разрешенные, До, Создание)
    Если ЭтоИмяКонстанты(Поле(Правило, "targetType")) Тогда Возврат ПоляНазначенияКонстанты(ПоляИсточника, Правило, Правила, Разрешенные, До); КонецЕсли;
    Результат = Новый Соответствие;
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        Имя = Поле(ПолеПравила, "target"); ИмяИсточника = Поле(ПолеПравила, "source");
        Если Лев(Поле(Правило, "targetType"), 9) = "Документ." И Имя = "Проведен" Тогда Продолжить; КонецЕсли;
        КодИлиНомер = Имя = "Код" Или Имя = "Номер";
        Если КодИлиНомер И Создание И ПолитикаКодаЗагрузки(Правило) = "generate" Тогда Продолжить; КонецЕсли;
        Если Не Поле(ПолеПравила, "write") И Не (КодИлиНомер И Создание И ПолитикаКодаЗагрузки(Правило) = "preserve") Тогда Продолжить; КонецЕсли;
        Если Не ЕстьПоле(ПоляИсточника, ИмяИсточника) Тогда ОшибкаКонтракта("load.field.missing", СтрШаблон(НСтр("ru='В пакете отсутствует записываемое поле: %1.'"), ИмяИсточника)); КонецЕсли;
        ОписаниеПоля = МетаданныеПоляЦели(ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "targetType")), Имя);
        Если ОписаниеПоляВыгрузки(ОписаниеПоля, Ложь).readOnly Тогда ОшибкаКонтракта("load.readonly", НСтр("ru='Обычная запись служебного поля или разделителя запрещена.'")); КонецЕсли;

        Если Имя = "Код" Или Имя = "Номер" Тогда
            Политика = ПолитикаКодаЗагрузки(Правило);
            Если ПустаяСтрока(Политика) Тогда ОшибкаКонтракта("load.code", НСтр("ru='Для кода нужна явная политика сохранения или генерации.'")); КонецЕсли;
            Если Создание И Политика = "generate" Тогда Продолжить; КонецЕсли;
        КонецЕсли;
        Новое = РазрешитьЗначениеПакета(Поле(ПоляИсточника, ИмяИсточника), Разрешенные, Правила);
        Если Не Новое.resolved Тогда ОшибкаКонтракта("load.dependency", НСтр("ru='Записываемое значение не разрешено. Подстановка пустой ссылки запрещена.'")); КонецЕсли;
        ПроверитьЗначениеПоляЦели(ОписаниеПоля, Новое.value);
        Если Создание И КодИлиНомер И ПолитикаКодаЗагрузки(Правило) = "preserve" И Не ЗначениеЗаполнено(Новое.value) Тогда ОшибкаКонтракта("load.code.empty", НСтр("ru='При создании с политикой сохранения требуется непустой код или номер.'")); КонецЕсли;
        Если Не ЗначениеЗаполнено(Новое.value) И Поле(ПолеПравила, "emptyPolicy", "keep") <> "clear" Тогда Продолжить; КонецЕсли;
        Если Не Создание И Поле(Правило, "writeMode") = "fillEmpty" Тогда
            Старое = Поле(Поле(До, "fields"), Имя); ВидСтарого = Поле(Старое, "kind");
            // Снимок уже содержит целевые типы: повторно применять карту источника к нему нельзя.
            Если СтрРазделить("Ref,Enum,Type,TypeDescription", ",").Найти(ВидСтарого) <> Неопределено Тогда Продолжить; КонецЕсли;
            Если ВидСтарого <> "EmptyRef" И ЗначениеЗаполнено(ВосстановитьПростоеЗначение(Старое)) Тогда Продолжить; КонецЕсли;
        КонецЕсли;
        Нормальное = НормализоватьЗначение(Новое.value);
        Если Создание Или Не ТочноРавныПереносимыеЗначения(Поле(Поле(До, "fields"), Имя), Нормальное) Тогда Результат.Вставить(Имя, Нормальное); КонецЕсли;
    КонецЦикла;
    Если Лев(Поле(Правило, "targetType"), 9) = "Документ." Тогда
        ПроверитьРежимДокументаNext(Правило);
        Результат.Вставить("Проведен", НормализоватьЗначение(ТребуемоеПроведениеNext(ПоляИсточника, Правило)));
    КонецЕсли;
    ПроверитьДинамическиеЗначенияХарактеристик(ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "targetType")), Результат, Правила, Поле(До, "fields"));
    Возврат Результат;
КонецФункции
Процедура ПосетитьГрафЗагрузки(Ключ, Граф)
    Узел = Граф.nodes.Получить(Ключ); Узел.Вставить("index", Граф.next); Узел.Вставить("low", Граф.next); Граф.next = Граф.next + 1;
    Граф.stack.Добавить(Ключ); Узел.Вставить("stack", Истина);
    Для Каждого Зависимость Из Узел.operation.dependencies Цикл
        Сосед = Граф.nodes.Получить(Зависимость);
        Если Сосед = Неопределено Тогда Продолжить; КонецЕсли;
        Если Не ЕстьПоле(Сосед, "index") Тогда ПосетитьГрафЗагрузки(Зависимость, Граф); Узел.low = Мин(Узел.low, Сосед.low);
        ИначеЕсли Сосед.stack Тогда Узел.low = Мин(Узел.low, Сосед.index); КонецЕсли;
    КонецЦикла;
    Если Узел.low <> Узел.index Тогда Возврат; КонецЕсли;
    Компонента = Новый Массив;
    Пока Истина Цикл
        Верхний = Граф.stack[Граф.stack.Количество() - 1]; Граф.stack.Удалить(Граф.stack.Количество() - 1);
        Граф.nodes.Получить(Верхний).stack = Ложь; Компонента.Добавить(Верхний);
        Если Верхний = Ключ Тогда Прервать; КонецЕсли;
    КонецЦикла;
    Граф.components.Добавить(Компонента);
КонецПроцедуры
Функция КомпонентыПланаЗагрузки(Операции)
    Метрика054 = НачатьМетрикуЗагрузки("prepare");
    Попытка Результат = КомпонентыПланаЗагрузкиБезПрофилирования(Операции);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "planUnits", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "planUnits");
    Возврат Результат;
КонецФункции
Функция КомпонентыПланаЗагрузкиБезПрофилирования(Операции)
    Граф = Новый Структура("nodes,next,stack,components", Новый Соответствие, 0, Новый Массив, Новый Массив);
    Для Каждого Операция Из Операции Цикл
        Если Операция.action = "create" Или Операция.action = "update" Тогда Граф.nodes.Вставить(Операция.key, Новый Структура("operation", Операция)); КонецЕсли;
    КонецЦикла;
    Для Каждого Операция Из Операции Цикл
        Узел = Граф.nodes.Получить(Операция.key);
        Если Узел <> Неопределено И Не ЕстьПоле(Узел, "index") Тогда ПосетитьГрафЗагрузки(Операция.key, Граф); КонецЕсли;
    КонецЦикла;
    Возврат Граф.components;
КонецФункции
Функция ПодготовитьПланЗагрузки(Путь, Источник, Приемник, ПутьКарты, ТаблицаРучных, ПутьПравил, Каталог, Режим = "", КонтекстФона = Неопределено) Экспорт
    Метрика054 = НачатьМетрикуЗагрузки("prepare");
    Попытка Результат = ПодготовитьПланЗагрузкиБезПрофилирования(Путь, Источник, Приемник, ПутьКарты, ТаблицаРучных, ПутьПравил, Каталог, Режим, КонтекстФона);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "prepareTotal", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "prepareTotal");
    Возврат Результат;
КонецФункции
Функция ПодготовитьПланЗагрузкиБезПрофилирования(Путь, Источник, Приемник, ПутьКарты, ТаблицаРучных, ПутьПравил, Каталог, Режим = "", КонтекстФона = Неопределено)
    Хранилище = ОткрытьХранилищеЗагрузки(Каталог, Источник, Приемник);
    Попытка
        // Незавершённое намерение восстанавливается по прежнему плану, а не новым UUID.
        Для Каждого ФайлНамерения Из НайтиФайлы(Хранилище.directory, "intent-*.json") Цикл
            Идентификатор = Сред(ФайлНамерения.Имя, 8, СтрДлина(ФайлНамерения.Имя) - 12);
            Если ПрочитатьЗаписьЖурнала(Хранилище.directory, "done", Идентификатор) = Неопределено
                И ПрочитатьЗаписьЖурнала(Хранилище.directory, "rollback", Идентификатор) = Неопределено Тогда
                Намерение = ПрочитатьЗаписьЖурнала(Хранилище.directory, "intent", Идентификатор);
                ОшибкаКонтракта("load.recovery", НСтр("ru='Есть незавершённое намерение. Откройте прежний сохранённый план: '") + Поле(Намерение, "planFile"));
            КонецЕсли;
        КонецЦикла;
        КонтрольПодготовкиЗагрузки(КонтекстФона, "reading");
        Основание = ПрочитатьОснованиеПакета(Путь, Источник, Приемник, ПутьКарты, ПутьПравил);

        Если Не ПустаяСтрока(Режим) Тогда
            Если СтрРазделить("matchOnly,createOrUpdate,createOnly,updateOnly,fillEmpty,skip", ",").Найти(Режим) = Неопределено Тогда ОшибкаКонтракта("load.mode", НСтр("ru='Неизвестный режим записи.'")); КонецЕсли;
            Для Каждого Правило Из Поле(Основание.rules, "objects") Цикл Правило.Вставить("writeMode", Режим); ПроверитьРежимСтруктурыУчета(Правило); КонецЦикла;
        КонецЕсли;
        Устойчивая = ПрочитатьПоследнююКартуЗагрузки(Хранилище.directory, Источник, Приемник);
        Для Каждого Запись Из Поле(Устойчивая.mapping, "entries") Цикл
            Ключ = КлючСсылкиСопоставления(Поле(Запись, "source"));
            Если ЕстьПоле(Основание.mappings, Ключ) И Не ТочноРавныПереносимыеЗначения(Основание.mappings.Получить(Ключ), Поле(Запись, "target")) Тогда ОшибкаКонтракта("load.mapping", НСтр("ru='Входная карта противоречит устойчивой карте загрузок.'")); КонецЕсли;
            Основание.mappings.Вставить(Ключ, Поле(Запись, "target"));
        КонецЦикла;
        КонтрольПодготовкиЗагрузки(КонтекстФона, "matching");
        Ручные = РучныеЦелиИзТаблицы(ТаблицаРучных); Строки = ВыполнитьПакетноеСопоставление(Основание, Ручные);
        ИспользованныеСтруктурыУчета = ИспользованныеСтруктурыУчетаПакета(Основание);
        Создаваемые = Новый Соответствие;
        Для Проход = 1 По Строки.Количество() + 1 Цикл
            КонтрольПодготовкиЗагрузки(КонтекстФона, "matching");
            Новых = 0;
            Для Каждого Запись Из Строки Цикл
                Если Запись.status <> "notFound" Или Запись.role <> "object" Или СтрРазделить("createOrUpdate,createOnly", ",").Найти(Поле(Запись.rule, "writeMode")) = Неопределено Тогда Продолжить; КонецЕсли;

                UUID = ?(Поле(Запись.rule, "preserveSourceUuid"), Поле(Запись.identity, "uuid"), НРег(Строка(Новый УникальныйИдентификатор)));
                Ссылка = МенеджерСсылочногоТипа(Запись.targetType).ПолучитьСсылку(Новый УникальныйИдентификатор(UUID));
                Если Ссылка.ПолучитьОбъект() <> Неопределено Тогда ОшибкаКонтракта("load.uuid", НСтр("ru='UUID новой цели уже занят.'")); КонецЕсли;
                Запись.target = Ссылка; Запись.status = "matched"; Запись.method = "plannedCreate";
                Создаваемые.Вставить(КлючСсылкиСопоставления(Запись.identity), Истина); Новых = Новых + 1;
            КонецЦикла;
            Если Новых = 0 Тогда Прервать; КонецЕсли;
            Строки = ВыполнитьПакетноеСопоставление(Основание, Ручные);
        КонецЦикла;
        КонтрольПодготовкиЗагрузки(КонтекстФона, "planning");
        План = Новый Структура("formatVersion,planId,source,target,packageId,signature,path,mapPath,rulesPath,mode,directory,planFile,rules,schemaHash,generation,operations,bindings,units,manual",
            1, НРег(Строка(Новый УникальныйИдентификатор)), Источник, Приемник, Основание.packageId, Основание.signature, Путь, ПутьКарты, ПутьПравил, Режим,
            Хранилище.directory, "", Основание.rules, СнимокМетаданныхЗагрузки(Основание.rules), Устойчивая.generation, Новый Массив, Новый Массив, Новый Массив, Ручные);
        План.Вставить("createdAt", XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z");
        План.planFile = План.directory + "/plan-" + План.planId + ".json";
        Для Каждого Запись Из Строки Цикл
            Если Запись.status = "matched" Тогда
                Создание = ЕстьПоле(Создаваемые, КлючСсылкиСопоставления(Запись.identity));
                ИменаСвязи = ИменаСнимкаЗагрузки(Запись.rule, ОписаниеСсылочногоТипаВыгрузки(Запись.targetType));
                План.bindings.Добавить(Новый Структура("source,target,created,names,before", Запись.identity,
                    Новый Структура("type,uuid", Запись.targetType, НРег(Строка(Запись.target.УникальныйИдентификатор()))), Создание,
                    ИменаСвязи, ?(Создание, Неопределено, СнимокОбъектаЗагрузки(Запись.target, ИменаСвязи))));
            КонецЕсли;
        КонецЦикла;
        Разрешенные = НазначенияПланаЗагрузки(План);
        Для Каждого Запись Из Строки Цикл
            Ключ = КлючСсылкиСопоставления(Запись.identity); РежимЗаписи = Поле(Запись.rule, "writeMode"); Создание = ЕстьПоле(Создаваемые, Ключ);
            Операция = Новый Структура("key,source,target,rule,sourceFields,action,reason,before,after,names,dependencies,isGroup,matchMethod", Ключ, Запись.identity,
                ?(Запись.status = "matched", Новый Структура("type,uuid", Запись.targetType, НРег(Строка(Запись.target.УникальныйИдентификатор()))), Неопределено),
                Запись.rule, Запись.fields, "skip", "", Неопределено, Новый Соответствие, Новый Массив, Новый Массив,
                Поле(Поле(Запись.fields, "ЭтоГруппа"), "value", Ложь), Запись.method);
            Операция.Вставить("matchStatus", Запись.status);
            План.operations.Добавить(Операция);
            Для Каждого ЗависимостьКлюча Из Запись.keyDependencies Цикл Операция.dependencies.Добавить(ЗависимостьКлюча); КонецЦикла;
            Если ТолькоСопоставлениеСтруктурыУчета(Запись.targetType) И Не ЕстьПоле(ИспользованныеСтруктурыУчета, Ключ) Тогда
                Операция.Вставить("unusedStructure", Истина); Операция.reason = НСтр("ru='Не используется переносимыми значениями и ключами. Структура учёта не записывается; отсутствие соответствия не блокирует независимые данные.'"); Продолжить;
            КонецЕсли;
            Если РежимЗаписи = "matchOnly" И Запись.status <> "matched" Тогда Операция.action = "blocked"; Операция.reason = Запись.reason; Продолжить; КонецЕсли;
            Если Запись.role <> "object" Или РежимЗаписи = "matchOnly" Или РежимЗаписи = "skip" Или (РежимЗаписи = "createOnly" И Не Создание)
                Или ((РежимЗаписи = "updateOnly" Или РежимЗаписи = "fillEmpty") И Запись.status = "notFound") Тогда Продолжить; КонецЕсли;
            Если Запись.status <> "matched" Тогда Операция.action = "blocked"; Операция.reason = Запись.reason; Продолжить; КонецЕсли;
            Попытка
                Описание = ОписаниеСсылочногоТипаВыгрузки(Запись.targetType); Операция.names = ИменаСнимкаЗагрузки(Запись.rule, Описание);
                Операция.before = СнимокОбъектаЗагрузки(Запись.target, Операция.names);
                Операция.after = ПоляНазначенияЗагрузки(Запись.fields, Запись.rule, План.rules, Разрешенные, Операция.before, Создание);
                Если Создание И Лев(Запись.targetType, 9) = "Документ." И Описание.ДлинаНомера > 0 Тогда
                    Если ПустаяСтрока(ПолитикаКодаЗагрузки(Запись.rule)) Тогда ОшибкаКонтракта("load.number", НСтр("ru='Для создания документа нужна явная политика сохранения или генерации номера.'")); КонецЕсли;
                    Если ПолитикаКодаЗагрузки(Запись.rule) = "preserve" И Не ЕстьПоле(Операция.after, "Номер") Тогда ОшибкаКонтракта("load.number", НСтр("ru='Политика сохранения номера требует явно записываемого значения номера.'")); КонецЕсли;
                КонецЕсли;
                Если Создание И Лев(Запись.targetType, 11) = "Справочник." И Описание.ДлинаКода > 0 И ПустаяСтрока(Поле(Запись.rule, "codeNumberPolicy", "")) Тогда
                    ЕстьПолитика = Ложь;
                    Для Каждого ПолеПравила Из Поле(Запись.rule, "fields") Цикл Если Поле(ПолеПравила, "target") = "Код" И ЕстьПоле(ПолеПравила, "codeNumberPolicy") Тогда ЕстьПолитика = Истина; КонецЕсли; КонецЦикла;
                    Если Не ЕстьПолитика Тогда ОшибкаКонтракта("load.code", НСтр("ru='Для создания нужна явная политика кода.'")); КонецЕсли;
                КонецЕсли;

                Если Создание И Лев(Запись.targetType, 11) = "Справочник." И Описание.ДлинаКода > 0 И ПолитикаКодаЗагрузки(Запись.rule) = "preserve" И Не ЕстьПоле(Операция.after, "Код") Тогда
                    ОшибкаКонтракта("load.code", НСтр("ru='Политика сохранения кода требует явного записываемого значения кода.'"));
                КонецЕсли;
                Для Каждого Имя Из СтрРазделить("Родитель,Владелец", ",") Цикл
                    Если Создание И ЕстьПоле(Запись.fields, Имя) И Поле(Поле(Запись.fields, Имя), "kind") = "Ref" И Не ЕстьПоле(Операция.after, Имя) Тогда
                        ОшибкаКонтракта("load.structure", НСтр("ru='При создании необходимо явно перенести непустого родителя или владельца.'"));
                    КонецЕсли;
                КонецЦикла;
                Операция.action = ?(Создание, "create", ?(Операция.after.Количество() > 0, "update", "noop"));
                Для Каждого Пара Из Операция.after Цикл
                    Если Поле(Пара.Значение, "kind") <> "Ref" Тогда Продолжить; КонецЕсли;
                    Для Каждого Связь Из План.bindings Цикл
                        Если ТочноРавныПереносимыеЗначения(Поле(Связь, "target"), Новый Структура("type,uuid", Поле(Пара.Значение, "type"), Поле(Пара.Значение, "uuid"))) Тогда Операция.dependencies.Добавить(КлючСсылкиСопоставления(Поле(Связь, "source"))); КонецЕсли;
                    КонецЦикла;
                КонецЦикла;
            Исключение Операция.action = "blocked"; Операция.reason = ОписаниеОшибки(); КонецПопытки;
        КонецЦикла;
        ДополнитьНаборамиПланNext(План, Основание, Разрешенные);
        ДобавитьКонстантыВПлан(План, Основание, Разрешенные);
        ИсключитьНеиспользованныеБухгалтерскиеЗависимости(План);
        План.units = КомпонентыПланаЗагрузки(План.operations);
        КонтрольПодготовкиЗагрузки(КонтекстФона, "saving");
        ЗаписатьЗаписьЖурнала(План.directory, "plan", План.planId, План);
        Хранилище.lock.Закрыть(); Возврат План;
    Исключение Хранилище.lock.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецФункции
Функция ИмяПредопределенногоИсточника(Ссылка)
    // Next: предопределённость не участвует в идентичности или сопоставлении.
    Возврат "";
КонецФункции
Процедура ПоставитьЗависимостьАвтовыгрузки(Задание, Значение, Узел)
    Если ЕстьПоле(Узел, "candidateDestinationTypes") Тогда Возврат; КонецЕсли;
    Вид = Поле(Узел, "kind");
    Если Вид = "Enum" Или (Вид = "EmptyRef" И Лев(Поле(Узел, "type"), 13) = "Перечисление.") Тогда
        ПроверитьПеречислениеПодготовки(Задание, Узел);
        УчестьЗависимостьВыгрузки(Значение, Узел, Задание.refs, Задание.schema);
        Возврат;
    КонецЕсли;
    Если Вид = "TypeDescription" Тогда
        Для Каждого ИмяТипа Из Поле(Поле(Узел, "description"), "types") Цикл
            Если СтрНайти(ИмяТипа, ".") = 0 Тогда Продолжить; КонецЕсли;
            Если Лев(ИмяТипа, 13) = "Перечисление." Тогда
                Части = СтрРазделить(ИмяТипа, "."); Пустое = Перечисления[Части[1]].ПустаяСсылка();
                УчестьЗависимостьВыгрузки(Пустое, НормализоватьЗначение(Пустое), Задание.refs, Задание.schema);
            Иначе
                ДополнитьСхемуАвтовыгрузки(Задание.schema, ОписаниеСсылочногоТипаВыгрузки(ИмяТипа), Новый Массив);
            КонецЕсли;
        КонецЦикла;
        Возврат;
    КонецЕсли;
    Если Вид = "EmptyRef" Тогда
        ДополнитьСхемуАвтовыгрузки(Задание.schema, ОписаниеСсылочногоТипаВыгрузки(Поле(Узел, "type")), Новый Массив);
        Возврат;
    КонецЕсли;
    Если Вид = "Type" И СтрНайти(Поле(Узел, "name"), ".") > 0 Тогда
        ИмяТипа = Поле(Узел, "name");
        Если Лев(ИмяТипа, 13) = "Перечисление." Тогда
            Части = СтрРазделить(ИмяТипа, "."); Пустое = Перечисления[Части[1]].ПустаяСсылка();
            УчестьЗависимостьВыгрузки(Пустое, НормализоватьЗначение(Пустое), Задание.refs, Задание.schema);
        Иначе
            ДополнитьСхемуАвтовыгрузки(Задание.schema, ОписаниеСсылочногоТипаВыгрузки(ИмяТипа), Новый Массив);
        КонецЕсли;
        Возврат;
    КонецЕсли;
КонецПроцедуры
Процедура СохранитьЧастьАвтовыгрузки(Задание)
    НачалоЗамера = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка СохранитьЧастьАвтовыгрузкиБезЗамера(Задание);
    Исключение УчестьТехническийЗамер("partWrite", НачалоЗамера); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("partWrite", НачалоЗамера);
КонецПроцедуры
Процедура СохранитьЧастьАвтовыгрузкиБезЗамера(Задание)
    Если Задание.bufferRecords = 0 И Задание.parts.Количество() > 0 Тогда Возврат; КонецЕсли;
    Номер = Задание.parts.Количество() + 1;
    Если Номер + 4 > ЛимитыФормата().entries Тогда ОшибкаКонтракта("export.parts", НСтр("ru='Превышено число частей пакета.'")); КонецЕсли;
    Имя = "Data/part-" + Прав("000000" + Формат(Номер, "ЧГ=0"), 6) + ".xml";
    Текст = "<?xml version=""1.0"" encoding=""UTF-8""?><Data formatVersion=""1""><Objects>"
        + СтрСоединить(Задание.buffer, "") + "</Objects><RegisterSets>" + СтрСоединить(Поле(Задание, "registerBuffer", Новый Массив), "")
        + "</RegisterSets><IndependentRecords>" + СтрСоединить(Поле(Задание, "independentBuffer", Новый Массив), "") + "</IndependentRecords><Constants>" + СтрСоединить(Задание.constantBuffer, "") + "</Constants></Data>";
    Путь = Задание.directory + "/contents/" + Имя;
    ЗаписатьНовыйТекстФайла(Путь, Текст);
    ФайлДанных = Новый Файл(Путь);
    Если ФайлДанных.Размер() > Задание.partLimit Тогда ОшибкаКонтракта("export.part", НСтр("ru='Сформированная часть превышает заданный размер.'")); КонецЕсли;
    Сумма = ФайлДанных.Размер();
    Для Каждого Часть Из Задание.parts Цикл Сумма = Сумма + Часть.size; КонецЦикла;
    Если Сумма > ЛимитыФормата().totalBytes Тогда ОшибкаКонтракта("export.total", НСтр("ru='Данные превышают общий лимит пакета.'")); КонецЕсли;
    Задание.parts.Добавить(Новый Структура("name,size,records,sha256", Имя, ФайлДанных.Размер(), Задание.bufferRecords, ХешФайла(Путь)));
    Если ЕстьПоле(Задание, "registerBuffer") Тогда Задание.registerBuffer = Новый Массив; Задание.independentBuffer = Новый Массив; КонецЕсли;
    Задание.constantBuffer = Новый Массив; Задание.buffer = Новый Массив; Задание.bufferRecords = 0; Задание.bufferBytes = 0;
КонецПроцедуры
Функция ПродолжитьАвтовыгрузку(Задание, Остановить = Ложь) Экспорт
    Если Остановить Тогда
        Задание.phase = "stopped"; Задание.message = НСтр("ru='Остановлено пользователем. Пакет не опубликован; рабочие части сохранены.'");
        ЗакрытьПланСостава(Задание);
        Возврат Задание;
    КонецЕсли;
    Если Задание.phase <> "read" Тогда Возврат Задание; КонецЕсли;
    Попытка
        ПродолжитьПодготовкуСнимка(Задание);
    Исключение
        Ошибка = ОписаниеОшибки();
        Если КодОшибкиПодготовки(Ошибка) = "preparation.stopped" Тогда
            Задание.phase = "stopped";
        Иначе
            Задание.phase = "failed";
            Задание.Вставить("terminalException", Ошибка);
        КонецЕсли;
        Задание.message = Ошибка + НСтр("ru=' Рабочий каталог: '") + Задание.directory;
        ЗакрытьПланСостава(Задание);
    КонецПопытки;
    Возврат Задание;
КонецФункции
Функция СоставАвтовыгрузки(Задание) Экспорт
    Полные = Новый Соответствие; Поиск = Новый Соответствие;
    Для Каждого Пара Из Задание.visited Цикл
        Имя = Поле(Пара.Значение, "type"); Полные.Вставить(Имя, ?(Полные.Получить(Имя) = Неопределено, 0, Полные.Получить(Имя)) + 1);
    КонецЦикла;
    Для Каждого Пара Из Задание.refs Цикл
        Если Задание.visited.Получить(Пара.Ключ) <> Неопределено Или ТипЗнч(Пара.Значение) = Тип("Булево") Тогда Продолжить; КонецЕсли;
        Имя = Поле(Пара.Значение.identity, "type"); Поиск.Вставить(Имя, ?(Поиск.Получить(Имя) = Неопределено, 0, Поиск.Получить(Имя)) + 1);
    КонецЦикла;
    Возврат JSONИзЗначения(Новый Структура("fullObjects,matchingReferences,parts,constants,queryDatasets", Полные, Поиск, Задание.parts.Количество(), Задание.constantNames, Поле(Задание, "queryMetrics", Новый Массив)));
КонецФункции
Функция ПодтвердитьАвтовыгрузку(Задание) Экспорт
    Если Поле(Задание, "errorCount", 0) > 0 Тогда ОшибкаКонтракта("export.blocked", НСтр("ru='Фактические ошибки блокируют публикацию, включая прямой серверный вызов.'")); КонецЕсли;
    Если Задание.phase <> "ready" Тогда ОшибкаКонтракта("export.confirm", НСтр("ru='Состав ещё не подготовлен или операция остановлена.'")); КонецЕсли;
    Этап = ТекущаяУниверсальнаяДатаВМиллисекундах();
    ПроверитьЧастиПередПубликацией(Задание);
    УчестьЗамерПодготовки(Задание, "spoolIntegrity", Этап);
    ФазаПубликации(Задание, "manifestWrite"); Этап = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Содержимое = Задание.directory + "/contents";
    Реестр = Новый Структура("formatVersion,entries", 1, Новый Массив);
    Для Каждого Пара Из Задание.refs Цикл
        Если Задание.visited.Получить(Пара.Ключ) <> Неопределено Тогда Продолжить; КонецЕсли;
        Если ТипЗнч(Пара.Значение) = Тип("Булево") Тогда ОшибкаКонтракта("export.queue", НСтр("ru='Осталась необработанная зависимость.'")); КонецЕсли;
        Реестр.entries.Добавить(Пара.Значение);
    КонецЦикла;
    ЗаписатьФайлКонтракта("rules", Содержимое + "/Rules.json", Поле(Задание, "publicationRules", Задание.rules));
    ЗаписатьОболочкуКонтракта(Содержимое + "/Metadata.xml", "Metadata", "metadata", Задание.schema);
    ЗаписатьОболочкуКонтракта(Содержимое + "/References.xml", "References", "references", Реестр);
    Файлы = Новый Массив;
    Для Каждого Часть Из Задание.parts Цикл Файлы.Добавить(Часть); КонецЦикла;
    Манифест = Новый Структура("formatVersion,packageId,sourceParticipantId,targetParticipantId,createdAt,configuration,rulesId,rulesRevision,files",
        2, НРег(Строка(Новый УникальныйИдентификатор)), Поле(Задание.rules, "sourceParticipantId"), Поле(Задание.rules, "targetParticipantId"),
        XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z", Задание.schema.configuration, Поле(Задание.rules, "rulesId"), Поле(Задание.rules, "revision"), Файлы);
    Для Каждого Имя Из СтрРазделить("Rules.json,Metadata.xml,References.xml", ",") Цикл
        ФайлДанных = Новый Файл(Содержимое + "/" + Имя);
        Количество = ?(Имя = "Rules.json", Поле(Задание.rules, "objects").Количество(), ?(Имя = "Metadata.xml", Задание.schema.objects.Количество(), Реестр.entries.Количество()));
        Манифест.files.Добавить(Новый Структура("name,size,records,sha256", Имя, ФайлДанных.Размер(), Количество, ХешФайла(ФайлДанных.ПолноеИмя)));
    КонецЦикла;
    ЗаписатьМанифестВыгрузки(Содержимое + "/Manifest.xml", Манифест);
    УчестьЗамерПодготовки(Задание, "manifestWrite", Этап);
    ФазаПубликации(Задание, "archiveWrite"); Этап = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Черновик = Задание.directory + "/container.exchange.zip"; Архив = Новый ЗаписьФайлаАрхива(Черновик);
    Архив.Добавить(Содержимое + "/*", РежимСохраненияПутейФайлаАрхива.СохранятьОтносительныеПути, РежимОбработкиПодкаталоговФайлаАрхива.ОбрабатыватьРекурсивно);
    Архив.Записать(); УчестьЗамерПодготовки(Задание, "archiveWrite", Этап);
    ФазаПубликации(Задание, "archiveValidation"); Этап = ТекущаяУниверсальнаяДатаВМиллисекундах();
    ПроверитьПакет(Черновик, Манифест.sourceParticipantId, Манифест.targetParticipantId);
    УчестьЗамерПодготовки(Задание, "archiveValidation", Этап);
    // Копия на томе назначения готовится до входа в критическую секцию.
    ФазаПубликации(Задание, "publicationFinalize"); Этап = ТекущаяУниверсальнаяДатаВМиллисекундах();
    ВременныйПакет = Задание.output + "." + Манифест.packageId + ".partial";
    СкопироватьОграниченныйФайл(Черновик, ВременныйПакет, ЛимитыФормата().totalBytes + 1048576);
    Если ХешФайла(ВременныйПакет) <> ХешФайла(Черновик) Тогда ОшибкаКонтракта("publication.copy", НСтр("ru='Контрольная сумма временного пакета не совпадает.'")); КонецЕсли;
    ФазаПубликации(Задание, "publicationFinalize");
    ЗафиксироватьПакетНаДиске(Задание, ВременныйПакет);
    // Точка фиксации: после переименования запоздалая остановка не отменяет результат.
    Задание.phase = "done";
    УчестьЗамерПодготовки(Задание, "publicationFinalize", Этап);
    Возврат Новый Структура("packageId,objects,references,parts,path,workDirectory,constants", Манифест.packageId, Задание.objects,
        Реестр.entries.Количество(), Задание.parts.Количество(), Задание.output, Задание.directory, Задание.constantNames.Количество());
КонецФункции
Функция ПрочитатьОснованиеПакета(Путь, Источник, Приемник, ПутьКарты, ПутьПравил = "", ОжидаемаяПодпись = "")
    Метрика054 = НачатьМетрикуЗагрузки("prepare");
    Попытка Результат = ПрочитатьОснованиеПакетаБезПрофилирования(Путь, Источник, Приемник, ПутьКарты, ПутьПравил, ОжидаемаяПодпись);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "packageRead", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "packageRead");
    Возврат Результат;
КонецФункции
Функция ПрочитатьОснованиеПакетаБезПрофилирования(Путь, Источник, Приемник, ПутьКарты, ПутьПравил = "", ОжидаемаяПодпись = "")
    Подпись = ХешФайла(Путь) + ":" + Источник + ":" + Приемник;
    Если Не ПустаяСтрока(ПутьКарты) Тогда Подпись = Подпись + ":" + ХешФайла(ПутьКарты); КонецЕсли;
    Если Не ПустаяСтрока(ПутьПравил) Тогда Подпись = Подпись + ":" + ХешФайла(ПутьПравил); КонецЕсли;
    Если Не ПустаяСтрока(ОжидаемаяПодпись) И ОжидаемаяПодпись <> Подпись Тогда ОшибкаКонтракта("preview.changed", НСтр("ru='Пакет, участники, карта или правила приёмника изменились. Сбросьте прежний результат.'")); КонецЕсли;
    Проверка = ПроверитьПакет(Путь, Источник, Приемник); Каталог = Проверка["workDirectory"];
    Если Лев(Подпись, 64) <> ХешФайла(Каталог + "/container.exchange.zip") Тогда ОшибкаКонтракта("preview.changed", НСтр("ru='Пакет изменился во время проверки.'")); КонецЕсли;
    ИсходныеПравила = ПрочитатьФайлКонтракта("rules", Каталог + "/Rules.json"); Правила = ИсходныеПравила;
    Если Не ПустаяСтрока(ПутьПравил) Тогда
        Правила = ПрочитатьФайлКонтракта("rules", ПутьПравил); ПроверитьНаправление(Правила, Источник, Приемник);
        Если Правила["rulesId"] <> ИсходныеПравила["rulesId"] Или Правила["objects"].Количество() <> ИсходныеПравила["objects"].Количество() Тогда ОшибкаКонтракта("preview.rules", НСтр("ru='Правила приёмника должны быть редакцией правил данного пакета.'")); КонецЕсли;
        Для Каждого Правило Из Правила["objects"] Цикл
            Найдено = Ложь;
            Для Каждого Исходное Из ИсходныеПравила["objects"] Цикл
                Если Исходное["ruleId"] = Правило["ruleId"] И Поле(Исходное, "sourceType", "") = Поле(Правило, "sourceType", "") Тогда
                    Найдено = Истина;
                    Если Правило["fields"].Количество() <> Исходное["fields"].Количество() Тогда ОшибкаКонтракта("preview.rules", НСтр("ru='Поля нельзя молча убрать из редакции приёмника. Для пропуска выключите флаги поля.'")); КонецЕсли;
                    Для Каждого ИсходноеПоле Из Исходное["fields"] Цикл
                        Совпадений = 0;
                        Для Каждого НовоеПоле Из Правило["fields"] Цикл Если Поле(ИсходноеПоле, "source") = Поле(НовоеПоле, "source") Тогда Совпадений = Совпадений + 1; КонецЕсли; КонецЦикла;
                        Если Совпадений <> 1 Тогда ОшибкаКонтракта("preview.rules", НСтр("ru='Исходные поля должны однозначно сохраняться в редакции приёмника.'")); КонецЕсли;
                    КонецЦикла;
                КонецЕсли;
            КонецЦикла;
            Если Не Найдено Тогда ОшибкаКонтракта("preview.rules", НСтр("ru='Изменён исходный тип или идентификатор правила пакета.'")); КонецЕсли;
        КонецЦикла;
    КонецЕсли;
    Данные = ОснованиеДанныхNext(Каталог, Правила, Источник, Приемник, ПутьКарты);
    // Проверяем повторно входные файлы после чтения, не связываем подпись с разными редакциями.
    ПовторнаяПодпись = ХешФайла(Путь) + ":" + Источник + ":" + Приемник;
    Если Не ПустаяСтрока(ПутьКарты) Тогда ПовторнаяПодпись = ПовторнаяПодпись + ":" + ХешФайла(ПутьКарты); КонецЕсли;
    Если Не ПустаяСтрока(ПутьПравил) Тогда ПовторнаяПодпись = ПовторнаяПодпись + ":" + ХешФайла(ПутьПравил); КонецЕсли;
    Если Подпись <> ПовторнаяПодпись Тогда ОшибкаКонтракта("preview.changed", НСтр("ru='Входные файлы изменились во время анализа.'")); КонецЕсли;
    Данные.Вставить("signature", Подпись); Данные.Вставить("packageId", Поле(Данные.manifest, "packageId"));
    Возврат Данные;
КонецФункции
Функция ОписаниеПоляСхемы(СхемаОбъекта, Имя)
    Для Каждого Описание Из Поле(СхемаОбъекта, "fields") Цикл
        Если Поле(Описание, "name") = Имя Тогда
            Возврат Описание;
        КонецЕсли;
    КонецЦикла;
    ОшибкаКонтракта("preview.schema", НСтр("ru='Переданное поле отсутствует в схеме источника.'"));
КонецФункции
Функция ТаблицаТекстаПредпросмотра(Имена)
    Таблица = Новый ТаблицаЗначений;
    Для Каждого Имя Из СтрРазделить(Имена, ",") Цикл
        Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Строка"));
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция РучныеЦелиИзТаблицы(Таблица)
    Ручные = Новый Соответствие;
    Для Каждого СтрокаДанных Из Таблица Цикл
        Если Не ПустаяСтрока(СтрокаДанных.РучнойUUID) Тогда
            Идентичность = ИдентичностьСтрокиПредпросмотра(СтрокаДанных);
            Ручные.Вставить(КлючСсылкиСопоставления(Идентичность), СокрЛП(СтрокаДанных.РучнойUUID));
        КонецЕсли;
    КонецЦикла;
    Возврат Ручные;
КонецФункции
Функция ИдентичностьСтрокиПредпросмотра(СтрокаДанных)
    Если СтрокаДанных.Владелец().Колонки.Найти("ИдентичностьИсточника") <> Неопределено И Не ПустаяСтрока(СтрокаДанных.ИдентичностьИсточника) Тогда
        Возврат ЗначениеИзJSON(СтрокаДанных.ИдентичностьИсточника);
    КонецЕсли;
    Возврат Новый Структура("type,uuid", СтрокаДанных.ТипИсточника, СтрокаДанных.UUIDИсточника);
КонецФункции
Процедура ПроверитьСовместимостьТиповПредпросмотра(Исходное, Целевое)
    Для Каждого ИмяТипа Из Поле(Исходное, "types") Цикл
        Если Поле(Целевое, "types").Найти(ИмяТипа) = Неопределено Тогда
            ОшибкаКонтракта("preview.schema.type", НСтр("ru='Тип поля источника отсутствует среди типов приёмника.'"));
        КонецЕсли;
    КонецЦикла;
    Типы = Поле(Исходное, "types");
    Если Типы.Найти("String") <> Неопределено Тогда
        ИсходныеКвалификаторы = Поле(Исходное, "string"); ЦелевыеКвалификаторы = Поле(Целевое, "string");
        Если Поле(ЦелевыеКвалификаторы, "length") > 0 И (Поле(ИсходныеКвалификаторы, "length") = 0 Или Поле(ИсходныеКвалификаторы, "length") > Поле(ЦелевыеКвалификаторы, "length")) Тогда
            ОшибкаКонтракта("preview.schema.string", НСтр("ru='Приёмник ограничивает длину строки сильнее источника.'"));
        КонецЕсли;
    КонецЕсли;
    Если Типы.Найти("Number") <> Неопределено Тогда
        ИсходныеКвалификаторы = Поле(Исходное, "number"); ЦелевыеКвалификаторы = Поле(Целевое, "number");
        Если Поле(ИсходныеКвалификаторы, "sign") = "any" И Поле(ЦелевыеКвалификаторы, "sign") = "nonnegative" Тогда
            ОшибкаКонтракта("preview.schema.number", НСтр("ru='Приёмник запрещает отрицательные числа, допустимые в источнике.'"));
        КонецЕсли;
        Если Поле(ЦелевыеКвалификаторы, "digits") > 0 И (Поле(ИсходныеКвалификаторы, "digits") = 0 Или Поле(ИсходныеКвалификаторы, "scale") > Поле(ЦелевыеКвалификаторы, "scale")
            Или Поле(ИсходныеКвалификаторы, "digits") - Поле(ИсходныеКвалификаторы, "scale") > Поле(ЦелевыеКвалификаторы, "digits") - Поле(ЦелевыеКвалификаторы, "scale")) Тогда
            ОшибкаКонтракта("preview.schema.number", НСтр("ru='Числовые квалификаторы приёмника уже квалификаторов источника.'"));
        КонецЕсли;
    КонецЕсли;
    Если Типы.Найти("Date") <> Неопределено И Поле(Поле(Целевое, "date"), "part") <> "dateTime"
        И Поле(Поле(Исходное, "date"), "part") <> Поле(Поле(Целевое, "date"), "part") Тогда
        ОшибкаКонтракта("preview.schema.date", НСтр("ru='Приёмник теряет часть календарного значения.'"));
    КонецЕсли;
КонецПроцедуры
Функция ПравилоПоИдентификатору(Правила, Идентификатор) Экспорт
    Для Каждого Правило Из Поле(Правила, "objects") Цикл Если Поле(Правило, "ruleId") = Идентификатор Тогда Возврат Правило; КонецЕсли; КонецЦикла;
    ОшибкаКонтракта("query.rule", НСтр("ru='Выберите существующее правило.'"));
КонецФункции
Функция НастроитьНаборЗапроса(ПравилаJSON, Идентификатор, НаборJSON, Колонки) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор); Набор = ЗначениеИзJSON(НаборJSON);
    СтарыеПоляКлючей = Новый Соответствие;
    Для Каждого Ключ Из Поле(Правило, "matchKeys") Цикл Для Каждого Имя Из Ключ Цикл СтарыеПоляКлючей.Вставить(Имя, Истина); КонецЦикла; КонецЦикла;
    Найдено = Ложь;
    Для Индекс = 0 По Поле(Правило, "datasets").Количество() - 1 Цикл
        Если Поле(Поле(Правило, "datasets")[Индекс], "name") = Поле(Набор, "name") Тогда Поле(Правило, "datasets")[Индекс] = Набор; Найдено = Истина; КонецЕсли;
    КонецЦикла;
    Если Не Найдено Тогда Поле(Правило, "datasets").Добавить(Набор); КонецЕсли;
    Если Поле(Набор, "role") = "header" Или Поле(Набор, "role") = "constant" Тогда
        Карта = Новый Соответствие;
        Для Каждого СтрокаКолонки Из Колонки Цикл
            Если ПустаяСтрока(СтрокаКолонки.ПолеИсточника) Тогда Продолжить; КонецЕсли;
            Если ПустаяСтрока(СтрокаКолонки.ПолеПриемника) Тогда ОшибкаКонтракта("query.columns", НСтр("ru='Укажите поле приёмника для выбранной колонки.'")); КонецЕсли;
            Карта.Вставить(СтрокаКолонки.Колонка, СтрокаКолонки.ПолеИсточника); ПолеПравила = Неопределено;
            Для Каждого Существующее Из Поле(Правило, "fields") Цикл Если Поле(Существующее, "source") = СтрокаКолонки.ПолеИсточника Тогда ПолеПравила = Существующее; КонецЕсли; КонецЦикла;
            Если ПолеПравила = Неопределено Тогда ПолеПравила = Новый Соответствие; Поле(Правило, "fields").Добавить(ПолеПравила); КонецЕсли;
            ПолеПравила.Вставить("source", СтрокаКолонки.ПолеИсточника); ПолеПравила.Вставить("target", СтрокаКолонки.ПолеПриемника);
            ПолеПравила.Вставить("export", СтрокаКолонки.Выгружать); ПолеПравила.Вставить("write", СтрокаКолонки.Записывать);
        КонецЦикла;
        Если Колонки.Количество() > 0 Тогда Набор.Вставить("columnMappings", Карта); КонецЕсли;
    ИначеЕсли Колонки.Количество() > 0 Тогда
        Карта = Новый Соответствие;
        Для Каждого СтрокаКолонки Из Колонки Цикл Если Не ПустаяСтрока(СтрокаКолонки.ПолеИсточника) Тогда Карта.Вставить(СтрокаКолонки.Колонка, СтрокаКолонки.ПолеИсточника); КонецЕсли; КонецЦикла;
        Набор.Вставить("columnMappings", Карта);
    КонецЕсли;
    ПодготовитьРедакциюПравил(Правила, ПравилаJSON); Возврат Правила;
КонецФункции
Функция ТаблицаКолонокЗапроса(Колонки, Правило, Набор, Авто = Ложь, Правила = Неопределено) Экспорт
    Таблица = ТаблицаТекстаПредпросмотра("Колонка,Тип,ПолеИсточника,ПолеПриемника");
    Для Каждого Имя Из СтрРазделить("Выгружать,Искать,Записывать", ",") Цикл Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Булево")); КонецЦикла;
    Карта = Поле(Набор, "columnMappings", Новый Соответствие);
    Для Каждого Колонка Из Колонки Цикл
        СтрокаДанных = Таблица.Добавить(); СтрокаДанных.Колонка = Поле(Колонка, "name"); СтрокаДанных.Тип = JSONИзЗначения(Поле(Колонка, "type"));
        ИмяПоля = Поле(Карта, СтрокаДанных.Колонка, ?(Авто, СтрокаДанных.Колонка, ""));
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Если Поле(ПолеПравила, "source") <> ИмяПоля Тогда Продолжить; КонецЕсли;
            Если Авто Тогда
                Если Правила = Неопределено Тогда ОшибкаКонтракта("query.columns", НСтр("ru='Не передана схема правил.'")); КонецЕсли;
                Если ЕстьПоле(Правила, "targetSchema") Тогда Схема = НайтиКонтрактЦелиЗапроса(Правила, Поле(Правило, "targetType"));
                Иначе Схема = ОписаниеОбъектаСхемыЦели(Поле(Правило, "targetType")); КонецЕсли;
                ПроверитьСовместимостьТиповПредпросмотра(Поле(Колонка, "type"), Поле(ОписаниеПоляСхемы(Схема, Поле(ПолеПравила, "target")), "type"));
            КонецЕсли;
            СтрокаДанных.ПолеИсточника = ИмяПоля; СтрокаДанных.ПолеПриемника = Поле(ПолеПравила, "target");
            СтрокаДанных.Выгружать = ?(Авто, Истина, Поле(ПолеПравила, "export")); СтрокаДанных.Искать = ПолеУчаствуетВКлючах(Правило, ИмяПоля); СтрокаДанных.Записывать = Поле(ПолеПравила, "write");
            Для Каждого Ключ Из Поле(Правило, "matchKeys") Цикл Если Ключ.Найти(ИмяПоля) <> Неопределено Тогда СтрокаДанных.Искать = Истина; КонецЕсли; КонецЦикла;
        КонецЦикла;
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция РавныЗначенияКонтракта(Первый, Второй)
    Если ЭтоОбъектJSON(Первый) И ЭтоОбъектJSON(Второй) Тогда
        Если Первый.Количество() <> Второй.Количество() Тогда
            Возврат Ложь;
        КонецЕсли;
        Для Каждого Пара Из Первый Цикл
            Если Не ЕстьПоле(Второй, Пара.Ключ) Тогда
                Возврат Ложь;
            КонецЕсли;
            Если Не РавныЗначенияКонтракта(Пара.Значение, Поле(Второй, Пара.Ключ)) Тогда
                Возврат Ложь;
            КонецЕсли;
        КонецЦикла;
        Возврат Истина;
    КонецЕсли;
    Если ТипЗнч(Первый) <> ТипЗнч(Второй) Тогда
        Возврат Ложь;
    КонецЕсли;
    Если ТипЗнч(Первый) = Тип("Массив") Тогда
        Если Первый.Количество() <> Второй.Количество() Тогда
            Возврат Ложь;
        КонецЕсли;
        Для Индекс = 0 По Первый.Количество() - 1 Цикл
            Если Не РавныЗначенияКонтракта(Первый[Индекс], Второй[Индекс]) Тогда
                Возврат Ложь;
            КонецЕсли;
        КонецЦикла;
        Возврат Истина;
    КонецЕсли;
    Возврат Первый = Второй;
КонецФункции
Процедура ПодготовитьРедакциюПравил(Правила, ИсходныйJSON) Экспорт
    Если ПустаяСтрока(ИсходныйJSON) Тогда
        Возврат;
    КонецЕсли;
    Исходные = ЗначениеИзJSON(ИсходныйJSON);
    // Номер неизменяемой редакции назначает только СохранитьПравилаПроекта.
    ПроверитьКонтракт("rules", Правила);
КонецПроцедуры
Функция КаноническийКлюч(Данные) Экспорт
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка Результат = КаноническийКлючСКонтекстом(Данные, Новый Соответствие);
    Исключение УчестьТехническийЗамер("canonicalization", Начало, Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("canonicalization", Начало);
    Возврат Результат;
КонецФункции
Функция КаноническийКлючСКонтекстом(Данные, Строки)
    // Учитываются все JSON-поля, включая снимки, правила и журналы.
    // Сортировка UTF-8 hex исключает влияние регистра/локали на порядок ключей.
    Если ЭтоОбъектJSON(Данные) Тогда
        Результат = "O"; Имена = Новый ТаблицаЗначений;
        Имена.Колонки.Добавить("Порядок", Новый ОписаниеТипов("Строка")); Имена.Колонки.Добавить("Имя", Новый ОписаниеТипов("Строка"));
        Для Каждого Пара Из Данные Цикл
            СтрокаИмени = Имена.Добавить(); СтрокаИмени.Имя = Пара.Ключ;
            Порядок = Строки.Получить("order:" + Пара.Ключ);
            Если Порядок = Неопределено Тогда
                Порядок = ПолучитьHexСтрокуИзДвоичныхДанных(ПолучитьДвоичныеДанныеИзСтроки(Пара.Ключ, КодировкаТекста.UTF8));
                Если Строки.Количество() < 4096 Тогда Строки.Вставить("order:" + Пара.Ключ, Порядок); КонецЕсли;
            КонецЕсли;
            СтрокаИмени.Порядок = Порядок;
        КонецЦикла;
        Имена.Сортировать("Порядок");
        Для Каждого СтрокаИмени Из Имена Цикл
            Имя = СтрокаИмени.Имя;
            Результат = Результат + КаноническийКлючСКонтекстом(Имя, Строки) + КаноническийКлючСКонтекстом(Поле(Данные, Имя), Строки);
        КонецЦикла;
        Возврат Результат + "E";
    ИначеЕсли ТипЗнч(Данные) = Тип("Массив") Тогда
        Результат = "A";
        Для Каждого Элемент Из Данные Цикл
            Результат = Результат + КаноническийКлючСКонтекстом(Элемент, Строки);
        КонецЦикла;
        Возврат Результат + "E";
    КонецЕсли;
    Если ТипЗнч(Данные) = Тип("Строка") Тогда
        Готовый = Строки.Получить("value:" + Данные);
        Если Готовый <> Неопределено Тогда Возврат Готовый; КонецЕсли;
    КонецЕсли;
    Текст = JSONИзЗначения(Данные);
    Если ТипЗнч(Данные) = Тип("Строка") И Строки.Количество() < 4096 Тогда
        Строки.Вставить("value:" + Данные, Формат(СтрДлина(Текст), "ЧГ=0") + ":" + Текст);
    КонецЕсли;
    Возврат Формат(СтрДлина(Текст), "ЧГ=0") + ":" + Текст;
КонецФункции
Процедура ДобавитьУникальныйКлюч(Ключи, Ключ, Путь)
    Если Ключи.Получить(Ключ) <> Неопределено Тогда
        ОшибкаКонтракта(Путь, НСтр("ru='Повторяющийся идентификатор или имя.'"));
    КонецЕсли;
    Ключи.Вставить(Ключ, Истина);
КонецПроцедуры
Процедура ПроверитьУникальныеИмена(Строки, ПолеИмени, Путь)
    Имена = Новый Соответствие;
    Для Каждого СтрокаДанных Из Строки Цикл
        ДобавитьУникальныйКлюч(Имена, НРег(Поле(СтрокаДанных, ПолеИмени)), Путь);
    КонецЦикла;
КонецПроцедуры
Процедура ПроверитьИдентичность(Идентичность)
    Значение = Новый Соответствие;
    Для Каждого Пара Из Идентичность Цикл
        Значение.Вставить(Пара.Ключ, Пара.Значение);
    КонецЦикла;
    Значение.Вставить("kind", "Ref");
    ПроверитьКонтракт("value", Значение);
КонецПроцедуры
Процедура ПроверитьПарыСубконто(Пары)
    Ключи = Новый Соответствие;
    Для Каждого Пара Из Пары Цикл
        Вид = Поле(Пара, "kind");
        Если Поле(Вид, "kind") <> "Ref" Или Лев(Поле(Вид, "type", ""), 23) <> "ПланВидовХарактеристик." Тогда
            ОшибкаКонтракта("data.subconto.kind", НСтр("ru='Вид субконто должен быть непустой ссылкой ПВХ.'"));
        КонецЕсли;
        ДобавитьУникальныйКлюч(Ключи, КаноническийКлюч(Вид), "data.subconto");
    КонецЦикла;
КонецПроцедуры
Процедура ПроверитьСемантикуКонтракта(Вид, Данные)
    Если Вид = "rules" Тогда
        ПроверитьУникальныеИмена(Поле(Данные, "objects"), "ruleId", "rules.objects");
        ПроверитьУникальныеИмена(Поле(Данные, "commonParameters"), "name", "rules.parameters");
        Для Каждого Правило Из Поле(Данные, "objects") Цикл
            ПроверитьРежимСтруктурыУчета(Правило);
            Если ЕстьПоле(Правило, "accountingFlagRoles") И СтрРазделить(Поле(Правило, "targetType"), ".")[0] <> "ПланСчетов" Тогда ОшибкаКонтракта("accounting.roles.kind", НСтр("ru='Роли признаков учёта задаются только в правиле сопоставления плана счетов.'")); КонецЕсли;
            ПроверитьУникальныеИмена(Поле(Правило, "fields"), "source", "rules.fields.source");
            ПроверитьУникальныеИмена(Поле(Правило, "fields"), "target", "rules.fields.target");
            ПроверитьУникальныеИмена(Поле(Правило, "datasets"), "name", "rules.datasets");
        КонецЦикла;
    ИначеЕсли Вид = "metadata" Тогда
        ПроверитьУникальныеИмена(Поле(Данные, "objects"), "name", "metadata.objects");
        Для Каждого Объект Из Поле(Данные, "objects") Цикл
            ПроверитьУникальныеИмена(Поле(Объект, "fields"), "name", "metadata.fields");
            ПроверитьУникальныеИмена(Поле(Объект, "tableParts"), "name", "metadata.tableParts");
        КонецЦикла;
    ИначеЕсли Вид = "references" Или Вид = "mappings" Тогда
        Если Вид = "mappings" Тогда ПроверитьКоллизииЦелейСоответствий(Данные); КонецЕсли;
        Ключи = Новый Соответствие;
        Для Каждого Запись Из Поле(Данные, "entries") Цикл
            Идентичность = Поле(Запись, ?(Вид = "references", "identity", "source"));
            ПроверитьИдентичность(Идентичность);
            ДобавитьУникальныйКлюч(Ключи, КлючСсылкиСопоставления(Идентичность), Вид);
            Если Вид = "mappings" Тогда
                ПроверитьИдентичность(Поле(Запись, "target"));
                Если ЕстьПоле(Запись, "accountingApproval") И (СтрРазделить(Поле(Поле(Запись, "source"), "type"), ".")[0] <> "ПланСчетов"
                    Или СтрРазделить(Поле(Поле(Запись, "target"), "type"), ".")[0] <> "ПланСчетов") Тогда ОшибкаКонтракта("accounting.approval.pair", НСтр("ru='Подтверждение структуры допустимо только для конкретной пары счетов.'")); КонецЕсли;
            КонецЕсли;
        КонецЦикла;
    ИначеЕсли Вид = "data" Тогда
        Для Каждого Объект Из Поле(Данные, "objects") Цикл
            ПроверитьИдентичность(Поле(Объект, "id"));
            Если Поле(Объект, "type") <> Поле(Поле(Объект, "id"), "type") Тогда
                ОшибкаКонтракта("data.identity", НСтр("ru='Тип объекта и идентичности различаются.'"));
            КонецЕсли;
            ПроверитьУникальныеИмена(Поле(Объект, "tableParts"), "name", "data.tableParts");
            Если ЕстьПоле(Объект, "subcontoKinds") Тогда
                Если Лев(Поле(Объект, "type"), 11) <> "ПланСчетов." Тогда
                    ОшибкаКонтракта("data.subcontoKinds", НСтр("ru='Структура видов субконто допустима только для плана счетов.'"));
                КонецЕсли;
                ПроверитьПарыСубконто(Поле(Объект, "subcontoKinds"));
            КонецЕсли;
        КонецЦикла;
        Для Каждого Набор Из Поле(Данные, "registerSets") Цикл
            ПроверитьИдентичность(Поле(Набор, "owner"));
            Если Лев(Поле(Поле(Набор, "owner"), "type"), 9) <> "Документ." Тогда
                ОшибкаКонтракта("data.owner", НСтр("ru='Владелец набора должен быть документом.'"));
            КонецЕсли;
            Если Не СтрПодобнаПоРегулярномуВыражению(Поле(Набор, "type"), "^Регистр(Сведений|Накопления|Бухгалтерии)\.[^.]+$") Тогда
                ОшибкаКонтракта("data.register", НСтр("ru='Неподдерживаемый вид регистра.'"));
            КонецЕсли;
            Для Каждого СтрокаДанных Из Поле(Набор, "rows") Цикл
                Если ЕстьПоле(СтрокаДанных, "analytics") Тогда
                    Если Лев(Поле(Набор, "type"), 19) <> "РегистрБухгалтерии." Тогда
                        ОшибкаКонтракта("data.analytics", НСтр("ru='Бухгалтерская аналитика допустима только для регистра бухгалтерии.'"));
                    КонецЕсли;
                    Аналитика = Поле(СтрокаДанных, "analytics");
                    Для Каждого Пара Из Аналитика Цикл
                        Если Пара.Ключ <> "mode" Тогда
                            ПроверитьПарыСубконто(Пара.Значение);
                        КонецЕсли;
                    КонецЦикла;
                КонецЕсли;
            КонецЦикла;
        КонецЦикла;
    КонецЕсли;
КонецПроцедуры
Функция ТочноРавныПереносимыеЗначения(Первое, Второе)
    // Сравнение UTF-8 исключает влияние регистра/пробелов строковой коллации СУБД.
    Возврат ПолучитьHexСтрокуИзДвоичныхДанных(ПолучитьДвоичныеДанныеИзСтроки(КаноническийКлюч(Первое)))
        = ПолучитьHexСтрокуИзДвоичныхДанных(ПолучитьДвоичныеДанныеИзСтроки(КаноническийКлюч(Второе)));
КонецФункции
Функция КлючСсылкиСопоставления(Идентичность) Экспорт
    Ключ = Новый Структура("type,uuid", Поле(Идентичность, "type"), Поле(Идентичность, "uuid"));
    Если ЕстьПоле(Идентичность, "destinationType") Тогда Ключ.Вставить("destinationType", Поле(Идентичность, "destinationType")); КонецЕсли;
    Возврат КаноническийКлюч(Ключ);
КонецФункции
Функция РазрешитьЗначениеПредпросмотра(Узел, Разрешенные)
    Вид = Поле(Узел, "kind");
    Если Вид = "Ref" Тогда
        Ключ = КлючСсылкиСопоставления(Узел);
        Если Не ЕстьПоле(Разрешенные, Ключ) Тогда
            Возврат Новый Структура("resolved,value", Ложь, Неопределено);
        КонецЕсли;
        Возврат Новый Структура("resolved,value", Истина, Разрешенные.Получить(Ключ));
    ИначеЕсли Вид = "EmptyRef" Или Вид = "Enum" Тогда
        Части = СтрРазделить(Поле(Узел, "type"), ".");
        Если Части[0] = "Справочник" Тогда
            Описание = НайтиСправочникВыгрузки(Поле(Узел, "type"));
            Возврат Новый Структура("resolved,value", Истина, Справочники[Описание.Имя].ПустаяСсылка());
        ИначеЕсли Части[0] = "Перечисление" Тогда
            Описание = Метаданные.Перечисления.Найти(Части[1]);
            Если Описание = Неопределено Тогда
                ОшибкаКонтракта("match.enum", НСтр("ru='Перечисление отсутствует в приёмнике.'"));
            КонецЕсли;
            Если Вид = "EmptyRef" Тогда
                Возврат Новый Структура("resolved,value", Истина, Перечисления[Описание.Имя].ПустаяСсылка());
            КонецЕсли;
            Если Описание.ЗначенияПеречисления.Найти(Поле(Узел, "name")) = Неопределено Тогда
                ОшибкаКонтракта("match.enum", НСтр("ru='Значение перечисления отсутствует в приёмнике.'"));
            КонецЕсли;
            Возврат Новый Структура("resolved,value", Истина, Перечисления[Описание.Имя][Поле(Узел, "name")]);
        КонецЕсли;
        ОшибкаКонтракта("match.ref", НСтр("ru='Для этого ссылочного вида ещё не подключён адаптер предпросмотра.'"));
    ИначеЕсли Вид = "Type" Или Вид = "TypeDescription" Тогда
        ОшибкаКонтракта("match.type", НСтр("ru='Разрешение Тип и ОписаниеТипов в целевой конфигурации ещё не подключено к предпросмотру.'"));
    КонецЕсли;
    Возврат Новый Структура("resolved,value", Истина, ВосстановитьПростоеЗначение(Узел));
КонецФункции
Процедура ПроверитьЗначениеПоляЦели(ПолеМетаданных, Значение)
    Если Не ПолеМетаданных.Тип.СодержитТип(ТипЗнч(Значение)) Тогда
        ОшибкаКонтракта("match.value", НСтр("ru='Тип значения несовместим с полем приёмника.'"));
    КонецЕсли;
    Приведенное = ПолеМетаданных.Тип.ПривестиЗначение(Значение);
    Если Не ТочноРавныПереносимыеЗначения(НормализоватьЗначение(Значение), НормализоватьЗначение(Приведенное)) Тогда
        ОшибкаКонтракта("match.value", НСтр("ru='Целевые квалификаторы потребовали бы потери данных.'"));
    КонецЕсли;
КонецПроцедуры
Функция ПолеЦелиПравила(Правило, ИмяИсточника)
    Для Каждого Описание Из Поле(Правило, "fields") Цикл
        Если Поле(Описание, "source") = ИмяИсточника Тогда
            Возврат Поле(Описание, "target");
        КонецЕсли;
    КонецЦикла;
    ОшибкаКонтракта("match.key", НСтр("ru='Поле ключа не описано в правиле полей.'"));
КонецФункции
Функция МетаданныеПоляЦели(Описание, Имя)
    ПолеМетаданных = НайтиСтандартноеПолеВыгрузки(Описание, Имя);
    Если ПолеМетаданных = Неопределено Тогда
        ПолеМетаданных = Описание.Реквизиты.Найти(Имя);
    КонецЕсли;
    Если ПолеМетаданных = Неопределено Тогда ПолеМетаданных = НайтиОбщееПолеВыгрузки(Описание, Имя); КонецЕсли;
    Если ПолеМетаданных = Неопределено Тогда
        ОшибкаКонтракта("match.schema", НСтр("ru='Поле отсутствует в приёмнике. Нужно явное соответствие или исключение поля.'"));
    КонецЕсли;
    Возврат ПолеМетаданных;
КонецФункции
Функция КандидатыПоТочномуКлючу(Описание, Имена, Значения)
    Запрос = Новый Запрос;
    Условия = Новый Массив;
    Для Индекс = 0 По Имена.Количество() - 1 Цикл
        ПолеМетаданных = МетаданныеПоляЦели(Описание, Имена[Индекс]);
        ПроверитьЗначениеПоляЦели(ПолеМетаданных, Значения[Индекс]);
        Параметр = "Ключ" + Формат(Индекс, "ЧГ=0");
        Условия.Добавить("Данные." + ПолеМетаданных.Имя + " = &" + Параметр);
        Запрос.УстановитьПараметр(Параметр, Значения[Индекс]);
    КонецЦикла;
    Запрос.Текст = "ВЫБРАТЬ Данные.Ссылка ИЗ " + Описание.ПолноеИмя() + " КАК Данные ГДЕ " + СтрСоединить(Условия, " И ");
    Выборка = Запрос.Выполнить().Выбрать();
    Результат = Новый Массив;
    Пока Выборка.Следующий() Цикл
        Данные = Выборка.Ссылка.ПолучитьОбъект();
        Если Данные = Неопределено Тогда
            ОшибкаКонтракта("match.changed", НСтр("ru='Кандидат исчез во время анализа. Повторите поиск.'"));
        КонецЕсли;
        Совпадает = Истина;
        Для Индекс = 0 По Имена.Количество() - 1 Цикл
            Если Не ТочноРавныПереносимыеЗначения(НормализоватьЗначение(Данные[Имена[Индекс]]), НормализоватьЗначение(Значения[Индекс])) Тогда
                Совпадает = Ложь;
                Прервать;
            КонецЕсли;
        КонецЦикла;
        Если Совпадает Тогда
            Результат.Добавить(Выборка.Ссылка);
            Если Результат.Количество() = 2 Тогда
                Прервать; // Для неоднозначности достаточно двух точно проверенных кандидатов.
            КонецЕсли;
        КонецЕсли;
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция РазрешенныеСсылкиСопоставления(Строки)
    Результат = Новый Соответствие;
    Для Каждого СтрокаДанных Из Строки Цикл
        Если СтрокаДанных.status = "matched" Тогда
            Результат.Вставить(КлючСсылкиСопоставления(СтрокаДанных.identity), СтрокаДанных.target);
        КонецЕсли;
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ОбщиеПоляВыгрузки(Описание)
    Результат = Новый Массив;
    Для Каждого Общий Из Метаданные.ОбщиеРеквизиты Цикл
        Состав = Общий.Состав.Найти(Описание);
        Если Состав = Неопределено Тогда
            Продолжить;
        КонецЕсли;
        Явно = Состав.Использование = Метаданные.СвойстваОбъектов.ИспользованиеОбщегоРеквизита.Использовать;
        Авто = Состав.Использование = Метаданные.СвойстваОбъектов.ИспользованиеОбщегоРеквизита.Авто
            И Общий.АвтоИспользование = Метаданные.СвойстваОбъектов.АвтоИспользованиеОбщегоРеквизита.Использовать;
        Если Явно Или Авто Тогда
            Результат.Добавить(Общий);
        КонецЕсли;
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция НайтиОбщееПолеВыгрузки(Описание, Имя)
    Для Каждого Общий Из ОбщиеПоляВыгрузки(Описание) Цикл
        Если Общий.Имя = Имя Тогда
            Возврат Общий;
        КонецЕсли;
    КонецЦикла;
    Возврат Неопределено;
КонецФункции
Функция ОписаниеСсылочногоТипаВыгрузки(Имя)
    Части = СтрРазделить(Имя, ".");
    Если Части.Количество() <> 2 Тогда ОшибкаКонтракта("export.type", НСтр("ru='Нужно полное имя ссылочного объекта метаданных.'")); КонецЕсли;
    Вид = Части[0];
    Если СтрРазделить("Справочник,Документ,ПланВидовХарактеристик,ПланСчетов,ПланВидовРасчета", ",").Найти(Вид) = Неопределено Тогда
        ОшибкаКонтракта("export.type", НСтр("ru='Неподдерживаемый вид ссылочной зависимости.'"));
    КонецЕсли;
    Описание = Метаданные.НайтиПоПолномуИмени(Имя);
    Если Описание = Неопределено Тогда
        ОшибкаКонтракта("export.type", НСтр("ru='Исходный тип отсутствует в метаданных.'"));
    КонецЕсли;
    Возврат Описание;
КонецФункции
Функция ПолеАвтовыгрузки(Описание, Имя)
    Для Каждого Стандартное Из Описание.СтандартныеРеквизиты Цикл
        Если Стандартное.Имя = Имя Тогда
            Возврат Новый Структура("metadata,standard", Стандартное, Истина);
        КонецЕсли;
    КонецЦикла;
    Обычное = Описание.Реквизиты.Найти(Имя);
    Если Обычное = Неопределено Тогда
        Обычное = НайтиОбщееПолеВыгрузки(Описание, Имя);
    КонецЕсли;
    Если Обычное = Неопределено Тогда
        ОшибкаКонтракта("export.field." + Имя, НСтр("ru='Поле не найдено в исходном типе.'"));
    КонецЕсли;
    Возврат Новый Структура("metadata,standard", Обычное, Ложь);
КонецФункции
Функция СхемаСсылочногоТипа(Описание, Поля)
    Вид = СтрРазделить(Описание.ПолноеИмя(), ".")[0];
    Если Вид = "Справочник" Тогда
        Возврат ОписаниеСправочникаВыгрузки(Описание, Поля);
    КонецЕсли;
    Виды = Новый Соответствие;
    Виды.Вставить("Документ", "Document");
    Виды.Вставить("ПланВидовХарактеристик", "CharacteristicPlan");
    Виды.Вставить("ПланСчетов", "AccountPlan"); Виды.Вставить("ПланВидовРасчета", "CalculationPlan");
    Объект = Новый Структура("kind,name,fields,tableParts,ownerTypes,hierarchy,predefined,recorders,keyFields,specialProperties,contractOrigin",
        Виды.Получить(Вид), Описание.ПолноеИмя(), Новый Массив, Новый Массив, Новый Массив, "none", Новый Массив, Новый Массив,
        Новый Массив, Новый Соответствие, "actualSource");
    Для Каждого ПолеДанных Из Поля Цикл
        Объект.fields.Добавить(ОписаниеПоляВыгрузки(ПолеДанных.metadata, ПолеДанных.standard));
    КонецЦикла;
    Если Вид = "Документ" Тогда
        Объект.specialProperties.Вставить("postingAllowed", НормализоватьЗначение(Описание.Проведение = Метаданные.СвойстваОбъектов.Проведение.Разрешить));
    ИначеЕсли Вид = "ПланВидовХарактеристик" Тогда
        Объект.hierarchy = ?(Описание.Иерархический, "groups", "none");
        Объект.specialProperties.Вставить("valueType", НормализоватьЗначение(Описание.Тип));
    ИначеЕсли Вид = "ПланСчетов" Тогда
        Объект.hierarchy = "items";
        Объект.specialProperties.Вставить("accountingFlagUses", НормализоватьЗначение(JSONИзЗначения(ИспользованиеПризнаковУчетаОбмена(Описание))));
        Если Описание.ВидыСубконто <> Неопределено Тогда
            Объект.specialProperties.Вставить("subcontoPlan", Новый Структура("kind,name", "Type", Описание.ВидыСубконто.ПолноеИмя()));
        КонецЕсли;
    КонецЕсли;
    // Схема зависимого типа описывает поля поиска. Адаптеры записи относятся к этапам 6/8/9.
    Возврат Объект;
КонецФункции
Процедура ДополнитьСхемуАвтовыгрузки(Схема, Описание, Поля)
    Новое = СхемаСсылочногоТипа(Описание, Поля);
    Для Каждого ПолеДанных Из Поля Цикл
        Для Каждого ЗначениеТипа Из ПолеДанных.metadata.Тип.Типы() Цикл
            МетаданныеТипа = Метаданные.НайтиПоТипу(ЗначениеТипа);
            Если МетаданныеТипа <> Неопределено И Лев(МетаданныеТипа.ПолноеИмя(), 13) = "Перечисление." Тогда
                Пустое = Перечисления[МетаданныеТипа.Имя].ПустаяСсылка();
                УчестьЗависимостьВыгрузки(Пустое, НормализоватьЗначение(Пустое), Новый Соответствие, Схема);
            КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Для Каждого Существующее Из Схема.objects Цикл
        Если Поле(Существующее, "name") <> Поле(Новое, "name") Тогда
            Продолжить;
        КонецЕсли;
        Для Каждого ПолеДанных Из Поле(Новое, "fields") Цикл
            Найдено = Ложь;
            Для Каждого Старое Из Поле(Существующее, "fields") Цикл
                Если Поле(Старое, "name") = Поле(ПолеДанных, "name") Тогда
                    Найдено = Истина;
                КонецЕсли;
            КонецЦикла;
            Если Не Найдено Тогда
                Поле(Существующее, "fields").Добавить(ПолеДанных);
            КонецЕсли;
        КонецЦикла;
        Возврат;
    КонецЦикла;
    Схема.objects.Добавить(Новое);
КонецПроцедуры
Функция ПоляТипаАвтовыгрузки(Описание)
    Если Лев(Описание.ПолноеИмя(), 11) = "Справочник." Тогда Возврат ПоляСправочникаВыгрузки(Описание.ПолноеИмя()); КонецЕсли;
    Таблица = Новый ТаблицаЗначений;
    Для Каждого Имя Из СтрРазделить("Имя,Представление,Тип", ",") Цикл Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Строка")); КонецЦикла;
    Для Каждого Имя Из СтрРазделить("Стандартное,Выгружать,Искать,Записывать", ",") Цикл Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Булево")); КонецЦикла;
    Для Каждого ПолеМетаданных Из Описание.СтандартныеРеквизиты Цикл
        Если ПрименимоСтандартноеПолеВыгрузки(Описание, ПолеМетаданных.Имя) Тогда ДобавитьПолеВыбораВыгрузки(Таблица, ПолеМетаданных, Истина); КонецЕсли;
    КонецЦикла;
    Для Каждого ПолеМетаданных Из Описание.Реквизиты Цикл ДобавитьПолеВыбораВыгрузки(Таблица, ПолеМетаданных, Ложь); КонецЦикла;
    Для Каждого Общий Из ОбщиеПоляВыгрузки(Описание) Цикл ДобавитьПолеВыбораВыгрузки(Таблица, Общий, Ложь); КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ОписаниеОбъектаСхемыЦели(Имя)
    НачалоЗамера = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка Результат = ОписаниеОбъектаСхемыЦелиБезЗамера(Имя);
    Исключение
        УчестьТехническийЗамер("sourceMetadata", НачалоЗамера);
        ОшибкаКонтракта("metadata.actual", СтрШаблон(НСтр("ru='Получение фактического контракта: объект %1, вид %2. %3'"), Имя, СтрРазделить(Имя, ".")[0], ОписаниеОшибки()));
    КонецПопытки;
    УчестьТехническийЗамер("sourceMetadata", НачалоЗамера);
    Возврат Результат;
КонецФункции
Функция ОписаниеОбъектаСхемыЦелиБезЗамера(Имя)
    Если ЭтоИмяКонстанты(Имя) Тогда Возврат СхемаКонстантыОбмена(Имя); КонецЕсли;
    Описание = Метаданные.НайтиПоПолномуИмени(Имя);
    Если Описание = Неопределено Тогда ОшибкаКонтракта("query.schema", НСтр("ru='Объект схемы отсутствует в текущей конфигурации.'")); КонецЕсли;
    Вид = СтрРазделить(Имя, ".")[0];
    Если Вид = "РегистрБухгалтерии" Тогда Возврат ОписаниеРегистраБухгалтерииОбмена(Описание); КонецЕсли;
    Если Вид = "Перечисление" Тогда Возврат КонтрактПеречисленияОбмена(Описание); КонецЕсли;
    Если СтрРазделить("Справочник,Документ,ПланВидовХарактеристик,ПланСчетов,ПланВидовРасчета", ",").Найти(Вид) <> Неопределено Тогда
        Поля = Новый Массив;
        Для Каждого ПолеВыбора Из ПоляТипаАвтовыгрузки(Описание) Цикл Поля.Добавить(ПолеАвтовыгрузки(Описание, ПолеВыбора.Имя)); КонецЦикла;
        Схема = СхемаСсылочногоТипа(Описание, Поля);
        Для Каждого ТабличнаяЧасть Из Описание.ТабличныеЧасти Цикл
            ПоляЧасти = Новый Массив;
            Для Каждого Реквизит Из ТабличнаяЧасть.Реквизиты Цикл ПоляЧасти.Добавить(ОписаниеПоляВыгрузки(Реквизит, Ложь)); КонецЦикла;
            Схема.tableParts.Добавить(Новый Структура("name,fields", ТабличнаяЧасть.Имя, ПоляЧасти));
        КонецЦикла;
        Возврат Схема;
    КонецЕсли;
    Виды = Новый Соответствие; Виды.Вставить("РегистрСведений", "InformationRegister"); Виды.Вставить("РегистрНакопления", "AccumulationRegister"); Виды.Вставить("РегистрБухгалтерии", "AccountingRegister");
    Если Не ЕстьПоле(Виды, Вид) Тогда ОшибкаКонтракта("query.schema", НСтр("ru='Вид объекта не поддерживается схемой наборов.'")); КонецЕсли;
    Схема = Новый Структура("kind,name,fields,tableParts,ownerTypes,hierarchy,predefined,recorders,keyFields,specialProperties,contractOrigin",
        Поле(Виды, Вид), Имя, Новый Массив, Новый Массив, Новый Массив, "none", Новый Массив, Новый Массив, Новый Массив, Новый Соответствие, "actualSource");
    Независимый = Вид = "РегистрСведений" И Описание.РежимЗаписи = Метаданные.СвойстваОбъектов.РежимЗаписиРегистра.Независимый;
    Если Вид = "РегистрНакопления" Тогда Схема.specialProperties.Вставить("numericResources", НормализоватьЗначение(ЧисловыеРесурсыНакопленияNext(Описание))); КонецЕсли;
    Непериодический = Вид = "РегистрСведений" И Описание.ПериодичностьРегистраСведений = Метаданные.СвойстваОбъектов.ПериодичностьРегистраСведений.Непериодический;
    Для Каждого ПолеМетаданных Из Описание.СтандартныеРеквизиты Цикл
        Если Независимый И СтрРазделить("Регистратор,НомерСтроки,Активность", ",").Найти(ПолеМетаданных.Имя) <> Неопределено Тогда Продолжить; КонецЕсли;
        Если Непериодический И ПолеМетаданных.Имя = "Период" Тогда Продолжить; КонецЕсли;
        Схема.fields.Добавить(ОписаниеПоляВыгрузки(ПолеМетаданных, Истина));
    КонецЦикла;
    Для Каждого ПолеМетаданных Из Описание.Измерения Цикл Схема.fields.Добавить(ОписаниеПоляВыгрузки(ПолеМетаданных, Ложь)); Схема.keyFields.Добавить(ПолеМетаданных.Имя); КонецЦикла;
    Для Каждого ПолеМетаданных Из Описание.Ресурсы Цикл Схема.fields.Добавить(ОписаниеПоляВыгрузки(ПолеМетаданных, Ложь)); КонецЦикла;
    Для Каждого ПолеМетаданных Из Описание.Реквизиты Цикл Схема.fields.Добавить(ОписаниеПоляВыгрузки(ПолеМетаданных, Ложь)); КонецЦикла;
    Если Не Независимый Тогда
        Для Каждого ТипРегистратора Из Описание.СтандартныеРеквизиты.Регистратор.Тип.Типы() Цикл Схема.recorders.Добавить(ОписаниеТипаВКонтракте(ТипРегистратора)); КонецЦикла;
    КонецЕсли;
    Если Вид = "РегистрСведений" Тогда Схема.Вставить("periodicity", Строка(Описание.ПериодичностьРегистраСведений)); КонецЕсли;
    Если Вид = "РегистрСведений" И Описание.ПериодичностьРегистраСведений <> Метаданные.СвойстваОбъектов.ПериодичностьРегистраСведений.Непериодический Тогда Схема.keyFields.Добавить("Период"); КонецЕсли;
    Если Схема.recorders.Количество() > 0 Тогда Схема.keyFields.Добавить("Регистратор"); Схема.keyFields.Добавить("НомерСтроки"); КонецЕсли;
    Возврат Схема;
КонецФункции
Функция НайтиКонтрактЦелиЗапроса(Правила, Имя)
    Схема = Поле(Правила, "targetSchema");
    Если Схема = Неопределено Тогда ОшибкаКонтракта("query.schema", НСтр("ru='Импортируйте схему приёмника или явно опишите целевой контракт.'")); КонецЕсли;
    // Только внутренний неизменяемый снимок текущей операции выгрузки.
    // Вне неё (редактор, загрузка, новое задание) остаётся полная проверка.
    Контекст = АктивныеЗамерыПодготовки;
    Владелец = Поле(Контекст, "rules") = Правила;
    Если Владелец И Поле(Контекст, "targetContractSnapshot054") = Схема Тогда
        Найденный = Контекст.targetContracts054.Получить(Имя);
        Если Найденный <> Неопределено Тогда Возврат Найденный; КонецЕсли;
    КонецЕсли;
    ПроверитьКонтракт("metadata", Схема);
    Если Поле(Схема, "participantId") <> Поле(Правила, "targetParticipantId") Тогда ОшибкаКонтракта("query.schema", НСтр("ru='Схема принадлежит другому приёмнику.'")); КонецЕсли;
    Если Владелец Тогда
        Индекс054 = Новый Соответствие;
        Для Каждого Описание054 Из Поле(Схема, "objects") Цикл Индекс054.Вставить(Поле(Описание054, "name"), Описание054); КонецЦикла;
        Контекст.Вставить("targetContracts054", Индекс054); Контекст.Вставить("targetContractSnapshot054", Схема);
    КонецЕсли;
    Для Каждого Объект Из Поле(Схема, "objects") Цикл Если Поле(Объект, "name") = Имя Тогда Возврат Объект; КонецЕсли; КонецЦикла;
    ОшибкаКонтракта("query.schema", НСтр("ru='Целевой объект отсутствует в импортированной схеме.'"));
КонецФункции
Функция СхемаВиртуальногоПравила(Правило, Правила)
    Схема = ЗначениеИзJSON(JSONИзЗначения(НайтиКонтрактЦелиЗапроса(Правила, Поле(Правило, "targetType"))));
    Схема.Вставить("name", Поле(Правило, "sourceType")); Схема.Вставить("contractOrigin", "importedTarget"); Поля = Новый Массив;
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        ОписаниеПоля = ЗначениеИзJSON(JSONИзЗначения(ОписаниеПоляСхемы(Схема, Поле(ПолеПравила, "target"))));
        ОписаниеПоля.Вставить("name", Поле(ПолеПравила, "source")); Поля.Добавить(ОписаниеПоля);
        Набор = QueryШапкаПравила(Правило);
        Если Набор <> Неопределено Тогда
            ИмяКолонки = Поле(ПолеПравила, "source");
            Для Каждого Пара Из Поле(Набор, "columnMappings", Новый Соответствие) Цикл Если Пара.Значение = ИмяКолонки Тогда ИмяКолонки = Пара.Ключ; Прервать; КонецЕсли; КонецЦикла;
            Для Каждого Колонка Из Поле(Поле(Набор, "resultDescription"), "columns", Новый Массив) Цикл
                Если Поле(Колонка, "name") = ИмяКолонки Тогда ОписаниеПоля.Вставить("type", ОписаниеКолонкиДляЦелевогоПоля(Поле(Колонка, "type"), Поле(ОписаниеПоля, "type"))); КонецЕсли;
            КонецЦикла;
            Связь = Поле(Поле(Набор, "referenceMappings", Новый Соответствие), Поле(ПолеПравила, "source"));
            Если Связь <> Неопределено Тогда
                ТипСвязи = КодироватьОписаниеТипов(Новый ОписаниеТипов("УникальныйИдентификатор"));
                ТипСвязи.Вставить("types", МассивИзОдногоЗначения(Поле(ПравилоПоИдентификатору(Правила, Поле(Связь, "ruleId")), "sourceType"))); ОписаниеПоля.Вставить("type", ТипСвязи);
            КонецЕсли;
        КонецЕсли;
    КонецЦикла;
    Схема.Вставить("fields", Поля); Возврат Схема;
КонецФункции
Функция СоздатьВиртуальноеПравило(ПравилаJSON, ИмяЦели) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); ПроверитьКонтракт("rules", Правила);
    Схема = НайтиКонтрактЦелиЗапроса(Правила, ИмяЦели);
    Если СтрРазделить("Catalog,Document,CharacteristicPlan,AccountPlan", ",").Найти(Поле(Схема, "kind")) = Неопределено Тогда ОшибкаКонтракта("query.virtual.kind", НСтр("ru='Виртуальная шапка требует ссылочный тип. Регистры и константы не получают искусственный UUID.'")); КонецЕсли;
    Правило = Новый Структура("ruleId,sourceType,targetType,identity,selection,writeMode,preserveSourceUuid,fields,matchKeys,datasets",
        НРег(Строка(Новый УникальныйИдентификатор)), ИмяЦели, ИмяЦели, Новый Структура("kind", "virtual"), "explicit", "matchOnly", Ложь, Новый Массив, Новый Массив, Новый Массив);
    Для Каждого ПолеСхемы Из Поле(Схема, "fields") Цикл
        Если Поле(ПолеСхемы, "readOnly") Тогда Продолжить; КонецЕсли;
        Имя = Поле(ПолеСхемы, "name"); Правило.fields.Добавить(Новый Структура("source,target,export,search,write", Имя, Имя, Ложь, Ложь, Ложь));
    КонецЦикла;
    Правило.datasets.Добавить(Новый Структура("role,name,provider,completeness,queryText,columnMappings,parameterBindings",
        "header", "header", "query", "complete", "", Новый Соответствие, Новый Соответствие));
    Если Лев(ИмяЦели, 9) = "Документ." Тогда Правило.Вставить("useExchangeLoading", Истина); КонецЕсли;
    Поле(Правила, "objects").Добавить(Правило); ПроверитьКонтракт("rules", Правила); Возврат Правила;
КонецФункции
Функция СкомпилироватьПланСостава(Задание, Параметры)
    План = Новый Структура("parameters,rules,byType,roots,rootIndex,headers,identities,front,frontIndex,references,newReferences,checked,writeIndex,snapshotEnd,blocks,stage",
        Параметры, Новый Соответствие, Новый Соответствие, Новый Массив, 0,
        Новый Соответствие, Новый Соответствие, Новый Массив, 0, Новый Соответствие, Новый Массив, Новый Массив, 0, 0, Новый Массив, "roots");
    Для Каждого Правило Из Поле(Задание.rules, "objects") Цикл
        ИмяТипа = Поле(Правило, "sourceType");
        Идентификатор = Поле(Правило, "ruleId");
        ПланПравила = Новый Структура("rule,header,children,loadedAuto,explicit,recordKeys",
            Правило, Неопределено, Новый Массив, Новый Соответствие, Поле(Правило, "selection") = "explicit", Новый Массив);
        План.rules.Вставить(Идентификатор, ПланПравила);
        ПланыТипа = План.byType.Получить(ИмяТипа);
        Если ПланыТипа = Неопределено Тогда
            ПланыТипа = Новый Массив;
            План.byType.Вставить(ИмяТипа, ПланыТипа);
        КонецЕсли;
        ПланыТипа.Добавить(ПланПравила);
        Для Каждого Набор Из Поле(Правило, "datasets") Цикл
            Если Поле(Набор, "completeness") = "absent" Тогда Продолжить; КонецЕсли;
            Роль = Поле(Набор, "role");
            Если Роль = "constant" И Не Поле(Поле(Правило, "fields")[0], "export") Тогда Продолжить; КонецЕсли;
            Задача = Новый Структура("ruleId,dataset,role,auto,fields,after,loaded,owners",
                Идентификатор, Набор, Роль, Поле(Набор, "provider") = "auto",
                СкомпилироватьПоляСостава(Задание, Правило, Набор), Неопределено, Ложь, Новый Соответствие);
            Если Роль = "header" Тогда
                ПланПравила.header = Задача;
                Если Задача.auto Тогда
                    ИменаПолей = Новый Массив;
                    Для Каждого ПолеПлана Из Задача.fields Цикл ИменаПолей.Добавить(ПолеПлана.name); КонецЦикла;
                    Задача.Вставить("projection", ИменаПолей);
                КонецЕсли;
                Если ПланПравила.explicit Тогда План.roots.Добавить(Задача); КонецЕсли;
            ИначеЕсли Роль = "constant" Или Роль = "independentRegister" Тогда
                Если Роль = "independentRegister" Тогда
                    ПланПравила.recordKeys = КлючПланаНезависимогоРегистра(Задание, Правило, Набор);
                КонецЕсли;
                План.roots.Добавить(Задача);
            Иначе
                ПланПравила.children.Добавить(Задача);
            КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Возврат План;
КонецФункции
Функция КлючПланаНезависимогоРегистра(Задание, Правило, Набор)
    Ключ = Новый Массив;
    Для Каждого Описание Из Задание.schema.objects Цикл
        Если Поле(Описание, "name") = Поле(Правило, "sourceType") Тогда
            Ключ = Поле(Описание, "keyFields", Новый Массив);
            Прервать;
        КонецЕсли;
    КонецЦикла;
    Колонки = Новый Массив;
    Карта = Поле(Набор, "columnMappings", Новый Соответствие);
    Для Каждого Имя Из Поле(Набор, "identityColumns", Новый Массив) Цикл Колонки.Добавить(Поле(Карта, Имя, Имя)); КонецЦикла;
    Если Ключ.Количество() = 0 Или Колонки.Количество() <> Ключ.Количество() Тогда
        ОшибкаКонтракта("query.register.key", НСтр("ru='Нужен полный платформенный ключ независимого регистра.'"));
    КонецЕсли;
    Для Каждого Имя Из Ключ Цикл
        Если Колонки.Найти(Имя) = Неопределено Тогда
            ОшибкаКонтракта("query.register.key", НСтр("ru='Пропущено поле полного ключа независимого регистра.'"));
        КонецЕсли;
    КонецЦикла;
    Возврат Ключ;
КонецФункции
Функция КлючКандидатаСостава(Правило, UUID)
    Возврат Правило + ":" + UUID;
КонецФункции
Процедура ВключитьВСостав(Задание, Шапка)
    Ключ = КлючСсылкиСопоставления(Шапка.identity);
    Владелец = Задание.snapshotPlan.identities.Получить(Ключ);
    Если Владелец <> Неопределено И Владелец <> Шапка.ruleId Тогда
        ОшибкаКонтракта("export.identity.collision", НСтр("ru='Один объект одного назначения получен несколькими правилами.'"));
    КонецЕсли;
    Если Владелец <> Неопределено Тогда Возврат; КонецЕсли;
    Задание.snapshotPlan.identities.Вставить(Ключ, Шапка.ruleId);
    Задание.visited.Вставить(Ключ, Шапка.identity);
    Задание.snapshotPlan.front.Добавить(Шапка);
КонецПроцедуры
Процедура ПродолжитьПодготовкуСнимка(Задание)
    План = Задание.snapshotPlan;
    ПроверитьОстановкуСостава(Задание);
    Если План.stage = "roots" Тогда
        Если План.rootIndex < План.roots.Количество() Тогда
            Задача = План.roots[План.rootIndex];
            Если ПрочитатьКореньСостава(Задание, План.rules.Получить(Задача.ruleId), Задача) Тогда
                План.rootIndex = План.rootIndex + 1;
            КонецЕсли;
            Возврат;
        КонецЕсли;
        План.stage = "front";
    КонецЕсли;
    Если План.stage = "front" Тогда
        Если План.frontIndex < План.front.Количество() Тогда
            ОбработатьПорциюШапокСостава(Задание);
            Возврат;
        КонецЕсли;
        План.front = Новый Массив;
        План.frontIndex = 0;
        Если План.newReferences.Количество() > 0 Тогда
            РазрешитьСсылкиФронта(Задание);
            Возврат;
        КонецЕсли;
        План.stage = "xml";
    КонецЕсли;
    Если План.writeIndex < План.checked.Количество() Тогда
        ЗаписатьПорциюСоставаXML(Задание, План.checked[План.writeIndex]);
        План.writeIndex = План.writeIndex + 1;
    Иначе
        СохранитьЧастьАвтовыгрузки(Задание);
        ПроверитьКонтракт("metadata", Задание.schema);
        Путь = Задание.directory + "/snapshot.bin";
        Если СуществуетФайлПодготовки(Путь) Тогда УдалитьФайлы(Путь); КонецЕсли;
        Задание.phase = ?(Поле(Задание, "errorCount", 0) = 0, "ready", "failed");
        ЗакрытьПланСостава(Задание);
    КонецЕсли;
    Задание.message = СтрШаблон(НСтр("ru='Объектов: %1; частей: %2. Состояние: %3.'"),
        Задание.objects, Задание.parts.Количество(), Задание.phase);
КонецПроцедуры
Процедура ПроверитьОстановкуСостава(Задание)
    Канал = Поле(Задание.snapshotPlan, "channel");
    Если Канал <> Неопределено И ЗапрошенаОстановкаФона(Канал) Тогда
        ОшибкаКонтракта("preparation.stopped", НСтр("ru='Подготовка остановлена между порциями состава.'"));
    КонецЕсли;
КонецПроцедуры
Процедура ЗакрытьПланСостава(Задание)
    Задание.Удалить("snapshotPlan");
    Задание.Удалить("fieldContracts054");
    Задание.Удалить("querySeen");
    Задание.Удалить("constantDestinations");
КонецПроцедуры
Функция ЗаписатьПорциюСнимка(Задание, Данные)
    План = Задание.snapshotPlan;
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Путь = Задание.directory + "/snapshot.bin";
    Двоичные = ПолучитьДвоичныеДанныеИзСтроки(ЗначениеВСтрокуВнутр(Данные), КодировкаТекста.UTF8);
    Буфер = ПолучитьБуферДвоичныхДанныхИзДвоичныхДанных(Двоичные);
    Файл = Новый Файл(Путь);
    Если Файл.Существует() И Файл.Размер() <> План.snapshotEnd Тогда
        ОшибкаКонтракта("export.snapshot.integrity", НСтр("ru='Размер рабочего снимка изменился.'"));
    КонецЕсли;
    Поток = Новый ФайловыйПоток(Путь, ?(План.snapshotEnd = 0, РежимОткрытияФайла.СоздатьНовый, РежимОткрытияФайла.Открыть), ДоступКФайлу.Запись);
    Попытка
        Поток.Перейти(План.snapshotEnd, ПозицияВПотоке.Начало);
        Поток.Записать(Буфер, 0, Буфер.Размер);
        Поток.Закрыть();
    Исключение Поток.Закрыть(); ВызватьИсключение; КонецПопытки;
    Номер = План.blocks.Количество();
    План.blocks.Добавить(Новый Структура("offset,length,hash", План.snapshotEnd, Буфер.Размер, ХешПорцииСнимка(Двоичные)));
    План.snapshotEnd = План.snapshotEnd + Буфер.Размер;
    УчестьТехническийЗамер("snapshotWrite", Начало, Ложь, Данные.Количество(), Буфер.Размер);
    Возврат Номер;
КонецФункции
Функция ХешПорцииСнимка(Двоичные)
    Хеш = Новый ХешированиеДанных(ХешФункция.SHA256);
    Хеш.Добавить(Двоичные);
    Возврат ПолучитьHexСтрокуИзДвоичныхДанных(Хеш.ХешСумма);
КонецФункции
Функция ПрочитатьПорциюСнимка(Задание, Номер)
    Блок = Задание.snapshotPlan.blocks[Номер];
    Буфер = Новый БуферДвоичныхДанных(Блок.length);
    Поток = Новый ФайловыйПоток(Задание.directory + "/snapshot.bin", РежимОткрытияФайла.Открыть, ДоступКФайлу.Чтение);
    Попытка
        Поток.Перейти(Блок.offset, ПозицияВПотоке.Начало);
        Прочитано = Поток.Прочитать(Буфер, 0, Блок.length);
        Поток.Закрыть();
    Исключение Поток.Закрыть(); ВызватьИсключение; КонецПопытки;
    Двоичные = ПолучитьДвоичныеДанныеИзБуфераДвоичныхДанных(Буфер);
    Если Прочитано <> Блок.length Или ХешПорцииСнимка(Двоичные) <> Блок.hash Тогда
        ОшибкаКонтракта("export.snapshot.integrity", НСтр("ru='Порция снимка отсутствует или изменена.'"));
    КонецЕсли;
    Возврат ЗначениеИзСтрокиВнутр(ПолучитьСтрокуИзДвоичныхДанных(Двоичные, КодировкаТекста.UTF8));
КонецФункции
Функция ПорцияСнимкаИзКэша(Задание, Кэш, Номер)
    Порция = Кэш.Получить(Номер);
    Если Порция = Неопределено Тогда
        Порция = ПрочитатьПорциюСнимка(Задание, Номер);
        Кэш.Вставить(Номер, Порция);
    КонецЕсли;
    Возврат Порция;
КонецФункции
Функция СкомпилироватьПоляСостава(Задание, Правило, Набор)
    Роль = Поле(Набор, "role");
    Шапка = Роль = "header" Или Роль = "constant";
    Карта = Поле(Набор, "columnMappings", Новый Соответствие);
    Виртуальные = Поле(Набор, "referenceMappings", Новый Соответствие);
    КолонкиПоПолям = Новый Соответствие;
    НастройкиПолей = Новый Соответствие;
    Поля = Новый Массив;
    Для Каждого Пара Из Карта Цикл КолонкиПоПолям.Вставить(Пара.Значение, Пара.Ключ); КонецЦикла;
    Для Каждого ПолеПравила Из ?(Шапка, Поле(Правило, "fields"), Поле(Набор, "fields", Новый Массив)) Цикл
        Имя = Поле(ПолеПравила, ?(Шапка, "source", "target"));
        НастройкиПолей.Вставить(Имя, ПолеПравила);
        Если Шапка И Поле(ПолеПравила, "export") Тогда Поля.Добавить(Имя); КонецЕсли;
    КонецЦикла;
    Если Не Шапка Тогда
        Для Каждого Пара Из КолонкиПоПолям Цикл
            Если АктивнаЯвнаяСвязьНабора(Правило, Набор, Пара.Ключ) Тогда Поля.Добавить(Пара.Ключ); КонецЕсли;
        КонецЦикла;
        Для Каждого Пара Из Виртуальные Цикл
            Если АктивнаЯвнаяСвязьНабора(Правило, Набор, Пара.Ключ) И Поля.Найти(Пара.Ключ) = Неопределено Тогда
                Поля.Добавить(Пара.Ключ);
            КонецЕсли;
        КонецЦикла;
    КонецЕсли;
    Если Роль = "header" И Поле(Набор, "provider") = "auto" Тогда
        Поля = Новый Массив;
        Для Каждого Элемент Из ПоляПравилаАвтовыгрузки(Правило) Цикл Поля.Добавить(Элемент.metadata.Имя); КонецЦикла;
    КонецЕсли;
    Результат = Новый Массив;
    Для Каждого Имя Из Поля Цикл
        Настройка = НастройкиПолей.Получить(Имя);
        Привязка = Виртуальные.Получить(Имя);
        Колонка = ?(Привязка = Неопределено, Поле(КолонкиПоПолям, Имя, Имя), Поле(Привязка, "column"));
        Стандартное = Роль = "header" И Поле(Поле(Правило, "identity"), "kind") = "sourceReference"
            И НайтиСтандартноеПолеВыгрузки(ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType")), Имя) <> Неопределено;
        Результат.Добавить(Новый Структура("name,column,contract,ruleId,virtual,standard,byType",
            Имя, Колонка, КонтрактПоляПровайдера(Задание, Правило, Набор, Имя, Шапка),
            ?(Привязка = Неопределено, Поле(Настройка, "referenceRuleId", ""), Поле(Привязка, "ruleId")),
            Привязка <> Неопределено, Стандартное, Новый Соответствие));
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ПодготовитьПоляСостава(Задание, ПланПравила, Задача, СтрокаДанных, Дополнение = Неопределено)
    Поля = Новый Соответствие;
    Для Каждого ПолеЗаписи Из Задача.fields Цикл
        Если ЕстьПоле(СтрокаДанных, ПолеЗаписи.column) Тогда
            Значение = Поле(СтрокаДанных, ПолеЗаписи.column);
        ИначеЕсли ПолеЗаписи.standard И ЕстьПоле(Дополнение, ПолеЗаписи.name) Тогда
            Значение = Поле(Дополнение, ПолеЗаписи.name);
        Иначе
            ОшибкаКонтракта("query.column." + ПолеЗаписи.column, НСтр("ru='В результате нет колонки передаваемого поля.'"));
        КонецЕсли;
        Поля.Вставить(ПолеЗаписи.name, ПодготовитьПолеСостава(Задание, Задача, ПолеЗаписи, Значение));
    КонецЦикла;
    Возврат Поля;
КонецФункции
Функция ПодготовитьПолеСостава(Задание, Задача, ПолеЗаписи, Значение, ПустаяАналитика = Ложь)
    Путь = Поле(Задача.dataset, "name") + "." + ПолеЗаписи.name;
    Задание.Вставить("currentPath", Путь);
    Если ПолеЗаписи.virtual Тогда
        ПланЦели = Задание.snapshotPlan.rules.Получить(ПолеЗаписи.ruleId);
        Если ПланЦели = Неопределено Или Поле(Поле(ПланЦели.rule, "identity"), "kind") <> "virtual" Тогда
            ОшибкаКонтракта("query.reference", НСтр("ru='Привязка виртуальной ссылки должна указывать на виртуальное правило.'"));
        КонецЕсли;
        Узел = Новый Структура("kind,type,uuid", "Ref", Поле(ПланЦели.rule, "sourceType"), КаноническийUUIDОбъекта(Значение));
    Иначе
        Узел = НормализоватьЗначение(Значение);
    КонецЕсли;
    Вид = Поле(Узел, "kind");
    Если Вид = "Ref" Или (Вид = "EmptyRef" И Лев(Поле(Узел, "type"), 13) <> "Перечисление.") Тогда
        Назначения = НазначенияПоляСостава(Задание, ПолеЗаписи, Поле(Узел, "type"));
        Если Вид = "Ref" Тогда
            Возврат УчестьСсылкуФронта(Задание, Узел, Назначения.rules, Задача.ruleId, Путь);
        КонецЕсли;
        Если Назначения.types.Количество() <> 1 Тогда
            ОшибкаКонтракта("reference.empty.ambiguous", НСтр("ru='Не удалось однозначно определить тип пустой ссылки в приёмнике.'"));
        КонецЕсли;
        Узел.Вставить("destinationType", Назначения.types[0]);
    КонецЕсли;
    Если Не ПустаяАналитика И (Не Задача.auto Или Задача.role = "tablePart" Или Задача.role = "registerSet") Тогда
        ПроверитьЗначениеКонтрактаПровайдера(Узел, ПолеЗаписи.contract, Задание.rules);
    КонецЕсли;
    ПоставитьЗависимостьАвтовыгрузки(Задание, Значение, Узел);
    Возврат Узел;
КонецФункции
Функция НазначенияПоляСостава(Задание, ПолеЗаписи, ИмяТипа)
    Сохраненные = ПолеЗаписи.byType.Получить(ИмяТипа);
    Если Сохраненные <> Неопределено Тогда Возврат Сохраненные; КонецЕсли;
    ТипыЦели = Поле(ПолеЗаписи.contract, "types");
    Кандидаты = Новый Массив;
    Типы = Новый Массив;
    Для Каждого ПланПравила Из Поле(Задание.snapshotPlan.byType, ИмяТипа, Новый Массив) Цикл
        Правило = ПланПравила.rule;
        Если Не ПустаяСтрока(ПолеЗаписи.ruleId) И ПолеЗаписи.ruleId <> Поле(Правило, "ruleId") Тогда Продолжить; КонецЕсли;
        Если (Поле(Поле(Правило, "identity"), "kind") = "virtual") <> ПолеЗаписи.virtual Тогда Продолжить; КонецЕсли;
        ТипЦели = Поле(Правило, "targetType");
        Если ТипыЦели.Найти(ТипЦели) = Неопределено Тогда Продолжить; КонецЕсли;
        Кандидаты.Добавить(Поле(Правило, "ruleId"));
        Если Типы.Найти(ТипЦели) = Неопределено Тогда Типы.Добавить(ТипЦели); КонецЕсли;
    КонецЦикла;
    Если Не ПустаяСтрока(ПолеЗаписи.ruleId) И Кандидаты.Количество() <> 1 Тогда
        ОшибкаКонтракта("reference.rule", НСтр("ru='Выбранное правило разрешения ссылки удалено или несовместимо с полем.'"));
    КонецЕсли;
    Если Типы.Количество() = 0 Тогда
        Для Каждого ТипЦели Из ТипыНазначенияИсточника(ИмяТипа, Задание.rules) Цикл
            Если ТипыЦели.Найти(ТипЦели) <> Неопределено Тогда Типы.Добавить(ТипЦели); КонецЕсли;
        КонецЦикла;
    КонецЕсли;
    Результат = Новый Структура("rules,types", Кандидаты, Типы);
    ПолеЗаписи.byType.Вставить(ИмяТипа, Результат);
    Возврат Результат;
КонецФункции
Функция УчестьСсылкуФронта(Задание, Узел, Правила, ИдентификаторПравила, Путь)
    Ключ = ИдентификаторПравила + ":" + Путь + ":" + Поле(Узел, "type") + ":" + Поле(Узел, "uuid");
    Запись = Задание.snapshotPlan.references.Получить(Ключ);
    Если Запись = Неопределено Тогда
        Запись = Новый Структура("node,rules,ruleId,path,count,resolved", Узел, Правила, ИдентификаторПравила, Путь, 0, Неопределено);
        Задание.snapshotPlan.references.Вставить(Ключ, Запись);
        Задание.snapshotPlan.newReferences.Добавить(Запись);
    КонецЕсли;
    Запись.count = Запись.count + 1;
    Возврат Новый Структура("resolution", Ключ);
КонецФункции
Функция ТаблицаКлючейСостава(НуженНомер = Ложь)
    Таблица = Новый ТаблицаЗначений;
    ТипUUID = Новый ОписаниеТипов("УникальныйИдентификатор");
    Таблица.Колонки.Добавить("Правило", ТипUUID);
    Таблица.Колонки.Добавить("Объект", ТипUUID);
    Если НуженНомер Тогда Таблица.Колонки.Добавить("Номер", Новый ОписаниеТипов("Число")); КонецЕсли;
    Возврат Таблица;
КонецФункции
Процедура РазрешитьСсылкиФронта(Задание)
    План = Задание.snapshotPlan;
    Ссылки = План.newReferences;
    План.newReferences = Новый Массив;
    Востребованные = Новый Соответствие;
    Фронт = ТаблицаКлючейСостава(Истина);
    Для Номер = 0 По Ссылки.Количество() - 1 Цикл
        Ссылка = Ссылки[Номер];
        UUID = Поле(Ссылка.node, "uuid");
        Для Каждого Идентификатор Из Ссылка.rules Цикл
            СтрокаФронта = Фронт.Добавить();
            СтрокаФронта.Номер = Номер;
            СтрокаФронта.Правило = Новый УникальныйИдентификатор(Идентификатор);
            СтрокаФронта.Объект = Новый УникальныйИдентификатор(UUID);
            Ключи = Востребованные.Получить(Идентификатор);
            Если Ключи = Неопределено Тогда
                Ключи = Новый Соответствие;
                Востребованные.Вставить(Идентификатор, Ключи);
            КонецЕсли;
            Ключи.Вставить(UUID, Истина);
        КонецЦикла;
    КонецЦикла;
    Кандидаты = ТаблицаКлючейСостава();
    Состав = ТаблицаКлючейСостава();
    Для Каждого Группа Из Востребованные Цикл
        ПроверитьОстановкуСостава(Задание);
        ПланПравила = План.rules.Получить(Группа.Ключ);
        Задание.Вставить("currentRule", Группа.Ключ);
        Задание.Вставить("currentPath", "header");
        ПолучитьКандидатовФронта(Задание, ПланПравила, Группа.Значение);
        Для Каждого Кандидат Из Группа.Значение Цикл
            Шапка = План.headers.Получить(КлючКандидатаСостава(Группа.Ключ, Кандидат.Ключ));
            Если Шапка = Неопределено Тогда Продолжить; КонецЕсли;
            СтрокаКандидата = Кандидаты.Добавить();
            СтрокаКандидата.Правило = Новый УникальныйИдентификатор(Группа.Ключ);
            СтрокаКандидата.Объект = Новый УникальныйИдентификатор(Кандидат.Ключ);
            Если План.identities.Получить(КлючСсылкиСопоставления(Шапка.identity)) = Группа.Ключ Тогда
                ЗаполнитьЗначенияСвойств(Состав.Добавить(), СтрокаКандидата);
            КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Совпадения = СоединитьКандидатовФронта(Задание, Фронт, Кандидаты, Состав);
    Для Номер = 0 По Ссылки.Количество() - 1 Цикл
        Ссылка = Ссылки[Номер];
        Найденные = Совпадения.Получить(Номер);
        Если Найденные <> Неопределено И Найденные.Количество() = 1 Тогда
            Совпадение = Найденные[0];
            Шапка = План.headers.Получить(КлючКандидатаСостава(Совпадение.ruleId, Поле(Ссылка.node, "uuid")));
            Ссылка.resolved = Новый Структура("kind,type,uuid,destinationType", "Ref",
                Поле(Шапка.identity, "type"), Поле(Шапка.identity, "uuid"), Поле(Шапка.identity, "destinationType"));
            Если Совпадение.includeNeeded Тогда ВключитьВСостав(Задание, Шапка); КонецЕсли;
        Иначе
            Если Ссылка.rules.Количество() = 0 Тогда
                Код = "reference.missing"; Причина = НСтр("ru='Нет совместимого правила для встреченной ссылки.'");
            ИначеЕсли Найденные = Неопределено Тогда
                Код = "reference.selected.absent"; Причина = НСтр("ru='Совместимое правило не передало фактический объект. Проверьте отбор и результат провайдера.'");
            Иначе
                Код = "reference.ambiguous"; Причина = НСтр("ru='Объект возвращён несколькими совместимыми правилами. Выберите назначение явно.'");
            КонецЕсли;
            Пример = Поле(Ссылка.node, "type") + "/" + Поле(Ссылка.node, "uuid");
            Текст = "UDE_CONTRACT: " + Код + ": " + Причина + " " + Пример;
            ЗарегистрироватьОшибкуПодготовки(Задание, Текст, Ссылка.ruleId, Ссылка.path, Пример, Ссылка.count);
        КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Процедура ПолучитьКандидатовФронта(Задание, ПланПравила, Ключи)
    Задача = ПланПравила.header;
    Если Задача = Неопределено Или ПланПравила.explicit Тогда Возврат; КонецЕсли;
    Если Не Задача.auto Тогда
        ПрочитатьЗапросСостава(Задание, ПланПравила, Задача);
        Возврат;
    КонецЕсли;
    Менеджер = МенеджерСсылочногоТипа(Поле(ПланПравила.rule, "sourceType"));
    Ссылки = Новый Массив;
    Для Каждого Пара Из Ключи Цикл
        Если ЕстьПоле(ПланПравила.loadedAuto, Пара.Ключ) Тогда Продолжить; КонецЕсли;
        ПланПравила.loadedAuto.Вставить(Пара.Ключ, Истина);
        Ссылки.Добавить(Менеджер.ПолучитьСсылку(Новый УникальныйИдентификатор(Пара.Ключ)));
        Если Ссылки.Количество() = Задание.batchSize Тогда
            ПроверитьОстановкуСостава(Задание);
            ПрочитатьАвтоШапкиСостава(Задание, ПланПравила, Ссылки);
            Ссылки = Новый Массив;
        КонецЕсли;
    КонецЦикла;
    Если Ссылки.Количество() > 0 Тогда ПрочитатьАвтоШапкиСостава(Задание, ПланПравила, Ссылки); КонецЕсли;
КонецПроцедуры
Функция СоединитьКандидатовФронта(Задание, Фронт, Кандидаты, Состав)
    Совпадения = Новый Соответствие;
    Если Фронт.Количество() = 0 Тогда Возврат Совпадения; КонецЕсли;
    Менеджер = Новый МенеджерВременныхТаблиц;
    Запрос = Новый Запрос(
        "ВЫБРАТЬ Д.Номер, Д.Правило, Д.Объект ПОМЕСТИТЬ ВТ_Фронт ИЗ &Фронт КАК Д;
        |ВЫБРАТЬ Д.Правило, Д.Объект ПОМЕСТИТЬ ВТ_Кандидаты ИЗ &Кандидаты КАК Д ИНДЕКСИРОВАТЬ ПО Правило, Объект;
        |ВЫБРАТЬ Д.Правило, Д.Объект ПОМЕСТИТЬ ВТ_Состав ИЗ &Состав КАК Д ИНДЕКСИРОВАТЬ ПО Правило, Объект;
        |ВЫБРАТЬ РАЗЛИЧНЫЕ Ф.Номер, К.Правило, К.Объект, С.Объект ЕСТЬ NULL КАК Новый
        |ИЗ ВТ_Фронт КАК Ф
        |   ЛЕВОЕ СОЕДИНЕНИЕ ВТ_Кандидаты КАК К ПО Ф.Правило = К.Правило И Ф.Объект = К.Объект
        |   ЛЕВОЕ СОЕДИНЕНИЕ ВТ_Состав КАК С ПО К.Правило = С.Правило И К.Объект = С.Объект");
    Запрос.МенеджерВременныхТаблиц = Менеджер;
    Запрос.УстановитьПараметр("Фронт", Фронт);
    Запрос.УстановитьПараметр("Кандидаты", Кандидаты);
    Запрос.УстановитьПараметр("Состав", Состав);
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка
        Выборка = Запрос.ВыполнитьПакет()[3].Выбрать();
        Пока Выборка.Следующий() Цикл
            Если Выборка.Объект = Null Тогда Продолжить; КонецЕсли;
            Группа = Совпадения.Получить(Выборка.Номер);
            Если Группа = Неопределено Тогда
                Группа = Новый Массив;
                Совпадения.Вставить(Выборка.Номер, Группа);
            КонецЕсли;
            Группа.Добавить(Новый Структура("ruleId,includeNeeded", XMLСтрока(Выборка.Правило), Выборка.Новый));
        КонецЦикла;
        Менеджер.Закрыть();
    Исключение Менеджер.Закрыть(); ВызватьИсключение; КонецПопытки;
    УчестьЗамерПодготовки(Задание, "referenceJoin", Начало, "", "", Фронт.Количество());
    Возврат Совпадения;
КонецФункции
Процедура ОбработатьПорциюШапокСостава(Задание)
    План = Задание.snapshotPlan;
    Группы = Новый Соответствие;
    КонецПорции = Мин(План.front.Количество(), План.frontIndex + Задание.batchSize);
    Пока План.frontIndex < КонецПорции Цикл
        Шапка = План.front[План.frontIndex];
        План.frontIndex = План.frontIndex + 1;
        Шапки = Группы.Получить(Шапка.ruleId);
        Если Шапки = Неопределено Тогда
            Шапки = Новый Массив;
            Группы.Вставить(Шапка.ruleId, Шапки);
        КонецЕсли;
        Шапки.Добавить(Шапка);
    КонецЦикла;
    Кэш = Новый Соответствие;
    Данные = Новый Массив;
    Для Каждого Группа Из Группы Цикл
        ПланПравила = План.rules.Получить(Группа.Ключ);
        Задание.Вставить("currentRule", Группа.Ключ);
        ПодготовитьГруппуВладельцевСостава(Задание, ПланПравила, Группа.Значение, Кэш, Данные);
    КонецЦикла;
    Если Данные.Количество() > 0 Тогда
        План.checked.Добавить(ЗаписатьПорциюСнимка(Задание, Данные));
    КонецЕсли;
КонецПроцедуры
Процедура ПодготовитьГруппуВладельцевСостава(Задание, ПланПравила, Шапки, Кэш, Данные)
    Правило = ПланПравила.rule;
    РеальныйИсточник = Поле(Поле(Правило, "identity"), "kind") = "sourceReference";
    Владельцы = Новый Массив;
    Если РеальныйИсточник Тогда
        Менеджер = МенеджерСсылочногоТипа(Поле(Правило, "sourceType"));
        Для Каждого Шапка Из Шапки Цикл
            Владельцы.Добавить(Менеджер.ПолучитьСсылку(Новый УникальныйИдентификатор(Поле(Шапка.identity, "uuid"))));
        КонецЦикла;
    КонецЕсли;
    Дополнения = Новый Соответствие;
    Если РеальныйИсточник И Не ПланПравила.header.auto Тогда
        Дополнения = ПрочитатьДополнениеШапокСостава(Задание, ПланПравила, Владельцы, Шапки, Кэш);
    КонецЕсли;
    Дочерние = Новый Соответствие;
    Для Каждого Задача Из ПланПравила.children Цикл
        Задание.Вставить("currentPath", Поле(Задача.dataset, "name"));
        Если Задача.auto Тогда
            Дочерние.Вставить(Поле(Задача.dataset, "name"), ПрочитатьАвтоСтрокиСостава(Задание, ПланПравила, Задача, Владельцы));
        Иначе
            ПрочитатьЗапросСостава(Задание, ПланПравила, Задача);
        КонецЕсли;
    КонецЦикла;
    Для Номер = 0 По Шапки.Количество() - 1 Цикл
        Шапка = Шапки[Номер];
        Задание.Вставить("currentPath", "header");
        Попытка
            UUID = Поле(Шапка.identity, "uuid");
            СтрокаШапки = ПорцияСнимкаИзКэша(Задание, Кэш, Шапка.file)[Шапка.row];
            Если ПланПравила.header.auto Тогда
                СтрокаШапки = СтрокаШапки.row;
            ИначеЕсли РеальныйИсточник И Не ЕстьПоле(Дополнения, UUID) Тогда
                ОшибкаКонтракта("query.dependency", НСтр("ru='Реальный объект шапки исчез или недоступен.'"));
            КонецЕсли;
            Поля = ПодготовитьПоляСостава(Задание, ПланПравила, ПланПравила.header, СтрокаШапки, Дополнения.Получить(UUID));
            Если РеальныйИсточник И ЕстьПоле(СтрокаШапки, "Ссылка") Тогда
                СсылкаШапки = СтрокаШапки["Ссылка"];
                Если СсылкаШапки <> Владельцы[Номер] Тогда
                    ОшибкаКонтракта("query.uuid.referenceMismatch", НСтр("ru='UUID шапки не соответствует возвращённой ссылке исходного объекта.'"));
                КонецЕсли;
            КонецЕсли;
            Объект = Новый Структура("type,id,ruleId,fields,tableParts,registerSetIds,registers",
                Поле(Правило, "sourceType"), Шапка.identity, Шапка.ruleId, Поля, Новый Массив, Новый Массив, Новый Массив);
            Если РеальныйИсточник И Лев(Объект.type, 10) = "ПланСчетов" Тогда
                СтруктураСчета = ОписаниеСтруктурыСчетаОбмена(Владельцы[Номер]);
                НазначитьВидыСчетаСостава(Задание, СтруктураСчета, Правило);
                Объект.Вставить("accountShape", СтруктураСчета);
            КонецЕсли;
            Для Каждого Задача Из ПланПравила.children Цикл
                ПодготовитьДочернийСнимокСостава(Задание, ПланПравила, Задача, UUID, Дочерние, Кэш, Объект);
            КонецЦикла;
            Данные.Добавить(Новый Структура("role,ruleId,data", "header", Шапка.ruleId, Объект));
        Исключение
            Если Не НезависимаяОшибкаПодготовки(ОписаниеОшибки()) Тогда ВызватьИсключение; КонецЕсли;
            ЗарегистрироватьОшибкуПодготовки(Задание, ОписаниеОшибки(), Шапка.ruleId, Задание.currentPath, Поле(Шапка.identity, "uuid"));
        КонецПопытки;
    КонецЦикла;
КонецПроцедуры
Функция ПрочитатьДополнениеШапокСостава(Задание, ПланПравила, Владельцы, Шапки, Кэш)
    Результат = Новый Соответствие;
    Если Владельцы.Количество() = 0 Тогда Возврат Результат; КонецЕсли;
    Поля = Новый Массив;
    ПоляЗапроса = МассивИзОдногоЗначения("Данные.Ссылка КАК Идентификатор");
    Образец = ПорцияСнимкаИзКэша(Задание, Кэш, Шапки[0].file)[Шапки[0].row];
    ВерсияДанных = Ложь;
    Для Каждого ПолеПлана Из ПланПравила.header.fields Цикл
        Если Не ПолеПлана.standard Или ЕстьПоле(Образец, ПолеПлана.column) Тогда Продолжить; КонецЕсли;
        Имя = ПолеПлана.name;
        Если Имя = "ВерсияДанных" Тогда ВерсияДанных = Истина; Продолжить; КонецЕсли;
        ПоляЗапроса.Добавить("Данные." + Имя + " КАК " + Имя);
        Поля.Добавить(Имя);
    КонецЦикла;
    Запрос = Новый Запрос("ВЫБРАТЬ " + СтрСоединить(ПоляЗапроса, ",") + " ИЗ "
        + Поле(ПланПравила.rule, "sourceType") + " КАК Данные ГДЕ Данные.Ссылка В (&Владельцы)");
    Запрос.УстановитьПараметр("Владельцы", Владельцы);
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Выборка = Запрос.Выполнить().Выбрать();
    УчестьТехническийЗамер("queryHeaderSupplement", Начало);
    Пока Выборка.Следующий() Цикл
        Данные = Новый Соответствие;
        Для Каждого Имя Из Поля Цикл Данные.Вставить(Имя, Выборка[Имя]); КонецЦикла;
        Если ВерсияДанных Тогда
            Объект = Выборка.Идентификатор.ПолучитьОбъект();
            Если Объект = Неопределено Тогда Продолжить; КонецЕсли;
            Данные.Вставить("ВерсияДанных", Объект.ВерсияДанных);
        КонецЕсли;
        Результат.Вставить(XMLСтрока(Выборка.Идентификатор.УникальныйИдентификатор()), Данные);
    КонецЦикла;
    Возврат Результат;
КонецФункции
Процедура НазначитьВидыСчетаСостава(Задание, СтруктураСчета, Правило)
    Цель = НайтиКонтрактЦелиЗапроса(Задание.rules, Поле(Правило, "targetType"));
    ТипПВХ = Поле(Поле(Поле(Цель, "specialProperties"), "subcontoPlan"), "name", "");
    Для Каждого Вид Из Поле(СтруктураСчета, "subcontoKinds") Цикл
        Узел = Поле(Вид, "kind");
        Кандидаты = КандидатыНазначенияСсылки(Узел, Задание.rules, МассивИзОдногоЗначения(ТипПВХ));
        Если Кандидаты.Количество() <> 1 Тогда
            ОшибкаКонтракта("accounting.kind.destination", НСтр("ru='Вид субконто не имеет единственного назначения в ПВХ целевого плана счетов.'"));
        КонецЕсли;
        Вид.Вставить("kind", УчестьСсылкуФронта(Задание, Узел, МассивИзОдногоЗначения(Поле(Кандидаты[0], "ruleId")),
            Поле(Правило, "ruleId"), "header.subcontoKinds"));
    КонецЦикла;
КонецПроцедуры
Процедура ПодготовитьДочернийСнимокСостава(Задание, ПланПравила, Задача, UUID, Дочерние, Кэш, Объект)
    Набор = Задача.dataset;
    Имя = Поле(Набор, "name");
    Задание.Вставить("currentPath", Имя);
    Строки = Новый Массив;
    Если Задача.auto Тогда
        Строки = Поле(Дочерние.Получить(Имя), UUID, Строки);
    Иначе
        Индекс = Задача.owners.Получить(UUID);
        Если Индекс <> Неопределено Тогда
            Индекс.Сортировать("Порядок");
            Для Каждого СтрокаИндекса Из Индекс Цикл
                СтрокаДанных = ПорцияСнимкаИзКэша(Задание, Кэш, СтрокаИндекса.Файл)[СтрокаИндекса.Номер];
                Строки.Добавить(ПодготовитьПоляСостава(Задание, ПланПравила, Задача, СтрокаДанных));
            КонецЦикла;
        КонецЕсли;
    КонецЕсли;
    Описание = Новый Структура("name,complete,rows", Имя, ПолнотаНабораПровайдера(Набор), Строки);
    Если Задача.role = "tablePart" Тогда
        Объект.tableParts.Добавить(Описание);
        Возврат;
    КонецЕсли;
    Если Лев(Объект.type, 9) <> "Документ." Тогда ОшибкаКонтракта("query.register.owner", НСтр("ru='Владелец набора регистра должен быть документом.'")); КонецЕсли;
    Идентификатор = ХешЗначенияЗагрузки(Новый Структура("owner,dataset", Объект.id, Имя));
    Описание.Вставить("id", Идентификатор);
    Описание.Вставить("type", Поле(Набор, "objectType", Имя));
    РежимБухгалтерии = "";
    Если Лев(Описание.type, 19) = "РегистрБухгалтерии." Тогда
        Контракт = ЦелевоеОписаниеНабора(Задание.rules, ПланПравила.rule, Набор);
        РежимБухгалтерии = ?(Поле(Поле(Поле(Контракт, "specialProperties"), "correspondence"), "value"), "correspondent", "single");
    КонецЕсли;
    Описание.Вставить("accountingMode", РежимБухгалтерии);
    Объект.registers.Добавить(Описание);
    Объект.registerSetIds.Добавить(Идентификатор);
КонецПроцедуры
Процедура СохранитьОтдельныеЗаписиСостава(Задание, Задача, Строки)
    Записи = Новый Массив;
    Для Каждого Поля Из Строки Цикл
        Записи.Добавить(Новый Структура("role,ruleId,data", Задача.role, Задача.ruleId, Поля));
    КонецЦикла;
    Задание.snapshotPlan.checked.Добавить(ЗаписатьПорциюСнимка(Задание, Записи));
КонецПроцедуры
Процедура ЗаписатьПорциюСоставаXML(Задание, Путь)
    Записи = ПрочитатьПорциюСнимка(Задание, Путь);
    Данные = Новый ТаблицаЗначений;
    Данные.Колонки.Добавить("Номер", Новый ОписаниеТипов("Число"));
    Данные.Колонки.Добавить("Правило", Новый ОписаниеТипов("УникальныйИдентификатор"));
    Данные.Колонки.Добавить("Объект", Новый ОписаниеТипов("УникальныйИдентификатор"));
    Данные.Колонки.Добавить("Снимок", Новый ОписаниеТипов("Строка"));
    Состав = ТаблицаКлючейСостава();
    ПустойUUID = Новый УникальныйИдентификатор("00000000-0000-0000-0000-000000000000");
    Для Номер = 0 По Записи.Количество() - 1 Цикл
        Запись = Записи[Номер];
        Строка = Данные.Добавить();
        Строка.Номер = Номер;
        Строка.Снимок = ЗначениеВСтрокуВнутр(Запись);
        Строка.Правило = Новый УникальныйИдентификатор(Запись.ruleId);
        Строка.Объект = ПустойUUID;
        Если Запись.role <> "header" Тогда Продолжить; КонецЕсли;
        Строка.Объект = Новый УникальныйИдентификатор(Поле(Запись.data.id, "uuid"));
        Ключ = КлючСсылкиСопоставления(Запись.data.id);
        Если Задание.snapshotPlan.identities.Получить(Ключ) <> Запись.ruleId Тогда Продолжить; КонецЕсли;
        ЗаполнитьЗначенияСвойств(Состав.Добавить(), Строка);
    КонецЦикла;
    Менеджер = Новый МенеджерВременныхТаблиц;
    Запрос = Новый Запрос(
        "ВЫБРАТЬ Д.Номер, Д.Правило, Д.Объект, Д.Снимок ПОМЕСТИТЬ ВТ_Данные ИЗ &Данные КАК Д;
        |ВЫБРАТЬ Д.Правило, Д.Объект ПОМЕСТИТЬ ВТ_Состав ИЗ &Состав КАК Д ИНДЕКСИРОВАТЬ ПО Правило, Объект;
        |ВЫБРАТЬ Д.Снимок ИЗ ВТ_Данные КАК Д
        |   ЛЕВОЕ СОЕДИНЕНИЕ ВТ_Состав КАК С ПО Д.Правило = С.Правило И Д.Объект = С.Объект
        |ГДЕ С.Объект ЕСТЬ НЕ NULL ИЛИ Д.Объект = &ПустойUUID УПОРЯДОЧИТЬ ПО Д.Номер");
    Запрос.МенеджерВременныхТаблиц = Менеджер;
    Запрос.УстановитьПараметр("Данные", Данные);
    Запрос.УстановитьПараметр("Состав", Состав);
    Запрос.УстановитьПараметр("ПустойUUID", ПустойUUID);
    Попытка
        Выборка = Запрос.ВыполнитьПакет()[2].Выбрать();
        Пока Выборка.Следующий() Цикл
            ЗаписатьПровереннуюСтрокуСоставаXML(Задание, ЗначениеИзСтрокиВнутр(Выборка.Снимок));
        КонецЦикла;
        Менеджер.Закрыть();
    Исключение Менеджер.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецПроцедуры
Функция РазрешенноеПолеСостава(Задание, Узел)
    Если Не ЕстьПоле(Узел, "resolution") Тогда Возврат Узел; КонецЕсли;
    Ссылка = Задание.snapshotPlan.references.Получить(Поле(Узел, "resolution"));
    Если Ссылка = Неопределено Или Ссылка.resolved = Неопределено Тогда
        ОшибкаКонтракта("export.queue", НСтр("ru='В проверенном снимке осталось неразрешённое ссылочное значение.'"));
    КонецЕсли;
    Возврат Ссылка.resolved;
КонецФункции
Процедура ПодставитьНазначенияСостава(Задание, Поля)
    Для Каждого Пара Из Поля Цикл
        Если ЕстьПоле(Пара.Значение, "resolution") Тогда Поля.Вставить(Пара.Ключ, РазрешенноеПолеСостава(Задание, Пара.Значение)); КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Процедура ЗаписатьПровереннуюСтрокуСоставаXML(Задание, Запись)
    ПланПравила = Задание.snapshotPlan.rules.Получить(Запись.ruleId);
    Правило = ПланПравила.rule;
    Задание.Вставить("currentRule", Запись.ruleId);
    Данные = Запись.data;
    Если Запись.role = "header" Тогда
        ПодставитьНазначенияСостава(Задание, Данные.fields);
        Для Каждого Часть Из Данные.tableParts Цикл
            Для Каждого Поля Из Часть.rows Цикл ПодставитьНазначенияСостава(Задание, Поля); КонецЦикла;
        КонецЦикла;
        Для Каждого Набор Из Данные.registers Цикл
            Для Каждого Поля Из Набор.rows Цикл ПодставитьНазначенияСостава(Задание, Поля); КонецЦикла;
            ДобавитьФрагментПровайдера(Задание, "register", XMLНабораСостава(Набор, Данные.id));
            Состав = СтрокаСоставаПравила(Задание, Правило);
            Состав.registerRows = Состав.registerRows + Набор.rows.Количество();
        КонецЦикла;
        Если ЕстьПоле(Данные, "accountShape") Тогда
            Для Каждого Вид Из Данные.accountShape.subcontoKinds Цикл
                Вид.Вставить("kind", РазрешенноеПолеСостава(Задание, Поле(Вид, "kind")));
            КонецЦикла;
        КонецЕсли;
        Фрагмент = XMLОбъектаПровайдера(Данные, Задание);
        ДобавитьФрагментПровайдера(Задание, "object", Фрагмент);
        Задание.objects = Задание.objects + 1;
        УчестьОбъектСостава(Задание, Правило, Данные.tableParts, Фрагмент);
    Иначе
        ПодставитьНазначенияСостава(Задание, Данные);
        Если Запись.role = "constant" Тогда
            ЗаписатьКонстантуСоставаXML(Задание, Правило, Данные);
        Иначе
            ЗаписатьНезависимуюЗаписьСоставаXML(Задание, Правило, Данные, ПланПравила.recordKeys);
        КонецЕсли;
    КонецЕсли;
КонецПроцедуры
Функция XMLНабораСостава(Набор, Владелец)
    Запись = Новый ЗаписьXML;
    Запись.УстановитьСтроку();
    Запись.ЗаписатьНачалоЭлемента("RegisterSet");
    Запись.ЗаписатьАтрибут("id", Набор.id);
    Запись.ЗаписатьАтрибут("type", Набор.type);
    Запись.ЗаписатьАтрибут("complete", ?(Набор.complete, "true", "false"));
    Запись.ЗаписатьНачалоЭлемента("Owner");
    ЗаписатьИдентичностьПровайдераXML(Запись, Владелец);
    Запись.ЗаписатьКонецЭлемента();
    ЗаписатьСтрокиПровайдераXML(Запись, Набор.rows, Истина, Набор.accountingMode);
    Запись.ЗаписатьКонецЭлемента();
    Возврат Запись.Закрыть();
КонецФункции
Процедура ЗаписатьКонстантуСоставаXML(Задание, Правило, Поля)
    УчестьНазначениеКонстанты(Задание, Правило);
    Если Не ЕстьПоле(Поля, "Значение") Тогда ОшибкаКонтракта("query.constant", НСтр("ru='Не передано единственное значение константы.'")); КонецЕсли;
    Имя = Поле(Правило, "sourceType");
    Запись = Новый ЗаписьXML;
    Запись.УстановитьСтроку();
    Запись.ЗаписатьНачалоЭлемента("Constant");
    Запись.ЗаписатьАтрибут("type", Имя);
    ЗаписатьНазначениеНабораXML(Запись, Правило);
    ЗаписатьXMLЗначение(Запись, Поле(Поля, "Значение"));
    Запись.ЗаписатьКонецЭлемента();
    ДобавитьФрагментПровайдера(Задание, "constant", Запись.Закрыть());
    Задание.constantNames.Добавить(Имя);
КонецПроцедуры
Процедура ЗаписатьНезависимуюЗаписьСоставаXML(Задание, Правило, Поля, КлючевыеПоля)
    Имя = Поле(Правило, "sourceType");
    Ключ = Новый Соответствие;
    Для Каждого ИмяКлюча Из КлючевыеПоля Цикл
        Если Не ЕстьПоле(Поля, ИмяКлюча) Тогда ОшибкаКонтракта("query.register.key", НСтр("ru='Не передано поле полного ключа независимого регистра.'")); КонецЕсли;
        Ключ.Вставить(ИмяКлюча, Поле(Поля, ИмяКлюча));
    КонецЦикла;
    ДобавитьУникальныйКлюч(Задание.querySeen, КлючНазначенияЗаписи(Правило, Ключ), "query.register.duplicate");
    Запись = Новый ЗаписьXML;
    Запись.УстановитьСтроку();
    Запись.ЗаписатьНачалоЭлемента("Record");
    Запись.ЗаписатьАтрибут("type", Имя);
    ЗаписатьНазначениеНабораXML(Запись, Правило);
    Запись.ЗаписатьНачалоЭлемента("Key");
    ЗаписатьПоляВыгрузкиXML(Запись, Ключ);
    Запись.ЗаписатьКонецЭлемента();
    Запись.ЗаписатьНачалоЭлемента("Fields");
    ЗаписатьПоляВыгрузкиXML(Запись, Поля);
    Запись.ЗаписатьКонецЭлемента();
    Запись.ЗаписатьКонецЭлемента();
    ДобавитьФрагментПровайдера(Задание, "independent", Запись.Закрыть());
КонецПроцедуры
Функция ПрочитатьКореньСостава(Задание, ПланПравила, Задача)
    Правило = ПланПравила.rule;
    Задание.Вставить("currentRule", Задача.ruleId);
    Задание.Вставить("currentPath", Поле(Задача.dataset, "name"));
    Если Не Задача.auto Тогда
        ПрочитатьЗапросСостава(Задание, ПланПравила, Задача);
        Возврат Истина;
    КонецЕсли;
    Если Задача.role = "constant" Тогда
        Описание = ОписаниеКонстантыОбмена(Поле(Правило, "sourceType"));
        Значение = Константы[Описание.Имя].Получить();
        Для Каждого ТипЗначения Из Описание.Тип.Типы() Цикл
            ОписаниеТипа = Метаданные.НайтиПоТипу(ТипЗначения);
            Если ОписаниеТипа <> Неопределено И Лев(ОписаниеТипа.ПолноеИмя(), 13) = "Перечисление." Тогда
                Пустое = Перечисления[ОписаниеТипа.Имя].ПустаяСсылка();
                УчестьЗависимостьВыгрузки(Пустое, НормализоватьЗначение(Пустое), Новый Соответствие, Задание.schema);
            КонецЕсли;
        КонецЦикла;
        Поля = Новый Соответствие;
        Поля.Вставить("Значение", ПодготовитьПолеСостава(Задание, Задача, Задача.fields[0], Значение));
        СохранитьОтдельныеЗаписиСостава(Задание, Задача, МассивИзОдногоЗначения(Поля));
        Возврат Истина;
    КонецЕсли;
    Возврат ПрочитатьАвтоШапкиСостава(Задание, ПланПравила, Неопределено) < Задание.batchSize;
КонецФункции
Функция ПрочитатьАвтоШапкиСостава(Задание, ПланПравила, Ссылки)
    Правило = ПланПравила.rule;
    Задача = ПланПравила.header;
    Размер = ?(Ссылки = Неопределено, Задание.batchSize, Ссылки.Количество());
    Запрос = ЗапросПорцииАвтовыгрузки(Правило, ?(Ссылки = Неопределено, Задача.after, Неопределено), Размер,
        Ссылки, Истина, Ложь, Истина, Задача.projection);
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Выборка = Запрос.query.Выполнить().Выбрать();
    УчестьЗамерПодготовки(Задание, "autoHeaderQuery", Начало, Задача.ruleId, Поле(Задача.dataset, "name"));
    НачалоСтрок = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Данные = Новый Массив;
    Пока Выборка.Следующий() Цикл
        Ссылка = Выборка.Идентификатор;
        Идентичность = ИдентичностьНазначения(Новый Структура("type,uuid",
            Поле(Правило, "sourceType"), XMLСтрока(Ссылка.УникальныйИдентификатор())), Правило, Задание.rules);
        Данные.Добавить(Новый Структура("identity,row", Идентичность, ПоляСтрокиСнимкаАвтовыгрузки(Выборка, Задача.projection)));
        Если Ссылки = Неопределено Тогда Задача.after = Ссылка; КонецЕсли;
    КонецЦикла;
    Если Данные.Количество() > 0 Тогда
        Путь = ЗаписатьПорциюСнимка(Задание, Данные);
        Для Номер = 0 По Данные.Количество() - 1 Цикл
            ЗарегистрироватьКандидатаСостава(Задание, ПланПравила, Данные[Номер].identity, Путь, Номер);
        КонецЦикла;
    КонецЕсли;
    УчестьЗамерПодготовки(Задание, "autoHeaderRows", НачалоСтрок, Задача.ruleId, Поле(Задача.dataset, "name"), Данные.Количество());
    Возврат Данные.Количество();
КонецФункции
Процедура ЗарегистрироватьКандидатаСостава(Задание, ПланПравила, Идентичность, Путь, Номер)
    Идентификатор = Поле(ПланПравила.rule, "ruleId");
    Ключ = КлючКандидатаСостава(Идентификатор, Поле(Идентичность, "uuid"));
    Если ЕстьПоле(Задание.snapshotPlan.headers, Ключ) Тогда
        ОшибкаКонтракта("query.header.duplicate", НСтр("ru='В наборе шапок повторяется идентичность объекта.'"));
    КонецЕсли;
    Шапка = Новый Структура("identity,ruleId,file,row", Идентичность, Идентификатор, Путь, Номер);
    Задание.snapshotPlan.headers.Вставить(Ключ, Шапка);
    Если ПланПравила.explicit Тогда ВключитьВСостав(Задание, Шапка); КонецЕсли;
КонецПроцедуры
Процедура ПрочитатьЗапросСостава(Задание, ПланПравила, Задача)
    Если Задача.loaded Тогда Возврат; КонецЕсли;
    Задача.loaded = Истина;
    Правило = ПланПравила.rule;
    ИмяНабора = Поле(Задача.dataset, "name");
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка
        Результат = ПолучитьРезультатПровайдера(Задача.dataset, Задание.snapshotPlan.parameters, Задача.ruleId);
    Исключение
        УчестьЗамерПодготовки(Задание, "queryExecute", Начало, Задача.ruleId, ИмяНабора);
        ВызватьИсключение;
    КонецПопытки;
    УчестьЗамерПодготовки(Задание, "queryExecute", Начало, Задача.ruleId, ИмяНабора);
    ПроверитьКолонкиРезультатаПровайдера(Результат, Задача.dataset, Правило);
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Выборка = Результат.Выбрать();
    Колонки = Новый Массив;
    Для Каждого Колонка Из Результат.Колонки Цикл Колонки.Добавить(Колонка.Имя); КонецЦикла;
    Строки = Новый Массив;
    Количество = 0;
    Пока Выборка.Следующий() Цикл
        Количество = Количество + 1;
        СтрокаДанных = Новый Соответствие;
        Для Каждого Имя Из Колонки Цикл СтрокаДанных.Вставить(Имя, Выборка[Имя]); КонецЦикла;
        Строки.Добавить(СтрокаДанных);
        Если Строки.Количество() = Задание.batchSize Тогда
            УчестьПорциюЗапросаСостава(Задание, ПланПравила, Задача, Строки);
            Строки = Новый Массив;
        КонецЕсли;
    КонецЦикла;
    Если Строки.Количество() > 0 Тогда УчестьПорциюЗапросаСостава(Задание, ПланПравила, Задача, Строки); КонецЕсли;
    Если Задача.role = "constant" И Количество <> 1 Тогда
        ОшибкаКонтракта("query.constant", НСтр("ru='Запрос значения константы должен вернуть ровно одну строку.'"));
    КонецЕсли;
    Если (Задача.role = "tablePart" Или Задача.role = "registerSet")
        И Не ПланПравила.explicit И ПланПравила.header.auto Тогда
        ПроверитьКлючиАвтоВладельцевСостава(Задание, ПланПравила, Задача);
    КонецЕсли;
    УчестьЗамерПодготовки(Задание, "queryRows", Начало, Задача.ruleId, ИмяНабора, Количество);
    Задание.queryMetrics.Добавить(Новый Структура("ruleId,name,role,rowsRead,completeness,confirmedComplete",
        Задача.ruleId, ИмяНабора, Задача.role, Количество, Поле(Задача.dataset, "completeness"), Поле(Задача.dataset, "confirmedComplete", Ложь)));
КонецПроцедуры
Процедура ПроверитьКлючиАвтоВладельцевСостава(Задание, ПланПравила, Задача)
    Менеджер = МенеджерСсылочногоТипа(Поле(ПланПравила.rule, "sourceType"));
    Порция = Новый Массив;
    Для Каждого Запись Из Задача.owners Цикл
        Ключ = КлючКандидатаСостава(Задача.ruleId, Запись.Ключ);
        Если ЕстьПоле(Задание.snapshotPlan.headers, Ключ) Тогда Продолжить; КонецЕсли;
        Порция.Добавить(Менеджер.ПолучитьСсылку(Новый УникальныйИдентификатор(Запись.Ключ)));
        Если Порция.Количество() = Задание.batchSize Тогда
            ПроверитьПорциюКлючейВладельцевСостава(Задание, ПланПравила, Порция);
            Порция = Новый Массив;
        КонецЕсли;
    КонецЦикла;
    Если Порция.Количество() > 0 Тогда ПроверитьПорциюКлючейВладельцевСостава(Задание, ПланПравила, Порция); КонецЕсли;
КонецПроцедуры
Процедура ПроверитьПорциюКлючейВладельцевСостава(Задание, ПланПравила, Порция)
    Запрос = ЗапросПорцииАвтовыгрузки(ПланПравила.rule, Неопределено, Порция.Количество(),
        Порция, Истина, Ложь, Истина, Новый Массив);
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Выборка = Запрос.query.Выполнить().Выбрать();
    УчестьТехническийЗамер("queryOwnerCheck", Начало);
    Найденные = Новый Соответствие;
    Пока Выборка.Следующий() Цикл Найденные.Вставить(Выборка.Идентификатор, Истина); КонецЦикла;
    Для Каждого Владелец Из Порция Цикл
        Если Не ЕстьПоле(Найденные, Владелец) Тогда
            ОшибкаКонтракта("query.orphan", СтрШаблон(НСтр("ru='Строка дочернего набора не имеет допустимой шапки. UUID: %1.'"),
                XMLСтрока(Владелец.УникальныйИдентификатор())));
        КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Процедура УчестьПорциюЗапросаСостава(Задание, ПланПравила, Задача, Строки)
    ПроверитьОстановкуСостава(Задание);
    Правило = ПланПравила.rule;
    Если Задача.role = "constant" Или Задача.role = "independentRegister" Тогда
        ПоляСтрок = Новый Массив;
        Для Каждого СтрокаДанных Из Строки Цикл
            ПоляСтрок.Добавить(ПодготовитьПоляСостава(Задание, ПланПравила, Задача, СтрокаДанных));
        КонецЦикла;
        СохранитьОтдельныеЗаписиСостава(Задание, Задача, ПоляСтрок);
        Возврат;
    КонецЕсли;
    Путь = ЗаписатьПорциюСнимка(Задание, Строки);
    Если Задача.role = "header" Тогда
        КлючевыеКолонки = Поле(Задача.dataset, "identityColumns", Новый Массив);
        Для Номер = 0 По Строки.Количество() - 1 Цикл
            Идентичность = ИдентичностьСтрокиПровайдера(Строки[Номер], Правило, КлючевыеКолонки, Задание.rules);
            ЗарегистрироватьКандидатаСостава(Задание, ПланПравила, Идентичность, Путь, Номер);
        КонецЦикла;
        Возврат;
    КонецЕсли;
    КлючевыеКолонки = ?(Задача.role = "tablePart", МассивИзОдногоЗначения("UUID"),
        Поле(Задача.dataset, "ownerKeyColumns", Новый Массив));
    КолонкаПорядка = ?(Задача.role = "tablePart", "", Поле(Задача.dataset, "orderColumn", ""));
    Для Номер = 0 По Строки.Количество() - 1 Цикл
        СтрокаДанных = Строки[Номер];
        Идентичность = ИдентичностьСтрокиПровайдера(СтрокаДанных, Правило, КлючевыеКолонки, Задание.rules);
        UUID = Поле(Идентичность, "uuid");
        Ключ = КлючКандидатаСостава(Задача.ruleId, UUID);
        Если Не ЕстьПоле(Задание.snapshotPlan.headers, Ключ) И (ПланПравила.explicit Или Не ПланПравила.header.auto) Тогда
            ОшибкаКонтракта("query.orphan", СтрШаблон(НСтр("ru='Строка дочернего набора не имеет шапки своего правила. UUID: %1.'"), UUID));
        КонецЕсли;
        Индекс = Задача.owners.Получить(UUID);
        Если Индекс = Неопределено Тогда
            Индекс = Новый ТаблицаЗначений;
            Индекс.Колонки.Добавить("Порядок", Новый ОписаниеТипов("Число"));
            Индекс.Колонки.Добавить("Файл");
            Индекс.Колонки.Добавить("Номер");
            Индекс.Индексы.Добавить("Порядок");
            Задача.owners.Вставить(UUID, Индекс);
        КонецЕсли;
        Порядок = ?(ПустаяСтрока(КолонкаПорядка), Индекс.Количество() + 1, СтрокаДанных[КолонкаПорядка]);
        Если ТипЗнч(Порядок) <> Тип("Число") Или Порядок < 1 Или Порядок <> Цел(Порядок)
            Или Индекс.НайтиСтроки(Новый Структура("Порядок", Порядок)).Количество() > 0 Тогда
            ОшибкаКонтракта("query.order", НСтр("ru='Номера строк владельца должны быть уникальными положительными целыми числами.'"));
        КонецЕсли;
        Запись = Индекс.Добавить();
        Запись.Порядок = Порядок; Запись.Файл = Путь; Запись.Номер = Номер;
    КонецЦикла;
КонецПроцедуры
Функция ОписаниеАвтоматическогоРБ(Правило, Набор)
    Если Поле(Поле(Правило, "identity"), "kind") <> "sourceReference" Или СтрРазделить(Поле(Правило, "sourceType"), ".")[0] <> "Документ" Тогда ОшибкаКонтракта("accounting.auto.owner", НСтр("ru='Автоматический РБ требует реальный документ источника. Для виртуального регистратора используйте запрос.'")); КонецЕсли;
    Имя = Поле(Набор, "objectType", "");
    Если СтрРазделить(Имя, ".")[0] <> "РегистрБухгалтерии" Тогда ОшибкаКонтракта("accounting.auto.kind", НСтр("ru='Автоматический дочерний адаптер поддерживает регистры бухгалтерии. Для других регистров сохранён запрос.'")); КонецЕсли;
    МД = Метаданные.НайтиПоПолномуИмени(Имя);
    Если МД = Неопределено Тогда ОшибкаКонтракта("accounting.auto.source", НСтр("ru='Одноимённый исходный РБ отсутствует. Подготовьте данные запросом с явными полями.'")); КонецЕсли;
    Разрешен = Ложь;
    Для Каждого Регистр Из ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType")).Движения Цикл Если Регистр.ПолноеИмя() = Имя Тогда Разрешен = Истина; КонецЕсли; КонецЦикла;
    Если Не Разрешен Тогда ОшибкаКонтракта("accounting.auto.recorder", НСтр("ru='Исходный документ не является регистратором автоматического РБ.'")); КонецЕсли;
    Возврат МД;
КонецФункции
Функция ИсходныеПоляАвтоматическогоНабора(Правило, Набор)
    Если Поле(Набор, "role") = "registerSet" Тогда Возврат Поле(ОписаниеРегистраБухгалтерииОбмена(ОписаниеАвтоматическогоРБ(Правило, Набор)), "fields"); КонецЕсли;
    Поля = Новый Массив;
    Для Каждого Реквизит Из ОписаниеАвтоматическойТЧ(Правило, Набор).Реквизиты Цикл Поля.Добавить(ОписаниеПоляВыгрузки(Реквизит, Ложь)); КонецЦикла;
    Возврат Поля;
КонецФункции
Функция ОписаниеАвтоматическойТЧ(Правило, Набор)
    Если Поле(Поле(Правило, "identity"), "kind") = "virtual" Тогда ОшибкаКонтракта("tablepart.virtual", НСтр("ru='Виртуальный владелец требует query-набор табличной части.'")); КонецЕсли;
    Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType"));
    Если СтрРазделить("Справочник,Документ", ",").Найти(СтрРазделить(Описание.ПолноеИмя(), ".")[0]) = Неопределено Тогда ОшибкаКонтракта("tablepart.adapter", НСтр("ru='Автоматические табличные части подтверждаются только для справочников и документов.'")); КонецЕсли;
    Часть = Описание.ТабличныеЧасти.Найти(Поле(Набор, "sourceName", Поле(Набор, "name")));
    Если Часть = Неопределено Тогда ОшибкаКонтракта("tablepart.source", НСтр("ru='Исходная табличная часть отсутствует.'")); КонецЕсли;
    Возврат Часть;
КонецФункции
Процедура ПроверитьАвтоматическийВидКорня(Имя)
    Если СтрРазделить("Справочник,Документ,ПланВидовХарактеристик,ПланСчетов", ",").Найти(СтрРазделить(Имя, ".")[0]) = Неопределено Тогда
        ОшибкаКонтракта("export.adapter", НСтр("ru='Автоматическая шапка поддержана для справочников, документов, ПВХ и планов счетов. Для других поддержанных видов используйте запрос.'"));
    КонецЕсли;
КонецПроцедуры
Функция ИменаИсходныхТЧПравила(ПравилаJSON, Идентификатор) Экспорт
    Правило = ПравилоПоИдентификатору(ЗначениеИзJSON(ПравилаJSON), Идентификатор); Имена = Новый Массив;
    Если Поле(Поле(Правило, "identity"), "kind") <> "sourceReference" Тогда Возврат Имена; КонецЕсли;
    Попытка
        Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType"));
        Для Каждого Часть Из Описание.ТабличныеЧасти Цикл Имена.Добавить(Часть.Имя); КонецЦикла;
    Исключение Если СтрНайти(ОписаниеОшибки(), "UDE_CONTRACT:") = 0 Тогда ВызватьИсключение; КонецЕсли; КонецПопытки;
    Возврат Имена;
КонецФункции
Функция КартаПолейАвтоматическойТЧ(Правило, Набор)
    Часть = ОписаниеАвтоматическойТЧ(Правило, Набор); Карта = Новый Соответствие;
    Для Каждого Пара Из Поле(Набор, "columnMappings", Новый Соответствие) Цикл
        Если Не АктивнаЯвнаяСвязьНабора(Правило, Набор, Пара.Значение) Тогда Продолжить; КонецЕсли;
        Если Часть.Реквизиты.Найти(Пара.Ключ) = Неопределено Тогда ОшибкаКонтракта("tablepart.field", НСтр("ru='Исходное поле табличной части отсутствует.'")); КонецЕсли;
        Карта.Вставить(Пара.Ключ, Пара.Значение);
    КонецЦикла;
    Возврат Карта;
КонецФункции
Процедура ДополнитьСхемуАвтоматическихТЧ(Схема, Правило)
    Для Каждого ОписаниеОбъекта Из Схема.objects Цикл
        Если Поле(ОписаниеОбъекта, "name") <> Поле(Правило, "sourceType") Тогда Продолжить; КонецЕсли;
        Для Каждого Набор Из Поле(Правило, "datasets") Цикл
            Если Поле(Набор, "role") <> "tablePart" Или Поле(Набор, "provider") <> "auto" Или Поле(Набор, "completeness") = "absent" Тогда Продолжить; КонецЕсли;
            Часть = ОписаниеАвтоматическойТЧ(Правило, Набор); ПоляЧасти = Новый Массив;
            Для Каждого Пара Из КартаПолейАвтоматическойТЧ(Правило, Набор) Цикл
                ОписаниеПоля = ОписаниеПоляВыгрузки(Часть.Реквизиты.Найти(Пара.Ключ), Ложь); ОписаниеПоля.name = Пара.Значение; ПоляЧасти.Добавить(ОписаниеПоля);
            КонецЦикла;
            НовыеЧасти = Новый Массив;
            Для Каждого Прежняя Из Поле(ОписаниеОбъекта, "tableParts") Цикл Если Поле(Прежняя, "name") <> Поле(Набор, "name") Тогда НовыеЧасти.Добавить(Прежняя); КонецЕсли; КонецЦикла;
            НовыеЧасти.Добавить(Новый Структура("name,fields", Поле(Набор, "name"), ПоляЧасти)); ОписаниеОбъекта.Вставить("tableParts", НовыеЧасти);
        КонецЦикла;
    КонецЦикла;
КонецПроцедуры
Функция ПрочитатьАвтоСтрокиСостава(Задание, ПланПравила, Задача, Владельцы)
    Результат = Новый Соответствие;
    Если Владельцы.Количество() = 0 Тогда Возврат Результат; КонецЕсли;
    Правило = ПланПравила.rule;
    Набор = Задача.dataset;
    Если Задача.role = "tablePart" Тогда
        ИмяТаблицы = Поле(Правило, "sourceType") + "." + ОписаниеАвтоматическойТЧ(Правило, Набор).Имя;
        ИмяВладельца = "Ссылка";
        ФазаЗамера = "autoTableQuery";
    Иначе
        МД = ОписаниеАвтоматическогоРБ(Правило, Набор);
        Контракт = ЦелевоеОписаниеНабора(Задание.rules, Правило, Набор);
        Если Поле(Поле(Поле(Контракт, "specialProperties"), "correspondence"), "value") <> МД.Корреспонденция Тогда
            ОшибкаКонтракта("accounting.auto.mode", НСтр("ru='Режим корреспонденции автоматического источника отличается от цели.'"));
        КонецЕсли;
        ИмяТаблицы = МД.ПолноеИмя();
        Если МД.ПланСчетов.МаксКоличествоСубконто > 0 Тогда ИмяТаблицы = ИмяТаблицы + ".ДвиженияССубконто"; КонецЕсли;
        ИмяВладельца = "Регистратор";
        ФазаЗамера = "autoAccountingQuery";
    КонецЕсли;
    Проекция = МассивИзОдногоЗначения("Данные." + ИмяВладельца + " КАК Владелец");
    Для Номер = 0 По Задача.fields.Количество() - 1 Цикл
        ИмяКолонки = Задача.fields[Номер].column;
        Если Задача.role = "registerSet" И СтрРазделить("Регистратор,НомерСтроки,МоментВремени", ",").Найти(ИмяКолонки) <> Неопределено Тогда
            ОшибкаКонтракта("accounting.auto.service", НСтр("ru='Служебное поле регистра не является обычным назначением.'"));
        КонецЕсли;
        Проекция.Добавить("Данные." + ИмяКолонки + " КАК П" + XMLСтрока(Номер));
        Если Задача.role = "registerSet" И ЭтоПозиционноеПолеСубконто(ИмяКолонки) И Лев(ИмяКолонки, 8) = "Субконто" Тогда
            Проекция.Добавить("Данные.Вид" + ИмяКолонки + " КАК Вид" + XMLСтрока(Номер));
        КонецЕсли;
    КонецЦикла;
    Запрос = Новый Запрос("ВЫБРАТЬ " + СтрСоединить(Проекция, ",") + " ИЗ " + ИмяТаблицы + " КАК Данные"
        + " ГДЕ Данные." + ИмяВладельца + " В (&Владельцы) УПОРЯДОЧИТЬ ПО Данные." + ИмяВладельца + ", Данные.НомерСтроки");
    Запрос.УстановитьПараметр("Владельцы", Владельцы);
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Выборка = Запрос.Выполнить().Выбрать();
    УчестьЗамерПодготовки(Задание, ФазаЗамера, Начало, Задача.ruleId, Поле(Набор, "name"), Владельцы.Количество());
    Пока Выборка.Следующий() Цикл
        Поля = Новый Соответствие;
        Для Номер = 0 По Задача.fields.Количество() - 1 Цикл
            ПолеЗаписи = Задача.fields[Номер];
            Значение = Выборка["П" + XMLСтрока(Номер)];
            Если Задача.role = "registerSet" И Значение = Null И ЭтоПозиционноеПолеСубконто(ПолеЗаписи.column) Тогда
                Описание = ПолеЗаписи.contract;
                Если Лев(ПолеЗаписи.column, 8) = "Субконто" Тогда
                    Значение = Неопределено;
                Иначе
                    Типы = Поле(Описание, "types");
                    Если Типы.Количество() = 1 Тогда Значение = ЗначениеПараметраИсточника(Новый Структура("kind,type", "EmptyRef", Типы[0])); КонецЕсли;
                КонецЕсли;
            КонецЕсли;
            ПустаяАналитика = Ложь;
            Если Задача.role = "registerSet" И ЭтоПозиционноеПолеСубконто(ПолеЗаписи.column)
                И Лев(ПолеЗаписи.column, 8) = "Субконто" И Значение = Неопределено Тогда
                Вид = Выборка["Вид" + XMLСтрока(Номер)];
                ПустаяАналитика = Вид = Null Или Вид.Пустая();
            КонецЕсли;
            Поля.Вставить(ПолеЗаписи.name, ПодготовитьПолеСостава(Задание, Задача, ПолеЗаписи, Значение, ПустаяАналитика));
        КонецЦикла;
        Ключ = XMLСтрока(Выборка.Владелец.УникальныйИдентификатор());
        Строки = Результат.Получить(Ключ);
        Если Строки = Неопределено Тогда
            Строки = Новый Массив;
            Результат.Вставить(Ключ, Строки);
        КонецЕсли;
        Строки.Добавить(Поля);
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция СнимокДиагностикиПроекта(Таблица) Экспорт
    Строки = Новый Массив;
    Для Каждого СтрокаТаблицы Из Таблица Цикл
        Данные = Новый Соответствие;
        Для Каждого Колонка Из Таблица.Колонки Цикл Данные.Вставить(Колонка.Имя, СтрокаТаблицы[Колонка.Имя]); КонецЦикла;
        Строки.Добавить(Данные);
    КонецЦикла;
    Возврат JSONИзЗначения(Строки);
КонецФункции
Функция КлючКонтекстаДиагностики(Корень, Приемник, Схема) Экспорт
    Возврат ХешЗначенияЗагрузки(Новый Структура("root,target,schema", Корень, Приемник, Схема));
КонецФункции
Функция ДиагностикаИзСнимкаПроекта(Текст) Экспорт
    Таблица = ПустаяДиагностикаПроекта();
    Если ПустаяСтрока(Текст) Тогда Возврат Таблица; КонецЕсли;
    Для Каждого Данные Из ЗначениеИзJSON(Текст) Цикл
        СтрокаТаблицы = Таблица.Добавить();
        Для Каждого Колонка Из Таблица.Колонки Цикл СтрокаТаблицы[Колонка.Имя] = Поле(Данные, Колонка.Имя, ""); КонецЦикла;
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ДобавитьСнимокДиагностики(Таблица, Текст) Экспорт
    Для Каждого Данные Из ДиагностикаИзСнимкаПроекта(Текст) Цикл
        СтрокаТаблицы = Таблица.Добавить();
        Для Каждого Колонка Из Таблица.Колонки Цикл СтрокаТаблицы[Колонка.Имя] = Данные[Колонка.Имя]; КонецЦикла;
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ПроверитьПравилаАдресно(Корень, ИмяНабора, ПравилаJSON, Идентификатор) Экспорт
    Если ПустаяСтрока(Идентификатор) Тогда ОшибкаКонтракта("diagnostics.rule", НСтр("ru='Выберите правило для проверки.'")); КонецЕсли;
    Проверяемые = Новый Соответствие; Проверяемые.Вставить(Идентификатор, Истина);
    Возврат ПроверитьПравилаПроекта(Корень, ИмяНабора, ПравилаJSON, Проверяемые, Ложь);
КонецФункции
Функция ПроверитьПравилаВручную(Корень, ИмяНабора, ПравилаJSON) Экспорт
    Возврат ПроверитьПравилаПроекта(Корень, ИмяНабора, ПравилаJSON, Неопределено, Ложь);
КонецФункции
Функция МассивИзДвухЗначенийПроекта(Первое, Второе)
    Результат = МассивИзОдногоЗначения(Первое); Результат.Добавить(Второе); Возврат Результат;
КонецФункции
Функция КаталогПакетовПроекта(Корень, Приемник) Экспорт
    Возврат ПутьВПроекте(Корень, СегментыПутиПроекта("Packages/" + ПроверенныйUUIDПроекта(Приемник)));
КонецФункции
Функция ХешКонфигурацииСхемы054() Экспорт
    Возврат ХешЗначенияЗагрузки(СведенияОКонфигурацииВыгрузки());
КонецФункции
Процедура ПроверитьРучнуюЦельЗагрузки(Проекция, Ключ, Ссылка)
    Номер = Проекция.keys.Получить(Ключ);
    Если Номер = Неопределено Тогда ОшибкаКонтракта("load.manual", НСтр("ru='Строка не принадлежит текущему плану.'")); КонецЕсли;
    Строка = Проекция.rows[Номер]; Объект = Ссылка.ПолучитьОбъект();
    Если Объект = Неопределено Или Объект.Метаданные().ПолноеИмя() <> Строка.ТипПриемника Тогда ОшибкаКонтракта("load.manual", НСтр("ru='Цель отсутствует либо имеет другой тип.'")); КонецЕсли;
    Признаки = Проекция.traits054.Получить(Ключ);
    Если ПрименимоСтандартноеПолеВыгрузки(Объект.Метаданные(), "ЭтоГруппа") И Объект.ЭтоГруппа <> Признаки.group Тогда ОшибкаКонтракта("match.group", НСтр("ru='Вид цели не совпадает с видом источника: группа или элемент.'")); КонецЕсли;
    Для Каждого Имя Из СтрРазделить("Владелец,Родитель", ",") Цикл
        Исходная = Поле(Признаки.fields, Имя);
        Если Поле(Исходная, "kind", "") <> "Ref" Тогда Продолжить; КонецЕсли;
        НомерСвязи = Проекция.keys.Получить(КлючСсылкиСопоставления(Исходная));
        Если НомерСвязи = Неопределено Тогда ОшибкаКонтракта("load.manual.structure", НСтр("ru='Сначала сопоставьте владельца или родителя и пересчитайте план.'")); КонецЕсли;
        Связь = Проекция.rows[НомерСвязи]; UUIDСвязи = ?(ПустаяСтрока(Связь.РучнойUUID), Связь.UUIDПриемника, Связь.РучнойUUID);
        Если ПустаяСтрока(UUIDСвязи) Тогда ОшибкаКонтракта("load.manual.structure", НСтр("ru='Владелец или родитель ещё не сопоставлен.'")); КонецЕсли;
        Если Объект[Имя] <> СсылкаНазначенияЗагрузки(Новый Структура("type,uuid", Связь.ТипПриемника, UUIDСвязи)) Тогда ОшибкаКонтракта("load.manual.structure", НСтр("ru='Владелец или родитель выбранной цели не соответствует сопоставлению.'")); КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Функция КандидатыРучногоСопоставления(Проекция, Ключ, Поиск = "", Смещение = 0) Экспорт
    Номер = Проекция.keys.Получить(Ключ);
    Если Номер = Неопределено Тогда ОшибкаКонтракта("load.manual", НСтр("ru='Строка не принадлежит плану.'")); КонецЕсли;
    ТипЦели = Проекция.rows[Номер].ТипПриемника;
    Если Лев(ТипЦели, 11) <> "Справочник." Тогда ОшибкаКонтракта("load.manual.selector", НСтр("ru='Универсальный выбор поддерживает справочники. Для остальных типов используйте штатный выбор или UUID.'")); КонецЕсли;
    Описание = ОписаниеСсылочногоТипаВыгрузки(ТипЦели); Группы = ПрименимоСтандартноеПолеВыгрузки(Описание, "ЭтоГруппа");
    Признаки = Проекция.traits054.Получить(Ключ);
    Если ТипЗнч(Смещение) <> Тип("Число") Или Смещение < 0 Или Смещение > 100000 Или Смещение <> Цел(Смещение) Тогда ОшибкаКонтракта("load.page", НСтр("ru='Недопустимое смещение. Уточните начало наименования и повторите поиск.'")); КонецЕсли;
    Текст = "ВЫБРАТЬ ПЕРВЫЕ " + Формат(Смещение + 51, "ЧГ=0") + " Ссылка, ПРЕДСТАВЛЕНИЕ(Ссылка) КАК Представление ИЗ " + Описание.ПолноеИмя() + " ГДЕ Наименование ПОДОБНО &Поиск СПЕЦСИМВОЛ ""~""";
    Если Группы Тогда Текст = Текст + " И ЭтоГруппа = &Группа"; КонецЕсли;
    Текст = Текст + " УПОРЯДОЧИТЬ ПО Ссылка";
    Запрос = Новый Запрос(Текст);
    Поиск = Лев(Поиск, 100);
    Для Каждого СимволПоиска Из СтрРазделить("~,%,_,[", ",") Цикл Поиск = СтрЗаменить(Поиск, СимволПоиска, "~" + СимволПоиска); КонецЦикла;
    Запрос.УстановитьПараметр("Поиск", Поиск + "%"); Запрос.УстановитьПараметр("Группа", Признаки.group);
    Результат = Новый Массив; Выборка = Запрос.Выполнить().Выбрать(); Далее = Ложь; Пропущено = 0;
    Пока Выборка.Следующий() Цикл
        Если Пропущено < Смещение Тогда Пропущено = Пропущено + 1; Продолжить; КонецЕсли;
        Если Результат.Количество() = 50 Тогда Далее = Истина; Прервать; КонецЕсли;
        Результат.Добавить(Новый Структура("id,presentation,state", Строка(Выборка.Ссылка.УникальныйИдентификатор()), Выборка.Представление, ?(Признаки.group, "Группа", "Элемент")));
    КонецЦикла;
    Возврат Новый Структура("rows,more", Результат, Далее);
КонецФункции
Процедура ПрогрессСхемы054(Контекст, Фаза, Завершено)
    Если Контекст = Неопределено Тогда Возврат; КонецЕсли;
    Если ОстановкаЗагрузкиЗапрошена(Контекст) Тогда ОшибкаКонтракта("load.stopped", НСтр("ru='Формирование схемы остановлено. Предыдущая схема сохранена.'")); КонецЕсли;
    СообщитьПрогрессФонаБСП(Контекст, Фаза, НСтр("ru='Формирование схемы метаданных.'"), Завершено);
КонецПроцедуры
Процедура ЗафиксироватьОкончаниеОперацииПодготовки(Ядро)
    Если СтрРазделить("ready,done,failed,stopped", ",").Найти(Ядро.phase) = Неопределено Тогда Возврат; КонецЕсли;
    ИмяОкончания = ?(ЕстьПоле(Ядро, "publicationStartedAt"), "publicationFinishedAt", "preparationFinishedAt");
    Если Не ЕстьПоле(Ядро, ИмяОкончания) Тогда Ядро.Вставить(ИмяОкончания, ТекущаяУниверсальнаяДата()); КонецЕсли;
КонецПроцедуры
Функция СекундыОперацииПодготовки(Ядро) Экспорт
    ЗафиксироватьОкончаниеОперацииПодготовки(Ядро);
    Публикация = ЕстьПоле(Ядро, "publicationStartedAt");
    Начало = Поле(Ядро, ?(Публикация, "publicationStartedAt", "startedAt"), ТекущаяУниверсальнаяДата());
    Окончание = Поле(Ядро, ?(Публикация, "publicationFinishedAt", "preparationFinishedAt"), ТекущаяУниверсальнаяДата());
    Возврат Макс(0, Окончание - Начало);
КонецФункции
Функция ВариантыПравилаСсылкиПоля(ПравилаJSON, Идентификатор, ДокументJSON, ИмяНабора, ИмяИсточника, ИмяЦели, Корень = "") Экспорт
    Результат = Новый Структура("Доступно,Варианты", Ложь, Новый СписокЗначений);
    Результат.Варианты.Добавить("", "Автоматически");
    Если ИмяЦели = "Ссылка" Тогда Результат.Варианты.Очистить(); Возврат Результат; КонецЕсли;
    Если ПустаяСтрока(ИмяЦели) Тогда Возврат Результат; КонецЕсли;
    Правила = ПравилаРедактораИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Набор = НаборПравилаЗапроса(Правила, Идентификатор, ИмяНабора);
    Цель = ЦелевоеОписаниеНабора(Правила, Правило, Набор, СхемаРедактораИзJSON(ДокументJSON));
    Если Цель = Неопределено Тогда Возврат Результат; КонецЕсли;
    ОписаниеЦели = ОписаниеПоляСхемы(Цель, ИмяЦели); ТипыЦели = Поле(Поле(ОписаниеЦели, "type"), "types");
    Если Поле(Набор, "provider") = "query" Тогда Описания = Поле(Поле(Набор, "resultDescription"), "columns", Новый Массив);
    Иначе
        Источник = ОписаниеОбъектаСхемыЦели(Поле(Правило, "sourceType")); Описания = Поле(Источник, "fields");
        Если Поле(Набор, "role") = "tablePart" Тогда
            Описания = Новый Массив;
            Для Каждого Часть Из Поле(Источник, "tableParts") Цикл Если Поле(Часть, "name") = Поле(Набор, "sourceName", ИмяНабора) Тогда Описания = Поле(Часть, "fields"); КонецЕсли; КонецЦикла;
        КонецЕсли;
    КонецЕсли;
    ТипыИсточника = Новый Массив;
    Для Каждого Описание Из Описания Цикл Если Поле(Описание, "name") = ИмяИсточника Тогда ТипыИсточника = Поле(Поле(Описание, "type"), "types"); КонецЕсли; КонецЦикла;
    Для Каждого Связь Из Поле(Набор, "referenceMappings", Новый Соответствие) Цикл
        Если Поле(Связь.Значение, "column") = ИмяИсточника Тогда ТипыИсточника = МассивИзОдногоЗначения(Поле(ПравилоПоИдентификатору(Правила, Поле(Связь.Значение, "ruleId")), "sourceType")); КонецЕсли;
    КонецЦикла;
    Для Каждого ТипИсточника Из ТипыИсточника Цикл
        Если СтрНайти(ТипИсточника, ".") > 0 И Лев(ТипИсточника, 11) <> "SystemEnum." И Лев(ТипИсточника, 13) <> "Перечисление." Тогда Результат.Доступно = Истина; КонецЕсли;
    КонецЦикла;
    Для Каждого Кандидат Из Поле(Правила, "objects") Цикл
        Если ТипыИсточника.Найти(Поле(Кандидат, "sourceType")) = Неопределено Или ТипыЦели.Найти(Поле(Кандидат, "targetType")) = Неопределено Тогда Продолжить; КонецЕсли;
        Результат.Доступно = Истина;
        Представление = Поле(Кандидат, "sourceType") + " → " + Поле(Кандидат, "targetType") + " [" + Лев(Поле(Кандидат, "ruleId"), 8) + "]";
        Если Не ПустаяСтрока(Корень) Тогда
            Имя = ИмяПравилаПроекта(Корень, Поле(Правила, "rulesId"), Поле(Кандидат, "ruleId"));
            Если Не ПустаяСтрока(Имя) Тогда Представление = Имя + " — " + Представление; КонецЕсли;
        КонецЕсли;
        Результат.Варианты.Добавить(Поле(Кандидат, "ruleId"), Представление);
    КонецЦикла;
    Если Не Результат.Доступно Тогда Результат.Варианты.Очистить(); КонецЕсли;
    // Удалённое правило не исчезает из самой настройки: его диагностирует проверка.
    Возврат Результат;
КонецФункции
Функция КодОшибкиПодготовки(Текст)
    Начало = СтрНайти(Текст, "UDE_CONTRACT: "); Если Начало = 0 Тогда Возврат ""; КонецЕсли;
    Остаток = Сред(Текст, Начало + СтрДлина("UDE_CONTRACT: ")); КонецКода = СтрНайти(Остаток, ":");
    Если КонецКода = 0 Тогда Возврат ""; КонецЕсли;
    Возврат Лев(Остаток, КонецКода - 1);
КонецФункции
Функция НезависимаяОшибкаПодготовки(Текст)
    Код = КодОшибкиПодготовки(Текст);
    Для Каждого Начало Из СтрРазделить("enum.,reference.,query.uuid,query.column,query.value,query.orphan,query.order,query.owner,export.dependency,query.dependency", ",") Цикл
        Если Лев(Код, СтрДлина(Начало)) = Начало Тогда Возврат Истина; КонецЕсли;
    КонецЦикла;
    Возврат Ложь;
КонецФункции
Процедура ЗарегистрироватьОшибкуПодготовки(Задание, Текст, Правило = "", Путь = "", Пример = "", Количество = 1)
    Если Не ЕстьПоле(Задание, "diagnostics") Тогда Задание.Вставить("diagnostics", Новый Массив); Задание.Вставить("errorCount", 0); КонецЕсли;
    Задание.errorCount = Задание.errorCount + Количество; Код = КодОшибкиПодготовки(Текст);
    // Пример различает отсутствующие тип/значение перечисления и ссылочные типы.
    Ключ = КаноническийКлюч(Новый Структура("code,rule,path,example", Код, Правило, Путь, Пример));
    Для Каждого Диагностика Из Задание.diagnostics Цикл
        Если Диагностика.key = Ключ Тогда Диагностика.count = Диагностика.count + Количество; Возврат; КонецЕсли;
    КонецЦикла;
    Если Задание.diagnostics.Количество() >= 1000 Тогда Возврат; КонецЕсли;
    Задание.diagnostics.Добавить(Новый Структура("key,code,rule,path,phase,level,count,description,example", Ключ, Код, Правило, Путь, "Фактические данные", "Ошибка", Количество, Лев(Текст, 2000), Лев(Пример, 250)));
КонецПроцедуры
Процедура ПроверитьПеречислениеПодготовки(Задание, Узел)
    Попытка ПроверитьФактическоеПеречисление(Узел, Задание.rules);
    Исключение
        Если Не НезависимаяОшибкаПодготовки(ОписаниеОшибки()) Тогда ВызватьИсключение; КонецЕсли;
        ЗарегистрироватьОшибкуПодготовки(Задание, ОписаниеОшибки(), Поле(Задание, "currentRule", ""), Поле(Задание, "currentPath", ""), Поле(Узел, "type", "") + "." + Поле(Узел, "name", ""));
    КонецПопытки;
КонецПроцедуры
Процедура ПроверитьДинамическиеЗначенияХарактеристик(МетаданныеСущности, Значения, Правила, Прежние = Неопределено, Шапка = Неопределено)
    Для Каждого Описание Из МетаданныеСущности.Реквизиты Цикл
        ПроверитьДинамическоеПолеХарактеристики(Описание, Значения, Правила, Прежние, МетаданныеСущности, Шапка);
    КонецЦикла;
    Вид = СтрРазделить(МетаданныеСущности.ПолноеИмя(), ".")[0];
    Если Вид = "РегистрСведений" Или Вид = "РегистрНакопления" Тогда
        Для Каждого Описание Из МетаданныеСущности.Измерения Цикл ПроверитьДинамическоеПолеХарактеристики(Описание, Значения, Правила, Прежние); КонецЦикла;
        Для Каждого Описание Из МетаданныеСущности.Ресурсы Цикл ПроверитьДинамическоеПолеХарактеристики(Описание, Значения, Правила, Прежние); КонецЦикла;
    КонецЕсли;
КонецПроцедуры
Процедура ПроверитьДинамическоеПолеХарактеристики(Описание, Значения, Правила, Прежние, МетаданныеСущности = Неопределено, Шапка = Неопределено)
    Связь = Описание.СвязьПоТипу; Путь = Связь.ПутьКДанным;
    Если ПустаяСтрока(Путь) Тогда Возврат; КонецЕсли;
    Имя = Описание.Имя;
    Части = СтрРазделить(Путь, "."); ИзШапки = Ложь;
    ЭтоСтрока = МетаданныеСущности <> Неопределено И СтрРазделить(МетаданныеСущности.ПолноеИмя(), ".").Количество() > 2;
    Если ЭтоСтрока И Части.Количество() = 2 И Части[0] = МетаданныеСущности.Имя Тогда
        Путь = Части[1]; Части = СтрРазделить(Путь, ".");
    ИначеЕсли ЭтоСтрока И Части.Количество() = 1 Тогда ИзШапки = Истина;
    КонецЕсли;
    Если Части.Количество() <> 1 Тогда
        Если Значения.Количество() = 0 Тогда Возврат; КонецЕсли;
        ОшибкаКонтракта("load.dynamic.link", СтрШаблон(НСтр("ru='Динамическая связь поля %1 (%2) не поддержана. Значение не проверяется по предположению о названии поля.'"), Имя, Путь));
    КонецЕсли;
    // Проверяется и смена характеристики при сохранении прежнего значения.
    Если Не ЕстьПоле(Значения, Имя) И Не ЕстьПоле(Значения, Путь) И Не ИзШапки Тогда Возврат; КонецЕсли;
    УзелХарактеристики = ?(ИзШапки, Поле(Шапка, Путь), Поле(Значения, Путь, Поле(Прежние, Путь)));
    УзелЗначения = Поле(Значения, Имя, Поле(Прежние, Имя));
    Если УзелХарактеристики = Неопределено Или УзелЗначения = Неопределено Тогда ОшибкаКонтракта("load.dynamic.missing", НСтр("ru='Для проверки динамического типа нужны характеристика и фактическое значение.'")); КонецЕсли;
    Характеристика = ЗначениеНазначенияЗаписи(УзелХарактеристики, Правила);
    Если Связь.ЭлементСвязи > 0 Тогда
        МДСчета = Метаданные.НайтиПоТипу(ТипЗнч(Характеристика));
        Если МДСчета = Неопределено Или СтрРазделить(МДСчета.ПолноеИмя(), ".")[0] <> "ПланСчетов" Тогда ОшибкаКонтракта("load.dynamic.account", НСтр("ru='ЭлементСвязи требует существующий счёт, а не произвольное значение.'")); КонецЕсли;
        Если Характеристика.Пустая() Тогда ОшибкаКонтракта("load.dynamic.account", НСтр("ru='Для динамического типа по счёту требуется непустая ссылка.'")); КонецЕсли;
        ОбъектСчета = Характеристика.ПолучитьОбъект();
        Если ОбъектСчета = Неопределено Или Связь.ЭлементСвязи > ОбъектСчета.ВидыСубконто.Количество() Тогда ОшибкаКонтракта("load.dynamic.account.kind", НСтр("ru='В целевом счёте отсутствует вид субконто, заданный действительной связью по типу.'")); КонецЕсли;
        Характеристика = ОбъектСчета.ВидыСубконто[Связь.ЭлементСвязи - 1].ВидСубконто;
    КонецЕсли;
    МДХарактеристики = Метаданные.НайтиПоТипу(ТипЗнч(Характеристика));
    Если МДХарактеристики = Неопределено Тогда ОшибкаКонтракта("load.dynamic.characteristic", НСтр("ru='Не определён тип характеристики динамического поля.'")); КонецЕсли;
    Если Не ТолькоСопоставлениеСтруктурыУчета(МДХарактеристики.ПолноеИмя()) Или СтрРазделить(МДХарактеристики.ПолноеИмя(), ".")[0] <> "ПланВидовХарактеристик" Тогда ОшибкаКонтракта("load.dynamic.characteristic", НСтр("ru='Связь динамического поля не указывает на ПВХ. Автоматическое угадывание типа запрещено.'")); КонецЕсли;
    Если Характеристика.Пустая() Или Характеристика.ПолучитьОбъект() = Неопределено Тогда ОшибкаКонтракта("load.dynamic.characteristic", НСтр("ru='Целевая характеристика отсутствует; создание ПВХ запрещено.'")); КонецЕсли;
    ТипЗначения = Характеристика.ТипЗначения;
    Если ТипЗначения.Типы().Количество() = 0 Тогда ОшибкаКонтракта("load.dynamic.type", НСтр("ru='ТипЗначения целевой характеристики не определён.'")); КонецЕсли;
    ПроверитьЗначениеПоляЦели(Новый Структура("Тип", ТипЗначения), ЗначениеНазначенияЗаписи(УзелЗначения, Правила));
КонецПроцедуры
Функция КонтекстШапкиДинамическихСвязей(Операция)
    Результат = Новый Соответствие;
    Для Каждого Пара Из Поле(Операция.before, "fields", Новый Соответствие) Цикл Результат.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
    Для Каждого Пара Из Операция.after Цикл Результат.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
    Возврат Результат;
КонецФункции
Процедура ДополнитьИменаДинамическихСвязей(Имена, Описание)
    Коллекции = Новый Массив; Коллекции.Добавить(Описание.Реквизиты);
    Для Каждого ТЧ Из Описание.ТабличныеЧасти Цикл Коллекции.Добавить(ТЧ.Реквизиты); КонецЦикла;
    Для Каждого Коллекция Из Коллекции Цикл
        Для Каждого ПолеМД Из Коллекция Цикл
            Путь = ПолеМД.СвязьПоТипу.ПутьКДанным;
            Если ПустаяСтрока(Путь) Или СтрРазделить(Путь, ".").Количество() <> 1 Тогда Продолжить; КонецЕсли;
            Если ПолеАвтовыгрузки(Описание, Путь) <> Неопределено И Имена.Найти(Путь) = Неопределено Тогда Имена.Добавить(Путь); КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Для Каждого ПолеМД Из Описание.Реквизиты Цикл
        Путь = ПолеМД.СвязьПоТипу.ПутьКДанным;
        Если Не ПустаяСтрока(Путь) И Имена.Найти(Путь) <> Неопределено И Имена.Найти(ПолеМД.Имя) = Неопределено Тогда Имена.Добавить(ПолеМД.Имя); КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Функция КонтекстОграниченийПолей(Правила, Правило, Набор, ПоляЦели, ОписанияИсточника = Неопределено, ЦельРегистра = Неопределено) Экспорт
    Если ОписанияИсточника = Неопределено Тогда ОписанияИсточника = ОписанияПолейИсточникаНабора(Правило, Набор); КонецЕсли;
    Группы = ГруппыПоПолюРедактора(ОписанияИсточника, "name");
    КлючиРегистра = Новый Массив;
    Если Поле(Набор, "role") = "independentRegister" Тогда
        Если ЦельРегистра = Неопределено Тогда ЦельРегистра = ЦелевоеОписаниеНабора(Правила, Правило, Набор); КонецЕсли;
        КлючиРегистра = Поле(ЦельРегистра, "keyFields", Новый Массив);
    КонецЕсли;
    Возврат Новый Структура("sources,targets,links,keyFields,typeTargets", Группы, ИндексПоПолюРедактора(ПоляЦели, "name"),
        СвязиРедактораПоКолонкам(Набор), КлючиРегистра, Новый Соответствие);
КонецФункции
Функция ОграниченияПоляНабора(Правила, Правило, Набор, СтрокаПоля, ПоляЦели, ОписанияИсточника = Неопределено, Контекст = Неопределено) Экспорт
    Если Контекст = Неопределено Тогда Контекст = КонтекстОграниченийПолей(Правила, Правило, Набор, ПоляЦели, ОписанияИсточника); КонецЕсли;
    Результат = Новый Структура("ОбязательнаяПередача,МожноЗаписывать,Пояснение,МожноВыбиратьПравилоСсылки,СлужебноеПоле", Ложь, Ложь, "", Ложь, СлужебнаяКолонкаНабора(Набор, СтрокаПоля.Имя));
    ОписанияСтроки = Контекст.sources.Получить(СтрокаПоля.Имя);
    Если ОписанияСтроки = Неопределено Тогда ОписанияСтроки = Новый Массив; КонецЕсли;
    Для Каждого ОписаниеИсточника Из ОписанияСтроки Цикл
        Для Каждого ТипИсточника Из Поле(Поле(ОписаниеИсточника, "type"), "types") Цикл
            Если СтрНайти(ТипИсточника, ".") > 0 И Лев(ТипИсточника, 11) <> "SystemEnum." И Лев(ТипИсточника, 13) <> "Перечисление." Тогда Результат.МожноВыбиратьПравилоСсылки = Не Результат.СлужебноеПоле; КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Связь = Контекст.links.Получить(СтрокаПоля.Имя);
    Если Связь <> Неопределено Тогда Результат.МожноВыбиратьПравилоСсылки = Не Результат.СлужебноеПоле; КонецЕсли;
    ИмяЦели = СтрокаПоля.ЦелевоеПоле; Описание = Контекст.targets.Получить(ИмяЦели);
    Роль = Поле(Набор, "role"); Основной = Роль = "header" Или Роль = "independentRegister";
    Результат.ОбязательнаяПередача = СтрокаПоля.Стандартное Или (Основной И ПолеУчаствуетВКлючах(Правило, СтрокаПоля.ПолеКонтракта));
    Если Основной И (ИмяЦели = "Код" Или ИмяЦели = "Номер") И ПолитикаКодаЗагрузки(Правило) = "preserve" Тогда Результат.ОбязательнаяПередача = Истина; КонецЕсли;
    Если Роль = "independentRegister" Тогда
        Результат.ОбязательнаяПередача = Результат.ОбязательнаяПередача Или Контекст.keyFields.Найти(ИмяЦели) <> Неопределено;
    КонецЕсли;
    Если Описание <> Неопределено И Не Результат.СлужебноеПоле Тогда
        Результат.МожноЗаписывать = Не Поле(Описание, "readOnly", Ложь);
        Если ИмяЦели = "Проведен" И Роль = "header" Тогда Результат.МожноЗаписывать = Истина; КонецЕсли;
        Результат.МожноЗаписывать = Результат.МожноЗаписывать И СовместимоПолеРедактора(Правила, Правило, Набор, СтрокаПоля, Описание, ОписанияСтроки, Связь, Контекст.typeTargets);
    КонецЕсли;
    Если ИмяЦели = "ЭтоГруппа" Или ИмяЦели = "Ссылка" Тогда Результат.МожноЗаписывать = Ложь; КонецЕсли;
    Если Роль = "registerSet" И СтрРазделить("Регистратор,НомерСтроки", ",").Найти(ИмяЦели) <> Неопределено Тогда Результат.МожноЗаписывать = Ложь; КонецЕсли;
    Если ИмяЦели = "ЭтоГруппа" Тогда Результат.ОбязательнаяПередача = Истина; Результат.Пояснение = НСтр("ru='Определяет создание группы или элемента; напрямую не записывается.'");
    ИначеЕсли ИмяЦели = "Проведен" Тогда Результат.Пояснение = НСтр("ru='Специальный флаг; запись документа без прикладного проведения.'");
    ИначеЕсли ИмяЦели = "Код" Или ИмяЦели = "Номер" Тогда Результат.Пояснение = НСтр("ru='Создание — по политике кода/номера; флажок записи управляет обновлением.'");
    ИначеЕсли Не Результат.МожноЗаписывать Тогда Результат.Пояснение = НСтр("ru='Обычная запись недоступна: служебное, отсутствующее либо несовместимое поле.'"); КонецЕсли;
    Если Результат.ОбязательнаяПередача Тогда Результат.Пояснение = НСтр("ru='Обязательная выгрузка. '") + Результат.Пояснение; КонецЕсли;
    Возврат Результат;
КонецФункции
Функция СовместимоПолеРедактора(Правила, Правило, Набор, СтрокаПоля, Цель, ОписанияСтроки, Связь, НазначенияРедактора)
    Для Каждого Описание Из ОписанияСтроки Цикл
        ТипИсточника = ОписаниеКолонкиДляЦелевогоПоля(Поле(Описание, "type"), Поле(Цель, "type"));
        Если Связь <> Неопределено Тогда
            ПравилоСвязи = ПравилоПоИдентификатору(Правила, Поле(Связь.mapping, "ruleId"));
            ТипИсточника.Вставить("types", МассивИзОдногоЗначения(Поле(ПравилоСвязи, "sourceType")));
        КонецЕсли;
        Возврат ПустаяСтрока(ДиагностикаТиповПроекта(ТипИсточника, Поле(Цель, "type"), Правила, СтрокаПоля.ПравилоСсылки, НазначенияРедактора));
    КонецЦикла;
    // Без нового описания разрешено сохранить прежний корректный флажок,
    // но его изменение потребует предпросмотра в сервисе применения полей.
    Для Каждого Настройка Из Поле(?(Поле(Набор, "role") = "header", Правило, Набор), "fields", Новый Массив) Цикл
        Если Поле(Настройка, "source") = СтрокаПоля.ПолеКонтракта И Поле(Настройка, "target") = СтрокаПоля.ЦелевоеПоле Тогда Возврат Поле(Настройка, "write"); КонецЕсли;
    КонецЦикла;
    Возврат Ложь;
КонецФункции
Функция МассовыеФлажкиНабора(ПравилаJSON, Идентификатор, ДокументJSON, ИмяНабора, Таблица, Флаг, ЗначениеФлага, Индексы = Неопределено) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор); Набор = НаборПравилаЗапроса(Правила, Идентификатор, ИмяНабора);
    ПоляЦели = ЦелевыеПоляНабораПроекта(ПравилаJSON, Идентификатор, ДокументJSON, ИмяНабора); Пропущено = 0;
    Если Флаг <> "Выгружать" И Флаг <> "Записывать" Тогда ОшибкаКонтракта("editor.flag", НСтр("ru='Недопустимая операция над полем.'")); КонецЕсли;
    Контекст = КонтекстОграниченийПолей(Правила, Правило, Набор, ПоляЦели);
    Для Индекс = 0 По Таблица.Количество() - 1 Цикл
        Если Индексы <> Неопределено И Индексы.Найти(Индекс) = Неопределено Тогда Продолжить; КонецЕсли;
        СтрокаПоля = Таблица[Индекс]; Ограничения = ОграниченияПоляНабора(Правила, Правило, Набор, СтрокаПоля, ПоляЦели, , Контекст);
        Если (Флаг = "Выгружать" И Не ЗначениеФлага И Ограничения.ОбязательнаяПередача)
            Или (Флаг = "Записывать" И ЗначениеФлага И Не Ограничения.МожноЗаписывать)
            Или СлужебнаяКолонкаНабора(Набор, СтрокаПоля.Имя) Тогда Пропущено = Пропущено + 1; Продолжить; КонецЕсли;
        СтрокаПоля[Флаг] = ЗначениеФлага;
        Если Флаг = "Записывать" И ЗначениеФлага Тогда СтрокаПоля.Выгружать = Истина;
        ИначеЕсли Флаг = "Выгружать" И Не ЗначениеФлага Тогда СтрокаПоля.Записывать = Ложь; КонецЕсли;
    КонецЦикла;
    Возврат СтрШаблон(НСтр("ru='Пропущено строк: %1. Обязательные поля и запреты записи сохранены.'"), Пропущено);
КонецФункции
Процедура ПроверитьФлажкиТаблицыНабора(Правила, Правило, Набор, Таблица, Цель)
    ПоляЦели = Поле(Цель, "fields", Новый Массив);
    Контекст = КонтекстОграниченийПолей(Правила, Правило, Набор, ПоляЦели, , Цель);
    Для Каждого СтрокаПоля Из Таблица Цикл
        Ограничения = ОграниченияПоляНабора(Правила, Правило, Набор, СтрокаПоля, ПоляЦели, , Контекст);
        Если (Ограничения.ОбязательнаяПередача И Не СтрокаПоля.Выгружать)
            Или (СтрокаПоля.Записывать И (Не СтрокаПоля.Выгружать Или Не Ограничения.МожноЗаписывать)) Тогда
            ОшибкаКонтракта("editor.field." + СтрокаПоля.Имя, НСтр("ru='Флажки поля противоречат обязательной передаче или допустимости записи.'"));
        КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Функция ОписанияПолейИсточникаНабора(Правило, Набор) Экспорт
    Если Поле(Набор, "provider") = "query" Тогда Описания = Поле(Поле(Набор, "resultDescription"), "columns", Новый Массив);
    Иначе
        Источник = ОписаниеОбъектаСхемыЦели(Поле(Правило, "sourceType")); Описания = Поле(Источник, "fields");
        Если Поле(Набор, "role") = "tablePart" Тогда
            Описания = Новый Массив;
            Для Каждого Часть Из Поле(Источник, "tableParts") Цикл Если Поле(Часть, "name") = Поле(Набор, "sourceName", Поле(Набор, "name")) Тогда Описания = Поле(Часть, "fields"); КонецЕсли; КонецЦикла;
        КонецЕсли;
    КонецЕсли;
    Возврат Описания;
КонецФункции
Процедура ИсключитьНеиспользованныеБухгалтерскиеЗависимости(План)
    ЕстьПотеря = Ложь;
    Для Каждого Операция Из План.operations Цикл
        Совместимость = Поле(Операция, "accountingCompatibility");
        Если Поле(Совместимость, "status", "") <> "confirmed" Тогда Продолжить; КонецЕсли;
        Для Каждого Различие Из Поле(Совместимость, "differences") Цикл
            Если Поле(Различие, "kind") = "removeKind" Или Поле(Различие, "kind") = "removeAccountingFlag" Тогда ЕстьПотеря = Истина; КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Если Не ЕстьПотеря Тогда Возврат; КонецЕсли;
    Индекс = ИндексОперацийЗагрузки(План); Достигнутые = Новый Соответствие; Очередь = Новый Массив;
    Для Каждого Операция Из План.operations Цикл
        ДобавитьЗависимостиНаборовNext(План, Операция, Операция.after);
        ДобавитьЗависимостиНаборовNext(План, Операция, Поле(Операция, "sets", Новый Массив));
        Если Поле(Операция.rule, "selection", "explicit") <> "fullDependency" Или Поле(Операция, "kind", "") = "constant" Или Поле(Операция, "kind", "") = "independent" Тогда Очередь.Добавить(Операция.key); КонецЕсли;
    КонецЦикла;
    Номер = 0;
    Пока Номер < Очередь.Количество() Цикл
        Ключ = Очередь[Номер]; Номер = Номер + 1;
        Если ЕстьПоле(Достигнутые, Ключ) Тогда Продолжить; КонецЕсли;
        Достигнутые.Вставить(Ключ, Истина); Операция = Индекс.Получить(Ключ);
        Если Операция = Неопределено Тогда Продолжить; КонецЕсли;
        Для Каждого Зависимость Из Операция.dependencies Цикл Очередь.Добавить(Зависимость); КонецЦикла;
        Если Поле(Операция, "accountingCompatibility") <> Неопределено Тогда УчестьИсходныеСсылкиДостижимости(Поле(Поле(Операция, "sourcePayload"), "subcontoKinds", Новый Массив), План.rules, Очередь); КонецЕсли;
        Для Каждого КлючПоиска Из Поле(Операция.rule, "matchKeys", Новый Массив) Цикл
            Для Каждого Имя Из КлючПоиска Цикл
                ЗначениеКлюча = Поле(Операция.sourceFields, Имя);
                Если ЗначениеКлюча = Неопределено Тогда
                    Для Каждого ПолеПравила Из Поле(Операция.rule, "fields", Новый Массив) Цикл
                        Если Поле(ПолеПравила, "source") = Имя Тогда ЗначениеКлюча = Поле(Операция.sourceFields, Поле(ПолеПравила, "target")); КонецЕсли;
                    КонецЦикла;
                КонецЕсли;
                УчестьИсходныеСсылкиДостижимости(ЗначениеКлюча, План.rules, Очередь);
            КонецЦикла;
        КонецЦикла;
        // Если корневая операция не подготовлена, её исходные данные нельзя считать подтверждённой потерей.
        Если Операция.action = "blocked" Тогда
            УчестьИсходныеСсылкиДостижимости(Операция.sourceFields, План.rules, Очередь);
            УчестьИсходныеСсылкиДостижимости(Поле(Операция, "sourcePayload"), План.rules, Очередь);
        КонецЕсли;
    КонецЦикла;
    Исключенные = Новый Соответствие;
    Для Каждого Операция Из План.operations Цикл
        Если Поле(Операция.rule, "selection", "explicit") <> "fullDependency" Или ЕстьПоле(Достигнутые, Операция.key) Тогда Продолжить; КонецЕсли;
        Операция.action = "skip"; Операция.after = Новый Соответствие; Операция.dependencies = Новый Массив;
        Операция.Вставить("sets", Новый Массив); Операция.Вставить("unusedAccountingDependency", Истина);
        Операция.reason = НСтр("ru='Зависимость нужна только исключённым после подтверждения бухгалтерским значениям. Прикладная запись не выполняется; общие зависимости и явно выбранные объекты сохраняются.'");
        Исключенные.Вставить(Операция.key, Истина);
    КонецЦикла;
    Номер = План.bindings.Количество() - 1;
    Пока Номер >= 0 Цикл
        Если ЕстьПоле(Исключенные, КлючСсылкиСопоставления(Поле(План.bindings[Номер], "source"))) Тогда План.bindings.Удалить(Номер); КонецЕсли;
        Номер = Номер - 1;
    КонецЦикла;
КонецПроцедуры
Процедура УчестьИсходныеСсылкиДостижимости(Значение, Правила, Очередь)
    Если ЭтоОбъектJSON(Значение) Тогда
        Если Поле(Значение, "kind", "") = "Ref" Тогда
            Очередь.Добавить(КлючСсылкиСопоставления(НормализоватьНазначениеСсылкиПакета(Значение, Правила)));
        Иначе Для Каждого Пара Из Значение Цикл УчестьИсходныеСсылкиДостижимости(Пара.Значение, Правила, Очередь); КонецЦикла; КонецЕсли;
    ИначеЕсли ТипЗнч(Значение) = Тип("Массив") Тогда Для Каждого Узел Из Значение Цикл УчестьИсходныеСсылкиДостижимости(Узел, Правила, Очередь); КонецЦикла; КонецЕсли;
КонецПроцедуры
Функция ПодготовитьЗагрузкуNext(Путь, Источник, Приемник, Каталог, РучныеJSON = "{}", ПутьКарты = "", КонтекстФона = Неопределено) Экспорт
    СеансЗамеров = НачатьЗамерыЗагрузки("prepare", Каталог, КонтекстФона);
    Попытка

        Результат = ПодготовитьЗагрузкуNextБезЗамеров(Путь, Источник, Приемник, Каталог, РучныеJSON, ПутьКарты, КонтекстФона);
        КонтекстПланаЗамеров(Результат); Фаза = "ready";
    Исключение
        Ошибка = ОписаниеОшибки();
        ЗавершитьЗамерыЗагрузки(СеансЗамеров, ?(СтрНайти(Ошибка, "load.stopped") > 0, "stopped", "failed")); ВызватьИсключение;
    КонецПопытки;
    ЗавершитьЗамерыЗагрузки(СеансЗамеров, Фаза);
    Возврат Результат;
КонецФункции
Функция ПодготовитьЗагрузкуNextБезЗамеров(Путь, Источник, Приемник, Каталог, РучныеJSON = "{}", ПутьКарты = "", КонтекстФона = Неопределено)
    ПроверенныйUUIDПроекта(Источник); ПроверенныйUUIDПроекта(Приемник);
    Ручные = ЗначениеИзJSON(РучныеJSON); Таблица = ТаблицаТекстаПредпросмотра("ИдентичностьИсточника,РучнойUUID");
    Если Ручные.Количество() > 0 Тогда
        Основание = ПрочитатьОснованиеПакета(Путь, Источник, Приемник, ПутьКарты);
        ИндексРучных = Новый Соответствие;
        Для Каждого Запись Из Основание.rows Цикл ИндексРучных.Вставить(КлючСсылкиСопоставления(Запись.identity), Запись); КонецЦикла;
        Для Каждого Пара Из Ручные Цикл
            Запись = ИндексРучных.Получить(Пара.Ключ);
            Если Запись = Неопределено Тогда ОшибкаКонтракта("load.manual", НСтр("ru='Ручное соответствие не относится к объекту этого пакета.'")); КонецЕсли;
            Строка = Таблица.Добавить(); Строка.ИдентичностьИсточника = JSONИзЗначения(Запись.identity); Строка.РучнойUUID = Пара.Значение;
        КонецЦикла;
    КонецЕсли;
    Возврат ПодготовитьПланЗагрузки(Путь, Источник, Приемник, ПутьКарты, Таблица, "", Каталог, "", КонтекстФона);
КонецФункции
Функция ПланИзJSONNext(Текст) Экспорт
    Возврат ПланИзДанныхNext(ЗначениеИзJSON(Текст));
КонецФункции
Функция ПланИзДанныхNext(Данные)
    План = Новый Структура;
    Для Каждого Пара Из Данные Цикл План.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
    Операции = Новый Массив;
    Для Каждого ДанныеОперации Из План.operations Цикл
        Операция = Новый Структура; Для Каждого Пара Из ДанныеОперации Цикл Операция.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
        Если Поле(Операция, "before") <> Неопределено Тогда
            Снимок = Новый Структура; Для Каждого Пара Из Операция.before Цикл Снимок.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла; Операция.before = Снимок;
        КонецЕсли;
        Операции.Добавить(Операция);
    КонецЦикла;
    План.operations = Операции; Возврат План;
КонецФункции
Функция РазрешенСинтетическийСбойЗагрузкиNext()
    Соединение = СтрЗаменить(НРег(СтрокаСоединенияИнформационнойБазы()), "\", "/");
    Возврат СтрНайти(Соединение, "d:/work/codex/universaldataexchange/experiments/lab-loading-") > 0 Или СтрНайти(Соединение, "d:/work/codex/universaldataexchange/experiments/lab-registrar-") > 0 Или СтрНайти(Соединение, "d:/work/codex/universaldataexchange/experiments/lab-stage4") > 0;
КонецФункции
Функция ПодготовитьЗагрузкуПроектаNext(Корень, Приемник, Путь, РучныеJSON = "{}", КонтекстФона = Неопределено) Экспорт
    ПоследнийОтчетЗагрузки = Неопределено; Корень = КореньКаталогаПроекта(Корень);
    Замеры054 = НачатьЗамерыЗагрузки("prepare", Корень + "/Loading", КонтекстФона);
    Попытка
        План054 = ПодготовитьЗагрузкуПроектаNextБезЗамеров(Корень, Приемник, Путь, РучныеJSON, КонтекстФона);
        КонтекстПланаЗамеров(План054); ЗавершитьЗамерыЗагрузки(Замеры054, "ready");
    Исключение
        Ошибка054 = ОписаниеОшибки(); ЗавершитьЗамерыЗагрузки(Замеры054, ?(СтрНайти(Ошибка054, "load.stopped") > 0, "stopped", "failed")); ВызватьИсключение;
    КонецПопытки;
    Возврат План054;
КонецФункции
Функция ПодготовитьЗагрузкуПроектаNextБезЗамеров(Корень, Приемник, Путь, РучныеJSON = "{}", КонтекстФона = Неопределено)
    ОткрытьПроектОбмена(Корень); Найден = Ложь;
    Для Каждого Профиль Из ПрофилиПроекта(Корень) Цикл Если Поле(Профиль, "participantId") = Приемник Тогда Найден = Истина; КонецЕсли; КонецЦикла;
    Если Не Найден Тогда ОшибкаКонтракта("load.profile", НСтр("ru='Выбранный приёмник отсутствует в проекте.'")); КонецЕсли;
    Источник = ИсточникПроекта(Корень); Если Источник = Неопределено Тогда ОшибкаКонтракта("load.profile", НСтр("ru='Не определён профиль источника проекта.'")); КонецЕсли;
    Возврат ПодготовитьЗагрузкуNextБезЗамеров(Путь, Поле(Источник, "participantId"), Приемник, Корень + "/Loading", РучныеJSON, "", КонтекстФона);
КонецФункции
Функция ВыполнитьЗагрузкуNext(План, Подтверждение, КонтекстФона = Неопределено) Экспорт
    СеансЗамеров = НачатьЗамерыЗагрузки("write", План.directory, КонтекстФона);
    Попытка
        КонтекстПланаЗамеров(План);
        Результат = ВыполнитьЗагрузкуNextБезЗамеров(План, Подтверждение, КонтекстФона);
        Итог = ИтогИсполненияЗагрузки(Результат); Фаза = ?(Результат.stopped, "stopped", ?(Итог.failed > 0, "failed", "completed"));
    Исключение
        Ошибка = ОписаниеОшибки();
        ЗавершитьЗамерыЗагрузки(СеансЗамеров, ?(СтрНайти(Ошибка, "load.stopped") > 0, "stopped", "failed")); ВызватьИсключение;
    КонецПопытки;
    ЗавершитьЗамерыЗагрузки(СеансЗамеров, Фаза);
    Возврат Результат;
КонецФункции
Функция ВыполнитьЗагрузкуNextБезЗамеров(План, Подтверждение, КонтекстФона = Неопределено)
    ПроверитьСохраненныйПланЗагрузки(План);
    Для Каждого Операция Из План.operations Цикл Если Операция.action = "blocked" Тогда ОшибкаКонтракта("load.blocked", НСтр("ru='План содержит заблокированные операции. Исправьте диагностику и повторите подготовку.'")); КонецЕсли; КонецЦикла;
    Если НайтиФайлы(План.directory, "intent-" + План.planId + "-*.json").Количество() = 0 Тогда
        Для Каждого Операция Из План.operations Цикл
            Если Операция.action <> "create" И Операция.action <> "update" Тогда Продолжить; КонецЕсли;
            Если Не СовпадаетСнимокЗагрузки(Операция, Операция.before) Тогда ОшибкаКонтракта("load.changed", НСтр("ru='Цель изменилась после подготовки. Нужен новый план.'")); КонецЕсли;
        КонецЦикла;
        Для Каждого Связь Из План.bindings Цикл
            Если Поле(Связь, "created") Тогда Продолжить; КонецЕсли;
            Если Не ТочноРавныПереносимыеЗначения(СнимокОбъектаЗагрузки(СсылкаНазначенияЗагрузки(Поле(Связь, "target")), Поле(Связь, "names")), Поле(Связь, "before")) Тогда ОшибкаКонтракта("load.changed", НСтр("ru='Цель сопоставления изменилась после подготовки.'")); КонецЕсли;
        КонецЦикла;
    КонецЕсли;
    Возврат ВыполнитьПланЗагрузки(План, Подтверждение, План.directory + "/mapping-export-" + Строка(Новый УникальныйИдентификатор) + ".json", Ложь, "", КонтекстФона);
КонецФункции
Функция ОснованиеДанныхNext(Каталог, Правила, Источник, Приемник, ПутьКарты)
    Результат = Новый Структура("rules,rows,mappings,schemaMap,metrics,constants,records,manifest", Правила, Новый Массив, Новый Соответствие,
        ТаблицаТекстаПредпросмотра("ТипИсточника,ТипПриемника,Статус,Причина"), Новый Структура("queries,keyBatches,passes", 0, 0, 0), Новый Массив, Новый Массив, ПрочитатьМанифест(Каталог + "/Manifest.xml"));
    Если Не ПустаяСтрока(ПутьКарты) Тогда
        Карта = НормализоватьКартуНазначений(ПрочитатьФайлКонтракта("mappings", ПутьКарты), Правила);
        Для Каждого Запись Из Поле(Карта, "entries") Цикл Результат.mappings.Вставить(КлючСсылкиСопоставления(Поле(Запись, "source")), Поле(Запись, "target")); КонецЦикла;
    КонецЕсли;
    ПроверитьЦелевуюСхемуЗагрузкиNext(Правила);
    Наборы = Новый Соответствие; Индекс = Новый Соответствие;
    Для Каждого ФайлЧасти Из Поле(Результат.manifest, "files") Цикл
        Если Не ДопустимоеИмяЧасти(Поле(ФайлЧасти, "name")) Тогда Продолжить; КонецЕсли;
        Часть = ПрочитатьЧастьДанных(Каталог + "/" + СтрРазделить(Поле(ФайлЧасти, "name"), "/")[1]);
        Для Каждого Набор Из Часть.registerSets Цикл ДобавитьУникальныйКлюч(Наборы, Поле(Набор, "id"), "load.set.duplicate"); Наборы.Вставить(Поле(Набор, "id"), Набор); КонецЦикла;
        Для Каждого Запись Из Часть.constants Цикл
            Правило = ПравилоНессылочнойЗаписиПакета(Запись, Правила, "constant"); ПроверитьПравилоКонстанты(Правило);
            Результат.constants.Добавить(Новый Структура("rule,fields,reason", Правило, Новый Структура("Значение", Поле(Запись, "value")), ""));
        КонецЦикла;
        Для Каждого Запись Из Часть.independentRecords Цикл Результат.records.Добавить(Запись); КонецЦикла;
        Для Каждого Объект Из Часть.objects Цикл
            Правило = ПравилоПоИдентификатору(Правила, Поле(Объект, "ruleId")); Цель = Поле(Правило, "targetType");
            ПроверитьРежимСтруктурыУчета(Правило);
            Если Лев(Цель, 9) = "Документ." Тогда ПроверитьРежимДокументаNext(Правило); КонецЕсли;
            Если Лев(Цель, 11) <> "Справочник." И Лев(Цель, 9) <> "Документ." И Поле(Правило, "writeMode") <> "matchOnly" Тогда ОшибкаКонтракта("load.adapter", НСтр("ru='Для этого ссылочного вида разрешено только сопоставление существующих объектов.'")); КонецЕсли;
            Идентичность = НормализоватьНазначениеСсылкиПакета(Поле(Объект, "id"), Правила); Ключ = КлючСсылкиСопоставления(Идентичность);
            ДобавитьУникальныйКлюч(Индекс, Ключ, "load.object.duplicate");
            Строка = НоваяСтрокаПакетногоСопоставления(Идентичность, Поле(Объект, "fields"), "object", Правило);
            Строка.Вставить("payload", Объект); Индекс.Вставить(Ключ, Строка); Результат.rows.Добавить(Строка);
        КонецЦикла;
    КонецЦикла;
    ИспользованныеНаборы = Новый Соответствие;
    Для Каждого Строка Из Результат.rows Цикл
        Движения = Новый Массив;
        Для Каждого ID Из Поле(Строка.payload, "registerSetIds") Цикл
            Набор = Наборы.Получить(ID); Если Набор = Неопределено Тогда ОшибкаКонтракта("load.set.missing", НСтр("ru='Нет набора движений, указанного у объекта.'")); КонецЕсли;
            Владелец = НормализоватьНазначениеСсылкиПакета(Поле(Набор, "owner"), Правила);
            Если КлючСсылкиСопоставления(Владелец) <> КлючСсылкиСопоставления(Строка.identity) Тогда ОшибкаКонтракта("load.set.owner", НСтр("ru='Набор движений принадлежит другому назначению владельца.'")); КонецЕсли;
            ДобавитьУникальныйКлюч(ИспользованныеНаборы, ID, "load.set.owner"); Движения.Добавить(Набор);
        КонецЦикла;
        Строка.payload.Вставить("registerSets", Движения);
    КонецЦикла;
    Если ИспользованныеНаборы.Количество() <> Наборы.Количество() Тогда ОшибкаКонтракта("load.set.orphan", НСтр("ru='Есть набор движений без передаваемого регистратора.'")); КонецЕсли;
    Возврат Результат;
КонецФункции
Процедура ПроверитьЦелевуюСхемуЗагрузкиNext(Правила)
    Для Каждого Сохраненная Из Поле(Поле(Правила, "targetSchema", Новый Структура), "objects", Новый Массив) Цикл
        Фактическая = ОписаниеОбъектаСхемыЦели(Поле(Сохраненная, "name"));
        Если Поле(Сохраненная, "kind") <> Поле(Фактическая, "kind") Тогда ОшибкаКонтракта("load.schema.kind", СтрШаблон(НСтр("ru='Проверка загрузки: объект %1, ожидался вид %2, получен %3.'"), Поле(Сохраненная, "name"), Поле(Сохраненная, "kind"), Поле(Фактическая, "kind"))); КонецЕсли;
        Если Поле(Сохраненная, "kind") = "AccountingRegister" И Не ТочноРавныПереносимыеЗначения(Поле(Сохраненная, "specialProperties"), Поле(Фактическая, "specialProperties")) Тогда ОшибкаКонтракта("accounting.schema.mode", НСтр("ru='Режим корреспонденции или план счетов регистра отличается от подтверждённой целевой схемы.'")); КонецЕсли;
        Если Поле(Сохраненная, "kind") = "Enum" Тогда
            Для Каждого ИмяЗначения Из Поле(Сохраненная, "enumValues") Цикл
                Если Поле(Фактическая, "enumValues").Найти(ИмяЗначения) = Неопределено Тогда ОшибкаКонтракта("load.schema.enum", СтрШаблон(НСтр("ru='Проверка загрузки: перечисление %1, отсутствует требуемое значение %2.'"), Поле(Сохраненная, "name"), ИмяЗначения)); КонецЕсли;
            КонецЦикла;
        КонецЕсли;
        Если Поле(Сохраненная, "recorders", Новый Массив).Количество() > 0 И Поле(Сохраненная, "periodicity", "") <> Поле(Фактическая, "periodicity", "") Тогда ОшибкаКонтракта("load.schema.periodicity", НСтр("ru='Периодичность подчинённого регистра отличается от сохранённой целевой схемы. Получите актуальную схему и подготовьте правила заново.'")); КонецЕсли;
        Для Каждого ОписаниеПоля Из Поле(Сохраненная, "fields") Цикл
            Имя = Поле(ОписаниеПоля, "name");
            Попытка Факт = ОписаниеПоляСхемы(Фактическая, Имя);
            Исключение ОшибкаКонтракта("load.schema.field", СтрШаблон(НСтр("ru='Проверка загрузки: объект %1, вид %2, поле %3. %4'"), Поле(Сохраненная, "name"), Поле(Сохраненная, "kind"), Имя, ОписаниеОшибки())); КонецПопытки;
            Если Не ТочноРавныПереносимыеЗначения(Поле(ОписаниеПоля, "typeLink"), Поле(Факт, "typeLink")) Тогда ОшибкаКонтракта("load.dynamic.schema", НСтр("ru='Динамическая связь поля отличается от сохранённой целевой схемы. Обновите схему и пересчитайте план.'")); КонецЕсли;
            Если Не РавныЗначенияКонтракта(Поле(ОписаниеПоля, "type"), Поле(Факт, "type")) Тогда ОшибкаКонтракта("load.schema.changed", СтрШаблон(НСтр("ru='Проверка загрузки: объект %1, вид %2, поле %3. Тип или квалификаторы отличаются от сохранённого контракта.'"), Поле(Сохраненная, "name"), Поле(Сохраненная, "kind"), Имя)); КонецЕсли;
        КонецЦикла;
    КонецЦикла;
КонецПроцедуры
Функция НовыйОбъектЗаписиNext(Менеджер, Операция)
    Если Лев(Поле(Операция.target, "type"), 9) = "Документ." Тогда Возврат Менеджер.СоздатьДокумент(); КонецЕсли;
    Возврат ?(Операция.isGroup, Менеджер.СоздатьГруппу(), Менеджер.СоздатьЭлемент());
КонецФункции
Функция ПоляСтрокНабораNext(Строки, Настройки, МетаданныеНабора, Правила, Разрешенные, Шапка = Неопределено)
    Метрика054 = НачатьМетрикуЗагрузки("write");
    Попытка Результат = ПоляСтрокНабораNextБезПрофилирования(Строки, Настройки, МетаданныеНабора, Правила, Разрешенные, Шапка);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "tableFill", Истина, Строки.Количество()); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "tableFill", Ложь, Строки.Количество());
    Возврат Результат;
КонецФункции
Функция ПоляСтрокНабораNextБезПрофилирования(Строки, Настройки, МетаданныеНабора, Правила, Разрешенные, Шапка = Неопределено)
    Результат = Новый Массив;
    Для Каждого Строка Из Строки Цикл
        ДанныеСтроки = Поле(Строка, "fields", Строка);
        Поля = Новый Соответствие;
        Для Каждого Настройка Из Настройки Цикл
            Если Не Поле(Настройка, "write") Тогда Продолжить; КонецЕсли;
            Имя = Поле(Настройка, "target"); Если Имя = "НомерСтроки" Или Имя = "Регистратор" Тогда Продолжить; КонецЕсли;
            Если Не ЕстьПоле(ДанныеСтроки, Имя) Тогда ОшибкаКонтракта("load.row.field", СтрШаблон(НСтр("ru='Отсутствует записываемое поле строки набора: %1.'"), Имя)); КонецЕсли;
            Описание = МетаданныеПоляНабораNext(МетаданныеНабора, Имя); Узел = Поле(ДанныеСтроки, Имя);
            Значение = РазрешитьЗначениеПакета(Узел, Разрешенные, Правила);
            Если Не Значение.resolved Тогда ОшибкаКонтракта("load.row.reference", НСтр("ru='Ссылка в строке набора не разрешена.'")); КонецЕсли;
            ПроверитьЗначениеПоляЦели(Описание, Значение.value); Поля.Вставить(Имя, НормализоватьЗначение(Значение.value));
            Если Описание.ПроверкаЗаполнения = ПроверкаЗаполнения.ВыдаватьОшибку И Не ЗначениеЗаполнено(Значение.value) Тогда ОшибкаКонтракта("load.row.required", СтрШаблон(НСтр("ru='Не заполнено обязательное поле набора: %1.'"), Имя)); КонецЕсли;
        КонецЦикла;
        Если Поля.Количество() = 0 Тогда ОшибкаКонтракта("load.row.intent", НСтр("ru='Для непустого переносимого набора не разрешена запись ни одного поля.'")); КонецЕсли;
        ПроверитьДинамическиеЗначенияХарактеристик(МетаданныеНабора, Поля, Правила, Неопределено, Шапка);
        Результат.Добавить(Поля);
    КонецЦикла;
    Возврат Результат;
КонецФункции
Процедура ДополнитьНаборамиПланNext(План, Основание, Разрешенные)
    ДополнитьСовместимостьСчетовПлана(План, Основание, Разрешенные);
    Для Каждого Операция Из План.operations Цикл
        Если ТолькоДвиженияNext(Операция) И Операция.action = "skip" И Операция.target <> Неопределено Тогда
            Операция.action = "noop"; Операция.names = ИменаСнимкаЗагрузки(Операция.rule, ОписаниеСсылочногоТипаВыгрузки(Поле(Операция.target, "type")));
            Операция.reason = НСтр("ru='Только сопоставление документа: реквизиты, ТЧ и признак проведения не записываются; заменяются только явно настроенные движения.'");
        КонецЕсли;
        Если Операция.action <> "create" И Операция.action <> "update" И Операция.action <> "noop" Тогда Продолжить; КонецЕсли;
        Для Каждого Строка Из Основание.rows Цикл
            Если КлючСсылкиСопоставления(Строка.identity) <> Операция.key Тогда Продолжить; КонецЕсли;
            Операция.Вставить("sourcePayload", Строка.payload);
            Попытка
                Наборы = ПодготовитьНаборыОперацииNext(Операция, План.rules, Разрешенные, План);
                Операция.Вставить("sets", Наборы); Операция.before = СнимокОбъектаИНаборовNext(Операция);
                ПроверитьСоставныеИзмеренияНаборовNext(Операция);
                Если Наборы.Количество() > 0 И Операция.action = "noop" Тогда Операция.action = "update"; КонецЕсли;
            Исключение Операция.action = "blocked"; Операция.reason = ОписаниеОшибки(); КонецПопытки;
        КонецЦикла;
    КонецЦикла;
    ДобавитьЗаписиНезависимыхNext(План, Основание, Разрешенные);
    ПроверитьКонфликтыНаборовNext(План);
    Для Каждого Операция Из План.operations Цикл ДобавитьЗависимостиНаборовNext(План, Операция, Поле(Операция, "sets", Новый Массив)); КонецЦикла;
КонецПроцедуры
Функция ПодготовитьНаборыОперацииNext(Операция, Правила, Разрешенные, План = Неопределено)
    Метрика054 = НачатьМетрикуЗагрузки("prepare");
    Попытка Результат = ПодготовитьНаборыОперацииNextБезПрофилирования(Операция, Правила, Разрешенные, План);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "planSets", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "planSets");
    Возврат Результат;
КонецФункции
Функция ПодготовитьНаборыОперацииNextБезПрофилирования(Операция, Правила, Разрешенные, План = Неопределено)
    Результат = Новый Массив; ОбъектМД = ОписаниеСсылочногоТипаВыгрузки(Поле(Операция.target, "type"));
    Для Каждого Набор Из Поле(Операция.rule, "datasets") Цикл
        Роль = Поле(Набор, "role"); Если Роль <> "tablePart" И Роль <> "registerSet" Тогда Продолжить; КонецЕсли;
        Если ТолькоДвиженияNext(Операция) И Роль = "tablePart" Тогда Продолжить; КонецЕсли;
        Если Поле(Набор, "completeness") = "absent" Тогда Продолжить; КонецЕсли;
        Если Поле(Набор, "completeness") <> "complete" Тогда ОшибкаКонтракта("load.set.complete", НСтр("ru='Для замены нужен полный переносимый набор.'")); КонецЕсли;
        Имя = Поле(Набор, "name"); Данные = Неопределено;
        Для Каждого Кандидат Из Поле(Операция.sourcePayload, ?(Роль = "tablePart", "tableParts", "registerSets")) Цикл
            Если Поле(Кандидат, ?(Роль = "tablePart", "name", "type")) = ?(Роль = "tablePart", Имя, Поле(Набор, "objectType", Имя)) Тогда
                Если Данные <> Неопределено Тогда ОшибкаКонтракта("load.set.duplicate", НСтр("ru='Повтор переносимого набора.'")); КонецЕсли; Данные = Кандидат;
            КонецЕсли;
        КонецЦикла;
        Если Данные = Неопределено Или Не Поле(Данные, "complete") Тогда ОшибкаКонтракта("load.set.missing", НСтр("ru='Обязательный полный набор отсутствует в пакете.'")); КонецЕсли;
        Если Роль = "tablePart" Тогда МД = ОбъектМД.ТабличныеЧасти.Найти(Имя); ТипЦели = Имя;
        Иначе
            ТипЦели = ТипПриемникаПоКарте(Поле(Набор, "objectType", Имя), Правила); МД = Метаданные.НайтиПоПолномуИмени(ТипЦели);
            Если СтрРазделить("РегистрНакопления,РегистрСведений,РегистрБухгалтерии", ",").Найти(СтрРазделить(ТипЦели, ".")[0]) = Неопределено Тогда ОшибкаКонтракта("load.set.adapter", НСтр("ru='Запись движений этого вида регистра не входит в текущий адаптер.'")); КонецЕсли;
            Если Лев(Поле(Операция.target, "type"), 9) <> "Документ." Или МД = Неопределено Тогда ОшибкаКонтракта("load.set.type", НСтр("ru='Движения требуют поддерживаемого целевого документа и регистра.'")); КонецЕсли;
            Если СтрРазделить(ТипЦели, ".")[0] = "РегистрНакопления" Тогда ПроверитьЧисловыеРесурсыНакопленияNext(МД); КонецЕсли;
            Допустим = Ложь;
            Для Каждого ДвижениеМД Из ОбъектМД.Движения Цикл Если ДвижениеМД.ПолноеИмя() = ТипЦели Тогда Допустим = Истина; КонецЕсли; КонецЦикла;
            Если Не Допустим Тогда ОшибкаКонтракта("load.set.recorder", НСтр("ru='Документ не является регистратором целевого регистра.'")); КонецЕсли;
        КонецЕсли;
        Если МД = Неопределено Тогда ОшибкаКонтракта("load.set.metadata", НСтр("ru='Не найден целевой набор.'")); КонецЕсли;
        Если Роль = "registerSet" И СтрРазделить(ТипЦели, ".")[0] = "РегистрБухгалтерии" Тогда
            Если План = Неопределено Тогда ОшибкаКонтракта("accounting.plan.context", НСтр("ru='Для бухгалтерского набора требуется проверенный контекст плана.'")); КонецЕсли;
            Строки = ПодготовитьСтрокиРегистраБухгалтерии(Поле(Данные, "rows"), Поле(Набор, "fields", Новый Массив), МД, Правила, Разрешенные, План);
        Иначе
            Строки = ПоляСтрокНабораNext(Поле(Данные, "rows"), Поле(Набор, "fields", Новый Массив), МД, Правила, Разрешенные, КонтекстШапкиДинамическихСвязей(Операция));
            Если Роль = "registerSet" Тогда ПроверитьСтандартныеПоляРегистраNext(МД, Строки, Правила); КонецЕсли;
        КонецЕсли;
        Результат.Добавить(Новый Структура("role,name,rows", Роль, ТипЦели, Строки));
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция СнимокОбъектаИНаборовNext(Операция)
    Метрика054 = НачатьМетрикуЗагрузки("shared");
    Попытка Результат = СнимокОбъектаИНаборовNextБезПрофилирования(Операция);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "targetSnapshotSets", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "targetSnapshotSets");
    Возврат Результат;
КонецФункции
Функция СнимокОбъектаИНаборовNextБезПрофилирования(Операция)
    Если Поле(Операция, "kind", "") = "independent" Тогда Возврат СнимокНезависимойЗаписиNext(Операция); КонецЕсли;
    Ссылка = СсылкаНазначенияЗагрузки(Операция.target); Снимок = СнимокОбъектаЗагрузки(Ссылка, Операция.names); Наборы = Новый Массив;
    Если Снимок.exists Тогда
        Объект = Ссылка.ПолучитьОбъект();
        Для Каждого Настройка Из Поле(Операция, "sets", Новый Массив) Цикл
            Если Поле(Настройка, "role") = "tablePart" Тогда Данные = Объект[Поле(Настройка, "name")];
            Иначе Данные = Объект.Движения[СтрРазделить(Поле(Настройка, "name"), ".")[1]]; Данные.Прочитать(); КонецЕсли;
            Строки = СнимокСтрокНабораNext(Данные, ?(Поле(Настройка, "role") = "registerSet", Метаданные.НайтиПоПолномуИмени(Поле(Настройка, "name")), Неопределено));
            Наборы.Добавить(Новый Структура("role,name,rows", Поле(Настройка, "role"), Поле(Настройка, "name"), Строки));
        КонецЦикла;
    КонецЕсли;
    Снимок.Вставить("sets", Наборы);
    Сохраненные = Новый Массив;
    Если Снимок.exists И Лев(Поле(Операция.target, "type"), 9) = "Документ." Тогда
        Для Каждого Часть Из Объект.Метаданные().ТабличныеЧасти Цикл
            Если ПереноситсяНаборNext(Операция, "tablePart", Часть.Имя) Тогда Продолжить; КонецЕсли;
            Сохраненные.Добавить(Новый Структура("role,name,rows", "tablePart", Часть.Имя, СнимокСтрокНабораNext(Объект[Часть.Имя])));
        КонецЦикла;
        Для Каждого Регистр Из Объект.Метаданные().Движения Цикл
            Если ПереноситсяНаборNext(Операция, "registerSet", Регистр.ПолноеИмя()) Тогда Продолжить; КонецЕсли;
            Данные = Объект.Движения[Регистр.Имя]; Данные.Прочитать();
            Сохраненные.Добавить(Новый Структура("role,name,rows", "registerSet", Регистр.ПолноеИмя(), СнимокСтрокНабораNext(Данные, Регистр)));
        КонецЦикла;
    КонецЕсли;
    Снимок.Вставить("preservedSets", Сохраненные);
    СохраненныеПоля = Новый Соответствие;
    Если Снимок.exists И Лев(Поле(Операция.target, "type"), 9) = "Документ." Тогда
        Для Каждого ОписаниеПоля Из ПоляТипаАвтовыгрузки(Объект.Метаданные()) Цикл
            ИмяПоля = ОписаниеПоля.Имя;
            Если ИмяПоля = "Ссылка" Или ИмяПоля = "ВерсияДанных" Или ЕстьПоле(Операция.after, ИмяПоля) Тогда Продолжить; КонецЕсли;
            ОбщийРеквизит = Метаданные.ОбщиеРеквизиты.Найти(ИмяПоля);
            Если ОбщийРеквизит <> Неопределено
                И ОбщийРеквизит.РазделениеДанных <> Метаданные.СвойстваОбъектов.РазделениеДанныхОбщегоРеквизита.НеИспользовать Тогда
                Продолжить;
            КонецЕсли;
            СохраненныеПоля.Вставить(ИмяПоля, НормализоватьЗначение(Объект[ИмяПоля]));
        КонецЦикла;
    КонецЕсли;
    Снимок.Вставить("preservedFields", СохраненныеПоля); Возврат Снимок;
КонецФункции
Функция ПереноситсяНаборNext(Операция, Роль, Имя)
    Для Каждого Набор Из Поле(Операция, "sets", Новый Массив) Цикл
        Если Поле(Набор, "role") = Роль И Поле(Набор, "name") = Имя Тогда Возврат Истина; КонецЕсли;
    КонецЦикла; Возврат Ложь;
КонецФункции
Функция СнимокСтрокНабораNext(Данные, МД = Неопределено)
    Если МД <> Неопределено И СтрРазделить(МД.ПолноеИмя(), ".")[0] = "РегистрБухгалтерии" Тогда Возврат СнимокСтрокРегистраБухгалтерии(Данные); КонецЕсли;
    Результат = Новый Массив;
    Если Данные.Количество() = 0 Тогда Возврат Результат; КонецЕсли;
    Имена = Новый Массив; Исключения = СтрРазделить("Регистратор,НомерСтроки,МоментВремени", ",");
    Для Каждого Колонка Из Данные.Выгрузить().Колонки Цикл
        Если Исключения.Найти(Колонка.Имя) = Неопределено Тогда Имена.Добавить(Колонка.Имя); КонецЕсли;
    КонецЦикла;
    Для Каждого Строка Из Данные Цикл
        Поля = Новый Соответствие;
        Для Каждого Имя Из Имена Цикл Поля.Вставить(Имя, НормализоватьЗначение(Строка[Имя])); КонецЦикла;
        Результат.Добавить(Поля);
    КонецЦикла; Возврат Результат;
КонецФункции
Процедура ПроверитьСохранностьНаборовNext(Операция, Снимок)
    Если Поле(Операция.before, "exists", Ложь) И Не ТочноРавныПереносимыеЗначения(Поле(Операция.before, "preservedFields", Новый Соответствие), Поле(Снимок, "preservedFields", Новый Соответствие)) Тогда ОшибкаКонтракта("load.document.preserved", НСтр("ru='Запись изменила исключённые реквизиты документа. Единица отменена; требуется проверка обработчиков конфигурации.'")); КонецЕсли;
    Если Поле(Операция.before, "exists", Ложь) И Не ТочноРавныПереносимыеЗначения(Поле(Операция.before, "preservedSets", Новый Массив), Поле(Снимок, "preservedSets", Новый Массив)) Тогда ОшибкаКонтракта("load.set.preserved", НСтр("ru='Запись изменила исключённые ТЧ или движения. Единица отменена; требуется проверка обработчиков конфигурации.'")); КонецЕсли;
    Если ТолькоДвиженияNext(Операция) И (Не ТочноРавныПереносимыеЗначения(Поле(Операция.before, "version"), Поле(Снимок, "version")) Или Не ТочноРавныПереносимыеЗначения(Поле(Операция.before, "fields"), Поле(Снимок, "fields"))) Тогда ОшибкаКонтракта("load.document.matchOnly", НСтр("ru='При записи движений изменился документ. Единица отменена.'")); КонецЕсли;
КонецПроцедуры
Процедура ПроверитьНаборыОперацииNext(Операция, Источник, План)
    Если ЕстьПоле(Операция, "sourcePayload") Тогда
        Если Не РавныЗначенияКонтракта(Операция.sourcePayload, Источник.payload) Тогда ОшибкаКонтракта("load.plan.set", НСтр("ru='Исходные наборы операции изменены.'")); КонецЕсли;
        Пересчет = ПодготовитьНаборыОперацииNext(Операция, План.rules, НазначенияПланаЗагрузки(План), План);
        Если Не РавныЗначенияКонтракта(Пересчет, Операция.sets) Тогда ОшибкаКонтракта("load.plan.set", НСтр("ru='Состав замены наборов изменён.'")); КонецЕсли;
        ПроверитьСоставныеИзмеренияНаборовNext(Операция);
    КонецЕсли;
КонецПроцедуры
Процедура ПроверитьСоставныеИзмеренияНаборовNext(Операция)
    // 055: причинная проверка — тип ресурсов, а не составность измерения.
    Для Каждого Набор Из Поле(Операция, "sets", Новый Массив) Цикл
        Если Поле(Набор, "role") <> "registerSet" Или СтрРазделить(Поле(Набор, "name"), ".")[0] <> "РегистрНакопления" Тогда Продолжить; КонецЕсли;
        ПроверитьЧисловыеРесурсыНакопленияNext(Метаданные.НайтиПоПолномуИмени(Поле(Набор, "name")));
    КонецЦикла;
КонецПроцедуры
Функция ЧисловыеРесурсыНакопленияNext(МД)
    Для Каждого Ресурс Из МД.Ресурсы Цикл
        Типы = Ресурс.Тип.Типы();
        Если Типы.Количество() <> 1 Или Типы[0] <> Тип("Число") Тогда Возврат Ложь; КонецЕсли;
    КонецЦикла;
    Возврат Истина;
КонецФункции
Процедура ПроверитьЧисловыеРесурсыНакопленияNext(МД)
    Если Не ЧисловыеРесурсыНакопленияNext(МД) Тогда ОшибкаКонтракта("load.set.resource.type", НСтр("ru='Набор РН с нечисловым или составным ресурсом не поддерживается: штатная замена требует арифметики числовых ресурсов и в изолированных опытах завершается SDBL для ссылочного ресурса. Ссылочные значения размещаются в измерениях или реквизитах; структура базы обработкой не изменяется.'")); КонецЕсли;
КонецПроцедуры
Процедура ПроверитьСтандартныеПоляРегистраNext(МД, Строки, Правила)
    Части = СтрРазделить(МД.ПолноеИмя(), ".");
    Если Части[0] = "РегистрНакопления" Тогда Образец = РегистрыНакопления[Части[1]].СоздатьНаборЗаписей();
    ИначеЕсли Части[0] = "РегистрСведений" Тогда Образец = РегистрыСведений[Части[1]].СоздатьНаборЗаписей();
    Иначе ОшибкаКонтракта("load.set.adapter", НСтр("ru='Проверка строк этого вида регистра не поддерживается.'")); КонецЕсли;
    Колонки = Образец.Выгрузить().Колонки;
    Для Каждого Поля Из Строки Цикл
        Для Каждого Коллекция Из Новый Структура("dimensions,resources,attributes", МД.Измерения, МД.Ресурсы, МД.Реквизиты) Цикл
            Для Каждого Реквизит Из Коллекция.Значение Цикл
                Если Реквизит.ПроверкаЗаполнения = ПроверкаЗаполнения.ВыдаватьОшибку И Не ЕстьПоле(Поля, Реквизит.Имя) Тогда ОшибкаКонтракта("load.row.required", СтрШаблон(НСтр("ru='Обязательное поле набора не включено в запись: %1.'"), Реквизит.Имя)); КонецЕсли;
            КонецЦикла;
        КонецЦикла;
        Для Каждого Пара Из Поля Цикл
            Если Колонки.Найти(Пара.Ключ) = Неопределено Тогда ОшибкаКонтракта("load.set.field", НСтр("ru='Поле недоступно для записи в целевой набор.'")); КонецЕсли;
        КонецЦикла;
        Для Каждого Имя Из СтрРазделить("Период,Активность,ВидДвижения", ",") Цикл
            Если Колонки.Найти(Имя) <> Неопределено И Не ЕстьПоле(Поля, Имя) Тогда ОшибкаКонтракта("load.set.standard", СтрШаблон(НСтр("ru='Не передано записываемое стандартное поле набора: %1.'"), Имя)); КонецЕсли;
        КонецЦикла;
        Если Части[0] <> "РегистрСведений" Или Не ЕстьПоле(Поля, "Период") Тогда Продолжить; КонецЕсли;
        Период = ЗначениеНазначенияЗаписи(Поле(Поля, "Период"), Правила); Нормальный = Период;
        Периодичность = МД.ПериодичностьРегистраСведений;
        Если Периодичность = Метаданные.СвойстваОбъектов.ПериодичностьРегистраСведений.День Тогда Нормальный = НачалоДня(Период);
        ИначеЕсли Периодичность = Метаданные.СвойстваОбъектов.ПериодичностьРегистраСведений.Месяц Тогда Нормальный = НачалоМесяца(Период);
        ИначеЕсли Периодичность = Метаданные.СвойстваОбъектов.ПериодичностьРегистраСведений.Квартал Тогда Нормальный = НачалоКвартала(Период);
        ИначеЕсли Периодичность = Метаданные.СвойстваОбъектов.ПериодичностьРегистраСведений.Год Тогда Нормальный = НачалоГода(Период); КонецЕсли;
        Если Период <> Нормальный Тогда ОшибкаКонтракта("load.set.period", НСтр("ru='Период строки изменится из-за периодичности целевого регистра. Подготовьте нормализованный период запросом; скрытое преобразование запрещено.'")); КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Процедура ЗаписатьОбъектИНаборыNext(Объект, Операция, План)
    Метрика054 = НачатьМетрикуЗагрузки("write");
    Попытка ЗаписатьОбъектИНаборыNextБезПрофилирования(Объект, Операция, План);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "objectWriteTotal", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "objectWriteTotal");
КонецПроцедуры
Процедура ЗаписатьОбъектИНаборыNextБезПрофилирования(Объект, Операция, План)
    ПроверитьОтсутствиеЗаписиСтруктурыУчета(Операция);
    Если ТолькоСопоставлениеСтруктурыУчета(Объект.Метаданные().ПолноеИмя()) Тогда ОшибкаКонтракта("accounting.write.denied", НСтр("ru='Прикладная запись ПВХ и планов счетов запрещена.'")); КонецЕсли;
    ПроверитьДинамическиеЗначенияХарактеристик(Объект.Метаданные(), Операция.after, План.rules, Поле(Операция.before, "fields"));
    Для Каждого Набор Из Поле(Операция, "sets", Новый Массив) Цикл
        Если Поле(Набор, "role") <> "tablePart" Тогда Продолжить; КонецЕсли;
        Данные = Объект[Поле(Набор, "name")];
        Для Каждого ПоляСтроки Из Поле(Набор, "rows") Цикл ПроверитьДинамическиеЗначенияХарактеристик(Объект.Метаданные().ТабличныеЧасти.Найти(Поле(Набор, "name")), ПоляСтроки, План.rules, Неопределено, КонтекстШапкиДинамическихСвязей(Операция)); КонецЦикла;
        ЗаполнитьСтрокиСЗамером054(Данные, Поле(Набор, "rows"), План.rules, "tableFillWrite");
    КонецЦикла;
    Если Лев(Поле(Операция.target, "type"), 9) = "Документ." Тогда
        ПроверитьРежимДокументаNext(Операция.rule);
        Объект.ОбменДанными.Загрузка = Истина;
        ЗаписатьСЗамером054(Объект, "objectWrite", РежимЗаписиДокумента.Запись);
        ЗаписатьДвиженияNext(Операция, План);
    Иначе ЗаписатьСЗамером054(Объект, "objectWrite"); КонецЕсли;
КонецПроцедуры
Процедура ПроверитьРежимДокументаNext(Правило)
    Если Не Поле(Правило, "useExchangeLoading", Ложь) Тогда ОшибкаКонтракта("load.document.loading", НСтр("ru='Для документа обязателен режим ОбменДанными.Загрузка. Создайте новые настройки текущей версией обработки.'")); КонецЕсли;
КонецПроцедуры
Функция ТребуемоеПроведениеNext(Поля, Правило)
    Результат = Ложь;
    Для Каждого Настройка Из Поле(Правило, "fields") Цикл
        Если Поле(Настройка, "target") <> "Проведен" Или Не Поле(Настройка, "write") Тогда Продолжить; КонецЕсли;
        Узел = Поле(Поля, Поле(Настройка, "source"));
        Если Не Поле(Настройка, "export") Или Узел = Неопределено Или Поле(Узел, "kind") <> "Boolean" Или ТипЗнч(Поле(Узел, "value")) <> Тип("Булево") Тогда ОшибкаКонтракта("load.document.posted", НСтр("ru='Запись признака Проведен требует переданного значения типа Булево.'")); КонецЕсли;
        Результат = Поле(Узел, "value");
    КонецЦикла;
    Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "targetType"));
    Если Результат И Описание.Проведение = Метаданные.СвойстваОбъектов.Проведение.Запретить Тогда ОшибкаКонтракта("load.document.postingDeny", НСтр("ru='Документ с запрещённым проведением не поддерживает Проведен = Истина.'")); КонецЕсли;
    Возврат Результат;
КонецФункции
Функция ТолькоДвиженияNext(Операция)
    Возврат Лев(Поле(Операция.rule, "targetType"), 9) = "Документ." И Поле(Операция.rule, "writeMode") = "matchOnly";
КонецФункции
Процедура ЗаписатьДвиженияNext(Операция, План)
    Метрика054 = НачатьМетрикуЗагрузки("write");
    Попытка ЗаписатьДвиженияNextБезПрофилирования(Операция, План);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "registerWrite", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "registerWrite");
КонецПроцедуры
Процедура ЗаписатьДвиженияNextБезПрофилирования(Операция, План)
    Для Каждого Настройка Из Поле(Операция, "sets", Новый Массив) Цикл
        Если Поле(Настройка, "role") <> "registerSet" Тогда Продолжить; КонецЕсли;
        Имя = Поле(Настройка, "name"); Части = СтрРазделить(Имя, ".");
        Если Части[0] = "РегистрБухгалтерии" Тогда ЗаписатьНаборРегистраБухгалтерии(Настройка, Операция, План); Продолжить; КонецЕсли;
        Если Части[0] = "РегистрНакопления" Тогда Набор = РегистрыНакопления[Части[1]].СоздатьНаборЗаписей();
        ИначеЕсли Части[0] = "РегистрСведений" Тогда Набор = РегистрыСведений[Части[1]].СоздатьНаборЗаписей();
        Иначе ОшибкаКонтракта("load.set.adapter", НСтр("ru='Запись движений этого вида регистра не поддерживается.'")); КонецЕсли;
        Набор.Отбор.Регистратор.Установить(СсылкаНазначенияЗагрузки(Операция.target)); Набор.ОбменДанными.Загрузка = Истина;
        ЗаполнитьСтрокиСЗамером054(Набор, Поле(Настройка, "rows"), План.rules, "registerFill", Ложь);
        ЗаписатьСЗамером054(Набор, "registerWriteCall", Истина);
    КонецЦикла;
КонецПроцедуры
Процедура ПроверитьКонфликтыНаборовNext(План)
    Индекс = Новый Соответствие;
    Для Каждого Операция Из План.operations Цикл
        Если Операция.action <> "create" И Операция.action <> "update" Тогда Продолжить; КонецЕсли;
        Для Каждого Набор Из Поле(Операция, "sets", Новый Массив) Цикл
            Ключ = JSONИзЗначения(Операция.target) + ":" + Поле(Набор, "role") + ":" + Поле(Набор, "name");
            Предыдущая = Индекс.Получить(Ключ);
            Если Предыдущая <> Неопределено Тогда
                Предыдущая.action = "blocked"; Операция.action = "blocked";
                Операция.reason = НСтр("ru='Несколько операций заменяют один целевой набор.'"); Предыдущая.reason = Операция.reason;
            Иначе Индекс.Вставить(Ключ, Операция); КонецЕсли;
        КонецЦикла;
    КонецЦикла;
КонецПроцедуры
Функция НачатьЗамерыЗагрузки(Вид, Каталог, КонтекстФона = Неопределено)
    Предыдущий = АктивныеЗамерыПодготовки;
    Если КонтекстФона <> Неопределено И Поле(Предыдущий, "operation", "") = "loading" И Поле(Предыдущий, "runId", "") = КонтекстФона.runId Тогда
        Возврат Новый Структура("previous,current,owned,closed", Предыдущий, Предыдущий, Ложь, Ложь);
    КонецЕсли;
    ПоследнийОтчетЗагрузки = Неопределено;
    Сейчас = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Замеры = Новый Структура("operation,kind,mode,runId,planId,packageId,phase,stage,startedAt,startedMs,performance,measurementErrors,detailLimited,counters,directory,background,phaseTimes,phaseStarted", "loading", Вид, ?(КонтекстФона = Неопределено, "sync", "background"), Строка(Новый УникальныйИдентификатор), "", "", Вид, Вид, XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z", Сейчас, Новый Соответствие, 0, Ложь, Новый Структура("totalUnits,processedUnits,recoveredUnits,writtenUnits,failedUnits,remainingUnits,committedUnfinalizedUnits", 0, 0, 0, 0, 0, 0, 0), Каталог, КонтекстФона, Новый Соответствие, Сейчас);
    Если КонтекстФона <> Неопределено Тогда Замеры.runId = КонтекстФона.runId; КонецЕсли;
    АктивныеЗамерыПодготовки = Замеры;
    Возврат Новый Структура("previous,current,owned,closed", Предыдущий, Замеры, Истина, Ложь);
КонецФункции
Процедура СчетчикЗагрузки(Имя, Добавить = 1)
    Попытка
        Если Поле(АктивныеЗамерыПодготовки, "operation", "") <> "loading" Тогда Возврат; КонецЕсли;
        Счетчики = АктивныеЗамерыПодготовки.counters;
        Счетчики[Имя] = Счетчики[Имя] + Добавить;
        Счетчики.remainingUnits = Макс(0, Счетчики.totalUnits - Счетчики.recoveredUnits - Счетчики.writtenUnits);
    Исключение КонецПопытки;
КонецПроцедуры
Процедура КонтекстПланаЗамеров(План)
    Если Поле(АктивныеЗамерыПодготовки, "operation", "") <> "loading" Тогда Возврат; КонецЕсли;
    АктивныеЗамерыПодготовки.planId = План.planId; АктивныеЗамерыПодготовки.packageId = План.packageId;
    АктивныеЗамерыПодготовки.counters.totalUnits = План.units.Количество();
    АктивныеЗамерыПодготовки.counters.remainingUnits = План.units.Количество();
КонецПроцедуры
Функция СнимокЗамеровЗагрузки(Замеры, Финальный = Ложь)
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Метрики = Новый Массив;
    Для Каждого Пара Из Замеры.performance Цикл Метрики.Добавить(СтруктураКонтекстаЗагрузки(Пара.Значение)); КонецЦикла;
    Отчет = Новый Структура("formatVersion,operation,kind,mode,runId,planId,packageId,phase,stage,startedAt,updatedAt,finishedAt,elapsedMs,activeOperationMs,queueMs,metrics,counters,incomplete,reportFinal,measurementErrors,detailLimited,phaseTimes", 1, "loading", Замеры.kind, Замеры.mode, Замеры.runId, Замеры.planId, Замеры.packageId, Замеры.phase, Замеры.stage, Замеры.startedAt, XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z", "", Макс(0, Начало - Замеры.startedMs), Макс(0, Начало - Замеры.startedMs), 0, Метрики, Замеры.counters, Не Финальный, Финальный, Замеры.measurementErrors, Замеры.detailLimited, Замеры.phaseTimes);
    Если Финальный Тогда Отчет.finishedAt = Отчет.updatedAt; КонецЕсли;
    Отчет.counters = СтруктураКонтекстаЗагрузки(Замеры.counters);
    Фазы054 = Новый Соответствие;
    Для Каждого Пара054 Из Замеры.phaseTimes Цикл Фазы054.Вставить(Пара054.Ключ, Пара054.Значение); КонецЦикла;
    Фазы054.Вставить(Замеры.phase, Поле(Фазы054, Замеры.phase, 0) + Макс(0, Начало - Замеры.phaseStarted));
    Отчет.phaseTimes = Фазы054;
    Если Замеры.background <> Неопределено Тогда
        Отчет.queueMs = Макс(0, (XMLЗначение(Тип("Дата"), Лев(Замеры.startedAt, 19)) - XMLЗначение(Тип("Дата"), Лев(Замеры.background.startedAt, 19))) * 1000);
        Отчет.elapsedMs = Отчет.activeOperationMs + Отчет.queueMs;
    КонецЕсли;
    Возврат Отчет;
КонецФункции
Процедура ЗавершитьЗамерыЗагрузки(Сеанс, Фаза)
    Если Не Поле(Сеанс, "owned", Истина) Или Поле(Сеанс, "closed", Ложь) Тогда Возврат; КонецЕсли;
    Попытка
        Замеры = Сеанс.current; СменитьФазуЗамеровЗагрузки(Фаза);
        ПоследнийОтчетЗагрузки = СнимокЗамеровЗагрузки(Замеры, Фаза <> "recoveryRequired");
        Если Замеры.background <> Неопределено Тогда ПоследнийОтчетЗагрузки.Вставить("bspProgress", ОтчетПрогрессаБСП(Замеры.background)); КонецЕсли;
        // Телеметрия не является журналом записи и не участвует в восстановлении.
        Каталог = Замеры.directory + "/Reports"; СоздатьКаталог(Каталог);
        ЗаписатьНовыйТекстФайла(Каталог + "/report-" + Замеры.runId + ".json", JSONИзЗначенияБезЗамера(ПоследнийОтчетЗагрузки));
    Исключение
        Если ПоследнийОтчетЗагрузки <> Неопределено Тогда ПоследнийОтчетЗагрузки.Вставить("persistenceFailed", Истина); КонецЕсли;
    КонецПопытки;
    АктивныеЗамерыПодготовки = Сеанс.previous;
    Сеанс.Вставить("closed", Истина);
КонецПроцедуры
Процедура СменитьФазуЗамеровЗагрузки(Фаза)
    Если Поле(АктивныеЗамерыПодготовки, "operation", "") <> "loading" Тогда Возврат; КонецЕсли;
    Замеры = АктивныеЗамерыПодготовки;
    Если Замеры.phase = Фаза Тогда Возврат; КонецЕсли;
    Сейчас = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Замеры.phaseTimes.Вставить(Замеры.phase, Поле(Замеры.phaseTimes, Замеры.phase, 0) + Макс(0, Сейчас - Замеры.phaseStarted));
    Замеры.phaseStarted = Сейчас; Замеры.phase = Фаза;
КонецПроцедуры
Функция ТехническийОтчетЗагрузки() Экспорт
    Если ПоследнийОтчетЗагрузки = Неопределено Тогда Возврат ""; КонецЕсли;
    Возврат JSONИзЗначенияБезЗамера(ПоследнийОтчетЗагрузки);
КонецФункции
Функция НачатьМетрикуЗагрузки(Стадия)
    Предыдущая = "";
    Если Поле(АктивныеЗамерыПодготовки, "operation", "") = "loading" Тогда
        Предыдущая = АктивныеЗамерыПодготовки.stage; АктивныеЗамерыПодготовки.stage = Стадия;
    КонецЕсли;
    Возврат Новый Структура("started,previous", ТекущаяУниверсальнаяДатаВМиллисекундах(), Предыдущая);
КонецФункции
Процедура ЗакончитьМетрикуЗагрузки(Метрика, Фаза, Ошибка = Ложь, Строк = 0, Байт = 0)
    УчестьТехническийЗамер(Фаза, Метрика.started, Ошибка, Строк, Байт);
    Если Поле(АктивныеЗамерыПодготовки, "operation", "") = "loading" Тогда АктивныеЗамерыПодготовки.stage = Метрика.previous; КонецЕсли;
КонецПроцедуры
Процедура ЗаписатьСЗамером054(Объект, ИмяМетрики, Аргумент = Неопределено)
    Начало054 = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка
        Если Аргумент = Неопределено Тогда Объект.Записать(); Иначе Объект.Записать(Аргумент); КонецЕсли;
    Исключение УчестьТехническийЗамер(ИмяМетрики, Начало054, Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер(ИмяМетрики, Начало054);
КонецПроцедуры
Процедура УстановитьКонстантуСЗамером054(Имя, Значение)
    Начало054 = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка Константы[Имя].Установить(Значение);
    Исключение УчестьТехническийЗамер("constantWrite", Начало054, Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("constantWrite", Начало054);
КонецПроцедуры
Процедура ТранзакцияСЗамером054(Вид)
    Начало054 = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка
        Если Вид = "transactionBegin" Тогда НачатьТранзакцию();
        ИначеЕсли Вид = "transactionCommit" Тогда ЗафиксироватьТранзакцию();
        ИначеЕсли Вид = "transactionRollback" Тогда ОтменитьТранзакцию(); КонецЕсли;
    Исключение УчестьТехническийЗамер(Вид, Начало054, Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер(Вид, Начало054);
КонецПроцедуры
Процедура ЗаполнитьРеквизитыСЗамером054(Объект, Операция, План)
    Начало054 = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка
        Для Каждого Пара Из Операция.after Цикл Объект[Пара.Ключ] = ЗначениеНазначенияЗаписи(Пара.Значение, План.rules); КонецЦикла;
    Исключение УчестьТехническийЗамер("objectFill", Начало054, Истина); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("objectFill", Начало054);
КонецПроцедуры
Процедура ЗаполнитьСтрокиСЗамером054(Данные, Строки, Правила, Метрика, Очистить = Истина)
    Начало054 = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка
        Если Очистить Тогда Данные.Очистить(); КонецЕсли;
        Для Каждого Поля Из Строки Цикл
            Строка = Данные.Добавить(); Для Каждого Пара Из Поля Цикл Строка[Пара.Ключ] = ЗначениеНазначенияЗаписи(Пара.Значение, Правила); КонецЦикла;
        КонецЦикла;
    Исключение УчестьТехническийЗамер(Метрика, Начало054, Истина, Строки.Количество()); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер(Метрика, Начало054, Ложь, Строки.Количество());
КонецПроцедуры
Функция НовыйЗамерПолейМастера(Операция = "wizard.fields") Экспорт
    Возврат Новый Структура("formatVersion,operation,actionId,startedAt,metrics", 1, Операция,
        Строка(Новый УникальныйИдентификатор), XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z", Новый Структура);
КонецФункции
Функция НачалоЗамераМастера(Замеры) Экспорт
    Возврат ?(Замеры = Неопределено, Неопределено, ТекущаяУниверсальнаяДатаВМиллисекундах());
КонецФункции
Процедура УчестьЗамерМастера(Замеры, Вид, Начало, Символов = 0, Строк = 0) Экспорт
    Если Начало = Неопределено Тогда Возврат; КонецЕсли;
    Попытка
        Метрика = Неопределено;
        Если Не Замеры.metrics.Свойство(Вид, Метрика) Тогда
            Метрика = Новый Структура("count,ms,characters,rows", 0, 0, 0, 0);
            Замеры.metrics.Вставить(Вид, Метрика);
        КонецЕсли;
        Метрика.count = Метрика.count + 1;
        Метрика.ms = Метрика.ms + Макс(0, ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало);
        Метрика.characters = Метрика.characters + Символов;
        Метрика.rows = Метрика.rows + Строк;
    Исключение
        // Ошибка сбора метрик не прерывает операцию мастера.
    КонецПопытки;
КонецПроцедуры
Функция ИтогЗамераМастера(Замер, Начало, Итог) Экспорт
    Если Замер = Неопределено Тогда Возврат ""; КонецЕсли;
    Попытка
        Замер.Вставить("outcome", Итог);
        Замер.Вставить("totalMs", Макс(0, ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало));
        Возврат JSONИзЗначения(Замер);
    Исключение
        Возврат "";
    КонецПопытки;
КонецФункции
Процедура УчестьЗамерПодготовки(Ядро, Фаза, Начало, Правило = "", Набор = "", Строк = 0, Байт = 0, Ошибка = Ложь) Экспорт
    Если Не ЕстьПоле(Ядро, "performance") Тогда Ядро.Вставить("performance", Новый Соответствие); КонецЕсли;
    Стадия = Поле(Ядро, "stage", ""); Загрузка = Поле(Ядро, "operation", "") = "loading";
    Ключ = Строка(СтрДлина(Стадия)) + ":" + Стадия + Строка(СтрДлина(Фаза)) + ":" + Фаза + Строка(СтрДлина(Правило)) + ":" + Правило + Строка(СтрДлина(Набор)) + ":" + Набор;
    Если Загрузка И Ядро.performance.Количество() >= 512 И Ядро.performance.Получить(Ключ) = Неопределено Тогда
        Ключ = "other"; Стадия = "other"; Фаза = "other"; Правило = ""; Набор = ""; Ядро.detailLimited = Истина;
    КонецЕсли;
    Замер = Ядро.performance.Получить(Ключ);
    Если Замер = Неопределено Тогда
        Замер = Новый Структура("phase,rule,dataset,calls,ms,rows,bytes", Фаза, Правило, Набор, 0, 0, 0, 0);
        Если Загрузка Тогда
            Замер.Вставить("stage", Стадия); Замер.Вставить("maxMs", 0); Замер.Вставить("errors", 0); Замер.Вставить("units", 0); Замер.Вставить("objects", 0);
        КонецЕсли;
        Ядро.performance.Вставить(Ключ, Замер);
    КонецЕсли;
    Длительность = Макс(0, ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало);
    Замер.calls = Замер.calls + 1; Замер.ms = Замер.ms + Длительность;
    Замер.rows = Замер.rows + Строк; Замер.bytes = Замер.bytes + Байт;
    Если Загрузка Тогда
        Замер.maxMs = Макс(Замер.maxMs, Длительность); Замер.errors = Замер.errors + ?(Ошибка, 1, 0);
        Если СтрРазделить("unitTotal,recoveryCheck", ",").Найти(Фаза) <> Неопределено Тогда Замер.units = Замер.units + 1; КонецЕсли;
        Если СтрРазделить("objectWrite,registerWriteCall,constantWrite", ",").Найти(Фаза) <> Неопределено Тогда Замер.objects = Замер.objects + 1; КонецЕсли;
    КонецЕсли;
КонецПроцедуры
Процедура ПодключитьТехническиеЗамеры(Ядро)
    АктивныеЗамерыПодготовки = Ядро;
КонецПроцедуры
Процедура УчестьТехническийЗамер(Фаза, Начало, Ошибка = Ложь, Строк = 0, Байт = 0)
    Если АктивныеЗамерыПодготовки = Неопределено Тогда Возврат; КонецЕсли;
    Попытка
        УчестьЗамерПодготовки(АктивныеЗамерыПодготовки, Фаза, Начало, Поле(АктивныеЗамерыПодготовки, "currentRule", ""), Поле(АктивныеЗамерыПодготовки, "currentPath", ""), Строк, Байт, Ошибка);
    Исключение
        Если ЕстьПоле(АктивныеЗамерыПодготовки, "measurementErrors") Тогда АктивныеЗамерыПодготовки.measurementErrors = АктивныеЗамерыПодготовки.measurementErrors + 1; КонецЕсли;
    КонецПопытки;
КонецПроцедуры
Функция ТехническийОтчетПодготовки(Задание) Экспорт
    Метрики = Новый Массив;
    Для Каждого Пара Из Поле(Задание.core, "performance", Новый Соответствие) Цикл Метрики.Добавить(Пара.Значение); КонецЦикла;
    Отчет = Новый Структура("formatVersion,phase,metrics,objects,spoolBytes", 1, Задание.core.phase, Метрики, Задание.core.objects, Поле(Задание.core, "querySpoolBytes", 0));
    // Только по явному запросу отчёта. Это размер текстового представления,
    // не объём оперативной памяти и не размер временного хранилища платформы.
    Если ЕстьПоле(Задание.core, "bspProgress") Тогда Отчет.Вставить("bspProgress", Задание.core.bspProgress); КонецЕсли;
    Отчет.Вставить("stateRepresentationBytes", ПолучитьДвоичныеДанныеИзСтроки(ЗначениеВСтрокуВнутр(Задание), КодировкаТекста.UTF8).Размер());
    Отчет.Вставить("pending", Поле(Задание.core, "pending", Новый Массив).Количество());
    Отчет.Вставить("references", Поле(Задание.core, "refs", Новый Соответствие).Количество());
    Отчет.Вставить("updatedAt", (XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z"));
    Отчет.Вставить("incomplete", СтрРазделить("ready,done,failed,stopped", ",").Найти(Задание.core.phase) = Неопределено);
    Отчет.Вставить("publicationStartedAt", ?(ЕстьПоле(Задание.core, "publicationStartedAt"), XMLСтрока(Поле(Задание.core, "publicationStartedAt", Дата(1, 1, 1))) + "Z", ""));
    АктивноеВремя = 0;
    Для Каждого Замер Из Метрики Цикл Если СтрРазделить("startTotal,batch,publicationTotal", ",").Найти(Замер.phase) <> Неопределено Тогда АктивноеВремя = АктивноеВремя + Замер.ms; КонецЕсли; КонецЦикла;
    Отчет.Вставить("activeOperationMs", АктивноеВремя);
    Отчет.Вставить("mode", Поле(Задание.core, "executionMode", "sync"));
    Если ЕстьПоле(Задание.core, "preparationFinishedAt") Тогда Отчет.Вставить("preparationElapsedSeconds", Макс(0, Задание.core.preparationFinishedAt - Задание.core.startedAt)); КонецЕсли;
    Если ЕстьПоле(Задание.core, "publicationFinishedAt") Тогда Отчет.Вставить("publicationElapsedSeconds", Макс(0, Задание.core.publicationFinishedAt - Задание.core.publicationStartedAt)); КонецЕсли;
    Возврат JSONИзЗначения(Отчет);
КонецФункции
Функция ПроверитьСохраненнуюРедакциюПодготовки(Корень, ИмяНабора, ПравилаJSON, ПроверенныеРедакции = Неопределено) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON);
    Последняя = ПоследняяРедакцияПравилПроекта(Корень, Поле(Правила, "targetParticipantId"), ИмяНабора, ПроверенныеРедакции);
    Если Последняя = Неопределено Или Не РавныЗначенияКонтракта(Последняя, Правила) Тогда
        ОшибкаКонтракта("project.unsaved", НСтр("ru='Перед подготовкой сохраните текущую редакцию правил. Если файл изменён другим сеансом, откройте его заново.'"));
    КонецЕсли;
    Возврат ПроверенныйUUIDПроекта(Поле(Последняя, "rulesId"));
КонецФункции
Функция ОписаниеТипаРедактораПроекта(ОписаниеJSON) Экспорт
    Узел = Новый Структура("kind,description", "TypeDescription", ЗначениеИзJSON(ОписаниеJSON));
    ПроверитьКонтракт("value", Узел);
    Возврат РазрешитьЗначениеПакета(Узел, Новый Соответствие, Новый Структура("objects", Новый Массив)).value;
КонецФункции
Функция НормализоватьЗначениеРедактора(Значение) Экспорт
    Узел = НормализоватьЗначение(Значение);
    // Непустую ссылку проверяет тот же сервис, что применяется при исполнении отбора.
    Если Поле(Узел, "kind") = "Ref" Тогда ЗначениеОтбораИсточника(Узел); КонецЕсли;
    Возврат JSONИзЗначения(Узел);
КонецФункции
Функция НативноеЗначениеРедактора(JSONЗначения) Экспорт
    Возврат ЗначениеПараметраИсточника(ЗначениеИзJSON(JSONЗначения));
КонецФункции
Функция ПредставлениеЗначенияРедактора(JSONЗначения) Экспорт
    Попытка Возврат Строка(НативноеЗначениеРедактора(JSONЗначения));
    Исключение Возврат СтрШаблон(НСтр("ru='Ошибка значения: %1'"), ОписаниеОшибки()); КонецПопытки;
КонецФункции
Функция ТипИсследованияРедактора() Экспорт
    Типы = Новый Массив;
    Типы.Добавить(Тип("Строка")); Типы.Добавить(Тип("Число")); Типы.Добавить(Тип("Дата")); Типы.Добавить(Тип("Булево"));
    Для Каждого Справочник Из Метаданные.Справочники Цикл Типы.Добавить(Тип("СправочникСсылка." + Справочник.Имя)); Прервать; КонецЦикла;
    Для Каждого Перечисление Из Метаданные.Перечисления Цикл Типы.Добавить(Тип("ПеречислениеСсылка." + Перечисление.Имя)); Прервать; КонецЦикла;
    Возврат JSONИзЗначения(КодироватьОписаниеТипов(Новый ОписаниеТипов(Типы, Новый КвалификаторыЧисла(10, 2))));
КонецФункции
Функция ПредставлениеТипаПроекта(ОписаниеJSON) Экспорт
    Возврат ПредставлениеТипаПоля(ЗначениеИзJSON(ОписаниеJSON));
КонецФункции
Функция ПредставлениеТипаПоля(Описание)
    Части = Новый Массив;
    Для Каждого Имя Из Поле(Описание, "types") Цикл
        Представление = Имя;
        Если Имя = "Number" Тогда
            Квалификатор = Поле(Описание, "number"); Представление = СтрШаблон("Число (%1, %2)", Поле(Квалификатор, "digits"), Поле(Квалификатор, "scale"));
            Если Поле(Квалификатор, "sign") = "nonnegative" Тогда Представление = Представление + ", неотрицательное"; КонецЕсли;
        ИначеЕсли Имя = "String" Или Имя = "Binary" Тогда
            Квалификатор = Поле(Описание, ?(Имя = "String", "string", "binary"));
            Представление = ?(Имя = "String", "Строка", "Двоичные данные") + " (" + ?(Поле(Квалификатор, "length") = 0, "неограниченная длина", Строка(Поле(Квалификатор, "length"))) + ")";
            Если Поле(Квалификатор, "lengthKind") = "fixed" Тогда Представление = Представление + ", фиксированная длина"; КонецЕсли;
        ИначеЕсли Имя = "Boolean" Тогда Представление = "Булево";
        ИначеЕсли Имя = "Date" Тогда
            ПредставленияДаты = Новый Структура("dateTime,date,time", "дата и время", "дата", "время");
            ЧастьДаты = Поле(Поле(Описание, "date"), "part"); Представление = "Дата (" + Поле(ПредставленияДаты, ЧастьДаты, ЧастьДаты) + ")";
        ИначеЕсли Имя = "Null" Тогда Представление = "NULL";
        ИначеЕсли Имя = "Undefined" Тогда Представление = "Неопределено";
        ИначеЕсли Имя = "UUID" Тогда Представление = "Уникальный идентификатор";
        ИначеЕсли Имя = "Type" Тогда Представление = "Тип";
        ИначеЕсли Имя = "TypeDescription" Тогда Представление = "Описание типов";
        Иначе
            ЧастиИмени = СтрРазделить(Имя, ".");
            Если ЧастиИмени.Количество() = 2 И СтрРазделить("Справочник,Документ,Перечисление,ПланВидовХарактеристик,ПланСчетов", ",").Найти(ЧастиИмени[0]) <> Неопределено Тогда
                Представление = ЧастиИмени[0] + "Ссылка." + ЧастиИмени[1];
            КонецЕсли;
        КонецЕсли;
        Части.Добавить(Представление);
    КонецЦикла;
    Возврат ?(Части.Количество() = 0, "Тип не определён", СтрСоединить(Части, "; "));
КонецФункции
Функция КаноническийUUIDОбъекта(Значение) Экспорт
    Если ТипЗнч(Значение) <> Тип("Строка") И ТипЗнч(Значение) <> Тип("УникальныйИдентификатор") Тогда
        ОшибкаКонтракта("query.uuid.type", НСтр("ru='UUID должен быть строкой канонического формата или значением УникальныйИдентификатор.'"));
    КонецЕсли;
    Текст = НРег(Строка(Значение));
    Если Не СтрПодобнаПоРегулярномуВыражению(Текст, "^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$") Тогда
        ОшибкаКонтракта("query.uuid.format", НСтр("ru='Неверный формат UUID: требуется 36 символов с дефисами.'"));
    КонецЕсли;
    Если Текст = "00000000-0000-0000-0000-000000000000" Тогда ОшибкаКонтракта("query.uuid.empty", НСтр("ru='Нулевой UUID не идентифицирует объект.'")); КонецЕсли;
    Возврат НРег(Строка(Новый УникальныйИдентификатор(Текст)));
КонецФункции
Функция ПредставлениеКлючейПравила(ПравилаJSON, Идентификатор) Экспорт
    Правило = ПравилоПоИдентификатору(ПравилаРедактораИзJSON(ПравилаJSON), Идентификатор); Строки = Новый Массив;
    Если СтрРазделить("sourceReference,virtual", ",").Найти(Поле(Поле(Правило, "identity"), "kind")) <> Неопределено Тогда Строки.Добавить("UUID — автоматически"); КонецЕсли;
    Номер = 0;
    Для Каждого Ключ Из Поле(Правило, "matchKeys") Цикл Номер = Номер + 1; Строки.Добавить("Ключ " + XMLСтрока(Номер) + ": " + СтрСоединить(Ключ, " + ")); КонецЦикла;
    Возврат СтрСоединить(Строки, Символы.ПС);
КонецФункции
Процедура ДобавитьСхемуТипаПровайдера(Схема, Описание)
    Для Каждого Сохраненное Из Поле(Схема, "objects") Цикл
        Если Поле(Сохраненное, "name") <> Поле(Описание, "name") Тогда Продолжить; КонецЕсли;
        Если Поле(Сохраненное, "kind") <> Поле(Описание, "kind") Тогда ОшибкаКонтракта("query.namespace", НСтр("ru='Одно пространство идентичности содержит несовместимые виды объектов.'")); КонецЕсли;
        Для Каждого ПолеОписания Из Поле(Описание, "fields") Цикл
            Найдено = Ложь;
            Для Каждого ПолеСохраненного Из Поле(Сохраненное, "fields") Цикл
                Если Поле(ПолеСохраненного, "name") <> Поле(ПолеОписания, "name") Тогда Продолжить; КонецЕсли;
                Найдено = Истина;
                Если Не РавныЗначенияКонтракта(Поле(ПолеСохраненного, "type"), Поле(ПолеОписания, "type")) Тогда ПолеСохраненного.Вставить("type", ОбъединитьОписанияТиповНазначений(Поле(ПолеСохраненного, "type"), Поле(ПолеОписания, "type"))); КонецЕсли;
            КонецЦикла;
            Если Не Найдено Тогда Поле(Сохраненное, "fields").Добавить(КопияДокументаПроекта(ПолеОписания)); КонецЕсли;
        КонецЦикла;
        Возврат;
    КонецЦикла;
    Поле(Схема, "objects").Добавить(КопияДокументаПроекта(Описание));
КонецПроцедуры
Функция ПолеУчаствуетВКлючах(Правило, Имя) Экспорт
    Для Каждого Ключ Из Поле(Правило, "matchKeys") Цикл
        Если Ключ.Найти(Имя) <> Неопределено Тогда Возврат Истина; КонецЕсли;
    КонецЦикла;
    Возврат Ложь;
КонецФункции
Процедура ОбновитьИндикаторыКлючей(Правила)
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            ПолеПравила.Вставить("search", ПолеУчаствуетВКлючах(Правило, Поле(ПолеПравила, "source")));
        КонецЦикла;
    КонецЦикла;
КонецПроцедуры
Функция ЗначенияОтбораПравил(Отбор, Правила)
    Если ЕстьПоле(Отбор, "commonName") = ЕстьПоле(Отбор, "values") Тогда ОшибкаКонтракта("filter.binding", НСтр("ru='Укажите общий параметр или собственные значения условия.'")); КонецЕсли;
    Если ЕстьПоле(Отбор, "values") Тогда Возврат Поле(Отбор, "values"); КонецЕсли;
    Общие = ПодготовитьПараметрыЗапросов(Правила); Имя = Поле(Отбор, "commonName");
    Если Не ЕстьПоле(Общие, Имя) Тогда ОшибкаКонтракта("filter.parameter", НСтр("ru='Общий параметр условия не определён.'")); КонецЕсли;
    Значение = Поле(Общие, Имя);
    Если (ТипЗнч(Значение) = Тип("Массив")) <> (Поле(Отбор, "operator") = "in") Тогда ОшибкаКонтракта("filter.cardinality", НСтр("ru='Для В списке нужен общий параметр-список; для сравнения — скаляр.'")); КонецЕсли;
    Если ТипЗнч(Значение) = Тип("Массив") Тогда Возврат Значение; КонецЕсли;
    Возврат МассивИзОдногоЗначения(Значение);
КонецФункции
Функция ЭффективныеПравилаОтборов(Правила)
    Копия = КопияДокументаПроекта(Правила);
    Для Каждого Правило Из Поле(Копия, "objects") Цикл
        Узлы = МассивИзОдногоЗначения(Правило);
        Для Каждого Набор Из Поле(Правило, "datasets") Цикл Узлы.Добавить(Набор); КонецЦикла;
        Для Каждого Узел Из Узлы Цикл
            Для Каждого Отбор Из Поле(Узел, "filters", Новый Массив) Цикл
                Значения = ЗначенияОтбораПравил(Отбор, Правила);
                Отбор.Удалить("commonName"); Отбор.Вставить("values", Значения);
            КонецЦикла;
        КонецЦикла;
    КонецЦикла;
    Возврат Копия;
КонецФункции
Функция ИмяПравилаПроекта(Корень, ИдентификаторНабора, ИдентификаторПравила) Экспорт
    Документ = ПоследнееИмяПравилаПроекта(Корень, ИдентификаторНабора, ИдентификаторПравила);
    Возврат ?(Документ = Неопределено, "", Поле(Документ, "name"));
КонецФункции
Функция ПоследнееИмяПравилаПроекта(Корень, ИдентификаторНабора, ИдентификаторПравила)
    Каталог = "UI/" + ПроверенныйUUIDПроекта(ИдентификаторНабора) + "/" + КлючКаталогаИмениПравила(ИдентификаторПравила);
    Результат = Неопределено; Номер = 0;
    Для Каждого Файл Из НайтиФайлы(ПутьВПроекте(Корень, СегментыПутиПроекта(Каталог)), "name-*.json") Цикл
        Если Не СтрПодобнаПоРегулярномуВыражению(Файл.Имя, "^name-[0-9]{6}\.json$") Тогда ОшибкаКонтракта("project.ui", НСтр("ru='Неизвестный файл имени правила.'")); КонецЕсли;
        Документ = ПрочитатьДокументПроекта(Корень, Каталог + "/" + Файл.Имя);
        Если Поле(Документ, "ruleId") <> ИдентификаторПравила Или Файл.Имя <> "name-" + Формат(Поле(Документ, "revision"), "ЧЦ=6; ЧВН=; ЧГ=0") + ".json" Тогда ОшибкаКонтракта("project.ui", НСтр("ru='Повреждена история имени правила.'")); КонецЕсли;
        Если Поле(Документ, "revision") > Номер Тогда Результат = Документ; Номер = Поле(Документ, "revision"); КонецЕсли;
    КонецЦикла;
    Возврат Результат;
КонецФункции
Процедура ЗадатьИмяПравилаПроекта(Корень, ПравилаJSON, Идентификатор, Имя) Экспорт
    ОткрытьПроектОбмена(Корень); Правила = ЗначениеИзJSON(ПравилаJSON); Если ЭтоПравилоПеречисления(Идентификатор) Тогда ПараПеречисленийПроекта(Правила, Идентификатор); Иначе ПравилоПоИдентификатору(Правила, Идентификатор); КонецЕсли;
    Если ПустаяСтрока(СокрЛП(Имя)) Или СтрДлина(Имя) > 120 Тогда ОшибкаКонтракта("project.ui.name", НСтр("ru='Задайте понятное имя длиной от 1 до 120 символов.'")); КонецЕсли;
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        Предыдущее = ПоследнееИмяПравилаПроекта(Корень, Поле(Правила, "rulesId"), Идентификатор);
        Если Предыдущее <> Неопределено И Поле(Предыдущее, "name") = Имя Тогда Блокировка.Закрыть(); Возврат; КонецЕсли;
        Номер = ?(Предыдущее = Неопределено, 1, Поле(Предыдущее, "revision") + 1);
        Если Номер > 999999 Тогда ОшибкаКонтракта("project.ui.revision", НСтр("ru='Достигнут предел истории имени правила.'")); КонецЕсли;
        Каталог = "UI/" + ПроверенныйUUIDПроекта(Поле(Правила, "rulesId")) + "/" + КлючКаталогаИмениПравила(Идентификатор);
        СоздатьКаталог(ПутьВПроекте(Корень, СегментыПутиПроекта(Каталог)));
        ЗаписатьДокументПроекта(Корень, Каталог + "/name-" + Формат(Номер, "ЧЦ=6; ЧВН=; ЧГ=0") + ".json", Новый Структура("revision,ruleId,name", Номер, Идентификатор, Имя));
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецПроцедуры
Функция КлючКаталогаИмениПравила(Идентификатор)
    Если ЭтоПравилоПеречисления(Идентификатор) Тогда Возврат ХешЗначенияЗагрузки(Идентификатор); КонецЕсли;
    Возврат ПроверенныйUUIDПроекта(Идентификатор);
КонецФункции
Функция ИмпортироватьПравилаПроекта(Корень, Приемник, Путь, ИмяНабора, РабочиеJSON, БазовыеJSON) Экспорт
    ОткрытьПроектОбмена(Корень); Правила = ПрочитатьФайлКонтракта("rules", Путь); Источник = ИсточникПроекта(Корень);
    Если Источник = Неопределено Тогда ОшибкаКонтракта("project.source", НСтр("ru='Сначала создайте профиль источника.'")); КонецЕсли;
    Рабочие = ЗначениеИзJSON(РабочиеJSON); ПроверитьКонтракт("rules", Рабочие);
    ПроверитьНаправление(Рабочие, Поле(Источник, "participantId"), Приемник);
    Схема = ПоследняяСхемаПроекта(Корень, Приемник);
    Если Схема = Неопределено Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Перед импортом набора подготовьте схему приёмника.'")); КонецЕсли;
    Своя = Поле(Правила, "rulesId") = Поле(Рабочие, "rulesId") И Поле(Правила, "sourceParticipantId") = Поле(Рабочие, "sourceParticipantId") И Поле(Правила, "targetParticipantId") = Приемник;
    Если Своя Тогда
        ПутьИстории = ПутьВПроекте(Корень, СегментыПутиПроекта("Rules/" + Приемник + "/" + ПроверенноеИмяПроекта(ИмяНабора) + "/" + ИмяФайлаРедакцииПравил(Поле(Правила, "revision"))));
        ФайлИстории = Новый Файл(ПутьИстории);
        Своя = ФайлИстории.Существует();
        Если Своя Тогда Своя = РавныЗначенияКонтракта(Правила, ПрочитатьФайлКонтракта("rules", ПутьИстории)); КонецЕсли;
    КонецЕсли;
    Если Не Своя Тогда
        Идентификаторы = Новый Соответствие;
        Для Каждого Правило Из Поле(Правила, "objects") Цикл Идентификаторы.Вставить(Поле(Правило, "ruleId"), НРег(Строка(Новый УникальныйИдентификатор))); КонецЦикла;
        Для Каждого Правило Из Поле(Правила, "objects") Цикл
            Правило.Вставить("ruleId", Идентификаторы.Получить(Поле(Правило, "ruleId")));
            Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
                Если ЕстьПоле(ПолеПравила, "referenceRuleId") И ЕстьПоле(Идентификаторы, Поле(ПолеПравила, "referenceRuleId")) Тогда ПолеПравила.Вставить("referenceRuleId", Идентификаторы.Получить(Поле(ПолеПравила, "referenceRuleId"))); КонецЕсли;
            КонецЦикла;
            Для Каждого Набор Из Поле(Правило, "datasets") Цикл
                Для Каждого ПолеНабора Из Поле(Набор, "fields", Новый Массив) Цикл
                    Если ЕстьПоле(ПолеНабора, "referenceRuleId") И ЕстьПоле(Идентификаторы, Поле(ПолеНабора, "referenceRuleId")) Тогда ПолеНабора.Вставить("referenceRuleId", Идентификаторы.Получить(Поле(ПолеНабора, "referenceRuleId"))); КонецЕсли;
                КонецЦикла;
                Для Каждого Связь Из Поле(Набор, "referenceMappings", Новый Соответствие) Цикл
                    НовыйИдентификатор = Идентификаторы.Получить(Поле(Связь.Значение, "ruleId"));
                    Если НовыйИдентификатор <> Неопределено Тогда Связь.Значение.Вставить("ruleId", НовыйИдентификатор); КонецЕсли;
                КонецЦикла;
            КонецЦикла;
        КонецЦикла;
    КонецЕсли;
    Для Каждого Имя Из СтрРазделить("rulesId,sourceParticipantId,targetParticipantId,revision", ",") Цикл Правила.Вставить(Имя, Поле(Рабочие, Имя)); КонецЦикла;
    Правила.Удалить("parameterSnapshot");
    АктуализироватьСхемуПравилПроекта(Правила, Схема);
    Возврат СохранитьПравилаПроекта(Корень, ИмяНабора, JSONИзЗначения(Правила), БазовыеJSON, Истина);
КонецФункции
Процедура АктуализироватьСхемуПравилПроекта(Правила, Документ)
    Правила.Удалить("targetSchema");
    Для Каждого Карта Из Поле(Правила, "metadataMappings", Новый Массив) Цикл
        Если Лев(Поле(Карта, "source"), 13) <> "Перечисление." Тогда Продолжить; КонецЕсли;
        Попытка ВключитьЦельВПравилаПроекта(Правила, Документ, Поле(Карта, "target"));
        Исключение Если СтрНайти(ОписаниеОшибки(), "UDE_CONTRACT:") = 0 Тогда ВызватьИсключение; КонецЕсли; КонецПопытки;
    КонецЦикла;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Попытка
            ВключитьЦельВПравилаПроекта(Правила, Документ, Поле(Правило, "targetType"));
            Для Каждого Набор Из Поле(Правило, "datasets") Цикл
                Если Поле(Набор, "role") = "registerSet" Тогда ВключитьЦельВПравилаПроекта(Правила, Документ, ТипПриемникаПоКарте(Поле(Набор, "objectType", Поле(Набор, "name")), Правила)); КонецЕсли;
            КонецЦикла;
        Исключение
            // Сохраняется исходное имя отсутствующей цели; диагностика настройки блокирует подготовку.
            Если СтрНайти(ОписаниеОшибки(), "UDE_CONTRACT:") = 0 Тогда ВызватьИсключение; КонецЕсли;
        КонецПопытки;
    КонецЦикла;
    // Замыкание схемы по типам полей, включая ТЧ и составные типы.
    ПеречисленияЦели054 = Новый Соответствие;
    Для Каждого Описание054 Из Поле(Поле(Правила, "targetSchema"), "objects", Новый Массив) Цикл
        Поля054 = Новый Массив;
        Для Каждого Поле054 Из Поле(Описание054, "fields", Новый Массив) Цикл Поля054.Добавить(Поле054); КонецЦикла;
        Для Каждого Часть054 Из Поле(Описание054, "tableParts", Новый Массив) Цикл
            Для Каждого Поле054 Из Поле(Часть054, "fields", Новый Массив) Цикл Поля054.Добавить(Поле054); КонецЦикла;
        КонецЦикла;
        Для Каждого Поле054 Из Поля054 Цикл
            Для Каждого Тип054 Из Поле(Поле(Поле054, "type"), "types", Новый Массив) Цикл
                Если Лев(Тип054, 13) = "Перечисление." Тогда ПеречисленияЦели054.Вставить(Тип054, Истина); КонецЕсли;
            КонецЦикла;
        КонецЦикла;
    КонецЦикла;
    Для Каждого Тип054 Из ПеречисленияЦели054 Цикл ВключитьЦельВПравилаПроекта(Правила, Документ, Тип054.Ключ); КонецЦикла;
КонецПроцедуры
Функция ИсключитьДочернийНаборПроекта(ПравилаJSON, Идентификатор, ИмяНабора) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON);
    Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Набор = НаборПравилаЗапроса(Правила, Идентификатор, ИмяНабора);
    Если СтрРазделить("tablePart,registerSet", ",").Найти(Поле(Набор, "role")) = Неопределено Тогда
        ОшибкаКонтракта("dataset.required", НСтр("ru='Корневой обязательный набор нельзя исключить.'"));
    КонецЕсли;
    Наборы = Поле(Правило, "datasets");
    Для Индекс = 0 По Наборы.Количество() - 1 Цикл
        Если Поле(Наборы[Индекс], "name") = ИмяНабора Тогда Наборы.Удалить(Индекс); Прервать; КонецЕсли;
    КонецЦикла;
    ПроверитьКонтракт("rules", Правила);
    Возврат JSONИзЗначения(Правила);
КонецФункции
Функция СуществуетФайлПодготовки(Путь)
    Описание = Новый Файл(Путь);
    Возврат Описание.Существует();
КонецФункции
Функция НачатьПодготовкуПроекта(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, РазмерПорции, РазмерЧасти, КаталогЗадания = "", КаналЗапуска = Неопределено) Экспорт
    Если КаналЗапуска <> Неопределено Тогда
        ПроверитьРезервТекущегоЗапуска(КаналЗапуска);
        Возврат ИнициализироватьПодготовкуПроекта(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, РазмерПорции, РазмерЧасти, КаталогЗадания, КаналЗапуска);
    КонецЕсли;
    Канал = Неопределено; Исполнение = Неопределено;
    Задание = ПустоеЗаданиеФона();
    Попытка
        ПроверенныеРедакции = Новый Соответствие;
        Канал = ЗарезервироватьСинхроннуюПодготовку(Корень, ИмяНабора, ПравилаJSON, , ПроверенныеРедакции);
        Исполнение = ОткрытьИсполнениеПодготовки(Канал);
        ПроверитьРезервТекущегоЗапуска(Канал);
        Задание = ИнициализироватьПодготовкуПроекта(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, РазмерПорции, РазмерЧасти,
            КаталогКаналаФоновойПодготовки(Канал) + "/work", Канал, ПроверенныеРедакции);
        Задание.Вставить("preparationLease", Канал);
        ОбновитьВладельцаФоновойПодготовки(Канал);
    Исключение
        Задание.core.phase = "failed"; Задание.core.message = ОписаниеОшибки();
        ЗарегистрироватьОшибкуПодготовки(Задание.core, Задание.core.message);
    КонецПопытки;
    Если Исполнение <> Неопределено Тогда Исполнение.Закрыть(); КонецЕсли;
    Если Канал <> Неопределено И Задание.core.phase <> "read" Тогда
        ЗавершитьРезервСинхроннойПодготовки(Задание, Канал);
    КонецЕсли;
    Возврат Задание;
КонецФункции
Функция ПродолжитьПодготовкуПроекта(Задание, Остановить = Ложь) Экспорт
    Если Не ЕстьПоле(Задание, "preparationLease") Тогда Возврат ПродолжитьЯдроПодготовкиПроекта(Задание, Остановить); КонецЕсли;
    Если Задание.core.phase <> "read" Тогда Возврат Задание; КонецЕсли;
    Канал = Задание.preparationLease; Исполнение = Неопределено;
    Попытка
        Исполнение = ОткрытьИсполнениеПодготовки(Канал);
        ПроверитьРезервТекущегоЗапуска(Канал);
        ОбновитьВладельцаФоновойПодготовки(Канал);
        Задание = ПродолжитьЯдроПодготовкиПроекта(Задание, Остановить);
        ОбновитьВладельцаФоновойПодготовки(Канал);
    Исключение
        Задание.core.phase = "failed"; Задание.core.message = ОписаниеОшибки();
        ЗарегистрироватьОшибкуПодготовки(Задание.core, Задание.core.message);
    КонецПопытки;
    Если Исполнение <> Неопределено Тогда Исполнение.Закрыть(); КонецЕсли;
    Если Задание.core.phase <> "read" Тогда
        ЗавершитьРезервСинхроннойПодготовки(Задание, Канал);
    КонецЕсли;
    Возврат Задание;
КонецФункции
Процедура ЗавершитьРезервСинхроннойПодготовки(Задание, Канал)
    Попытка
        Если СуществуетФайлПодготовки(КаталогКаналаФоновойПодготовки(Канал)) Тогда ОтметитьЗавершениеКаналаПодготовки(Канал); КонецЕсли;
        ОсвободитьРезервФоновойПодготовки(Канал);
    Исключение
        Задание.core.phase = "failed"; Задание.core.message = ОписаниеОшибки();
        ЗарегистрироватьОшибкуПодготовки(Задание.core, Задание.core.message, Поле(Задание.core, "currentRule", ""), Поле(Задание.core, "currentPath", ""));
    КонецПопытки;
КонецПроцедуры
Функция ИсследоватьПолнуюСхемуПриемника(Участник) Экспорт
    // Исследование границ старого адаптера. Ни один сбой не считается полным описанием.
    Схема = Новый Структура("formatVersion,participantId,configuration,objects", 1, Участник, СведенияОКонфигурацииВыгрузки(), Новый Массив);
    Диагностика = Новый Массив;
    Для Каждого Коллекция Из КоллекцииСхемыПроекта() Цикл
        Для Каждого Описание Из Коллекция Цикл
            Схема.objects.Добавить(ОписаниеОбъектаДляПроекта(Описание, Диагностика));
        КонецЦикла;
    КонецЦикла;
    ПроверитьКонтракт("metadata", Схема);
    Возврат Новый Структура("schema,unsupported", Схема, Диагностика);
КонецФункции
Функция КоллекцииСхемыПроекта()
    Коллекции = Новый Массив;
    Коллекции.Добавить(Метаданные.Константы); Коллекции.Добавить(Метаданные.Справочники); Коллекции.Добавить(Метаданные.Документы);
    Коллекции.Добавить(Метаданные.ПланыВидовХарактеристик); Коллекции.Добавить(Метаданные.ПланыСчетов);
    Коллекции.Добавить(Метаданные.ПланыВидовРасчета);
    Коллекции.Добавить(Метаданные.РегистрыСведений); Коллекции.Добавить(Метаданные.РегистрыНакопления); Коллекции.Добавить(Метаданные.РегистрыБухгалтерии);
    Коллекции.Добавить(Метаданные.Перечисления); Возврат Коллекции;
КонецФункции
Функция ОписаниеОбъектаДляПроекта(Описание, Диагностика)
    Попытка Возврат ОписаниеОбъектаСхемыЦели(Описание.ПолноеИмя());
    Исключение
        Диагностика.Добавить(Новый Структура("object,field,error", Описание.ПолноеИмя(), "", ОписаниеОшибки()));
        Возврат ЧастичнаяСхемаПроекта(Описание, Диагностика);
    КонецПопытки;
КонецФункции
Функция ЧастичнаяСхемаПроекта(Описание, Диагностика)
    Имя = Описание.ПолноеИмя(); Вид = СтрРазделить(Имя, ".")[0];
    Виды = Новый Соответствие;
    Виды.Вставить("Справочник", "Catalog"); Виды.Вставить("Документ", "Document");
    Виды.Вставить("ПланВидовХарактеристик", "CharacteristicPlan"); Виды.Вставить("ПланСчетов", "AccountPlan"); Виды.Вставить("ПланВидовРасчета", "CalculationPlan");
    Виды.Вставить("РегистрСведений", "InformationRegister"); Виды.Вставить("РегистрНакопления", "AccumulationRegister");
    Виды.Вставить("РегистрБухгалтерии", "AccountingRegister");
    Виды.Вставить("Константа", "Constant");
    Схема = Новый Структура("kind,name,fields,tableParts,ownerTypes,hierarchy,predefined,recorders,keyFields,specialProperties,contractOrigin",
        Виды.Получить(Вид), Имя, Новый Массив, Новый Массив, Новый Массив, "none", Новый Массив, Новый Массив, Новый Массив, Новый Соответствие, "actualSource");
    Если Вид = "Константа" Тогда
        ДобавитьПоддержанноеПолеПроекта(Схема.fields, ПолеЗначенияКонстанты(Описание), Ложь, Имя, Диагностика);
        Возврат Схема;
    КонецЕсли;
    Для Каждого ОписаниеПоля Из Описание.СтандартныеРеквизиты Цикл
        Если ПрименимоСтандартноеПолеВыгрузки(Описание, ОписаниеПоля.Имя) Тогда
            ДобавитьПоддержанноеПолеПроекта(Схема.fields, ОписаниеПоля, Истина, Имя, Диагностика);
        КонецЕсли;
    КонецЦикла;
    Для Каждого ОписаниеПоля Из Описание.Реквизиты Цикл ДобавитьПоддержанноеПолеПроекта(Схема.fields, ОписаниеПоля, Ложь, Имя, Диагностика); КонецЦикла;
    Для Каждого ОписаниеПоля Из ОбщиеПоляВыгрузки(Описание) Цикл ДобавитьПоддержанноеПолеПроекта(Схема.fields, ОписаниеПоля, Ложь, Имя, Диагностика); КонецЦикла;
    Если Вид = "ПланСчетов" Тогда Схема.hierarchy = "items"; КонецЕсли;
    Если СтрРазделить("Справочник,Документ,ПланВидовХарактеристик,ПланСчетов,ПланВидовРасчета", ",").Найти(Вид) <> Неопределено Тогда
        Для Каждого Часть Из Описание.ТабличныеЧасти Цикл
            Поля = Новый Массив;
            Для Каждого ОписаниеПоля Из Часть.Реквизиты Цикл ДобавитьПоддержанноеПолеПроекта(Поля, ОписаниеПоля, Ложь, Имя + "." + Часть.Имя, Диагностика); КонецЦикла;
            Схема.tableParts.Добавить(Новый Структура("name,fields", Часть.Имя, Поля));
        КонецЦикла;
    Иначе
        // Полная схема ключей регистров требует штатного адаптера. Частичный регистр не разрешается для настройки.
        Диагностика.Добавить(Новый Структура("object,field,error", Имя, "*", НСтр("ru='Полный ключ регистра не подтверждён; настройка этого объекта заблокирована.'")));
    КонецЕсли;
    Возврат Схема;
КонецФункции
Процедура ДобавитьПоддержанноеПолеПроекта(Поля, Описание, Стандартное, Имя, Диагностика)
    Попытка
        Поля.Добавить(ОписаниеПоляВыгрузки(Описание, Стандартное));
    Исключение
        Типы = Новый Массив;
        Для Каждого ТипПоля Из Описание.Тип.Типы() Цикл Типы.Добавить(Строка(ТипПоля)); КонецЦикла;
        Диагностика.Добавить(Новый Структура("object,field,error", Имя, Описание.Имя,
            СтрСоединить(Типы, ", ") + ": " + ОписаниеОшибки()));
    КонецПопытки;
КонецПроцедуры
Функция СоздатьКаналФоновойПодготовки(Корень, Вид = "sync", ИмяНабора = "", ХешПравил = "", ИдентификаторНабора = "") Экспорт
    Проект = ОткрытьПроектОбмена(Корень);
    Канал = Новый Структура("root,runId,token,startedAt,kind,monitorVersion,baseId,projectId,rulesName,rulesHash,rulesId",
        Проект.root, НРег(Строка(Новый УникальныйИдентификатор)), НРег(Строка(Новый УникальныйИдентификатор)),
        ТекущаяУниверсальнаяДата(), Вид, 2, ИдентичностьБазыФона(), Поле(Проект.passport, "projectId"), ИмяНабора, ХешПравил, ИдентификаторНабора);
    Каталог = КаталогКаналаФоновойПодготовки(Канал);
    СоздатьКаталог(Каталог + "/work");
    Маркер = Новый Структура("runId,token,startedAt,kind,monitorVersion,baseId,projectId,rulesName,rulesHash,rulesId",
        Канал.runId, Канал.token, XMLСтрока(Канал.startedAt) + "Z", Канал.kind, Канал.monitorVersion,
        Канал.baseId, Канал.projectId, Канал.rulesName, Канал.rulesHash, Канал.rulesId);
    ЗаписатьДокументПроекта(Канал.root, ПутьКаналаФона(Канал, "run.json"), Маркер);
    Если СинхронныйКаналВыгрузки(Канал) Тогда ЗаписатьНовыйТекстФайла(Каталог + "/channel.lock", ""); КонецЕсли;
    Если СинхронныйКаналВыгрузки(Канал) Тогда ОбновитьВладельцаФоновойПодготовки(Канал); КонецЕсли;
    Возврат Канал;
КонецФункции
Функция СинхронныйКаналВыгрузки(Канал)
    Возврат Канал.kind = "sync" Или Канал.kind = "syncPublication";
КонецФункции
Функция ПутьКаналаФона(Канал, ИмяФайла)
    Возврат ОтносительныйКаталогКаналаФона(Канал) + "/" + ПроверенноеИмяПроекта(ИмяФайла);
КонецФункции
Функция ОтносительныйКаталогКаналаФона(Канал)
    Возврат "Preparations/run-" + ПроверенныйUUIDПроекта(Канал.runId);
КонецФункции
Функция КаталогКаналаФоновойПодготовки(Канал) Экспорт
    Возврат ПутьВПроекте(Канал.root, СегментыПутиПроекта("Preparations/run-" + ПроверенныйUUIDПроекта(Канал.runId)));
КонецФункции
Процедура ПроверитьПринадлежностьКаналаФона(Канал)
    Маркер = ПрочитатьДокументПроекта(Канал.root, ПутьКаналаФона(Канал, "run.json"));
    Если Поле(Маркер, "runId") <> Канал.runId Или Поле(Маркер, "token") <> Канал.token
        Или Поле(Маркер, "monitorVersion") <> Поле(Канал, "monitorVersion")
        Или Поле(Маркер, "kind") <> Поле(Канал, "kind") Или Поле(Маркер, "baseId") <> Поле(Канал, "baseId")
        Или Поле(Маркер, "projectId") <> Поле(Канал, "projectId")
        Или Поле(Маркер, "rulesId", "") <> Поле(Канал, "rulesId", "") Тогда
        ОшибкаКонтракта("background.owner", НСтр("ru='Временные ресурсы не принадлежат этому запуску подготовки.'"));
    КонецЕсли;
КонецПроцедуры
Функция ОткрытьКаналФона(Канал)
    ПроверитьПринадлежностьКаналаФона(Канал);
    Возврат Новый ФайловыйПоток(КаталогКаналаФоновойПодготовки(Канал) + "/channel.lock", РежимОткрытияФайла.Открыть, ДоступКФайлу.ЧтениеИЗапись);
КонецФункции
Функция ОткрытьКаналФонаЕслиДоступен(Канал)
    Попытка Возврат ОткрытьКаналФона(Канал);
    Исключение
        // Только известный код sharing violation Windows. Права, отсутствие
        // каталога и повреждение маркера остаются ошибками, а не занятостью.
        Если СтрНайти(ОписаниеОшибки(), "32(0x00000020)") > 0 Тогда Возврат Неопределено; КонецЕсли;
        ВызватьИсключение;
    КонецПопытки;
КонецФункции
Процедура ЗаменитьСлужебныйДокументФона(Канал, Имя, Данные)
    // Вызывается только под короткой блокировкой канала. Имена фиксированы кодом.
    Если Имя <> "owner.json" Тогда ОшибкаКонтракта("background.file", НСтр("ru='Недопустимый служебный файл подготовки.'")); КонецЕсли;
    Если СуществуетФайлПодготовки(КаталогКаналаФоновойПодготовки(Канал) + "/expired.json") Тогда
        ОшибкаКонтракта("background.stale", НСтр("ru='Ресурсы этого запуска уже освобождаются. Подготовьте состав заново.'"));
    КонецЕсли;
    Путь = КаталогКаналаФоновойПодготовки(Канал) + "/" + Имя;
    Если СуществуетФайлПодготовки(Путь) Тогда УдалитьФайлы(Путь); КонецЕсли;
    ЗаписатьДокументПроекта(Канал.root, ПутьКаналаФона(Канал, Имя), Данные);
КонецПроцедуры
Процедура ОбновитьВладельцаФоновойПодготовки(Канал) Экспорт
    Если Не СинхронныйКаналВыгрузки(Канал) Тогда Возврат; КонецЕсли;
    Блокировка = ОткрытьКаналФонаЕслиДоступен(Канал);
    Если Блокировка = Неопределено Тогда Канал.Вставить("heartbeatPending", Истина); Возврат; КонецЕсли;
    Попытка
        ЗаменитьСлужебныйДокументФона(Канал, "owner.json", Новый Структура("seenAt", (XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z")));
        Канал.Вставить("heartbeatPending", Ложь);
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецПроцедуры
Функция ВладелецФоновойПодготовкиДоступен(Канал)
    ПроверитьПринадлежностьКаналаФона(Канал);
    Блокировка = ОткрытьКаналФонаЕслиДоступен(Канал);
    Если Блокировка = Неопределено Тогда Возврат Истина; КонецЕсли;
    Попытка
        Владелец = ПрочитатьДокументПроекта(Канал.root, ПутьКаналаФона(Канал, "owner.json"));
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
    Возврат ТекущаяУниверсальнаяДата() - XMLЗначение(Тип("Дата"), Поле(Владелец, "seenAt")) <= 120;
КонецФункции
Процедура ЗапроситьОстановкуФоновойПодготовки(Канал) Экспорт
    ПроверитьПринадлежностьКаналаФона(Канал);
    ПроверитьОбластьЗапускаБСП(Канал);
    Путь = ПутьКаналаФона(Канал, "cancel.json");
    АбсолютныйПуть = ПутьВПроекте(Канал.root, СегментыПутиПроекта(Путь));
    Если Не СуществуетФайлПодготовки(АбсолютныйПуть) Тогда
        Попытка ЗаписатьДокументПроекта(Канал.root, Путь, Новый Структура("runId,token", Канал.runId, Канал.token));
        Исключение
            Если Не СуществуетФайлПодготовки(АбсолютныйПуть) Тогда ВызватьИсключение; КонецЕсли;
        КонецПопытки;
    КонецЕсли;
    Маркер = ПрочитатьДокументПроекта(Канал.root, Путь);
    Если Поле(Маркер, "runId") <> Канал.runId Или Поле(Маркер, "token") <> Канал.token Тогда
        ОшибкаКонтракта("background.stop", НСтр("ru='Команда остановки не принадлежит запуску.'"));
    КонецЕсли;
КонецПроцедуры
Функция ЗапрошенаОстановкаФона(Канал)
    ПроверитьПринадлежностьКаналаФона(Канал);
    Если СуществуетФайлПодготовки(КаталогКаналаФоновойПодготовки(Канал) + "/cancel.json") Тогда Возврат Истина; КонецЕсли;
    Возврат СинхронныйКаналВыгрузки(Канал) И Не ВладелецФоновойПодготовкиДоступен(Канал);
КонецФункции
Процедура УдалитьРесурсыФоновогоЗапуска(Канал) Экспорт
    Если Не СинхронныйКаналВыгрузки(Канал) Тогда Возврат; КонецЕсли;
    ПроверитьПринадлежностьКаналаФона(Канал);
    // Каталог вычисляется заново из проверенного корня и UUID, а не берётся из результата задания.
    Каталог = КаталогКаналаФоновойПодготовки(Канал);
    ОсвободитьРезервФоновойПодготовки(Канал);
    УдалитьФайлы(Каталог);
КонецПроцедуры
Функция ПутьРезерваНабора(ИдентификаторНабора, ИмяФайла)
    Возврат "Preparations/locks/" + ПроверенныйUUIDПроекта(ИдентификаторНабора) + "/" + ИмяФайла;
КонецФункции
Процедура ЗаписатьРезервНабора(Канал)
    Каталог = ПутьВПроекте(Канал.root, СегментыПутиПроекта("Preparations/locks/" + ПроверенныйUUIDПроекта(Канал.rulesId)));
    СоздатьКаталог(Каталог);
    ПутьИсполнения = Каталог + "/execution.lock";
    Если Не СуществуетФайлПодготовки(ПутьИсполнения) Тогда ЗаписатьНовыйТекстФайла(ПутьИсполнения, ""); КонецЕсли;
    ЗаписатьДокументПроекта(Канал.root, ПутьРезерваНабора(Канал.rulesId, "active.json"),
        Новый Структура("runId,token,startedAt,kind,monitorVersion,rulesId",
            Канал.runId, Канал.token, XMLСтрока(Канал.startedAt), Канал.kind, Канал.monitorVersion, Канал.rulesId));
КонецПроцедуры
Функция ОткрытьИсполнениеПодготовки(Канал)
    Путь = ПутьВПроекте(Канал.root, СегментыПутиПроекта(ПутьРезерваНабора(Канал.rulesId, "execution.lock")));
    Возврат Новый ФайловыйПоток(Путь, РежимОткрытияФайла.Открыть, ДоступКФайлу.ЧтениеИЗапись);
КонецФункции
Функция ЗарезервироватьСинхроннуюПодготовку(Корень, ИмяНабора, ПравилаJSON, Вид = "sync", ПроверенныеРедакции = Неопределено)
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        ИдентификаторНабора = ПроверитьСохраненнуюРедакциюПодготовки(Корень, ИмяНабора, ПравилаJSON, ПроверенныеРедакции);
        ПроверитьРезервФоновойПодготовки(Корень, ИдентификаторНабора);
        Канал = СоздатьКаналФоновойПодготовки(Корень, Вид, ИмяНабора, ХешЗначенияЗагрузки(ПравилаJSON), ИдентификаторНабора);
        ЗаписатьРезервНабора(Канал);
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
    Возврат Канал;
КонецФункции
Процедура ПроверитьРезервТекущегоЗапуска(Канал)
    ОтносительныйПуть = ПутьРезерваНабора(Канал.rulesId, "active.json");
    Если Не СуществуетФайлПодготовки(ПутьВПроекте(Канал.root, СегментыПутиПроекта(ОтносительныйПуть))) Тогда
        ОшибкаКонтракта("background.stale", НСтр("ru='Запуск больше не владеет резервом набора правил.'"));
    КонецЕсли;
    Резерв = ПрочитатьДокументПроекта(Канал.root, ОтносительныйПуть);
    Если Поле(Резерв, "runId") <> Канал.runId Или Поле(Резерв, "token") <> Канал.token
        Или Поле(Резерв, "rulesId") <> Канал.rulesId Или Поле(Резерв, "kind") <> Канал.kind Тогда
        ОшибкаКонтракта("background.stale", НСтр("ru='Запуск утратил владение резервом набора правил.'"));
    КонецЕсли;
    ПроверитьПринадлежностьКаналаФона(Канал);
КонецПроцедуры
Процедура ОтметитьЗавершениеКаналаПодготовки(Канал, ИдентификаторЗадания = "")
    Блокировка = ОткрытьКаналФона(Канал);
    Попытка
        Если Не СуществуетФайлПодготовки(КаталогКаналаФоновойПодготовки(Канал) + "/finished.json") Тогда
            ЗаписатьДокументПроекта(Канал.root, ПутьКаналаФона(Канал, "finished.json"), Новый Структура("jobId", ИдентификаторЗадания));
        КонецЕсли;
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецПроцедуры
Функция КаталогРаботыЯдраПодготовки(Предложенный, Префикс)
    Если ПустаяСтрока(Предложенный) Тогда Возврат КаталогВременныхФайлов() + Префикс + Строка(Новый УникальныйИдентификатор); КонецЕсли;
    Каталог = КореньКаталогаПроекта(Предложенный);
    Если НайтиФайлы(Каталог, "*").Количество() <> 0 Тогда ОшибкаКонтракта("export.workspace", НСтр("ru='Рабочий каталог подготовки должен быть новым и пустым.'")); КонецЕсли;
    Возврат Каталог;
КонецФункции
Процедура ОсвободитьРесурсыПодготовки(Задание) Экспорт
    Если Не ЕстьПоле(Задание, "preparationLease") Тогда Возврат; КонецЕсли;
    Если Задание.core.phase = "read" Тогда ОшибкаКонтракта("background.active", НСтр("ru='Перед очисткой необходимо остановить подготовку.'")); КонецЕсли;
    Канал = Задание.preparationLease;
    Если ПустаяСтрока(Поле(Канал, "rulesId", "")) Тогда Возврат; КонецЕсли;
    Если СуществуетФайлПодготовки(КаталогКаналаФоновойПодготовки(Канал)) Тогда УдалитьРесурсыФоновогоЗапуска(Канал); КонецЕсли;
КонецПроцедуры
Процедура ОсвободитьРезервФоновойПодготовки(Канал)
    Блокировка = ОткрытьБлокировкуПроекта(Канал.root);
    Попытка
        ОтносительныйПуть = ПутьРезерваНабора(Канал.rulesId, "active.json");
        Путь = ПутьВПроекте(Канал.root, СегментыПутиПроекта(ОтносительныйПуть));
        Если СуществуетФайлПодготовки(Путь) Тогда
            Резерв = ПрочитатьДокументПроекта(Канал.root, ОтносительныйПуть);
            Если Поле(Резерв, "runId") = Канал.runId И Поле(Резерв, "token") = Канал.token
                И Поле(Резерв, "rulesId") = Канал.rulesId Тогда
                УдалитьФайлы(Путь);
            КонецЕсли;
        КонецЕсли;
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецПроцедуры
Функция ОписаниеЕдинственногоТипаПараметра(Имя) Экспорт
    Описание = КодироватьОписаниеТипов(Новый ОписаниеТипов("Строка"));
    Описание.Вставить("types", МассивИзОдногоЗначения(Имя));
    ОписаниеТипаРедактораПроекта(JSONИзЗначения(Описание));
    Возврат JSONИзЗначения(Описание);
КонецФункции
Функция ЗначениеКомпактногоПараметра(Знач Значение, ИмяТипа) Экспорт
    Если ИмяТипа = "UUID" Тогда
        Попытка Значение = Новый УникальныйИдентификатор(СокрЛП(Строка(Значение)));
        Исключение ОшибкаКонтракта("parameter.uuid", НСтр("ru='Введите корректный UUID либо явно нажмите Сгенерировать.'")); КонецПопытки;
    ИначеЕсли ИмяТипа = "Undefined" Тогда Значение = Неопределено;
    ИначеЕсли ИмяТипа = "Null" Тогда Значение = Null; КонецЕсли;
    ПроверитьТипЗначенияПараметра(ЗначениеИзJSON(ОписаниеЕдинственногоТипаПараметра(ИмяТипа)), Значение);
    Возврат ЗначениеИзJSON(НормализоватьЗначениеРедактора(Значение));
КонецФункции
Процедура ПроверитьТипЗначенияПараметра(Описание, Значение)
    ПроверитьЕдинственныйТипПараметра(Описание);
    Типы = Поле(Описание, "types");
    // Пустое платформенное ОписаниеТипов не содержит тип Неопределено.
    Если Типы.Количество() = 1 И Типы[0] = "Undefined" И Значение = Неопределено Тогда Возврат; КонецЕсли;
    ТипПараметра = ОписаниеТипаРедактораПроекта(JSONИзЗначения(Описание));
    ПроверитьЗначениеПоляЦели(Новый Структура("Тип", ТипПараметра), Значение);
КонецПроцедуры
Процедура ПроверитьЕдинственныйТипПараметра(Описание)
    Если Поле(Описание, "types").Количество() <> 1 Тогда ОшибкаКонтракта("query.parameter.type", НСтр("ru='Параметр должен иметь ровно один тип. Создайте настройку параметра заново.'")); КонецЕсли;
КонецПроцедуры
Функция ПредставлениеПараметраРедактора(Параметр) Экспорт
    Если Не ЕстьПоле(Параметр, "value") И Не ЕстьПоле(Параметр, "values") Тогда Возврат НСтр("ru='Не задано'"); КонецЕсли;
    Если ЕстьПоле(Параметр, "value") Тогда Возврат ЯвноеПредставлениеЗначения(Поле(Параметр, "value")); КонецЕсли;
    Значения = Поле(Параметр, "values"); Части = Новый Массив;
    Для Индекс = 0 По Мин(Значения.Количество(), 5) - 1 Цикл Части.Добавить(ЯвноеПредставлениеЗначения(Значения[Индекс])); КонецЦикла;
    Возврат "[" + СтрСоединить(Части, "; ") + "] (" + Строка(Значения.Количество()) + ")";
КонецФункции
Функция ЯвноеПредставлениеЗначения(Узел)
    Вид = Поле(Узел, "kind");
    Если Вид = "String" Тогда Возврат """" + Поле(Узел, "value") + """"; КонецЕсли;
    Если Вид = "EmptyRef" Тогда Возврат НСтр("ru='Пустая ссылка: '") + Поле(Узел, "type"); КонецЕсли;
    Если Вид = "Undefined" Тогда Возврат НСтр("ru='Неопределено'"); КонецЕсли;
    Если Вид = "Null" Тогда Возврат "NULL"; КонецЕсли;
    Возврат ПредставлениеЗначенияРедактора(JSONИзЗначения(Узел));
КонецФункции
Процедура ОбновитьОбщиеПривязкиРедактора(ПравилаJSON, Таблица) Экспорт
    Для Каждого СтрокаПривязки Из Таблица Цикл
        Если ПустаяСтрока(СтрокаПривязки.Общий) Тогда
            Если ПустаяСтрока(СтрокаПривязки.Данные) Тогда СтрокаПривязки.Представление = НСтр("ru='Не задано'"); КонецЕсли;
            Продолжить;
        КонецЕсли;
        Параметр = ЗначениеИзJSON(ОбщийПараметрПоИмениПроекта(ПравилаJSON, СтрокаПривязки.Общий));
        СтрокаПривязки.Режим = "common"; СтрокаПривязки.Данные = ""; СтрокаПривязки.Тип = "";
        СтрокаПривязки.Представление = ПредставлениеПараметраРедактора(Параметр);
    КонецЦикла;
КонецПроцедуры
Функция ОткрытьКонтекстМастера(Адрес, Вид, Владелец = "", Токен = "") Экспорт
    Данные = Неопределено;
    Если Не ПустаяСтрока(Адрес) И ЭтоАдресВременногоХранилища(Адрес) Тогда
        Данные = ПолучитьИзВременногоХранилища(Адрес);
    КонецЕсли;
    Если Данные = Неопределено Или Поле(Данные, "kind") <> Вид
        Или (Не ПустаяСтрока(Владелец) И Поле(Данные, "owner") <> Владелец)
        Или (Не ПустаяСтрока(Токен) И Поле(Данные, "token") <> Токен) Тогда
        ОшибкаКонтракта("wizard.context", НСтр("ru='Контекст редактирования недоступен или изменился. Откройте редактор повторно.'"));
    КонецЕсли;
    Возврат Данные;
КонецФункции
Процедура ПроверитьВерсиюМастера(Контекст, Версия) Экспорт
    Если Поле(Контекст, "version") <> Версия Тогда
        ОшибкаКонтракта("wizard.version", НСтр("ru='Черновик изменился. Устаревший результат отклонён. Откройте редактор набора повторно.'"));
    КонецЕсли;
КонецПроцедуры
Функция ПравилаЧерновикаИзСнимка(Контекст, ПроверенныеПравила = Неопределено) Экспорт
    Снимок = Поле(Контекст, "rulesSnapshot");
    Если Снимок = Неопределено Или Снимок.text <> Контекст.rules Тогда
        Правила = ?(ПроверенныеПравила = Неопределено, ЗначениеИзJSON(Контекст.rules), ПроверенныеПравила);
        Снимок = Новый Структура("text,value", Контекст.rules, Правила);
        Контекст.Вставить("rulesSnapshot", Снимок);
    КонецЕсли;
    Возврат Снимок.value;
КонецФункции
Процедура ПроверитьРедакциюОткрытогоМастера(СеансМастера, ПроверенныеРедакции = Неопределено) Экспорт
    Последняя = ПоследняяРедакцияПравилПроекта(СеансМастера.root, СеансМастера.target, СеансМастера.rulesName, ПроверенныеРедакции);
    Если Последняя = Неопределено Или Не РавныЗначенияКонтракта(Последняя, ЗначениеИзJSON(СеансМастера.diskBase)) Тогда
        ОшибкаКонтракта("wizard.revision", НСтр("ru='Сохранённая редакция набора правил изменилась. Устаревший результат мастера отклонён.'"));
    КонецЕсли;
КонецПроцедуры
Функция ХешКонтекстаПодготовки(Контекст)
    // Производные данные сеанса не являются настройками проекта.
    Копия = Новый Структура;
    Для Каждого Пара Из Контекст Цикл Копия.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
    Схема = Новый Структура;
    Для Каждого Пара Из Контекст.schema Цикл
        Если СтрРазделить("compactIndex,loadedObjects,loadedBuckets,sessionIndex,accessCounters", ",").Найти(Пара.Ключ) = Неопределено Тогда Схема.Вставить(Пара.Ключ, Пара.Значение); КонецЕсли;
    КонецЦикла;
    Копия.schema = Схема;
    Возврат ХешЗначенияЗагрузки(Копия);
КонецФункции
Функция ПравилаРедактораИзJSON(Текст, Замер = Неопределено) Экспорт
    // Только для читающих сервисов. Изменяющие сервисы разбирают собственную копию.
    Если ЭтоОбъектJSON(Текст) Тогда Возврат Текст; КонецЕсли;
    Если КэшПравилРедактора = Неопределено Или КэшПравилРедактора.text <> Текст Тогда
        Начало = НачалоЗамераМастера(Замер);
        КэшПравилРедактора = Новый Структура("text,rules", Текст, ЗначениеИзJSON(Текст));
        УчестьЗамерМастера(Замер, "parseRules", Начало, СтрДлина(Текст));
    Иначе
        УчестьЗамерМастера(Замер, "rulesSnapshotHit", НачалоЗамераМастера(Замер));
    КонецЕсли;
    Возврат КэшПравилРедактора.rules;
КонецФункции
Функция СхемаРедактораИзJSON(Текст, Замер = Неопределено) Экспорт
    Если ЭтоОбъектJSON(Текст) Тогда
        // Кэши прочитанных фрагментов принадлежат только текущей операции.
        Документ = Новый Соответствие;
        Для Каждого Пара Из Текст Цикл
            Если Пара.Ключ <> "loadedObjects" И Пара.Ключ <> "loadedBuckets" Тогда
                Документ.Вставить(Пара.Ключ, Пара.Значение);
            КонецЕсли;
        КонецЦикла;
        Возврат Документ;
    КонецЕсли;
    // Единственный снимок на экземпляр обработки. Новый JSON заменяет прежний.
    Если КэшМетаданныхРедактора = Неопределено Или КэшМетаданныхРедактора.text <> Текст Тогда
        Начало = НачалоЗамераМастера(Замер);
        КэшМетаданныхРедактора = Новый Структура("text,schema", Текст, ЗначениеИзJSON(Текст));
        УчестьЗамерМастера(Замер, "parseSchema", Начало, СтрДлина(Текст));
    Иначе
        УчестьЗамерМастера(Замер, "schemaSnapshotHit", НачалоЗамераМастера(Замер));
    КонецЕсли;
    Возврат КэшМетаданныхРедактора.schema;
КонецФункции
Функция СпособДобавленияОбъекта(Источник, Приемник) Экспорт
    Если ПустаяСтрока(Приемник) Тогда ОшибкаКонтракта("editor.target", НСтр("ru='Выберите объект приёмника.'")); КонецЕсли;
    Если Не ДопустимаПараТиповМастера(Источник, Приемник) Тогда ОшибкаКонтракта("editor.kind", НСтр("ru='Эта пара видов объектов не поддерживается.'")); КонецЕсли;
    Если ПустаяСтрока(Источник) Тогда
        Если СтрРазделить("Справочник,Документ", ",").Найти(СтрРазделить(Приемник, ".")[0]) = Неопределено Тогда ОшибкаКонтракта("editor.virtual", НСтр("ru='Без источника поддерживается виртуальный справочник или документ.'")); КонецЕсли;
        Возврат "virtual";
    КонецЕсли;
    ВидИсточника = СтрРазделить(Источник, ".")[0]; ВидЦели = СтрРазделить(Приемник, ".")[0];
    Если ВидИсточника = "Константа" Или ВидИсточника = "Перечисление" Тогда
        Если ВидЦели <> ВидИсточника Тогда ОшибкаКонтракта("editor.kind", НСтр("ru='Для константы и перечисления вид приёмника должен совпадать.'")); КонецЕсли;
        Возврат "auto";
    КонецЕсли;
    Если ВидИсточника = "РегистрСведений" Тогда Возврат "query"; КонецЕсли;
    Если ВидИсточника = ВидЦели И СтрРазделить("Справочник,Документ,ПланВидовХарактеристик,ПланСчетов", ",").Найти(ВидИсточника) <> Неопределено Тогда Возврат "auto"; КонецЕсли;
    Возврат "query";
КонецФункции
Функция ДопустимаПараТиповМастера(Источник, Приемник)
    Если ПустаяСтрока(Источник) Или ПустаяСтрока(Приемник) Тогда Возврат Истина; КонецЕсли;
    ВидИсточника = СтрРазделить(Источник, ".")[0]; ВидЦели = СтрРазделить(Приемник, ".")[0];
    Если ВидИсточника = ВидЦели Тогда Возврат Истина; КонецЕсли;
    Возврат СтрРазделить("Справочник,Документ", ",").Найти(ВидИсточника) <> Неопределено И СтрРазделить("Справочник,Документ", ",").Найти(ВидЦели) <> Неопределено;
КонецФункции
Функция ДопустимыеЦелиДочернихНаборов(ПравилаJSON, Идентификатор, ДокументJSON, ИсходноеИмя = "") Экспорт
    Правила = ПравилаРедактораИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор); Документ = СхемаРедактораИзJSON(ДокументJSON);
    Таблица = ТаблицаТекстаПредпросмотра("Роль,Цель"); Тип = Поле(Правило, "targetType");
    Если СтрРазделить("Справочник,Документ", ",").Найти(СтрРазделить(Тип, ".")[0]) = Неопределено Тогда Возврат Таблица; КонецЕсли;
    ЗанятыеТЧ = Новый Соответствие; ЗанятыеРегистры = Новый Соответствие;
    Для Каждого Набор Из Поле(Правило, "datasets") Цикл
        Если Поле(Набор, "name") = ИсходноеИмя Тогда Продолжить; КонецЕсли;
        Если Поле(Набор, "role") = "tablePart" Тогда ЗанятыеТЧ.Вставить(Поле(Набор, "name"), Истина);
        ИначеЕсли Поле(Набор, "role") = "registerSet" Тогда ЗанятыеРегистры.Вставить(Поле(Набор, "objectType"), Истина); КонецЕсли;
    КонецЦикла;
    Цель = Поле(ИндексМетаданныхПроекта(Документ), Тип);
    Для Каждого Часть Из Поле(Цель, "tableParts", Новый Массив) Цикл
        Если Не ЕстьПоле(ЗанятыеТЧ, Поле(Часть, "name")) Тогда СтрокаЦели = Таблица.Добавить(); СтрокаЦели.Роль = "tablePart"; СтрокаЦели.Цель = Поле(Часть, "name"); КонецЕсли;
    КонецЦикла;
    Если Лев(Тип, 9) <> "Документ." Тогда Возврат Таблица; КонецЕсли;
    Для Каждого ИмяРегистра Из РегистрыДокументаСхемы(Документ, Тип) Цикл
        Если ЕстьПоле(ЗанятыеРегистры, ИмяРегистра) Тогда Продолжить; КонецЕсли;
        СтрокаЦели = Таблица.Добавить(); СтрокаЦели.Роль = "registerSet"; СтрокаЦели.Цель = ИмяРегистра;
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Процедура ПроверитьИзменениеНабораРедактора(Правила, Правило, ИсходныйНабор, Набор)
    СтароеИмя = Поле(ИсходныйНабор, "name", ""); Найден = Ложь;
    Для Каждого Существующий Из Поле(Правило, "datasets") Цикл
        Если Поле(Существующий, "name") = СтароеИмя И Не ПустаяСтрока(СтароеИмя) Тогда
            Найден = Истина;
            Если Поле(Существующий, "role") <> Поле(Набор, "role") Тогда ОшибкаКонтракта("dataset.role", НСтр("ru='Роль существующего набора неизменна.'")); КонецЕсли;
            Продолжить;
        КонецЕсли;
        Если Поле(Существующий, "name") = Поле(Набор, "name") Или (Поле(Набор, "role") = "registerSet" И Поле(Существующий, "role") = "registerSet" И Поле(Существующий, "objectType") = Поле(Набор, "objectType")) Тогда
            ОшибкаКонтракта("dataset.duplicate", НСтр("ru='Целевая табличная часть или регистр уже добавлены в правило.'"));
        КонецЕсли;
    КонецЦикла;
    Если Не Найден И Не ПустаяСтрока(СтароеИмя) Тогда ОшибкаКонтракта("dataset.stale", НСтр("ru='Редактируемый набор отсутствует. Откройте редактор повторно.'")); КонецЕсли;
    Если Не Найден И СтрРазделить("tablePart,registerSet", ",").Найти(Поле(Набор, "role")) = Неопределено Тогда ОшибкаКонтракта("dataset.primary", НСтр("ru='Основной набор создаётся автоматически один раз.'")); КонецЕсли;
    ЦелевоеОписаниеНабора(Правила, Правило, Набор);
    Если Поле(Набор, "role") = "independentRegister" И Поле(Набор, "provider") <> "query" Тогда ОшибкаКонтракта("dataset.provider", НСтр("ru='Независимый регистр настраивается запросом.'")); КонецЕсли;
    Если Поле(Набор, "role") = "registerSet" И Поле(Набор, "provider") = "auto" Тогда ОписаниеАвтоматическогоРБ(Правило, Набор); КонецЕсли;
    Если Поле(Набор, "role") = "constant" И Поле(Набор, "provider") <> "auto" Тогда ОшибкаКонтракта("dataset.provider", НСтр("ru='Константа использует автоматический провайдер.'")); КонецЕсли;
    Если Поле(Набор, "role") = "tablePart" И Поле(Набор, "provider") = "auto" Тогда ОписаниеАвтоматическойТЧ(Правило, Набор); КонецЕсли;
    Если Поле(Набор, "role") = "header" И Поле(Набор, "provider") = "auto" Тогда ПроверитьАвтоматическийВидКорня(Поле(Правило, "sourceType")); КонецЕсли;
    Если Поле(Набор, "provider") = "auto" И Поле(Поле(Правило, "identity"), "kind") = "virtual" Тогда ОшибкаКонтракта("dataset.provider", НСтр("ru='Набор виртуального объекта настраивается запросом.'")); КонецЕсли;
КонецПроцедуры
Функция КонтрактПеречисленияОбмена(Описание)
    Объект = Новый Структура("kind,name,fields,tableParts,ownerTypes,hierarchy,predefined,recorders,keyFields,specialProperties,contractOrigin,enumValues",
        "Enum", Описание.ПолноеИмя(), Новый Массив, Новый Массив, Новый Массив, "none", Новый Массив, Новый Массив,
        Новый Массив, Новый Соответствие, "actualSource", Новый Массив);
    Для Каждого Элемент Из Описание.ЗначенияПеречисления Цикл Объект.enumValues.Добавить(Элемент.Имя); КонецЦикла;
    Возврат Объект;
КонецФункции
Функция СписокОбъектовМастера(Корень, Приемник, Роль, Способ = "", КонтекстТипа = "", ДокументJSON = "", ИсточникJSON = "") Экспорт
    Если Роль = "target" Тогда
        Документ = ?(Не ЭтоОбъектJSON(ДокументJSON) И ПустаяСтрока(ДокументJSON), ПоследняяСхемаПроекта(Корень, Приемник), СхемаРедактораИзJSON(ДокументJSON));
        Если Документ = Неопределено Тогда ОшибкаКонтракта("project.schema", НСтр("ru='В проекте отсутствует схема приёмника.'")); КонецЕсли;
        Объекты = СписокОбъектовСхемыПроекта(Документ);
    Иначе
        Объекты = ?(ПустаяСтрока(ИсточникJSON), ПроекцияМетаданныхИсточника(), ?(ЭтоАдресВременногоХранилища(ИсточникJSON), ПолучитьИзВременногоХранилища(ИсточникJSON), ЗначениеИзJSON(ИсточникJSON)));
    КонецЕсли;
    Таблица = ТаблицаТекстаПредпросмотра("Вид,Имя,Представление,Возможности");
    Для Каждого Описание Из Объекты Цикл
        Имя = Поле(Описание, "name");
        Вид = СтрРазделить(Имя, ".")[0];
        Если СтрРазделить("Справочник,Документ,Константа,Перечисление,РегистрСведений,ПланВидовХарактеристик,ПланСчетов,ПланВидовРасчета", ",").Найти(Вид) = Неопределено Тогда Продолжить; КонецЕсли;
        Если Вид = "РегистрСведений" И Поле(Описание, "recorders", Новый Массив).Количество() > 0 Тогда Продолжить; КонецЕсли;
        Если Не ДопустимаПараТиповМастера(?(Роль = "source", Имя, КонтекстТипа), ?(Роль = "source", КонтекстТипа, Имя)) Тогда Продолжить; КонецЕсли;

        Если Способ = "query" И (Лев(Имя, 13) = "Перечисление." Или ЭтоИмяКонстанты(Имя)) Тогда Продолжить; КонецЕсли;
        СтрокаОбъекта = Таблица.Добавить(); СтрокаОбъекта.Вид = СтрРазделить(Имя, ".")[0]; СтрокаОбъекта.Имя = Имя;
        СтрокаОбъекта.Представление = СтрРазделить(Имя, ".")[1];
        Если Не ПустаяСтрока(Поле(Описание, "synonym", "")) Тогда СтрокаОбъекта.Представление = Поле(Описание, "synonym"); КонецЕсли;
        СтрокаОбъекта.Возможности = ?(СтрокаОбъекта.Вид = "Справочник" Или СтрокаОбъекта.Вид = "Константа", "Авто / запрос", "Запрос; запись — последующие этапы");
        Если СтрокаОбъекта.Вид = "Перечисление" Тогда СтрокаОбъекта.Возможности = "Соответствия значений";
        ИначеЕсли СтрокаОбъекта.Вид = "Константа" Тогда СтрокаОбъекта.Возможности = "Автоматическое значение; зависимости";
        ИначеЕсли СтрокаОбъекта.Вид = "Документ" Тогда СтрокаОбъекта.Возможности = "Авто / запрос; табличные части"; КонецЕсли;
    КонецЦикла;
    Таблица.Сортировать("Вид,Представление"); Возврат Таблица;
КонецФункции
Функция КонтрактОбъектаПроекта(Документ, Имя) Экспорт
    НачалоЗамера = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка Результат = КонтрактОбъектаПроектаБезЗамера(Документ, Имя);
    Исключение УчестьТехническийЗамер("targetMetadata", НачалоЗамера); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("targetMetadata", НачалоЗамера);
    Возврат Результат;
КонецФункции
Функция КонтрактОбъектаПроектаБезЗамера(Документ, Имя)
    Если ЕстьПоле(Документ, "storageFormat") Тогда Возврат Поле(ДанныеОбъектаСхемыПроекта(Документ, Имя), "object"); КонецЕсли;
    Для Каждого Описание Из Поле(Поле(Документ, "schema"), "objects") Цикл Если Поле(Описание, "name") = Имя Тогда Возврат Описание; КонецЕсли; КонецЦикла;
    ОшибкаКонтракта("project.target", НСтр("ru='Объект отсутствует в схеме приёмника.'"));
КонецФункции
Процедура ВключитьЦельВПравилаПроекта(Правила, Документ, Имя)
    Если Поле(Поле(Документ, "schema"), "participantId") <> Поле(Правила, "targetParticipantId") Тогда ОшибкаКонтракта("project.target", НСтр("ru='Схема принадлежит другому приёмнику.'")); КонецЕсли;
    Если Не ЕстьПоле(Правила, "targetSchema") Тогда
        Правила.Вставить("targetSchema", Новый Структура("formatVersion,participantId,configuration,objects", 1, Поле(Правила, "targetParticipantId"), Поле(Поле(Документ, "schema"), "configuration"), Новый Массив));
    КонецЕсли;
    Цель = Поле(Правила, "targetSchema");
    Описания = Новый Массив; Основное = КонтрактОбъектаПроекта(Документ, Имя); Описания.Добавить(Основное);
    ПеречисленияТипов = Новый Соответствие;
    Для Каждого ПолеОписание Из Поле(Основное, "fields") Цикл
        Для Каждого ИмяТипа Из Поле(Поле(ПолеОписание, "type"), "types") Цикл Если Лев(ИмяТипа, 13) = "Перечисление." Тогда ПеречисленияТипов.Вставить(ИмяТипа, Истина); КонецЕсли; КонецЦикла;
    КонецЦикла;
    Для Каждого Часть Из Поле(Основное, "tableParts") Цикл
        Для Каждого ПолеОписание Из Поле(Часть, "fields") Цикл
            Для Каждого ИмяТипа Из Поле(Поле(ПолеОписание, "type"), "types") Цикл Если Лев(ИмяТипа, 13) = "Перечисление." Тогда ПеречисленияТипов.Вставить(ИмяТипа, Истина); КонецЕсли; КонецЦикла;
        КонецЦикла;
    КонецЦикла;
    Для Каждого Пара Из ПеречисленияТипов Цикл Описания.Добавить(КонтрактОбъектаПроекта(Документ, Пара.Ключ)); КонецЦикла;
    Для Каждого Описание Из Описания Цикл
        Найдено = Ложь;
        Для Каждого Сохраненное Из Поле(Цель, "objects") Цикл Если Поле(Сохраненное, "name") = Поле(Описание, "name") Тогда Найдено = Истина; КонецЕсли; КонецЦикла;
        Если Не Найдено Тогда Поле(Цель, "objects").Добавить(КопияДокументаПроекта(Описание)); КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Функция СовместимыТипыПроекта(Источник, Приемник, Правила) Экспорт
    Возврат ПустаяСтрока(ДиагностикаТиповПроекта(Источник, Приемник, Правила));
КонецФункции
Функция ДиагностикаТиповПроекта(Источник, Приемник, Правила, ЯвноеПравило = "", НазначенияРедактора = Неопределено) Экспорт
    Попытка ПроверитьСовместимостьТиповПредпросмотра(ПеренестиОписаниеТиповДляЦели(Источник, Приемник, Правила, ЯвноеПравило, НазначенияРедактора), Приемник); Возврат "";
    Исключение Возврат ОписаниеОшибки(); КонецПопытки;
КонецФункции
Функция СоздатьПравилоМастера(ПравилаJSON, ДокументJSON, Источник, Приемник, Способ) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Документ = СхемаРедактораИзJSON(ДокументJSON); ПроверитьКонтракт("rules", Правила);
    Если ПустаяСтрока(Приемник) Тогда ОшибкаКонтракта("project.target", НСтр("ru='Для начала настройки выберите объект приёмника.'")); КонецЕсли;
    Если Способ <> "query" И Способ <> "virtual" И ПустаяСтрока(Источник) Тогда ОшибкаКонтракта("project.source", НСтр("ru='Для автоматического правила выберите объект источника.'")); КонецЕсли;
    Цель = КонтрактОбъектаПроекта(Документ, Приемник); ВключитьЦельВПравилаПроекта(Правила, Документ, Приемник);
    Если Лев(Источник, 13) = "Перечисление." Тогда
        Если Способ <> "auto" Тогда ОшибкаКонтракта("enum.query", НСтр("ru='Перечисление настраивается только специализированным правилом соответствия значений.'")); КонецЕсли;
        Возврат СоздатьПравилоПеречисленияПроекта(Правила, Документ, Источник, Приемник);
    КонецЕсли;
    Если ЭтоИмяКонстанты(Приемник) И Способ <> "auto" Тогда ОшибкаКонтракта("constant.query", НСтр("ru='Добавление константы запросом не поддерживается.'")); КонецЕсли;
    Если Лев(Приемник, 13) = "Перечисление." Тогда ОшибкаКонтракта("enum.query", НСтр("ru='Для перечисления выберите источник и обычный способ добавления.'")); КонецЕсли;
    Если Способ = "virtual" Или (Способ = "query" И ПустаяСтрока(Источник)) Тогда
        Правила = СоздатьВиртуальноеПравило(JSONИзЗначения(Правила), Приемник);
        Возврат Правила;
    КонецЕсли;
    Если Способ = "auto" И Не ЭтоИмяКонстанты(Источник) Тогда ПроверитьАвтоматическийВидКорня(Источник); КонецЕсли;
    Если Способ = "auto" И СтрРазделить(Источник, ".")[0] <> СтрРазделить(Приемник, ".")[0] Тогда ОшибкаКонтракта("project.kind", НСтр("ru='Для автоматического правила виды исходного и целевого объекта должны совпадать.'")); КонецЕсли;
    Если ЭтоИмяКонстанты(Источник) Тогда
        Правило = ПравилоКонстантыОбмена(Источник); Правило.targetType = Приемник;
    ИначеЕсли СтрРазделить(Источник, ".")[0] = "РегистрСведений" Тогда
        Если СтрРазделить(Приемник, ".")[0] <> "РегистрСведений" Тогда ОшибкаКонтракта("project.identity.kind", НСтр("ru='Натуральный ключ независимого регистра нельзя автоматически заменить ссылочным UUID. Для такой проекции создайте виртуальное правило с явным UUID.'")); КонецЕсли;
        Описание = Метаданные.НайтиПоПолномуИмени(Источник);
        Если Способ <> "query" Или Описание.РежимЗаписи <> Метаданные.СвойстваОбъектов.РежимЗаписиРегистра.Независимый Тогда ОшибкаКонтракта("project.register", НСтр("ru='Независимый регистр сведений настраивается запросом; подчинённый набор добавляется к правилу владельца.'")); КонецЕсли;
        СхемаИсточника = ОписаниеОбъектаСхемыЦели(Источник);
        Правило = Новый Структура("ruleId,sourceType,targetType,identity,selection,writeMode,preserveSourceUuid,fields,matchKeys,datasets",
            НРег(Строка(Новый УникальныйИдентификатор)), Источник, Приемник, Новый Структура("kind", "naturalKey"), "explicit", "matchOnly", Ложь, Новый Массив, Новый Массив, Новый Массив);
        Для Каждого ОписаниеПоля Из Поле(СхемаИсточника, "fields") Цикл
            ИмяПоля = Поле(ОписаниеПоля, "name"); Правило.fields.Добавить(Новый Структура("source,target,export,search,write", ИмяПоля, ИмяПоля, Истина, Ложь, Ложь));
        КонецЦикла;
        Правило.datasets.Добавить(Новый Структура("role,name,provider,completeness,identityColumns", "independentRegister", Источник, "query", "complete", КопияДокументаПроекта(Поле(Цель, "keyFields"))));
    Иначе
        Описание = ОписаниеСсылочногоТипаВыгрузки(Источник);
        Правило = Новый Структура("ruleId,sourceType,targetType,identity,selection,writeMode,preserveSourceUuid,fields,matchKeys,datasets",
            НРег(Строка(Новый УникальныйИдентификатор)), Источник, Приемник, Новый Структура("kind", "sourceReference"), "explicit", "matchOnly", Ложь, Новый Массив, Новый Массив, Новый Массив);
        Для Каждого ПолеВыбора Из ПоляТипаАвтовыгрузки(Описание) Цикл
            Инфо = ПолеАвтовыгрузки(Описание, ПолеВыбора.Имя); ОписаниеПоля = ОписаниеПоляВыгрузки(Инфо.metadata, Инфо.standard);
            Правило.fields.Добавить(Новый Структура("source,target,export,search,write", ПолеВыбора.Имя, ПолеВыбора.Имя, Инфо.standard, Ложь, Ложь));
        КонецЦикла;
        Правило.datasets.Добавить(Новый Структура("role,name,provider,completeness", "header", "header", "auto", "complete"));

    КонецЕсли;
    Если Источник <> Приемник Тогда
        Карты = Поле(Правила, "metadataMappings", Новый Массив);
        ЕстьПара = Ложь;
        Для Каждого Карта Из Карты Цикл Если Поле(Карта, "source") = Источник И Поле(Карта, "target") = Приемник Тогда ЕстьПара = Истина; КонецЕсли; КонецЦикла;
        Если Не ЕстьПара Тогда Карты.Добавить(Новый Структура("source,target", Источник, Приемник)); КонецЕсли; Правила.Вставить("metadataMappings", Карты);
    КонецЕсли;
    Если Способ = "query" Тогда
        Набор = Правило.datasets[0]; Набор.provider = "query"; Набор.Вставить("queryText", "");
        Набор.Вставить("columnMappings", Новый Соответствие); Набор.Вставить("parameterBindings", Новый Соответствие);
        Если ЭтоМежвидовойЗапросПравила(Правило) Тогда
            Для Каждого ПолеПравила Из Правило.fields Цикл ПолеПравила.Вставить("export", Ложь); КонецЦикла;
        КонецЕсли;
    КонецЕсли;
    Если Лев(Приемник, 9) = "Документ." Тогда Правило.Вставить("useExchangeLoading", Истина); КонецЕсли;
    Поле(Правила, "objects").Добавить(Правило);
    // Пустой текст нового запроса — видимый черновик, не готовое к исполнению правило.
    Если Способ <> "query" Тогда ПроверитьКонтракт("rules", Правила); КонецЕсли;
    Возврат Правила;
КонецФункции
Функция ПоляМастераПравила(ПравилаJSON, Идентификатор, ДокументJSON) Экспорт
    Правила = ПравилаРедактораИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Цель = ДоступныйКонтрактОбъектаПроекта(СхемаРедактораИзJSON(ДокументJSON), Поле(Правило, "targetType"));
    Возврат ПоляАвтоМастера(Правила, Правило, Цель);
КонецФункции
Функция ПоляАвтоМастера(Правила, Правило, Цель)
    Виртуальное = Поле(Поле(Правило, "identity"), "kind") = "virtual";
    СхемаИсточника = Неопределено;
    Если Виртуальное Тогда СхемаИсточника = Цель;
    Иначе
        Попытка СхемаИсточника = ОписаниеОбъектаСхемыЦели(Поле(Правило, "sourceType"));
        Исключение Если СтрНайти(ОписаниеОшибки(), "UDE_CONTRACT:") = 0 Тогда ВызватьИсключение; КонецЕсли; КонецПопытки;
    КонецЕсли;
    Таблица = Новый ТаблицаЗначений;
    Для Каждого Имя Из СтрРазделить("Имя,ПолеКонтракта,ТипИсточника,ЦелевоеПоле,ТипПриемника,Диагностика,ПустоеЗначение,ПравилоСсылки", ",") Цикл Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Строка")); КонецЦикла;
    Для Каждого Имя Из СтрРазделить("Выгружать,Искать,Записывать,Стандартное", ",") Цикл Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Булево")); КонецЦикла;
    ИндексИсточника = ИндексПоПолюРедактора(Поле(СхемаИсточника, "fields", Новый Массив), "name");
    ИндексЦели = ИндексПоПолюРедактора(Поле(Цель, "fields", Новый Массив), "name");
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        СтрокаПоля = Таблица.Добавить(); СтрокаПоля.ПравилоСсылки = Поле(ПолеПравила, "referenceRuleId", ""); СтрокаПоля.Имя = Поле(ПолеПравила, "source"); СтрокаПоля.ПолеКонтракта = СтрокаПоля.Имя; СтрокаПоля.ЦелевоеПоле = Поле(ПолеПравила, "target");
        СтрокаПоля.ПустоеЗначение = Поле(ПолеПравила, "emptyPolicy", "");
        СтрокаПоля.Выгружать = Поле(ПолеПравила, "export"); СтрокаПоля.Записывать = Поле(ПолеПравила, "write"); СтрокаПоля.Искать = ПолеУчаствуетВКлючах(Правило, СтрокаПоля.Имя);
        Описание = ИндексИсточника.Получить(?(Виртуальное, СтрокаПоля.ЦелевоеПоле, СтрокаПоля.Имя));
        ТипИсточника = Поле(Описание, "type");
        Если Описание <> Неопределено Тогда
            СтрокаПоля.Стандартное = Поле(Описание, "standard") И Не Виртуальное И Не ЭтоМежвидовойЗапросПравила(Правило);
        КонецЕсли;
        ТипЦели = Поле(ИндексЦели.Получить(СтрокаПоля.ЦелевоеПоле), "type");
        Если ТипИсточника = Неопределено Тогда СтрокаПоля.Диагностика = НСтр("ru='Поле источника отсутствует; проверьте запрос или метаданные.'");
        ИначеЕсли ТипЦели = Неопределено Тогда СтрокаПоля.Диагностика = НСтр("ru='Выберите целевое поле.'");
        ИначеЕсли Не СовместимыТипыПроекта(ТипИсточника, ТипЦели, Правила) Тогда СтрокаПоля.Диагностика = НСтр("ru='Типы или квалификаторы несовместимы.'"); КонецЕсли;
        Если ТипИсточника <> Неопределено Тогда СтрокаПоля.ТипИсточника = ПредставлениеТипаПоля(ТипИсточника); КонецЕсли;
        Если ТипЦели <> Неопределено Тогда СтрокаПоля.ТипПриемника = ПредставлениеТипаПоля(ТипЦели); КонецЕсли;
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ДоступныйКонтрактОбъектаПроекта(Документ, Имя) Экспорт
    Попытка Возврат КонтрактОбъектаПроекта(Документ, Имя);
    Исключение
        Если СтрНайти(ОписаниеОшибки(), "UDE_CONTRACT:") = 0 Тогда ВызватьИсключение; КонецЕсли;
        Возврат Неопределено;
    КонецПопытки;
КонецФункции
Функция ИзменитьЦельПравилаПроекта(ПравилаJSON, Идентификатор, Цель, ДокументJSON) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Если Поле(Правило, "targetType") <> Цель Тогда Правило.Удалить("accountingFlagRoles"); КонецЕсли;
    Если QueryШапкаПравила(Правило) = Неопределено И СтрРазделить(Поле(Правило, "sourceType"), ".")[0] <> СтрРазделить(Цель, ".")[0] Тогда ОшибкаКонтракта("project.target.kind", НСтр("ru='Для автоматического правила вид целевого объекта должен совпадать с исходным.'")); КонецЕсли;
    Правило.Вставить("targetType", Цель);
    АктуализироватьКартыНазначений(Правила, Поле(Правило, "sourceType"));
    АктуализироватьСхемуПравилПроекта(Правила, СхемаРедактораИзJSON(ДокументJSON));
    ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Функция ИсключитьПолеПравилаПроекта(ПравилаJSON, Идентификатор, Имя) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор); Поля = Поле(Правило, "fields");
    Для Индекс = 0 По Поля.Количество() - 1 Цикл
        Если Поле(Поля[Индекс], "source") = Имя Тогда Поля.Удалить(Индекс); Прервать; КонецЕсли;
    КонецЦикла;
    ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Функция ПрименитьПоляМастера(ПравилаJSON, Идентификатор, Таблица, Политика, РежимЗаписи, Ключи) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON);
    ИзменитьПоляМастера(ПравилоПоИдентификатору(Правила, Идентификатор), Таблица, Политика, РежимЗаписи, Ключи);
    ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Процедура ИзменитьПоляМастера(Правило, Таблица, Политика, РежимЗаписи, Ключи)
    ПоляПоИсточнику = ГруппыПоПолюРедактора(Поле(Правило, "fields"), "source");
    Для Каждого СтрокаПоля Из Таблица Цикл
        НастройкиПоля = ПоляПоИсточнику.Получить(СтрокаПоля.Имя);
        Если НастройкиПоля = Неопределено Тогда Продолжить; КонецЕсли;
        Для Каждого ПолеПравила Из НастройкиПоля Цикл
            Если СтрокаПоля.Стандартное И Не СтрокаПоля.Выгружать Тогда ОшибкаКонтракта("project.standard", НСтр("ru='Обязательное стандартное поле нельзя отключить.'")); КонецЕсли;
            ПолеПравила.Вставить("target", СтрокаПоля.ЦелевоеПоле); ПолеПравила.Вставить("export", СтрокаПоля.Выгружать); ПолеПравила.Вставить("write", СтрокаПоля.Записывать);
            Если Таблица.Колонки.Найти("ПравилоСсылки") <> Неопределено Тогда
                Если ПустаяСтрока(СтрокаПоля.ПравилоСсылки) Тогда ПолеПравила.Удалить("referenceRuleId"); Иначе ПолеПравила.Вставить("referenceRuleId", СтрокаПоля.ПравилоСсылки); КонецЕсли;
            КонецЕсли;
            Если ПустаяСтрока(СтрокаПоля.ПустоеЗначение) Тогда ПолеПравила.Удалить("emptyPolicy"); Иначе ПолеПравила.Вставить("emptyPolicy", СтрокаПоля.ПустоеЗначение); КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Правило.Вставить("selection", Политика); Правило.Вставить("writeMode", РежимЗаписи);
    ПроверитьРежимСтруктурыУчета(Правило);
    Если Ключи <> Неопределено Тогда
        НовыеКлючи = Новый Массив; Номера = Новый Соответствие;
        Для Каждого СтрокаКлюча Из Ключи Цикл
            Если Не СтрПодобнаПоРегулярномуВыражению(СтрокаКлюча.Номер, "^[1-9][0-9]{0,2}$") Тогда ОшибкаКонтракта("project.keys", НСтр("ru='Укажите номер альтернативного ключа от 1 до 999.'")); КонецЕсли;
            Ключ = Номера.Получить(СтрокаКлюча.Номер);
            Если Ключ = Неопределено Тогда Ключ = Новый Массив; Номера.Вставить(СтрокаКлюча.Номер, Ключ); НовыеКлючи.Добавить(Ключ); КонецЕсли;
            Если Ключ.Найти(СтрокаКлюча.Поле) <> Неопределено Тогда ОшибкаКонтракта("project.keys", НСтр("ru='Повтор поля в одном ключе поиска.'")); КонецЕсли;
            Ключ.Добавить(СтрокаКлюча.Поле);
        КонецЦикла;
        Правило.Вставить("matchKeys", НовыеКлючи);
    КонецЕсли;
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        ПолеПравила.Вставить("search", ПолеУчаствуетВКлючах(Правило, Поле(ПолеПравила, "source")));
    КонецЦикла;
КонецПроцедуры
Функция КлючиМастераПравила(ПравилаJSON, Идентификатор) Экспорт
    Таблица = ТаблицаТекстаПредпросмотра("Номер,Поле"); Номер = 0;
    Для Каждого Ключ Из Поле(ПравилоПоИдентификатору(ПравилаРедактораИзJSON(ПравилаJSON), Идентификатор), "matchKeys") Цикл
        Номер = Номер + 1; Для Каждого Имя Из Ключ Цикл СтрокаКлюча = Таблица.Добавить(); СтрокаКлюча.Номер = XMLСтрока(Номер); СтрокаКлюча.Поле = Имя; КонецЦикла;
    КонецЦикла; Возврат Таблица;
КонецФункции
Функция ПрименитьПолитикиМастера(ПравилаJSON, Идентификатор, ПолитикаКода, СохранятьUUID, ИспользоватьРежимЗагрузки = Ложь) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON);
    ИзменитьПолитикиМастера(ПравилоПоИдентификатору(Правила, Идентификатор), ПолитикаКода, СохранятьUUID, ИспользоватьРежимЗагрузки);
    ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Процедура ИзменитьПолитикиМастера(Правило, ПолитикаКода, СохранятьUUID, ИспользоватьРежимЗагрузки)
    Если ПустаяСтрока(ПолитикаКода) Тогда Правило.Удалить("codeNumberPolicy"); Иначе Правило.Вставить("codeNumberPolicy", ПолитикаКода); КонецЕсли;
    Если Лев(Поле(Правило, "targetType"), 9) = "Документ." Тогда ИспользоватьРежимЗагрузки = Истина; КонецЕсли;
    Правило.Вставить("preserveSourceUuid", СохранятьUUID); Правило.Вставить("useExchangeLoading", ИспользоватьРежимЗагрузки);
    Если Поле(Поле(Правило, "identity"), "kind") = "constant" И (СохранятьUUID Или ИспользоватьРежимЗагрузки) Тогда ОшибкаКонтракта("project.uuid", НСтр("ru='UUID и режим загрузки неприменимы к константе.'")); КонецЕсли;
КонецПроцедуры
Функция ПроекцияМетаданныхИсточника() Экспорт
    Результат = Новый Массив;
    Для Каждого Коллекция Из КоллекцииСхемыПроекта() Цикл
        Для Каждого Описание Из Коллекция Цикл
            Запись = Новый Структура("name,kind,synonym,recorders", Описание.ПолноеИмя(), "Source", Описание.Синоним, Новый Массив);
            Если Лев(Описание.ПолноеИмя(), 16) = "РегистрСведений." И Описание.РежимЗаписи <> Метаданные.СвойстваОбъектов.РежимЗаписиРегистра.Независимый Тогда Запись.recorders.Добавить("subordinate"); КонецЕсли;
            Результат.Добавить(Запись);
        КонецЦикла;
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ИдентичностьБазыФона()
    Возврат ХешЗначенияЗагрузки(СтрокаСоединенияИнформационнойБазы());
КонецФункции
Процедура ПроверитьОбластьЗапускаБСП(Контекст)
    Проект = ОткрытьПроектОбмена(Контекст.root);
    Если Поле(Контекст, "monitorVersion") <> 2 Или Поле(Контекст, "baseId") <> ИдентичностьБазыФона()
        Или Поле(Контекст, "projectId") <> Поле(Проект.passport, "projectId") Тогда
        ОшибкаКонтракта("background.scope", НСтр("ru='Запуск принадлежит другой базе, проекту или прежней версии. Проверьте прежнее задание, артефакты и журнал до повтора.'"));
    КонецЕсли;
КонецПроцедуры
Функция СвязьФоновогоЗадания(Контекст, Идентификатор)
    Возврат Новый Структура("runId,kind,jobId,projectId,baseId", Контекст.runId, Контекст.kind,
        НРег(Строка(Идентификатор)), Контекст.projectId, Контекст.baseId);
КонецФункции
Процедура ПроверитьСвязьФоновогоЗадания(Контекст, Связь, Идентификатор = "")
    Если Поле(Связь, "runId") <> Контекст.runId Или Поле(Связь, "kind") <> Контекст.kind
        Или Поле(Связь, "projectId") <> Контекст.projectId Или Поле(Связь, "baseId") <> Контекст.baseId
        Или ПустаяСтрока(Поле(Связь, "jobId", "")) Или (Не ПустаяСтрока(Идентификатор) И Поле(Связь, "jobId") <> Идентификатор) Тогда
        ОшибкаКонтракта("background.job", НСтр("ru='Не подтверждена принадлежность фонового задания запуску.'"));
    КонецЕсли;
    ПроверенныйUUIDПроекта(Поле(Связь, "jobId"));
КонецПроцедуры
Функция ИдентификаторФоновогоЗапуска(Контекст, Каталог, ИмяСвязи)
    Идентификатор = "";
    Для Каждого Имя Из СтрРазделить(ИмяСвязи + ",worker.json", ",") Цикл
        Путь = Каталог + "/" + Имя;
        Если Не СуществуетФайлПодготовки(ПутьВПроекте(Контекст.root, СегментыПутиПроекта(Путь))) Тогда Продолжить; КонецЕсли;
        Связь = ПрочитатьДокументПроекта(Контекст.root, Путь);
        ПроверитьСвязьФоновогоЗадания(Контекст, Связь, Идентификатор);
        Идентификатор = Поле(Связь, "jobId");
    КонецЦикла;
    Возврат Идентификатор;
КонецФункции
Функция ЗапуститьОперациюЧерезБСП(Контекст, ИмяМетода, Параметры, Заголовок, ДанныеEPF, ИдентификаторФормы, Модуль = Неопределено)
    Если Модуль = Неопределено Тогда Модуль = МодульФонаБСП(); КонецЕсли;
    Настройки = Модуль.ПараметрыВыполненияВФоне(ИдентификаторФормы);
    Настройки.ЗапуститьВФоне = Истина; Настройки.ЗапуститьНеВФоне = Ложь; Настройки.ОжидатьЗавершение = 0;
    Настройки.КлючФоновогоЗадания = "UDE-" + Контекст.runId;
    Настройки.НаименованиеФоновогоЗадания = Заголовок;
    Описание = Модуль.НовоеОписаниеВнешнегоОтчетаОбработки();
    Описание.Данные = ДанныеEPF; Настройки.ВнешнийОтчетОбработка = Описание;
    Операция = Модуль.ВыполнитьВФоне("ВнешняяОбработка.Арт_ПроектОбменаДанными.МодульОбъекта." + ИмяМетода, Параметры, Настройки);
    Если ТипЗнч(Поле(Операция, "ИдентификаторЗадания")) <> Тип("УникальныйИдентификатор") Тогда
        ОшибкаКонтракта("background.start", НСтр("ru='БСП не вернула подтверждённый идентификатор. Повтор запрещён до проверки задания и журнала. '")
            + Поле(Операция, "ПодробноеПредставлениеОшибки", ""));
    КонецЕсли;
    Возврат Операция;
КонецФункции
Функция НовыйБюджетПрогрессаБСП()
    Возврат Новый Структура("calls,phaseCalls,errors,bytes,ms,lastPhase,lastAt,phaseAt,startedAt", 0, 0, 0, 0, 0, "", 0, 0,
        ТекущаяУниверсальнаяДатаВМиллисекундах());
КонецФункции
Функция СобратьПрогрессБСП(Контекст, Бюджет, Фаза, Завершено, Всего, Сейчас)
    НоваяФаза = Бюджет.lastPhase <> Фаза;
    Если Бюджет.calls >= 96 Или (Не НоваяФаза И (Бюджет.calls - Бюджет.phaseCalls >= 80 Или Сейчас - Бюджет.lastAt < 3000)) Тогда
        Возврат Неопределено;
    КонецЕсли;
    Если НоваяФаза И Бюджет.phaseCalls < 16 Тогда
        Бюджет.phaseCalls = Бюджет.phaseCalls + 1;
    ИначеЕсли Бюджет.calls - Бюджет.phaseCalls >= 80 Или Сейчас - Бюджет.lastAt < 3000 Тогда
        Возврат Неопределено;
    КонецЕсли;
    Если НоваяФаза Тогда Бюджет.phaseAt = Сейчас; КонецЕсли;
    Бюджет.lastPhase = Фаза; Бюджет.lastAt = Сейчас; Бюджет.calls = Бюджет.calls + 1;
    Возврат Новый Структура("runId,kind,jobId,phase,revision,completed,total,updatedAt,elapsedSeconds,phaseSeconds",
        Контекст.runId, Контекст.kind, Контекст.workerJobId, Лев(Фаза, 40), Бюджет.calls, Завершено, Всего,
        XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z", Цел(Макс(0, Сейчас - Бюджет.startedAt) / 1000), Цел(Макс(0, Сейчас - Бюджет.phaseAt) / 1000));
КонецФункции
Процедура СообщитьПрогрессФонаБСП(Контекст, Фаза, Текст, Завершено = 0, Всего = 0, Модуль = Неопределено)
    Бюджет = Поле(Контекст, "progressBudget");
    Если Бюджет = Неопределено Тогда Возврат; КонецЕсли;
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка
        Сообщение = СобратьПрогрессБСП(Контекст, Бюджет, Фаза, Завершено, Всего, Начало);
        Если Сообщение = Неопределено Тогда Возврат; КонецЕсли;
        Текст = Лев(Текст, 200);
        Если Модуль = Неопределено Тогда Модуль = МодульФонаБСП(); КонецЕсли;
        Бюджет.bytes = Бюджет.bytes + ПолучитьДвоичныеДанныеИзСтроки(JSONИзЗначения(Сообщение) + Текст, КодировкаТекста.UTF8).Размер();
        Модуль.СообщитьПрогресс(Неопределено, Текст, Сообщение);
    Исключение
        Бюджет.errors = Бюджет.errors + 1;
    КонецПопытки;
    Бюджет.ms = Бюджет.ms + Макс(0, ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало);
КонецПроцедуры
Функция ОтчетПрогрессаБСП(Контекст)
    Бюджет = Поле(Контекст, "progressBudget");
    Возврат Новый Структура("calls,errors,estimatedUtf8Bytes,ms", Поле(Бюджет, "calls", 0),
        Поле(Бюджет, "errors", 0), Поле(Бюджет, "bytes", 0), Поле(Бюджет, "ms", 0));
КонецФункции
Функция ОпроситьОперациюБСП(Контекст, Идентификатор, Монитор, Модуль = Неопределено)
    Итог = Новый Структура("state,progress,fresh,reason,pollMs", "unknown", Поле(Монитор, "lastProgress"), Ложь, "", 0);
    Если ПустаяСтрока(Идентификатор) Тогда
        Итог.reason = НСтр("ru='ID задания ещё не подтверждён. Проверьте задания БСП и журнал, повтор запрещён.'");
        Возврат Итог;
    КонецЕсли;
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка
        UUID = Новый УникальныйИдентификатор(Идентификатор);
        Если Модуль = Неопределено Тогда Модуль = МодульФонаБСП(); КонецЕсли;
        Операция = Модуль.ОперацияВыполнена(UUID);
        Код = Поле(Операция, "Статус");
        Если Код = "Выполняется" Тогда Итог.state = "running";
        ИначеЕсли СтрРазделить("Выполнено,Ошибка,Отменено", ",").Найти(Код) <> Неопределено Тогда
            Итог.state = "finished";
            Итог.reason = Поле(Операция, "ПодробноеПредставлениеОшибки", "");
        КонецЕсли;
    Исключение
        Итог.reason = НСтр("ru='Не удалось опросить состояние задания БСП.'");
    КонецПопытки;
    Если Итог.state = "running" Тогда
        Попытка
            Оболочка = Модуль.ПрочитатьПрогресс(UUID);
            Снимок = Поле(Оболочка, "ДополнительныеПараметры");
            Если Снимок <> Неопределено И Поле(Снимок, "runId") = Контекст.runId И Поле(Снимок, "kind") = Контекст.kind
                И Поле(Снимок, "jobId") = Идентификатор И Поле(Снимок, "revision", 0) > Поле(Итог.progress, "revision", 0) Тогда
                Прогресс = Новый Структура("phase,revision,completed,total,updatedAt,elapsedSeconds,phaseSeconds,message",
                    Лев(Поле(Снимок, "phase", ""), 40), Снимок.revision, Поле(Снимок, "completed", 0), Поле(Снимок, "total", 0),
                    Лев(Поле(Снимок, "updatedAt", ""), 25), Поле(Снимок, "elapsedSeconds", 0), Поле(Снимок, "phaseSeconds", 0),
                    Лев(Поле(Оболочка, "Текст", ""), 200));
                Монитор.Вставить("lastProgress", Прогресс); Итог.progress = Прогресс; Итог.fresh = Истина;
            КонецЕсли;
        Исключение
            Итог.reason = НСтр("ru='Прогресс временно недоступен. Состояние задания проверено отдельно.'");
        КонецПопытки;
    КонецЕсли;
    Итог.pollMs = Макс(0, ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало);
    Возврат Итог;
КонецФункции
Функция ФазаБезИтогаБСП(Опрос, Монитор)
    Если Опрос.state = "running" Тогда
        Монитор.Вставить("missedTerminal", 0);
        Возврат "running";
    КонецЕсли;
    Попыток = Поле(Монитор, "missedTerminal", 0) + 1;
    Монитор.Вставить("missedTerminal", Попыток);
    Возврат ?(Попыток >= 3, "recoveryRequired", "queued");
КонецФункции
Процедура ЗаписатьОднократныйИтогБСП(Корень, Путь, Итог)
    Если СуществуетФайлПодготовки(ПутьВПроекте(Корень, СегментыПутиПроекта(Путь))) Тогда
        Если РавныЗначенияКонтракта(ПрочитатьДокументПроекта(Корень, Путь), Итог) Тогда Возврат; КонецЕсли;
        ОшибкаКонтракта("background.terminal.conflict", НСтр("ru='Ранее опубликованный итог отличается. Замена запрещена.'"));
    КонецЕсли;
    ЗаписатьДокументПроекта(Корень, Путь, Итог);
КонецПроцедуры
Функция ОткрытьНаборРедактора(ПравилаJSON, Идентификатор, Имя) Экспорт
    Если Не ПустаяСтрока(Имя) Тогда Возврат КопияДокументаПроекта(НаборПравилаЗапроса(ЗначениеИзJSON(ПравилаJSON), Идентификатор, Имя)); КонецЕсли;
    Возврат Новый Структура("role,name,provider,completeness,queryText,columnMappings,parameterBindings", "tablePart", "", "query", "complete", "ВЫБРАТЬ 1 КАК Ид", Новый Соответствие, Новый Соответствие);
КонецФункции
Функция ПривязкиПараметровРедактора(НаборJSON) Экспорт
    Набор = ЗначениеИзJSON(НаборJSON); Таблица = ТаблицаТекстаПредпросмотра("Имя,Режим,Общий,Представление,Данные,Тип");
    Для Каждого Пара Из Поле(Набор, "parameterBindings", Новый Соответствие) Цикл
        СтрокаПривязки = Таблица.Добавить(); СтрокаПривязки.Имя = Пара.Ключ;
        Если ЕстьПоле(Пара.Значение, "commonName") Тогда СтрокаПривязки.Режим = "common"; СтрокаПривязки.Общий = Поле(Пара.Значение, "commonName");
        Иначе
            ЭтоСписок = ЕстьПоле(Пара.Значение, "literals"); СтрокаПривязки.Режим = ?(ЭтоСписок, "literals", "literal");
            СтрокаПривязки.Данные = JSONИзЗначения(?(ЭтоСписок, Поле(Пара.Значение, "literals"), МассивИзОдногоЗначения(Поле(Пара.Значение, "literal"))));
            СтрокаПривязки.Представление = ПредставлениеПараметраРедактора(Новый Структура(?(ЭтоСписок, "values", "value"), ?(ЭтоСписок, Поле(Пара.Значение, "literals"), Поле(Пара.Значение, "literal"))));
            Если ЕстьПоле(Пара.Значение, "type") Тогда СтрокаПривязки.Тип = JSONИзЗначения(Поле(Пара.Значение, "type")); КонецЕсли;
        КонецЕсли;
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ПараметрЛокальнойПривязкиПроекта(Имя, ДанныеJSON, Режим, ТипJSON = "") Экспорт
    Параметр = НовыйПараметрРедактора(Имя);
    Если Не ПустаяСтрока(ДанныеJSON) Тогда
        Данные = ЗначениеИзJSON(ДанныеJSON);
        Если Режим = "literals" Тогда Параметр.Вставить("values", Данные); ИначеЕсли Данные.Количество() > 0 Тогда Параметр.Вставить("value", Данные[0]); КонецЕсли;
        Если Не ПустаяСтрока(ТипJSON) Тогда Параметр.type = ЗначениеИзJSON(ТипJSON);
        Иначе
            Если Данные.Количество() = 0 Тогда ОшибкаКонтракта("query.parameter.type", НСтр("ru='В прежнем пустом списке не сохранён тип. Задайте описание типа локального параметра заново.'")); КонецЕсли;
            Типы = Новый Массив;
            Для Каждого ЗначениеДанных Из Данные Цикл
                ТипЗначения = ТипЗнч(ЗначениеПараметраИсточника(ЗначениеДанных, Ложь));
                Если Типы.Найти(ТипЗначения) = Неопределено Тогда Типы.Добавить(ТипЗначения); КонецЕсли;
            КонецЦикла;
            Параметр.type = КодироватьОписаниеТипов(Новый ОписаниеТипов(Типы));
        КонецЕсли;
    ИначеЕсли Не ПустаяСтрока(ТипJSON) Тогда
        Параметр.type = ЗначениеИзJSON(ТипJSON);
    КонецЕсли;
    ПроверитьЕдинственныйТипПараметра(Поле(Параметр, "type"));
    Возврат JSONИзЗначения(Параметр);
КонецФункции
Функция ИзменитьНаборИзФормыПроекта(ПравилаJSON, Идентификатор, ИсходныйНаборJSON, Настройки, ТаблицаПараметров, ТаблицаСвязей, Колонки) Экспорт
    Набор = ЗначениеИзJSON(ИсходныйНаборJSON);
    ИсходныйНабор = КопияДокументаПроекта(Набор);
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Для Каждого Пара Из Новый Структура("name,role,provider", ЭффективноеИмяНабора(Настройки.Роль, Настройки.Имя, Настройки.Тип), Настройки.Роль, Настройки.Провайдер) Цикл Набор.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
    Если Настройки.Свойство("ИсточникТЧ") И Настройки.Роль = "tablePart" Тогда
        Если ПустаяСтрока(Настройки.ИсточникТЧ) Тогда Набор.Удалить("sourceName"); Иначе Набор.Вставить("sourceName", Настройки.ИсточникТЧ); КонецЕсли;
    КонецЕсли;
    Если Настройки.Провайдер = "query" Или ЕстьПоле(Набор, "queryText") Тогда
        Набор.Вставить("queryText", Настройки.Текст);
    КонецЕсли;
    Для Каждого Пара Из Новый Структура("identityColumns", Настройки.Идентичность) Цикл
        Если Настройки.Роль <> "independentRegister" И (Не ПустаяСтрока(Пара.Значение) Или ЕстьПоле(Набор, Пара.Ключ)) Тогда Набор.Вставить(Пара.Ключ, СтрРазделить(Пара.Значение, ",", Ложь)); КонецЕсли;
    КонецЦикла;
    // Прежние полнота, индекс и ключи сохраняются для адресной диагностики;
    // открытие/сохранение редактора не переинтерпретирует старую редакцию.
    Если Настройки.Провайдер = "auto" Тогда
        Для Каждого ИмяНастройки Из СтрРазделить("queryText,parameterBindings,resultDescription,resultIndex,referenceMappings", ",") Цикл Набор.Удалить(ИмяНастройки); КонецЦикла;
    ИначеЕсли Настройки.Роль = "tablePart" Тогда Набор.Удалить("sourceName"); КонецЕсли;
    Если Не ПустаяСтрока(Настройки.Тип) Тогда Набор.Вставить("objectType", Настройки.Тип); Иначе Набор.Удалить("objectType"); КонецЕсли;
    Если Настройки.Роль = "registerSet" Тогда
        Набор.Вставить("name", Настройки.Тип);
        Набор.Вставить("ownerKeyColumns", МассивИзОдногоЗначения("UUID"));
        Если Настройки.Свойство("СхемаJSON") Тогда
            ВключитьЦельВПравилаПроекта(Правила, СхемаРедактораИзJSON(Настройки.СхемаJSON), Настройки.Тип);
        КонецЕсли;
        ЦелевоеОписаниеНабора(Правила, Правило, Набор);
        ПравилаJSON = JSONИзЗначения(Правила);
    КонецЕсли;
    ПроверитьИзменениеНабораРедактора(Правила, Правило, ИсходныйНабор, Набор);
    Если Поле(ИсходныйНабор, "name", "") <> Поле(Набор, "name") Тогда
        Для Индекс = 0 По Поле(Правило, "datasets").Количество() - 1 Цикл
            Если Поле(Поле(Правило, "datasets")[Индекс], "name") = Поле(ИсходныйНабор, "name", "") Тогда Поле(Правило, "datasets").Удалить(Индекс); Прервать; КонецЕсли;
        КонецЦикла;
        ПравилаJSON = JSONИзЗначения(Правила);
    КонецЕсли;
    Привязки = Новый Соответствие;
    Если Настройки.Провайдер = "query" Тогда
    Для Каждого СтрокаПривязки Из ТаблицаПараметров Цикл
        Если ЕстьПоле(Привязки, СтрокаПривязки.Имя) Тогда ОшибкаКонтракта("project.parameter", НСтр("ru='Повтор привязки параметра.'")); КонецЕсли;
        Если Не ПустаяСтрока(СтрокаПривязки.Общий) Тогда Привязки.Вставить(СтрокаПривязки.Имя, Новый Структура("commonName", СтрокаПривязки.Общий));
        Иначе
            Если ПустаяСтрока(СтрокаПривязки.Данные) Тогда
                ОшибкаКонтракта("query.binding." + СтрокаПривязки.Имя, СтрШаблон(НСтр("ru='Параметр запроса %1 не настроен. Выберите общий параметр или задайте собственное значение.'"), СтрокаПривязки.Имя));
            КонецЕсли;
            Значения = ЗначениеИзJSON(СтрокаПривязки.Данные);
            Если СтрокаПривязки.Режим <> "literals" И Значения.Количество() <> 1 Тогда ОшибкаКонтракта("project.parameter", НСтр("ru='Для скалярной локальной привязки требуется одно значение.'")); КонецЕсли;
            Привязка = Новый Структура(?(СтрокаПривязки.Режим = "literals", "literals", "literal"), ?(СтрокаПривязки.Режим = "literals", Значения, Значения[0]));
            Если ТаблицаПараметров.Колонки.Найти("Тип") <> Неопределено И Не ПустаяСтрока(СтрокаПривязки.Тип) Тогда Привязка.Вставить("type", ЗначениеИзJSON(СтрокаПривязки.Тип)); КонецЕсли;
            Привязки.Вставить(СтрокаПривязки.Имя, Привязка);
        КонецЕсли;
    КонецЦикла;
    Если Привязки.Количество() > 0 Или ЕстьПоле(Набор, "parameterBindings") Тогда Набор.Вставить("parameterBindings", Привязки); КонецЕсли;
    КонецЕсли;
    Связи = Новый Соответствие;
    Если Настройки.Провайдер = "query" Тогда
    Для Каждого СтрокаСвязи Из ТаблицаСвязей Цикл
        Если ЕстьПоле(Связи, СтрокаСвязи.Поле) Тогда ОшибкаКонтракта("project.reference", НСтр("ru='Повтор поля виртуальной связи.'")); КонецЕсли;
        Связи.Вставить(СтрокаСвязи.Поле, Новый Структура("ruleId,column", СтрокаСвязи.Правило, СтрокаСвязи.Колонки));
    КонецЦикла;
    Если Связи.Количество() > 0 Или ЕстьПоле(Набор, "referenceMappings") Тогда Набор.Вставить("referenceMappings", Связи); КонецЕсли;
    КонецЕсли;
    Если Поле(Набор, "role") = "header" Тогда Набор.Удалить("identityColumns"); КонецЕсли;
    Возврат JSONИзЗначения(НастроитьНаборЗапроса(ПравилаJSON, Идентификатор, JSONИзЗначения(Набор), Колонки));
КонецФункции
Функция СвязиДляПодписиНабора(ТаблицаСвязей) Экспорт
    Связи = Новый Массив;
    Для Каждого СтрокаСвязи Из ТаблицаСвязей Цикл
        Связи.Добавить(Новый Структура("field,ruleId,column", СтрокаСвязи.Поле, СтрокаСвязи.Правило, СтрокаСвязи.Колонки));
    КонецЦикла;
    Возврат Связи;
КонецФункции
Функция ПодписьЗапросаРедактора(Текст, Индекс, Параметры) Экспорт
    Строки = Новый Массив;
    Для Каждого СтрокаПараметра Из Параметры Цикл
        ТипJSON = ?(Параметры.Колонки.Найти("Тип") = Неопределено, "", СтрокаПараметра.Тип);
        Строки.Добавить(Новый Структура("name,mode,common,data,type", СтрокаПараметра.Имя, СтрокаПараметра.Режим, СтрокаПараметра.Общий, СтрокаПараметра.Данные, ТипJSON));
    КонецЦикла;
    Возврат ХешЗначенияЗагрузки(Новый Структура("text,index,bindings", Текст, Индекс, Строки));
КонецФункции
Функция ПредложитьКолонкиНабораПроекта(ПравилаJSON, Идентификатор, Имя, КолонкиJSON) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор); Набор = НаборПравилаЗапроса(Правила, Идентификатор, Имя);
    Колонки = ЗначениеИзJSON(КолонкиJSON); Таблица = ТаблицаКолонокЗапроса(Колонки, Правило, Набор);
    Для Каждого СтрокаКолонки Из Таблица Цикл
        Если Не ПустаяСтрока(СтрокаКолонки.ПолеИсточника) Тогда Продолжить; КонецЕсли;
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Если Поле(ПолеПравила, "source") <> СтрокаКолонки.Колонка Тогда Продолжить; КонецЕсли;
            Цель = НайтиКонтрактЦелиЗапроса(Правила, Поле(Правило, "targetType")); Описание = ОписаниеПоляСхемы(Цель, Поле(ПолеПравила, "target"));
            Если Не СовместимыТипыПроекта(ЗначениеИзJSON(СтрокаКолонки.Тип), Поле(Описание, "type"), Правила) Тогда Продолжить; КонецЕсли;
            СтрокаКолонки.ПолеИсточника = Поле(ПолеПравила, "source"); СтрокаКолонки.ПолеПриемника = Поле(ПолеПравила, "target");
            СтрокаКолонки.Выгружать = Истина; СтрокаКолонки.Записывать = Поле(ПолеПравила, "write");
        КонецЦикла;
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ПредставлениеПредпросмотраПроекта(Строки) Экспорт
    Результат = Новый Массив;
    Для Каждого СтрокаДанных Из Строки Цикл
        Представления = Новый Массив;
        Для Каждого Пара Из СтрокаДанных Цикл Представления.Добавить(Пара.Ключ + ": " + ПредставлениеЗначенияРедактора(JSONИзЗначения(Пара.Значение))); КонецЦикла;
        Результат.Добавить(СтрСоединить(Представления, " | "));
    КонецЦикла;
    Возврат СтрСоединить(Результат, Символы.ПС);
КонецФункции
Функция ЭффективноеИмяНабора(Роль, Имя, Тип) Экспорт
    Возврат ?(Роль = "registerSet", Тип, Имя);
КонецФункции
Функция ЕстьПовторныеИсходныеТипы(Правила) Экспорт
    Типы = Новый Соответствие;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        ТипИсточника = Поле(Правило, "sourceType", "");
        Если ЕстьПоле(Типы, ТипИсточника) Тогда Возврат Истина; КонецЕсли;
        Типы.Вставить(ТипИсточника, Истина);
    КонецЦикла;
    Возврат Ложь;
КонецФункции
Функция ЭтоМежвидовойЗапросПравила(Правило)
    Возврат QueryШапкаПравила(Правило) <> Неопределено И СтрРазделить(Поле(Правило, "sourceType"), ".")[0] <> СтрРазделить(Поле(Правило, "targetType"), ".")[0];
КонецФункции
Функция ИдентичностьНазначения(Узел, Правило, Правила) Экспорт
    Результат = КопияДокументаПроекта(Узел);
    Результат.Вставить("destinationType", Поле(Правило, "targetType"));
    Возврат Результат;
КонецФункции
Функция КандидатыНазначенияСсылки(Узел, Правила, ТипыЦели, ЯвноеПравило = "") Экспорт
    Результат = Новый Массив;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Если Не ПустаяСтрока(ЯвноеПравило) И Поле(Правило, "ruleId") <> ЯвноеПравило Тогда Продолжить; КонецЕсли;
        Если Поле(Правило, "sourceType") <> Поле(Узел, "type") Тогда Продолжить; КонецЕсли;
        Если ТипыЦели.Найти(Поле(Правило, "targetType")) = Неопределено Тогда Продолжить; КонецЕсли;
        Результат.Добавить(Правило);
    КонецЦикла;
    Если Не ПустаяСтрока(ЯвноеПравило) И Результат.Количество() <> 1 Тогда ОшибкаКонтракта("reference.rule", НСтр("ru='Выбранное правило разрешения ссылки удалено или несовместимо с исходным типом и целевым полем.'")); КонецЕсли;
    Возврат Результат;
КонецФункции
Процедура ПроверитьКоллизииЦелейСоответствий(Карта) Экспорт
    Цели = Новый Соответствие;
    Для Каждого Запись Из Поле(Карта, "entries") Цикл
        Источник = Поле(Запись, "source"); Цель = Поле(Запись, "target");
        Если ЕстьПоле(Источник, "destinationType") И Поле(Источник, "destinationType") <> Поле(Цель, "type") Тогда ОшибкаКонтракта("mapping.destination", НСтр("ru='Цель соответствия не совпадает с назначением исходного объекта.'")); КонецЕсли;
        КлючЦели = КаноническийКлюч(Новый Структура("type,uuid", Поле(Цель, "type"), Поле(Цель, "uuid"))); КлючИсточника = КлючСсылкиСопоставления(Источник);
        Если ЕстьПоле(Цели, КлючЦели) И Цели.Получить(КлючЦели) <> КлючИсточника Тогда ОшибкаКонтракта("mapping.target.collision", НСтр("ru='Разные исходные объекты сопоставлены одной цели. Неявное слияние запрещено.'")); КонецЕсли;
        Цели.Вставить(КлючЦели, КлючИсточника);
    КонецЦикла;
КонецПроцедуры
Процедура АктуализироватьКартыНазначений(Правила, ТипИсточника)
    Карты = Новый Массив;
    Для Каждого Карта Из Поле(Правила, "metadataMappings", Новый Массив) Цикл Если Поле(Карта, "source") <> ТипИсточника Тогда Карты.Добавить(Карта); КонецЕсли; КонецЦикла;
    Цели = Новый Соответствие;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Если Поле(Правило, "sourceType") <> ТипИсточника Тогда Продолжить; КонецЕсли;
        Цель = Поле(Правило, "targetType");
        Если Цель = ТипИсточника Или ЕстьПоле(Цели, Цель) Тогда Продолжить; КонецЕсли;
        Карты.Добавить(Новый Структура("source,target", ТипИсточника, Цель)); Цели.Вставить(Цель, Истина);
    КонецЦикла;
    Если Карты.Количество() = 0 Тогда Правила.Удалить("metadataMappings"); Иначе Правила.Вставить("metadataMappings", Карты); КонецЕсли;
КонецПроцедуры
Функция НормализоватьНазначениеСсылкиПакета(Узел, Правила) Экспорт
    Результат = КопияДокументаПроекта(Узел); Назначения = ТипыНазначенияИсточника(Поле(Узел, "type"), Правила);
    Если ЕстьПоле(Узел, "destinationType") Тогда
        Если Назначения.Найти(Поле(Узел, "destinationType")) = Неопределено Тогда ОшибкаКонтракта("reference.destination", НСтр("ru='Ссылка содержит отсутствующее или несовместимое назначение.'")); КонецЕсли;
    Иначе
        Если Назначения.Количество() <> 1 Тогда ОшибкаКонтракта("reference.legacy.ambiguous", НСтр("ru='Прежняя идентичность не различает несколько назначений. Требуется новая выгрузка или явное перенастраивание.'")); КонецЕсли;
        Результат.Вставить("destinationType", Назначения[0]);
    КонецЕсли;
    Возврат Результат;
КонецФункции
Функция НормализоватьКартуНазначений(Карта, Правила) Экспорт
    Результат = КопияДокументаПроекта(Карта);
    ПроверитьНаправление(Результат, Поле(Правила, "sourceParticipantId"), Поле(Правила, "targetParticipantId"));
    Для Каждого Запись Из Поле(Результат, "entries") Цикл Запись.Вставить("source", НормализоватьНазначениеСсылкиПакета(Поле(Запись, "source"), Правила)); КонецЦикла;
    ПроверитьКоллизииЦелейСоответствий(Результат); Возврат Результат;
КонецФункции
Процедура ЗаписатьНазначениеНабораXML(Запись, Правило)
    Запись.ЗаписатьАтрибут("ruleId", Поле(Правило, "ruleId"));
    Запись.ЗаписатьАтрибут("destinationType", Поле(Правило, "targetType"));
КонецПроцедуры
Функция КлючНазначенияЗаписи(Правило, Ключ)
    Возврат КаноническийКлюч(Новый Структура("sourceType,destinationType,key", Поле(Правило, "sourceType"), Поле(Правило, "targetType"), Ключ));
КонецФункции
Процедура УчестьНазначениеКонстанты(Задание, Правило)
    Если Не ЕстьПоле(Задание, "constantDestinations") Тогда Задание.Вставить("constantDestinations", Новый Соответствие); КонецЕсли;
    ДобавитьУникальныйКлюч(Задание.constantDestinations, Поле(Правило, "targetType"), "constant.destination.collision");
КонецПроцедуры
Функция ПравилоНессылочнойЗаписиПакета(Запись, Правила, Вид)
    Если ЕстьПоле(Запись, "ruleId") Тогда
        Правило = ПравилоПоИдентификатору(Правила, Поле(Запись, "ruleId"));
    Иначе
        Кандидаты = Новый Массив;
        Для Каждого Кандидат Из Поле(Правила, "objects") Цикл
            Если Поле(Кандидат, "sourceType") = Поле(Запись, "type") Тогда Кандидаты.Добавить(Кандидат); КонецЕсли;
        КонецЦикла;
        Если Кандидаты.Количество() <> 1 Тогда ОшибкаКонтракта("data.legacy.ambiguous", НСтр("ru='Прежняя запись не различает несколько правил назначения. Требуется новая выгрузка.'")); КонецЕсли;
        Правило = Кандидаты[0];
    КонецЕсли;
    Если Поле(Правило, "sourceType") <> Поле(Запись, "type") Или Поле(Поле(Правило, "identity"), "kind") <> Вид
        Или Поле(Запись, "destinationType", Поле(Правило, "targetType")) <> Поле(Правило, "targetType") Тогда
        ОшибкаКонтракта("data.destination", НСтр("ru='Запись не соответствует виду идентичности и назначению правила.'"));
    КонецЕсли;
    Возврат Правило;
КонецФункции
Функция ОбъединитьОписанияТиповНазначений(Первое, Второе)
    Результат = КопияДокументаПроекта(Первое); Типы = Поле(Результат, "types");
    Для Каждого ИмяТипа Из Поле(Второе, "types") Цикл Если Типы.Найти(ИмяТипа) = Неопределено Тогда Типы.Добавить(ИмяТипа); КонецЕсли; КонецЦикла;
    Число1 = Поле(Результат, "number"); Число2 = Поле(Второе, "number");
    Точность = Макс(Поле(Число1, "scale"), Поле(Число2, "scale"));
    Разрядность = Макс(Поле(Число1, "digits") - Поле(Число1, "scale"), Поле(Число2, "digits") - Поле(Число2, "scale")) + Точность;
    Если Поле(Число1, "digits") = 0 Или Поле(Число2, "digits") = 0 Или Разрядность > 38 Тогда Разрядность = 0; КонецЕсли;
    Число1.Вставить("digits", Разрядность); Число1.Вставить("scale", Точность);
    Если Поле(Число2, "sign") = "any" Тогда Число1.Вставить("sign", "any"); КонецЕсли;
    Для Каждого ИмяКвалификатора Из СтрРазделить("string,binary", ",") Цикл
        Первый = Поле(Результат, ИмяКвалификатора); Другой = Поле(Второе, ИмяКвалификатора);
        Длина = Макс(Поле(Первый, "length"), Поле(Другой, "length"));
        Если Поле(Первый, "length") = 0 Или Поле(Другой, "length") = 0 Тогда Длина = 0; КонецЕсли;
        Если Поле(Первый, "length") <> Поле(Другой, "length") Или Поле(Первый, "lengthKind") <> Поле(Другой, "lengthKind") Тогда Первый.Вставить("lengthKind", "variable"); КонецЕсли;
        Первый.Вставить("length", Длина);
    КонецЦикла;
    Если Поле(Поле(Результат, "date"), "part") <> Поле(Поле(Второе, "date"), "part") Тогда Поле(Результат, "date").Вставить("part", "dateTime"); КонецЕсли;
    Возврат Результат;
КонецФункции
Функция МетаданныеПоляНабораNext(Описание, Имя)
    Если СтрРазделить(Описание.ПолноеИмя(), ".")[0] = "РегистрБухгалтерии" Тогда Возврат МетаданныеПоляРегистраБухгалтерии(Описание, Имя); КонецЕсли;
    Если Лев(Описание.ПолноеИмя(), 7) = "Регистр" Тогда
        ПолеМД = Описание.Измерения.Найти(Имя); Если ПолеМД <> Неопределено Тогда Возврат ПолеМД; КонецЕсли;
        ПолеМД = Описание.Ресурсы.Найти(Имя); Если ПолеМД <> Неопределено Тогда Возврат ПолеМД; КонецЕсли;
    КонецЕсли;
    Возврат МетаданныеПоляЦели(Описание, Имя);
КонецФункции
Процедура ПроверитьНезависимыеОперацииNext(План, Основание)
    Пересчет = Новый Структура("rules,operations,bindings", План.rules, Новый Массив, План.bindings);
    ДобавитьЗаписиНезависимыхNext(Пересчет, Основание, НазначенияПланаЗагрузки(План), ИндексОперацийЗагрузки(План)); Индекс = ИндексОперацийЗагрузки(Пересчет); Количество = 0;
    Для Каждого Операция Из План.operations Цикл
        Если Поле(Операция, "kind", "") <> "independent" Тогда Продолжить; КонецЕсли;
        Количество = Количество + 1; Факт = Индекс.Получить(Операция.key);
        Если Факт = Неопределено Тогда ОшибкаКонтракта("load.record.plan", НСтр("ru='Независимая запись отсутствует в пакете.'")); КонецЕсли;
        Для Каждого Имя Из СтрРазделить("sourceRecord,target,rule,sourceFields,after,action", ",") Цикл
            Если Не РавныЗначенияКонтракта(Поле(Операция, Имя), Поле(Факт, Имя)) Тогда ОшибкаКонтракта("load.record.plan", НСтр("ru='Независимая операция не соответствует пакету и правилам.'")); КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Если Количество <> Пересчет.operations.Количество() Тогда ОшибкаКонтракта("load.record.plan", НСтр("ru='Состав независимых операций изменён.'")); КонецЕсли;
КонецПроцедуры
Процедура ПроверитьЗаписанныеНаборыNext(Операция, Снимок)
    Если Не ЕстьПоле(Операция, "sets") Тогда Возврат; КонецЕсли;
    Для Номер = 0 По Операция.sets.Количество() - 1 Цикл
        Ожидание = Поле(Операция.sets[Номер], "rows"); Факт = Поле(Снимок.sets[Номер], "rows");
        Если Ожидание.Количество() <> Факт.Количество() Тогда ОшибкаКонтракта("load.set.verify", НСтр("ru='Число записанных строк набора отличается от плана.'")); КонецЕсли;
        Для Индекс = 0 По Ожидание.Количество() - 1 Цикл
            Для Каждого Пара Из Ожидание[Индекс] Цикл
                Если Не ТочноРавныПереносимыеЗначения(Пара.Значение, Поле(Факт[Индекс], Пара.Ключ)) Тогда ОшибкаКонтракта("load.set.verify", НСтр("ru='Записанные значения или порядок строк отличаются от плана.'")); КонецЕсли;
            КонецЦикла;
        КонецЦикла;
    КонецЦикла;
КонецПроцедуры
Функция МенеджерЗаписиНезависимогоNext(Операция)
    Имя = СтрРазделить(Поле(Операция.target, "type"), ".")[1]; Запись = РегистрыСведений[Имя].СоздатьМенеджерЗаписи();
    Для Каждого Пара Из Поле(Операция.target, "key") Цикл Запись[Пара.Ключ] = ЗначениеНазначенияЗаписи(Пара.Значение, Новый Структура); КонецЦикла;
    Запись.Прочитать(); Возврат Запись;
КонецФункции
Функция СнимокНезависимойЗаписиNext(Операция)
    Метрика054 = НачатьМетрикуЗагрузки("shared");
    Попытка Результат = СнимокНезависимойЗаписиNextБезПрофилирования(Операция);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "registerSnapshot", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "registerSnapshot");
    Возврат Результат;
КонецФункции
Функция СнимокНезависимойЗаписиNextБезПрофилирования(Операция)
    Запись = МенеджерЗаписиНезависимогоNext(Операция); Поля = Новый Соответствие;
    Если Запись.Выбран() Тогда Для Каждого Имя Из Операция.names Цикл Поля.Вставить(Имя, НормализоватьЗначение(Запись[Имя])); КонецЦикла; КонецЕсли;
    Возврат Новый Структура("exists,version,fields", Запись.Выбран(), НормализоватьЗначение(ХешЗначенияЗагрузки(Поля)), Поля);
КонецФункции
Процедура ДобавитьЗаписиНезависимыхNext(План, Основание, Разрешенные, Снимки = Неопределено)
    Ключи = Новый Соответствие;
    Для Каждого Запись Из Основание.records Цикл
        Правило = ПравилоНессылочнойЗаписиПакета(Запись, План.rules, "naturalKey"); Цель = Поле(Правило, "targetType");
        Если Поле(Правило, "useExchangeLoading", Ложь) Тогда ОшибкаКонтракта("load.record.loading", НСтр("ru='Менеджер независимой записи не поддерживает ОбменДанными.Загрузка. Отключите этот флаг правила для записи по полному ключу.'")); КонецЕсли;
        МД = Метаданные.НайтиПоПолномуИмени(Цель); Схема = ОписаниеОбъектаСхемыЦели(Цель);
        Если Поле(Схема, "kind") <> "InformationRegister" Или Поле(Схема, "recorders").Количество() <> 0 Тогда ОшибкаКонтракта("load.record.kind", НСтр("ru='Нужен независимый регистр сведений.'")); КонецЕсли;
        Ключ = Новый Соответствие;
        Для Каждого Имя Из Поле(Схема, "keyFields") Цикл
            Если Не ЕстьПоле(Поле(Запись, "key"), Имя) Тогда ОшибкаКонтракта("load.record.key", НСтр("ru='Не передан полный целевой ключ независимого регистра, включая период.'")); КонецЕсли;
            Значение = РазрешитьЗначениеПакета(Поле(Поле(Запись, "key"), Имя), Разрешенные, План.rules);
            Если Не Значение.resolved Тогда ОшибкаКонтракта("load.record.reference", НСтр("ru='Ссылка полного ключа независимого регистра не разрешена.'")); КонецЕсли;
            ПроверитьЗначениеПоляЦели(МетаданныеПоляНабораNext(МД, Имя), Значение.value);
            Если Имя = "Период" Тогда ПроверитьПериодНезависимогоРСNext(МД, Значение.value); КонецЕсли;
            Ключ.Вставить(Имя, НормализоватьЗначение(Значение.value));
        КонецЦикла;
        Идентификатор = "record:" + ХешЗначенияЗагрузки(Новый Структура("type,key", Цель, Ключ)); ДобавитьУникальныйКлюч(Ключи, Идентификатор, "load.record.collision");
        Имена = Новый Массив; Для Каждого ОписаниеПоля Из Поле(Схема, "fields") Цикл Если Поле(ОписаниеПоля, "name") <> "Активность" И Поле(ОписаниеПоля, "name") <> "НомерСтроки" Тогда Имена.Добавить(Поле(ОписаниеПоля, "name")); КонецЕсли; КонецЦикла;
        Операция = Новый Структура("kind,key,source,target,rule,sourceFields,action,reason,before,after,names,dependencies,isGroup,matchMethod",
            "independent", Идентификатор, Новый Структура("type,key", Поле(Запись, "type"), Поле(Запись, "key")), Новый Структура("type,key", Цель, Ключ), Правило, Поле(Запись, "fields"), "skip", "", Неопределено, Новый Соответствие, Имена, Новый Массив, Ложь, "naturalKey");
        Операция.Вставить("sourceRecord", Запись);
        Если Снимки = Неопределено Тогда Операция.before = СнимокНезависимойЗаписиNext(Операция);
        Иначе
            Прежняя = Снимки.Получить(Идентификатор); Если Прежняя = Неопределено Тогда ОшибкаКонтракта("load.record.plan", НСтр("ru='В плане отсутствует независимая запись.'")); КонецЕсли;
            Операция.before = Прежняя.before;
        КонецЕсли;
        Режим = Поле(Правило, "writeMode");
        Если Режим = "matchOnly" Или Режим = "skip" Или (Режим = "createOnly" И Операция.before.exists) Или ((Режим = "updateOnly" Или Режим = "fillEmpty") И Не Операция.before.exists) Тогда План.operations.Добавить(Операция); Продолжить; КонецЕсли;
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Имя = Поле(ПолеПравила, "target"); Если Не Поле(ПолеПравила, "write") Или ЕстьПоле(Ключ, Имя) Тогда Продолжить; КонецЕсли;
            Если Не ЕстьПоле(Операция.sourceFields, Имя) Тогда ОшибкаКонтракта("load.record.field", НСтр("ru='Не передано записываемое поле независимой записи.'")); КонецЕсли;
            Значение = РазрешитьЗначениеПакета(Поле(Операция.sourceFields, Имя), Разрешенные, План.rules);
            Если Не Значение.resolved Тогда ОшибкаКонтракта("load.record.reference", НСтр("ru='Ссылка поля независимого регистра не разрешена.'")); КонецЕсли;
            ПроверитьЗначениеПоляЦели(МетаданныеПоляНабораNext(МД, Имя), Значение.value);
            Если Не ЗначениеЗаполнено(Значение.value) И Поле(ПолеПравила, "emptyPolicy", "keep") <> "clear" Тогда Продолжить; КонецЕсли;
            Если Режим = "fillEmpty" И Операция.before.exists И ЗначениеЗаполнено(ЗначениеНазначенияЗаписи(Поле(Операция.before.fields, Имя), План.rules)) Тогда Продолжить; КонецЕсли;
            Операция.after.Вставить(Имя, НормализоватьЗначение(Значение.value));
        КонецЦикла;
        Для Каждого Пара Из Ключ Цикл Операция.after.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
        ПроверитьДинамическиеЗначенияХарактеристик(МД, Операция.after, План.rules, Операция.before.fields);
        Операция.action = ?(Операция.before.exists, "update", "create"); План.operations.Добавить(Операция);
        ДобавитьЗависимостиНаборовNext(План, Операция, Операция.after);
    КонецЦикла;
КонецПроцедуры
Процедура ПроверитьПериодНезависимогоРСNext(МД, Период)
    Нормальный = Период; Периодичность = МД.ПериодичностьРегистраСведений;
    Если Периодичность = Метаданные.СвойстваОбъектов.ПериодичностьРегистраСведений.День Тогда Нормальный = НачалоДня(Период);
    ИначеЕсли Периодичность = Метаданные.СвойстваОбъектов.ПериодичностьРегистраСведений.Месяц Тогда Нормальный = НачалоМесяца(Период);
    ИначеЕсли Периодичность = Метаданные.СвойстваОбъектов.ПериодичностьРегистраСведений.Квартал Тогда Нормальный = НачалоКвартала(Период);
    ИначеЕсли Периодичность = Метаданные.СвойстваОбъектов.ПериодичностьРегистраСведений.Год Тогда Нормальный = НачалоГода(Период); КонецЕсли;
    Если Период <> Нормальный Тогда ОшибкаКонтракта("load.record.period", НСтр("ru='Период полного ключа изменится из-за периодичности целевого регистра. Подготовьте нормализованный период запросом; автоматическое округление запрещено.'")); КонецЕсли;
КонецПроцедуры
Процедура ЗаписатьНезависимуюЗаписьNext(Операция, План)
    Метрика054 = НачатьМетрикуЗагрузки("write");
    Попытка ЗаписатьНезависимуюЗаписьNextБезПрофилирования(Операция, План);
    Исключение ЗакончитьМетрикуЗагрузки(Метрика054, "registerWrite", Истина); ВызватьИсключение; КонецПопытки;
    ЗакончитьМетрикуЗагрузки(Метрика054, "registerWrite");
КонецПроцедуры
Процедура ЗаписатьНезависимуюЗаписьNextБезПрофилирования(Операция, План)
    Запись = МенеджерЗаписиНезависимогоNext(Операция);
    ПроверитьДинамическиеЗначенияХарактеристик(Метаданные.НайтиПоПолномуИмени(Поле(Операция.target, "type")), Операция.after, План.rules, Операция.before.fields);
    Для Каждого Пара Из Операция.after Цикл Запись[Пара.Ключ] = ЗначениеНазначенияЗаписи(Пара.Значение, План.rules); КонецЦикла;
    ЗаписатьСЗамером054(Запись, "registerWriteCall", Истина);
КонецПроцедуры
Процедура ДобавитьЗависимостиНаборовNext(План, Операция, Данные)
    Если ЭтоОбъектJSON(Данные) Тогда
        Если Поле(Данные, "kind", "") = "Ref" Тогда
            Для Каждого Связь Из План.bindings Цикл
                Если Поле(Поле(Связь, "target"), "type") = Поле(Данные, "type") И Поле(Поле(Связь, "target"), "uuid") = Поле(Данные, "uuid") Тогда
                    Ключ = КлючСсылкиСопоставления(Поле(Связь, "source")); Если Операция.dependencies.Найти(Ключ) = Неопределено Тогда Операция.dependencies.Добавить(Ключ); КонецЕсли;
                КонецЕсли;
            КонецЦикла;
        Иначе Для Каждого Пара Из Данные Цикл ДобавитьЗависимостиНаборовNext(План, Операция, Пара.Значение); КонецЦикла; КонецЕсли;
    ИначеЕсли ТипЗнч(Данные) = Тип("Массив") Тогда Для Каждого Узел Из Данные Цикл ДобавитьЗависимостиНаборовNext(План, Операция, Узел); КонецЦикла; КонецЕсли;
КонецПроцедуры
Функция ПоляОтборовМастера(ПравилаJSON, Идентификатор) Экспорт
    Правило = ПравилоПоИдентификатору(ПравилаРедактораИзJSON(ПравилаJSON), Идентификатор);
    Таблица = ТаблицаТекстаПредпросмотра("Имя,Тип");
    Если ЭтоИмяКонстанты(Поле(Правило, "sourceType")) Или Поле(Поле(Правило, "identity"), "kind") = "virtual" Тогда Возврат Таблица; КонецЕсли;
    Если Метаданные.НайтиПоПолномуИмени(Поле(Правило, "sourceType")) = Неопределено Тогда Возврат Таблица; КонецЕсли;
    Если СтрРазделить("sourceReference", ",").Найти(Поле(Поле(Правило, "identity"), "kind")) = Неопределено Тогда Возврат Таблица; КонецЕсли;
    Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType"));
    Для Каждого ПолеВыбора Из ПоляТипаАвтовыгрузки(Описание) Цикл
        Инфо = ПолеАвтовыгрузки(Описание, ПолеВыбора.Имя);
        Попытка ТипПоля = КодироватьОписаниеТипов(Инфо.metadata.Тип); Исключение Продолжить; КонецПопытки;
        СтрокаПоля = Таблица.Добавить(); СтрокаПоля.Имя = ПолеВыбора.Имя; СтрокаПоля.Тип = JSONИзЗначения(ТипПоля);
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ОтборыМастера(ПравилаJSON, Идентификатор) Экспорт
    Правило = ПравилоПоИдентификатору(ПравилаРедактораИзJSON(ПравилаJSON), Идентификатор);
    Таблица = ТаблицаТекстаПредпросмотра("Поле,Оператор,ИсточникЗначения,ОбщийПараметр,Представление,Данные");
    Для Каждого Отбор Из Поле(Правило, "filters", Новый Массив) Цикл
        СтрокаОтбора = Таблица.Добавить(); СтрокаОтбора.Поле = Поле(Отбор, "field"); СтрокаОтбора.Оператор = Поле(Отбор, "operator");
        Если ЕстьПоле(Отбор, "commonName") Тогда
            СтрокаОтбора.ИсточникЗначения = "common"; СтрокаОтбора.ОбщийПараметр = Поле(Отбор, "commonName"); СтрокаОтбора.Представление = СтрокаОтбора.ОбщийПараметр;
        Иначе
            СтрокаОтбора.ИсточникЗначения = "literal";
            СтрокаОтбора.Данные = JSONИзЗначения(Поле(Отбор, "values")); СтрокаОтбора.Представление = ПредставлениеСпискаРедактора(СтрокаОтбора.Данные);
        КонецЕсли;
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ПредставлениеСпискаРедактора(ЗначенияJSON) Экспорт
    Представления = Новый Массив;
    Для Каждого Значение Из ЗначениеИзJSON(ЗначенияJSON) Цикл Представления.Добавить(ПредставлениеЗначенияРедактора(JSONИзЗначения(Значение))); КонецЦикла;
    Возврат СтрСоединить(Представления, "; ");
КонецФункции
Функция ПрименитьОтборыМастера(ПравилаJSON, Идентификатор, Таблица) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Если Таблица.Количество() = 0 И Не ЕстьПоле(Правило, "filters") Тогда Возврат ПравилаJSON; КонецЕсли;
    Для Каждого Набор Из Поле(Правило, "datasets") Цикл
        Если Поле(Набор, "role") = "header" И Поле(Набор, "provider") = "query" И Таблица.Количество() > 0 Тогда
            ОшибкаКонтракта("project.filter", НСтр("ru='Условия запроса задаются его текстом и параметрами. Автоотборы поверх произвольного запроса не добавляются.'"));
        КонецЕсли;
    КонецЦикла;
    Отборы = Новый Массив;
    Для Каждого СтрокаОтбора Из Таблица Цикл
        Если СтрокаОтбора.ИсточникЗначения = "common" Тогда
            Отборы.Добавить(Новый Структура("field,operator,commonName", СтрокаОтбора.Поле, СтрокаОтбора.Оператор, СтрокаОтбора.ОбщийПараметр));
        Иначе
            Если ПустаяСтрока(СтрокаОтбора.Данные) Тогда ОшибкаКонтракта("project.filter", НСтр("ru='Задайте типизированное значение каждого условия.'")); КонецЕсли;
            Отборы.Добавить(Новый Структура("field,operator,values", СтрокаОтбора.Поле, СтрокаОтбора.Оператор, ЗначениеИзJSON(СтрокаОтбора.Данные)));
        КонецЕсли;
    КонецЦикла;
    Правило.Вставить("filters", Отборы);
    ПроверитьКонтракт("rules", Правила);
    Возврат JSONИзЗначения(Правила);
КонецФункции
Функция ЗависимостиМастера(ПравилаJSON, Идентификатор) Экспорт
    Правила = ПравилаРедактораИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Возврат ЗависимостиПравилаИзДокумента(Правила, Правило);
КонецФункции
Функция ЗависимостиПравилаИзДокумента(Правила, Правило, СхемаЦели = Неопределено)
    Таблица = ТаблицаТекстаПредпросмотра("Поле,Тип,Правило,ИмяПравила,Состояние,Диагностика"); Индекс = Новый Соответствие;
    Для Каждого Объект Из Поле(Правила, "objects") Цикл
        Если Поле(Поле(Объект, "identity"), "kind") <> "virtual" Тогда
            ИмяИсточника = Поле(Объект, "sourceType"); Индекс.Вставить(ИмяИсточника, ?(ЕстьПоле(Индекс, ИмяИсточника), "", Поле(Объект, "ruleId")));
        КонецЕсли;
    КонецЦикла;
    Виртуальное = Поле(Поле(Правило, "identity"), "kind") = "virtual";
    Если Виртуальное Тогда
        Схема = СхемаЦели;
        Если Схема = Неопределено Тогда Попытка Схема = НайтиКонтрактЦелиЗапроса(Правила, Поле(Правило, "targetType")); Исключение Если СтрНайти(ОписаниеОшибки(), "UDE_CONTRACT:") = 0 Тогда ВызватьИсключение; КонецЕсли; КонецПопытки; КонецЕсли;
    Иначе Схема = ОписаниеОбъектаСхемыЦели(Поле(Правило, "sourceType")); КонецЕсли;
    Если Схема <> Неопределено Тогда
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Если Не АктивноПолеПравилаПакета(ПолеПравила, Правило) Тогда Продолжить; КонецЕсли;
            Если Поле(ПолеПравила, "source") = "Ссылка" Тогда Продолжить; КонецЕсли;
            ЯвнаяСвязь = Ложь;
            Для Каждого Набор Из Поле(Правило, "datasets") Цикл Если ЕстьПоле(Поле(Набор, "referenceMappings", Новый Соответствие), Поле(ПолеПравила, "source")) Тогда ЯвнаяСвязь = Истина; КонецЕсли; КонецЦикла;
            Если ЯвнаяСвязь Тогда Продолжить; КонецЕсли;
            Попытка Описание = ИсходноеОписаниеПоляПравила(Правило, Поле(ПолеПравила, "source"), Схема, Правила);
            Исключение Если СтрНайти(ОписаниеОшибки(), "UDE_CONTRACT:") = 0 Тогда ВызватьИсключение; КонецЕсли; Продолжить; КонецПопытки;
            Для Каждого ИмяТипа Из Поле(Поле(Описание, "type"), "types") Цикл
                Если СтрНайти(ИмяТипа, ".") = 0 Или Лев(ИмяТипа, 11) = "SystemEnum." Тогда Продолжить; КонецЕсли;
                СтрокаЗависимости = Таблица.Добавить(); СтрокаЗависимости.Поле = Поле(ПолеПравила, "source"); СтрокаЗависимости.Тип = ИмяТипа;
                СтрокаЗависимости.Правило = Поле(ПолеПравила, "referenceRuleId", ?(Индекс.Получить(ИмяТипа) = Неопределено, "", Индекс.Получить(ИмяТипа)));
                СтрокаЗависимости.Диагностика = ?(Лев(ИмяТипа, 13) = "Перечисление.", НСтр("ru='Автоматическое сопоставление по машинному имени; отдельное правило не требуется.'"),
                    ?(ПустаяСтрока(СтрокаЗависимости.Правило), НСтр("ru='Потенциальная зависимость. Можно добавить правило По зависимостям.'"), НСтр("ru='Используется существующее правило; политика не изменяется.'")));
            КонецЦикла;
        КонецЦикла;
    КонецЕсли;
    Для Каждого Набор Из Поле(Правило, "datasets") Цикл
        Для Каждого Пара Из Поле(Набор, "referenceMappings", Новый Соответствие) Цикл
            Если Не АктивнаЯвнаяСвязьНабора(Правило, Набор, Пара.Ключ) Тогда Продолжить; КонецЕсли;
            СтрокаЗависимости = Таблица.Добавить(); СтрокаЗависимости.Поле = Поле(Набор, "name") + "." + Пара.Ключ;
            СтрокаЗависимости.Правило = Поле(Пара.Значение, "ruleId"); СтрокаЗависимости.Тип = Поле(ПравилоПоИдентификатору(Правила, СтрокаЗависимости.Правило), "sourceType");
            СтрокаЗависимости.Диагностика = НСтр("ru='Явная виртуальная связь по UUID и целевому правилу.'");
        КонецЦикла;
    КонецЦикла;
    ДополнитьЗависимостиДочернихНаборов(Таблица, Правила, Правило, Индекс);
    КартыПеречислений = ИндексПоПолюРедактора(Поле(Правила, "metadataMappings", Новый Массив), "source");
    ПравилаПоКоду = ИндексПоПолюРедактора(Поле(Правила, "objects"), "ruleId");
    Для Каждого СтрокаЗависимости Из Таблица Цикл
        Если Лев(СтрокаЗависимости.Тип, 13) = "Перечисление." Тогда
            КартаПеречисления = КартыПеречислений.Получить(СтрокаЗависимости.Тип);
            Если КартаПеречисления <> Неопределено Тогда
                СтрокаЗависимости.Правило = ИдентификаторПравилаПеречисления(СтрокаЗависимости.Тип);
                СтрокаЗависимости.ИмяПравила = Поле(КартаПеречисления, "target");
            КонецЕсли;
            СтрокаЗависимости.Состояние = "Перечисление";
        Иначе
            СтрокаЗависимости.Состояние = ?(ПустаяСтрока(СтрокаЗависимости.Правило), "Правило отсутствует", "Настроено");
        КонецЕсли;
        Объект = ПравилаПоКоду.Получить(СтрокаЗависимости.Правило);
        Если Объект <> Неопределено Тогда СтрокаЗависимости.ИмяПравила = Поле(Объект, "targetType"); КонецЕсли;
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ДобавитьЗависимостьМастера(ПравилаJSON, ДокументJSON, ТипЗависимости) Экспорт
    Если Лев(ТипЗависимости, 13) = "Перечисление." Тогда Возврат JSONИзЗначения(СоздатьПравилоМастера(ПравилаJSON, ДокументJSON, ТипЗависимости, ТипЗависимости, СпособДобавленияОбъекта(ТипЗависимости, ТипЗависимости))); КонецЕсли;
    Правила = СоздатьПравилоМастера(ПравилаJSON, ДокументJSON, ТипЗависимости, ТипЗависимости, СпособДобавленияОбъекта(ТипЗависимости, ТипЗависимости));
    Правило = Поле(Правила, "objects")[Поле(Правила, "objects").Количество() - 1]; Правило.Вставить("selection", "fullDependency");
    Возврат JSONИзЗначения(Правила);
КонецФункции
Функция ОператорыОтбораТипаПроекта(ОписаниеJSON) Экспорт
    Результат = СтрРазделить("equal,notEqual,in", ","); Упорядоченный = Истина;
    Типы = Поле(ЗначениеИзJSON(ОписаниеJSON), "types");
    Для Каждого ИмяТипа Из Типы Цикл
        Если СтрРазделить("String,Number,Date", ",").Найти(ИмяТипа) = Неопределено Тогда Упорядоченный = Ложь; КонецЕсли;
    КонецЦикла;
    Если Упорядоченный И Типы.Количество() > 0 Тогда
        Для Каждого Оператор Из СтрРазделить("greater,less,greaterOrEqual,lessOrEqual", ",") Цикл Результат.Добавить(Оператор); КонецЦикла;
    КонецЕсли;
    Возврат Результат;
КонецФункции
Функция ОбщиеПараметрыОтбора(ПравилаJSON, ОписаниеJSON, Оператор) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Описание = ЗначениеИзJSON(ОписаниеJSON); Результат = Новый Массив;
    Для Каждого Параметр Из Поле(Правила, "commonParameters") Цикл
        Если ЕстьПоле(Параметр, "values") <> (Оператор = "in") Тогда Продолжить; КонецЕсли;
        Если СовместимыТипыПроекта(Поле(Параметр, "type"), Описание, Правила) Тогда Результат.Добавить(Поле(Параметр, "name")); КонецЕсли;
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция СписокТиповРедактораПроекта() Экспорт
    Список = Новый СписокЗначений;
    Список.Добавить("String", "Строка"); Список.Добавить("Number", "Число"); Список.Добавить("Boolean", "Булево"); Список.Добавить("Date", "Дата");
    Список.Добавить("Undefined", "Неопределено"); Список.Добавить("Null", "NULL результата запроса"); Список.Добавить("UUID", "Уникальный идентификатор");
    Коллекции = Новый Массив; Коллекции.Добавить(Метаданные.Справочники); Коллекции.Добавить(Метаданные.Документы); Коллекции.Добавить(Метаданные.ПланыВидовХарактеристик); Коллекции.Добавить(Метаданные.ПланыСчетов); Коллекции.Добавить(Метаданные.ПланыВидовРасчета); Коллекции.Добавить(Метаданные.Перечисления);
    Для Каждого Коллекция Из Коллекции Цикл Для Каждого Описание Из Коллекция Цикл Список.Добавить(Описание.ПолноеИмя(), Описание.ПолноеИмя()); КонецЦикла; КонецЦикла;
    Возврат Список;
КонецФункции
Функция НовыйПараметрРедактора(Имя = "") Экспорт
    Возврат Новый Структура("name,type,description", Имя, КодироватьОписаниеТипов(Новый ОписаниеТипов("Строка")), "");
КонецФункции
Функция ПредставлениеОписанияТиповПроекта(Описание) Экспорт
    Имена = Новый Массив;
    Для Каждого Имя Из Поле(Описание, "types") Цикл
        Если Имя = "String" Тогда Имена.Добавить("Строка(" + XMLСтрока(Поле(Поле(Описание, "string"), "length")) + ")");
        ИначеЕсли Имя = "Number" Тогда Имена.Добавить("Число(" + XMLСтрока(Поле(Поле(Описание, "number"), "digits")) + "," + XMLСтрока(Поле(Поле(Описание, "number"), "scale")) + ")");
        ИначеЕсли Имя = "Boolean" Тогда Имена.Добавить("Булево"); ИначеЕсли Имя = "Date" Тогда Имена.Добавить("Дата (" + Поле(Поле(Описание, "date"), "part") + ")");
        Иначе Имена.Добавить(Имя); КонецЕсли;
    КонецЦикла;
    Возврат СтрСоединить(Имена, "; ");
КонецФункции
Функция ПараметрИзФормыПроекта(ИсходныйJSON, Имя, ТипJSON, ЭтоСписок, ЗначенияJSON) Экспорт
    Параметр = ЗначениеИзJSON(ИсходныйJSON);
    Параметр.Вставить("name", Имя); Параметр.Вставить("type", ЗначениеИзJSON(ТипJSON));
    Параметр.Удалить("value"); Параметр.Удалить("values"); Значения = ЗначениеИзJSON(ЗначенияJSON);
    Если Не ЭтоСписок И Значения.Количество() <> 1 Тогда ОшибкаКонтракта("project.parameter", НСтр("ru='Для скалярного параметра требуется ровно одно значение.'")); КонецЕсли;
    Если ЭтоСписок Тогда Параметр.Вставить("values", Значения); Иначе Параметр.Вставить("value", Значения[0]); КонецЕсли;
    ПроверитьУзелСхемы(Параметр, Поле(Поле(ВстроеннаяСхемаКонтрактов(), "$defs"), "commonParameter"), ВстроеннаяСхемаКонтрактов(), "project.parameter");
    ПодготовитьПараметрыЗапросов(Новый Структура("commonParameters", МассивИзОдногоЗначения(Параметр)));
    Возврат JSONИзЗначения(Параметр);
КонецФункции
Функция ОбщиеПараметрыПроекта(ПравилаJSON) Экспорт
    Таблица = ТаблицаТекстаПредпросмотра("Имя,Тип,Представление");
    Для Каждого Параметр Из Поле(ЗначениеИзJSON(ПравилаJSON), "commonParameters") Цикл
        СтрокаПараметра = Таблица.Добавить(); СтрокаПараметра.Имя = Поле(Параметр, "name");
        СтрокаПараметра.Тип = ПредставлениеОписанияТиповПроекта(Поле(Параметр, "type"));
        Значения = Поле(Параметр, "values", Новый Массив);
        Если ЕстьПоле(Параметр, "value") Тогда Значения = МассивИзОдногоЗначения(Поле(Параметр, "value")); КонецЕсли;
        СтрокаПараметра.Представление = ПредставлениеПараметраРедактора(Параметр);
    КонецЦикла; Возврат Таблица;
КонецФункции
Функция ОбщийПараметрПоИмениПроекта(ПравилаJSON, Имя) Экспорт
    Возврат JSONИзЗначения(ОбщийПараметрИзИндекса(ИндексОбщихПараметровРедактора(ЗначениеИзJSON(ПравилаJSON)), Имя));
КонецФункции
Функция ИндексОбщихПараметровРедактора(Правила)
    Индекс = Новый Соответствие;
    Для Каждого Параметр Из Поле(Правила, "commonParameters") Цикл
        Имя = Поле(Параметр, "name");
        Если Индекс.Получить(Имя) = Неопределено Тогда Индекс.Вставить(Имя, Параметр); КонецЕсли;
    КонецЦикла;
    Возврат Индекс;
КонецФункции
Функция ОбщийПараметрИзИндекса(Индекс, Имя)
    Параметр = Индекс.Получить(Имя);
    Если Параметр = Неопределено Тогда ОшибкаКонтракта("project.parameter", НСтр("ru='Общий параметр не найден.'")); КонецЕсли;
    Возврат Параметр;
КонецФункции
Функция ИзменитьОбщийПараметрПроекта(ПравилаJSON, СтароеИмя, ПараметрJSON) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Параметр = ЗначениеИзJSON(ПараметрJSON); Имя = Поле(Параметр, "name");
    Для Каждого Существующий Из Поле(Правила, "commonParameters") Цикл
        Если Поле(Существующий, "name") = Имя И Имя <> СтароеИмя Тогда ОшибкаКонтракта("project.parameter", НСтр("ru='Параметр с таким именем уже есть.'")); КонецЕсли;
    КонецЦикла;
    Если Не ПустаяСтрока(СтароеИмя) И Имя <> СтароеИмя Тогда ОшибкаКонтракта("project.parameter", НСтр("ru='Переименование общего параметра может нарушить привязки и заблокировано. Создайте новый параметр явно.'")); КонецЕсли;
    Найдено = Ложь;
    Для Индекс = 0 По Поле(Правила, "commonParameters").Количество() - 1 Цикл
        Если Поле(Поле(Правила, "commonParameters")[Индекс], "name") = СтароеИмя Тогда Поле(Правила, "commonParameters")[Индекс] = Параметр; Найдено = Истина; КонецЕсли;
    КонецЦикла;
    Если Не Найдено Тогда Поле(Правила, "commonParameters").Добавить(Параметр); КонецЕсли;
    ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Функция ИдентификаторПравилаПеречисления(ТипИсточника) Экспорт
    Возврат "enum:" + ТипИсточника;
КонецФункции
Функция ЭтоПравилоПеречисления(Идентификатор) Экспорт
    Возврат Лев(Идентификатор, 5) = "enum:";
КонецФункции
Функция ПрименитьНамерениеПереносаКонстанты(ПравилаJSON, Идентификатор) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Если Не ЭтоИмяКонстанты(Поле(Правило, "sourceType", "")) Тогда ОшибкаКонтракта("constant.rule", НСтр("ru='Выбрано не правило константы.'")); КонецЕсли;
    Для Каждого Набор Из Поле(Правило, "datasets") Цикл
        Если Поле(Набор, "provider") = "query" Тогда ОшибкаКонтракта("constant.query", НСтр("ru='Query-константа не заменяется фактическим значением. Создайте новое обычное правило и явно исключите прежнее после проверки.'")); КонецЕсли;
    КонецЦикла;
    Эталон = ПравилоКонстантыОбмена(Поле(Правило, "sourceType"));
    Для Каждого Имя Из СтрРазделить("selection,writeMode,preserveSourceUuid,fields,matchKeys,datasets", ",") Цикл Правило.Вставить(Имя, Поле(Эталон, Имя)); КонецЦикла;
    Правило.Удалить("filters"); Правило.Удалить("useExchangeLoading"); Правило.Удалить("codeNumberPolicy");
    ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Функция ПараПеречисленийПроекта(Правила, Идентификатор) Экспорт
    Источник = Сред(Идентификатор, 6);
    Для Каждого Карта Из Поле(Правила, "metadataMappings", Новый Массив) Цикл
        Если Поле(Карта, "source") = Источник Тогда Возврат Карта; КонецЕсли;
    КонецЦикла;
    ОшибкаКонтракта("enum.rule", НСтр("ru='Правило соответствия перечислений отсутствует.'"));
КонецФункции
Функция СоздатьПравилоПеречисленияПроекта(Правила, Документ, Источник, Приемник) Экспорт
    Если Лев(Источник, 13) <> "Перечисление." Или Лев(Приемник, 13) <> "Перечисление." Тогда
        ОшибкаКонтракта("enum.kind", НСтр("ru='Выберите перечисление источника и перечисление приёмника.'"));
    КонецЕсли;
    Описание = Метаданные.НайтиПоПолномуИмени(Источник);
    Если Описание = Неопределено Тогда ОшибкаКонтракта("enum.source", НСтр("ru='Перечисление источника отсутствует.'")); КонецЕсли;
    Цель = КонтрактОбъектаПроекта(Документ, Приемник);
    Если Поле(Цель, "kind") <> "Enum" Тогда ОшибкаКонтракта("enum.target", НСтр("ru='Целевой объект не является перечислением.'")); КонецЕсли;
    Карты = Поле(Правила, "metadataMappings", Новый Массив);
    Для Каждого Карта Из Карты Цикл
        Если Поле(Карта, "source") = Источник Тогда ОшибкаКонтракта("enum.duplicate", НСтр("ru='Соответствие этого типа уже настроено. Откройте существующее правило.'")); КонецЕсли;
    КонецЦикла;
    Карты.Добавить(Новый Структура("source,target", Источник, Приемник)); Правила.Вставить("metadataMappings", Карты);
    Значения = Поле(Правила, "enumMappings", Новый Массив);
    Для Каждого ЗначениеПеречисления Из Описание.ЗначенияПеречисления Цикл
        Если Поле(Цель, "enumValues", Новый Массив).Найти(ЗначениеПеречисления.Имя) <> Неопределено Тогда
            Значения.Добавить(Новый Структура("sourceType,sourceValue,targetType,targetValue", Источник, ЗначениеПеречисления.Имя, Приемник, ЗначениеПеречисления.Имя));
        КонецЕсли;
    КонецЦикла;
    Правила.Вставить("enumMappings", Значения); ВключитьЦельВПравилаПроекта(Правила, Документ, Приемник);
    Возврат Правила;
КонецФункции
Функция СоответствияПеречисленияПроекта(ПравилаJSON, Идентификатор) Экспорт
    Правила = ПравилаРедактораИзJSON(ПравилаJSON); ПараТипов = ПараПеречисленийПроекта(Правила, Идентификатор);
    Таблица = ТаблицаТекстаПредпросмотра("Источник,Приемник");
    Описание = Метаданные.НайтиПоПолномуИмени(Поле(ПараТипов, "source"));
    Если Описание <> Неопределено Тогда
        Для Каждого ЗначениеПеречисления Из Описание.ЗначенияПеречисления Цикл
            СтрокаЗначения = Таблица.Добавить(); СтрокаЗначения.Источник = ЗначениеПеречисления.Имя;
        КонецЦикла;
    КонецЕсли;
    Для Каждого Карта Из Поле(Правила, "enumMappings", Новый Массив) Цикл
        Если Поле(Карта, "sourceType") <> Поле(ПараТипов, "source") Тогда Продолжить; КонецЕсли;
        СтрокаЗначения = Таблица.Найти(Поле(Карта, "sourceValue"), "Источник");
        Если СтрокаЗначения = Неопределено Тогда СтрокаЗначения = Таблица.Добавить(); СтрокаЗначения.Источник = Поле(Карта, "sourceValue"); КонецЕсли;
        СтрокаЗначения.Приемник = Поле(Карта, "targetValue");
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ПрименитьСоответствияПеречисления(ПравилаJSON, Идентификатор, Таблица) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); ПараТипов = ПараПеречисленийПроекта(Правила, Идентификатор); Значения = Новый Массив;
    Для Каждого Карта Из Поле(Правила, "enumMappings", Новый Массив) Цикл
        Если Поле(Карта, "sourceType") <> Поле(ПараТипов, "source") Тогда Значения.Добавить(Карта); КонецЕсли;
    КонецЦикла;
    Имена = Новый Соответствие;
    Для Каждого СтрокаЗначения Из Таблица Цикл
        ДобавитьУникальныйКлюч(Имена, СтрокаЗначения.Источник, "enum.duplicate");
        Если ПустаяСтрока(СтрокаЗначения.Приемник) Тогда Продолжить; КонецЕсли;
        Значения.Добавить(Новый Структура("sourceType,sourceValue,targetType,targetValue", Поле(ПараТипов, "source"), СтрокаЗначения.Источник, Поле(ПараТипов, "target"), СтрокаЗначения.Приемник));
    КонецЦикла;
    Правила.Вставить("enumMappings", Значения); ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Функция ИзменитьЦельПеречисления(ПравилаJSON, Идентификатор, ИмяЦели, ДокументJSON) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Документ = СхемаРедактораИзJSON(ДокументJSON);
    Если Лев(ИмяЦели, 13) <> "Перечисление." Тогда ОшибкаКонтракта("enum.target", НСтр("ru='Целью должно быть перечисление.'")); КонецЕсли;
    КонтрактОбъектаПроекта(Документ, ИмяЦели); ПараТипов = ПараПеречисленийПроекта(Правила, Идентификатор); ПараТипов.Вставить("target", ИмяЦели);
    Для Каждого Карта Из Поле(Правила, "enumMappings", Новый Массив) Цикл
        Если Поле(Карта, "sourceType") = Поле(ПараТипов, "source") Тогда Карта.Вставить("targetType", ИмяЦели); КонецЕсли;
    КонецЦикла;
    АктуализироватьСхемуПравилПроекта(Правила, Документ); ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Процедура ПроверитьФактическоеПеречисление(Узел, Правила)
    Вид = Поле(Узел, "kind"); Источник = Поле(Узел, "type", "");
    Если Вид <> "Enum" И Не (Вид = "EmptyRef" И Лев(Источник, 13) = "Перечисление.") Тогда Возврат; КонецЕсли;
    Цель = "";
    Для Каждого Карта Из Поле(Правила, "metadataMappings", Новый Массив) Цикл
        Если Поле(Карта, "source") = Источник Тогда
            Если Не ПустаяСтрока(Цель) И Цель <> Поле(Карта, "target") Тогда ОшибкаКонтракта("enum.type.conflict", НСтр("ru='Противоречивое соответствие типов перечисления.'")); КонецЕсли;
            Цель = Поле(Карта, "target");
        КонецЕсли;
    КонецЦикла;
    ЯвноеСоответствие054 = Не ПустаяСтрока(Цель);
    Если ПустаяСтрока(Цель) Тогда Цель = Источник; КонецЕсли;
    Если Лев(Цель, 13) <> "Перечисление." Тогда ОшибкаКонтракта("enum.type.missing", НСтр("ru='Цель перечисления должна быть перечислением: '") + Источник); КонецЕсли;
    ОписаниеЦели = НайтиКонтрактЦелиЗапроса(Правила, Цель);
    Если Вид = "EmptyRef" Тогда Возврат; КонецЕсли;
    ИмяЦели = "";
    Для Каждого Карта Из Поле(Правила, "enumMappings", Новый Массив) Цикл
        Если Поле(Карта, "sourceType") <> Источник Или Поле(Карта, "sourceValue") <> Поле(Узел, "name") Тогда Продолжить; КонецЕсли;
        Если Поле(Карта, "targetType") <> Цель Или (Не ПустаяСтрока(ИмяЦели) И ИмяЦели <> Поле(Карта, "targetValue")) Тогда ОшибкаКонтракта("enum.value.conflict", НСтр("ru='Противоречивое соответствие значения перечисления.'")); КонецЕсли;
        ИмяЦели = Поле(Карта, "targetValue");
    КонецЦикла;
    Если ПустаяСтрока(ИмяЦели) Тогда
        Если ЯвноеСоответствие054 Тогда ОшибкаКонтракта("enum.value.missing", НСтр("ru='В явном правиле не задано соответствие фактически используемого значения: '") + Источник + "." + Поле(Узел, "name")); КонецЕсли;
        ИмяЦели = Поле(Узел, "name");
    КонецЕсли;
    Если Поле(ОписаниеЦели, "enumValues", Новый Массив).Найти(ИмяЦели) = Неопределено Тогда ОшибкаКонтракта("enum.value.target", НСтр("ru='Целевое значение перечисления отсутствует в схеме приёмника.'")); КонецЕсли;
КонецПроцедуры
Процедура ПроверитьСоответствияПеречислений(Правила, Документ, Диагностика, ПроверяемыеПравила = Неопределено)
    Типы = Новый Соответствие; Значения = Новый Соответствие;
    Для Каждого Карта Из Поле(Правила, "metadataMappings", Новый Массив) Цикл
        Источник = Поле(Карта, "source"); Если Лев(Источник, 13) <> "Перечисление." Тогда Продолжить; КонецЕсли;
        Идентификатор = ИдентификаторПравилаПеречисления(Источник);
        Если ПроверяемыеПравила <> Неопределено И Не ЕстьПоле(ПроверяемыеПравила, Идентификатор) Тогда Продолжить; КонецЕсли;
        Попытка
            ДобавитьУникальныйКлюч(Типы, Источник, "enum.type.duplicate");
            Описание = Метаданные.НайтиПоПолномуИмени(Источник);
            Если Описание = Неопределено Тогда ОшибкаКонтракта("enum.source", НСтр("ru='Перечисление источника отсутствует.'")); КонецЕсли;
            Цель = КонтрактОбъектаПроекта(Документ, Поле(Карта, "target"));
            Если Поле(Цель, "kind") <> "Enum" Тогда ОшибкаКонтракта("enum.target", НСтр("ru='Несовместимый вид целевого перечисления.'")); КонецЕсли;
            Для Каждого ЗначениеПеречисления Из Описание.ЗначенияПеречисления Цикл
                Найдено = Ложь;
                Для Каждого СоответствиеЗначения Из Поле(Правила, "enumMappings", Новый Массив) Цикл
                    Если Поле(СоответствиеЗначения, "sourceType") = Источник И Поле(СоответствиеЗначения, "sourceValue") = ЗначениеПеречисления.Имя Тогда Найдено = Истина; КонецЕсли;
                КонецЦикла;
                Если Не Найдено Тогда ДобавитьДиагностикуПравил(Диагностика, Идентификатор, ЗначениеПеречисления.Имя, "enum.incomplete", НСтр("ru='В явном правиле не заполнено соответствие значения; его фактическое использование заблокирует подготовку.'"), "Предупреждение"); КонецЕсли;
            КонецЦикла;
        Исключение ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "metadataMappings", "enum.type.invalid", ОписаниеОшибки()); КонецПопытки;
    КонецЦикла;
    Для Каждого Карта Из Поле(Правила, "enumMappings", Новый Массив) Цикл
        Источник = Поле(Карта, "sourceType"); Идентификатор = ИдентификаторПравилаПеречисления(Источник);
        Если ПроверяемыеПравила <> Неопределено И Не ЕстьПоле(ПроверяемыеПравила, Идентификатор) Тогда Продолжить; КонецЕсли;
        Попытка
            ДобавитьУникальныйКлюч(Значения, КаноническийКлюч(Новый Структура("type,name", Источник, Поле(Карта, "sourceValue"))), "enum.value.duplicate");
            Описание = Метаданные.НайтиПоПолномуИмени(Источник);
            Если Описание = Неопределено Тогда ОшибкаКонтракта("enum.source", НСтр("ru='Перечисление источника отсутствует.'")); КонецЕсли;
            Если Описание.ЗначенияПеречисления.Найти(Поле(Карта, "sourceValue")) = Неопределено Тогда ОшибкаКонтракта("enum.source.value", НСтр("ru='Исходное значение удалено или переименовано.'")); КонецЕсли;
            Цель = КонтрактОбъектаПроекта(Документ, Поле(Карта, "targetType"));
            Если Поле(Цель, "enumValues", Новый Массив).Найти(Поле(Карта, "targetValue")) = Неопределено Тогда ОшибкаКонтракта("enum.target.value", НСтр("ru='Целевое значение удалено или переименовано.'")); КонецЕсли;
            ПараТипов = ПараПеречисленийПроекта(Правила, Идентификатор);
            Если Поле(ПараТипов, "target") <> Поле(Карта, "targetType") Тогда ОшибкаКонтракта("enum.type.conflict", НСтр("ru='Тип значения противоречит соответствию перечислений.'")); КонецЕсли;
        Исключение ДобавитьДиагностикуПравил(Диагностика, Идентификатор, Поле(Карта, "sourceValue"), "enum.value.invalid", ОписаниеОшибки()); КонецПопытки;
    КонецЦикла;
КонецПроцедуры
Функция ПроверитьПравилаПроекта(Корень, ИмяНабора, ПравилаJSON, ПроверяемыеПравила = Неопределено, ПолнаяПроверкаСхемы = Истина, Диагностика = Неопределено, Замеры = Неопределено, КонтекстМетаданных = Неопределено) Экспорт
    Если Диагностика = Неопределено Тогда Диагностика = ПустаяДиагностикаПроекта(); КонецЕсли;
    Правила = ЗначениеИзJSON(ПравилаJSON); ПроверитьКонтракт("rules", Правила);
    Источник = ИсточникПроекта(Корень); Приемник = Поле(Правила, "targetParticipantId");
    Если Источник = Неопределено Тогда ОшибкаКонтракта("project.source", НСтр("ru='В проекте отсутствует источник.'")); КонецЕсли;
    ПроверитьНаправление(Правила, Поле(Источник, "participantId"), Приемник);
    Документ = ПоследняяСхемаПроекта(Корень, Приемник);
    Если Документ = Неопределено Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Без схемы приёмника подготовка запрещена.'")); КонецЕсли;
    Если КонтекстМетаданных <> Неопределено Тогда
        КонтекстМетаданных.Вставить("rulesTotal", Поле(Правила, "objects").Количество());
        Документ.Вставить("preparationProbe", КонтекстМетаданных);
        Нужные = Новый Соответствие;
        Для Каждого Описание Из Поле(Поле(Правила, "targetSchema"), "objects", Новый Массив) Цикл Нужные.Вставить(Поле(Описание, "name"), Истина); КонецЦикла;
        Документ.Вставить("requiredObjects", Нужные);
        Документ.Вставить("loadedObjects", Новый Соответствие);
    КонецЕсли;
    Если ПолнаяПроверкаСхемы И ЕстьПоле(Документ, "storageFormat") Тогда ПроверитьИдентичностьРедакцииСхемы(Документ); КонецЕсли;
    Если КонтекстМетаданных <> Неопределено Тогда КонтекстМетаданных.Вставить("document", Документ); КонецЕсли;
    ОбщиеПараметры = Новый Соответствие;
    Попытка ОбщиеПараметры = ПодготовитьПараметрыЗапросов(Правила, Ложь);
    Исключение ДобавитьДиагностикуПравил(Диагностика, "", "commonParameters", "parameters", ОписаниеОшибки()); КонецПопытки;
    ПроверитьСоответствияПеречислений(Правила, Документ, Диагностика, ПроверяемыеПравила);
    ИндексРеальных = Новый Соответствие;
    КэшЦелей = Новый Соответствие;
    Для Каждого Проверяемое Из Поле(Правила, "objects") Цикл
        Если Поле(Поле(Проверяемое, "identity"), "kind") = "virtual" Тогда Продолжить; КонецЕсли;
        ИмяТипа = Поле(Проверяемое, "sourceType");
        ИндексРеальных.Вставить(ИмяТипа, Истина);
    КонецЦикла;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        КонтрольПрогрессаМетаданных(Документ);
        НачалоПравила = ТекущаяУниверсальнаяДатаВМиллисекундах();
        Идентификатор = Поле(Правило, "ruleId");
        Если Замеры <> Неопределено Тогда Замеры.Вставить("currentRule", Идентификатор); Замеры.Вставить("currentPath", ""); КонецЕсли;
        Если ПроверяемыеПравила <> Неопределено И Не ЕстьПоле(ПроверяемыеПравила, Идентификатор) Тогда Продолжить; КонецЕсли;
        Если Лев(Поле(Правило, "targetType"), 9) = "Документ." Тогда
            Попытка ПроверитьРежимДокументаNext(Правило);
            Исключение ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "useExchangeLoading", "document.loading", ОписаниеОшибки()); КонецПопытки;
        КонецЕсли;
        Если ПроверяемыеПравила <> Неопределено И Не ЕстьПоле(ПроверяемыеПравила, Идентификатор) Тогда Продолжить; КонецЕсли;
        Цель = Неопределено; СхемаИсточника = Неопределено;
        Виртуальное = Поле(Поле(Правило, "identity"), "kind") = "virtual";
        Если ЭтоИмяКонстанты(Поле(Правило, "sourceType", "")) Тогда
            НаборыКонстанты = Поле(Правило, "datasets"); ПоляКонстанты = Поле(Правило, "fields");
            Если Поле(Правило, "selection") <> "explicit" Или Поле(Правило, "writeMode") <> "updateOnly"
                Или НаборыКонстанты.Количество() <> 1 Или Поле(НаборыКонстанты[0], "provider") <> "auto"
                Или ПоляКонстанты.Количество() <> 1 Или Не Поле(ПоляКонстанты[0], "export") Или Не Поле(ПоляКонстанты[0], "write")
                Или Поле(ПоляКонстанты[0], "emptyPolicy", "") <> "clear" Тогда
                ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "constant", "constant.intent", НСтр("ru='Прежняя настройка константы отличается от фиксированного переноса значения. Явно примените правило константы; query-константа автоматически не заменяется.'"));
            КонецЕсли;
        КонецЕсли;
        Попытка
            Цель = КэшЦелей.Получить(Поле(Правило, "targetType"));
            Если Цель = Неопределено Тогда Цель = КонтрактОбъектаПроекта(Документ, Поле(Правило, "targetType")); КэшЦелей.Вставить(Поле(Правило, "targetType"), Цель); КонецЕсли;
        Исключение ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "targetType", "target.missing", ОписаниеОшибки()); КонецПопытки;
        Если Виртуальное Тогда СхемаИсточника = Цель;
        Иначе
            Попытка
                СхемаИсточника = ОписаниеОбъектаСхемыЦели(Поле(Правило, "sourceType"));

                ИндексРеальных.Вставить(Поле(Правило, "sourceType"), Истина);
            Исключение ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "sourceType", "source.invalid", ОписаниеОшибки()); КонецПопытки;
        КонецЕсли;
        Если Цель <> Неопределено И СхемаИсточника <> Неопределено Тогда
            Если Поле(Поле(Правило, "identity"), "kind") = "sourceReference" Тогда
                Для Каждого ОписаниеСтандартного Из Поле(СхемаИсточника, "fields") Цикл
                    Если Не Поле(ОписаниеСтандартного, "standard", Ложь) Тогда Продолжить; КонецЕсли;
                    ИмяСтандартного = Поле(ОписаниеСтандартного, "name"); НайденоСтандартное = Ложь;
                    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
                        Если Поле(ПолеПравила, "source") = ИмяСтандартного И Поле(ПолеПравила, "export") Тогда НайденоСтандартное = Истина; КонецЕсли;
                    КонецЦикла;
                    QueryШапка = QueryШапкаПравила(Правило);
                    Если QueryШапка <> Неопределено И (ЕстьПоле(QueryШапка, "resultDescription") Или ЭтоМежвидовойЗапросПравила(Правило)) Тогда Продолжить; КонецЕсли;
                    Если Не НайденоСтандартное Тогда ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "fields." + ИмяСтандартного, "standard.required", НСтр("ru='Передача обязательного стандартного поля отключена или поле исключено.'")); КонецЕсли;
                КонецЦикла;
            КонецЕсли;
            Попытка
                Если QueryШапкаПравила(Правило) = Неопределено И (Поле(СхемаИсточника, "kind") <> Поле(Цель, "kind") Или Поле(СхемаИсточника, "hierarchy") <> Поле(Цель, "hierarchy")) Тогда ОшибкаКонтракта("rules.kind", НСтр("ru='Вид объекта или иерархия несовместимы.'")); КонецЕсли;
                Если QueryШапкаПравила(Правило) = Неопределено Тогда
                Если Поле(СхемаИсточника, "ownerTypes").Количество() <> Поле(Цель, "ownerTypes").Количество() Тогда ОшибкаКонтракта("rules.owner", НСтр("ru='Состав владельцев несовместим.'")); КонецЕсли;
                Для Каждого Владелец Из Поле(СхемаИсточника, "ownerTypes") Цикл
                    Если Поле(Цель, "ownerTypes").Найти(ТипПриемникаПоКарте(Владелец, Правила)) = Неопределено Тогда ОшибкаКонтракта("rules.owner", НСтр("ru='Тип владельца отсутствует у приёмника.'")); КонецЕсли;
                КонецЦикла;
                КонецЕсли;
            Исключение ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "targetType", "type.incompatible", ОписаниеОшибки()); КонецПопытки;
            Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
                Если Не АктивноПолеПравилаПакета(ПолеПравила, Правило) Тогда Продолжить; КонецЕсли;
                Имя = Поле(ПолеПравила, "source");
                Попытка
                    Если Имя = "UUID" Тогда ОшибкаКонтракта("rules.uuid", НСтр("ru='UUID является служебным идентификатором, а не записываемым реквизитом.'")); КонецЕсли;
                    Целевое = ОписаниеПоляСхемы(Цель, Поле(ПолеПравила, "target"));
                    Если Поле(ПолеПравила, "write") И Поле(Целевое, "readOnly") Тогда ОшибкаКонтракта("rules.readonly", НСтр("ru='Служебное поле нельзя записывать обычным назначением.'")); КонецЕсли;
                    Если Не Виртуальное Тогда
                        Исходное = ИсходноеОписаниеПоляПравила(Правило, Имя, СхемаИсточника, Правила);
                        Если QueryШапкаПравила(Правило) <> Неопределено Тогда Исходное.Вставить("type", ОписаниеКолонкиДляЦелевогоПоля(Поле(Исходное, "type"), Поле(Целевое, "type"))); КонецЕсли;
                        ПроверитьСовместимостьТиповПредпросмотра(ПеренестиОписаниеТиповДляЦели(Поле(Исходное, "type"), Поле(Целевое, "type"), Правила, Поле(ПолеПравила, "referenceRuleId", "")), Поле(Целевое, "type"));
                    КонецЕсли;
                Исключение ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "fields." + Имя, "field.invalid", ОписаниеОшибки()); КонецПопытки;
            КонецЦикла;
        КонецЕсли;
        Для Каждого Ключ Из Поле(Правило, "matchKeys") Цикл
            Имена = Новый Соответствие;
            Для Каждого Имя Из Ключ Цикл
                Попытка
                    ДобавитьУникальныйКлюч(Имена, Имя, "rules.key"); Найдено = Ложь;
                    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
                        Если Поле(ПолеПравила, "source") = Имя Тогда Найдено = Поле(ПолеПравила, "export"); КонецЕсли;
                    КонецЦикла;
                    Если Не Найдено Тогда ОшибкаКонтракта("rules.key", НСтр("ru='Компонент ключа отсутствует или его передача отключена.'")); КонецЕсли;
                Исключение ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "matchKeys." + Имя, "key.invalid", ОписаниеОшибки()); КонецПопытки;
            КонецЦикла;
        КонецЦикла;
        Для Каждого Отбор Из Поле(Правило, "filters", Новый Массив) Цикл
            Попытка
                Значения = ЗначенияОтбораПравил(Отбор, Правила);
                ПроверитьЗначенияОтбораПравила(Правило, Отбор, Значения);
            Исключение ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "filters." + Поле(Отбор, "field"), "filter.invalid", ОписаниеОшибки()); КонецПопытки;
        КонецЦикла;
        Для Каждого Набор Из Поле(Правило, "datasets") Цикл
            Если Замеры <> Неопределено Тогда Замеры.Вставить("currentPath", Поле(Набор, "name")); КонецЕсли;
            НачалоНабора = ТекущаяУниверсальнаяДатаВМиллисекундах();
            Попытка
                Если Поле(Набор, "completeness") = "absent" Тогда Продолжить; КонецЕсли;
                ПроверитьСтатическийКонтрактНабора(Правила, Правило, Набор);
                Если Поле(Набор, "provider") = "query" Тогда
                    СвязатьПараметрыЗапроса(Набор, ОбщиеПараметры, Ложь);
                    Если Поле(Правило, "filters", Новый Массив).Количество() > 0 И Поле(Набор, "role") = "header" Тогда ОшибкаКонтракта("rules.filters", НСтр("ru='Обычные отборы не накладываются поверх запроса. Используйте параметры запроса.'")); КонецЕсли;
                ИначеЕсли СхемаИсточника <> Неопределено Тогда
                    Если Поле(Набор, "role") = "header" Тогда
                        ПроверитьАвтоматическийВидКорня(Поле(Правило, "sourceType"));
                        Эффективные = ЭффективныеПравилаОтборов(Правила); ЭффективноеПравило = ПравилоПоИдентификатору(Эффективные, Идентификатор);
                        ЗапросПорцииАвтовыгрузки(ЭффективноеПравило, Неопределено, 1, Неопределено, Истина, Ложь, Ложь);
                    ИначеЕсли Поле(Набор, "role") = "tablePart" Тогда КартаПолейАвтоматическойТЧ(Правило, Набор);
                    ИначеЕсли Поле(Набор, "role") = "registerSet" Тогда ОписаниеАвтоматическогоРБ(Правило, Набор);
                    ИначеЕсли Поле(Набор, "role") <> "constant" Тогда ОшибкаКонтракта("rules.adapter", НСтр("ru='Автоматический дочерний адаптер не реализован; настройте запрос.'")); КонецЕсли;
                КонецЕсли;
            Исключение ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "datasets." + Поле(Набор, "name"), "dataset.invalid", ОписаниеОшибки()); КонецПопытки;
            Если Замеры <> Неопределено Тогда УчестьЗамерПодготовки(Замеры, "staticDataset", НачалоНабора, Идентификатор, Поле(Набор, "name")); КонецЕсли;
        КонецЦикла;
        Если Цель <> Неопределено Тогда
            Попытка
                Для Каждого Зависимость Из ЗависимостиПравилаИзДокумента(Правила, Правило, Цель) Цикл
                    Если ПустаяСтрока(Зависимость.Правило) И Лев(Зависимость.Тип, 13) <> "Перечисление." Тогда ДобавитьДиагностикуПравил(Диагностика, Идентификатор, Зависимость.Поле, "dependency.potential", НСтр("ru='Нет правила потенциальной зависимости. Фактическая непустая ссылка заблокирует подготовку.'"), "Предупреждение"); КонецЕсли;
                КонецЦикла;
            Исключение ДобавитьДиагностикуПравил(Диагностика, Идентификатор, "dependencies", "dependency.invalid", ОписаниеОшибки()); КонецПопытки;
        КонецЕсли;
        Если Замеры <> Неопределено Тогда УчестьЗамерПодготовки(Замеры, "staticRule", НачалоПравила, Идентификатор); КонецЕсли;
    КонецЦикла;
    Документ.Удалить("preparationProbe"); Документ.Удалить("requiredObjects");
    Возврат Диагностика;
КонецФункции
Процедура ДобавитьДиагностикуПравил(Таблица, Идентификатор, Путь, Код, Описание, Уровень = "Ошибка")
    Если Таблица.Колонки.Найти("Код") = Неопределено Тогда Таблица.Колонки.Добавить("Код", Новый ОписаниеТипов("Строка")); КонецЕсли;
    СтрокаДиагностики = Таблица.Добавить(); СтрокаДиагностики.Правило = Идентификатор;
    СтрокаДиагностики.Поле = Путь; СтрокаДиагностики.Код = Код;
    СтрокаДиагностики.Уровень = Уровень; СтрокаДиагностики.Описание = Описание;
    СтрокаДиагностики.Фаза = "Статика"; СтрокаДиагностики.Количество = "1";
КонецПроцедуры
Процедура ПроверитьЗначенияОтбораПравила(Правило, Отбор, Значения)
    Копия = КопияДокументаПроекта(Правило); КопияОтбора = КопияДокументаПроекта(Отбор);
    КопияОтбора.Удалить("commonName"); КопияОтбора.Вставить("values", Значения);
    Копия.Вставить("filters", МассивИзОдногоЗначения(КопияОтбора));
    ЗапросПорцииАвтовыгрузки(Копия, Неопределено, 1, Неопределено, Истина, Ложь, Ложь);
КонецПроцедуры
Функция КонтекстПодготовкиПроекта(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, РазмерПорции, РазмерЧасти, ПровереннаяСхема = Неопределено, ПроверенныеРедакции = Неопределено) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Приемник = Поле(Правила, "targetParticipantId"); Источник = Поле(Правила, "sourceParticipantId");
    Проект = ОткрытьПроектОбмена(Корень); ПрофильИсточника = ИсточникПроекта(Корень);
    ПрофильПриемника = ПрочитатьФайлКонтракта("profile", ПутьВПроекте(Корень, СегментыПутиПроекта("Profiles/Targets/" + ПроверенныйUUIDПроекта(Приемник) + ".json")));
    Если ПрофильИсточника = Неопределено Или Поле(ПрофильПриемника, "participantId") <> Приемник Тогда ОшибкаКонтракта("project.participants", НСтр("ru='Профили участников изменены или отсутствуют.'")); КонецЕсли;
    ПроверитьНаправление(Правила, Поле(ПрофильИсточника, "participantId"), Поле(ПрофильПриемника, "participantId"));
    Последняя = ПоследняяРедакцияПравилПроекта(Корень, Приемник, ИмяНабора, ПроверенныеРедакции);
    Если Последняя = Неопределено Или Не РавныЗначенияКонтракта(Последняя, Правила) Тогда ОшибкаКонтракта("project.unsaved", НСтр("ru='Перед подготовкой сохраните текущую редакцию правил. Если файл изменён другим сеансом, откройте его заново.'")); КонецЕсли;
    ПроверенноеИмяПроекта(ИмяПакета);
    Путь = ПутьВПроекте(Корень, СегментыПутиПроекта("Packages/" + Приемник + "/" + ИмяПакета + ".exchange.zip"));
    ФайлПакета = Новый Файл(Путь);
    Если ФайлПакета.Существует() Тогда ОшибкаКонтракта("project.package", НСтр("ru='Имя пакета уже занято. Пакеты не перезаписываются; задайте новое имя.'")); КонецЕсли;
    Схема = Неопределено;
    Если ПровереннаяСхема <> Неопределено Тогда Схема = ПровереннаяСхема; Иначе Схема = ПоследняяСхемаПроекта(Корень, Приемник); КонецЕсли;
    Если Схема = Неопределено Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Отсутствует схема приёмника.'")); КонецЕсли;
    Контекст = Новый Структура("root,rulesName,rules,schema,output,batchSize,partLimit", КореньКаталогаПроекта(Корень), ИмяНабора, Правила, Схема, Путь, РазмерПорции, РазмерЧасти);
    Контекст.Вставить("project", Проект.passport); Контекст.Вставить("sourceProfile", ПрофильИсточника); Контекст.Вставить("targetProfile", ПрофильПриемника);
    Возврат Контекст;
КонецФункции
Функция ИнициализироватьПодготовкуПроекта(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, РазмерПорции, РазмерЧасти, КаталогЗадания, КаналПодготовки = Неопределено, ПроверенныеРедакции = Неопределено)
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Ядро = Новый Структура("phase,message,startedAt,objects,parts,pending,pendingIndex,errorCount", "failed", "", ТекущаяУниверсальнаяДата(), 0, Новый Массив, Новый Массив, 0, 0);
    Задание = Новый Структура("core,staticDiagnostics", Ядро, "[]");
    ПодключитьТехническиеЗамеры(Ядро);
    Диагностика = ПустаяДиагностикаПроекта();
    Если ПроверенныеРедакции = Неопределено Тогда ПроверенныеРедакции = Новый Соответствие; КонецЕсли;
    Попытка
        Этап = ТекущаяУниверсальнаяДатаВМиллисекундах();
        ПроверитьСохраненнуюРедакциюПодготовки(Корень, ИмяНабора, ПравилаJSON, ПроверенныеРедакции);
        УчестьЗамерПодготовки(Ядро, "savedRevision", Этап);
        Этап = ТекущаяУниверсальнаяДатаВМиллисекундах();
        МетаданныеПодготовки = Новый Структура("channel,core,lastAt", КаналПодготовки, Ядро, 0);
        ПроверитьПравилаПроекта(Корень, ИмяНабора, ПравилаJSON, Неопределено, Истина, Диагностика, Ядро, МетаданныеПодготовки);
        УчестьЗамерПодготовки(Ядро, "staticValidation", Этап);
        Ядро.Вставить("currentRule", ""); Ядро.Вставить("currentPath", "");
        Для Каждого СтрокаДиагностики Из Диагностика Цикл
            Если СтрокаДиагностики.Уровень = "Ошибка" Тогда Ядро.errorCount = Ядро.errorCount + 1; КонецЕсли;
        КонецЦикла;
        Если Ядро.errorCount > 0 Тогда
            Ядро.phase = "failed";
            Ядро.message = НСтр("ru='Подготовка заблокирована статическими ошибками. Откройте таблицу диагностики.'");
        Иначе
            Этап = ТекущаяУниверсальнаяДатаВМиллисекундах();
            Контекст = КонтекстПодготовкиПроекта(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, РазмерПорции, РазмерЧасти,
                МетаданныеПодготовки.document, ПроверенныеРедакции);
            УчестьЗамерПодготовки(Ядро, "context", Этап);
            ФайлНазначения = Новый Файл(Контекст.output); СоздатьКаталог(ФайлНазначения.Путь);
            ЭффективныеПравила = ЭффективныеПравилаОтборов(Контекст.rules);
            АктуализироватьСхемуПравилПроекта(ЭффективныеПравила, Контекст.schema);
            Этап = ТекущаяУниверсальнаяДатаВМиллисекундах();
            РабочееЯдро = НачатьАвтовыгрузку(JSONИзЗначения(ЭффективныеПравила), Поле(Контекст.rules, "sourceParticipantId"), Поле(Контекст.rules, "targetParticipantId"), Контекст.output, РазмерПорции, РазмерЧасти, КаталогЗадания);
            Если КаналПодготовки <> Неопределено И КаналПодготовки.kind = "composition" Тогда
                РабочееЯдро.snapshotPlan.Вставить("channel", КаналПодготовки);
            КонецЕсли;
            РабочееЯдро.Вставить("performance", Поле(Ядро, "performance", Новый Соответствие));
            РабочееЯдро.Вставить("startedAt", Ядро.startedAt); Ядро = РабочееЯдро; Задание.core = Ядро; ПодключитьТехническиеЗамеры(Ядро);
            УчестьЗамерПодготовки(Ядро, "initialization", Этап);
            Ядро.Вставить("publicationRules", ПравилаПубликацииЗапросов(ЭффективныеПравила, ПодготовитьПараметрыЗапросов(Контекст.rules)));
            Для Каждого КлючКэша Из СтрРазделить("compactIndex,loadedObjects,loadedBuckets,preparationProbe", ",") Цикл Контекст.schema.Удалить(КлючКэша); КонецЦикла;
            Задание.Вставить("context", Контекст); Задание.Вставить("inputHash", ХешКонтекстаПодготовки(Контекст));
            Задание.Вставить("effectiveRules", JSONИзЗначения(Ядро.rules));
        КонецЕсли;
    Исключение
        ТекстОшибки = ОписаниеОшибки();
        ДобавитьДиагностикуПравил(Диагностика, Поле(Ядро, "currentRule", ""), Поле(Ядро, "currentPath", ""), "preparation.initialization", ТекстОшибки);
        Диагностика[Диагностика.Количество() - 1].Фаза = "Инициализация";
        Ядро.phase = ?(СтрНайти(ТекстОшибки, "preparation.stopped") > 0, "stopped", "failed"); Ядро.message = ТекстОшибки; Ядро.Вставить("errorCount", Поле(Ядро, "errorCount", 0) + 1);
    КонецПопытки;
    ЗафиксироватьОкончаниеОперацииПодготовки(Ядро);
    Задание.staticDiagnostics = СнимокДиагностикиПроекта(Диагностика);
    УчестьЗамерПодготовки(Ядро, "startTotal", Начало);
    ПодключитьТехническиеЗамеры(Неопределено);
    Возврат Задание;
КонецФункции
Функция ПродолжитьЯдроПодготовкиПроекта(Задание, Остановить = Ложь)
    Если Задание.core.phase <> "read" Тогда Возврат Задание; КонецЕсли;
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    ПодключитьТехническиеЗамеры(Задание.core);
    Попытка
        Задание.core = ПродолжитьАвтовыгрузку(Задание.core, Остановить);
    Исключение
        Задание.core.phase = "failed"; Задание.core.message = ОписаниеОшибки();
        Задание.core.Вставить("terminalException", ОписаниеОшибки());
    КонецПопытки;
    Если ЕстьПоле(Задание.core, "terminalException") Тогда
        ЗарегистрироватьОшибкуПодготовки(Задание.core, Поле(Задание.core, "terminalException"), Поле(Задание.core, "currentRule", ""), Поле(Задание.core, "currentPath", ""));
    КонецЕсли;
    Если Поле(Задание.core, "errorCount", 0) > 0 И Задание.core.phase = "read" Тогда
        Задание.core.phase = "failed";
        Задание.core.message = НСтр("ru='Подготовка остановлена из-за ошибок данных. Публикация запрещена; см. диагностику.'");
        ЗакрытьПланСостава(Задание.core);
    КонецЕсли;
    УчестьЗамерПодготовки(Задание.core, "batch", Начало, Поле(Задание.core, "currentRule", ""), Поле(Задание.core, "currentPath", ""));
    Если Задание.core.phase <> "read" Тогда Задание.core.Вставить("preparationFinishedAt", ТекущаяУниверсальнаяДата()); КонецЕсли;
    ПодключитьТехническиеЗамеры(Неопределено);
    Возврат Задание;
КонецФункции
Функция ОпубликоватьПакетПроекта(Задание, Корень, ИмяНабора, ПравилаJSON, ИмяПакета, РазмерПорции, РазмерЧасти) Экспорт
    Если Задание.core.phase <> "ready" Или Поле(Задание.core, "errorCount", 0) > 0 Тогда
        ОшибкаКонтракта("export.blocked", НСтр("ru='Публикация незавершённого или ошибочного состава запрещена.'"));
    КонецЕсли;
    НачалоПубликации = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Задание.core.Вставить("publicationStartedAt", ТекущаяУниверсальнаяДата());
    СвойКанал = Неопределено; Исполнение = Неопределено;
    Попытка
        Если Не ЕстьПоле(Задание.core, "publicationChannel") Тогда
            СвойКанал = ЗарезервироватьСинхроннуюПодготовку(Корень, ИмяНабора, ПравилаJSON, "syncPublication");
            Исполнение = ОткрытьИсполнениеПодготовки(СвойКанал);
            Задание.core.Вставить("publicationChannel", СвойКанал);
        КонецЕсли;
        ФазаПубликации(Задание.core, "publicationValidation");
        ПодключитьТехническиеЗамеры(Задание.core);
        Контекст = КонтекстПодготовкиПроекта(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, РазмерПорции, РазмерЧасти);
        НачалоПроверки = ТекущаяУниверсальнаяДатаВМиллисекундах();
        Если ЕстьПоле(Контекст.schema, "storageFormat") Тогда ПроверитьИдентичностьРедакцииСхемы(Контекст.schema); КонецЕсли;
        Если ХешКонтекстаПодготовки(Контекст) <> Задание.inputHash Или Не РавныПравиламЗадания(Задание.core, Задание.effectiveRules, Поле(Контекст.rules, "sourceParticipantId"), Поле(Контекст.rules, "targetParticipantId"), Контекст.output) Тогда
            ОшибкаКонтракта("project.stale", НСтр("ru='Схема, правила, параметры, карта или путь изменились после подготовки. Подтверждение запрещено; подготовьте состав заново.'"));
        КонецЕсли;
        УчестьЗамерПодготовки(Задание.core, "contextIntegrity", НачалоПроверки);
        УчестьЗамерПодготовки(Задание.core, "publicationValidation", НачалоПубликации);
        Публикация = ПравилаПубликацииЗапросов(Задание.core.rules, ПодготовитьПараметрыЗапросов(Контекст.rules, Ложь));
        Для Каждого Правило Из Поле(Публикация, "objects") Цикл
            Исходное = ПравилоПоИдентификатору(Контекст.rules, Поле(Правило, "ruleId"));
            Если ЕстьПоле(Исходное, "filters") Тогда Правило.Вставить("filters", КопияДокументаПроекта(Поле(Исходное, "filters"))); КонецЕсли;
            Для Каждого Набор Из Поле(Правило, "datasets") Цикл
                Для Каждого ИсходныйНабор Из Поле(Исходное, "datasets") Цикл
                    Если Поле(Набор, "name") = Поле(ИсходныйНабор, "name") И ЕстьПоле(ИсходныйНабор, "filters") Тогда Набор.Вставить("filters", КопияДокументаПроекта(Поле(ИсходныйНабор, "filters"))); КонецЕсли;
                КонецЦикла;
            КонецЦикла;
        КонецЦикла;
        Публикация.Вставить("revision", Поле(Контекст.rules, "revision"));
        Задание.core.Вставить("publicationRules", Публикация);
        Задание.core.Вставить("publicationContext", Новый Структура("root,rulesName,rulesJSON,packageName,batchSize,partLimit,inputHash",
            Корень, ИмяНабора, ПравилаJSON, ИмяПакета, РазмерПорции, РазмерЧасти, Задание.inputHash));
        Результат = ПодтвердитьАвтовыгрузку(Задание.core);
    Исключение
        ЗавершитьПубликациюПроекта(Задание.core, НачалоПубликации, СвойКанал, Исполнение);
        ВызватьИсключение;
    КонецПопытки;
    ЗавершитьПубликациюПроекта(Задание.core, НачалоПубликации, СвойКанал, Исполнение);
    Возврат Результат;
КонецФункции
Процедура ЗавершитьПубликациюПроекта(Ядро, Начало, СвойКанал, Исполнение)
    УчестьЗамерПодготовки(Ядро, "publicationTotal", Начало);
    Ядро.Вставить("publicationFinishedAt", ТекущаяУниверсальнаяДата());
    Ядро.Удалить("publicationContext");
    ПодключитьТехническиеЗамеры(Неопределено);
    Если Исполнение <> Неопределено Тогда Исполнение.Закрыть(); КонецЕсли;
    Если СвойКанал <> Неопределено Тогда
        Ядро.Удалить("publicationChannel");
        ОтметитьЗавершениеКаналаПодготовки(СвойКанал);
        ОсвободитьРезервФоновойПодготовки(СвойКанал);
    КонецЕсли;
КонецПроцедуры
Функция СоставПодготовкиПроекта(Задание) Экспорт
    Возврат СоставАвтовыгрузки(Задание.core);
КонецФункции
Функция ПрочитатьКаналВыгрузки(Корень, Идентификатор)
    Канал = Новый Структура("root,runId", КореньКаталогаПроекта(Корень), ПроверенныйUUIDПроекта(Идентификатор));
    Маркер = ПрочитатьДокументПроекта(Корень, ПутьКаналаФона(Канал, "run.json"));
    Для Каждого Ключ Из СтрРазделить("token,kind,monitorVersion,baseId,projectId,rulesName,rulesHash,rulesId", ",") Цикл
        Если ЕстьПоле(Маркер, Ключ) Тогда Канал.Вставить(Ключ, Поле(Маркер, Ключ)); КонецЕсли;
    КонецЦикла;
    Если ЕстьПоле(Маркер, "startedAt") Тогда Канал.Вставить("startedAt", XMLЗначение(Тип("Дата"), Лев(Поле(Маркер, "startedAt"), 19))); КонецЕсли;
    ПроверитьПринадлежностьКаналаФона(Канал);
    Возврат Канал;
КонецФункции
Функция ОткрытьФоновыйЗапускВыгрузки(Корень, Идентификатор) Экспорт
    Канал = ПрочитатьКаналВыгрузки(Корень, Идентификатор);
    ПроверитьОбластьЗапускаБСП(Канал);
    Если СтрРазделить("composition,publication", ",").Найти(Канал.kind) = Неопределено Тогда
        ОшибкаКонтракта("background.kind", НСтр("ru='Запуск не относится к фоновой подготовке или публикации.'"));
    КонецЕсли;
    Возврат Новый Структура("channel,imported,monitor", Канал, Ложь, Новый Структура);
КонецФункции
Процедура ПроверитьПравилаРезультатаПодготовки(Дескриптор, ИмяНабора, ПравилаJSON) Экспорт
    Если Дескриптор.channel.rulesName <> ИмяНабора
        Или (Не ПустаяСтрока(Поле(Дескриптор.channel, "rulesId", "")) И Дескриптор.channel.rulesId <> Поле(ЗначениеИзJSON(ПравилаJSON), "rulesId"))
        Или Дескриптор.channel.rulesHash <> ХешЗначенияЗагрузки(ПравилаJSON) Тогда
        ОшибкаКонтракта("background.rules", НСтр("ru='Результат относится к другой редакции правил. Откройте исходный набор и подключитесь повторно.'"));
    КонецЕсли;
КонецПроцедуры
Процедура ПроверитьПолнуюСхемуПроекта(Корень, Приемник) Экспорт
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        Документ = ПоследняяСхемаПроекта(Корень, Приемник);
        Если Документ = Неопределено Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Схема приёмника отсутствует.'")); КонецЕсли;
        Если ЕстьПоле(Документ, "storageFormat") Тогда
            ПроверитьФрагментыСхемыПроекта(Документ);
            ПроверитьИдентичностьРедакцииСхемы(Документ);
        Иначе ПроверитьКонтракт("metadata", Поле(Документ, "schema")); КонецЕсли;
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецПроцедуры
Функция ПодписьОписанияРезультата(Правила, Набор, Правило = Неопределено, Замеры = Неопределено) Экспорт
    Начало = НачалоЗамераМастера(Замеры);
    УчестьЗамерМастера(Замеры, "signatureAttempt", Начало);
    Привязки = Новый Соответствие;
    ОбщиеПараметры = Неопределено;
    Для Каждого Пара Из Поле(Набор, "parameterBindings", Новый Соответствие) Цикл
        Значение = Пара.Значение;
        Если ЕстьПоле(Значение, "commonName") Тогда
            НачалоПараметра = НачалоЗамераМастера(Замеры);
            Если ОбщиеПараметры = Неопределено Тогда ОбщиеПараметры = ИндексОбщихПараметровРедактора(Правила); КонецЕсли;
            Значение = ОбщийПараметрИзИндекса(ОбщиеПараметры, Поле(Значение, "commonName"));
            УчестьЗамерМастера(Замеры, "commonParameter", НачалоПараметра);
        КонецЕсли;
        Привязки.Вставить(Пара.Ключ, Значение);
    КонецЦикла;
    КонтекстСхемы = Поле(Правила, "targetSchema");
    Если Правило <> Неопределено Тогда
        НачалоЦели = НачалоЗамераМастера(Замеры);
        КонтекстСхемы = ЦелевоеОписаниеНабора(Правила, Правило, Набор);
        УчестьЗамерМастера(Замеры, "signatureTarget", НачалоЦели);
    КонецЕсли;
    НачалоХеша = НачалоЗамераМастера(Замеры);
    Подпись = ХешЗначенияЗагрузки(Новый Структура("text,index,bindings,schema,role,name,objectType,links", Поле(Набор, "queryText", ""), Поле(Набор, "resultIndex", 0), Привязки, КонтекстСхемы, Поле(Набор, "role"), Поле(Набор, "name"), Поле(Набор, "objectType", ""), Поле(Набор, "referenceMappings", Новый Соответствие)));
    УчестьЗамерМастера(Замеры, "signatureHash", НачалоХеша);
    УчестьЗамерМастера(Замеры, "signature", Начало);
    Возврат Подпись;
КонецФункции
Функция ОписаниеТиповКолонкиДляПривязки(Описание)
    Результат = КопияРазобранногоJSON(Описание); Типы = Поле(Результат, "types");
    Если Типы.Количество() > 1 Тогда
        Индекс = Типы.Найти("Null"); Если Индекс <> Неопределено Тогда Типы.Удалить(Индекс); КонецЕсли;
    КонецЕсли;
    // NULL результата проверяется по фактическому значению, а не теряется в сериализации.
    Возврат Результат;
КонецФункции
Функция QueryШапкаПравила(Правило)
    Для Каждого Набор Из Поле(Правило, "datasets") Цикл
        Если СтрРазделить("header,independentRegister", ",").Найти(Поле(Набор, "role")) <> Неопределено И Поле(Набор, "provider") = "query" Тогда Возврат Набор; КонецЕсли;
    КонецЦикла;
    Возврат Неопределено;
КонецФункции
Функция ОписаниеКолонкиДляЦелевогоПоля(Описание, Цель)
    Результат = ОписаниеТиповКолонкиДляПривязки(Описание);
    // Платформа возвращает для чисел запроса квалификатор (0,0), в том числе
    // после ВЫРАЗИТЬ. Это отсутствие статической границы, а не бесконечное число.
    // Фактическое значение обязательно проверяет ПроверитьЗначениеКонтрактаПровайдера.
    Если Поле(Результат, "types").Найти("Number") <> Неопределено И Поле(Поле(Результат, "number"), "digits") = 0 Тогда
        Результат.Вставить("number", КопияРазобранногоJSON(Поле(Цель, "number")));
    КонецЕсли;
    Возврат Результат;
КонецФункции
Функция ИсключитьОбычныеОтборыQueryШапки(ПравилаJSON, Идентификатор) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор); Набор = QueryШапкаПравила(Правило);
    Если Набор = Неопределено Тогда ОшибкаКонтракта("query.filters", НСтр("ru='Обычный отбор шапки сохраняется для автоматического провайдера.'")); КонецЕсли;
    Правило.Удалить("filters"); Набор.Удалить("filters"); ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Процедура ПроверитьСтатикуПолейНабора(Правила, Правило, Набор)
    Если СтрРазделить("tablePart,registerSet", ",").Найти(Поле(Набор, "role")) = Неопределено Тогда Возврат; КонецЕсли;
    ПроверитьКлючВладельцаНабора(Набор);
    Если Поле(Набор, "provider") = "auto" И Поле(Набор, "completeness") <> "complete" Тогда ОшибкаКонтракта("tablepart.complete", НСтр("ru='Автоматическая ТЧ должна быть полной либо отсутствующей.'")); КонецЕсли;
    ОписаниеЧасти = ЦелевоеОписаниеНабора(Правила, Правило, Набор);
    Колонки = Поле(Поле(Набор, "resultDescription"), "columns", Новый Массив);
    Если Поле(Набор, "provider") = "auto" Тогда
        Колонки = ИсходныеПоляАвтоматическогоНабора(Правило, Набор);
    КонецЕсли;
    Для Каждого Пара Из Поле(Набор, "columnMappings", Новый Соответствие) Цикл
        Если СлужебнаяКолонкаНабора(Набор, Пара.Ключ) Тогда ОшибкаКонтракта("tablepart.service", НСтр("ru='Колонки владельца и порядка нельзя привязывать к обычным реквизитам.'")); КонецЕсли;
        Если Поле(Набор, "role") = "registerSet" И СтрРазделить("Регистратор,НомерСтроки", ",").Найти(Пара.Значение) <> Неопределено Тогда ОшибкаКонтракта("register.service", НСтр("ru='Регистратор и номера строк определяются загрузчиком набора; обычное соответствие запрещено.'")); КонецЕсли;
        ОписаниеЦели = ОписаниеПоляСхемы(ОписаниеЧасти, Пара.Значение); Найдено = Ложь;
        Для Каждого Колонка Из Колонки Цикл
            Если Поле(Колонка, "name") <> Пара.Ключ Тогда Продолжить; КонецЕсли;
            Найдено = Истина; ПроверитьСовместимостьТиповПредпросмотра(ПеренестиОписаниеТиповПакета(ОписаниеКолонкиДляЦелевогоПоля(Поле(Колонка, "type"), Поле(ОписаниеЦели, "type")), Правила), Поле(ОписаниеЦели, "type"));
        КонецЦикла;
        Если Не Найдено И Колонки.Количество() > 0 Тогда ОшибкаКонтракта("tablepart.column", НСтр("ru='Сопоставленная колонка отсутствует в описании результата.'")); КонецЕсли;
    КонецЦикла;
    Для Каждого ПолеПравила Из Поле(Набор, "fields", Новый Массив) Цикл
        Если Поле(ПолеПравила, "write") И Не Поле(ПолеПравила, "export") Тогда ОшибкаКонтракта("tablepart.write", НСтр("ru='Записываемое поле ТЧ не включено в передачу.'")); КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Процедура ДополнитьЗависимостиДочернихНаборов(Таблица, Правила, Правило, Индекс)
    Для Каждого Набор Из Поле(Правило, "datasets") Цикл
        Если СтрРазделить("tablePart,registerSet", ",").Найти(Поле(Набор, "role")) = Неопределено Или Поле(Набор, "completeness") = "absent" Тогда Продолжить; КонецЕсли;
        Описания = Поле(Поле(Набор, "resultDescription"), "columns", Новый Массив);
        Если Поле(Набор, "provider") = "auto" Тогда
            Описания = ИсходныеПоляАвтоматическогоНабора(Правило, Набор);
        КонецЕсли;
        КолонкиПоИмени = ГруппыПоПолюРедактора(Описания, "name");
        Для Каждого Пара Из Поле(Набор, "columnMappings", Новый Соответствие) Цикл
            Если СлужебнаяКолонкаНабора(Набор, Пара.Ключ) Тогда Продолжить; КонецЕсли;
            ОписанияКолонки = КолонкиПоИмени.Получить(Пара.Ключ);
            Если ОписанияКолонки = Неопределено Тогда Продолжить; КонецЕсли;
            Для Каждого Описание Из ОписанияКолонки Цикл
                Для Каждого ИмяТипа Из Поле(Поле(Описание, "type"), "types") Цикл
                    Если СтрНайти(ИмяТипа, ".") = 0 Или Лев(ИмяТипа, 11) = "SystemEnum." Тогда Продолжить; КонецЕсли;
                    СтрокаЗависимости = Таблица.Добавить(); СтрокаЗависимости.Поле = Поле(Набор, "name") + "." + Пара.Ключ; СтрокаЗависимости.Тип = ИмяТипа;
                    СтрокаЗависимости.Правило = Поле(Индекс, ИмяТипа, "");
                КонецЦикла;
            КонецЦикла;
        КонецЦикла;
    КонецЦикла;
КонецПроцедуры
Функция ИсходноеОписаниеПоляПравила(Правило, Имя, СхемаИсточника, Правила = Неопределено)
    Набор = QueryШапкаПравила(Правило);
    Если Набор <> Неопределено И ЕстьПоле(Набор, "resultDescription") Тогда
        Если Правила <> Неопределено И ЕстьПоле(Поле(Набор, "referenceMappings", Новый Соответствие), Имя) Тогда
            ПравилоСвязи = ПравилоПоИдентификатору(Правила, Поле(Поле(Поле(Набор, "referenceMappings"), Имя), "ruleId"));
            ТипСвязи = КодироватьОписаниеТипов(Новый ОписаниеТипов("УникальныйИдентификатор")); ТипСвязи.types = МассивИзОдногоЗначения(Поле(ПравилоСвязи, "sourceType"));
            Возврат Новый Структура("name,type", Имя, ТипСвязи);
        КонецЕсли;
        ИмяКолонки = Имя;
        Для Каждого Пара Из Поле(Набор, "columnMappings", Новый Соответствие) Цикл Если Пара.Значение = Имя Тогда ИмяКолонки = Пара.Ключ; КонецЕсли; КонецЦикла;
        Для Каждого Колонка Из Поле(Поле(Набор, "resultDescription"), "columns") Цикл
            Если Поле(Колонка, "name") = ИмяКолонки Тогда Возврат Новый Структура("name,type", Имя, ОписаниеТиповКолонкиДляПривязки(Поле(Колонка, "type"))); КонецЕсли;
        КонецЦикла;
        Если Не СлужебноеПолеСправочника(Имя) Тогда ОшибкаКонтракта("query.description.column", НСтр("ru='Передаваемое поле отсутствует в сохранённом описании результата.'")); КонецЕсли;
    КонецЕсли;
    Возврат ОписаниеПоляСхемы(СхемаИсточника, Имя);
КонецФункции
Функция СохранитьОписаниеРезультата(ПравилаJSON, Идентификатор, ИмяНабора, КолонкиJSON) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Набор = НаборПравилаЗапроса(Правила, Идентификатор, ИмяНабора); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Набор.Вставить("resultDescription", Новый Структура("signature,columns", ПодписьОписанияРезультата(Правила, Набор, Правило), ЗначениеИзJSON(КолонкиJSON)));
    ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Функция ОписаниеРезультатаАктуально(Правила, Набор, Правило = Неопределено, Замеры = Неопределено) Экспорт
    Описание = Поле(Набор, "resultDescription");
    Попытка Возврат Описание <> Неопределено И Поле(Описание, "signature") = ПодписьОписанияРезультата(Правила, Набор, Правило, Замеры);
    Исключение
        Если СтрНайти(ОписаниеОшибки(), "UDE_CONTRACT:") = 0 Тогда ВызватьИсключение; КонецЕсли;
        Возврат Ложь;
    КонецПопытки;
КонецФункции
Функция СлужебнаяКолонкаНабора(Набор, Имя)
    Если (СтрРазделить("header,tablePart,registerSet", ",").Найти(Поле(Набор, "role")) <> Неопределено) И Имя = "UUID" Тогда Возврат Истина; КонецЕсли;
    Если Поле(Набор, "ownerKeyColumns", Новый Массив).Найти(Имя) <> Неопределено Тогда Возврат Истина; КонецЕсли;
    Возврат Поле(Набор, "orderColumn", "") = Имя;
КонецФункции
Функция АктивнаЯвнаяСвязьНабора(Правило, Набор, Имя)
    Шапка = Поле(Набор, "role") = "header"; Поля = Поле(Набор, "fields", Новый Массив);
    Если Шапка Или Поле(Набор, "role") = "independentRegister" Тогда Поля = Поле(Правило, "fields"); КонецЕсли;
    Для Каждого Настройка Из Поля Цикл
        Если Поле(Настройка, ?(Шапка, "source", "target")) = Имя Тогда Возврат Поле(Настройка, "export"); КонецЕсли;
    КонецЦикла;
    Возврат Не Шапка И Не ЕстьПоле(Набор, "fields");
КонецФункции
Функция ПоляВыбранногоНабора(ПравилаJSON, Идентификатор, ДокументJSON, ИмяНабора, Замеры = Неопределено) Экспорт
    Начало = НачалоЗамераМастера(Замеры);
    Контекст = КонтекстПоляМастера(ПравилаJSON, Идентификатор, ДокументJSON, ИмяНабора, Замеры, Ложь);
    Возврат СтрокиПолейМастера(Контекст, Замеры, Начало);
КонецФункции
Функция КонтекстПоляМастера(ПравилаJSON, Идентификатор, ДокументJSON, ИмяНабора, Замеры = Неопределено, ТребоватьЦель = Истина) Экспорт
    Правила = ПравилаРедактораИзJSON(ПравилаJSON, Замеры); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Набор = НаборРедактораПравила(Правило, ИмяНабора);
    Документ = СхемаРедактораИзJSON(ДокументJSON, Замеры);
    НачалоЦели = НачалоЗамераМастера(Замеры);
    Если Не ТребоватьЦель И Поле(Набор, "role") = "header" И Поле(Набор, "provider") = "auto" Тогда
        Цель = ДоступныйКонтрактОбъектаПроекта(Документ, Поле(Правило, "targetType"));
    Иначе
        Цель = ЦелевоеОписаниеНабора(Правила, Правило, Набор, Документ);
    КонецЕсли;
    УчестьЗамерМастера(Замеры, "targetFields", НачалоЦели);
    ПоляЦели = Поле(Цель, "fields", Новый Массив);
    Возврат Новый Структура("rules,rule,dataset,target,fields", Правила, Правило, Набор, Цель, ПоляЦели);
КонецФункции
Функция СтрокиПолейМастера(Контекст, Замеры = Неопределено, Начало = Неопределено) Экспорт
    Правила = Контекст.rules; Правило = Контекст.rule; Набор = Контекст.dataset;
    Шапка = Поле(Набор, "role") = "header";
    КорневойНабор = Шапка Или Поле(Набор, "role") = "independentRegister";
    Если Шапка И Поле(Набор, "provider") = "auto" Тогда
        Возврат ПоляАвтоМастера(Правила, Правило, Контекст.target);
    КонецЕсли;
    Таблица = Новый ТаблицаЗначений;
    Для Каждого Имя Из СтрРазделить("Имя,ПолеКонтракта,ТипИсточника,ЦелевоеПоле,ТипПриемника,Диагностика,ПустоеЗначение,ПравилоСсылки", ",") Цикл Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Строка")); КонецЦикла;
    Для Каждого Имя Из СтрРазделить("Выгружать,Искать,Записывать,Стандартное", ",") Цикл Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Булево")); КонецЦикла;
    ПоляЦели = Контекст.fields;
    Колонки = Поле(Поле(Набор, "resultDescription"), "columns", Новый Массив);
    Если Поле(Набор, "provider") = "query" И Не ЕстьПоле(Набор, "resultDescription") Тогда
        // Это сохранённые привязки, не утверждение о фактической схеме запроса.
        КартаСохраненных = Поле(Набор, "columnMappings", Новый Соответствие);
        Для Каждого Пара Из КартаСохраненных Цикл Колонки.Добавить(Новый Структура("name,type", Пара.Ключ, КодироватьОписаниеТипов(Новый ОписаниеТипов("Неопределено")))); КонецЦикла;
        Если КорневойНабор И Колонки.Количество() = 0 Тогда
            Для Каждого Настройка Из Поле(Правило, "fields") Цикл
                Если Поле(Настройка, "export") Тогда Колонки.Добавить(Новый Структура("name,type", Поле(Настройка, "source"), КодироватьОписаниеТипов(Новый ОписаниеТипов("Неопределено")))); КонецЕсли;
            КонецЦикла;
        КонецЕсли;
    КонецЕсли;
    Если Поле(Набор, "provider") = "auto" Тогда
        Колонки = ИсходныеПоляАвтоматическогоНабора(Правило, Набор);
    КонецЕсли;
    НастройкиПолей = Поле(Набор, "fields", Новый Массив); Если КорневойНабор Тогда НастройкиПолей = Поле(Правило, "fields"); КонецЕсли;
    Карта = Поле(Набор, "columnMappings", Новый Соответствие); Найденные = Новый Соответствие;
    ИндексНастроек = ИндексПоПолюРедактора(НастройкиПолей, "source");
    ИндексЦели = ИндексПоПолюРедактора(ПоляЦели, "name");
    СвязиПоКолонкам = СвязиРедактораПоКолонкам(Набор);
    ОписаниеАктуально = Неопределено;
    НазначенияРедактора = Новый Соответствие;
    Для Каждого Колонка Из Колонки Цикл
        Имя = Поле(Колонка, "name"); Если СлужебнаяКолонкаНабора(Набор, Имя) Тогда Продолжить; КонецЕсли;
        СтрокаПоля = Таблица.Добавить(); СтрокаПоля.Имя = Имя; Найденные.Вставить(Имя, Истина);
        СтрокаПоля.ТипИсточника = ПредставлениеТипаПоля(Поле(Колонка, "type"));
        ЛогическоеИмя = Поле(Карта, Имя, Имя);
        Связь = СвязиПоКолонкам.Получить(Имя);
        Если Связь <> Неопределено Тогда
            ЛогическоеИмя = Связь.name;
            СтрокаПоля.ПравилоСсылки = Поле(Связь.mapping, "ruleId");
        КонецЕсли;
        СтрокаПоля.ПолеКонтракта = ЛогическоеИмя;
        Настройка = ИндексНастроек.Получить(ЛогическоеИмя);
        Если Настройка <> Неопределено Тогда
            СтрокаПоля.ЦелевоеПоле = Поле(Настройка, "target");
            СтрокаПоля.ПравилоСсылки = Поле(Настройка, "referenceRuleId", СтрокаПоля.ПравилоСсылки);
            СтрокаПоля.Выгружать = Поле(Настройка, "export"); СтрокаПоля.Записывать = Поле(Настройка, "write");
            СтрокаПоля.ПустоеЗначение = Поле(Настройка, "emptyPolicy", "");
            СтрокаПоля.Искать = Шапка И ПолеУчаствуетВКлючах(Правило, ЛогическоеИмя);
        ИначеЕсли Не Шапка И ЕстьПоле(Карта, Имя) Тогда
            СтрокаПоля.ЦелевоеПоле = Поле(Карта, Имя); СтрокаПоля.Выгружать = Истина;
        КонецЕсли;
        ПолеАвтосопоставления = ИндексЦели.Получить(Имя);
        ДиагностикаАвтосопоставления = Неопределено;
        Если Настройка = Неопределено И ПолеАвтосопоставления <> Неопределено Тогда
            ТипЦели = Поле(ПолеАвтосопоставления, "type");
            ДиагностикаАвтосопоставления = ДиагностикаТиповПроекта(ОписаниеКолонкиДляЦелевогоПоля(Поле(Колонка, "type"), ТипЦели), ТипЦели, Правила, , НазначенияРедактора);
            Если ПустаяСтрока(ДиагностикаАвтосопоставления) Тогда
                СтрокаПоля.ЦелевоеПоле = Имя; СтрокаПоля.Выгружать = Истина;
            КонецЕсли;
        КонецЕсли;
        ПолеЦели = ИндексЦели.Получить(СтрокаПоля.ЦелевоеПоле);
        Если ПолеЦели <> Неопределено Тогда
            ТипЦели = Поле(ПолеЦели, "type");
            СтрокаПоля.ТипПриемника = ПредставлениеТипаПоля(ТипЦели);
            Если СтрокаПоля.ЦелевоеПоле = Имя И ДиагностикаАвтосопоставления <> Неопределено Тогда
                СтрокаПоля.Диагностика = ДиагностикаАвтосопоставления;
            Иначе
                СтрокаПоля.Диагностика = ДиагностикаТиповПроекта(ОписаниеКолонкиДляЦелевогоПоля(Поле(Колонка, "type"), ТипЦели), ТипЦели, Правила, , НазначенияРедактора);
            КонецЕсли;
        КонецЕсли;
        Если ОписаниеАктуально = Неопределено Тогда
            ОписаниеАктуально = Поле(Набор, "provider") <> "query" Или ОписаниеРезультатаАктуально(Правила, Набор, Правило, Замеры);
        КонецЕсли;
        Если Не ОписаниеАктуально Тогда
            СтрокаПоля.Диагностика = НСтр("ru='Описание результата устарело; выполните предпросмотр.'");
            СтрокаПоля.ТипИсточника = НСтр("ru='Устаревшее описание: '") + СтрокаПоля.ТипИсточника;
            Если Не ЕстьПоле(Набор, "resultDescription") Тогда
                СтрокаПоля.ТипИсточника = НСтр("ru='Неизвестен без предпросмотра'"); СтрокаПоля.Диагностика = НСтр("ru='Показана сохранённая привязка. Для изменения схемы соответствий выполните предпросмотр.'");
            КонецЕсли;
        КонецЕсли;
    КонецЦикла;
    // Потерянные активные привязки и ключи остаются видимыми до явного исправления.
    Для Каждого Пара Из Карта Цикл
        Если ЕстьПоле(Найденные, Пара.Ключ) Тогда Продолжить; КонецЕсли;
        СтрокаПоля = Таблица.Добавить(); СтрокаПоля.Имя = Пара.Ключ; СтрокаПоля.ПолеКонтракта = Пара.Значение; СтрокаПоля.ЦелевоеПоле = Пара.Значение; СтрокаПоля.Выгружать = Истина;
        СтрокаПоля.Диагностика = НСтр("ru='Колонка прежней привязки отсутствует. Исправьте или явно исключите её.'");
    КонецЦикла;
    УчестьЗамерМастера(Замеры, "fieldProjection", Начало, 0, Таблица.Количество());
    Возврат Таблица;
КонецФункции
Функция ПрименитьПоляВыбранногоНабора(ПравилаJSON, Идентификатор, ИмяНабора, Таблица, Политика, РежимЗаписи, Ключи) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    ИзменитьПоляВыбранногоНабора(Правила, Правило, НаборРедактораПравила(Правило, ИмяНабора), Таблица, Политика, РежимЗаписи, Ключи);
    ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Функция ПрименитьНастройкиПолейМастера(ПравилаJSON, Идентификатор, ИмяНабора, Таблица, Политика, РежимЗаписи, Ключи, ПолитикаКода, СохранятьUUID, ИспользоватьРежимЗагрузки, Кандидат = Неопределено) Экспорт
    Правила = ?(ЭтоОбъектJSON(ПравилаJSON), КопияРазобранногоJSON(ПравилаJSON), ЗначениеИзJSON(ПравилаJSON));
    Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    ИзменитьПолитикиМастера(Правило, ПолитикаКода, СохранятьUUID, ИспользоватьРежимЗагрузки);
    ИзменитьПоляВыбранногоНабора(Правила, Правило, НаборРедактораПравила(Правило, ИмяНабора), Таблица, Политика, РежимЗаписи, Ключи);
    ПроверитьКонтракт("rules", Правила);
    Текст = JSONИзЗначения(Правила);
    ПроверитьРазмерТекстаJSON(Текст);
    Кандидат = Правила;
    Возврат Текст;
КонецФункции
Функция НаборРедактораПравила(Правило, ИмяНабора)
    Для Каждого Набор Из Поле(Правило, "datasets") Цикл
        Если Поле(Набор, "name") = ИмяНабора Тогда Возврат Набор; КонецЕсли;
    КонецЦикла;
    ОшибкаКонтракта("query.dataset", НСтр("ru='Набор указанного правила не найден.'"));
КонецФункции
Процедура ИзменитьПоляВыбранногоНабора(Правила, Правило, Набор, Таблица, Политика, РежимЗаписи, Ключи)
    ПроверитьНепустуюТаблицуПолей(Правило, Набор, Таблица);
    Цель = ЦелевоеОписаниеНабора(Правила, Правило, Набор);
    ПроверитьФлажкиТаблицыНабора(Правила, Правило, Набор, Таблица, Цель);
    Шапка = Поле(Набор, "role") = "header";
    КорневойНабор = Шапка Или Поле(Набор, "role") = "independentRegister";
    Если Шапка И Поле(Набор, "provider") = "auto" Тогда
        ИзменитьПоляМастера(Правило, Таблица, Политика, РежимЗаписи, Ключи);
        Возврат;
    КонецЕсли;
    Если Поле(Набор, "provider") = "query" И ЕстьПоле(Набор, "resultDescription") И Не ОписаниеРезультатаАктуально(Правила, Набор, Правило) Тогда ОшибкаКонтракта("query.description.stale", НСтр("ru='Перед изменением полей выполните актуальный предпросмотр набора.'")); КонецЕсли;
    Если Поле(Набор, "provider") = "query" И Не ЕстьПоле(Набор, "resultDescription") Тогда ПроверитьПрежниеПривязкиБезОписания(Правило, Набор, Таблица); КонецЕсли;
    Карта = Новый Соответствие; Поля = Новый Массив; ПрежняяКарта = Поле(Набор, "columnMappings", Новый Соответствие);
    НовыеСвязи = КопияДокументаПроекта(Поле(Набор, "referenceMappings", Новый Соответствие));
    Для Каждого СтрокаПоля Из Таблица Цикл
        Если СлужебнаяКолонкаНабора(Набор, СтрокаПоля.Имя) Тогда ОшибкаКонтракта("query.service", НСтр("ru='Служебная колонка не является обычным полем.'")); КонецЕсли;
        Если СтрокаПоля.Выгружать И ПустаяСтрока(СтрокаПоля.ЦелевоеПоле) Тогда ОшибкаКонтракта("query.mapping", НСтр("ru='Укажите поле приёмника для передаваемой колонки.'")); КонецЕсли;
        Если ПустаяСтрока(СтрокаПоля.ЦелевоеПоле) И Не СтрокаПоля.Выгружать И Не СтрокаПоля.Записывать Тогда Продолжить; КонецЕсли;
        ЛогическоеИмя = ?(ПустаяСтрока(СтрокаПоля.ПолеКонтракта), СтрокаПоля.Имя, СтрокаПоля.ПолеКонтракта);
        Если СтрокаПоля.Выгружать И (Не Шапка Или ЕстьПоле(Набор, "resultDescription") Или ЕстьПоле(ПрежняяКарта, СтрокаПоля.Имя)) Тогда Карта.Вставить(СтрокаПоля.Имя, ?(Шапка, ЛогическоеИмя, СтрокаПоля.ЦелевоеПоле)); КонецЕсли;
        Настройка = Новый Структура("source,target,export,search,write", ЛогическоеИмя, СтрокаПоля.ЦелевоеПоле, СтрокаПоля.Выгружать, Ложь, СтрокаПоля.Записывать);
        Для Каждого Связь Из НовыеСвязи Цикл
            Если Поле(Связь.Значение, "column") <> СтрокаПоля.Имя Тогда Продолжить; КонецЕсли;
            Если Таблица.Колонки.Найти("ПравилоСсылки") <> Неопределено Тогда
                Если ПустаяСтрока(СтрокаПоля.ПравилоСсылки) Тогда ОшибкаКонтракта("reference.uuid.rule", НСтр("ru='Для явной связи по колонке UUID выберите правило, определяющее исходное пространство UUID. Автоматический выбор доступен для типизированных ссылок.'")); КонецЕсли;
                Связь.Значение.Вставить("ruleId", СтрокаПоля.ПравилоСсылки);
            КонецЕсли;
        КонецЦикла;
        Если Таблица.Колонки.Найти("ПравилоСсылки") <> Неопределено И Не ПустаяСтрока(СтрокаПоля.ПравилоСсылки) Тогда Настройка.Вставить("referenceRuleId", СтрокаПоля.ПравилоСсылки); КонецЕсли;
        Если Не Шапка Тогда
            Для Каждого Связь Из Поле(Набор, "referenceMappings", Новый Соответствие) Цикл
                Если Поле(Связь.Значение, "column") <> СтрокаПоля.Имя Или ПустаяСтрока(СтрокаПоля.ЦелевоеПоле) Тогда Продолжить; КонецЕсли;
                НовыеСвязи.Удалить(Связь.Ключ); НовыеСвязи.Вставить(СтрокаПоля.ЦелевоеПоле, Связь.Значение);
            КонецЦикла;
        КонецЕсли;
        Если ПустаяСтрока(СтрокаПоля.ЦелевоеПоле) Тогда Настройка.target = СтрокаПоля.Имя; КонецЕсли;
        Если Не ПустаяСтрока(СтрокаПоля.ПустоеЗначение) Тогда Настройка.Вставить("emptyPolicy", СтрокаПоля.ПустоеЗначение); КонецЕсли;
        Поля.Добавить(Настройка);
    КонецЦикла;
    Набор.Вставить("columnMappings", Карта);
    Если ЕстьПоле(Набор, "referenceMappings") Тогда Набор.Вставить("referenceMappings", НовыеСвязи); КонецЕсли;
    Если КорневойНабор Тогда
        Если Поле(Набор, "role") = "independentRegister" Тогда
            КолонкиКлюча = Новый Массив;
            Для Каждого ИмяКлюча Из Поле(Цель, "keyFields") Цикл
                КолонкаКлюча = "";
                Для Каждого Пара Из Карта Цикл Если Пара.Значение = ИмяКлюча Тогда КолонкаКлюча = Пара.Ключ; КонецЕсли; КонецЦикла;
                Если ПустаяСтрока(КолонкаКлюча) Тогда ОшибкаКонтракта("register.key.mapping", НСтр("ru='Настройте соответствия всех полей естественного ключа регистра приёмника.'")); КонецЕсли;
                КолонкиКлюча.Добавить(КолонкаКлюча);
            КонецЦикла;
            Набор.Вставить("identityColumns", КолонкиКлюча);
        КонецЕсли;
        Правило.Вставить("fields", Поля);
        ИзменитьПоляМастера(Правило, Таблица, Политика, РежимЗаписи, Ключи);
    Иначе
        Набор.Вставить("fields", Поля);
    КонецЕсли;
КонецПроцедуры
Процедура ПроверитьНепустуюТаблицуПолей(Правило, Набор, Таблица)
    Если Таблица.Количество() <> 0 Тогда Возврат; КонецЕсли;
    ОжидаютсяПоля = Ложь;
    Если Поле(Набор, "provider") = "auto" И Поле(Набор, "role") = "header" Тогда
        ОжидаютсяПоля = Поле(Правило, "fields").Количество() > 0;
    Иначе
        Для Каждого Колонка Из Поле(Поле(Набор, "resultDescription"), "columns", Новый Массив) Цикл
            Если Не СлужебнаяКолонкаНабора(Набор, Поле(Колонка, "name")) Тогда ОжидаютсяПоля = Истина; КонецЕсли;
        КонецЦикла;
        ОжидаютсяПоля = ОжидаютсяПоля Или Поле(Набор, "columnMappings", Новый Соответствие).Количество() > 0;
    КонецЕсли;
    Если ОжидаютсяПоля Тогда
        ОшибкаКонтракта("editor.fields.empty", СтрШаблон(НСтр("ru='Правило %1, набор %2: таблица полей пуста при существующем описании или настройках. Применение остановлено; повторно откройте мастер.'"), Поле(Правило, "ruleId"), Поле(Набор, "name")));
    КонецЕсли;
КонецПроцедуры
Процедура ПроверитьПрежниеПривязкиБезОписания(Правило, Набор, Таблица)
    Шапка = Поле(Набор, "role") = "header";
    Для Каждого СтрокаПоля Из Таблица Цикл
        ПрежняяЦель = Поле(Поле(Набор, "columnMappings", Новый Соответствие), СтрокаПоля.Имя, "");
        Если Шапка Тогда
            Для Каждого Настройка Из Поле(Правило, "fields") Цикл
                Если Поле(Настройка, "source") = СтрокаПоля.ПолеКонтракта Тогда ПрежняяЦель = Поле(Настройка, "target"); КонецЕсли;
            КонецЦикла;
        КонецЕсли;
        Если ПрежняяЦель <> СтрокаПоля.ЦелевоеПоле Тогда ОшибкаКонтракта("query.description.required", НСтр("ru='Для изменения привязки без сохранённого описания результата сначала выполните предпросмотр.'")); КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Функция ИндексПоПолюРедактора(Коллекция, Ключ)
    Индекс = Новый Соответствие;
    Для Каждого Запись Из Коллекция Цикл Индекс.Вставить(Поле(Запись, Ключ), Запись); КонецЦикла;
    Возврат Индекс;
КонецФункции
Функция СвязиРедактораПоКолонкам(Набор)
    Индекс = Новый Соответствие;
    Для Каждого Связь Из Поле(Набор, "referenceMappings", Новый Соответствие) Цикл
        Индекс.Вставить(Поле(Связь.Значение, "column"), Новый Структура("name,mapping", Связь.Ключ, Связь.Значение));
    КонецЦикла;
    Возврат Индекс;
КонецФункции
Функция ГруппыПоПолюРедактора(Коллекция, Ключ)
    Индекс = Новый Соответствие;
    Для Каждого Запись Из Коллекция Цикл
        Имя = Поле(Запись, Ключ); Группа = Индекс.Получить(Имя);
        Если Группа = Неопределено Тогда Группа = Новый Массив; Индекс.Вставить(Имя, Группа); КонецЕсли;
        Группа.Добавить(Запись);
    КонецЦикла;
    Возврат Индекс;
КонецФункции
Функция ПроекцияПолейПослеПравкиНабораАктуальна(ПрежниеПравилаJSON, НовыеПравила, НовоеПравило, ИмяНабора) Экспорт
    ПрежниеПравила = ПравилаРедактораИзJSON(ПрежниеПравилаJSON);
    ПрежнееПравило = ПравилоПоИдентификатору(ПрежниеПравила, Поле(НовоеПравило, "ruleId"));
    Для Каждого Ключ Из СтрРазделить("fields,matchKeys,codeNumberPolicy,targetType,sourceType,identity", ",") Цикл
        Если Не РавныЗначенияКонтракта(Поле(ПрежнееПравило, Ключ), Поле(НовоеПравило, Ключ)) Тогда Возврат Ложь; КонецЕсли;
    КонецЦикла;
    Если Не РавныЗначенияКонтракта(Поле(ПрежниеПравила, "targetSchema"), Поле(НовыеПравила, "targetSchema")) Тогда Возврат Ложь; КонецЕсли;
    Для Каждого Набор Из Поле(НовоеПравило, "datasets") Цикл
        Если Поле(Набор, "name") = ИмяНабора Тогда
            Возврат РавныЗначенияКонтракта(Набор, НаборРедактораПравила(ПрежнееПравило, ИмяНабора));
        КонецЕсли;
    КонецЦикла;
    Возврат Ложь;
КонецФункции
Функция ТаблицаСтрокПредпросмотра(Колонки, Строки) Экспорт
    Таблица = Новый ТаблицаЗначений;
    Для Индекс = 0 По Колонки.Количество() - 1 Цикл
        Таблица.Колонки.Добавить("Колонка" + XMLСтрока(Индекс + 1), Новый ОписаниеТипов("Строка"), Поле(Колонки[Индекс], "name"));
    КонецЦикла;
    Для Каждого СтрокаРезультата Из Строки Цикл
        Если Таблица.Количество() = 20 Тогда Прервать; КонецЕсли;
        СтрокаТаблицы = Таблица.Добавить();
        Для Индекс = 0 По Колонки.Количество() - 1 Цикл
            Узел = Поле(СтрокаРезультата, Поле(Колонки[Индекс], "name"));
            Если Поле(Узел, "kind") = "Null" Тогда Представление = "NULL";
            ИначеЕсли Поле(Узел, "kind") = "Undefined" Тогда Представление = "Неопределено";
            Иначе Представление = ПредставлениеЗначенияРедактора(JSONИзЗначения(Узел)); КонецЕсли;
            СтрокаТаблицы[Индекс] = Представление;
        КонецЦикла;
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ДиагностикаUUIDПредпросмотра(ПравилаJSON, Идентификатор, ИмяНабора, Колонки) Экспорт
    Набор = НаборПравилаЗапроса(ЗначениеИзJSON(ПравилаJSON), Идентификатор, ИмяНабора);
    Если СтрРазделить("header,tablePart", ",").Найти(Поле(Набор, "role")) = Неопределено Тогда Возврат ""; КонецЕсли;
    Для Каждого Колонка Из Колонки Цикл
        Если Поле(Колонка, "name") <> "UUID" Тогда Продолжить; КонецЕсли;
        Допустим = Ложь;
        Для Каждого ИмяТипа Из Поле(Поле(Колонка, "type"), "types") Цикл
            Если ИмяТипа = "UUID" Или ИмяТипа = "String" Тогда Допустим = Истина;
            ИначеЕсли ИмяТипа <> "Null" Тогда Допустим = Ложь; Прервать; КонецЕсли;
        КонецЦикла;
        Если Допустим Тогда Возврат ""; КонецЕсли;
        Возврат СтрШаблон(НСтр("ru='Правило %1, набор %2: служебная колонка UUID должна иметь тип Уникальный идентификатор или Строка. Описание остальных колонок сохранено.'"), Идентификатор, ИмяНабора);
    КонецЦикла;
    Возврат СтрШаблон(НСтр("ru='Правило %1, набор %2: отсутствует обязательная служебная колонка UUID. Остальные колонки доступны для настройки; подготовка обмена потребует UUID.'"), Идентификатор, ИмяНабора);
КонецФункции
Функция ИспользованиеПризнаковУчетаОбмена(ПланСчетовМД)
    Результат = Новый Соответствие;
    Для Каждого Признак Из ПланСчетовМД.ПризнакиУчета Цикл
        Использования = Новый Массив; Числовые = 0; Ссылочные = 0; Неподдержано = Ложь;
        Для Каждого Регистр Из Метаданные.РегистрыБухгалтерии Цикл
            Если Регистр.ПланСчетов <> ПланСчетовМД Тогда Продолжить; КонецЕсли;
            Для Каждого Коллекция Из Новый Структура("resource,dimension", Регистр.Ресурсы, Регистр.Измерения) Цикл
                Для Каждого ПолеМД Из Коллекция.Значение Цикл
                    Если ПолеМД.ПризнакУчета <> Признак Тогда Продолжить; КонецЕсли;
                    Типы = ПолеМД.Тип.Типы(); Роль = "unknown";
                    Если Не ПолеМД.Балансовый И Типы.Количество() = 1 Тогда
                        Если Коллекция.Ключ = "resource" И Типы[0] = Тип("Число") Тогда Роль = "number"; Числовые = Числовые + 1;
                        ИначеЕсли Коллекция.Ключ = "dimension" И Лев(ОписаниеТипаВКонтракте(Типы[0]), 11) = "Справочник." Тогда Роль = "reference"; Ссылочные = Ссылочные + 1;
                        КонецЕсли;
                    КонецЕсли;
                    Если Роль = "unknown" Тогда Неподдержано = Истина; КонецЕсли;
                    Использования.Добавить(Новый Структура("register,field,kind,balance,type,role", Регистр.ПолноеИмя(), ПолеМД.Имя, Коллекция.Ключ, ПолеМД.Балансовый, КодироватьОписаниеТипов(ПолеМД.Тип), Роль));
                КонецЦикла;
            КонецЦикла;
        КонецЦикла;
        Роль = "unknown";
        Если Не Неподдержано И Числовые > 0 Тогда
            Если Ссылочные = 0 Тогда Роль = "quantity"; Иначе Роль = "currency"; КонецЕсли;
        КонецЕсли;
        Результат.Вставить(Признак.Имя, Новый Структура("role,uses", Роль, Использования));
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ОписаниеИспользованияПризнака(Свойства, Имя)
    Узел = Поле(Свойства, "accountingFlagUses");
    Если Поле(Узел, "kind", "") <> "String" Тогда Возврат Неопределено; КонецЕсли;
    Возврат Поле(ЗначениеИзJSON(Поле(Узел, "value")), Имя);
КонецФункции
Процедура ДобавитьРазличиеПризнакаУчета(Итог, Ключ, СвойстваИсточника, СвойстваЦели, ОбъявленныеРоли)
    Имя = Сред(Ключ, 6); Источник = Поле(СвойстваИсточника, Ключ); Цель = Поле(СвойстваЦели, Ключ);
    ОписаниеИсточника = ОписаниеИспользованияПризнака(СвойстваИсточника, Имя); ОписаниеЦели = ОписаниеИспользованияПризнака(СвойстваЦели, Имя);
    РольИсточника = Поле(ОписаниеИсточника, "role", "unknown"); РольЦели = Поле(ОписаниеЦели, "role", "unknown");
    Роль = Поле(ОбъявленныеРоли, Имя, "");
    Если СтрРазделить("quantity,currency", ",").Найти(Роль) = Неопределено
        Или (Источник <> Неопределено И РольИсточника <> Роль) Или (Цель <> Неопределено И РольЦели <> Роль)
        Или (Источник <> Неопределено И Поле(Источник, "kind", "") <> "Boolean") Или (Цель <> Неопределено И Поле(Цель, "kind", "") <> "Boolean") Тогда
        Итог.blocking.Добавить(СтрШаблон(НСтр("ru='Неизвестный либо несовместимый признак учёта %1: его применимость к количественным/валютным полям не подтверждена метаданными.'"), Имя)); Возврат;
    КонецЕсли;
    Вид = ?(Поле(Цель, "value", Ложь), "addAccountingFlag", "removeAccountingFlag");
    Итог.differences.Добавить(Новый Структура("kind,flag,role,source,target,sourceUses,targetUses,consequence", Вид, Имя, Роль, Источник, Цель, ОписаниеИсточника, ОписаниеЦели,
        "target applicability; discard only inapplicable fields after confirmation; prepare all additionally applicable fields explicitly"));
КонецПроцедуры
Функция ПодтвержденаПотеряПризнака(План, ИсходныйСчет, ИмяПризнака)
    Ключ = КлючСсылкиСопоставления(ИсходныйСчет);
    Для Каждого Операция Из План.operations Цикл
        Если Операция.key <> Ключ Тогда Продолжить; КонецЕсли;
        Совместимость = Поле(Операция, "accountingCompatibility");
        Если Поле(Совместимость, "status", "") <> "confirmed" Тогда Возврат Ложь; КонецЕсли;
        Для Каждого Различие Из Поле(Совместимость, "differences") Цикл
            Если Поле(Различие, "kind") = "removeAccountingFlag" И Поле(Различие, "flag") = ИмяПризнака Тогда Возврат Истина; КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Возврат Ложь;
КонецФункции
Функция РолиПризнаковУчетаПравила(ПравилаJSON, Идентификатор, СхемаJSON = "") Экспорт
    Правила = ПравилаРедактораИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Таблица = ТаблицаТекстаПредпросмотра("Признак,Роль"); Имена = Новый Соответствие;
    Если СтрРазделить(Поле(Правило, "targetType"), ".")[0] <> "ПланСчетов" Тогда Возврат Таблица; КонецЕсли;
    МД = Метаданные.НайтиПоПолномуИмени(Поле(Правило, "sourceType"));
    Если МД <> Неопределено И СтрРазделить(МД.ПолноеИмя(), ".")[0] = "ПланСчетов" Тогда
        Для Каждого Признак Из МД.ПризнакиУчета Цикл Имена.Вставить(Признак.Имя, Истина); КонецЦикла;
    КонецЕсли;
    Если ЭтоОбъектJSON(СхемаJSON) Или Не ПустаяСтрока(СхемаJSON) Тогда
        Цель = ДоступныйКонтрактОбъектаПроекта(СхемаРедактораИзJSON(СхемаJSON), Поле(Правило, "targetType"));
        Узел = Поле(Поле(Цель, "specialProperties"), "accountingFlagUses");
        Если Поле(Узел, "kind", "") = "String" Тогда Для Каждого Пара Из ЗначениеИзJSON(Поле(Узел, "value")) Цикл Имена.Вставить(Пара.Ключ, Истина); КонецЦикла; КонецЕсли;
    КонецЕсли;
    Роли = Поле(Правило, "accountingFlagRoles", Новый Соответствие);
    Для Каждого Пара Из Роли Цикл Имена.Вставить(Пара.Ключ, Истина); КонецЦикла;
    Для Каждого Пара Из Имена Цикл Строка = Таблица.Добавить(); Строка.Признак = Пара.Ключ; Строка.Роль = Поле(Роли, Пара.Ключ, ""); КонецЦикла;
    Таблица.Сортировать("Признак"); Возврат Таблица;
КонецФункции
Функция ПрименитьРолиПризнаковУчетаПравила(ПравилаJSON, Идентификатор, Таблица) Экспорт
    Правила = ПравилаРедактораИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор); Роли = Новый Соответствие;
    Если СтрРазделить(Поле(Правило, "targetType"), ".")[0] <> "ПланСчетов" Тогда ОшибкаКонтракта("accounting.roles.kind", НСтр("ru='Роли признаков применяются только к правилу плана счетов.'")); КонецЕсли;
    Для Каждого Строка Из Таблица Цикл
        Если ПустаяСтрока(Строка.Роль) Тогда Продолжить; КонецЕсли;
        Если ПустаяСтрока(Строка.Признак) Или СтрРазделить("quantity,currency", ",").Найти(Строка.Роль) = Неопределено Тогда ОшибкаКонтракта("accounting.roles.value", НСтр("ru='Укажите машинное имя признака и его количественную или валютную роль. Неизвестные признаки не разрешаются автоматически.'")); КонецЕсли;
        ДобавитьУникальныйКлюч(Роли, Строка.Признак, "accounting.roles.duplicate"); Роли.Вставить(Строка.Признак, Строка.Роль);
    КонецЦикла;
    Если Роли.Количество() > 0 Тогда Правило.Вставить("accountingFlagRoles", Роли); Иначе Правило.Удалить("accountingFlagRoles"); КонецЕсли;
    ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции
Функция НеприменимыеПоляБухгалтерскойСтроки(МД, Вход, Правила, Разрешенные, План)
    Результат = Новый Соответствие; ПустойНабор = РегистрыБухгалтерии[МД.Имя].СоздатьНаборЗаписей(); Пустая = ПустойНабор.Добавить();
    Для Каждого Сторона Из СтороныРегистраБухгалтерии(МД.Корреспонденция) Цикл
        УзелСчета = Поле(Вход, "Счет" + Сторона); Если УзелСчета = Неопределено Тогда Продолжить; КонецЕсли;
        РазрешенныйСчет = РазрешитьЗначениеПакета(УзелСчета, Разрешенные, Правила);
        Если РазрешенныйСчет.resolved Тогда Пустая["Счет" + Сторона] = РазрешенныйСчет.value; КонецЕсли;
    КонецЦикла;
    Для Каждого Коллекция Из Новый Структура("resources,dimensions", МД.Ресурсы, МД.Измерения) Цикл
        Для Каждого ПолеМД Из Коллекция.Значение Цикл
            Признак = ПолеМД.ПризнакУчета; Если Признак = Неопределено Тогда Продолжить; КонецЕсли;
            Для Каждого Сторона Из СтороныРегистраБухгалтерии(МД.Корреспонденция И Не ПолеМД.Балансовый) Цикл
                Исходный = Поле(Вход, "Счет" + Сторона); Если Исходный = Неопределено Тогда Продолжить; КонецЕсли;
                Счет = РазрешитьЗначениеПакета(Исходный, Разрешенные, Правила);
                Если Не Счет.resolved Тогда Продолжить; КонецЕсли;
                Если Не Счет.value[Признак.Имя] Тогда
                    Имя = ПолеМД.Имя + Сторона;
                    Пустое = Пустая[Имя];
                    // Штатное перечитывание неприменимого измерения даёт Null, а не неинициализированное значение новой строки.
                    Если Коллекция.Ключ = "dimensions" И Пустое = Неопределено Тогда Пустое = Null; КонецЕсли;
                    Результат.Вставить(Имя, Новый Структура("empty,discard", НормализоватьЗначение(Пустое), ПодтвержденаПотеряПризнака(План, Исходный, Признак.Имя)));
                КонецЕсли;
            КонецЦикла;
        КонецЦикла;
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ОписаниеПланаИнтерфейса(План) Экспорт
    Возврат Новый Структура("planId,planFile,source,target,path,directory", План.planId, План.planFile, План.source, План.target, План.path, План.directory);
КонецФункции
Функция ПостроитьПроекциюЗагрузки(План, Ручные = Неопределено) Экспорт
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Если Ручные = Неопределено Тогда Ручные = План.manual; КонецЕсли;
    Таблица = ТаблицаТекстаПредпросмотра("Ключ,ТипИсточника,UUIDИсточника,ТипПриемника,UUIDПриемника,Источник,Приемник,Действие,Статус,Причина,РучнойUUID,КлючЗаписи,Наборы");
    Группы = Новый Соответствие; Индекс = Новый Соответствие; ПоКлючу = Новый Соответствие; Признаки054 = Новый Соответствие;
    Для Каждого Операция Из План.operations Цикл
        Строка = Таблица.Добавить(); Строка.Ключ = Операция.key;
        Строка.ТипИсточника = Поле(Операция.source, "type", Поле(Операция.rule, "sourceType", ""));
        Строка.ТипПриемника = Поле(Операция.rule, "targetType", "");
        Строка.UUIDИсточника = Поле(Операция.source, "uuid", ""); Строка.UUIDПриемника = Поле(Операция.target, "uuid", "");
        Строка.Источник = ПредставлениеИсточникаЗагрузки(Операция); Строка.Приемник = Строка.UUIDПриемника;
        Строка.Действие = Операция.action; Строка.Статус = Поле(Операция, "matchStatus", ""); Строка.Причина = Операция.reason;
        Строка.РучнойUUID = Поле(Ручные, Операция.key, "");
        Если Поле(Операция, "kind", "") = "independent" Тогда Строка.КлючЗаписи = JSONИзЗначения(Поле(Операция.target, "key")); КонецЕсли;
        Замены = Новый Массив;
        Для Каждого Набор Из Поле(Операция, "sets", Новый Массив) Цикл
            Было = 0;
            Для Каждого Прежний Из Поле(Операция.before, "sets", Новый Массив) Цикл
                Если Поле(Прежний, "name") = Поле(Набор, "name") Тогда Было = Поле(Прежний, "rows").Количество(); КонецЕсли;
            КонецЦикла;
            Замены.Добавить(Поле(Набор, "name") + ": " + Строка(Было) + " → " + Строка(Поле(Набор, "rows").Количество()));
        КонецЦикла;
        Строка.Наборы = СтрСоединить(Замены, "; ");
        Группа = Группы.Получить(Строка.ТипПриемника);
        Если Группа = Неопределено Тогда
            Группа = Новый Структура("Тип,Объект,Всего,Найдено,Создание,Обновление,БезЗаписи,Проблемы", Строка.ТипПриемника, Строка.ТипПриемника, 0, 0, 0, 0, 0, 0);
            ОписаниеМетаданных = Метаданные.НайтиПоПолномуИмени(Строка.ТипПриемника);
            Если ОписаниеМетаданных <> Неопределено Тогда Группа.Объект = Строка(ОписаниеМетаданных.Синоним); КонецЕсли;
            Группы.Вставить(Строка.ТипПриемника, Группа);
        КонецЕсли;
        Группа.Всего = Группа.Всего + 1;
        Найдено = Не ПустаяСтрока(Строка.UUIDПриемника) И Операция.action <> "create" И Поле(Операция, "matchMethod", "") <> "plannedCreate";
        Если Найдено Тогда Группа.Найдено = Группа.Найдено + 1; КонецЕсли;
        Если Операция.action = "create" Тогда Группа.Создание = Группа.Создание + 1; КонецЕсли;
        Если Операция.action = "update" Тогда Группа.Обновление = Группа.Обновление + 1; КонецЕсли;
        Если Операция.action = "skip" Или Операция.action = "noop" Тогда Группа.БезЗаписи = Группа.БезЗаписи + 1; КонецЕсли;
        Если Операция.action = "blocked" Тогда Группа.Проблемы = Группа.Проблемы + 1; КонецЕсли;
        Категории = Новый Массив; Категории.Добавить("all");
        Если Найдено Тогда Категории.Добавить("found"); КонецЕсли;
        Если Операция.action = "create" Тогда Категории.Добавить("create"); КонецЕсли;
        Если Операция.action = "update" Тогда Категории.Добавить("update"); КонецЕсли;
        Если Строка.Статус = "notFound" Или Строка.Статус = "waiting" Или Строка.Статус = "stale" Тогда Категории.Добавить("unmatched"); КонецЕсли;
        Если Строка.Статус = "conflict" Тогда Категории.Добавить("ambiguous"); КонецЕсли;
        Если Операция.action = "blocked" Тогда Категории.Добавить("error"); КонецЕсли;
        Если Операция.action = "skip" Или Операция.action = "noop" Тогда Категории.Добавить("skip"); КонецЕсли;
        Для Каждого Категория Из Категории Цикл
            КлючИндекса = Строка.ТипПриемника + "|" + Категория; Список = Индекс.Получить(КлючИндекса);
            Если Список = Неопределено Тогда Список = Новый Массив; Индекс.Вставить(КлючИндекса, Список); КонецЕсли;
            Список.Добавить(Таблица.Количество() - 1);
        КонецЦикла;
        ПоКлючу.Вставить(Операция.key, Таблица.Количество() - 1);
        Признаки054.Вставить(Операция.key, Новый Структура("group,fields", Поле(Операция, "isGroup", Ложь), Операция.sourceFields));
    КонецЦикла;
    Сводка = ТаблицаТекстаПредпросмотра("Тип,Объект,Всего,Найдено,Создание,Обновление,БезЗаписи,Проблемы");
    Для Каждого Пара Из Группы Цикл ЗаполнитьЗначенияСвойств(Сводка.Добавить(), Пара.Значение); КонецЦикла;
    Сводка.Сортировать("Тип");
    Возврат Новый Структура("descriptor,rows,index,keys,summary,manual,dirty,projectionMs,traits054", ОписаниеПланаИнтерфейса(План), Таблица, Индекс, ПоКлючу, Сводка, Ручные, Ложь, ТекущаяУниверсальнаяДатаВМиллисекундах() - Начало, Признаки054);
КонецФункции
Функция ПредставлениеИсточникаЗагрузки(Операция)
    Для Каждого Имя Из СтрРазделить("Наименование,Номер,Код", ",") Цикл
        Узел = Поле(Операция.sourceFields, Имя);
        Если Поле(Узел, "kind", "") = "String" И Не ПустаяСтрока(Поле(Узел, "value", "")) Тогда Возврат Лев(Поле(Узел, "value"), 200); КонецЕсли;
    КонецЦикла;
    Возврат Поле(Операция.source, "uuid", Операция.key);
КонецФункции
Функция ПорцияПроекцииЗагрузки(Проекция, ТипОбъекта, Отбор, Смещение = 0) Экспорт
    Список = Проекция.index.Получить(ТипОбъекта + "|" + Отбор); Всего = 0;
    Таблица = Проекция.rows.СкопироватьКолонки();
    Если Список <> Неопределено Тогда
        Всего = Список.Количество();
        Для Номер = Макс(0, Смещение) По Мин(Всего - 1, Смещение + 199) Цикл
            ЗаполнитьЗначенияСвойств(Таблица.Добавить(), Проекция.rows[Список[Номер]]);
        КонецЦикла;
    КонецЕсли;
    ПредставленияПорцииЗагрузки(Таблица);
    Возврат Новый Структура("planId,rows,total,offset", Проекция.descriptor.planId, Таблица, Всего, Смещение);
КонецФункции
Процедура ПредставленияПорцииЗагрузки(Таблица)
    Типы = Новый Соответствие;
    Для Каждого Строка Из Таблица Цикл
        Если ПустаяСтрока(Строка.UUIDПриемника) Или Строка.Действие = "create" Тогда Продолжить; КонецЕсли;
        Ссылки = Типы.Получить(Строка.ТипПриемника);
        Если Ссылки = Неопределено Тогда Ссылки = Новый Массив; Типы.Вставить(Строка.ТипПриемника, Ссылки); КонецЕсли;
        Ссылки.Добавить(СсылкаНазначенияЗагрузки(Новый Структура("type,uuid", Строка.ТипПриемника, Строка.UUIDПриемника)));
    КонецЦикла;
    Представления = Новый Соответствие;
    Для Каждого Пара Из Типы Цикл
        Запрос = Новый Запрос("ВЫБРАТЬ Ссылка, ПРЕДСТАВЛЕНИЕ(Ссылка) КАК Представление ИЗ " + Пара.Ключ + " ГДЕ Ссылка В (&Ссылки)");
        Запрос.УстановитьПараметр("Ссылки", Пара.Значение); Выборка = Запрос.Выполнить().Выбрать();
        Пока Выборка.Следующий() Цикл Представления.Вставить(Выборка.Ссылка, Выборка.Представление); КонецЦикла;
    КонецЦикла;
    Для Каждого Строка Из Таблица Цикл
        Если ПустаяСтрока(Строка.UUIDПриемника) Или Строка.Действие = "create" Тогда Продолжить; КонецЕсли;
        Значение = Представления.Получить(СсылкаНазначенияЗагрузки(Новый Структура("type,uuid", Строка.ТипПриемника, Строка.UUIDПриемника)));
        Если Значение <> Неопределено Тогда Строка.Приемник = Значение; КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Функция ИзменитьРучноеРешениеЗагрузки(Проекция, Ключ, UUID) Экспорт
    Номер = Проекция.keys.Получить(Ключ);
    Если Номер = Неопределено Или ПустаяСтрока(Проекция.rows[Номер].UUIDИсточника) Тогда ОшибкаКонтракта("load.manual", НСтр("ru='Ручное соответствие допустимо только для ссылочного объекта плана.'")); КонецЕсли;
    UUID = СокрЛП(UUID);
    Если Не ПустаяСтрока(UUID) Тогда
        UUID = ПроверенныйUUIDПроекта(UUID);
        Ссылка = СсылкаНазначенияЗагрузки(Новый Структура("type,uuid", Проекция.rows[Номер].ТипПриемника, UUID));
        ПроверитьРучнуюЦельЗагрузки(Проекция, Ключ, Ссылка);
        Проекция.manual.Вставить(Ключ, UUID);
    Иначе Проекция.manual.Удалить(Ключ); КонецЕсли;
    Строка = Проекция.rows[Номер]; Строка.РучнойUUID = UUID; Проекция.dirty = Истина;
    Строка.UUIDПриемника = UUID; Строка.Приемник = ?(ПустаяСтрока(UUID), "", Строка(Ссылка));
    Строка.Действие = "requiresRecalculation"; Строка.Статус = ?(ПустаяСтрока(UUID), "cleared", "manualPending");
    Строка.Причина = НСтр("ru='Результат и сводка требуют полного пересчёта; запись запрещена.'");
    Возврат Новый Структура("key,uuid,presentation,method,dirty", Ключ, UUID, Строка.Приемник, Строка.Статус, Истина);
КонецФункции
Функция ПланДляЗаписиИнтерфейса(Проекция, Корень, Приемник, Путь) Экспорт
    СвойКонтекст054 = Поле(АктивныеЗамерыПодготовки, "operation", "") <> "loading";
    Если СвойКонтекст054 Тогда
        Корень = КореньКаталогаПроекта(Корень);
        Замеры054 = НачатьЗамерыЗагрузки("openPlan", Корень + "/Loading");
        Замеры054.current.planId = Поле(Проекция.descriptor, "planId", "");
    КонецЕсли;
    Попытка
        План054 = ПланДляЗаписиИнтерфейсаБезНаблюдения(Проекция, Корень, Приемник, Путь);
        Если СвойКонтекст054 Тогда КонтекстПланаЗамеров(План054); ЗавершитьЗамерыЗагрузки(Замеры054, "ready"); КонецЕсли;
    Исключение
        Если СвойКонтекст054 Тогда ЗавершитьЗамерыЗагрузки(Замеры054, "failed"); КонецЕсли;
        ВызватьИсключение;
    КонецПопытки;
    Возврат План054;
КонецФункции
Функция ПланДляЗаписиИнтерфейсаБезНаблюдения(Проекция, Корень, Приемник, Путь)
    Если Проекция.dirty Тогда ОшибкаКонтракта("load.dirty", НСтр("ru='Ручные решения изменены. Повторите подготовку плана.'")); КонецЕсли;
    Описание = СтруктураКонтекстаЗагрузки(Проекция.descriptor);
    Если Описание.target <> Приемник Или Не СовпадаютСерверныеПути(Описание.path, Путь) Или Не СовпадаютСерверныеПути(Описание.directory, Корень + "/Loading/" + Описание.source + "-" + Приемник) Тогда ОшибкаКонтракта("load.context", НСтр("ru='Контекст загрузки изменился. Подготовьте новый план.'")); КонецЕсли;
    План = ПрочитатьПланЗагрузки(Описание.planFile, Описание.source, Описание.target);
    Если План.planId <> Описание.planId Тогда ОшибкаКонтракта("load.revision", НСтр("ru='Редакция плана изменилась.'")); КонецЕсли;
    Возврат План;
КонецФункции
Функция СтруктураКонтекстаЗагрузки(Значение) Экспорт
    Результат = Новый Структура;
    Для Каждого Пара Из Значение Цикл Результат.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ИзмененыПравилаПроекта(РабочиеJSON, БазовыеJSON) Экспорт
    Если ПустаяСтрока(РабочиеJSON) Тогда Возврат Ложь; КонецЕсли;
    Если РабочиеJSON = БазовыеJSON Тогда Возврат Ложь; КонецЕсли;
    Если ПустаяСтрока(БазовыеJSON) Тогда Возврат Истина; КонецЕсли;
    Возврат Не РавныЗначенияКонтракта(ЗначениеИзJSON(РабочиеJSON), ЗначениеИзJSON(БазовыеJSON));
КонецФункции
Функция ИсключитьПравилоПроекта(ПравилаJSON, Идентификатор) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Объекты = Поле(Правила, "objects");
    Если ЭтоПравилоПеречисления(Идентификатор) Тогда
        ПараТипов = ПараПеречисленийПроекта(Правила, Идентификатор); Источник = Поле(ПараТипов, "source");
        Карты = Новый Массив; Значения = Новый Массив;
        Для Каждого Карта Из Поле(Правила, "metadataMappings", Новый Массив) Цикл Если Поле(Карта, "source") <> Источник Тогда Карты.Добавить(Карта); КонецЕсли; КонецЦикла;
        Для Каждого Карта Из Поле(Правила, "enumMappings", Новый Массив) Цикл Если Поле(Карта, "sourceType") <> Источник Тогда Значения.Добавить(Карта); КонецЕсли; КонецЦикла;
        Правила.Вставить("metadataMappings", Карты); Правила.Вставить("enumMappings", Значения); Возврат JSONИзЗначения(Правила);
    КонецЕсли;
    Найденный = -1;
    Для Индекс = 0 По Объекты.Количество() - 1 Цикл Если Поле(Объекты[Индекс], "ruleId") = Идентификатор Тогда Найденный = Индекс; КонецЕсли; КонецЦикла;
    Если Найденный < 0 Тогда ОшибкаКонтракта("project.rule", НСтр("ru='Правило уже отсутствует в наборе.'")); КонецЕсли;
    ТипИсточника = Поле(Объекты[Найденный], "sourceType"); Объекты.Удалить(Найденный); АктуализироватьКартыНазначений(Правила, ТипИсточника); Возврат JSONИзЗначения(Правила);
КонецФункции
Процедура ПроверитьИмяНабораПроекта(Имя) Экспорт
    ПроверенноеИмяПроекта(Имя);
КонецПроцедуры
Функция ПрименитьРасширенныйДокументПроекта(ИсходныеJSON, НовыеJSON) Экспорт
    Было = ЗначениеИзJSON(ИсходныеJSON); Стало = ЗначениеИзJSON(НовыеJSON); ПроверитьКонтракт("rules", Стало);
    Для Каждого Имя Из СтрРазделить("rulesId,sourceParticipantId,targetParticipantId,revision", ",") Цикл
        Если Поле(Было, Имя) <> Поле(Стало, Имя) Тогда ОшибкаКонтракта("project.advanced", НСтр("ru='Изменение идентификатора, направления или редакции через редактор запрещено.'")); КонецЕсли;
    КонецЦикла;
    Для Каждого Правило Из Поле(Было, "objects") Цикл
        Для Каждого Новое Из Поле(Стало, "objects") Цикл
            Если Поле(Новое, "ruleId") = Поле(Правило, "ruleId") И (Не РавныЗначенияКонтракта(Поле(Новое, "identity"), Поле(Правило, "identity")) Или Поле(Новое, "sourceType") <> Поле(Правило, "sourceType")) Тогда
                ОшибкаКонтракта("project.identity", НСтр("ru='Изменение идентичности под прежним ruleId запрещено.'"));
            КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Возврат JSONИзЗначения(Стало);
КонецФункции
Функция ПроекцияПравилПроекта(ПравилаJSON, ПроверенныеПравила = Неопределено) Экспорт
    Дерево = Новый ДеревоЗначений;
    Для Каждого Колонка Из СтрРазделить("Идентификатор,Имя,Источник,Приемник,Политика,Провайдер,Состояние", ",") Цикл Дерево.Колонки.Добавить(Колонка, Новый ОписаниеТипов("Строка")); КонецЦикла;
    Виды = Новый Соответствие;
    Виды.Вставить("Константа", "Константы"); Виды.Вставить("Справочник", "Справочники"); Виды.Вставить("Документ", "Документы"); Виды.Вставить("Перечисление", "Перечисления");
    Виды.Вставить("ПланВидовХарактеристик", "Планы видов характеристик"); Виды.Вставить("ПланСчетов", "Планы счетов");
    Виды.Вставить("ПланВидовРасчета", "Планы видов расчёта");
    Виды.Вставить("РегистрСведений", "Регистры сведений"); Виды.Вставить("РегистрНакопления", "Регистры накопления"); Виды.Вставить("РегистрБухгалтерии", "Регистры бухгалтерии");
    Группы = Новый Соответствие;
    Для Каждого Пара Из Виды Цикл СтрокаГруппы = Дерево.Строки.Добавить(); СтрокаГруппы.Имя = Пара.Значение; Группы.Вставить(Пара.Ключ, СтрокаГруппы); КонецЦикла;
    Если ПустаяСтрока(ПравилаJSON) Тогда Возврат Дерево; КонецЕсли;
    Правила = ПроверенныеПравила;
    Если Правила = Неопределено Тогда
        Правила = ЗначениеИзJSON(ПравилаJSON);
        ПроверитьКонтракт("rules", Правила);
    КонецЕсли;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Вид = СтрРазделить(Поле(Правило, "targetType"), ".")[0]; Группа = Группы.Получить(Вид);
        Если Группа = Неопределено Тогда ОшибкаКонтракта("project.tree", НСтр("ru='Неподдерживаемый вид правила.'")); КонецЕсли;
        СтрокаПравила = Группа.Строки.Добавить(); СтрокаПравила.Идентификатор = Поле(Правило, "ruleId");
        СтрокаПравила.Имя = Поле(Правило, "targetType"); СтрокаПравила.Источник = Поле(Правило, "sourceType"); СтрокаПравила.Приемник = Поле(Правило, "targetType");
        Политики = Новый Соответствие; Политики.Вставить("explicit", "Самостоятельно"); Политики.Вставить("fullDependency", "По зависимостям");
        СтрокаПравила.Политика = Политики.Получить(Поле(Правило, "selection"));
        Провайдеры = Новый Соответствие;
        Для Каждого Набор Из Поле(Правило, "datasets") Цикл Провайдеры.Вставить(Поле(Набор, "provider"), Истина); КонецЦикла;
        СтрокаПравила.Провайдер = ?(Провайдеры.Количество() > 1, "Смешанный", ?(Провайдеры.Получить("query") = Истина, "Запрос", "Авто"));
        СтрокаПравила.Состояние = НСтр("ru='Требует проверки'");
    КонецЦикла;
    Для Каждого Карта Из Поле(Правила, "metadataMappings", Новый Массив) Цикл
        Если Лев(Поле(Карта, "source"), 13) <> "Перечисление." Тогда Продолжить; КонецЕсли;
        СтрокаПравила = Группы.Получить("Перечисление").Строки.Добавить();
        СтрокаПравила.Идентификатор = ИдентификаторПравилаПеречисления(Поле(Карта, "source"));
        СтрокаПравила.Источник = Поле(Карта, "source"); СтрокаПравила.Приемник = Поле(Карта, "target");
        СтрокаПравила.Имя = СтрокаПравила.Источник + " → " + СтрокаПравила.Приемник;
        СтрокаПравила.Провайдер = "Соответствия значений"; СтрокаПравила.Состояние = НСтр("ru='Требует проверки'");
    КонецЦикла;
    Возврат Дерево;
КонецФункции
Функция ПустаяДиагностикаПроекта() Экспорт
    Возврат ТаблицаТекстаПредпросмотра("Правило,Поле,Уровень,Описание,Код,Фаза,Количество");
КонецФункции
Функция ОписаниеРегистраБухгалтерииОбмена(МД)
    Набор = РегистрыБухгалтерии[МД.Имя].СоздатьНаборЗаписей(); Поля = Новый Массив;
    Для Каждого Колонка Из Набор.Выгрузить().Колонки Цикл
        Если Колонка.Имя = "МоментВремени" Тогда Продолжить; КонецЕсли;
        Поля.Добавить(Новый Структура("name,type,standard,readOnly,required", Колонка.Имя, КодироватьОписаниеТипов(Колонка.ТипЗначения), Истина,
            Колонка.Имя = "Регистратор" Или Колонка.Имя = "НомерСтроки", Ложь));
    КонецЦикла;
    Регистраторы = Новый Массив;
    Для Каждого Тип Из МД.СтандартныеРеквизиты.Регистратор.Тип.Типы() Цикл Регистраторы.Добавить(ОписаниеТипаВКонтракте(Тип)); КонецЦикла;
    Свойства = Новый Соответствие; Свойства.Вставить("correspondence", НормализоватьЗначение(МД.Корреспонденция));
    Свойства.Вставить("accountPlan", Новый Структура("kind,name", "Type", МД.ПланСчетов.ПолноеИмя()));
    Возврат Новый Структура("kind,name,fields,tableParts,ownerTypes,hierarchy,predefined,recorders,keyFields,specialProperties,contractOrigin",
        "AccountingRegister", МД.ПолноеИмя(), Поля, Новый Массив, Новый Массив, "none", Новый Массив, Регистраторы, МассивИзОдногоЗначения("Регистратор"), Свойства, "actualSource");
КонецФункции
Функция ЭтоПозиционноеПолеСубконто(Имя)
    Возврат СтрПодобнаПоРегулярномуВыражению(Имя, "^(ВидСубконто|Субконто)(Дт|Кт)?[1-9][0-9]*$");
КонецФункции
Функция СтороныРегистраБухгалтерии(Корреспонденция)
    Если Корреспонденция Тогда Возврат СтрРазделить("Дт,Кт", ","); КонецЕсли;
    Возврат МассивИзОдногоЗначения("");
КонецФункции
Функция ИмяСтороныАналитики(Сторона)
    Возврат ?(Сторона = "Дт", "debit", ?(Сторона = "Кт", "credit", "single"));
КонецФункции
Функция АналитикаБухгалтерииИзПолей(Поля, Корреспонденция)
    Аналитика = Новый Соответствие; Аналитика.Вставить("mode", ?(Корреспонденция, "correspondent", "single"));
    Для Каждого Сторона Из СтороныРегистраБухгалтерии(Корреспонденция) Цикл
        Пары = Новый Массив;
        Для Каждого ПолеПары Из Поля Цикл
            Если Не СтрПодобнаПоРегулярномуВыражению(ПолеПары.Ключ, "^ВидСубконто" + Сторона + "[1-9][0-9]*$") Тогда Продолжить; КонецЕсли;
            Вид = ПолеПары.Значение; Суффикс = Сред(ПолеПары.Ключ, СтрДлина("ВидСубконто") + 1); Значение = Поле(Поля, "Субконто" + Суффикс);
            Если Поле(Вид, "kind") = "EmptyRef" Тогда
                Если Значение <> Неопределено И СтрРазделить("Undefined,Null,EmptyRef", ",").Найти(Поле(Значение, "kind")) = Неопределено Тогда ОшибкаКонтракта("accounting.analytics.kind", НСтр("ru='Передано значение аналитики без вида субконто.'")); КонецЕсли;
                Продолжить;
            КонецЕсли;
            Если Поле(Вид, "kind") <> "Ref" Или Значение = Неопределено Тогда ОшибкаКонтракта("accounting.analytics.pair", НСтр("ru='Для аналитики требуются непустой вид субконто и явно переданное типизированное значение.'")); КонецЕсли;
            Пары.Добавить(Новый Структура("kind,value", Вид, Значение));
        КонецЦикла;
        Для Каждого ПолеПары Из Поля Цикл
            Если СтрПодобнаПоРегулярномуВыражению(ПолеПары.Ключ, "^Субконто" + Сторона + "[1-9][0-9]*$") И Не ЕстьПоле(Поля, "Вид" + ПолеПары.Ключ) Тогда ОшибкаКонтракта("accounting.analytics.kind", НСтр("ru='У значения аналитики отсутствует вид субконто. Позиция не заменяет вид.'")); КонецЕсли;
        КонецЦикла;
        ПроверитьПарыСубконто(Пары); Аналитика.Вставить(ИмяСтороныАналитики(Сторона), Пары);
    КонецЦикла;
    Возврат Аналитика;
КонецФункции
Функция МетаданныеПоляРегистраБухгалтерии(МД, Имя)
    Колонки = РегистрыБухгалтерии[МД.Имя].СоздатьНаборЗаписей().Выгрузить().Колонки; Колонка = Колонки.Найти(Имя);
    Если Колонка = Неопределено Или Имя = "МоментВремени" Тогда ОшибкаКонтракта("accounting.field", НСтр("ru='Поле отсутствует в фактическом бухгалтерском наборе.'")); КонецЕсли;
    Проверка = ПроверкаЗаполнения.НеПроверять; ИсходноеИмя = Имя;
    Для ПопыткаИмени = 1 По 2 Цикл
        Для Каждого Коллекция Из Новый Структура("dimensions,resources,attributes", МД.Измерения, МД.Ресурсы, МД.Реквизиты) Цикл
            ПолеМД = Коллекция.Значение.Найти(ИсходноеИмя);
            Если ПолеМД <> Неопределено Тогда Проверка = ПолеМД.ПроверкаЗаполнения; КонецЕсли;
        КонецЦикла;
        Если Прав(Имя, 2) <> "Дт" И Прав(Имя, 2) <> "Кт" Тогда Прервать; КонецЕсли;
        ИсходноеИмя = Лев(Имя, СтрДлина(Имя) - 2);
    КонецЦикла;
    Возврат Новый Структура("Имя,Тип,ПроверкаЗаполнения", Имя, Колонка.ТипЗначения, Проверка);
КонецФункции
Функция ПодготовитьСтрокиРегистраБухгалтерии(Данные, Настройки, МД, Правила, Разрешенные, План)
    Строки = Новый Массив;
    Для Каждого СтрокаДанных Из Данные Цикл
        Вход = Поле(СтрокаДанных, "fields", СтрокаДанных); Поля = Новый Соответствие; ПоляАналитики = Новый Соответствие;
        Неприменимые = НеприменимыеПоляБухгалтерскойСтроки(МД, Вход, Правила, Разрешенные, План);
        Для Каждого Настройка Из Настройки Цикл
            Имя = Поле(Настройка, "target");
            Если Не Поле(Настройка, "write") Или Имя = "Регистратор" Или Имя = "НомерСтроки" Тогда Продолжить; КонецЕсли;
            Если Не ЕстьПоле(Вход, Имя) Тогда ОшибкаКонтракта("accounting.field.missing", СтрШаблон(НСтр("ru='Не передано записываемое поле РБ: %1.'"), Имя)); КонецЕсли;
            Если ЭтоПозиционноеПолеСубконто(Имя) Тогда ПоляАналитики.Вставить(Имя, Поле(Вход, Имя)); Продолжить; КонецЕсли;
            Неприменимое = Неприменимые.Получить(Имя);
            Если Неприменимое <> Неопределено И Неприменимое.discard Тогда Поля.Вставить(Имя, Неприменимое.empty); Продолжить; КонецЕсли;
            Значение = РазрешитьЗначениеПакета(Поле(Вход, Имя), Разрешенные, Правила);
            Если Не Значение.resolved Тогда ОшибкаКонтракта("accounting.field.reference", НСтр("ru='Не разрешена ссылка поля бухгалтерского набора.'")); КонецЕсли;
            ОписаниеПоля = МетаданныеПоляРегистраБухгалтерии(МД, Имя);
            Если Неприменимое = Неопределено Или Не ТочноРавныПереносимыеЗначения(НормализоватьЗначение(Значение.value), Неприменимое.empty) Тогда ПроверитьЗначениеПоляЦели(ОписаниеПоля, Значение.value); КонецЕсли;
            Если Неприменимое = Неопределено И ОписаниеПоля.ПроверкаЗаполнения = ПроверкаЗаполнения.ВыдаватьОшибку И Не ЗначениеЗаполнено(Значение.value) Тогда ОшибкаКонтракта("accounting.field.required", СтрШаблон(НСтр("ru='Не заполнено обязательное поле РБ: %1.'"), Имя)); КонецЕсли;
            Поля.Вставить(Имя, НормализоватьЗначение(Значение.value));
        КонецЦикла;
        Для Каждого Пара Из Неприменимые Цикл Если Не ЕстьПоле(Поля, Пара.Ключ) Тогда Поля.Вставить(Пара.Ключ, Пара.Значение.empty); КонецЕсли; КонецЦикла;
        Для Каждого Имя Из СтрРазделить(?(МД.Корреспонденция, "Период,Активность,СчетДт,СчетКт", "Период,Активность,Счет,ВидДвижения"), ",") Цикл
            Если Не ЕстьПоле(Поля, Имя) Тогда ОшибкаКонтракта("accounting.standard", СтрШаблон(НСтр("ru='Не передано обязательное поле РБ: %1.'"), Имя)); КонецЕсли;
        КонецЦикла;
        Аналитика = Поле(СтрокаДанных, "analytics");
        НастроеннаяАналитика = АналитикаБухгалтерииИзПолей(ПоляАналитики, МД.Корреспонденция);
        Если Аналитика = Неопределено Тогда Аналитика = НастроеннаяАналитика;
        ИначеЕсли Не ТочноРавныПереносимыеЗначения(КаноническаяАналитикаБухгалтерии(Аналитика), КаноническаяАналитикаБухгалтерии(НастроеннаяАналитика)) Тогда ОшибкаКонтракта("accounting.analytics.contract", НСтр("ru='Логическая аналитика пакета отличается от явно настроенных полей и видов. Пересоздайте правила и пакет.'")); КонецЕсли;
        Если Поле(Аналитика, "mode") <> ?(МД.Корреспонденция, "correspondent", "single") Тогда ОшибкаКонтракта("accounting.mode", НСтр("ru='Режим корреспонденции источника и приёмника различается.'")); КонецЕсли;
        ИтогАналитики = Новый Соответствие; ИтогАналитики.Вставить("mode", Поле(Аналитика, "mode"));
        Для Каждого Сторона Из СтороныРегистраБухгалтерии(МД.Корреспонденция) Цикл
            ИмяСчета = "Счет" + Сторона; ИсходныйСчет = Поле(Вход, ИмяСчета);
            ОперацияСчета = Неопределено;
            Для Каждого Кандидат Из План.operations Цикл Если Кандидат.key = КлючСсылкиСопоставления(ИсходныйСчет) Тогда ОперацияСчета = Кандидат; КонецЕсли; КонецЦикла;
            Если ОперацияСчета = Неопределено Тогда ОшибкаКонтракта("accounting.account.evidence", НСтр("ru='Использованный счёт должен иметь отдельное правило matchOnly и исходную структуру в пакете.'")); КонецЕсли;
            Совместимость = Поле(ОперацияСчета, "accountingCompatibility");
            Если СтрРазделить("compatible,confirmed", ",").Найти(Поле(Совместимость, "status", "notChecked")) = Неопределено Тогда ОшибкаКонтракта("accounting.account.compatibility", ОперацияСчета.reason); КонецЕсли;
            Счет = ЗначениеНазначенияЗаписи(Поле(Поля, ИмяСчета), Правила);
            Если Счет.Пустая() Тогда ОшибкаКонтракта("accounting.account.empty", НСтр("ru='Для бухгалтерской строки требуется существующий непустой счёт.'")); КонецЕсли;
            Пары = ПодготовитьПарыСубконтоСчета(Поле(Аналитика, ИмяСтороныАналитики(Сторона)), Счет, Совместимость, Правила, Разрешенные);
            ИтогАналитики.Вставить(ИмяСтороныАналитики(Сторона), Пары);
        КонецЦикла;
        ПроверитьПрименимыеПоляРегистраБухгалтерии(МД, Поля, Правила);
        Поля.Вставить("analytics", ИтогАналитики); Строки.Добавить(Поля);
    КонецЦикла;
    Возврат Строки;
КонецФункции
Процедура ПроверитьПрименимыеПоляРегистраБухгалтерии(МД, Поля, Правила)
    Для Каждого Коллекция Из Новый Структура("dimensions,resources,attributes", МД.Измерения, МД.Ресурсы, МД.Реквизиты) Цикл
        Для Каждого ПолеМД Из Коллекция.Значение Цикл
            Если Коллекция.Ключ = "attributes" Тогда
                Если ПолеМД.ПроверкаЗаполнения = ПроверкаЗаполнения.ВыдаватьОшибку И Не ЕстьПоле(Поля, ПолеМД.Имя) Тогда ОшибкаКонтракта("accounting.field.required", НСтр("ru='Обязательный реквизит бухгалтерского набора не включён в запись.'")); КонецЕсли;
                Продолжить;
            КонецЕсли;
            Для Каждого Сторона Из СтороныРегистраБухгалтерии(МД.Корреспонденция И Не ПолеМД.Балансовый) Цикл
                Имя = ПолеМД.Имя + Сторона; Применимо = Истина; Признак = ПолеМД.ПризнакУчета;
                Если Признак <> Неопределено Тогда
                    Если ПустаяСтрока(Сторона) И МД.Корреспонденция Тогда
                        СчетДт = ЗначениеНазначенияЗаписи(Поле(Поля, "СчетДт"), Правила); СчетКт = ЗначениеНазначенияЗаписи(Поле(Поля, "СчетКт"), Правила); Применимо = СчетДт[Признак.Имя] Или СчетКт[Признак.Имя];
                    Иначе Счет = ЗначениеНазначенияЗаписи(Поле(Поля, "Счет" + Сторона), Правила); Применимо = Счет[Признак.Имя]; КонецЕсли;
                КонецЕсли;
                Если Применимо И Не ЕстьПоле(Поля, Имя) Тогда ОшибкаКонтракта("accounting.field.applicable", СтрШаблон(НСтр("ru='Не передано применимое поле бухгалтерского набора: %1. Подготовьте значение запросом; автоматический расчёт и подстановка нуля запрещены.'"), Имя)); КонецЕсли;
                Если Применимо И ПолеМД.ПроверкаЗаполнения = ПроверкаЗаполнения.ВыдаватьОшибку И Не ЗначениеЗаполнено(ЗначениеНазначенияЗаписи(Поле(Поля, Имя), Правила)) Тогда ОшибкаКонтракта("accounting.field.required", СтрШаблон(НСтр("ru='Не заполнено обязательное поле бухгалтерского набора: %1.'"), Имя)); КонецЕсли;
            КонецЦикла;
        КонецЦикла;
    КонецЦикла;
КонецПроцедуры
Функция КаноническаяАналитикаБухгалтерии(Аналитика)
    Результат = Новый Соответствие; Результат.Вставить("mode", Поле(Аналитика, "mode"));
    Для Каждого ПараСтороны Из Аналитика Цикл
        Если ПараСтороны.Ключ = "mode" Тогда Продолжить; КонецЕсли;
        Пары = Новый ТаблицаЗначений; Пары.Колонки.Добавить("Ключ"); Пары.Колонки.Добавить("Пара");
        Для Каждого Пара Из ПараСтороны.Значение Цикл Строка = Пары.Добавить(); Строка.Ключ = КаноническийКлюч(Поле(Пара, "kind")); Строка.Пара = Пара; КонецЦикла;
        Пары.Сортировать("Ключ"); Массив = Новый Массив; Для Каждого Строка Из Пары Цикл Массив.Добавить(Строка.Пара); КонецЦикла;
        Результат.Вставить(ПараСтороны.Ключ, Массив);
    КонецЦикла;
    Возврат Результат;
КонецФункции
Процедура ЗаписатьАналитикуБухгалтерииXML(Запись, Аналитика)
    Запись.ЗаписатьНачалоЭлемента("Analytics"); Запись.ЗаписатьАтрибут("mode", Поле(Аналитика, "mode"));
    Для Каждого Сторона Из СтороныРегистраБухгалтерии(Поле(Аналитика, "mode") = "correspondent") Цикл
        Имя = ИмяСтороныАналитики(Сторона); Тег = ?(Имя = "debit", "Debit", ?(Имя = "credit", "Credit", "Single")); Запись.ЗаписатьНачалоЭлемента(Тег);
        Для Каждого Пара Из Поле(Аналитика, Имя) Цикл
            Запись.ЗаписатьНачалоЭлемента("Subconto"); Запись.ЗаписатьНачалоЭлемента("Kind"); ЗаписатьXMLЗначение(Запись, Поле(Пара, "kind")); Запись.ЗаписатьКонецЭлемента();
            Запись.ЗаписатьНачалоЭлемента("Value"); ЗаписатьXMLЗначение(Запись, Поле(Пара, "value")); Запись.ЗаписатьКонецЭлемента(); Запись.ЗаписатьКонецЭлемента();
        КонецЦикла;
        Запись.ЗаписатьКонецЭлемента();
    КонецЦикла;
    Запись.ЗаписатьКонецЭлемента();
КонецПроцедуры
Функция ПодготовитьПарыСубконтоСчета(Исходные, Счет, Совместимость, Правила, Разрешенные)
    ПроверитьПарыСубконто(Исходные); Значения = Новый Соответствие;
    Для Каждого Пара Из Исходные Цикл
        Вид = РазрешитьЗначениеПакета(Поле(Пара, "kind"), Разрешенные, Правила);
        Если Не Вид.resolved Тогда ОшибкаКонтракта("accounting.kind.unresolved", НСтр("ru='Не разрешён необходимый вид аналитики.'")); КонецЕсли;
        Ключ = КлючСсылкиСопоставления(НормализоватьЗначение(Вид.value)); ДобавитьУникальныйКлюч(Значения, Ключ, "accounting.analytics.collision"); Значения.Вставить(Ключ, Поле(Пара, "value"));
    КонецЦикла;
    Результат = Новый Массив; СтруктураСчета = ОписаниеСтруктурыСчетаОбмена(Счет); Нужные = Новый Соответствие;
    Для Каждого ПараВида Из СтруктураСчета.subcontoKinds Цикл
        Вид = Поле(ПараВида, "kind"); Ключ = КлючСсылкиСопоставления(Вид); Нужные.Вставить(Ключ, Истина); Узел = Значения.Получить(Ключ);
        ТипЗначения = ЗначениеНазначенияЗаписи(Поле(Поле(ПараВида, "properties"), "valueType"), Правила);
        Если Узел = Неопределено Тогда
            Дополнительный = Ложь;
            Для Каждого Различие Из Поле(Совместимость, "differences") Цикл Если Поле(Различие, "kind") = "addKind" И КлючСсылкиСопоставления(Поле(Различие, "target")) = Ключ Тогда Дополнительный = Истина; КонецЕсли; КонецЦикла;
            Если Не Дополнительный Или Поле(Совместимость, "status") <> "confirmed" Тогда ОшибкаКонтракта("accounting.analytics.missing", НСтр("ru='Не передано значение необходимой аналитики.'")); КонецЕсли;
            Если ТипЗначения.Типы().Количество() <> 1 Тогда ОшибкаКонтракта("accounting.analytics.empty", НСтр("ru='Для дополнительного составного типа требуется явно подготовленное значение; первый тип не выбирается.'")); КонецЕсли;
            Значение = ТипЗначения.ПривестиЗначение(Неопределено);
        Иначе
            Разрешенное = РазрешитьЗначениеПакета(Узел, Разрешенные, Правила);
            Если Не Разрешенное.resolved Тогда ОшибкаКонтракта("accounting.analytics.value", НСтр("ru='Не разрешено ссылочное значение необходимой аналитики.'")); КонецЕсли;
            Значение = Разрешенное.value;
        КонецЕсли;
        ПроверитьЗначениеПоляЦели(Новый Структура("Тип", ТипЗначения), Значение); Результат.Добавить(Новый Структура("kind,value", Вид, НормализоватьЗначение(Значение)));
    КонецЦикла;
    Для Каждого Пара Из Значения Цикл
        Если Нужные.Получить(Пара.Ключ) <> Неопределено Тогда Продолжить; КонецЕсли;
        РазрешенаПотеря = Ложь;
        Для Каждого Различие Из Поле(Совместимость, "differences") Цикл Если Поле(Различие, "kind") = "removeKind" И КлючСсылкиСопоставления(Поле(Различие, "target")) = Пара.Ключ Тогда РазрешенаПотеря = Истина; КонецЕсли; КонецЦикла;
        Если Не РазрешенаПотеря Или Поле(Совместимость, "status") <> "confirmed" Тогда ОшибкаКонтракта("accounting.analytics.loss", НСтр("ru='Передана аналитика, отсутствующая в целевом счёте, без подтверждения конкретной потери.'")); КонецЕсли;
        // Подтверждённое значение исключается; общая достижимость зависимостей пересчитывается после подготовки всех наборов.
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция СнимокСтрокРегистраБухгалтерии(Данные)
    Результат = Новый Массив; МД = Данные.Метаданные(); Колонки = Данные.Выгрузить().Колонки;
    Для Каждого Строка Из Данные Цикл
        Поля = Новый Соответствие;
        Для Каждого Колонка Из Колонки Цикл
            Имя = Колонка.Имя; Если ЭтоПозиционноеПолеСубконто(Имя) Или СтрРазделить("Регистратор,НомерСтроки,МоментВремени", ",").Найти(Имя) <> Неопределено Тогда Продолжить; КонецЕсли;
            Поля.Вставить(Имя, НормализоватьЗначение(Строка[Имя]));
        КонецЦикла;
        Аналитика = Новый Соответствие; Аналитика.Вставить("mode", ?(МД.Корреспонденция, "correspondent", "single"));
        Для Каждого Сторона Из СтороныРегистраБухгалтерии(МД.Корреспонденция) Цикл
            Пары = Новый Массив; Счет = Строка["Счет" + Сторона];
            Если Не Счет.Пустая() Тогда
                Для Каждого Вид Из ОписаниеСтруктурыСчетаОбмена(Счет).subcontoKinds Цикл
                    ВидСсылка = ЗначениеНазначенияЗаписи(Поле(Вид, "kind"), Новый Структура); Значение = Строка["Субконто" + Сторона][ВидСсылка];
                    Пары.Добавить(Новый Структура("kind,value", Поле(Вид, "kind"), НормализоватьЗначение(Значение)));
                КонецЦикла;
            КонецЕсли;
            Аналитика.Вставить(ИмяСтороныАналитики(Сторона), Пары);
        КонецЦикла;
        Поля.Вставить("analytics", Аналитика); Результат.Добавить(Поля);
    КонецЦикла;
    Возврат Результат;
КонецФункции
Процедура ЗаписатьНаборРегистраБухгалтерии(Настройка, Операция, План)
    МД = Метаданные.НайтиПоПолномуИмени(Поле(Настройка, "name")); Набор = РегистрыБухгалтерии[МД.Имя].СоздатьНаборЗаписей();
    Набор.Отбор.Регистратор.Установить(СсылкаНазначенияЗагрузки(Операция.target)); Набор.ОбменДанными.Загрузка = Истина;
    Для Каждого Поля Из Поле(Настройка, "rows") Цикл
        Строка = Набор.Добавить();
        Для Каждого Пара Из Поля Цикл Если Пара.Ключ <> "analytics" Тогда Строка[Пара.Ключ] = ЗначениеНазначенияЗаписи(Пара.Значение, План.rules); КонецЕсли; КонецЦикла;
        Для Каждого Сторона Из СтороныРегистраБухгалтерии(МД.Корреспонденция) Цикл
            Для Каждого Пара Из Поле(Поле(Поля, "analytics"), ИмяСтороныАналитики(Сторона)) Цикл
                Вид = ЗначениеНазначенияЗаписи(Поле(Пара, "kind"), План.rules); Значение = ЗначениеНазначенияЗаписи(Поле(Пара, "value"), План.rules);
                ПроверитьЗначениеПоляЦели(Новый Структура("Тип", Вид.ТипЗначения), Значение); Строка["Субконто" + Сторона][Вид] = Значение;
            КонецЦикла;
        КонецЦикла;
    КонецЦикла;
    ЗаписатьСЗамером054(Набор, "registerWriteCall", Истина);
КонецПроцедуры
Функция ПроверенныйUUIDПроекта(Значение) Экспорт
    Нормальный = НРег(Строка(Новый УникальныйИдентификатор(Значение)));
    Если Значение <> Нормальный Тогда ОшибкаКонтракта("project.uuid", НСтр("ru='Недопустимый UUID документа проекта.'")); КонецЕсли;
    Возврат Нормальный;
КонецФункции
Функция ПоследняяРедакцияПравилПроекта(Корень, Приемник, Имя, ПроверенныеРедакции = Неопределено) Экспорт
    Последняя = Неопределено; Номер = -1;
    Для Каждого ФайлРедакции Из ФайлыРедакцийПравил(КаталогРедакцийПравил(Корень, Приемник, Имя)) Цикл
        Редакция = ПрочитатьРедакциюНабора(ФайлРедакции, Приемник, ПроверенныеРедакции);
        Если Последняя <> Неопределено И Поле(Последняя, "rulesId") <> Поле(Редакция, "rulesId") Тогда
            ОшибкаКонтракта("project.rules", СтрШаблон(НСтр("ru='В файле %1 обнаружен идентификатор правил, отличный от других редакций набора.'"), ФайлРедакции.Имя));
        КонецЕсли;
        Если Поле(Редакция, "revision") > Номер Тогда Последняя = Редакция; Номер = Поле(Редакция, "revision"); КонецЕсли;
    КонецЦикла;
    Возврат Последняя;
КонецФункции
Функция КаталогРедакцийПравил(Корень, Приемник, Имя)
    Возврат ПутьВПроекте(Корень, СегментыПутиПроекта("Rules/" + ПроверенныйUUIDПроекта(Приемник) + "/" + ПроверенноеИмяПроекта(Имя)));
КонецФункции
Функция ФайлыРедакцийПравил(Каталог)
    Файлы = НайтиФайлы(Каталог, "rev-*.json");
    Для Каждого ФайлРедакции Из Файлы Цикл
        Если ФайлРедакции.ЭтоКаталог() Или Не СтрПодобнаПоРегулярномуВыражению(ФайлРедакции.Имя, "^rev-[0-9]{6}\.json$") Тогда
            ОшибкаКонтракта("project.rules", СтрШаблон(НСтр("ru='Неизвестное имя файла редакции правил: %1.'"), ФайлРедакции.Имя));
        КонецЕсли;
    КонецЦикла;
    Возврат Файлы;
КонецФункции
Функция ПоследнийФайлРедакцииПравил(Каталог)
    ПоследнийФайл = Неопределено;
    Для Каждого ФайлРедакции Из ФайлыРедакцийПравил(Каталог) Цикл
        Если ПоследнийФайл = Неопределено Или ФайлРедакции.Имя > ПоследнийФайл.Имя Тогда
            ПоследнийФайл = ФайлРедакции;
        КонецЕсли;
    КонецЦикла;
    Если ПоследнийФайл = Неопределено Тогда
        ОшибкаКонтракта("project.rules", НСтр("ru='Каталог набора не содержит редакций правил.'"));
    КонецЕсли;
    Возврат ПоследнийФайл;
КонецФункции
Функция ОткрытьПоследнююРедакциюНабора(Корень, Приемник, Имя) Экспорт
    ПоследнийФайл = ПоследнийФайлРедакцииПравил(КаталогРедакцийПравил(Корень, Приемник, Имя));
    Возврат ПрочитатьРедакциюНабора(ПоследнийФайл, Приемник);
КонецФункции
Функция ПрочитатьРедакциюНабора(ФайлРедакции, Приемник, ПроверенныеРедакции = Неопределено)
    Попытка
        Редакция = ?(ПроверенныеРедакции = Неопределено, ПрочитатьФайлКонтракта("rules", ФайлРедакции.ПолноеИмя),
            ПрочитатьРедакциюМастера(ФайлРедакции.ПолноеИмя, ПроверенныеРедакции));
        Если Поле(Редакция, "targetParticipantId") <> Приемник Или ФайлРедакции.Имя <> ИмяФайлаРедакцииПравил(Поле(Редакция, "revision")) Тогда
            ОшибкаКонтракта("project.rules", НСтр("ru='Направление или имя редакции правил не совпадает с содержимым.'"));
        КонецЕсли;
    Исключение
        ОшибкаКонтракта("project.rules", СтрШаблон(НСтр("ru='Файл %1: %2'"), ФайлРедакции.Имя, ОписаниеОшибки()));
    КонецПопытки;
    Возврат Редакция;
КонецФункции
Функция ПрочитатьРедакциюМастера(Путь, ПроверенныеРедакции)
    ХешФайла = Неопределено;
    Текст = ПрочитатьТекстФайла(Путь, ЛимитыФормата().jsonBytes, ХешФайла);
    Снимок = ПроверенныеРедакции.Получить(Путь);
    Если Снимок = Неопределено Или Снимок.hash <> ХешФайла Тогда
        Снимок = Новый Структура("hash,rules", ХешФайла, РазобратьТекстКонтракта("rules", Текст));
        ПроверенныеРедакции.Вставить(Путь, Снимок);
    КонецЕсли;
    Возврат Снимок.rules;
КонецФункции
Функция СохранитьПравилаПроекта(Корень, Имя, ПравилаJSON, БазовыеJSON = "", ОбязательнаяРедакция = Ложь) Экспорт
    ПроверенноеИмяПроекта(Имя); ОткрытьПроектОбмена(Корень);
    Правила = ЗначениеИзJSON(ПравилаJSON); ПроверитьКонтракт("rules", Правила);
    Источник = ИсточникПроекта(Корень);
    Если Источник = Неопределено Тогда ОшибкаКонтракта("project.source", НСтр("ru='Создайте профиль источника.'")); КонецЕсли;
    Приемник = Поле(Правила, "targetParticipantId");
    ПроверитьНаправление(Правила, Поле(Источник, "participantId"), Приемник);
    Найден = Ложь;
    Для Каждого Профиль Из ПрофилиПроекта(Корень) Цикл Если Поле(Профиль, "participantId") = Приемник Тогда Найден = Истина; КонецЕсли; КонецЦикла;
    Если Не Найден Тогда ОшибкаКонтракта("project.target", НСтр("ru='Приёмник отсутствует в проекте.'")); КонецЕсли;
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        ПроверитьРезервФоновойПодготовки(Корень, Поле(Правила, "rulesId"));
        Последняя = ПоследняяРедакцияПравилПроекта(Корень, Приемник, Имя);
        База = ?(ПустаяСтрока(БазовыеJSON), Неопределено, ЗначениеИзJSON(БазовыеJSON));
        Если Последняя = Неопределено Тогда
            Если База <> Неопределено Тогда ОшибкаКонтракта("project.conflict", НСтр("ru='Базовая редакция отсутствует на диске.'")); КонецЕсли;
            Правила.Вставить("revision", 0);
        Иначе
            Если База = Неопределено Или Не РавныЗначенияКонтракта(База, Последняя) Тогда ОшибкаКонтракта("project.conflict", НСтр("ru='Набор правил изменён другим сеансом. Откройте актуальную редакцию; автоматического слияния нет.'")); КонецЕсли;
            Если Поле(Правила, "rulesId") <> Поле(Последняя, "rulesId") Тогда ОшибкаКонтракта("project.rules", НСтр("ru='Подмена идентификатора набора запрещена.'")); КонецЕсли;
            Правила.Вставить("revision", Поле(Последняя, "revision"));
            Если Не ОбязательнаяРедакция И РавныЗначенияКонтракта(Правила, Последняя) Тогда Блокировка.Закрыть(); Возврат Последняя; КонецЕсли;
            Правила.Вставить("revision", Поле(Последняя, "revision") + 1);
        КонецЕсли;
        Если Поле(Правила, "revision") > 999999 Тогда ОшибкаКонтракта("project.revision", НСтр("ru='Исчерпан диапазон редакций набора.'")); КонецЕсли;
        Путь = ПутьВПроекте(Корень, СегментыПутиПроекта("Rules/" + Приемник + "/" + Имя + "/" + ИмяФайлаРедакцииПравил(Поле(Правила, "revision"))));
        Черновик = ПутьВПроекте(Корень, СегментыПутиПроекта("Drafts/" + НРег(Строка(Новый УникальныйИдентификатор)) + ".json"));
        ФайлЧерновика = Новый Файл(Черновик); СоздатьКаталог(ФайлЧерновика.Путь);
        ЗаписатьФайлКонтракта("rules", Черновик, Правила);
        ПроверкаЧерновика = ПрочитатьФайлКонтракта("rules", Черновик);
        Если Не РавныЗначенияКонтракта(Правила, ПроверкаЧерновика) Тогда ОшибкаКонтракта("project.publish", НСтр("ru='Проверка записанного черновика не пройдена. Редакция не опубликована.'")); КонецЕсли;
        ФайлРедакции = Новый Файл(Путь); СоздатьКаталог(ФайлРедакции.Путь);
        Если ФайлРедакции.Существует() Тогда ОшибкаКонтракта("project.conflict", НСтр("ru='Редакция уже существует. Перезапись запрещена.'")); КонецЕсли;
        ПереместитьФайл(Черновик, Путь); Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
    Возврат Правила;
КонецФункции
Функция ИмяФайлаРедакцииПравил(Номер)
    Возврат "rev-" + Прав("000000" + XMLСтрока(Номер), 6) + ".json";
КонецФункции
Функция НаборыПравилПроекта(Корень, Приемник) Экспорт
    Каталог = ПутьВПроекте(Корень, СегментыПутиПроекта("Rules/" + ПроверенныйUUIDПроекта(Приемник)));
    Результат = Новый Массив;
    Для Каждого Папка Из НайтиФайлы(Каталог, "*") Цикл
        Если Папка.ЭтоКаталог() Тогда
            Правила = ПоследняяРедакцияПравилПроекта(Корень, Приемник, Папка.Имя);
            Если Правила = Неопределено Тогда ОшибкаКонтракта("project.rules", НСтр("ru='Каталог набора не содержит действительной редакции.'")); КонецЕсли;
            Результат.Добавить(Новый Структура("name,revision,rulesId", Папка.Имя, Поле(Правила, "revision"), Поле(Правила, "rulesId")));
        КонецЕсли;
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция СписокРедакцийНаборовПроекта(Корень, Приемник) Экспорт
    Каталог = ПутьВПроекте(Корень, СегментыПутиПроекта("Rules/" + ПроверенныйUUIDПроекта(Приемник)));
    Результат = Новый Массив;
    Для Каждого Папка Из НайтиФайлы(Каталог, "*") Цикл
        Если Не Папка.ЭтоКаталог() Тогда Продолжить; КонецЕсли;
        ПоследнийФайл = ПоследнийФайлРедакцииПравил(КаталогРедакцийПравил(Корень, Приемник, Папка.Имя));
        Результат.Добавить(Новый Структура("name,revision", Папка.Имя, Число(Сред(ПоследнийФайл.Имя, 5, 6))));
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция СовпадаютСерверныеПути(Первый, Второй) Экспорт
    Левый = Новый Файл(Первый); Правый = Новый Файл(Второй);
    ИмяЛевое = СтрЗаменить(Левый.ПолноеИмя, "\", "/"); ИмяПравое = СтрЗаменить(Правый.ПолноеИмя, "\", "/");
    // Пути Unix чувствительны к регистру; Windows/UNC сравниваются без регистра.
    Если Лев(ИмяЛевое, 1) <> "/" Или Лев(ИмяЛевое, 2) = "//" Тогда Возврат НРег(ИмяЛевое) = НРег(ИмяПравое); КонецЕсли;
    Возврат ИмяЛевое = ИмяПравое;
КонецФункции
Функция ПредставлениеНастройкиНабора53(Значение) Экспорт
    Представления = Новый Структура("auto,query,header,tablePart,registerSet,independentRegister,constant,complete,absent,requiresConfirmation",
        "Автоматически", "Запрос", "Шапка объекта", "Табличная часть", "Набор регистра", "Независимый регистр", "Значение константы", "Полный", "Отсутствует", "Требует перенастраивания");
    Возврат Поле(Представления, Значение, Значение);
КонецФункции
Процедура ПроверитьНовыеНастройкиНабора(Набор) Экспорт
    Если Поле(Набор, "completeness") = "requiresConfirmation" Тогда
        ОшибкаКонтракта("query.complete.legacy", НСтр("ru='Полнота прежнего набора требует явного перенастраивания или исключения. Созданные заново наборы всегда полные.'"));
    КонецЕсли;
    Если Поле(Набор, "role") <> "tablePart" Или Поле(Набор, "provider") <> "query" Тогда Возврат; КонецЕсли;
    Ключи = Поле(Набор, "ownerKeyColumns", Новый Массив);
    Если (Ключи.Количество() > 0 И (Ключи.Количество() <> 1 Или Ключи[0] <> "UUID")) Или Не ПустаяСтрока(Поле(Набор, "orderColumn", "")) Тогда
        ОшибкаКонтракта("query.owner.legacy", НСтр("ru='Прежние колонки владельца или порядка требуют перенастраивания. Верните UUID владельца как UUID и задайте порядок через УПОРЯДОЧИТЬ ПО; создайте новый набор.'"));
    КонецЕсли;
КонецПроцедуры
Функция СравнитьСтруктуруСчетаОбмена(Источник, Приемник, Правила, Разрешенные, ПравилоСчета = Неопределено) Экспорт
    Итог = Новый Структура("status,differences,blocking,kindMappings", "notChecked", Новый Массив, Новый Массив, Новый Массив);
    Если Не ЕстьПоле(Источник, "specialProperties") Или Не ЕстьПоле(Источник, "subcontoKinds") Тогда
        Итог.blocking.Добавить(НСтр("ru='В пакете нет подтверждённой исходной структуры счёта.'"));
    Иначе
        СвойстваИсточника = Поле(Источник, "specialProperties"); СвойстваПриемника = Поле(Приемник, "specialProperties");
        Для Каждого Имя Из СтрРазделить("accountKind,offBalance", ",") Цикл
            Если Не ЕстьПоле(СвойстваИсточника, Имя) Или Не ЕстьПоле(СвойстваПриемника, Имя)
                Или Не ТочноРавныПереносимыеЗначения(Поле(СвойстваИсточника, Имя), Поле(СвойстваПриемника, Имя)) Тогда
                Итог.blocking.Добавить(СтрШаблон(НСтр("ru='Неизвестный или несовместимый вид счёта/забалансовость: %1.'"), Имя));
            КонецЕсли;
        КонецЦикла;
        Для Каждого Пара Из СвойстваИсточника Цикл
            Если Лев(Пара.Ключ, 5) = "flag." И Не ТочноРавныПереносимыеЗначения(Пара.Значение, Поле(СвойстваПриемника, Пара.Ключ)) Тогда
                ДобавитьРазличиеПризнакаУчета(Итог, Пара.Ключ, СвойстваИсточника, СвойстваПриемника, Поле(ПравилоСчета, "accountingFlagRoles", Новый Соответствие));
            КонецЕсли;
        КонецЦикла;
        Для Каждого Пара Из СвойстваПриемника Цикл
            Если Лев(Пара.Ключ, 5) = "flag." И Не ЕстьПоле(СвойстваИсточника, Пара.Ключ) Тогда ДобавитьРазличиеПризнакаУчета(Итог, Пара.Ключ, СвойстваИсточника, СвойстваПриемника, Поле(ПравилоСчета, "accountingFlagRoles", Новый Соответствие)); КонецЕсли;
        КонецЦикла;
        Найденные = Новый Соответствие;
        Для Каждого ВидИсточника Из Поле(Источник, "subcontoKinds") Цикл
            Узел = Поле(ВидИсточника, "kind"); ВидЦели = РазрешитьЗначениеПакета(Узел, Разрешенные, Правила);
            Если Не ВидЦели.resolved Тогда
                Итог.blocking.Добавить(СтрШаблон(НСтр("ru='Не разрешён вид субконто %1. Отсутствие соответствия не означает разрешённую потерю аналитики.'"), КаноническийКлюч(Узел))); Продолжить;
            КонецЕсли;
            ЦелевойУзел = НормализоватьЗначение(ВидЦели.value); Ключ = КлючСсылкиСопоставления(ЦелевойУзел);
            Если Найденные.Получить(Ключ) <> Неопределено Тогда Итог.blocking.Добавить(НСтр("ru='Несколько исходных видов разрешены в один вид целевого счёта.'")); Продолжить; КонецЕсли;
            Найденные.Вставить(Ключ, Истина); Найден = Ложь;
            Для Каждого Кандидат Из Поле(Приемник, "subcontoKinds") Цикл
                Если КлючСсылкиСопоставления(Поле(Кандидат, "kind")) <> Ключ Тогда Продолжить; КонецЕсли;
                Найден = Истина;
                Попытка
                    ТипИсточника = Поле(Поле(ВидИсточника, "properties"), "valueType"); ТипЦели = Поле(Поле(Кандидат, "properties"), "valueType");
                    Если Поле(ТипИсточника, "kind") <> "TypeDescription" Или Поле(ТипЦели, "kind") <> "TypeDescription" Тогда ОшибкаКонтракта("accounting.kind.type", НСтр("ru='Не подтверждены типы необходимого субконто.'")); КонецЕсли;
                    Перенесенный = ПеренестиОписаниеТиповДляЦели(Поле(ТипИсточника, "description"), Поле(ТипЦели, "description"), Правила);
                    ПроверитьСовместимостьТиповПредпросмотра(Перенесенный, Поле(ТипЦели, "description"));
                    Для Каждого Свойство Из Поле(ВидИсточника, "properties") Цикл
                        Если Лев(Свойство.Ключ, 5) = "flag." И Не ТочноРавныПереносимыеЗначения(Свойство.Значение, Поле(Поле(Кандидат, "properties"), Свойство.Ключ)) Тогда ОшибкаКонтракта("accounting.kind.flag", НСтр("ru='Несовместимый признак учёта субконто.'")); КонецЕсли;
                    КонецЦикла;
                    Для Каждого Свойство Из Поле(Кандидат, "properties") Цикл
                        Если Лев(Свойство.Ключ, 5) = "flag." И Не ЕстьПоле(Поле(ВидИсточника, "properties"), Свойство.Ключ) Тогда ОшибкаКонтракта("accounting.kind.flag", НСтр("ru='Неизвестный дополнительный признак учёта субконто.'")); КонецЕсли;
                    КонецЦикла;
                Исключение Итог.blocking.Добавить(ОписаниеОшибки()); КонецПопытки;
                Итог.kindMappings.Добавить(Новый Структура("source,target", Узел, ЦелевойУзел));
            КонецЦикла;
            Если Не Найден Тогда Итог.differences.Добавить(Новый Структура("kind,source,target,properties,consequence", "removeKind", Узел, ЦелевойУзел, Поле(ВидИсточника, "properties"), "discard source analytical value")); КонецЕсли;
        КонецЦикла;
        Для Каждого ВидЦели Из Поле(Приемник, "subcontoKinds") Цикл
            Если Найденные.Получить(КлючСсылкиСопоставления(Поле(ВидЦели, "kind"))) = Неопределено Тогда Итог.differences.Добавить(Новый Структура("kind,target,properties,consequence", "addKind", Поле(ВидЦели, "kind"), Поле(ВидЦели, "properties"), "explicit value or admissible empty value required")); КонецЕсли;
        КонецЦикла;
    КонецЕсли;
    Итог.status = ?(Итог.blocking.Количество() > 0, "blocked", ?(Итог.differences.Количество() > 0, "confirmationRequired", "compatible"));
    Возврат Итог;
КонецФункции
Функция КлючПодтвержденияРазличийСчета(ИсточникУчастник, ПриемникУчастник, Источник, Приемник, Совместимость) Экспорт
    Если Совместимость.blocking.Количество() > 0 Тогда ОшибкаКонтракта("accounting.confirm.blocked", НСтр("ru='Блокирующую несовместимость счёта нельзя подтвердить.'")); КонецЕсли;
    Различия = Новый ТаблицаЗначений; Различия.Колонки.Добавить("Ключ"); Различия.Колонки.Добавить("Данные");
    Для Каждого Различие Из Совместимость.differences Цикл Строка = Различия.Добавить(); Строка.Ключ = КаноническийКлюч(Различие); Строка.Данные = Различие; КонецЦикла;
    Различия.Сортировать("Ключ"); Массив = Новый Массив; Для Каждого Строка Из Различия Цикл Массив.Добавить(Строка.Данные); КонецЦикла;
    Возврат ХешЗначенияЗагрузки(Новый Структура("sourceParticipantId,targetParticipantId,source,target,differences", ИсточникУчастник, ПриемникУчастник, Источник, Приемник, Массив));
КонецФункции
Процедура ДополнитьСовместимостьСчетовПлана(План, Основание, Разрешенные)
    Карта = Неопределено;
    Для Каждого Операция Из План.operations Цикл
        Если Поле(Операция, "unusedStructure", Ложь) Тогда Продолжить; КонецЕсли;
        Если СтрРазделить(Поле(Операция.rule, "targetType"), ".")[0] <> "ПланСчетов" Или Операция.target = Неопределено Тогда Продолжить; КонецЕсли;
        Источник = Неопределено;
        Для Каждого Строка Из Основание.rows Цикл Если КлючСсылкиСопоставления(Строка.identity) = Операция.key Тогда Источник = Поле(Строка, "payload", Новый Структура); КонецЕсли; КонецЦикла;
        Операция.Вставить("sourcePayload", Источник);
        Приемник = ОписаниеСтруктурыСчетаОбмена(СсылкаНазначенияЗагрузки(Операция.target));
        Итог = СравнитьСтруктуруСчетаОбмена(Источник, Приемник, План.rules, Разрешенные, Операция.rule);
        Если Итог.status = "confirmationRequired" Тогда
            Ключ = КлючПодтвержденияРазличийСчета(План.source, План.target, Операция.source, Операция.target, Итог); Итог.Вставить("approvalKey", Ключ);
            Если Карта = Неопределено Тогда Карта = ПрочитатьПоследнююКартуЗагрузки(План.directory, План.source, План.target).mapping; КонецЕсли;
            Для Каждого Запись Из Поле(Карта, "entries") Цикл
                Если КлючСсылкиСопоставления(Поле(Запись, "source")) = Операция.key И ТочноРавныПереносимыеЗначения(Поле(Запись, "target"), Операция.target)
                    И Поле(Запись, "accountingApproval", "") = Ключ Тогда Итог.status = "confirmed"; КонецЕсли;
            КонецЦикла;
        КонецЕсли;
        Операция.Вставить("accountingCompatibility", Итог);
        Операция.reason = СтрШаблон(НСтр("ru='Счёт сопоставлен без записи. Совместимость структуры: %1. Различий: %2. Блокирующих причин: %3.'"), Итог.status, Итог.differences.Количество(), Итог.blocking.Количество());
        Для Каждого Причина Из Итог.blocking Цикл Операция.reason = Операция.reason + Символы.ПС + Причина; КонецЦикла;
        Если Итог.differences.Количество() > 0 Тогда Операция.reason = Операция.reason + Символы.ПС + JSONИзЗначения(Итог.differences); КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Процедура ПроверитьАктуальностьСовместимостиСчетовПлана(План, Разрешенные)
    Карта = Неопределено;
    Для Каждого Операция Из План.operations Цикл
        Если Поле(Операция, "unusedAccountingDependency", Ложь) Тогда Продолжить; КонецЕсли;
        Сохраненная = Поле(Операция, "accountingCompatibility");
        Если Сохраненная = Неопределено Тогда Продолжить; КонецЕсли;
        Актуальная = СравнитьСтруктуруСчетаОбмена(Операция.sourcePayload, ОписаниеСтруктурыСчетаОбмена(СсылкаНазначенияЗагрузки(Операция.target)), План.rules, Разрешенные, Операция.rule);
        Если Актуальная.status = "confirmationRequired" Тогда
            Ключ = КлючПодтвержденияРазличийСчета(План.source, План.target, Операция.source, Операция.target, Актуальная); Актуальная.Вставить("approvalKey", Ключ);
            Если Карта = Неопределено Тогда Карта = ПрочитатьПоследнююКартуЗагрузки(План.directory, План.source, План.target).mapping; КонецЕсли;
            Для Каждого Запись Из Поле(Карта, "entries") Цикл
                Если КлючСсылкиСопоставления(Поле(Запись, "source")) = Операция.key И ТочноРавныПереносимыеЗначения(Поле(Запись, "target"), Операция.target)
                    И Поле(Запись, "accountingApproval", "") = Ключ Тогда Актуальная.status = "confirmed"; КонецЕсли;
            КонецЦикла;
        КонецЕсли;
        Если Не ТочноРавныПереносимыеЗначения(Сохраненная, Актуальная) Тогда ОшибкаКонтракта("accounting.plan.changed", НСтр("ru='Совместимость счёта или подтверждение различий изменились после расчёта плана. Пересчитайте план; прежнее согласие не разрешает запись.'")); КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Функция СохранитьПодтверждениеРазличийСчета(План, КлючОперации, Подтвердить) Экспорт
    ПроверитьСохраненныйПланЗагрузки(План);
    Основание = ПрочитатьОснованиеПакета(План.path, План.source, План.target, План.mapPath, План.rulesPath, План.signature);
    Если Не ТочноРавныПереносимыеЗначения(Основание.rules, План.rules) Или СнимокМетаданныхЗагрузки(План.rules) <> План.schemaHash Тогда ОшибкаКонтракта("accounting.confirm.changed", НСтр("ru='Основание плана изменилось. Пересчитайте план перед подтверждением различий.'")); КонецЕсли;
    Индекс = ИндексОперацийЗагрузки(План); Операция = Индекс.Получить(КлючОперации);
    Если Операция = Неопределено Тогда ОшибкаКонтракта("accounting.confirm.account", НСтр("ru='Счёт отсутствует в текущем плане.'")); КонецЕсли;
    Если СтрРазделить(Поле(Операция.rule, "targetType"), ".")[0] <> "ПланСчетов" Или Операция.target = Неопределено Тогда ОшибкаКонтракта("accounting.confirm.account", НСтр("ru='Выберите сопоставленную пару счетов.'")); КонецЕсли;
    ФайлКаталога = Новый Файл(План.directory); Хранилище = ОткрытьХранилищеЗагрузки(ФайлКаталога.Путь, План.source, План.target);
    Попытка
        Итог = СравнитьСтруктуруСчетаОбмена(Операция.sourcePayload, ОписаниеСтруктурыСчетаОбмена(СсылкаНазначенияЗагрузки(Операция.target)), План.rules, НазначенияПланаЗагрузки(План), Операция.rule);
        Если Итог.status = "blocked" Или Итог.differences.Количество() = 0 Тогда ОшибкаКонтракта("accounting.confirm.differences", НСтр("ru='Нет допустимых различий для подтверждения. Пересчитайте план и изучите диагностику.'")); КонецЕсли;
        КлючРазличий = КлючПодтвержденияРазличийСчета(План.source, План.target, Операция.source, Операция.target, Итог);
        Если Подтвердить И КлючРазличий <> Поле(Поле(Операция, "accountingCompatibility"), "approvalKey", "") Тогда ОшибкаКонтракта("accounting.confirm.stale", НСтр("ru='Состав различий изменился после показа плана. Пересчитайте план и подтвердите показанные различия заново.'")); КонецЕсли;
        Запись = Новый Структура("source,target,method,lastPackageId", Операция.source, Операция.target, Операция.matchMethod, План.packageId);
        Запись.Вставить("accountingApproval", ?(Подтвердить, КлючРазличий, ""));
        Соответствия = Новый Массив; Соответствия.Добавить(Запись); Путь = ЗаписатьКартуЗагрузки(План, Соответствия);
        Хранилище.lock.Закрыть(); Возврат Путь;
    Исключение Хранилище.lock.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецФункции
Функция ИзменитьПодтверждениеСчетаИнтерфейса(Проекция, Корень, Приемник, Путь, Ключ, Подтвердить) Экспорт
    План = ПланДляЗаписиИнтерфейса(Проекция, Корень, Приемник, Путь);
    Результат = СохранитьПодтверждениеРазличийСчета(План, Ключ, Подтвердить);
    Проекция.dirty = Истина;
    Возврат Результат;
КонецФункции
Функция СтрокаСоставаПравила(Задание, Правило)
    Если Не ЕстьПоле(Задание, "composition") Тогда Задание.Вставить("composition", Новый Соответствие); КонецЕсли;
    Идентификатор = Поле(Правило, "ruleId"); СтрокаСостава = Задание.composition.Получить(Идентификатор);
    Если СтрокаСостава = Неопределено Тогда
        СтрокаСостава = Новый Структура("rule,type,roots,dependencies,objects,references,tableRows,registerRows,constants,bytes", Идентификатор, Поле(Правило, "sourceType"), 0, 0, 0, 0, 0, 0, 0, 0);
        Задание.composition.Вставить(Идентификатор, СтрокаСостава);
    КонецЕсли;
    Возврат СтрокаСостава;
КонецФункции
Процедура УчестьОбъектСостава(Задание, Правило, Части, Фрагмент)
    Состав = СтрокаСоставаПравила(Задание, Правило); Состав.objects = Состав.objects + 1;
    Если Поле(Правило, "selection") = "explicit" Тогда Состав.roots = Состав.roots + 1; Иначе Состав.dependencies = Состав.dependencies + 1; КонецЕсли;
    Для Каждого Часть Из Части Цикл Состав.tableRows = Состав.tableRows + Поле(Часть, "rows").Количество(); КонецЦикла;
    Состав.bytes = Состав.bytes + ПолучитьДвоичныеДанныеИзСтроки(Фрагмент).Размер();
КонецПроцедуры
Функция ТаблицаСоставаПодготовки(Задание) Экспорт
    Таблица = Новый ТаблицаЗначений;
    Таблица.Колонки.Добавить("Объект", Новый ОписаниеТипов("Строка"));
    Для Каждого Имя Из СтрРазделить("Самостоятельно,ПоЗависимостям,ВсегоОбъектов,СсылокПоиска,СтрокТЧ,ЗаписейРегистров,Констант,БайтДанных", ",") Цикл Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Число")); КонецЦикла;
    Для Каждого Пара Из Поле(Задание.core, "composition", Новый Соответствие) Цикл
        Состав = Пара.Значение; СтрокаТаблицы = Таблица.Добавить(); СтрокаТаблицы.Объект = Состав.type;
        СтрокаТаблицы.Самостоятельно = Состав.roots; СтрокаТаблицы.ПоЗависимостям = Состав.dependencies; СтрокаТаблицы.ВсегоОбъектов = Состав.objects;
        СтрокаТаблицы.СсылокПоиска = Состав.references; СтрокаТаблицы.СтрокТЧ = Состав.tableRows; СтрокаТаблицы.ЗаписейРегистров = Состав.registerRows;
        СтрокаТаблицы.Констант = Состав.constants; СтрокаТаблицы.БайтДанных = Состав.bytes;
    КонецЦикла;
    Возврат Таблица;
КонецФункции
Функция ФактическаяДиагностикаПодготовки(Задание) Экспорт
    Таблица = ДиагностикаИзСнимкаПроекта(Поле(Задание, "staticDiagnostics", "[]"));
    Для Каждого Диагностика Из Поле(Задание.core, "diagnostics", Новый Массив) Цикл
        СтрокаТаблицы = Таблица.Добавить(); СтрокаТаблицы.Правило = Диагностика.rule; СтрокаТаблицы.Поле = Диагностика.path;
        СтрокаТаблицы.Код = Диагностика.code; СтрокаТаблицы.Фаза = Диагностика.phase; СтрокаТаблицы.Количество = Строка(Диагностика.count);
        СтрокаТаблицы.Уровень = Диагностика.level; СтрокаТаблицы.Описание = Диагностика.description;
    КонецЦикла;
    Если Задание.core.phase = "failed" И Таблица.Количество() = 0 Тогда ДобавитьДиагностикуПравил(Таблица, "", "", "technical.failure", Задание.core.message); Таблица[0].Фаза = "Фактические данные"; КонецЕсли;
    Возврат Таблица;
КонецФункции
Функция ПанельСостоянияПодготовки(Задание) Экспорт
    Ядро = Задание.core; Фаза = Ядро.phase;
    Если Фаза = "read" Тогда
        Шаг = Поле(Поле(Ядро, "snapshotPlan"), "stage", "");
        Если Шаг = "roots" Тогда Фаза = НСтр("ru='Запросы и наборы'");
        ИначеЕсли Шаг = "front" Тогда Фаза = НСтр("ru='Зависимости'");
        Иначе Фаза = НСтр("ru='Корни и финализация'");
        КонецЕсли;
    ИначеЕсли Фаза = "ready" Тогда Фаза = "Готово"; ИначеЕсли Фаза = "failed" Тогда Фаза = "Ошибка; состав неполный"; ИначеЕсли Фаза = "stopped" Тогда Фаза = "Остановлено; состав неполный"; КонецЕсли;
    Возврат Фаза + "; " + Поле(Ядро, "currentPath", "") + "; " + СтрШаблон(НСтр("ru='Полных объектов: %1; ошибок: %2; частей: %3. '") , Ядро.objects, Поле(Ядро, "errorCount", 0), Ядро.parts.Количество()) + Ядро.message;
КонецФункции
Функция КопияДокументаПроекта(Документ) Экспорт
    Возврат ЗначениеИзJSON(JSONИзЗначения(Документ));
КонецФункции
Функция КопияРазобранногоJSON(Значение)
    Если ЭтоОбъектJSON(Значение) Тогда
        Копия = Новый Соответствие;
        Для Каждого Пара Из Значение Цикл
            Копия.Вставить(Пара.Ключ, КопияРазобранногоJSON(Пара.Значение));
        КонецЦикла;
        Возврат Копия;
    КонецЕсли;
    Если ТипЗнч(Значение) = Тип("Массив") Тогда
        Копия = Новый Массив;
        Для Каждого Элемент Из Значение Цикл
            Копия.Добавить(КопияРазобранногоJSON(Элемент));
        КонецЦикла;
        Возврат Копия;
    КонецЕсли;
    Возврат Значение;
КонецФункции
Функция ОткрытьЧерновикПравил(ПравилаJSON) Экспорт
    Документ = ЗначениеИзJSON(ПравилаJSON); ПроверитьКонтракт("rules", Документ);
    Возврат Новый Структура("base,working,token", КопияДокументаПроекта(Документ), Документ, НРег(Строка(Новый УникальныйИдентификатор)));
КонецФункции
Функция ЧерновикОдногоПравила(Состояние, Идентификатор) Экспорт
    Возврат Новый Структура("token,ruleId,base,rule", Состояние.token, Идентификатор,
        КопияДокументаПроекта(ПравилоПоИдентификатору(Состояние.working, Идентификатор)),
        КопияДокументаПроекта(ПравилоПоИдентификатору(Состояние.working, Идентификатор)));
КонецФункции
Процедура ПрименитьОдноПравило(Состояние, Черновик) Экспорт
    Если Состояние.token <> Черновик.token Тогда ОшибкаКонтракта("project.stale", НСтр("ru='Контекст редактора изменился. Откройте правило повторно.'")); КонецЕсли;
    Было = ПравилоПоИдентификатору(Состояние.working, Черновик.ruleId);
    Если Не РавныЗначенияКонтракта(Было, Черновик.base) Тогда ОшибкаКонтракта("project.stale", НСтр("ru='Правило изменилось после открытия редактора.'")); КонецЕсли;
    Если Поле(Черновик.rule, "ruleId") <> Черновик.ruleId Тогда ОшибкаКонтракта("project.identity", НСтр("ru='Изменение идентификатора существующего правила запрещено.'")); КонецЕсли;
    Если Не РавныЗначенияКонтракта(Поле(Было, "identity"), Поле(Черновик.rule, "identity"))
        Или Поле(Было, "sourceType") <> Поле(Черновик.rule, "sourceType") Тогда
        ОшибкаКонтракта("project.identity", НСтр("ru='Смена идентичности требует отдельного правила и решения о миграции.'"));
    КонецЕсли;
    Новые = КопияДокументаПроекта(Состояние.working);
    Для Индекс = 0 По Поле(Новые, "objects").Количество() - 1 Цикл
        Если Поле(Поле(Новые, "objects")[Индекс], "ruleId") = Черновик.ruleId Тогда
            Поле(Новые, "objects")[Индекс] = КопияДокументаПроекта(Черновик.rule);
        КонецЕсли;
    КонецЦикла;
    ПроверитьКонтракт("rules", Новые);
    Состояние.working = Новые;
    Состояние.token = НРег(Строка(Новый УникальныйИдентификатор));
КонецПроцедуры
Функция НеоднозначныеТипыПравил(Правила) Экспорт
    Индекс = Новый Соответствие; Ошибки = Новый Массив;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Если Поле(Поле(Правило, "identity"), "kind") <> "sourceReference" Тогда Продолжить; КонецЕсли;
        Имя = Поле(Правило, "sourceType");
        Если Индекс.Получить(Имя) <> Неопределено Тогда Ошибки.Добавить(Имя); КонецЕсли;
        Индекс.Вставить(Имя, Поле(Правило, "ruleId"));
    КонецЦикла;
    Возврат Ошибки;
КонецФункции
Функция СписокПлановЗагрузки(Корень, Приемник, Смещение = 0) Экспорт
    ОткрытьПроектОбмена(Корень); ПроверенныйUUIDПроекта(Приемник);
    Источник = ИсточникПроекта(Корень); Если Источник = Неопределено Тогда ОшибкаКонтракта("load.profile", НСтр("ru='Не определён источник проекта.'")); КонецЕсли;
    Найден = Ложь;
    Для Каждого Профиль Из ПрофилиПроекта(Корень) Цикл Если Поле(Профиль, "participantId") = Приемник Тогда Найден = Истина; КонецЕсли; КонецЦикла;
    Если Не Найден Тогда ОшибкаКонтракта("load.profile", НСтр("ru='Приёмник отсутствует в проекте.'")); КонецЕсли;
    Пара = Поле(Источник, "participantId") + "-" + Приемник;
    Каталог = ПутьВПроекте(Корень, СегментыПутиПроекта("Loading/" + Пара));
    Файлы = Новый ТаблицаЗначений; Файлы.Колонки.Добавить("Имя");
    Для Каждого ФайлПлана Из НайтиФайлы(Каталог, "plan-*.json") Цикл Файлы.Добавить().Имя = ФайлПлана.Имя; КонецЦикла;
    Файлы.Сортировать("Имя Убыв");
    Запуски054 = СостоянияПлановЗагрузки(Корень, Поле(Источник, "participantId"), Приемник);
    Результат = Новый Массив;
    Для Номер = Макс(0, Смещение) По Мин(Файлы.Количество() - 1, Смещение + 49) Цикл
        Имя = Файлы[Номер].Имя;
        Запись = Новый Структура("planId,planFile,packageId,packageName,createdAt,state,totalUnits,completedUnits,remainingUnits,blocked,reason,path,failedUnits", "", Каталог + "/" + Имя, "", "", "", "unknown", 0, 0, 0, 0, "", "", 0);
        Попытка
            План = ПрочитатьПланЗагрузки(Запись.planFile, Поле(Источник, "participantId"), Приемник);
            Запись.planId = План.planId; Запись.packageId = План.packageId; Запись.path = План.path;
            Пакет = Новый Файл(План.path); Запись.packageName = Пакет.Имя; Запись.createdAt = Поле(План, "createdAt", "");
            Запись.totalUnits = План.units.Количество(); Запись.state = ?(ЕстьПоле(План, "createdAt"), "prepared", "unknown");
            Для Каждого Операция Из План.operations Цикл Если Операция.action = "blocked" Тогда Запись.blocked = Запись.blocked + 1; КонецЕсли; КонецЦикла;
            Если Запись.blocked > 0 Тогда Запись.state = "blocked"; КонецЕсли;
            Незавершенное054 = Ложь;
            Для Единица = 0 По План.units.Количество() - 1 Цикл
                ID = План.planId + "-" + XMLСтрока(Единица);
                Намерение = ПрочитатьЗаписьЖурнала(Каталог, "intent", ID);
                Завершение = ПрочитатьЗаписьЖурнала(Каталог, "done", ID);
                Если Намерение <> Неопределено И Поле(Намерение, "planId") <> План.planId Тогда ОшибкаКонтракта("load.journal", НСтр("ru='Намерение относится к другому плану.'")); КонецЕсли;
                Если Завершение <> Неопределено Тогда
                    Если Намерение = Неопределено Тогда ОшибкаКонтракта("load.journal", НСтр("ru='Квитанция done без intent; требуется проверка журнала.'")); КонецЕсли;
                    Если ТипЗнч(Поле(Завершение, "snapshots")) <> Тип("Массив") Или Поле(Завершение, "snapshots").Количество() <> План.units[Единица].Количество() Тогда ОшибкаКонтракта("load.journal", НСтр("ru='Состав квитанции done не соответствует единице плана.'")); КонецЕсли;
                    Запись.completedUnits = Запись.completedUnits + 1;
                ИначеЕсли Намерение <> Неопределено Тогда
                    // Список не решает исход транзакции и не создаёт done.
                    Запись.state = "recoveryRequired";
                    Незавершенное054 = Истина;
                    ПрочитатьЗаписьЖурнала(Каталог, "rollback", ID);
                    Для Каждого ФайлПодготовки Из НайтиФайлы(Каталог, "prepared-" + ID + "-*.json") Цикл
                        ПрочитатьЗаписьЖурнала(Каталог, "prepared", Сред(ФайлПодготовки.Имя, 10, СтрДлина(ФайлПодготовки.Имя) - 14));
                    КонецЦикла;
                КонецЕсли;
            КонецЦикла;
            Запись.remainingUnits = Запись.totalUnits - Запись.completedUnits;
            Если Запись.totalUnits > 0 И Запись.remainingUnits = 0 Тогда Запись.state = "completed"; КонецЕсли;
            // Устойчивый исход нового синхронного или фонового исполнения, в т.ч. 0 единиц.
            ПоследнийИтог054 = Неопределено;
            Для Каждого ФайлИтога Из НайтиФайлы(Каталог, "result-" + План.planId + "-*.json") Цикл
                Итог = ПрочитатьЗаписьЖурнала(Каталог, "result", Сред(ФайлИтога.Имя, 8, СтрДлина(ФайлИтога.Имя) - 12));
                Если Поле(Итог, "planId") <> План.planId Тогда ОшибкаКонтракта("load.journal", НСтр("ru='Итог относится к другому плану.'")); КонецЕсли;
                Если ПоследнийИтог054 = Неопределено Или Поле(Итог, "updatedAt") > Поле(ПоследнийИтог054, "updatedAt")
                    Или (Поле(Итог, "updatedAt") = Поле(ПоследнийИтог054, "updatedAt") И Число(Поле(Итог, "updatedMs", "0")) > Число(Поле(ПоследнийИтог054, "updatedMs", "0"))) Тогда ПоследнийИтог054 = Итог; КонецЕсли;
            КонецЦикла;
            Если ПоследнийИтог054 <> Неопределено Тогда Запись.state = Поле(ПоследнийИтог054, "phase"); Запись.failedUnits = Поле(ПоследнийИтог054, "failed", 0); КонецЕсли;
            Запуск054 = Запуски054.Получить(План.planId);
            Если Запуск054 <> Неопределено Тогда
                Фаза054 = Поле(Запуск054, "phase");
                Если СтрРазделить("queued,validating,writing", ",").Найти(Фаза054) <> Неопределено Тогда Запись.state = "running";
                ИначеЕсли СтрРазделить("stopped,failed,completed,unknown,recoveryRequired", ",").Найти(Фаза054) <> Неопределено Тогда
                    Запись.state = Фаза054;
                    Если Фаза054 = "unknown" Или Фаза054 = "recoveryRequired" Тогда
                        Запись.reason = НСтр("ru='Сверьте устойчивый итог, задание БСП и журнал перед продолжением.'");
                    КонецЕсли;
                КонецЕсли;
            КонецЕсли;
            Если Запись.state = "completed" И Запись.remainingUnits <> 0 Тогда Запись.state = "unknown"; Запись.reason = НСтр("ru='Итог запуска расходится с журналом единиц.'"); КонецЕсли;
            Если Незавершенное054 И СтрРазделить("running,unknown", ",").Найти(Запись.state) = Неопределено Тогда Запись.state = "recoveryRequired"; КонецЕсли;
            Если Не Пакет.Существует() Тогда Запись.reason = НСтр("ru='Пакет недоступен. Открытие и исполнение требуют проверки основания.'"); КонецЕсли;
        Исключение Запись.state = "failed"; Запись.reason = ОписаниеОшибки(); КонецПопытки;
        Результат.Добавить(Запись);
    КонецЦикла;
    Возврат Новый Структура("rows,total,offset", Результат, Файлы.Количество(), Смещение);
КонецФункции
Функция СостоянияПлановЗагрузки(Корень, Источник, Приемник)
    Индекс = Новый Соответствие;
    Для Каждого Каталог Из НайтиФайлы(Корень + "/LoadingRuns", "*") Цикл
        Если Не Каталог.ЭтоКаталог() Тогда Продолжить; КонецЕсли;
        Контекст = ОткрытьЗапускЗагрузки(Корень, Каталог.Имя);
        Описание = Поле(Контекст, "descriptor");
        Если Описание = Неопределено Или Поле(Описание, "source") <> Источник Или Поле(Описание, "target") <> Приемник Тогда Продолжить; КонецЕсли;
        Попытка Снимок = СостояниеЗапускаЗагрузки(Контекст);
        Исключение Снимок = Новый Структура("phase,updatedAt", "unknown", Контекст.startedAt); КонецПопытки;
        Снимок.Вставить("runStartedAt", Контекст.startedAt); Снимок.Вставить("runStartedMs", Поле(Контекст, "startedMs", 0));
        Предыдущий = Индекс.Получить(Поле(Описание, "planId"));
        Если Предыдущий = Неопределено Или Поле(Снимок, "runStartedAt") > Поле(Предыдущий, "runStartedAt")
            Или (Поле(Снимок, "runStartedAt") = Поле(Предыдущий, "runStartedAt") И Число(Поле(Снимок, "runStartedMs")) > Число(Поле(Предыдущий, "runStartedMs"))) Тогда Индекс.Вставить(Поле(Описание, "planId"), Снимок); КонецЕсли;
    КонецЦикла;
    Возврат Индекс;
КонецФункции
Процедура ПроверитьСтатическийКонтрактНабора(Правила, Правило, Набор)
    Если Поле(Набор, "completeness") = "absent" Тогда Возврат; КонецЕсли;
    ПроверитьНовыеНастройкиНабора(Набор);
    Если Поле(Набор, "role") = "registerSet" Тогда
        Контракт = ЦелевоеОписаниеНабора(Правила, Правило, Набор);
        Если Поле(Контракт, "kind") = "AccumulationRegister" И ЕстьПоле(Поле(Контракт, "specialProperties"), "numericResources")
            И Не Поле(Поле(Поле(Контракт, "specialProperties"), "numericResources"), "value") Тогда ОшибкаКонтракта("register.resource.type", НСтр("ru='Набор РН с нечисловым ресурсом не поддержан. В корректном РН ресурсы числовые; ссылки переносятся измерениями и реквизитами.'")); КонецЕсли;
    КонецЕсли;
    ПроверитьСтатикуПолейНабора(Правила, Правило, Набор);
    // Проверка уникальности целей общая; обязательность карты относится только к query.
    ПроверитьПривязкиКолонокПровайдера(Набор);
    Если Поле(Набор, "provider") = "query" Тогда
        Если ПустаяСтрока(Поле(Набор, "queryText", "")) Тогда ОшибкаКонтракта("rules.query", НСтр("ru='Задайте текст запроса.'")); КонецЕсли;
        ИндексЕдинственногоРезультатаЗапроса(Набор, Поле(Правило, "ruleId"));
    ИначеЕсли Поле(Набор, "role") = "tablePart" Тогда
        // Пустая карта означает ноль обычных полей, а не все поля метаданных.
        КартаПолейАвтоматическойТЧ(Правило, Набор);
    ИначеЕсли Поле(Набор, "role") = "registerSet" Тогда ОписаниеАвтоматическогоРБ(Правило, Набор);
    КонецЕсли;
КонецПроцедуры
Функция ОписаниеСтруктурыСчетаОбмена(Счет)
    Объект = Счет.ПолучитьОбъект();
    Если Объект = Неопределено Тогда ОшибкаКонтракта("accounting.account.missing", НСтр("ru='Счёт отсутствует. Структура учёта не создаётся обработкой.'")); КонецЕсли;
    МД = Объект.Метаданные();
    Свойства = Новый Соответствие;
    Свойства.Вставить("accountKind", НормализоватьЗначение(Объект.Вид));
    Свойства.Вставить("offBalance", НормализоватьЗначение(Объект.Забалансовый));
    Для Каждого Признак Из МД.ПризнакиУчета Цикл Свойства.Вставить("flag." + Признак.Имя, НормализоватьЗначение(Объект[Признак.Имя])); КонецЦикла;
    Если МД.ПризнакиУчета.Количество() > 0 Тогда Свойства.Вставить("accountingFlagUses", НормализоватьЗначение(JSONИзЗначения(ИспользованиеПризнаковУчетаОбмена(МД)))); КонецЕсли;
    Виды = Новый Массив;
    Если МД.МаксКоличествоСубконто > 0 Тогда
        Для Каждого СтрокаВида Из Объект.ВидыСубконто Цикл
            Вид = СтрокаВида.ВидСубконто;
            Если Вид.Пустая() Или Вид.ПолучитьОбъект() = Неопределено Тогда ОшибкаКонтракта("accounting.kind.missing", НСтр("ru='В структуре счёта отсутствует вид субконто.'")); КонецЕсли;
            Параметры = Новый Соответствие; Параметры.Вставить("valueType", НормализоватьЗначение(Вид.ТипЗначения));
            Для Каждого Признак Из МД.ПризнакиУчетаСубконто Цикл Параметры.Вставить("flag." + Признак.Имя, НормализоватьЗначение(СтрокаВида[Признак.Имя])); КонецЦикла;
            Виды.Добавить(Новый Структура("kind,properties", НормализоватьЗначение(Вид), Параметры));
        КонецЦикла;
    КонецЕсли;
    ПроверитьПарыСубконто(Виды);
    Возврат Новый Структура("specialProperties,subcontoKinds", Свойства, Виды);
КонецФункции
Процедура ЗаписатьСтруктуруСчетаXML(Запись, СтруктураСчета)
    Запись.ЗаписатьНачалоЭлемента("SpecialProperties"); ЗаписатьПоляВыгрузкиXML(Запись, Поле(СтруктураСчета, "specialProperties")); Запись.ЗаписатьКонецЭлемента();
    Запись.ЗаписатьНачалоЭлемента("SubcontoKinds");
    Для Каждого Вид Из Поле(СтруктураСчета, "subcontoKinds") Цикл
        Запись.ЗаписатьНачалоЭлемента("Subconto"); Запись.ЗаписатьНачалоЭлемента("Kind"); ЗаписатьXMLЗначение(Запись, Поле(Вид, "kind")); Запись.ЗаписатьКонецЭлемента();
        Запись.ЗаписатьНачалоЭлемента("Properties"); ЗаписатьПоляВыгрузкиXML(Запись, Поле(Вид, "properties")); Запись.ЗаписатьКонецЭлемента(); Запись.ЗаписатьКонецЭлемента();
    КонецЦикла;
    Запись.ЗаписатьКонецЭлемента();
КонецПроцедуры
Функция ТолькоСопоставлениеСтруктурыУчета(Имя) Экспорт
    Возврат СтрРазделить("ПланВидовХарактеристик,ПланСчетов", ",").Найти(СтрРазделить(Имя, ".")[0]) <> Неопределено;
КонецФункции
Процедура ПроверитьРежимСтруктурыУчета(Правило) Экспорт
    Если Не ТолькоСопоставлениеСтруктурыУчета(Поле(Правило, "targetType", "")) Тогда Возврат; КонецЕсли;
    Если Поле(Правило, "writeMode", "") <> "matchOnly" Тогда
        ОшибкаКонтракта("accounting.matchOnly", НСтр("ru='ПВХ и планы счетов разрешены исключительно для сопоставления существующих объектов (matchOnly). Структура учёта не записывается.'"));
    КонецЕсли;
КонецПроцедуры
Функция ИспользованныеСтруктурыУчетаПакета(Основание)
    Нужные = Новый Соответствие;
    Для Каждого Запись Из Основание.rows Цикл
        Если ТолькоСопоставлениеСтруктурыУчета(Поле(Запись.rule, "targetType")) Тогда Продолжить; КонецЕсли;
        Для Каждого Настройка Из Поле(Запись.rule, "fields") Цикл
            Если Поле(Настройка, "write") Или ПолеУчаствуетВКлючах(Запись.rule, Поле(Настройка, "source")) Тогда УчестьСсылкиСтруктурыУчета(Поле(Запись.fields, Поле(Настройка, "target"), Поле(Запись.fields, Поле(Настройка, "source"))), Нужные, Основание.rules); КонецЕсли;
        КонецЦикла;
        Для Каждого Имя Из СтрРазделить("tableParts,registerSets", ",") Цикл
            Для Каждого Набор Из Поле(Поле(Запись, "payload"), Имя, Новый Массив) Цикл УчестьСсылкиСтруктурыУчета(Поле(Набор, "rows"), Нужные, Основание.rules); КонецЦикла;
        КонецЦикла;
    КонецЦикла;
    Для Каждого Запись Из Основание.records Цикл
        УчестьСсылкиСтруктурыУчета(Поле(Запись, "key"), Нужные, Основание.rules);
        Правило = ПравилоНессылочнойЗаписиПакета(Запись, Основание.rules, "naturalKey");
        Для Каждого Настройка Из Поле(Правило, "fields") Цикл Если Поле(Настройка, "write") Тогда УчестьСсылкиСтруктурыУчета(Поле(Поле(Запись, "fields"), Поле(Настройка, "target")), Нужные, Основание.rules); КонецЕсли; КонецЦикла;
    КонецЦикла;
    Для Проход = 1 По Основание.rows.Количество() + 1 Цикл
        Было = Нужные.Количество();
        Для Каждого Запись Из Основание.rows Цикл
            Если Не ЕстьПоле(Нужные, КлючСсылкиСопоставления(Запись.identity)) Тогда Продолжить; КонецЕсли;
            Если СтрРазделить(Поле(Запись.rule, "targetType"), ".")[0] = "ПланСчетов" Тогда УчестьСсылкиСтруктурыУчета(Поле(Поле(Запись, "payload"), "subcontoKinds", Новый Массив), Нужные, Основание.rules); КонецЕсли;
            Для Каждого Ключ Из Поле(Запись.rule, "matchKeys") Цикл Для Каждого Имя Из Ключ Цикл УчестьСсылкиСтруктурыУчета(Поле(Запись.fields, Имя), Нужные, Основание.rules); КонецЦикла; КонецЦикла;
        КонецЦикла;
        Если Было = Нужные.Количество() Тогда Прервать; КонецЕсли;
    КонецЦикла;
    Возврат Нужные;
КонецФункции
Процедура УчестьСсылкиСтруктурыУчета(Значение, Нужные, Правила)
    Если ЭтоОбъектJSON(Значение) Тогда
        Если Поле(Значение, "kind", "") = "Ref" Тогда
            Если ТолькоСопоставлениеСтруктурыУчета(Поле(Значение, "type")) Тогда
                Назначение = НормализоватьНазначениеСсылкиПакета(Значение, Правила); Нужные.Вставить(КлючСсылкиСопоставления(Назначение), Истина);
            КонецЕсли;
        Иначе Для Каждого Пара Из Значение Цикл УчестьСсылкиСтруктурыУчета(Пара.Значение, Нужные, Правила); КонецЦикла; КонецЕсли;
    ИначеЕсли ТипЗнч(Значение) = Тип("Массив") Тогда Для Каждого Узел Из Значение Цикл УчестьСсылкиСтруктурыУчета(Узел, Нужные, Правила); КонецЦикла; КонецЕсли;
КонецПроцедуры
Процедура ПроверитьОтсутствиеЗаписиСтруктурыУчета(Операция)
    Если ТолькоСопоставлениеСтруктурыУчета(Поле(Операция.rule, "targetType", "")) И (Операция.action = "create" Или Операция.action = "update") Тогда
        ОшибкаКонтракта("accounting.write.denied", НСтр("ru='План содержит запрещённую запись ПВХ или плана счетов. Подготовьте новый план исключительно matchOnly.'"));
    КонецЕсли;
КонецПроцедуры
Функция ПоследняяСхемаПроекта(Корень, Приемник) Экспорт
    Каталог = ПутьВПроекте(Корень, СегментыПутиПроекта("Metadata/" + ПроверенныйUUIDПроекта(Приемник)));
    Последняя = Неопределено; ИмяПоследней = "";
    Для Каждого ФайлСхемы Из НайтиФайлы(Каталог, "schema-*.json") Цикл
        Если Не СтрПодобнаПоРегулярномуВыражению(ФайлСхемы.Имя, "^schema-[0-9]{6}\.json$") Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Неизвестный файл версии схемы.'")); КонецЕсли;
        Если ФайлСхемы.Имя > ИмяПоследней Тогда ИмяПоследней = ФайлСхемы.Имя; КонецЕсли;
    КонецЦикла;
    Если Не ПустаяСтрока(ИмяПоследней) Тогда
        Последняя = ПрочитатьДокументПроекта(Корень, "Metadata/" + Приемник + "/" + ИмяПоследней);
        Схема = Поле(Последняя, "schema"); ПроверитьКонтракт("metadata", Схема);
        Если Поле(Схема, "participantId") <> Приемник Или ИмяПоследней <> "schema-" + Формат(Поле(Последняя, "revision"), "ЧЦ=6; ЧВН=; ЧГ=0") + ".json" Тогда ОшибкаКонтракта("project.schema", НСтр("ru='UUID приёмника или номер схемы не соответствует каталогу.'")); КонецЕсли;
    КонецЕсли;
    Если Последняя <> Неопределено Тогда
        Последняя.Вставить("root", КореньКаталогаПроекта(Корень));
        Если ЕстьПоле(Последняя, "storageFormat") Тогда
            Если СтрРазделить("segmented-2,segmented-3", ",").Найти(Поле(Последняя, "storageFormat")) = Неопределено Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Сформируйте новую схему приёмника формата segmented-3.'")); КонецЕсли;
            // Full integrity validation remains explicit before exchange; UI reads only the index.
            Если Не ЕстьПоле(Последняя, "recorderIndex") Тогда ОшибкаКонтракта("project.schema.version", НСтр("ru='Сформируйте новую схему приёмника: компактный индекс отсутствует.'")); КонецЕсли;
        КонецЕсли;
    КонецЕсли;
    Возврат Последняя;
КонецФункции
Функция СохранитьСхемуПриемникаПроекта(Корень, Приемник, КонтекстФона = Неопределено) Экспорт
    ОткрытьПроектОбмена(Корень); ПроверенныйUUIDПроекта(Приемник);
    Если КонтекстФона = Неопределено Тогда ПроверитьНезавершенныеЗапускиЗагрузки(Корень); КонецЕсли;
    Профиль = ИсточникПроекта(Корень);
    Если Профиль = Неопределено Или Поле(Профиль, "participantId") <> Приемник Тогда Профиль = ПрочитатьФайлКонтракта("profile", ПутьВПроекте(Корень, СегментыПутиПроекта("Profiles/Targets/" + Приемник + ".json"))); КонецЕсли;
    Если Поле(Профиль, "participantId") <> Приемник Тогда ОшибкаКонтракта("project.target", НСтр("ru='Неверный профиль приёмника.'")); КонецЕсли;
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        Предыдущая = ПоследняяСхемаПроекта(Корень, Приемник);
        Номер = ?(Предыдущая = Неопределено, 1, Поле(Предыдущая, "revision", 0) + 1);
        Если Номер > 999999 Тогда ОшибкаКонтракта("project.schema.revision", НСтр("ru='Достигнут предел номера редакции схемы.'")); КонецЕсли;
        КаталогВерсии = "Metadata/" + Приемник + "/v-" + Формат(Номер, "ЧЦ=6; ЧВН=; ЧГ=0") + "-" + НРег(Строка(Новый УникальныйИдентификатор));
        СоздатьКаталог(ПутьВПроекте(Корень, СегментыПутиПроекта(КаталогВерсии)));
        Индексы = Новый Соответствие; ИндексРегистраторов = Новый Соответствие; Всего = 0; Ограничений = 0;
        Для Каждого Коллекция Из КоллекцииСхемыПроекта() Цикл
            Для Каждого Описание Из Коллекция Цикл
                ПрогрессСхемы054(КонтекстФона, "schemaObjects", Всего);
                Диагностика = Новый Массив; Объект = ОписаниеОбъектаДляПроекта(Описание, Диагностика);
                ПроверитьКонтракт("metadata", Новый Структура("formatVersion,participantId,configuration,objects", 1, Приемник, СведенияОКонфигурацииВыгрузки(), МассивИзОдногоЗначения(Объект)));
                Всего = Всего + 1; Ограничений = Ограничений + Диагностика.Количество();
                ИмяФайла = "object-" + Формат(Всего, "ЧЦ=6; ЧВН=; ЧГ=0") + ".json";
                ЗаписатьДокументПроекта(Корень, КаталогВерсии + "/" + ИмяФайла, Новый Структура("object,unsupported", Объект, Диагностика));
                Запись = СведенияОФрагментеСхемы(Корень, КаталогВерсии, ИмяФайла); Запись.Вставить("name", Поле(Объект, "name")); Запись.Вставить("kind", Поле(Объект, "kind"));
                ЗаполнитьПроекциюМетаданных(Запись, Объект, Описание.Синоним);
                Для Каждого Регистратор Из Поле(Объект, "recorders", Новый Массив) Цикл
                    Если СтрРазделить("AccumulationRegister,InformationRegister,AccountingRegister", ",").Найти(Поле(Объект, "kind")) = Неопределено Тогда Продолжить; КонецЕсли;
                    Если Не ЕстьПоле(ИндексРегистраторов, Регистратор) Тогда ИндексРегистраторов.Вставить(Регистратор, Новый Массив); КонецЕсли;
                    Поле(ИндексРегистраторов, Регистратор).Добавить(Поле(Объект, "name"));
                КонецЦикла;
                Корзина = КорзинаИндексаСхемы(Поле(Объект, "name")); Индекс = Индексы.Получить(Корзина);
                Если Индекс = Неопределено Тогда Индекс = Новый Соответствие; Индексы.Вставить(Корзина, Индекс); КонецЕсли;
                Если ЕстьПоле(Индекс, Поле(Объект, "name")) Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Обнаружен повтор объекта схемы.'")); КонецЕсли;
                Индекс.Вставить(Поле(Объект, "name"), Запись);
            КонецЦикла;
        КонецЦикла;
        ПрогрессСхемы054(КонтекстФона, "schemaIndex", Всего);
        ЧастиИндекса = Новый Соответствие;
        Для Каждого Пара Из Индексы Цикл
            ИмяФайла = "index-" + Пара.Ключ + ".json";
            ЗаписатьДокументПроекта(Корень, КаталогВерсии + "/" + ИмяФайла, Пара.Значение);
            ЧастиИндекса.Вставить(Пара.Ключ, СведенияОФрагментеСхемы(Корень, КаталогВерсии, ИмяФайла));
        КонецЦикла;
        Заголовок = Новый Структура("formatVersion,participantId,configuration,objects", 1, Приемник, СведенияОКонфигурацииВыгрузки(), Новый Массив);
        Документ = Новый Структура("storageFormat,revision,createdAt,schema,directory,indexParts,objectsCount,diagnosticCount", "segmented-2", Номер, XMLСтрока(ТекущаяДата()), Заголовок, КаталогВерсии, ЧастиИндекса, Всего, Ограничений);
        Документ.Вставить("recorderIndex", ИндексРегистраторов);
        Документ.Вставить("root", КореньКаталогаПроекта(Корень));
        ПрогрессСхемы054(КонтекстФона, "schemaValidation", Всего);
        ПроверитьФрагментыСхемыПроекта(Документ);
        ПодготовитьПаспортЦелостностиСхемы(Документ);
        Для Каждого КлючКэша Из СтрРазделить("root,compactIndex,loadedObjects,loadedBuckets", ",") Цикл Документ.Удалить(КлючКэша); КонецЦикла;
        ПрогрессСхемы054(КонтекстФона, "schemaPublish", Всего);
        ЗаписатьДокументПроекта(Корень, "Metadata/" + Приемник + "/schema-" + Формат(Номер, "ЧЦ=6; ЧВН=; ЧГ=0") + ".json", Документ);
        Документ.Вставить("root", КореньКаталогаПроекта(Корень));
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
    Возврат Документ;
КонецФункции
Функция КорзинаИндексаСхемы(Имя)
    Возврат Лев(ХешЗначенияЗагрузки(Имя), 2);
КонецФункции
Функция СведенияОФрагментеСхемы(Корень, Каталог, Имя)
    Путь = ПутьВПроекте(Корень, СегментыПутиПроекта(Каталог + "/" + Имя)); ФайлФрагмента = Новый Файл(Путь);
    Возврат Новый Структура("file,bytes,sha256", Имя, ФайлФрагмента.Размер(), ХешФайла(Путь));
КонецФункции
Функция ПрочитатьФрагментСхемыПроекта(Документ, Запись)
    Если ЕстьПоле(Документ, "accessCounters") Тогда
        Счетчики = Поле(Документ, "accessCounters");
        Если Лев(Поле(Запись, "file"), 6) = "index-" Тогда Счетчики.Вставить("indexReads", Поле(Счетчики, "indexReads") + 1); Иначе Счетчики.Вставить("contractReads", Поле(Счетчики, "contractReads") + 1); КонецЕсли;
        Счетчики.Вставить("deserializations", Поле(Счетчики, "deserializations") + 1);
    КонецЕсли;
    ПроверитьФайлФрагментаСхемы(Документ, Запись, Истина);
    Двоичные = Новый ДвоичныеДанные(ПутьВПроекте(Поле(Документ, "root"), СегментыПутиПроекта(Поле(Документ, "directory") + "/" + Поле(Запись, "file"))));
    Хеш = Новый ХешированиеДанных(ХешФункция.SHA256); Хеш.Добавить(Двоичные);
    Если Двоичные.Размер() <> Поле(Запись, "bytes") Или НРег(ПолучитьHexСтрокуИзДвоичныхДанных(Хеш.ХешСумма)) <> Поле(Запись, "sha256") Тогда
        ОшибкаКонтракта("project.schema.part", НСтр("ru='Фрагмент схемы изменён или повреждён.'"));
    КонецЕсли;
    Оболочка = ЗначениеИзJSON(ПолучитьСтрокуИзДвоичныхДанных(Двоичные, КодировкаТекста.UTF8));
    Если Поле(Оболочка, "formatVersion") <> 1 Или Не ЕстьПоле(Оболочка, "data") Или Поле(Оболочка, "sha256") <> ХешЗначенияЗагрузки(Поле(Оболочка, "data")) Тогда
        ОшибкаКонтракта("project.integrity", НСтр("ru='Документ проекта повреждён.'"));
    КонецЕсли;
    Возврат Поле(Оболочка, "data");
КонецФункции
Функция ПроверитьФайлФрагментаСхемы(Документ, Запись, ТолькоПуть = Ложь)
    Корень = Поле(Документ, "root"); Каталог = Поле(Документ, "directory"); Имя = ПроверенноеИмяПроекта(Поле(Запись, "file"));
    Приемник = ПроверенныйUUIDПроекта(Поле(Поле(Документ, "schema"), "participantId"));
    Если Лев(Каталог, СтрДлина("Metadata/" + Приемник + "/v-")) <> "Metadata/" + Приемник + "/v-" Тогда ОшибкаКонтракта("project.schema.path", НСтр("ru='Каталог фрагмента не принадлежит версии схемы этого приёмника.'")); КонецЕсли;
    Путь = ПутьВПроекте(Корень, СегментыПутиПроекта(Каталог + "/" + Имя)); ФайлФрагмента = Новый Файл(Путь);
    Если Не ФайлФрагмента.Существует() Или ФайлФрагмента.ЭтоКаталог() Тогда ОшибкаКонтракта("project.schema.part", НСтр("ru='Фрагмент схемы отсутствует или недоступен. Выбор прежней версии автоматически не выполняется.'")); КонецЕсли;
    Если ФайлФрагмента.Размер() > ЛимитыФормата().jsonBytes Тогда ОшибкаКонтракта("project.schema.part", НСтр("ru='Отдельный фрагмент схемы превышает допустимый размер.'")); КонецЕсли;
    Если ТолькоПуть Тогда Возврат Путь; КонецЕсли;
    Если ФайлФрагмента.Размер() <> Поле(Запись, "bytes") Или ХешФайла(Путь) <> Поле(Запись, "sha256") Тогда ОшибкаКонтракта("project.schema.part", НСтр("ru='Контрольная сумма фрагмента схемы не совпадает. Работа с этой схемой заблокирована.'")); КонецЕсли;
    Возврат Путь;
КонецФункции
Процедура ПроверитьФрагментыСхемыПроекта(Документ)
    НачалоЗамера = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Попытка ПроверитьФрагментыСхемыПроектаБезЗамера(Документ);
    Исключение УчестьТехническийЗамер("schemaIntegrity", НачалоЗамера); ВызватьИсключение; КонецПопытки;
    УчестьТехническийЗамер("schemaIntegrity", НачалоЗамера);
КонецПроцедуры
Процедура ПроверитьФрагментыСхемыПроектаБезЗамера(Документ)
    Всего = 0; Имена = Новый Соответствие; ОжидаемыеРегистраторы = Новый Соответствие; ПроверенныйИндекс = Новый Соответствие;
    Для Каждого Пара Из Поле(Документ, "indexParts") Цикл
        Индекс = ПрочитатьФрагментСхемыПроекта(Документ, Пара.Значение);
        Для Каждого Объект Из Индекс Цикл
            Если КорзинаИндексаСхемы(Объект.Ключ) <> Пара.Ключ Или Объект.Ключ <> Поле(Объект.Значение, "name") Или ЕстьПоле(Имена, Объект.Ключ) Тогда ОшибкаКонтракта("project.schema.index", НСтр("ru='Индекс схемы повреждён или содержит повторы.'")); КонецЕсли;
            КонтрольПрогрессаМетаданных(Документ, Всего);
            Данные = ПрочитатьФрагментСхемыПроекта(Документ, Объект.Значение);
            Описание = Поле(Данные, "object"); Проекция = Новый Структура;
            ПроверитьКонтракт("metadata", Новый Структура("formatVersion,participantId,configuration,objects", 1, Поле(Поле(Документ, "schema"), "participantId"), Поле(Поле(Документ, "schema"), "configuration"), МассивИзОдногоЗначения(Описание)));
            Если Поле(Описание, "name") <> Объект.Ключ Тогда ОшибкаКонтракта("project.schema.index", НСтр("ru='Объект фрагмента не соответствует индексу.'")); КонецЕсли;
            Если ЕстьПоле(Поле(Документ, "requiredObjects"), Объект.Ключ) Тогда Поле(Документ, "loadedObjects").Вставить(Объект.Ключ, Данные); КонецЕсли;
            ЗаполнитьПроекциюМетаданных(Проекция, Описание, Поле(Объект.Значение, "synonym", ""));
            Для Каждого ПолеПроекции Из СтрРазделить("recorders,independent,tableParts", ",") Цикл
                Если Не РавныЗначенияКонтракта(Поле(Проекция, ПолеПроекции), Поле(Объект.Значение, ПолеПроекции)) Тогда ОшибкаКонтракта("project.schema.projection", НСтр("ru='Компактный индекс не соответствует контракту объекта.'")); КонецЕсли;
            КонецЦикла;
            Если СтрРазделить("AccumulationRegister,InformationRegister,AccountingRegister", ",").Найти(Поле(Описание, "kind")) <> Неопределено Тогда
                Для Каждого Регистратор Из Поле(Описание, "recorders", Новый Массив) Цикл
                    Если Не ЕстьПоле(ОжидаемыеРегистраторы, Регистратор) Тогда ОжидаемыеРегистраторы.Вставить(Регистратор, Новый Соответствие); КонецЕсли;
                    Поле(ОжидаемыеРегистраторы, Регистратор).Вставить(Объект.Ключ, Истина);
                КонецЦикла;
            КонецЕсли;
            ПроверенныйИндекс.Вставить(Объект.Ключ, Объект.Значение);
            Имена.Вставить(Объект.Ключ, Истина); Всего = Всего + 1;
        КонецЦикла;
    КонецЦикла;
    Если Всего <> Поле(Документ, "objectsCount") Тогда ОшибкаКонтракта("project.schema.index", НСтр("ru='Число объектов в индексе схемы не совпадает с паспортом версии.'")); КонецЕсли;
    ФактическиеРегистраторы = Новый Соответствие;
    Для Каждого Пара Из Поле(Документ, "recorderIndex", Новый Соответствие) Цикл
        Регистры = Новый Соответствие;
        Для Каждого Имя Из Пара.Значение Цикл
            Если ЕстьПоле(Регистры, Имя) Тогда ОшибкаКонтракта("project.schema.recorders", НСтр("ru='Повтор регистра в обратном индексе.'")); КонецЕсли;
            Регистры.Вставить(Имя, Истина);
        КонецЦикла;
        ФактическиеРегистраторы.Вставить(Пара.Ключ, Регистры);
    КонецЦикла;
    Если Не РавныЗначенияКонтракта(ОжидаемыеРегистраторы, ФактическиеРегистраторы) Тогда ОшибкаКонтракта("project.schema.recorders", НСтр("ru='Обратный индекс регистраторов не соответствует контрактам.'")); КонецЕсли;
    Документ.Вставить("compactIndex", ПроверенныйИндекс);
КонецПроцедуры
Функция ДанныеОбъектаСхемыПроекта(Документ, Имя)
    Если ЕстьПоле(Документ, "compactIndex") Тогда
        Индекс = Поле(Документ, "compactIndex");
    Иначе
        Корзина = КорзинаИндексаСхемы(Имя);
        Если Не ЕстьПоле(Документ, "loadedBuckets") Тогда Документ.Вставить("loadedBuckets", Новый Соответствие); КонецЕсли;
        Индекс = Поле(Поле(Документ, "loadedBuckets"), Корзина);
        Если Индекс = Неопределено Тогда
            ЗаписьЧасти = Поле(Поле(Документ, "indexParts"), Корзина);
            Если ЗаписьЧасти = Неопределено Тогда ОшибкаКонтракта("project.target", НСтр("ru='Объект отсутствует в схеме приёмника.'")); КонецЕсли;
            Индекс = ПрочитатьФрагментСхемыПроекта(Документ, ЗаписьЧасти);
            Поле(Документ, "loadedBuckets").Вставить(Корзина, Индекс);
        КонецЕсли;
    КонецЕсли;
    Запись = Поле(Индекс, Имя);
    Если Запись = Неопределено Тогда ОшибкаКонтракта("project.target", НСтр("ru='Объект отсутствует в схеме приёмника.'")); КонецЕсли;
    // Cache belongs to this parsed immutable revision and this logical operation only.
    Если Не ЕстьПоле(Документ, "loadedObjects") Тогда Документ.Вставить("loadedObjects", Новый Соответствие); КонецЕсли;
    Данные = Поле(Поле(Документ, "loadedObjects"), Имя);
    Если Данные = Неопределено Тогда
        Данные = ПрочитатьФрагментСхемыПроекта(Документ, Запись);
        Если Поле(Поле(Данные, "object"), "name") <> Имя Тогда ОшибкаКонтракта("project.schema.index", НСтр("ru='Объект фрагмента не соответствует индексу.'")); КонецЕсли;
        Поле(Документ, "loadedObjects").Вставить(Имя, Данные);
    КонецЕсли;
    Возврат Данные;
КонецФункции
Функция СписокОбъектовСхемыПроекта(Документ) Экспорт
    Если Не ЕстьПоле(Документ, "storageFormat") Тогда Возврат Поле(Поле(Документ, "schema"), "objects"); КонецЕсли;
    Результат = Новый Массив;
    Для Каждого Пара Из ИндексМетаданныхПроекта(Документ) Цикл Результат.Добавить(Пара.Значение); КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ОграниченияОбъектаСхемыПроекта(Документ, Имя) Экспорт
    Если ЕстьПоле(Документ, "storageFormat") Тогда Возврат Поле(ДанныеОбъектаСхемыПроекта(Документ, Имя), "unsupported"); КонецЕсли;
    Результат = Новый Массив;
    Для Каждого Ограничение Из Поле(Документ, "unsupported") Цикл Если Поле(Ограничение, "object") = Имя Тогда Результат.Добавить(Ограничение); КонецЕсли; КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ОписаниеСхемыПроекта(Документ) Экспорт
    Если Документ = Неопределено Тогда Возврат НСтр("ru='Схема отсутствует. Сначала выгрузите её в базе приёмника.'"); КонецЕсли;
    Возврат СтрШаблон(НСтр("ru='Схема № %1 от %2. Объектов: %3. Диагностик ограничений: %4.'"),
        Поле(Документ, "revision"), Поле(Документ, "createdAt"), Поле(Документ, "objectsCount", Поле(Поле(Документ, "schema"), "objects").Количество()), Поле(Документ, "diagnosticCount", 0));
КонецФункции
Процедура ЗаполнитьПроекциюМетаданных(Запись, Объект, Синоним)
    Запись.Вставить("synonym", Синоним);
    Запись.Вставить("recorders", Поле(Объект, "recorders", Новый Массив));
    Запись.Вставить("independent", Поле(Объект, "kind") = "InformationRegister" И Поле(Запись, "recorders").Количество() = 0);
    Части = Новый Массив;
    Для Каждого Часть Из Поле(Объект, "tableParts", Новый Массив) Цикл Части.Добавить(Новый Структура("name", Поле(Часть, "name"))); КонецЦикла;
    Запись.Вставить("tableParts", Части);
КонецПроцедуры
Функция ИндексМетаданныхПроекта(Документ) Экспорт
    Адрес = Поле(Документ, "sessionIndex", "");
    Если Не ПустаяСтрока(Адрес) И ЭтоАдресВременногоХранилища(Адрес) Тогда
        Снимок = ПолучитьИзВременногоХранилища(Адрес);
        Если Снимок <> Неопределено И Снимок.root = Поле(Документ, "root") И Снимок.directory = Поле(Документ, "directory") Тогда Возврат Снимок.index; КонецЕсли;
    КонецЕсли;
    Если ЕстьПоле(Документ, "compactIndex") Тогда Возврат Поле(Документ, "compactIndex"); КонецЕсли;
    Индекс = Новый Соответствие;
    Если ЕстьПоле(Документ, "storageFormat") Тогда
        Для Каждого Часть Из Поле(Документ, "indexParts") Цикл
            Для Каждого Пара Из ПрочитатьФрагментСхемыПроекта(Документ, Часть.Значение) Цикл Индекс.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
        КонецЦикла;
    Иначе
        Для Каждого Объект Из Поле(Поле(Документ, "schema"), "objects") Цикл
            Запись = Новый Структура("name,kind", Поле(Объект, "name"), Поле(Объект, "kind"));
            ЗаполнитьПроекциюМетаданных(Запись, Объект, ""); Индекс.Вставить(Поле(Объект, "name"), Запись);
        КонецЦикла;
    КонецЕсли;
    Документ.Вставить("compactIndex", Индекс); Возврат Индекс;
КонецФункции
Функция РегистрыДокументаСхемы(Документ, Имя) Экспорт
    Если ЕстьПоле(Документ, "recorderIndex") Тогда Возврат Поле(Поле(Документ, "recorderIndex"), Имя, Новый Массив); КонецЕсли;
    Результат = Новый Массив;
    Для Каждого Пара Из ИндексМетаданныхПроекта(Документ) Цикл
        Если СтрРазделить("AccumulationRegister,InformationRegister,AccountingRegister", ",").Найти(Поле(Пара.Значение, "kind")) <> Неопределено И Поле(Пара.Значение, "recorders", Новый Массив).Найти(Имя) <> Неопределено Тогда Результат.Добавить(Пара.Ключ); КонецЕсли;
    КонецЦикла;
    Возврат Результат;
КонецФункции
Процедура КонтрольПрогрессаМетаданных(Документ, Проверено = -1)
    Контекст = Поле(Документ, "preparationProbe");
    Если Контекст = Неопределено Или Контекст.channel = Неопределено Тогда Возврат; КонецЕсли;
    ЭтоПравило = Проверено < 0;
    Если ЭтоПравило Тогда
        Проверено = Поле(Контекст, "rulesChecked", 0) + 1; Контекст.Вставить("rulesChecked", Проверено);
    КонецЕсли;
    Если ТекущаяУниверсальнаяДатаВМиллисекундах() - Контекст.lastAt < 2000 Тогда Возврат; КонецЕсли;
    Контекст.lastAt = ТекущаяУниверсальнаяДатаВМиллисекундах();
    ПроверитьРезервТекущегоЗапуска(Контекст.channel);
    Если ЗапрошенаОстановкаФона(Контекст.channel) Тогда ОшибкаКонтракта("preparation.stopped", НСтр("ru='Остановка подготовки между компонентами схемы.'")); КонецЕсли;
    СообщитьПрогрессФонаБСП(Контекст.channel, "initializing",
        ?(ЭтоПравило, НСтр("ru='Проверка правил.'"), НСтр("ru='Проверка компонентов схемы.'")), Проверено,
        ?(ЭтоПравило, Поле(Контекст, "rulesTotal", 0), Поле(Документ, "objectsCount", 0)));
КонецПроцедуры
Функция ТипВыбранногоПоляПриемника(ПравилаJSON, Идентификатор, ДокументJSON, ИмяНабора, ИмяИсточника, ИмяЦели, ЯвноеПравило = "") Экспорт
    Если ПустаяСтрока(ИмяЦели) Тогда Возврат Новый Структура("Тип,Диагностика", "", ""); КонецЕсли;
    Контекст = КонтекстПоляМастера(ПравилаJSON, Идентификатор, ДокументJSON, ИмяНабора);
    Возврат ТипПоляМастераИзКонтекста(Контекст, ИмяИсточника, ИмяЦели, ЯвноеПравило);
КонецФункции
Функция ТипПоляМастераИзКонтекста(Контекст, ИмяИсточника, ИмяЦели, ЯвноеПравило = "") Экспорт
    Результат = Новый Структура("Тип,Диагностика", "", "");
    Если ПустаяСтрока(ИмяЦели) Тогда Возврат Результат; КонецЕсли;
    Правила = Контекст.rules; Набор = Контекст.dataset; Правило = Контекст.rule; ПоляЦели = Контекст.fields;
    ОписаниеЦели = Неопределено;
    Для Каждого ПолеЦели Из ПоляЦели Цикл Если Поле(ПолеЦели, "name") = ИмяЦели Тогда ОписаниеЦели = ПолеЦели; КонецЕсли; КонецЦикла;
    Если ОписаниеЦели = Неопределено Тогда Результат.Диагностика = НСтр("ru='Поле отсутствует в текущем наборе схемы приёмника.'"); Возврат Результат; КонецЕсли;
    Результат.Тип = ПредставлениеТипаПоля(Поле(ОписаниеЦели, "type"));
    Описания = ОписанияПолейИсточникаНабора(Правило, Набор);
    Найдено = Ложь;
    Для Каждого Описание Из Описания Цикл
        Если Поле(Описание, "name") <> ИмяИсточника Тогда Продолжить; КонецЕсли;
        Найдено = Истина;
        ТипИсточника = ОписаниеКолонкиДляЦелевогоПоля(Поле(Описание, "type"), Поле(ОписаниеЦели, "type"));
        Для Каждого Связь Из Поле(Набор, "referenceMappings", Новый Соответствие) Цикл
            Если Поле(Связь.Значение, "column") = ИмяИсточника Тогда ТипИсточника.Вставить("types", МассивИзОдногоЗначения(Поле(ПравилоПоИдентификатору(Правила, Поле(Связь.Значение, "ruleId")), "sourceType"))); КонецЕсли;
        КонецЦикла;
        Результат.Диагностика = ДиагностикаТиповПроекта(ТипИсточника, Поле(ОписаниеЦели, "type"), Правила, ЯвноеПравило);
    КонецЦикла;
    Если Не Найдено Тогда Результат.Диагностика = НСтр("ru='Описание типа источника отсутствует; выполните предпросмотр запроса.'"); КонецЕсли;
    Возврат Результат;
КонецФункции
Процедура ФазаПубликации(Ядро, Фаза)
    Канал = Поле(Ядро, "publicationChannel");
    Если Канал = Неопределено Тогда Возврат; КонецЕсли;
    ПроверитьРезервТекущегоЗапуска(Канал);
    Если Канал.kind = "syncPublication" Тогда ОбновитьВладельцаФоновойПодготовки(Канал); КонецЕсли;
    Если ЗапрошенаОстановкаФона(Канал) Тогда ОшибкаКонтракта("publication.stopped", НСтр("ru='Формирование пакета остановлено до точки публикации.'")); КонецЕсли;
    СообщитьПрогрессФонаБСП(Канал, Фаза, НСтр("ru='Формирование пакета.'"));
КонецПроцедуры
Процедура ПроверитьЧастиПередПубликацией(Ядро)
    Для Каждого Часть Из Ядро.parts Цикл
        ФазаПубликации(Ядро, "spoolIntegrity");
        Путь = Ядро.directory + "/contents/" + Поле(Часть, "name");
        Файл = Новый Файл(Путь);
        Если Не Файл.Существует() Или Файл.Размер() <> Поле(Часть, "size") Или ХешФайла(Путь) <> Поле(Часть, "sha256") Тогда ОшибкаКонтракта("publication.spool", НСтр("ru='Подготовленная часть данных отсутствует или изменена.'")); КонецЕсли;
    КонецЦикла;
КонецПроцедуры
Процедура ЗафиксироватьПакетНаДиске(Ядро, ВременныйПакет)
    Основание = Поле(Ядро, "publicationContext");
    Если Основание = Неопределено Тогда
        ПереместитьНовыйПакет(ВременныйПакет, Ядро.output);
        Возврат;
    КонецЕсли;
    Блокировка = ОткрытьБлокировкуПроекта(Основание.root);
    Попытка
        ПроверитьРезервТекущегоЗапуска(Ядро.publicationChannel);
        Если ЗапрошенаОстановкаФона(Ядро.publicationChannel) Тогда
            ОшибкаКонтракта("publication.stopped", НСтр("ru='Формирование пакета остановлено до точки публикации.'"));
        КонецЕсли;
        Контекст = КонтекстПодготовкиПроекта(Основание.root, Основание.rulesName, Основание.rulesJSON,
            Основание.packageName, Основание.batchSize, Основание.partLimit);
        Если Контекст.output <> Ядро.output Или ХешКонтекстаПодготовки(Контекст) <> Основание.inputHash Тогда
            ОшибкаКонтракта("project.stale", НСтр("ru='Контекст проекта изменился до публикации. Подготовьте состав заново.'"));
        КонецЕсли;
        ПереместитьНовыйПакет(ВременныйПакет, Ядро.output);
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецПроцедуры
Процедура ПереместитьНовыйПакет(ВременныйПакет, Назначение)
    Если СуществуетФайлПодготовки(Назначение) Тогда
        ОшибкаКонтракта("publication.exists", НСтр("ru='Имя пакета уже занято. Публикация без перезаписи запрещена.'"));
    КонецЕсли;
    ПереместитьФайл(ВременныйПакет, Назначение);
КонецПроцедуры
Функция ПроверенноеИмяПроекта(Имя) Экспорт
    Если ТипЗнч(Имя) <> Тип("Строка") Или ПустаяСтрока(Имя) Или СтрДлина(Имя) > 80
        Или Имя <> СокрЛП(Имя) Или Прав(Имя, 1) = "."
        Или СтрПодобнаПоРегулярномуВыражению(Имя, ".*[\\/:*?""<>|\x00-\x1F].*")
        Или СтрНайти(Имя, "..") > 0
        Или СтрПодобнаПоРегулярномуВыражению(ВРег(Имя), "^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(\..*)?$") Тогда
        ОшибкаКонтракта("project.name", НСтр("ru='Недопустимое имя. Используйте до 80 символов без разделителей пути, служебных символов и зарезервированных имён Windows.'"));
    КонецЕсли;
    Возврат Имя;
КонецФункции
Функция КореньКаталогаПроекта(Каталог) Экспорт
    Если ТипЗнч(Каталог) <> Тип("Строка") Тогда ОшибкаКонтракта("project.root", НСтр("ru='Укажите абсолютный путь к рабочему каталогу.'")); КонецЕсли;
    НормальныйПуть = СтрЗаменить(Каталог, "\", "/");
    Диск = СтрПодобнаПоРегулярномуВыражению(НормальныйПуть, "^[A-Za-z]:/.*$");
    UNC = Лев(НормальныйПуть, 2) = "//";
    Unix = Лев(НормальныйПуть, 1) = "/" И Не UNC;
    Если Не (Диск Или UNC Или Unix) Или СтрНайти(Каталог, "..") > 0
        Или СтрНайти(НормальныйПуть, "//?") > 0 Или СтрНайти(НормальныйПуть, "//.") > 0 Тогда
        ОшибкаКонтракта("project.root", НСтр("ru='Укажите абсолютный путь без переходов к родительскому каталогу. В клиент-серверной базе каталог должен быть доступен всем рабочим серверам 1С.'"));
    КонецЕсли;
    ЧастиКорня = СтрРазделить(?(Диск, Сред(НормальныйПуть, 4), НормальныйПуть), "/", Ложь);
    Если UNC И ЧастиКорня.Количество() < 2 Тогда ОшибкаКонтракта("project.root", НСтр("ru='UNC-путь должен содержать сервер и общую папку.'")); КонецЕсли;
    ФайлКаталога = Новый Файл(Каталог);
    Если Не ФайлКаталога.Существует() Или Не ФайлКаталога.ЭтоКаталог() Тогда
        ОшибкаКонтракта("project.root", НСтр("ru='Рабочий каталог не существует или недоступен. Выберите существующую папку.'"));
    КонецЕсли;
    Возврат СтрЗаменить(ФайлКаталога.ПолноеИмя, "\", "/");
КонецФункции
Функция ПутьВПроекте(Корень, Сегменты) Экспорт
    Путь = КореньКаталогаПроекта(Корень);
    Для Каждого Сегмент Из Сегменты Цикл
        Путь = Путь + "/" + ПроверенноеИмяПроекта(Сегмент);
    КонецЦикла;
    Возврат Путь;
КонецФункции
Функция СегментыПутиПроекта(ОтносительныйПуть)
    Возврат СтрРазделить(ОтносительныйПуть, "/", Ложь);
КонецФункции
Функция ОткрытьБлокировкуПроекта(Корень) Экспорт
    Путь = ПутьВПроекте(Корень, СегментыПутиПроекта("project.lock"));
    ФайлБлокировки = Новый Файл(Путь);
    Возврат Новый ФайловыйПоток(Путь, ?(ФайлБлокировки.Существует(), РежимОткрытияФайла.Открыть, РежимОткрытияФайла.СоздатьНовый), ДоступКФайлу.ЧтениеИЗапись);
КонецФункции
Процедура ЗаписатьДокументПроекта(Корень, ОтносительныйПуть, Данные)
    Путь = ПутьВПроекте(Корень, СегментыПутиПроекта(ОтносительныйПуть));
    ФайлНазначения = Новый Файл(Путь); СоздатьКаталог(ФайлНазначения.Путь);
    // Снимок может содержать агрегаты активного профилировщика. Его hooks
    // не должны менять эти агрегаты между hash(data) и JSON(envelope).
    ПредыдущиеЗамеры054 = АктивныеЗамерыПодготовки; АктивныеЗамерыПодготовки = Неопределено;
    Попытка
        Оболочка = Новый Структура("formatVersion,data,sha256", 1, Данные, ХешЗначенияЗагрузки(Данные));
        Текст = JSONИзЗначения(Оболочка);
    Исключение АктивныеЗамерыПодготовки = ПредыдущиеЗамеры054; ВызватьИсключение; КонецПопытки;
    АктивныеЗамерыПодготовки = ПредыдущиеЗамеры054;
    Если ПолучитьДвоичныеДанныеИзСтроки(Текст, КодировкаТекста.UTF8).Размер() > ЛимитыФормата().jsonBytes Тогда
        ОшибкаКонтракта("project.fragment", НСтр("ru='Отдельный фрагмент проекта превышает 4 МиБ. Файл не опубликован; общий размер схемы этим пределом не ограничивается.'"));
    КонецЕсли;
    // Читатели видят только закрытый готовый файл. Остаток temp не считается ревизией.
    Если ФайлНазначения.Существует() Тогда ОшибкаКонтракта("project.exists", НСтр("ru='Документ уже опубликован; замена неизменяемой ревизии запрещена.'")); КонецЕсли;
    ВременныйПуть = Путь + ".tmp-" + Строка(Новый УникальныйИдентификатор);
    ЗаписатьНовыйТекстФайла(ВременныйПуть, Текст);
    ПереместитьФайл(ВременныйПуть, Путь);
КонецПроцедуры
Функция ПрочитатьДокументПроекта(Корень, ОтносительныйПуть)
    Путь = ПутьВПроекте(Корень, СегментыПутиПроекта(ОтносительныйПуть));
    Оболочка = ЗначениеИзJSON(ПрочитатьТекстФайла(Путь, ЛимитыФормата().jsonBytes));
    Если Поле(Оболочка, "formatVersion") <> 1 Или Не ЕстьПоле(Оболочка, "data")
        Или Поле(Оболочка, "sha256") <> ХешЗначенияЗагрузки(Поле(Оболочка, "data")) Тогда
        ОшибкаКонтракта("project.integrity", НСтр("ru='Документ проекта повреждён или имеет неподдерживаемую версию. Автоматическая замена запрещена.'"));
    КонецЕсли;
    Возврат Поле(Оболочка, "data");
КонецФункции
Функция ОткрытьПроектОбмена(Каталог) Экспорт
    Корень = КореньКаталогаПроекта(Каталог);
    Проект = ПрочитатьДокументПроекта(Корень, "Project.json");
    Если Поле(Проект, "formatVersion") <> 1 Или Не ЕстьПоле(Проект, "projectId") Или Не ЕстьПоле(Проект, "name") Тогда
        ОшибкаКонтракта("project.version", НСтр("ru='Неподдерживаемый или неполный паспорт проекта.'"));
    КонецЕсли;
    ПроверенноеИмяПроекта(Поле(Проект, "name"));
    Возврат Новый Структура("root,passport", Корень, Проект);
КонецФункции
Функция СоздатьПроектОбмена(Каталог, Имя) Экспорт
    Корень = КореньКаталогаПроекта(Каталог); ПроверенноеИмяПроекта(Имя);
    Если НайтиФайлы(Корень, "*").Количество() <> 0 Тогда ОшибкаКонтракта("project.create", НСтр("ru='Новый проект создаётся только в пустой папке. Для существующего проекта используйте Открыть.'")); КонецЕсли;
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        Паспорт = Новый Структура("formatVersion,projectId,name", 1, НРег(Строка(Новый УникальныйИдентификатор)), Имя);
        ЗаписатьДокументПроекта(Корень, "Project.json", Паспорт);
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
    Возврат ОткрытьПроектОбмена(Корень);
КонецФункции
Функция ПрофилиПроекта(Корень) Экспорт
    ОткрытьПроектОбмена(Корень);
    Результат = Новый Массив;
    Для Каждого ПрофильФайл Из НайтиФайлы(Корень + "/Profiles/Targets", "*.json") Цикл
        Профиль = ПрочитатьФайлКонтракта("profile", ПрофильФайл.ПолноеИмя);
        Если ПрофильФайл.Имя <> Поле(Профиль, "participantId") + ".json" Тогда ОшибкаКонтракта("project.profile", НСтр("ru='Имя файла не соответствует UUID профиля.'")); КонецЕсли;
        Результат.Добавить(Профиль);
    КонецЦикла;
    Возврат Результат;
КонецФункции
Функция ИсточникПроекта(Корень) Экспорт
    Путь = ПутьВПроекте(Корень, СегментыПутиПроекта("Profiles/Source.json")); ФайлПрофиля = Новый Файл(Путь);
    Если Не ФайлПрофиля.Существует() Тогда Возврат Неопределено; КонецЕсли;
    Возврат ПрочитатьФайлКонтракта("profile", Путь);
КонецФункции
Функция ДобавитьПрофильПроекта(Корень, Роль, Имя) Экспорт
    ОткрытьПроектОбмена(Корень);
    Если Роль <> "source" И Роль <> "target" Тогда ОшибкаКонтракта("project.role", НСтр("ru='Неизвестная роль участника.'")); КонецЕсли;
    Профиль = СоздатьПрофиль(Имя);
    ПроверитьКонтракт("profile", Профиль);
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        Источник = ИсточникПроекта(Корень); Приемники = ПрофилиПроекта(Корень);
        Если Роль = "source" И Источник <> Неопределено Тогда ОшибкаКонтракта("project.source", НСтр("ru='Источник уже создан. Подмена профиля запрещена.'")); КонецЕсли;
        Все = Новый Массив;
        Если Источник <> Неопределено Тогда Все.Добавить(Источник); КонецЕсли;
        Для Каждого Приемник Из Приемники Цикл Все.Добавить(Приемник); КонецЦикла;
        Для Каждого Участник Из Все Цикл
            Если Поле(Участник, "participantId") = Поле(Профиль, "participantId") Или НРег(Поле(Участник, "name")) = НРег(Поле(Профиль, "name")) Тогда
                ОшибкаКонтракта("project.profile", НСтр("ru='UUID или имя участника уже используется в проекте.'"));
            КонецЕсли;
        КонецЦикла;
        ОтносительныйПуть = ?(Роль = "source", "Profiles/Source.json", "Profiles/Targets/" + Поле(Профиль, "participantId") + ".json");
        Путь = ПутьВПроекте(Корень, СегментыПутиПроекта(ОтносительныйПуть)); ФайлПрофиля = Новый Файл(Путь); СоздатьКаталог(ФайлПрофиля.Путь);
        ЗаписатьФайлКонтракта("profile", Путь, Профиль); Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
    Возврат Профиль;
КонецФункции
Функция КаталогЗапускаЗагрузки(Контекст)
    Возврат "LoadingRuns/" + ПроверенныйUUIDПроекта(Контекст.runId);
КонецФункции
Функция СостояниеЗапускаЗагрузки(Контекст) Экспорт
    Состояние = ПрочитатьИтогФоновойЗагрузки(Контекст);
    Если Состояние <> Неопределено Тогда Возврат Состояние; КонецЕсли;
    Возврат Новый Структура("runId,phase,message,completed,total,startedAt,updatedAt",
        Контекст.runId, "unknown", НСтр("ru='Устойчивого итога пока нет. Проверьте задание и журнал.'"), 0, 0,
        Контекст.startedAt, Контекст.startedAt);
КонецФункции
Функция ПрочитатьИтогФоновойЗагрузки(Контекст)
    Если Поле(Контекст, "monitorVersion") <> 2 Тогда Возврат Неопределено; КонецЕсли;
    Каталог = КаталогЗапускаЗагрузки(Контекст);
    Путь = Каталог + "/terminal.json";
    Если Не СуществуетФайлПодготовки(ПутьВПроекте(Контекст.root, СегментыПутиПроекта(Путь))) Тогда Возврат Неопределено; КонецЕсли;
    ПроверитьОбластьЗапускаБСП(Контекст);
    Идентификатор = ИдентификаторФоновогоЗапуска(Контекст, Каталог, "job.json");
    Итог = ПрочитатьДокументПроекта(Контекст.root, Путь);
    ПроверитьСвязьФоновогоЗадания(Контекст, Итог, Идентификатор);
    Если ПустаяСтрока(Идентификатор) Или СтрРазделить("ready,stopped,failed,completed,recoveryRequired", ",").Найти(Поле(Итог, "phase")) = Неопределено Тогда
        ОшибкаКонтракта("background.terminal", НСтр("ru='Итог запуска не подтверждён.'"));
    КонецЕсли;
    Если Контекст.kind = "schema" И Поле(Итог, "phase") = "ready" Тогда
        Описание = Поле(Итог, "result");
        Редакция = Поле(Описание, "revision");
        Если Поле(Описание, "participantId") <> Контекст.target Или ТипЗнч(Редакция) <> Тип("Число") Тогда
            ОшибкаКонтракта("schema.result", НСтр("ru='Дескриптор итоговой схемы не соответствует запуску.'"));
        КонецЕсли;
        Имя = "schema-" + Формат(Редакция, "ЧЦ=6; ЧВН=; ЧГ=0") + ".json";
        Документ = ПрочитатьДокументПроекта(Контекст.root, "Metadata/" + ПроверенныйUUIDПроекта(Контекст.target) + "/" + Имя);
        Если Поле(Документ, "revision") <> Редакция Или Поле(Поле(Документ, "schema"), "participantId") <> Контекст.target Тогда
            ОшибкаКонтракта("schema.result", НСтр("ru='Итоговая редакция схемы не соответствует запуску.'"));
        КонецЕсли;
    КонецЕсли;
    Возврат СтруктураКонтекстаЗагрузки(Итог);
КонецФункции
Процедура ЗафиксироватьИтогФоновойЗагрузки(Контекст, Фаза, Сообщение, Завершено, Всего, Результат)
    Итог = СвязьФоновогоЗадания(Контекст, Контекст.workerJobId);
    Для Каждого Запись Из Новый Структура("phase,message,completed,total,startedAt,updatedAt,result,technicalReport",
        Фаза, Сообщение, Завершено, Всего, Контекст.startedAt, XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z",
        Результат, ПоследнийОтчетЗагрузки) Цикл
        Итог.Вставить(Запись.Ключ, Запись.Значение);
    КонецЦикла;
    ЗаписатьОднократныйИтогБСП(Контекст.root, КаталогЗапускаЗагрузки(Контекст) + "/terminal.json", Итог);
КонецПроцедуры
Функция ОстановкаЗагрузкиЗапрошена(Контекст)
    Если Контекст = Неопределено Тогда Возврат Ложь; КонецЕсли;
    Путь = КаталогЗапускаЗагрузки(Контекст) + "/stop.json";
    Если Не СуществуетФайлПодготовки(ПутьВПроекте(Контекст.root, СегментыПутиПроекта(Путь))) Тогда Возврат Ложь; КонецЕсли;
    Маркер = ПрочитатьДокументПроекта(Контекст.root, Путь);
    Если Поле(Маркер, "runId") <> Контекст.runId Тогда ОшибкаКонтракта("load.stop", НСтр("ru='Команда остановки относится к другому запуску.'")); КонецЕсли;
    Если ЕстьПоле(Маркер, "jobId") И Не ПустаяСтрока(Поле(Контекст, "workerJobId", "")) И Поле(Маркер, "jobId") <> Контекст.workerJobId Тогда
        ОшибкаКонтракта("load.stop", НСтр("ru='Команда остановки относится к другому фоновому заданию.'"));
    КонецЕсли;
    Возврат Истина;
КонецФункции
Процедура КонтрольПодготовкиЗагрузки(Контекст, Фаза)
    СменитьФазуЗамеровЗагрузки(Фаза);
    Если Контекст = Неопределено Тогда Возврат; КонецЕсли;
    Если ОстановкаЗагрузкиЗапрошена(Контекст) Тогда ОшибкаКонтракта("load.stopped", НСтр("ru='Подготовка остановлена. Промежуточный план не доступен для записи.'")); КонецЕсли;
    СообщитьПрогрессФонаБСП(Контекст, Фаза, НСтр("ru='Подготовка плана. Остановка возможна после текущего неделимого вызова.'"));
КонецПроцедуры
Процедура ПрогрессЗаписиЗагрузки(Контекст, Завершено, Всего)
    Счетчики = Поле(АктивныеЗамерыПодготовки, "counters");
    Завершено = Поле(Счетчики, "writtenUnits", 0) + Поле(Счетчики, "recoveredUnits", 0) - Поле(Счетчики, "committedUnfinalizedUnits", 0);
    СообщитьПрогрессФонаБСП(Контекст, "writing", НСтр("ru='Выполнение единиц записи. Остановка между транзакциями.'"), Завершено, Всего);
КонецПроцедуры
Процедура ЗапроситьОстановкуЗагрузки(Контекст) Экспорт
    ПроверитьОбластьЗапускаБСП(Контекст);
    Блокировка = ОткрытьБлокировкуОстановкиЗагрузки(Контекст);
    Попытка
        Если Не ОстановкаЗагрузкиЗапрошена(Контекст) Тогда
            Каталог = КаталогЗапускаЗагрузки(Контекст);
            Идентификатор = ИдентификаторФоновогоЗапуска(Контекст, Каталог, "job.json");
            Маркер = Новый Структура("runId", Контекст.runId);
            Если Не ПустаяСтрока(Идентификатор) Тогда Маркер.Вставить("jobId", Идентификатор); КонецЕсли;
            ЗаписатьДокументПроекта(Контекст.root, Каталог + "/stop.json", Маркер);
        КонецЕсли;
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецПроцедуры
Функция ОткрытьБлокировкуОстановкиЗагрузки(Контекст)
    Возврат Новый ФайловыйПоток(ПутьВПроекте(Контекст.root, СегментыПутиПроекта(КаталогЗапускаЗагрузки(Контекст) + "/stop.lock")), РежимОткрытияФайла.Открыть, ДоступКФайлу.ЧтениеИЗапись);
КонецФункции
Процедура ПроверитьНезавершенныеЗапускиЗагрузки(Корень) Экспорт
    Для Каждого Каталог Из НайтиФайлы(Корень + "/LoadingRuns", "*") Цикл
        Если Не Каталог.ЭтоКаталог() Тогда Продолжить; КонецЕсли;
        Контекст = ОткрытьЗапускЗагрузки(Корень, Каталог.Имя);
        Итог = ПрочитатьИтогФоновойЗагрузки(Контекст);
        Если Итог <> Неопределено И Итог.phase <> "recoveryRequired" Тогда Продолжить; КонецЕсли;
        ОшибкаКонтракта("load.active", СтрШаблон(НСтр("ru='Исход запуска %1 не подтверждён. Проверьте задание БСП, план и журнал intent/prepared/done. Автоповтор запрещён.'"), Контекст.runId));
    КонецЦикла;
КонецПроцедуры
Функция СоздатьЗапускЗагрузки(Корень, Вид, Приемник, Путь, РучныеJSON, ОписаниеПлана = Неопределено, ХешПакета = "") Экспорт
    Проект = ОткрытьПроектОбмена(Корень);
    Контекст = Новый Структура("root,runId,kind,target,path,manualJSON,descriptor,startedAt,monitorVersion,baseId,projectId",
        Проект.root, НРег(Строка(Новый УникальныйИдентификатор)), Вид, Приемник, Путь, РучныеJSON, ОписаниеПлана,
        XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z", 2, ИдентичностьБазыФона(), Поле(Проект.passport, "projectId"));
    Если Не ПустаяСтрока(ХешПакета) Тогда Контекст.Вставить("packageHash", ХешПакета); КонецЕсли;
    Контекст.Вставить("startedMs", Формат(ТекущаяУниверсальнаяДатаВМиллисекундах(), "ЧГ=0"));
    Каталог = КаталогЗапускаЗагрузки(Контекст);
    СоздатьКаталог(ПутьВПроекте(Корень, СегментыПутиПроекта(Каталог)));
    ЗаписатьНовыйТекстФайла(ПутьВПроекте(Корень, СегментыПутиПроекта(Каталог + "/stop.lock")), "");
    ЗаписатьДокументПроекта(Корень, Каталог + "/run.json", Контекст);
    Возврат Контекст;
КонецФункции
Функция НачатьФоновуюЗагрузкуБСП(Корень, Вид, Приемник, Путь, РучныеJSON, ОписаниеПлана, ДанныеEPF, ИдентификаторФормы) Экспорт
    ПроверитьУсловияФоновогоЗапускаБСП();
    Если СтрРазделить("prepare,write,schema", ",").Найти(Вид) = Неопределено Тогда ОшибкаКонтракта("load.operation", НСтр("ru='Неизвестная операция загрузки.'")); КонецЕсли;
    Если ТипЗнч(ДанныеEPF) <> Тип("ДвоичныеДанные") Тогда ОшибкаКонтракта("load.epf", НСтр("ru='Передайте EPF на сервер для запуска БСП.'")); КонецЕсли;
    ХешПакета = ?(Вид = "prepare", ХешФайла(Путь), "");
    Блокировка = ОткрытьБлокировкуПроекта(Корень); Контекст = Неопределено;
    Попытка
        ПроверитьНезавершенныеЗапускиЗагрузки(Корень);
        Контекст = СоздатьЗапускЗагрузки(Корень, Вид, Приемник, Путь, РучныеJSON, ОписаниеПлана, ХешПакета);
        Заголовок = ?(Вид = "schema", НСтр("ru='UDE: формирование схемы'"),
            ?(Вид = "prepare", НСтр("ru='UDE: подготовка плана загрузки'"), НСтр("ru='UDE: запись по плану загрузки'")));
        Операция = ЗапуститьОперациюЧерезБСП(Контекст, "ВыполнитьФоновуюЗагрузку", Контекст, Заголовок, ДанныеEPF, ИдентификаторФормы);
        ЗаписатьДокументПроекта(Корень, КаталогЗапускаЗагрузки(Контекст) + "/job.json", СвязьФоновогоЗадания(Контекст, Операция.ИдентификаторЗадания));
        Блокировка.Закрыть(); Возврат Контекст;
    Исключение
        Блокировка.Закрыть();
        Если Контекст <> Неопределено Тогда
            ВызватьИсключение СтрШаблон(НСтр("ru='Исход запуска %1 нужно проверить через подключение и журнал БСП. %2'"), Контекст.runId, ОписаниеОшибки());
        КонецЕсли;
        ВызватьИсключение;
    КонецПопытки;
КонецФункции
Процедура ВыполнитьФоновуюЗагрузку(Параметры, АдресРезультата) Экспорт
    Задание = ПолучитьТекущийСеансИнформационнойБазы().ПолучитьФоновоеЗадание();
    Если Задание = Неопределено Тогда ОшибкаКонтракта("load.background.required", НСтр("ru='БСП попыталась выполнить загрузку синхронно. Запись запрещена.'")); КонецЕсли;
    Контекст = Параметры;
    ПроверитьОбластьЗапускаБСП(Контекст);
    Каталог = КаталогЗапускаЗагрузки(Контекст);
    Сохраненный = ПрочитатьДокументПроекта(Контекст.root, Каталог + "/run.json");
    Если Не РавныЗначенияКонтракта(Сохраненный, Контекст) Тогда ОшибкаКонтракта("load.run", НСтр("ru='Контекст фонового запуска изменился.'")); КонецЕсли;
    Связь = СвязьФоновогоЗадания(Контекст, Задание.УникальныйИдентификатор);
    ЗаписатьДокументПроекта(Контекст.root, Каталог + "/worker.json", Связь);
    Контекст.Вставить("workerJobId", Связь.jobId);
    Контекст.Вставить("progressBudget", НовыйБюджетПрогрессаБСП());
    СеансЗамеров = НачатьЗамерыЗагрузки(Контекст.kind, Контекст.root + "/Loading", Контекст);
    Итог = Неопределено; Завершено = 0; Всего = 0; НачатаЗапись = Ложь; ОшибкаОперации = "";
    Попытка
        Если Контекст.kind = "schema" Тогда
            Если ХешЗначенияЗагрузки(СведенияОКонфигурацииВыгрузки()) <> Поле(Контекст.descriptor, "configurationHash") Тогда
                ОшибкаКонтракта("schema.context", НСтр("ru='Конфигурация исполнителя отличается от контекста запуска схемы.'"));
            КонецЕсли;
            ПрогрессСхемы054(Контекст, "initializing", 0);
            Схема = СохранитьСхемуПриемникаПроекта(Контекст.root, Контекст.target, Контекст);
            Завершено = Поле(Схема, "objectsCount"); Всего = Завершено; Фаза = "ready";
            Итог = Новый Структура("participantId,revision", Контекст.target, Поле(Схема, "revision"));
            Сообщение = НСтр("ru='Схема сформирована и опубликована.'");
        ИначеЕсли Контекст.kind = "prepare" Тогда
            ХешПакета = Поле(Контекст, "packageHash", "");
            Если Не ПустаяСтрока(ХешПакета) И ХешФайла(Контекст.path) <> ХешПакета Тогда
                ОшибкаКонтракта("background.package", НСтр("ru='Пакет изменён после постановки подготовки в очередь.'"));
            КонецЕсли;
            План = ПодготовитьЗагрузкуПроектаNext(Контекст.root, Контекст.target, Контекст.path, Контекст.manualJSON, Контекст);
            КонтрольПодготовкиЗагрузки(Контекст, "publishing");
            Если Не ПустаяСтрока(ХешПакета) И ХешФайла(Контекст.path) <> ХешПакета Тогда
                ОшибкаКонтракта("background.package", НСтр("ru='Пакет изменён во время подготовки плана.'"));
            КонецЕсли;
            Итог = ОписаниеПланаИнтерфейса(План); Фаза = "ready";
            Сообщение = НСтр("ru='План подготовлен. Проверьте и подтвердите его.'");
        Иначе
            КонтрольПодготовкиЗагрузки(Контекст, "validating");
            Проекция = Новый Структура("descriptor,dirty", Контекст.descriptor, Ложь);
            План = ПланДляЗаписиИнтерфейса(Проекция, Контекст.root, Контекст.target, Контекст.path);
            Всего = План.units.Количество(); НачатаЗапись = Истина;
            Результат = ВыполнитьЗагрузкуNext(План, Контекст.descriptor.planId, Контекст);
            Итог = ИтогИсполненияЗагрузки(Результат);
            Итог.Вставить("planId", План.planId); Итог.Вставить("journalDirectory", План.directory);
            Завершено = Итог.completed; Итог.Вставить("remaining", Всего - Завершено);
            Если СеансЗамеров.current.counters.committedUnfinalizedUnits > 0 Тогда
                Фаза = "recoveryRequired";
            Иначе
                Фаза = ?(Результат.stopped, "stopped", ?(Итог.failed > 0, "failed", "completed"));
            КонецЕсли;
            Сообщение = НСтр("ru='Фоновый вызов завершён. Итог записи доступен в журнале и карте.'");
        КонецЕсли;
    Исключение
        ОшибкаОперации = Лев(ПодробноеПредставлениеОшибки(ИнформацияОбОшибке()), 32000);
        Фаза = ?(НачатаЗапись, "recoveryRequired", ?(СтрНайти(ОшибкаОперации, "UDE_CONTRACT: load.stopped:") > 0, "stopped", "failed"));
        Сообщение = ОшибкаОперации;
    КонецПопытки;
    ЗавершитьЗамерыЗагрузки(СеансЗамеров, Фаза);
    Попытка
        ЗафиксироватьИтогФоновойЗагрузки(Контекст, Фаза, Сообщение, Завершено, Всего, Итог);
    Исключение
        Если ПустаяСтрока(ОшибкаОперации) Тогда ВызватьИсключение; КонецЕсли;
        ВызватьИсключение ОшибкаОперации + Символы.ПС + НСтр("ru='Отдельная ошибка сохранения итога: '") + ОписаниеОшибки();
    КонецПопытки;
КонецПроцедуры
Функция ИтогИсполненияЗагрузки(Результат) Экспорт
    Итог = Новый Структура("completed,failed,reason,mappingPath", 0, 0, "", Результат.mappingPath);
    Для Каждого Запись Из Результат.results Цикл
        Если Запись.Статус = НСтр("ru='Ошибка'") Тогда Итог.failed = Итог.failed + 1; Итог.reason = Запись.Причина;
        ИначеЕсли Не ПустаяСтрока(Запись.Единица) Тогда Итог.completed = Итог.completed + 1; КонецЕсли;
    КонецЦикла;
    Возврат Итог;
КонецФункции
Функция ОткрытьЗапускЗагрузки(Корень, ID) Экспорт
    Контекст = СтруктураКонтекстаЗагрузки(ПрочитатьДокументПроекта(Корень, "LoadingRuns/" + ПроверенныйUUIDПроекта(ID) + "/run.json"));
    Если Контекст.descriptor <> Неопределено Тогда Контекст.descriptor = СтруктураКонтекстаЗагрузки(Контекст.descriptor); КонецЕсли;
    Возврат Контекст;
КонецФункции
Функция ПолучитьФоновуюЗагрузкуБСП(Контекст, Монитор = Неопределено) Экспорт
    Если Монитор = Неопределено Тогда Монитор = Новый Структура; КонецЕсли;
    Если Поле(Контекст, "monitorVersion") <> 2 Тогда
        Возврат Новый Структура("phase,message,startedAt,updatedAt,completed,total", "recoveryRequired",
            НСтр("ru='Запуск прежней версии. Сверьте задание БСП, артефакты и журнал перед повтором.'"), Контекст.startedAt, Контекст.startedAt, 0, 0);
    КонецЕсли;
    ПроверитьОбластьЗапускаБСП(Контекст);
    Итог = ПрочитатьИтогФоновойЗагрузки(Контекст);
    Если Итог <> Неопределено Тогда Возврат Итог; КонецЕсли;
    Идентификатор = ИдентификаторФоновогоЗапуска(Контекст, КаталогЗапускаЗагрузки(Контекст), "job.json");
    Опрос = ОпроситьОперациюБСП(Контекст, Идентификатор, Монитор);
    Если Опрос.state <> "running" Тогда
        Итог = ПрочитатьИтогФоновойЗагрузки(Контекст);
        Если Итог <> Неопределено Тогда Возврат Итог; КонецЕсли;
    КонецЕсли;
    Состояние = ФазаБезИтогаБСП(Опрос, Монитор);
    Прогресс = Опрос.progress;
    Сообщение = Поле(Прогресс, "message", НСтр("ru='Прогресс БСП пока недоступен.'"));
    Если Не Опрос.fresh И Прогресс <> Неопределено Тогда Сообщение = Сообщение + " " + НСтр("ru='Показан последний полученный прогресс.'"); КонецЕсли;
    Если Состояние = "recoveryRequired" Тогда
        Сообщение = НСтр("ru='Итог не подтверждён. Проверьте задание БСП, артефакты и журнал intent/prepared/done. Автоповтор запрещён.'");
    КонецЕсли;
    ЗапросОстановки = ОстановкаЗагрузкиЗапрошена(Контекст);
    Если ЗапросОстановки Тогда
        Сообщение = НСтр("ru='Запрошена остановка на безопасной границе. '") + Сообщение;
    КонецЕсли;
    Возврат Новый Структура("runId,phase,message,completed,total,startedAt,updatedAt,bspState,progressFresh,pollMs,progressPhase,stopRequested",
        Контекст.runId, Состояние, Сообщение + " " + Опрос.reason, Поле(Прогресс, "completed", 0), Поле(Прогресс, "total", 0),
        Контекст.startedAt, Поле(Прогресс, "updatedAt", ""), Опрос.state, Опрос.fresh, Опрос.pollMs, Поле(Прогресс, "phase", ""), ЗапросОстановки);
КонецФункции
Функция ДоступностьФоновойПодготовкиБСП() Экспорт
    Результат = Новый Структура("available,reason", Ложь, "");
    Если Метаданные.ОбщиеМодули.Найти("ДлительныеОперации") = Неопределено Тогда
        Результат.reason = НСтр("ru='В конфигурации отсутствует механизм длительных операций БСП. Доступна синхронная подготовка.'"); Возврат Результат;
    КонецЕсли;
    Попытка
        СтандартныеПодсистемы = Вычислить("СтандартныеПодсистемыСервер");
        Если СтандартныеПодсистемы.ВерсияБиблиотеки() <> "3.1.12.381" Тогда
            ОшибкаКонтракта("background.bsp.version", НСтр("ru='Для этой версии БСП контракт фоновых операций ещё не подтверждён.'"));
        КонецЕсли;
        Модуль = МодульФонаБСП();
        Если ПолучитьТекущийСеансИнформационнойБазы().ПолучитьФоновоеЗадание() <> Неопределено Тогда
            ОшибкаКонтракта("background.bsp.session", НСтр("ru='Проверка фонового запуска допустима из обычного сеанса.'"));
        КонецЕсли;
        ПроверитьКонтрактМетодовБСП(Модуль);
        Результат.available = Истина;
    Исключение Результат.reason = НСтр("ru='Фон через БСП недоступен. Выберите синхронный режим. '") + ОписаниеОшибки(); КонецПопытки;
    Возврат Результат;
КонецФункции
Процедура ПроверитьКонтрактМетодовБСП(Модуль)
    Настройки = Модуль.ПараметрыВыполненияВФоне(Неопределено);
    Описание = Модуль.НовоеОписаниеВнешнегоОтчетаОбработки();
    Если Не Настройки.Свойство("ЗапуститьВФоне") Или Не Настройки.Свойство("ЗапуститьНеВФоне")
        Или Не Настройки.Свойство("ОжидатьЗавершение") Или Не Настройки.Свойство("ВнешнийОтчетОбработка")
        Или Не Настройки.Свойство("КлючФоновогоЗадания") Или Не Описание.Свойство("Данные") Тогда
        ОшибкаКонтракта("background.bsp.api", НСтр("ru='БСП не предоставляет необходимые параметры передачи внешней обработки.'"));
    КонецЕсли;
    ПроверочныйID = Новый УникальныйИдентификатор;
    Модуль.ПрочитатьПрогресс(ПроверочныйID);
    Модуль.ОперацияВыполнена(ПроверочныйID);
    // В проверенном релизе сообщение вне сеанса длительной операции ничего не отправляет.
    Модуль.СообщитьПрогресс();
    // В 3.1.12.381 пустое имя отклоняется первой проверкой до любых действий запуска.
    ПроверенЗапуск = Ложь;
    Попытка Модуль.ВыполнитьВФоне("", Неопределено, Настройки);
    Исключение
        Текст = ОписаниеОшибки();
        ПроверенЗапуск = СтрНайти(Текст, "ИмяПроцедуры") > 0 И СтрНайти(Текст, "ДлительныеОперации.ВыполнитьВФоне") > 0;
    КонецПопытки;
    Если Не ПроверенЗапуск Тогда ОшибкаКонтракта("background.bsp.startApi", НСтр("ru='Не удалось подтвердить API запуска длительной операции без выполнения.'")); КонецЕсли;
КонецПроцедуры
Функция МодульФонаБСП()
    // Фиксированное имя. Нет статической зависимости EPF от общего модуля БСП.
    Возврат Вычислить("ДлительныеОперации");
КонецФункции
Процедура ПроверитьУсловияФоновогоЗапускаБСП()
    Доступность = ДоступностьФоновойПодготовкиБСП();
    Если Не Доступность.available Тогда ОшибкаКонтракта("background.bsp", Доступность.reason); КонецЕсли;
    ОбщегоНазначенияБСП = Вычислить("ОбщегоНазначения");
    СтандартныеПодсистемыБСП = Вычислить("СтандартныеПодсистемыСервер");
    Если ОбщегоНазначенияБСП.РежимОтладки() Или СтандартныеПодсистемыБСП.ОтключенаЛогикаНачалаРаботыСистемы() Тогда
        ОшибкаКонтракта("background.bsp.synchronous", НСтр("ru='Текущие параметры запуска БСП принудительно включают синхронное выполнение. Фоновая подготовка не запущена.'"));
    КонецЕсли;
#Если ВнешнееСоединение Тогда
    Если СтрНайти(НРег(СтрокаСоединенияИнформационнойБазы()), "file=") > 0 Тогда
        ОшибкаКонтракта("background.connection", НСтр("ru='Фоновая подготовка файловой базы не поддерживается из внешнего соединения.'"));
    КонецЕсли;
#КонецЕсли
КонецПроцедуры
Функция НачатьФоновуюПодготовкуБСП(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, РазмерПорции, РазмерЧасти, ДанныеEPF, ИдентификаторФормы, ПодготовленныйСостав = Неопределено) Экспорт
    ПроверитьУсловияФоновогоЗапускаБСП();
    Если ТипЗнч(ДанныеEPF) <> Тип("ДвоичныеДанные") Тогда ОшибкаКонтракта("background.epf", НСтр("ru='Не получены двоичные данные запущенной внешней обработки.'")); КонецЕсли;
    Вид = ?(ПодготовленныйСостав = Неопределено, "composition", "publication");
    Если Вид = "publication" И (ПодготовленныйСостав.core.phase <> "ready" Или Поле(ПодготовленныйСостав.core, "errorCount", 0) > 0) Тогда
        ОшибкаКонтракта("publication.ready", НСтр("ru='Фоновая публикация требует полностью готовый состав.'"));
    КонецЕсли;
    ПроверенныеРедакции = ?(Вид = "composition", Новый Соответствие, Неопределено);
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        ИдентификаторНабора = ПроверитьСохраненнуюРедакциюПодготовки(Корень, ИмяНабора, ПравилаJSON, ПроверенныеРедакции);
        ПроверитьРезервФоновойПодготовки(Корень, ИдентификаторНабора);
        Канал = СоздатьКаналФоновойПодготовки(Корень, Вид, ИмяНабора, ХешЗначенияЗагрузки(ПравилаJSON), ИдентификаторНабора);
        ЗаписатьРезервНабора(Канал);
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
    Параметры = Новый Структура("channel,rulesName,rulesJSON,packageName,batchSize,partLimit", Канал, ИмяНабора, ПравилаJSON, ИмяПакета, РазмерПорции, РазмерЧасти);
    Если ПроверенныеРедакции <> Неопределено Тогда
        Параметры.Вставить("checkedRevisions", Новый Структура("runId,token,files", Канал.runId, Канал.token, ПроверенныеРедакции));
    КонецЕсли;
    Попытка
        Если Вид = "publication" Тогда
            ПутьСостава = КаталогКаналаФоновойПодготовки(Канал) + "/prepared.bin";
            ЗначениеВФайл(ПутьСостава, ПодготовленныйСостав);
            ФайлСостава = Новый Файл(ПутьСостава);
            Если ФайлСостава.Размер() > ЛимитыФормата().totalBytes Тогда
                ОшибкаКонтракта("publication.state.limit", НСтр("ru='Дескриптор готового состава превышает разрешённый размер.'"));
            КонецЕсли;
            Параметры.Вставить("preparedHash", ХешФайла(ПутьСостава));
        КонецЕсли;
        ЗафиксироватьОснованиеФоновойПодготовки(Канал, Параметры);
    Исключение
        ОсвободитьРезервФоновойПодготовки(Канал);
        ВызватьИсключение;
    КонецПопытки;
    Заголовок = ?(Вид = "publication", НСтр("ru='UDE: формирование пакета'"), НСтр("ru='UDE: подготовка состава'"));
    Попытка
        Операция = ЗапуститьОперациюЧерезБСП(Канал, "ВыполнитьФоновуюПодготовкуСостава", Параметры, Заголовок, ДанныеEPF, ИдентификаторФормы);
        ЗаписатьДокументПроекта(Канал.root, ПутьКаналаФона(Канал, "operation.json"),
            СвязьФоновогоЗадания(Канал, Операция.ИдентификаторЗадания));
    Исключение
        ВызватьИсключение СтрШаблон(НСтр("ru='Исход запуска %1 нужно проверить через подключение и журнал БСП. %2'"), Канал.runId, ОписаниеОшибки());
    КонецПопытки;
    Возврат Новый Структура("channel,operation,imported,monitor", Канал, Операция, Ложь, Новый Структура);
КонецФункции
Процедура ЗафиксироватьОснованиеФоновойПодготовки(Канал, Параметры)
    ЗаписатьДокументПроекта(Канал.root, ПутьКаналаФона(Канал, "input.json"),
        Новый Структура("packageName,batchSize,partLimit,preparedHash", Параметры.packageName, Параметры.batchSize, Параметры.partLimit, Поле(Параметры, "preparedHash", "")));
КонецПроцедуры
Функция ПустоеЗаданиеФона()
    Возврат Новый Структура("core,staticDiagnostics", Новый Структура("phase,message,objects,parts,pending,pendingIndex,errorCount,startedAt", "initializing", "", 0, Новый Массив, Новый Массив, 0, 0, ТекущаяУниверсальнаяДата()), "[]");
КонецФункции
Процедура ПроверитьРезервФоновойПодготовки(Корень, ИдентификаторНабора)
    СтарыйРезерв = "Preparations/active.json";
    Если СуществуетФайлПодготовки(ПутьВПроекте(Корень, СегментыПутиПроекта(СтарыйРезерв))) Тогда
        Резерв = ПрочитатьДокументПроекта(Корень, СтарыйРезерв);
        ОшибкаКонтракта("background.legacy", СтрШаблон(НСтр("ru='В проекте остался резерв прежней версии для запуска %1. Подтвердите его завершение перед обновлением.'"), Поле(Резерв, "runId")));
    КонецЕсли;
    ОтносительныйПуть = ПутьРезерваНабора(ИдентификаторНабора, "active.json");
    Путь = ПутьВПроекте(Корень, СегментыПутиПроекта(ОтносительныйПуть));
    Если Не СуществуетФайлПодготовки(Путь) Тогда Возврат; КонецЕсли;
    Резерв = ПрочитатьДокументПроекта(Корень, ОтносительныйПуть);
    Канал = ПрочитатьКаналВыгрузки(Корень, Поле(Резерв, "runId"));
    Если Канал.rulesId <> ИдентификаторНабора Тогда
        ОшибкаКонтракта("background.owner", НСтр("ru='Резерв не соответствует набору правил.'"));
    КонецЕсли;
    ПроверитьРезервТекущегоЗапуска(Канал);
    Если СинхронныйКаналВыгрузки(Канал) Тогда
        Если Не СуществуетФайлПодготовки(КаталогКаналаФоновойПодготовки(Канал) + "/finished.json")
            И ВладелецФоновойПодготовкиДоступен(Канал) Тогда
            ОшибкаКонтракта("background.active", СтрШаблон(НСтр("ru='Набор %1 занят операцией %2, запуск %3.'"), Канал.rulesName, Канал.kind, Канал.runId));
        КонецЕсли;
        Попытка Исполнение = ОткрытьИсполнениеПодготовки(Канал);
        Исключение ОшибкаКонтракта("background.active", НСтр("ru='Исполнитель подготовки ещё выполняет серверную операцию.'")); КонецПопытки;
        Попытка
            ОтметитьЗавершениеКаналаПодготовки(Канал);
            УдалитьФайлы(Путь);
            Исполнение.Закрыть();
        Исключение Исполнение.Закрыть(); ВызватьИсключение; КонецПопытки;
        Возврат;
    КонецЕсли;
    Если Поле(Резерв, "monitorVersion") = 2 Тогда
        Итог = ПрочитатьИтогВыгрузкиБСП(Канал, Ложь);
        Если Итог <> Неопределено И Итог.phase <> "recoveryRequired" Тогда
            Исполнение = ОткрытьИсполнениеПодготовки(Канал);
            Попытка УдалитьФайлы(Путь); Исполнение.Закрыть();
            Исключение Исполнение.Закрыть(); ВызватьИсключение; КонецПопытки;
            Возврат;
        КонецЕсли;
    КонецЕсли;
    ОшибкаКонтракта("background.active", СтрШаблон(НСтр("ru='Набор %2 занят. Не подтверждён исход операции %3, запуск %1. Подключитесь по ID и проверьте задание БСП и результат.'"), Канал.runId, Канал.rulesName, Канал.kind));
КонецПроцедуры
Процедура ВыполнитьФоновуюПодготовкуСостава(Параметры, АдресРезультата) Экспорт
    ФоновоеЗадание = ПолучитьТекущийСеансИнформационнойБазы().ПолучитьФоновоеЗадание();
    Если ФоновоеЗадание = Неопределено Тогда
        ОшибкаКонтракта("background.required", НСтр("ru='БСП попыталась выполнить подготовку синхронно. Подготовка не начата.'"));
    КонецЕсли;
    Канал = Параметры.channel;
    ПроверитьОбластьЗапускаБСП(Канал);
    ПроверитьРезервТекущегоЗапуска(Канал);
    Если Канал.rulesName <> Параметры.rulesName
        Или Канал.rulesId <> Поле(ЗначениеИзJSON(Параметры.rulesJSON), "rulesId") Или Канал.rulesHash <> ХешЗначенияЗагрузки(Параметры.rulesJSON) Тогда
        ОшибкаКонтракта("background.rules", НСтр("ru='Правила не соответствуют контексту запуска подготовки.'"));
    КонецЕсли;
    Вход = ПрочитатьДокументПроекта(Канал.root, ПутьКаналаФона(Канал, "input.json"));
    Для Каждого Ключ Из СтрРазделить("packageName,batchSize,partLimit,preparedHash", ",") Цикл
        Если Поле(Вход, Ключ, "") <> Поле(Параметры, Ключ, "") Тогда
            ОшибкаКонтракта("background.input", НСтр("ru='Входные данные не соответствуют контексту запуска подготовки.'"));
        КонецЕсли;
    КонецЦикла;
    Связь = СвязьФоновогоЗадания(Канал, ФоновоеЗадание.УникальныйИдентификатор);
    ЗаписатьДокументПроекта(Канал.root, ПутьКаналаФона(Канал, "worker.json"), Связь);
    Канал.Вставить("workerJobId", Связь.jobId);
    Канал.Вставить("progressBudget", НовыйБюджетПрогрессаБСП());
    Задание = ПустоеЗаданиеФона();
    Исполнение = ОткрытьИсполнениеПодготовки(Канал);
    ОшибкаОперации = ""; НачатаПубликация = Ложь;
    Попытка
        СообщитьПрогрессФонаБСП(Канал, "initializing", НСтр("ru='Проверка схемы и инициализация.'"));
        Если ЗапрошенаОстановкаФона(Канал) Тогда
            Задание.core.phase = "stopped"; Задание.core.message = НСтр("ru='Остановка до начала обработки.'");
        ИначеЕсли Канал.kind = "publication" Тогда
            ПутьСостава = КаталогКаналаФоновойПодготовки(Канал) + "/prepared.bin";
            Если ХешФайла(ПутьСостава) <> Поле(Параметры, "preparedHash") Тогда
                ОшибкаКонтракта("publication.state", НСтр("ru='Сохранённый состав изменён. Публикация запрещена.'"));
            КонецЕсли;
            Задание = ЗначениеИзФайла(ПутьСостава);
            Задание.core.Вставить("publicationChannel", Канал);
            НачатаПубликация = Истина;
            Задание.Вставить("publicationResult", ОпубликоватьПакетПроекта(Задание, Канал.root, Параметры.rulesName, Параметры.rulesJSON, Параметры.packageName, Параметры.batchSize, Параметры.partLimit));
        Иначе
            ПроверитьРезервТекущегоЗапуска(Канал);
            СнимокРедакций = Поле(Параметры, "checkedRevisions");
            Если СнимокРедакций <> Неопределено И (СнимокРедакций.runId <> Канал.runId Или СнимокРедакций.token <> Канал.token) Тогда
                ОшибкаКонтракта("background.input", НСтр("ru='Проверенные редакции относятся к другому запуску подготовки.'"));
            КонецЕсли;
            Задание = ИнициализироватьПодготовкуПроекта(Канал.root, Параметры.rulesName, Параметры.rulesJSON, Параметры.packageName,
                Параметры.batchSize, Параметры.partLimit, КаталогКаналаФоновойПодготовки(Канал) + "/work", Канал, Поле(СнимокРедакций, "files"));
            Пока Задание.core.phase = "read" Цикл
                Если ЗапрошенаОстановкаФона(Канал) Тогда Задание = ПродолжитьПодготовкуПроекта(Задание, Истина); Прервать; КонецЕсли;
                СообщитьПрогрессФонаБСП(Канал, "read", НСтр("ru='Подготовка состава. Детализация доступна по итогам.'"), Поле(Задание.core, "objects", 0));
                Задание = ПродолжитьПодготовкуПроекта(Задание);
            КонецЦикла;
            Если ЗапрошенаОстановкаФона(Канал) И Задание.core.phase = "ready" Тогда
                Задание.core.phase = "stopped"; Задание.core.message = НСтр("ru='Подготовка остановлена. Публикация запрещена.'");
            КонецЕсли;
        КонецЕсли;
    Исключение
        ОшибкаОперации = Лев(ПодробноеПредставлениеОшибки(ИнформацияОбОшибке()), 32000);
        Остановлено = СтрНайти(ОшибкаОперации, "UDE_CONTRACT: publication.stopped:") > 0 Или СтрНайти(ОшибкаОперации, "UDE_CONTRACT: preparation.stopped:") > 0;
        Задание.core.phase = ?(Остановлено, "stopped", ?(НачатаПубликация, "recoveryRequired", "failed"));
        Задание.core.message = ОшибкаОперации;
        Попытка ЗарегистрироватьОшибкуПодготовки(Задание.core, ОшибкаОперации, Поле(Задание.core, "currentRule", ""), Поле(Задание.core, "currentPath", ""));
        Исключение Задание.core.Вставить("errorDetailsIncomplete", Истина); КонецПопытки;
    КонецПопытки;
    Попытка
        ЗафиксироватьОкончаниеОперацииПодготовки(Задание.core);
        Задание.core.Вставить("executionMode", "BSP");
        Задание.core.Вставить("bspProgress", ОтчетПрогрессаБСП(Канал));
        Задание.core.Удалить("publicationChannel");
        СохранитьИтогВыгрузкиБСП(Канал, Задание);
        Исполнение.Закрыть();
    Исключение
        Исполнение.Закрыть();
        Если ПустаяСтрока(ОшибкаОперации) Тогда ВызватьИсключение; КонецЕсли;
        ВызватьИсключение ОшибкаОперации + Символы.ПС + НСтр("ru='Отдельная ошибка сохранения итога: '") + ОписаниеОшибки();
    КонецПопытки;
    Если Задание.core.phase <> "recoveryRequired" Тогда
        Попытка ОсвободитьРезервФоновойПодготовки(Канал); Исключение КонецПопытки;
    КонецЕсли;
    Попытка ПоместитьВоВременноеХранилище(Связь, АдресРезультата); Исключение КонецПопытки;
КонецПроцедуры
Процедура СохранитьИтогВыгрузкиБСП(Канал, Задание)
    Путь = КаталогКаналаФоновойПодготовки(Канал) + "/result.bin";
    Временный = Путь + ".tmp-" + Строка(Новый УникальныйИдентификатор);
    ЗначениеВФайл(Временный, Задание);
    Файл = Новый Файл(Временный);
    Если Файл.Размер() > ЛимитыФормата().totalBytes Тогда ОшибкаКонтракта("background.result.limit", НСтр("ru='Итог подготовки превышает допустимый размер.'")); КонецЕсли;
    Итог = СвязьФоновогоЗадания(Канал, Канал.workerJobId);
    Итог.Вставить("token", Канал.token);
    Итог.Вставить("phase", Задание.core.phase);
    Итог.Вставить("sha256", ХешФайла(Временный));
    Итог.Вставить("updatedAt", XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z");
    Если ЕстьПоле(Задание, "publicationResult") Тогда
        Итог.Вставить("packageHash", ХешФайла(Задание.publicationResult.path));
    КонецЕсли;
    Если СуществуетФайлПодготовки(Путь) Тогда ОшибкаКонтракта("background.result.exists", НСтр("ru='Результат запуска уже опубликован.'")); КонецЕсли;
    ПереместитьФайл(Временный, Путь);
    ЗаписатьОднократныйИтогБСП(Канал.root, ПутьКаналаФона(Канал, "terminal.json"), Итог);
КонецПроцедуры
Функция ПрочитатьИтогВыгрузкиБСП(Канал, ЧитатьЗадание = Истина)
    Если Не СуществуетФайлПодготовки(КаталогКаналаФоновойПодготовки(Канал) + "/terminal.json") Тогда Возврат Неопределено; КонецЕсли;
    ПроверитьПринадлежностьКаналаФона(Канал);
    Идентификатор = ИдентификаторФоновогоЗапуска(Канал, ОтносительныйКаталогКаналаФона(Канал), "operation.json");
    Итог = СтруктураКонтекстаЗагрузки(ПрочитатьДокументПроекта(Канал.root, ПутьКаналаФона(Канал, "terminal.json")));
    ПроверитьСвязьФоновогоЗадания(Канал, Итог, Идентификатор);
    Путь = КаталогКаналаФоновойПодготовки(Канал) + "/result.bin"; Файл = Новый Файл(Путь);
    Если ПустаяСтрока(Идентификатор) Или Поле(Итог, "token") <> Канал.token Или Не Файл.Существует()
        Или Файл.Размер() > ЛимитыФормата().totalBytes Или ХешФайла(Путь) <> Поле(Итог, "sha256")
        Или СтрРазделить("ready,done,failed,stopped,recoveryRequired", ",").Найти(Поле(Итог, "phase")) = Неопределено Тогда
        ОшибкаКонтракта("background.result", НСтр("ru='Сохранённый итог подготовки недоступен или повреждён.'"));
    КонецЕсли;
    Если ЧитатьЗадание Тогда
        Задание = ЗначениеИзФайла(Путь);
        Если Поле(Поле(Задание, "core"), "phase") <> Итог.phase Тогда ОшибкаКонтракта("background.result", НСтр("ru='Фаза результата не соответствует паспорту.'")); КонецЕсли;
        Если ЕстьПоле(Задание, "publicationResult") Тогда
            Пакет = Задание.publicationResult.path;
            Если Не СуществуетФайлПодготовки(Пакет) Или ХешФайла(Пакет) <> Поле(Итог, "packageHash") Тогда
                ОшибкаКонтракта("background.package", НСтр("ru='Опубликованный пакет отсутствует или изменён после завершения.'"));
            КонецЕсли;
        КонецЕсли;
        Итог.Вставить("job", Задание);
    КонецЕсли;
    Возврат Итог;
КонецФункции
Функция ПолучитьСостояниеФоновойПодготовкиБСП(Дескриптор) Экспорт
    Канал = Дескриптор.channel;
    ПроверитьОбластьЗапускаБСП(Канал);
    Итог = ПрочитатьИтогВыгрузкиБСП(Канал);
    Если Итог <> Неопределено Тогда Возврат Новый Структура("runId,state,job", Канал.runId, "finished", Итог.job); КонецЕсли;
    Идентификатор = ИдентификаторФоновогоЗапуска(Канал, ОтносительныйКаталогКаналаФона(Канал), "operation.json");
    Опрос = ОпроситьОперациюБСП(Канал, Идентификатор, Дескриптор.monitor);
    Если Опрос.state <> "running" Тогда
        Итог = ПрочитатьИтогВыгрузкиБСП(Канал);
        Если Итог <> Неопределено Тогда Возврат Новый Структура("runId,state,job", Канал.runId, "finished", Итог.job); КонецЕсли;
    КонецЕсли;
    Возврат Новый Структура("runId,state,progress,fresh,reason,bspState,pollMs", Канал.runId, ФазаБезИтогаБСП(Опрос, Дескриптор.monitor),
        Опрос.progress, Опрос.fresh, Опрос.reason, Опрос.state, Опрос.pollMs);
КонецФункции
Процедура ОсвободитьФоновыйЗапускБСП(Дескриптор) Экспорт
    Операция = Поле(Дескриптор, "operation");
    Если Операция = Неопределено Тогда Возврат; КонецЕсли;
    Задание = ФоновыеЗадания.НайтиПоУникальномуИдентификатору(Операция.ИдентификаторЗадания);
    Если Задание <> Неопределено И Задание.Состояние = СостояниеФоновогоЗадания.Активно Тогда Возврат; КонецЕсли;
    Адрес = Поле(Операция, "АдресРезультата", "");
    Если Не ПустаяСтрока(Адрес) И ЭтоАдресВременногоХранилища(Адрес) Тогда УдалитьИзВременногоХранилища(Адрес); КонецЕсли;
КонецПроцедуры
Функция ОснованиеПаспортаСхемы(Документ)
    Основание = Новый Структура;
    Для Каждого Имя Из СтрРазделить("storageFormat,revision,createdAt,schema,directory,indexParts,objectsCount,diagnosticCount,recorderIndex", ",") Цикл
        Основание.Вставить(Имя, Поле(Документ, Имя));
    КонецЦикла;
    Возврат Основание;
КонецФункции
Процедура ПодготовитьПаспортЦелостностиСхемы(Документ)
    // Только после полной семантической проверки; заголовок ещё не опубликован.
    Файлы = Новый Соответствие;
    Для Каждого Пара Из Поле(Документ, "indexParts") Цикл
        Запись = Пара.Значение; Файлы.Вставить(Поле(Запись, "file"), Запись);
    КонецЦикла;
    Для Каждого Пара Из Поле(Документ, "compactIndex") Цикл
        Запись = Пара.Значение; Имя = Поле(Запись, "file");
        Если ЕстьПоле(Файлы, Имя) Тогда ОшибкаКонтракта("project.schema.files", НСтр("ru='Повтор пути компонента схемы.'")); КонецЕсли;
        Файлы.Вставить(Имя, Новый Структура("file,bytes,sha256", Имя, Поле(Запись, "bytes"), Поле(Запись, "sha256")));
    КонецЦикла;
    Документ.Вставить("storageFormat", "segmented-3");
    Доказательство = Новый Структура("version,basis,files", 1, ХешЗначенияЗагрузки(ОснованиеПаспортаСхемы(Документ)), Файлы);
    Документ.Вставить("integrity", Доказательство);
    ПроверитьИдентичностьРедакцииСхемы(Документ);
КонецПроцедуры
Процедура ПроверитьИдентичностьРедакцииСхемы(Документ)
    Начало = ТекущаяУниверсальнаяДатаВМиллисекундах();
    Если Поле(Документ, "storageFormat") <> "segmented-3" Тогда
        // У прежнего формата нет доказательства: сохранён полный безопасный путь.
        ПроверитьФрагментыСхемыПроекта(Документ); Возврат;
    КонецЕсли;
    Паспорт = Поле(Документ, "integrity");
    Если Поле(Паспорт, "version") <> 1 Или Поле(Паспорт, "basis") <> ХешЗначенияЗагрузки(ОснованиеПаспортаСхемы(Документ)) Тогда
        ОшибкаКонтракта("project.schema.proof", НСтр("ru='Паспорт проверенной редакции отсутствует или изменён. Сформируйте новую схему.'"));
    КонецЕсли;
    Файлы = Поле(Паспорт, "files");
    Если Не ЭтоОбъектJSON(Файлы) Или Файлы.Количество() <> Поле(Документ, "indexParts").Количество() + Поле(Документ, "objectsCount") Тогда ОшибкаКонтракта("project.schema.files", НСтр("ru='Неполный перечень файлов проверенной схемы.'")); КонецЕсли;
    Каталог = ПутьВПроекте(Поле(Документ, "root"), СегментыПутиПроекта(Поле(Документ, "directory")));
    Фактические = НайтиФайлы(Каталог, "*");
    Если Фактические.Количество() <> Файлы.Количество() Тогда ОшибкаКонтракта("project.schema.files", НСтр("ru='Есть пропавшие или неожиданные компоненты схемы.'")); КонецЕсли;
    Номер = 0;
    Для Каждого Файл Из Фактические Цикл
        Запись = Поле(Файлы, Файл.Имя);
        Если Запись = Неопределено Или Поле(Запись, "file") <> Файл.Имя Или Файл.ЭтоКаталог() Тогда ОшибкаКонтракта("project.schema.files", НСтр("ru='Неожиданный компонент проверенной схемы.'")); КонецЕсли;
        ПроверитьФайлФрагментаСхемы(Документ, Запись);
        Номер = Номер + 1; КонтрольПрогрессаМетаданных(Документ, Номер);
    КонецЦикла;
    УчестьТехническийЗамер("schemaIntegrity", Начало);
КонецПроцедуры
Функция ЦелевоеОписаниеНабора(Правила, Правило, Набор, Документ = Неопределено) Экспорт
    Роль = Поле(Набор, "role"); Имя = Поле(Правило, "targetType");
    Если Роль = "registerSet" Тогда
        Имя = Поле(Набор, "objectType", "");
        Если ПустаяСтрока(Имя) Тогда ОшибкаКонтракта("dataset.register.target", НСтр("ru='Выберите регистр приёмника для набора регистратора.'")); КонецЕсли;
    КонецЕсли;
    Если Документ = Неопределено Тогда
        Цель = Неопределено; Схема = Поле(Правила, "targetSchema");
        Если Схема = Неопределено Или Поле(Схема, "participantId") <> Поле(Правила, "targetParticipantId") Тогда ОшибкаКонтракта("dataset.schema", НСтр("ru='Не загружена схема выбранного приёмника.'")); КонецЕсли;
        Для Каждого Описание Из Поле(Схема, "objects") Цикл Если Поле(Описание, "name") = Имя Тогда Цель = Описание; Прервать; КонецЕсли; КонецЦикла;
        Если Цель = Неопределено Тогда ОшибкаКонтракта("dataset.target", СтрШаблон(НСтр("ru='Правило %1, набор %2: целевой объект %3 отсутствует в контракте схемы.'"), Поле(Правило, "ruleId"), Поле(Набор, "name"), Имя)); КонецЕсли;
    Иначе Цель = КонтрактОбъектаПроекта(Документ, Имя); КонецЕсли;
    Если Роль = "registerSet" Тогда
        Если СтрРазделить("AccumulationRegister,InformationRegister,AccountingRegister", ",").Найти(Поле(Цель, "kind")) = Неопределено
            Или Лев(Поле(Правило, "targetType"), 9) <> "Документ."
            Или Поле(Цель, "recorders", Новый Массив).Найти(Поле(Правило, "targetType")) = Неопределено Тогда
            ОшибкаКонтракта("dataset.register.recorder", СтрШаблон(НСтр("ru='Правило %1, набор %2: регистр %3 не поддерживается либо не допускает выбранный документ как регистратор.'"), Поле(Правило, "ruleId"), Поле(Набор, "name"), Имя));
        КонецЕсли;
    ИначеЕсли Роль = "tablePart" Тогда
        Для Каждого Часть Из Поле(Цель, "tableParts", Новый Массив) Цикл
            Если Поле(Часть, "name") = Поле(Набор, "name") Тогда Возврат Часть; КонецЕсли;
        КонецЦикла;
        ОшибкаКонтракта("dataset.tablepart.target", НСтр("ru='Целевая табличная часть отсутствует в схеме приёмника.'"));
    КонецЕсли;
    Возврат Цель;
КонецФункции
Функция ЦелевыеПоляНабораПроекта(ПравилаJSON, Идентификатор, ДокументJSON, ИмяНабора) Экспорт
    Правила = ПравилаРедактораИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Набор = НаборПравилаЗапроса(Правила, Идентификатор, ИмяНабора);
    Возврат Поле(ЦелевоеОписаниеНабора(Правила, Правило, Набор, СхемаРедактораИзJSON(ДокументJSON)), "fields", Новый Массив);
КонецФункции
Процедура ПроверитьКлючВладельцаНабора(Набор)
    Если Поле(Набор, "role") <> "registerSet" Тогда Возврат; КонецЕсли;
    Ключи = Поле(Набор, "ownerKeyColumns", Новый Массив);
    Если Ключи.Количество() <> 1 Тогда ОшибкаКонтракта("dataset.register.owner", НСтр("ru='Набор регистратора должен содержать единственную служебную колонку владельца UUID.'")); КонецЕсли;
    Если Ключи[0] <> "UUID" Тогда ОшибкаКонтракта("dataset.register.owner", НСтр("ru='Колонка владельца набора регистратора должна называться UUID.'")); КонецЕсли;
КонецПроцедуры