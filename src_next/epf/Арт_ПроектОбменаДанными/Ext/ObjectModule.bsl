Перем КэшСхемыКонтрактов;
Функция ВстроеннаяСхемаКонтрактов()
Если КэшСхемыКонтрактов = Неопределено Тогда
КэшСхемыКонтрактов = ЗначениеИзJSON("{""$schema"":""https://json-schema.org/draft/2020-12/schema"",""$id"":""urn:ude:contracts:v1"",""$defs"":{""typeName"":{""type"":""string"",""minLength"":1,""maxLength"":250,""pattern"":""^(String|Number|Boolean|Date|Undefined|Null|UUID|Binary|Type|TypeDescription|SystemEnum\\.ВидДвиженияНакопления|Справочник\\.[^.]+|Документ\\.[^.]+|ПланВидовХарактеристик\\.[^.]+|ПланСчетов\\.[^.]+|Перечисление\\.[^.]+)$""},""typeDescription"":{""type"":""object"",""properties"":{""types"":{""type"":""array"",""items"":{""$ref"":""#/$defs/typeName""}},""number"":{""type"":""object"",""properties"":{""digits"":{""type"":""integer"",""minimum"":0,""maximum"":38},""scale"":{""type"":""integer"",""minimum"":0,""maximum"":38},""sign"":{""type"":""string"",""enum"":[""any"",""nonnegative""]}},""required"":[""digits"",""scale"",""sign""],""additionalProperties"":false},""string"":{""type"":""object"",""properties"":{""length"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""lengthKind"":{""type"":""string"",""enum"":[""variable"",""fixed""]}},""required"":[""length"",""lengthKind""],""additionalProperties"":false},""date"":{""type"":""object"",""properties"":{""part"":{""type"":""string"",""enum"":[""dateTime"",""date"",""time""]}},""required"":[""part""],""additionalProperties"":false},""binary"":{""type"":""object"",""properties"":{""length"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""lengthKind"":{""type"":""string"",""enum"":[""variable"",""fixed""]}},""required"":[""length"",""lengthKind""],""additionalProperties"":false}},""required"":[""types"",""number"",""string"",""date"",""binary""],""additionalProperties"":false},""referenceIdentity"":{""oneOf"":[{""type"":""object"",""properties"":{""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""uuid"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""predefinedName"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""type"",""uuid""],""additionalProperties"":false},{""type"":""object"",""properties"":{""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""ruleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""typedKey"":{""type"":""array"",""items"":{""$ref"":""#/$defs/value""},""minItems"":1}},""required"":[""type"",""ruleId"",""typedKey""],""additionalProperties"":false}]},""value"":{""oneOf"":[{""type"":""object"",""properties"":{""kind"":{""const"":""Undefined""}},""required"":[""kind""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Null""}},""required"":[""kind""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""String""},""value"":{""type"":""string"",""maxLength"":1000000}},""required"":[""kind"",""value""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Boolean""},""value"":{""type"":""boolean""}},""required"":[""kind"",""value""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Number""},""value"":{""type"":""string"",""pattern"":""^-?(0|[1-9][0-9]*)(\\.[0-9]+)?$"",""maxLength"":1000000}},""required"":[""kind"",""value""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Date""},""value"":{""type"":""string"",""pattern"":""^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}$""}},""required"":[""kind"",""value""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""UUID""},""value"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""}},""required"":[""kind"",""value""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""SystemEnum""},""type"":{""const"":""SystemEnum.ВидДвиженияНакопления""},""name"":{""type"":""string"",""enum"":[""receipt"",""expense""]}},""required"":[""kind"",""type"",""name""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""EmptyRef""},""type"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""kind"",""type""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Ref""},""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""uuid"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""predefinedName"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""kind"",""type"",""uuid""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Ref""},""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""ruleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""typedKey"":{""type"":""array"",""items"":{""$ref"":""#/$defs/value""},""minItems"":1}},""required"":[""kind"",""type"",""ruleId"",""typedKey""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Enum""},""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""name"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""kind"",""type"",""name""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Type""},""name"":{""$ref"":""#/$defs/typeName""}},""required"":[""kind"",""name""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""TypeDescription""},""description"":{""$ref"":""#/$defs/typeDescription""}},""required"":[""kind"",""description""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""Binary""},""value"":{""type"":""string"",""pattern"":""^([A-Za-z0-9+/]{4})*([A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$"",""maxLength"":1400000}},""required"":[""kind"",""value""],""additionalProperties"":false}]},""profile"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""participantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""name"":{""type"":""string"",""minLength"":1,""maxLength"":150}},""required"":[""formatVersion"",""participantId"",""name""],""additionalProperties"":false},""fieldRule"":{""type"":""object"",""properties"":{""source"":{""type"":""string"",""minLength"":1,""maxLength"":250},""target"":{""type"":""string"",""minLength"":1,""maxLength"":250},""export"":{""type"":""boolean""},""search"":{""type"":""boolean""},""write"":{""type"":""boolean""},""emptyPolicy"":{""type"":""string"",""enum"":[""keep"",""clear""]},""codeNumberPolicy"":{""type"":""string"",""enum"":[""preserve"",""generate""]}},""required"":[""source"",""target"",""export"",""write""],""additionalProperties"":false},""binding"":{""oneOf"":[{""type"":""object"",""properties"":{""commonName"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""commonName""],""additionalProperties"":false},{""type"":""object"",""properties"":{""literal"":{""$ref"":""#/$defs/value""}},""required"":[""literal""],""additionalProperties"":false},{""type"":""object"",""properties"":{""literals"":{""type"":""array"",""items"":{""$ref"":""#/$defs/value""}}},""required"":[""literals""],""additionalProperties"":false}]},""filter"":{""type"":""object"",""properties"":{""field"":{""type"":""string"",""minLength"":1,""maxLength"":250},""operator"":{""type"":""string"",""enum"":[""equal"",""notEqual"",""in"",""greater"",""less"",""greaterOrEqual"",""lessOrEqual""]},""values"":{""type"":""array"",""items"":{""$ref"":""#/$defs/value""},""minItems"":1}},""required"":[""field"",""operator"",""values""],""additionalProperties"":false},""dataset"":{""type"":""object"",""properties"":{""role"":{""type"":""string"",""enum"":[""header"",""tablePart"",""registerSet"",""independentRegister"",""constant""]},""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""provider"":{""type"":""string"",""enum"":[""auto"",""query""]},""queryText"":{""type"":""string"",""maxLength"":1000000},""parameterBindings"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/binding""}},""resultIndex"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""columnMappings"":{""type"":""object"",""additionalProperties"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""identityColumns"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""ownerKeyColumns"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""orderColumn"":{""type"":""string"",""minLength"":1,""maxLength"":250},""completeness"":{""type"":""string"",""enum"":[""complete"",""absent"",""requiresConfirmation""]},""filters"":{""type"":""array"",""items"":{""$ref"":""#/$defs/filter""}},""objectType"":{""type"":""string"",""minLength"":1,""maxLength"":250},""confirmedComplete"":{""type"":""boolean""},""referenceMappings"":{""type"":""object"",""additionalProperties"":{""type"":""object"",""properties"":{""ruleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""columns"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250},""minItems"":1}},""required"":[""ruleId"",""columns""],""additionalProperties"":false}}},""required"":[""role"",""name"",""provider"",""completeness""],""additionalProperties"":false},""objectRule"":{""type"":""object"",""properties"":{""ruleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""sourceType"":{""type"":""string"",""minLength"":1,""maxLength"":250},""targetType"":{""type"":""string"",""minLength"":1,""maxLength"":250},""identity"":{""oneOf"":[{""type"":""object"",""properties"":{""kind"":{""const"":""constant""}},""required"":[""kind""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""sourceReference""}},""required"":[""kind""],""additionalProperties"":false},{""type"":""object"",""properties"":{""kind"":{""const"":""virtual""},""columns"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250},""minItems"":1}},""required"":[""kind"",""columns""],""additionalProperties"":false}]},""selection"":{""type"":""string"",""enum"":[""explicit"",""matchOnly"",""fullDependency"",""savedMapping""]},""writeMode"":{""type"":""string"",""enum"":[""createOrUpdate"",""createOnly"",""updateOnly"",""matchOnly"",""fillEmpty"",""skip""]},""uuidMatch"":{""type"":""boolean""},""preserveSourceUuid"":{""type"":""boolean""},""fields"":{""type"":""array"",""items"":{""$ref"":""#/$defs/fieldRule""}},""matchKeys"":{""type"":""array"",""items"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250},""minItems"":1}},""datasets"":{""type"":""array"",""items"":{""$ref"":""#/$defs/dataset""},""minItems"":1},""tablePartMode"":{""type"":""string"",""enum"":[""keep"",""replace""]},""allowPartialReplacement"":{""type"":""boolean""},""documentMode"":{""type"":""string"",""enum"":[""writeOnly"",""post"",""readyRecords""]},""allowExchangeLoading"":{""type"":""boolean""},""allowDeletionMarkChange"":{""type"":""boolean""},""allowAccountStructureChange"":{""type"":""boolean""},""codeNumberPolicy"":{""type"":""string"",""enum"":[""preserve"",""generate""]},""filters"":{""type"":""array"",""items"":{""$ref"":""#/$defs/filter""}}},""required"":[""ruleId"",""targetType"",""identity"",""selection"",""writeMode"",""uuidMatch"",""preserveSourceUuid"",""fields"",""matchKeys"",""datasets""],""additionalProperties"":false},""commonParameter"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""type"":{""$ref"":""#/$defs/typeDescription""},""mode"":{""type"":""string"",""enum"":[""fixed"",""prompt""]},""value"":{""$ref"":""#/$defs/value""},""values"":{""type"":""array"",""items"":{""$ref"":""#/$defs/value""}},""confidential"":{""type"":""boolean""}},""required"":[""name"",""type"",""mode""],""additionalProperties"":false},""rules"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""rulesId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""revision"":{""type"":""integer"",""minimum"":1,""maximum"":2147483647},""sourceParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""targetParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""commonParameters"":{""type"":""array"",""items"":{""$ref"":""#/$defs/commonParameter""}},""objects"":{""type"":""array"",""items"":{""$ref"":""#/$defs/objectRule""}},""metadataMappings"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""source"":{""type"":""string"",""minLength"":1,""maxLength"":250},""target"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""source"",""target""],""additionalProperties"":false}},""enumMappings"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""sourceType"":{""type"":""string"",""minLength"":1,""maxLength"":250},""sourceValue"":{""type"":""string"",""minLength"":1,""maxLength"":250},""targetType"":{""type"":""string"",""minLength"":1,""maxLength"":250},""targetValue"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""sourceType"",""sourceValue"",""targetType"",""targetValue""],""additionalProperties"":false}},""parameterSnapshot"":{""type"":""object"",""additionalProperties"":{""oneOf"":[{""$ref"":""#/$defs/value""},{""type"":""array"",""items"":{""$ref"":""#/$defs/value""}}]}},""targetSchema"":{""$ref"":""#/$defs/metadata""}},""required"":[""formatVersion"",""rulesId"",""revision"",""sourceParticipantId"",""targetParticipantId"",""commonParameters"",""objects""],""additionalProperties"":false},""mappingEntry"":{""type"":""object"",""properties"":{""source"":{""$ref"":""#/$defs/referenceIdentity""},""target"":{""type"":""object"",""properties"":{""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""uuid"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""}},""required"":[""type"",""uuid""],""additionalProperties"":false},""method"":{""type"":""string"",""enum"":[""manual"",""savedMapping"",""predefined"",""uuid"",""businessKey"",""created""]},""lastPackageId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""}},""required"":[""source"",""target"",""method"",""lastPackageId""],""additionalProperties"":false},""mappings"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""revision"":{""type"":""integer"",""minimum"":1,""maximum"":2147483647},""sourceParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""targetParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""entries"":{""type"":""array"",""items"":{""$ref"":""#/$defs/mappingEntry""}}},""required"":[""formatVersion"",""revision"",""sourceParticipantId"",""targetParticipantId"",""entries""],""additionalProperties"":false},""fieldDescription"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""type"":{""$ref"":""#/$defs/typeDescription""},""standard"":{""type"":""boolean""},""readOnly"":{""type"":""boolean""},""required"":{""type"":""boolean""}},""required"":[""name"",""type"",""standard"",""readOnly"",""required""],""additionalProperties"":false},""metadataObject"":{""type"":""object"",""properties"":{""kind"":{""type"":""string"",""enum"":[""Catalog"",""Document"",""Constant"",""Enum"",""CharacteristicPlan"",""AccountPlan"",""InformationRegister"",""AccumulationRegister"",""AccountingRegister""]},""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""fields"":{""type"":""array"",""items"":{""$ref"":""#/$defs/fieldDescription""}},""tableParts"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""fields"":{""type"":""array"",""items"":{""$ref"":""#/$defs/fieldDescription""}}},""required"":[""name"",""fields""],""additionalProperties"":false}},""ownerTypes"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""hierarchy"":{""type"":""string"",""enum"":[""none"",""items"",""groups""]},""predefined"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""enumValues"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""recorders"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""periodicity"":{""type"":""string"",""minLength"":1,""maxLength"":250},""keyFields"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""specialProperties"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}},""contractOrigin"":{""type"":""string"",""enum"":[""actualSource"",""importedTarget"",""manualTarget""]}},""required"":[""kind"",""name"",""fields"",""tableParts"",""ownerTypes"",""hierarchy"",""predefined"",""recorders"",""keyFields"",""specialProperties"",""contractOrigin""],""additionalProperties"":false},""metadata"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""participantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""configuration"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""maxLength"":1000000},""version"":{""type"":""string"",""maxLength"":1000000},""platform"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""name"",""version"",""platform""],""additionalProperties"":false},""objects"":{""type"":""array"",""items"":{""$ref"":""#/$defs/metadataObject""}}},""required"":[""formatVersion"",""participantId"",""configuration"",""objects""],""additionalProperties"":false},""references"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""entries"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""identity"":{""$ref"":""#/$defs/referenceIdentity""},""presentation"":{""type"":""string"",""maxLength"":1000000},""searchFields"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}},""predefinedName"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""identity"",""presentation"",""searchFields""],""additionalProperties"":false}}},""required"":[""formatVersion"",""entries""],""additionalProperties"":false},""tablePart"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""complete"":{""type"":""boolean""},""rows"":{""type"":""array"",""items"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}}}},""required"":[""name"",""complete"",""rows""],""additionalProperties"":false},""typedFields"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}},""subcontoPair"":{""type"":""object"",""properties"":{""kind"":{""$ref"":""#/$defs/value""},""value"":{""$ref"":""#/$defs/value""}},""required"":[""kind"",""value""],""additionalProperties"":false},""accountingAnalytics"":{""oneOf"":[{""type"":""object"",""properties"":{""mode"":{""const"":""correspondent""},""debit"":{""type"":""array"",""items"":{""$ref"":""#/$defs/subcontoPair""}},""credit"":{""type"":""array"",""items"":{""$ref"":""#/$defs/subcontoPair""}}},""required"":[""mode"",""debit"",""credit""],""additionalProperties"":false},{""type"":""object"",""properties"":{""mode"":{""const"":""single""},""single"":{""type"":""array"",""items"":{""$ref"":""#/$defs/subcontoPair""}}},""required"":[""mode"",""single""],""additionalProperties"":false}]},""registerRow"":{""type"":""object"",""properties"":{""fields"":{""$ref"":""#/$defs/typedFields""},""analytics"":{""$ref"":""#/$defs/accountingAnalytics""}},""required"":[""fields""],""additionalProperties"":false},""dataObject"":{""type"":""object"",""properties"":{""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""id"":{""$ref"":""#/$defs/referenceIdentity""},""ruleId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""fields"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}},""tableParts"":{""type"":""array"",""items"":{""$ref"":""#/$defs/tablePart""}},""specialProperties"":{""$ref"":""#/$defs/typedFields""},""subcontoKinds"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""kind"":{""$ref"":""#/$defs/value""},""properties"":{""$ref"":""#/$defs/typedFields""}},""required"":[""kind"",""properties""],""additionalProperties"":false}},""registerSetIds"":{""type"":""array"",""items"":{""type"":""string"",""minLength"":1,""maxLength"":250}}},""required"":[""type"",""id"",""ruleId"",""fields"",""tableParts"",""registerSetIds""],""additionalProperties"":false},""registerSet"":{""type"":""object"",""properties"":{""id"":{""type"":""string"",""minLength"":1,""maxLength"":250},""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""owner"":{""$ref"":""#/$defs/referenceIdentity""},""complete"":{""type"":""boolean""},""rows"":{""type"":""array"",""items"":{""$ref"":""#/$defs/registerRow""}}},""required"":[""id"",""type"",""owner"",""complete"",""rows""],""additionalProperties"":false},""data"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""objects"":{""type"":""array"",""items"":{""$ref"":""#/$defs/dataObject""}},""registerSets"":{""type"":""array"",""items"":{""$ref"":""#/$defs/registerSet""}},""independentRecords"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""key"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}},""fields"":{""type"":""object"",""additionalProperties"":{""$ref"":""#/$defs/value""}}},""required"":[""type"",""key"",""fields""],""additionalProperties"":false}},""constants"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""type"":{""type"":""string"",""minLength"":1,""maxLength"":250},""value"":{""$ref"":""#/$defs/value""}},""required"":[""type"",""value""],""additionalProperties"":false}}},""required"":[""formatVersion"",""objects"",""registerSets"",""independentRecords"",""constants""],""additionalProperties"":false},""manifest"":{""type"":""object"",""properties"":{""formatVersion"":{""const"":1},""packageId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""sourceParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""targetParticipantId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""createdAt"":{""type"":""string"",""pattern"":""^\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}(Z|[+-]\\d{2}:\\d{2})$""},""configuration"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""maxLength"":1000000},""version"":{""type"":""string"",""maxLength"":1000000},""platform"":{""type"":""string"",""minLength"":1,""maxLength"":250}},""required"":[""name"",""version"",""platform""],""additionalProperties"":false},""rulesId"":{""type"":""string"",""pattern"":""^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$""},""rulesRevision"":{""type"":""integer"",""minimum"":1,""maximum"":2147483647},""files"":{""type"":""array"",""items"":{""type"":""object"",""properties"":{""name"":{""type"":""string"",""minLength"":1,""maxLength"":250},""size"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""records"":{""type"":""integer"",""minimum"":0,""maximum"":2147483647},""sha256"":{""type"":""string"",""pattern"":""^[0-9a-f]{64}$""}},""required"":[""name"",""size"",""records"",""sha256""],""additionalProperties"":false},""minItems"":4}},""required"":[""formatVersion"",""packageId"",""sourceParticipantId"",""targetParticipantId"",""createdAt"",""configuration"",""rulesId"",""rulesRevision"",""files""],""additionalProperties"":false}}}");
КонецЕсли;
Возврат КэшСхемыКонтрактов;
КонецФункции
Функция ЗначениеОтбораИсточника(Узел)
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
        Если ЕстьПоле(Узел, "typedKey") Тогда
            ОшибкаКонтракта("export.filter", НСтр("ru='Виртуальная ссылка не является значением отбора автоматического запроса.'"));
        КонецЕсли;
        Ссылка = Менеджер.ПолучитьСсылку(Новый УникальныйИдентификатор(Поле(Узел, "uuid")));
        Если Ссылка.ПолучитьОбъект() = Неопределено Тогда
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

Функция ЗапросПорцииАвтовыгрузки(Правило, После, Размер, ТолькоСсылка = Неопределено, ПрименятьОтбор = Истина, ТолькоПоиск = Ложь)
    Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType"));
    Поля = ПоляПравилаАвтовыгрузки(Правило, ТолькоПоиск);
    ТекстПолей = Новый Массив; ТекстПолей.Добавить("Данные.Ссылка КАК Идентификатор");
    Для Индекс = 0 По Поля.Количество() - 1 Цикл
        Имя = Поля[Индекс].metadata.Имя;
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
        Условия.Добавить("Данные.Ссылка = &Ссылка"); Запрос.УстановитьПараметр("Ссылка", ТолькоСсылка);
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
                Значение = ЗначениеОтбораИсточника(Узел);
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

Функция ПоляСтрокиАвтовыгрузки(Выборка, Поля)
    Результат = Новый Соответствие;
    Для Индекс = 0 По Поля.Количество() - 1 Цикл
        Имя = Поля[Индекс].metadata.Имя;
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

Функция НачатьАвтовыгрузку(JSONПравил, Источник, Приемник, ПутьПакета, РазмерПорции = 200, РазмерЧасти = 2097152, ПутьКарты = "", ВведенныеПараметры = Неопределено) Экспорт
    Правила = ЗначениеИзJSON(JSONПравил); ПроверитьКонтракт("rules", Правила); ПроверитьНаправление(Правила, Источник, Приемник);
    Если РазмерПорции < 1 Или РазмерПорции > 1000 Или РазмерПорции <> Цел(РазмерПорции) Или РазмерЧасти < 1024 Или РазмерЧасти > ЛимитыФормата().partBytes Тогда
        ОшибкаКонтракта("export.limits", НСтр("ru='Неверный размер порции или части.'"));
    КонецЕсли;
    Если ПустаяСтрока(ПутьПакета) Тогда ОшибкаКонтракта("export.path", НСтр("ru='Укажите новый файл пакета.'")); КонецЕсли;
    Выходной = Новый Файл(ПутьПакета);
    Если Выходной.Существует() Тогда ОшибкаКонтракта("export.path", НСтр("ru='Существующий файл не заменяется.'")); КонецЕсли;
    Если ЕстьПровайдерыЗапросов(Правила) Тогда Возврат НачатьВыгрузкуЗапросами(Правила, Источник, Приемник, ПутьПакета, РазмерПорции, РазмерЧасти, ПутьКарты, ВведенныеПараметры); КонецЕсли;
    Индекс = Новый Соответствие; Корни = Новый Массив;
    Схема = Новый Структура("formatVersion,participantId,configuration,objects", 1, Источник, СведенияОКонфигурацииВыгрузки(), Новый Массив);
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        ТипИсточника = Поле(Правило, "sourceType", "");
        Если ЭтоИмяКонстанты(ТипИсточника) Тогда
            ПроверитьПравилоКонстанты(Правило); ОписаниеКонстантыОбмена(ТипИсточника);
            Если ЕстьПоле(Индекс, ТипИсточника) Тогда ОшибкаКонтракта("export.rules", НСтр("ru='Повторное правило константы.'")); КонецЕсли;
            Индекс.Вставить(ТипИсточника, Правило); Схема.objects.Добавить(СхемаКонстантыОбмена(ТипИсточника));
            Если Поле(Правило, "selection") = "explicit" И Поле(Поле(Правило, "fields")[0], "export") Тогда Корни.Добавить(ТипИсточника); КонецЕсли;
            Продолжить;
        КонецЕсли;
        Если ПустаяСтрока(ТипИсточника) Или Поле(Поле(Правило, "identity"), "kind") <> "sourceReference" Тогда
            ОшибкаКонтракта("export.identity", НСтр("ru='Автоматическая выгрузка использует реальные ссылочные объекты; виртуальные — этап 5.'"));
        КонецЕсли;
        Если ЕстьПоле(Индекс, ТипИсточника) Тогда ОшибкаКонтракта("export.rules", НСтр("ru='Для исходного типа должно быть одно автоматическое правило.'")); КонецЕсли;
        Наборы = Поле(Правило, "datasets");
        Если Наборы.Количество() <> 1 Или Поле(Наборы[0], "role") <> "header" Или Поле(Наборы[0], "provider") <> "auto" Тогда
            ОшибкаКонтракта("export.provider", НСтр("ru='На этапе 2 поддержана автоматическая шапка. Запросы/другие наборы относятся к следующим этапам.'"));
        КонецЕсли;
        Описание = ОписаниеСсылочногоТипаВыгрузки(ТипИсточника);
        Поля = ПоляПравилаАвтовыгрузки(Правило);
        ДополнитьСхемуАвтовыгрузки(Схема, Описание, Поля);
        Индекс.Вставить(ТипИсточника, Правило);
        Если Поле(Правило, "selection") = "explicit" Тогда
            НайтиСправочникВыгрузки(ТипИсточника); Корни.Добавить(ТипИсточника);
        ИначеЕсли Поле(Правило, "selection") = "fullDependency" Тогда
            НайтиСправочникВыгрузки(ТипИсточника);
        КонецЕсли;
        // Проверяем отбор до начала чтения данных, в том числе у правил зависимостей.
        ЗапросПорцииАвтовыгрузки(Правило, Неопределено, 1);
    КонецЦикла;
    Если Корни.Количество() = 0 Тогда ОшибкаКонтракта("export.roots", НСтр("ru='Выберите хотя бы один явный справочник для переноса.'")); КонецЕсли;
    Если Не РавныЗначенияКонтракта(Правила, ЗначениеИзJSON(JSONПравил)) Тогда
        Правила.Вставить("revision", Поле(Правила, "revision") + 1);
    КонецЕсли;
    ПроверитьКонтракт("rules", Правила);
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Если ЭтоИмяКонстанты(Поле(Правило, "sourceType", "")) Тогда Продолжить; КонецЕсли;
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Если Поле(ПолеПравила, "write") И СлужебноеПолеСправочника(Поле(ПолеПравила, "source")) Тогда
                ОшибкаКонтракта("export.write", НСтр("ru='Служебные поля не являются обычными записываемыми полями.'"));
            КонецЕсли;
            Если Поле(ПолеПравила, "write") Тогда
                ИнфоПоля = ПолеАвтовыгрузки(ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType")), Поле(ПолеПравила, "source"));
                Если ОписаниеПоляВыгрузки(ИнфоПоля.metadata, ИнфоПоля.standard).readOnly Тогда
                    ОшибкаКонтракта("export.write", НСтр("ru='Поле разделения данных нельзя включить в обычную запись.'"));
                КонецЕсли;
            КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Карта = Новый Соответствие;
    Если Не ПустаяСтрока(ПутьКарты) Тогда
        Соответствия = ПрочитатьФайлКонтракта("mappings", ПутьКарты); ПроверитьНаправление(Соответствия, Источник, Приемник);
        Для Каждого Запись Из Поле(Соответствия, "entries") Цикл Карта.Вставить(КлючСсылкиСопоставления(Поле(Запись, "source")), Истина); КонецЦикла;
    КонецЕсли;
    Каталог = КаталогВременныхФайлов() + "ude-export-" + Строка(Новый УникальныйИдентификатор);
    СоздатьКаталог(Каталог + "/contents/Data");
    Возврат Новый Структура("phase,rules,index,roots,rootIndex,after,batchSize,partLimit,directory,output,schema,refs,pending,pendingIndex,visited,parts,buffer,bufferBytes,bufferRecords,objects,mappings,message,constantBuffer,constantNames",
        "read", Правила, Индекс, Корни, 0, Неопределено, РазмерПорции, РазмерЧасти, Каталог, ПутьПакета, Схема,
        Новый Соответствие, Новый Массив, 0, Новый Соответствие, Новый Массив, Новый Массив, 0, 0, 0, Карта, НСтр("ru='Подготовка состава'"), Новый Массив, Новый Массив );
КонецФункции

Функция ЕстьПровайдерыЗапросов(Правила)
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Для Каждого Набор Из Поле(Правило, "datasets") Цикл Если Поле(Набор, "provider") = "query" Тогда Возврат Истина; КонецЕсли; КонецЦикла;
    КонецЦикла;
    Возврат Ложь;
КонецФункции

Функция МассивИзОдногоЗначения(Значение)
    Результат = Новый Массив; Результат.Добавить(Значение); Возврат Результат;
КонецФункции

Функция НачатьВыгрузкуЗапросами(Правила, Источник, Приемник, Путь, РазмерПорции, РазмерЧасти, ПутьКарты, Ввод)
    ИсходныеПравилаJSON = JSONИзЗначения(Правила);
    Общие = ПодготовитьПараметрыЗапросов(Правила, Ввод); Индекс = Новый Соответствие; Корни = Новый Массив; Расписание = Новый Массив; Дочерние = Новый Массив;
    Схема = Новый Структура("formatVersion,participantId,configuration,objects", 1, Источник, СведенияОКонфигурацииВыгрузки(), Новый Массив);
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Имя = Поле(Правило, "sourceType", "");
        Если ПустаяСтрока(Имя) Или ЕстьПоле(Индекс, Имя) Тогда ОшибкаКонтракта("query.rules", НСтр("ru='Нужно уникальное устойчивое исходное имя каждого правила.'")); КонецЕсли;
        Индекс.Вставить(Имя, Правило); Виртуальный = Поле(Поле(Правило, "identity"), "kind") = "virtual";
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Если Поле(ПолеПравила, "write") И СлужебноеПолеСправочника(Поле(ПолеПравила, "target")) Тогда ОшибкаКонтракта("query.readonly", НСтр("ru='Служебное поле нельзя включить в обычную запись.'")); КонецЕсли;
        КонецЦикла;
        Если Виртуальный Тогда
            Если Поле(Правило, "uuidMatch") Или Поле(Правило, "preserveSourceUuid") Тогда ОшибкаКонтракта("query.uuid", НСтр("ru='У виртуального объекта нет исходного UUID.'")); КонецЕсли;
            Схема.objects.Добавить(СхемаВиртуальногоПравила(Правило, Правила));
        Иначе Схема.objects.Добавить(ОписаниеОбъектаСхемыЦели(Имя)); КонецЕсли;
        Для Каждого Набор Из Поле(Правило, "datasets") Цикл
            Если Поле(Набор, "completeness") = "absent" Тогда Продолжить; КонецЕсли;
            Если СтрРазделить("matchOnly,savedMapping", ",").Найти(Поле(Правило, "selection")) <> Неопределено И Поле(Набор, "role") <> "header" Тогда Продолжить; КонецЕсли;
            Если Поле(Набор, "role") = "constant" И Не Поле(Поле(Правило, "fields")[0], "export") Тогда Продолжить; КонецЕсли;
            ПроверитьПривязкиКолонокПровайдера(Набор);
            Если Поле(Набор, "role") = "registerSet" Тогда
                ТипРегистра = Поле(Набор, "objectType", Поле(Набор, "name")); БылоОписание = Ложь;
                Для Каждого Описание Из Схема.objects Цикл Если Поле(Описание, "name") = ТипРегистра Тогда БылоОписание = Истина; КонецЕсли; КонецЦикла;
                Если Не БылоОписание Тогда Схема.objects.Добавить(ОписаниеОбъектаСхемыЦели(ТипРегистра)); КонецЕсли;
            КонецЕсли;
            Если Поле(Набор, "provider") = "query" Тогда
                Если Поле(Набор, "role") = "header" И Поле(Поле(Правило, "identity"), "kind") = "sourceReference" Тогда ДополнитьСтандартныеПравилаПровайдера(Правило); КонецЕсли;
                СвязатьПараметрыЗапроса(Набор, Общие); // Все параметры проверяются до выполнения первого запроса.
                Задача = Новый Структура("rule,dataset", Правило, Набор);
                Если СтрРазделить("header,constant,independentRegister", ",").Найти(Поле(Набор, "role")) <> Неопределено Тогда Расписание.Добавить(Задача); Иначе Дочерние.Добавить(Задача); КонецЕсли;
            ИначеЕсли Поле(Набор, "role") = "header" И Поле(Правило, "selection") = "explicit" Тогда
                Если Виртуальный Тогда ОшибкаКонтракта("query.provider", НСтр("ru='Виртуальная шапка требует пользовательского запроса.'")); КонецЕсли;
                ПоляПравилаАвтовыгрузки(Правило); Корни.Добавить(Имя);
            ИначеЕсли Поле(Набор, "role") = "constant" Тогда Корни.Добавить(Имя);
            ИначеЕсли Поле(Набор, "role") <> "header" Тогда ОшибкаКонтракта("query.provider", НСтр("ru='Автоматический адаптер этого дочернего набора подключается на этапе табличных частей или регистров. Для пользовательского набора выберите query.'")); КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Для Каждого Задача Из Дочерние Цикл Расписание.Добавить(Задача); КонецЦикла;
    ПодготовитьРедакциюПравил(Правила, ИсходныеПравилаJSON);
    Карта = Новый Соответствие;
    Если Не ПустаяСтрока(ПутьКарты) Тогда
        ДанныеКарты = ПрочитатьФайлКонтракта("mappings", ПутьКарты); ПроверитьНаправление(ДанныеКарты, Источник, Приемник);
        Для Каждого Запись Из Поле(ДанныеКарты, "entries") Цикл Карта.Вставить(КлючСсылкиСопоставления(Поле(Запись, "source")), Истина); КонецЦикла;
    КонецЕсли;
    Каталог = КаталогВременныхФайлов() + "ude-query-" + Строка(Новый УникальныйИдентификатор); СоздатьКаталог(Каталог + "/contents/Data"); СоздатьКаталог(Каталог + "/rows");
    Задание = Новый Структура("phase,rules,index,roots,rootIndex,after,batchSize,partLimit,directory,output,schema,refs,pending,pendingIndex,visited,parts,buffer,bufferBytes,bufferRecords,objects,mappings,message,constantBuffer,constantNames",
        "read", Правила, Индекс, Корни, 0, Неопределено, РазмерПорции, РазмерЧасти, Каталог, Путь, Схема, Новый Соответствие, Новый Массив, 0, Новый Соответствие, Новый Массив, Новый Массив, 0, 0, 0, Карта, НСтр("ru='Подготовка пользовательских наборов'"), Новый Массив, Новый Массив);
    Задание.Вставить("querySchedule", Расписание); Задание.Вставить("queryIndex", 0); Задание.Вставить("queryStage", "datasets");
    Задание.Вставить("queryHeaders", Новый Соответствие); Задание.Вставить("queryOrder", Новый Массив); Задание.Вставить("queryPublishIndex", 0);
    Задание.Вставить("queryChildren", Новый Соответствие); Задание.Вставить("virtualReferences", Новый Соответствие); Задание.Вставить("queryParameters", Общие);
    Задание.Вставить("queryDeferred", Новый Соответствие);
    Задание.Вставить("registerBuffer", Новый Массив); Задание.Вставить("independentBuffer", Новый Массив); Задание.Вставить("querySeen", Новый Соответствие);
    Задание.Вставить("querySpoolBytes", 0);
    Задание.Вставить("queryMetrics", Новый Массив);
    Возврат Задание;
КонецФункции

Процедура ДополнитьСтандартныеПравилаПровайдера(Правило)
    Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType"));
    Для Каждого Стандартное Из Описание.СтандартныеРеквизиты Цикл
        Имя = Стандартное.Имя; Если Не ПрименимоСтандартноеПолеВыгрузки(Описание, Имя) Тогда Продолжить; КонецЕсли;
        Найдено = Ложь;
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл Если Поле(ПолеПравила, "source") = Имя Тогда ПолеПравила.Вставить("export", Истина); Найдено = Истина; КонецЕсли; КонецЦикла;
        Если Не Найдено Тогда Поле(Правило, "fields").Добавить(Новый Структура("source,target,export,search,write", Имя, Имя, Истина, Ложь, Ложь)); КонецЕсли;
    КонецЦикла;
КонецПроцедуры

Функция КлючСтрокиПровайдера(Выборка, Колонки)
    Ключ = Новый Массив;
    Для Каждого Имя Из Колонки Цикл
        Значение = Выборка[Имя];
        Если Значение = Неопределено Или Значение = Null Тогда ОшибкаКонтракта("query.identity", НСтр("ru='Ключ не может содержать NULL или Неопределено.'")); КонецЕсли;
        Ключ.Добавить(НормализоватьЗначение(Значение));
    КонецЦикла;
    Если Ключ.Количество() = 0 Тогда ОшибкаКонтракта("query.identity", НСтр("ru='Укажите устойчивые колонки идентичности.'")); КонецЕсли;
    Возврат Ключ;
КонецФункции

Функция ИдентичностьСтрокиПровайдера(Выборка, Правило, Колонки)
    Если Поле(Поле(Правило, "identity"), "kind") = "virtual" Тогда
        Возврат Новый Структура("type,ruleId,typedKey", Поле(Правило, "sourceType"), Поле(Правило, "ruleId"), КлючСтрокиПровайдера(Выборка, Колонки));
    КонецЕсли;
    Если Колонки.Количество() <> 1 Тогда ОшибкаКонтракта("query.identity", НСтр("ru='Идентичность реального объекта задаётся одной колонкой со ссылкой источника.'")); КонецЕсли;
    Значение = Выборка[Колонки[0]]; Узел = НормализоватьЗначение(Значение);
    Если Поле(Узел, "kind") <> "Ref" Или Поле(Узел, "type") <> Поле(Правило, "sourceType") Тогда ОшибкаКонтракта("query.identity", НСтр("ru='Колонка идентичности не содержит непустую ссылку исходного типа.'")); КонецЕсли;
    ЗначениеПараметраИсточника(Узел);
    Возврат Новый Структура("type,uuid", Поле(Узел, "type"), Поле(Узел, "uuid"));
КонецФункции

Функция ПоляСтрокиПровайдера(Выборка, РезультатПровайдера, Набор, Правило, Задание, Шапка = Ложь)
    Карта = Поле(Набор, "columnMappings", Новый Соответствие); Ссылки = Поле(Набор, "referenceMappings", Новый Соответствие); Поля = Новый Соответствие;
    Обнаруживать = Поле(Правило, "selection") <> "fullDependency";
    Если Шапка Тогда
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Если Не Поле(ПолеПравила, "export") Тогда Продолжить; КонецЕсли;
            Имя = Поле(ПолеПравила, "source"); КолонкаИсточника = Имя;
            Для Каждого Пара Из Карта Цикл Если Пара.Значение = Имя Тогда КолонкаИсточника = Пара.Ключ; КонецЕсли; КонецЦикла;
            Если ЕстьПоле(Ссылки, Имя) Тогда
                Привязка = Поле(Ссылки, Имя); ПравилоСсылки = Неопределено;
                Для Каждого Кандидат Из Поле(Задание.rules, "objects") Цикл Если Поле(Кандидат, "ruleId") = Поле(Привязка, "ruleId") Тогда ПравилоСсылки = Кандидат; КонецЕсли; КонецЦикла;
                Если ПравилоСсылки = Неопределено Или Поле(Поле(ПравилоСсылки, "identity"), "kind") <> "virtual" Тогда ОшибкаКонтракта("query.reference", НСтр("ru='Привязка виртуальной ссылки должна указывать на виртуальное правило.'")); КонецЕсли;
                Узел = ИдентичностьСтрокиПровайдера(Выборка, ПравилоСсылки, Поле(Привязка, "columns")); Узел.Вставить("kind", "Ref");
                Если Обнаруживать Тогда Задание.virtualReferences.Вставить(КлючСсылкиСопоставления(Узел), Узел); КонецЕсли;
            Иначе
                Если РезультатПровайдера.Колонки.Найти(КолонкаИсточника) = Неопределено Тогда
                    Если Поле(Поле(Правило, "identity"), "kind") = "sourceReference" Тогда
                        Если НайтиСтандартноеПолеВыгрузки(ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType")), Имя) <> Неопределено Тогда Продолжить; КонецЕсли;
                    КонецЕсли;
                    ОшибкаКонтракта("query.column." + КолонкаИсточника, НСтр("ru='В результате нет колонки передаваемого поля.'"));
                КонецЕсли;
                Значение = Выборка[КолонкаИсточника]; Узел = НормализоватьЗначение(Значение); Если Обнаруживать Тогда ПоставитьЗависимостьАвтовыгрузки(Задание, Значение, Узел); КонецЕсли;
            КонецЕсли;
            Поля.Вставить(Имя, Узел);
            ПроверитьЗначениеКонтрактаПровайдера(Узел, КонтрактПоляПровайдера(Задание, Правило, Набор, Имя, Истина), Задание.rules);
        КонецЦикла;
    Иначе
        Для Каждого Пара Из Карта Цикл
            Если РезультатПровайдера.Колонки.Найти(Пара.Ключ) = Неопределено Тогда ОшибкаКонтракта("query.column." + Пара.Ключ, НСтр("ru='Колонка привязки отсутствует в результате.'")); КонецЕсли;
            Значение = Выборка[Пара.Ключ]; Узел = НормализоватьЗначение(Значение); Если Обнаруживать Тогда ПоставитьЗависимостьАвтовыгрузки(Задание, Значение, Узел); КонецЕсли; Поля.Вставить(Пара.Значение, Узел);
            ПроверитьЗначениеКонтрактаПровайдера(Узел, КонтрактПоляПровайдера(Задание, Правило, Набор, Пара.Значение, Ложь), Задание.rules);
        КонецЦикла;
    КонецЕсли;
    Возврат Поля;
КонецФункции

Функция ПрочитатьШапкиПровайдера(Задание, Правило, Набор, РезультатПровайдера)
    Колонки = Поле(Набор, "identityColumns", Новый Массив);
    Если Поле(Поле(Правило, "identity"), "kind") = "virtual" И Не ТочноРавныПереносимыеЗначения(Колонки, Поле(Поле(Правило, "identity"), "columns")) Тогда ОшибкаКонтракта("query.identity", НСтр("ru='Колонки виртуальной идентичности должны совпадать с контрактом правила.'")); КонецЕсли;
    Выборка = РезультатПровайдера.Выбрать(); Количество = 0;
    Пока Выборка.Следующий() Цикл
        Количество = Количество + 1;
        Идентичность = ИдентичностьСтрокиПровайдера(Выборка, Правило, Колонки); Ключ = КлючСсылкиСопоставления(Идентичность);
        ДобавитьУникальныйКлюч(Задание.querySeen, Ключ, "query.header.duplicate"); Поля = ПоляСтрокиПровайдера(Выборка, РезультатПровайдера, Набор, Правило, Задание, Истина);
        Если ЕстьПоле(Идентичность, "uuid") Тогда ДополнитьСтандартныеПоляПровайдера(Задание, Правило, Идентичность, Поля); КонецЕсли;
        Если Поле(Правило, "selection") = "savedMapping" И Не ЕстьПоле(Задание.mappings, Ключ) Тогда Продолжить; КонецЕсли;
        Если Поле(Правило, "selection") = "matchOnly" Или Поле(Правило, "selection") = "savedMapping" Тогда
            ЗаписьПоиска = Новый Структура("identity,presentation,searchFields", Идентичность, "", Поля);
            ИмяОпределения = Поле(Поле(Поля, "ИмяПредопределенныхДанных"), "value", "");
            Если Не ПустаяСтрока(ИмяОпределения) Тогда ЗаписьПоиска.Вставить("predefinedName", ИмяОпределения); КонецЕсли;
            Задание.refs.Вставить(Ключ, ЗаписьПоиска); Продолжить;
        КонецЕсли;
        Объект = Новый Структура("type,id,ruleId,fields,tableParts,registerSetIds", Поле(Правило, "sourceType"), Идентичность, Поле(Правило, "ruleId"), Поля, Новый Массив, Новый Массив);
        ФайлОбъекта = Задание.directory + "/rows/header-" + ХешЗначенияЗагрузки(Идентичность) + ".json"; ЗаписатьСтрокуПровайдераВХранилище(Задание, ФайлОбъекта, Объект);
        Задание.queryHeaders.Вставить(Ключ, Новый Структура("path,rule,identity", ФайлОбъекта, Правило, Идентичность));
        Если Поле(Правило, "selection") = "fullDependency" Тогда Задание.queryDeferred.Вставить(Ключ, Истина);
        Иначе Задание.queryOrder.Добавить(Ключ); Задание.visited.Вставить(Ключ, Идентичность); КонецЕсли;
    КонецЦикла;
    Возврат Количество;
КонецФункции

Процедура ДополнитьСтандартныеПоляПровайдера(Задание, Правило, Идентичность, Поля)
    Ссылка = МенеджерСсылочногоТипа(Поле(Идентичность, "type")).ПолучитьСсылку(Новый УникальныйИдентификатор(Поле(Идентичность, "uuid")));
    Объект = Ссылка.ПолучитьОбъект(); Если Объект = Неопределено Тогда ОшибкаКонтракта("query.changed", НСтр("ru='Исходный объект исчез при чтении стандартных полей.'")); КонецЕсли;
    Для Каждого ПолеМетаданных Из Объект.Метаданные().СтандартныеРеквизиты Цикл
        Имя = ПолеМетаданных.Имя; Если Не ПрименимоСтандартноеПолеВыгрузки(Объект.Метаданные(), Имя) Тогда Продолжить; КонецЕсли;
        Если Не ЕстьПоле(Поля, Имя) Тогда
            Значение = Объект[Имя]; Узел = НормализоватьЗначение(Значение); Поля.Вставить(Имя, Узел); Если Поле(Правило, "selection") <> "fullDependency" Тогда ПоставитьЗависимостьАвтовыгрузки(Задание, Значение, Узел); КонецЕсли;
        КонецЕсли;
        Найдено = Ложь;
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл Если Поле(ПолеПравила, "source") = Имя Тогда ПолеПравила.Вставить("export", Истина); Найдено = Истина; КонецЕсли; КонецЦикла;
        Если Не Найдено Тогда Поле(Правило, "fields").Добавить(Новый Структура("source,target,export,search,write", Имя, Имя, Истина, Ложь, Ложь)); КонецЕсли;
    КонецЦикла;
КонецПроцедуры

Функция ПродолжитьНаборыЗапросов(Задание)
    Если Задание.queryStage = "datasets" И Задание.queryIndex < Задание.querySchedule.Количество() Тогда
        Задача = Задание.querySchedule[Задание.queryIndex]; Задание.queryIndex = Задание.queryIndex + 1;
        РезультатПровайдера = ПолучитьРезультатПровайдера(Задача.dataset, Задание.queryParameters); Роль = Поле(Задача.dataset, "role");
        ПроверитьКолонкиРезультатаПровайдера(РезультатПровайдера, Задача.dataset, Задача.rule);
        Если Роль = "header" Тогда Прочитано = ПрочитатьШапкиПровайдера(Задание, Задача.rule, Задача.dataset, РезультатПровайдера);
        Иначе Прочитано = ПрочитатьОтдельныйНаборПровайдера(Задание, Задача.rule, Задача.dataset, РезультатПровайдера); КонецЕсли;
        Задание.queryMetrics.Добавить(Новый Структура("ruleId,name,role,rowsRead,completeness,confirmedComplete", Поле(Задача.rule, "ruleId"), Поле(Задача.dataset, "name"), Роль, Прочитано, Поле(Задача.dataset, "completeness"), Поле(Задача.dataset, "confirmedComplete", Ложь)));
        Задание.message = СтрШаблон(НСтр("ru='Подготовлено пользовательских наборов: %1 из %2.'"), Задание.queryIndex, Задание.querySchedule.Количество()); Возврат Задание;
    КонецЕсли;
    Задание.queryStage = "objects";
    АктивироватьЗависимостиЗапросов(Задание);
    Для Индекс = 1 По Задание.batchSize Цикл
        Если Задание.queryPublishIndex >= Задание.queryOrder.Количество() Тогда Прервать; КонецЕсли;
        Ключ = Задание.queryOrder[Задание.queryPublishIndex]; Задание.queryPublishIndex = Задание.queryPublishIndex + 1;
        ЗаписьШапки = Задание.queryHeaders.Получить(Ключ); Объект = ЗначениеИзJSON(ПрочитатьТекстФайла(ЗаписьШапки.path, ЛимитыФормата().partBytes));
        ДополнитьДочерниеНаборыПровайдера(Задание, Ключ, Объект, ЗаписьШапки.rule);
        ДобавитьФрагментПровайдера(Задание, "object", XMLОбъектаПровайдера(Объект)); Задание.objects = Задание.objects + 1;
    КонецЦикла;
    Если Задание.queryPublishIndex >= Задание.queryOrder.Количество() Тогда
        Для Каждого Пара Из Задание.virtualReferences Цикл
            Если Не ЕстьПоле(Задание.visited, Пара.Ключ) И Не ЕстьПоле(Задание.refs, Пара.Ключ) Тогда ОшибкаКонтракта("query.orphan", НСтр("ru='Виртуальная ссылка не имеет строки шапки или набора данных для поиска.'")); КонецЕсли;
        КонецЦикла;
        Задание.Вставить("publicationRules", ПравилаПубликацииЗапросов(Задание.rules, Задание.queryParameters)); Задание.queryStage = "done";
    КонецЕсли;
    Возврат Задание;
КонецФункции

Функция ПравилоСправочникаВыгрузки(Описание, Поля, Источник, Приемник, ПредыдущийJSON = "")
    Правила = СоздатьПравила(Источник, Приемник);
    ИдентификаторПравила = НРег(Строка(Новый УникальныйИдентификатор));
    Если Не ПустаяСтрока(ПредыдущийJSON) Тогда
        Предыдущие = ЗначениеИзJSON(ПредыдущийJSON);
        ПроверитьКонтракт("rules", Предыдущие);
        ПроверитьНаправление(Предыдущие, Источник, Приемник);
        Если Поле(Предыдущие, "objects").Количество() <> 1 Тогда
            ОшибкаКонтракта("export.rules", НСтр("ru='Редактор первого сценария работает с одним правилом справочника.'"));
        КонецЕсли;
        Предыдущее = Поле(Предыдущие, "objects")[0];
        Если Поле(Предыдущее, "sourceType", "") <> Описание.ПолноеИмя() Тогда
            ОшибкаКонтракта("export.rules", НСтр("ru='В открытом правиле выбран другой справочник. Создайте новое правило явно.'"));
        КонецЕсли;
        Правила.rulesId = Поле(Предыдущие, "rulesId");
        Правила.revision = Поле(Предыдущие, "revision");
        ИдентификаторПравила = Поле(Предыдущее, "ruleId");
    КонецЕсли;
    Правило = Новый Структура("ruleId,sourceType,targetType,identity,selection,writeMode,uuidMatch,preserveSourceUuid,fields,matchKeys,datasets",
        ИдентификаторПравила, Описание.ПолноеИмя(), Описание.ПолноеИмя(), Новый Структура("kind", "sourceReference"),
        "explicit", "matchOnly", Ложь, Ложь, Новый Массив, Новый Массив, Новый Массив);
    КлючПоиска = Новый Массив;
    Для Каждого ПолеДанных Из Поля Цикл
        Имя = ПолеДанных.metadata.Имя;
        Если ПолеДанных.write И СлужебноеПолеСправочника(Имя) Тогда
            ОшибкаКонтракта("export.write", НСтр("ru='Служебное поле нельзя пометить для обычной записи.'"));
        КонецЕсли;
        Правило.fields.Добавить(Новый Структура("source,target,export,search,write", Имя, Имя, Истина, ПолеДанных.search, ПолеДанных.write));
        Если ПолеДанных.search Тогда
            КлючПоиска.Добавить(Имя);
        КонецЕсли;
    КонецЦикла;
    Если КлючПоиска.Количество() > 0 Тогда
        Правило.matchKeys.Добавить(КлючПоиска);
    КонецЕсли;
    Правило.datasets.Добавить(Новый Структура("role,name,provider,completeness", "header", "header", "auto", "complete"));
    Правила.objects.Добавить(Правило);
    // Предыдущий JSON используется только для сравнения редакции и идентификаторов.
    // Произвольные существующие настройки этим редактором не заменяются молча.
    Если Не ПустаяСтрока(ПредыдущийJSON) Тогда
        Если Не РавныЗначенияКонтракта(ЗначениеИзJSON(ПредыдущийJSON), Правила) Тогда
            ОшибкаКонтракта("export.rules", НСтр("ru='Настройки отличаются от открытого правила. Создайте правило из текущего выбора отдельной командой.'"));
        КонецЕсли;
    КонецЕсли;
    ПроверитьКонтракт("rules", Правила);
    Возврат Правила;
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

Функция ВыгрузитьВыбранныйСправочник(ПолноеИмя, Настройки, Источник, Приемник, JSONПравил, ПутьПакета) Экспорт
    Описание = НайтиСправочникВыгрузки(ПолноеИмя);
    Поля = ВыбранныеПоляВыгрузки(Описание, Настройки);
    Правила = ПравилоСправочникаВыгрузки(Описание, Поля, Источник, Приемник, JSONПравил);
    Если ПустаяСтрока(JSONПравил) Тогда
        ОшибкаКонтракта("export.rules", НСтр("ru='Сначала создайте правило из текущего выбора и проверьте его состав.'"));
    КонецЕсли;
    Если ПустаяСтрока(ПутьПакета) Тогда
        ОшибкаКонтракта("export.output", НСтр("ru='Укажите новый путь пакета.'"));
    КонецЕсли;
    ФайлНазначения = Новый Файл(ПутьПакета);
    Если ФайлНазначения.Существует() Тогда
        ОшибкаКонтракта("export.output", НСтр("ru='Укажите новый путь пакета. Существующий файл не заменяется.'"));
    КонецЕсли;
    РабочийКаталог = КаталогВременныхФайлов() + "ude-export-" + Строка(Новый УникальныйИдентификатор);
    Содержимое = РабочийКаталог + "/contents";
    СоздатьКаталог(Содержимое + "/Data");
    Попытка
        Схема = СхемаВыбранногоСправочника(ПолноеИмя, Настройки, Источник);
        Ссылки = Новый Соответствие;
        Количество = ЗаписатьДанныеСправочника(Содержимое + "/Data/part-000001.xml", Описание, Поля, Правила.objects[0], Ссылки, Схема);
        РеестрСсылок = Новый Структура("formatVersion,entries", 1, Новый Массив);
        Для Каждого Пара Из Ссылки Цикл
            РеестрСсылок.entries.Добавить(Пара.Значение);
        КонецЦикла;
        ЗаписатьФайлКонтракта("rules", Содержимое + "/Rules.json", Правила);
        ЗаписатьОболочкуКонтракта(Содержимое + "/Metadata.xml", "Metadata", "metadata", Схема);
        ЗаписатьОболочкуКонтракта(Содержимое + "/References.xml", "References", "references", РеестрСсылок);
        Манифест = Новый Структура("formatVersion,packageId,sourceParticipantId,targetParticipantId,createdAt,configuration,rulesId,rulesRevision,files",
            1, НРег(Строка(Новый УникальныйИдентификатор)), Источник, Приемник, XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z",
            Схема.configuration, Правила.rulesId, Правила.revision, Новый Массив);
        Для Каждого Имя Из СтрРазделить("Rules.json,Metadata.xml,References.xml,Data/part-000001.xml", ",") Цикл
            ФайлДанных = Новый Файл(Содержимое + "/" + Имя);
            Записей = Количество;
            Если Имя = "Rules.json" Тогда
                Записей = 1;
            ИначеЕсли Имя = "Metadata.xml" Тогда
                Записей = Схема.objects.Количество();
            ИначеЕсли Имя = "References.xml" Тогда
                Записей = РеестрСсылок.entries.Количество();
            КонецЕсли;
            Если ФайлДанных.Размер() > ЛимитыФормата().partBytes Тогда
                ОшибкаКонтракта("export.part", НСтр("ru='Размер части превышает текущий предел. Пакет не опубликован; требуется разбиение на части.'"));
            КонецЕсли;
            Манифест.files.Добавить(Новый Структура("name,size,records,sha256", Имя, ФайлДанных.Размер(), Записей, ХешФайла(ФайлДанных.ПолноеИмя)));
        КонецЦикла;
        ЗаписатьМанифестВыгрузки(Содержимое + "/Manifest.xml", Манифест);
        Черновик = РабочийКаталог + "/container.exchange.zip";
        Архив = Новый ЗаписьФайлаАрхива(Черновик);
        Архив.Добавить(Содержимое + "/*", РежимСохраненияПутейФайлаАрхива.СохранятьОтносительныеПути,
            РежимОбработкиПодкаталоговФайлаАрхива.ОбрабатыватьРекурсивно);
        Архив.Записать();
        ПроверитьПакет(Черновик, Источник, Приемник);
        СкопироватьОграниченныйФайл(Черновик, ПутьПакета, ЛимитыФормата().totalBytes + 1048576);
    Исключение
        ВызватьИсключение СтрШаблон(НСтр("ru='%1 Рабочие файлы выгрузки сохранены: %2'"), ОписаниеОшибки(), РабочийКаталог);
    КонецПопытки;
    Возврат Новый Структура("packageId,objects,references,path,workDirectory", Манифест.packageId, Количество,
        РеестрСсылок.entries.Количество(), ПутьПакета, РабочийКаталог);
КонецФункции

Функция СоздатьПравилоИзВыбора(ПолноеИмя, Настройки, Источник, Приемник) Экспорт
    Описание = НайтиСправочникВыгрузки(ПолноеИмя);
    Возврат ПравилоСправочникаВыгрузки(Описание, ВыбранныеПоляВыгрузки(Описание, Настройки), Источник, Приемник);
КонецФункции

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
        Если Существующее.name = ТипИсточника Тогда
            ЕстьОписание = Истина;
        КонецЕсли;
    КонецЦикла;
    Если Не ЕстьОписание Тогда
        Схема.objects.Добавить(ОписаниеСправочникаВыгрузки(Описание, ОписанияПолей));
    КонецЕсли;
    Идентичность = Новый Структура("type,uuid", ТипИсточника, Поле(Узел, "uuid"));
    ЗаписьСсылки = Новый Структура("identity,presentation,searchFields", Идентичность, Строка(Ссылка), ПоляПоиска);
    ПредопределенноеИмя = Ссылка.ИмяПредопределенныхДанных;
    Если Не ПустаяСтрока(ПредопределенноеИмя) Тогда
        ЗаписьСсылки.Вставить("predefinedName", ПредопределенноеИмя);
        Для Каждого Существующее Из Схема.objects Цикл
            Если Существующее.name = ТипИсточника И Существующее.predefined.Найти(ПредопределенноеИмя) = Неопределено Тогда
                Существующее.predefined.Добавить(ПредопределенноеИмя);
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
            Если Существующее.name = Описание.ПолноеИмя() Тогда
                Возврат;
            КонецЕсли;
        КонецЦикла;
        Объект = Новый Структура("kind,name,fields,tableParts,ownerTypes,hierarchy,predefined,recorders,keyFields,specialProperties,contractOrigin,enumValues",
            "Enum", Описание.ПолноеИмя(), Новый Массив, Новый Массив, Новый Массив, "none", Новый Массив, Новый Массив,
            Новый Массив, Новый Соответствие, "actualSource", Новый Массив);
        Для Каждого Элемент Из Описание.ЗначенияПеречисления Цикл
            Объект.enumValues.Добавить(Элемент.Имя);
        КонецЦикла;
        Схема.objects.Добавить(Объект);
    КонецЕсли;
КонецПроцедуры

Функция ЗаписатьДанныеСправочника(Путь, Описание, Поля, Правило, Ссылки, Схема)
    Выборка = ЗапросСсылокСправочника(Описание).Выполнить().Выбрать();
    Запись = Новый ЗаписьXML;
    Запись.ОткрытьФайл(Путь, "UTF-8");
    Количество = 0;
    Попытка
        Запись.ЗаписатьОбъявлениеXML();
        Запись.ЗаписатьНачалоЭлемента("Data");
        Запись.ЗаписатьАтрибут("formatVersion", "1");
        Запись.ЗаписатьНачалоЭлемента("Objects");
        Пока Выборка.Следующий() Цикл
            Данные = Выборка.Ссылка.ПолучитьОбъект();
            Если Данные = Неопределено Тогда
                ОшибкаКонтракта("export.read", НСтр("ru='Объект исчез во время чтения. Пакет не опубликован.'"));
            КонецЕсли;
            Запись.ЗаписатьНачалоЭлемента("Object");
            Запись.ЗаписатьАтрибут("type", Описание.ПолноеИмя());
            Запись.ЗаписатьАтрибут("ruleId", Поле(Правило, "ruleId"));
            Запись.ЗаписатьНачалоЭлемента("Identity");
            ЗаписатьXMLЗначение(Запись, НормализоватьЗначение(Выборка.Ссылка));
            Запись.ЗаписатьКонецЭлемента();
            ПоляСтроки = Новый Соответствие;
            Для Каждого ПолеДанных Из Поля Цикл
                Значение = Данные[ПолеДанных.metadata.Имя];
                Узел = НормализоватьЗначение(Значение);
                ПоляСтроки.Вставить(ПолеДанных.metadata.Имя, Узел);
                УчестьЗависимостьВыгрузки(Значение, Узел, Ссылки, Схема);
            КонецЦикла;
            Запись.ЗаписатьНачалоЭлемента("Fields");
            ЗаписатьПоляВыгрузкиXML(Запись, ПоляСтроки);
            Запись.ЗаписатьКонецЭлемента();
            Для Каждого Имя Из СтрРазделить("TableParts,RegisterSetIds", ",") Цикл
                Запись.ЗаписатьНачалоЭлемента(Имя);
                Запись.ЗаписатьКонецЭлемента();
            КонецЦикла;
            Запись.ЗаписатьКонецЭлемента();
            Количество = Количество + 1;
        КонецЦикла;
        Запись.ЗаписатьКонецЭлемента();
        Для Каждого Имя Из СтрРазделить("RegisterSets,IndependentRecords,Constants", ",") Цикл
            Запись.ЗаписатьНачалоЭлемента(Имя);
            Запись.ЗаписатьКонецЭлемента();
        КонецЦикла;
        Запись.ЗаписатьКонецЭлемента();
    Исключение
        Запись.Закрыть();
        ВызватьИсключение;
    КонецПопытки;
    Запись.Закрыть();
    Возврат Количество;
КонецФункции

// Ограниченный структурный проход RFC 1951. Данные не распаковываются в память/файл.
// Перед штатным извлечением проверяется фактическая длина выхода, а не только ZIP-метаданные.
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
    Карта = Новый Структура("formatVersion,revision,sourceParticipantId,targetParticipantId,entries", 1, 1, Источник, Приемник, Новый Массив);
    Поколение = 0;
    Для Каждого ФайлКарты Из НайтиФайлы(Каталог, "map-*.json") Цикл
        Текущая = ПрочитатьФайлКонтракта("mappings", ФайлКарты.ПолноеИмя); ПроверитьНаправление(Текущая, Источник, Приемник);
        Если Поле(Текущая, "revision") > Поколение Тогда Карта = Текущая; Поколение = Поле(Текущая, "revision"); КонецЕсли;
    КонецЦикла;
    Возврат Новый Структура("mapping,generation", Карта, Поколение);
КонецФункции

Функция ПрочитатьЗаписьЖурнала(Каталог, Вид, Идентификатор)
    ФайлЗаписи = Новый Файл(Каталог + "/" + Вид + "-" + Идентификатор + ".json");
    Если Не ФайлЗаписи.Существует() Тогда Возврат Неопределено; КонецЕсли;
    Оболочка = ЗначениеИзJSON(ПрочитатьТекстФайла(ФайлЗаписи.ПолноеИмя, ЛимитыФормата().partBytes));
    Если Поле(Оболочка, "formatVersion") <> 1 Или Поле(Оболочка, "hash") <> ХешЗначенияЗагрузки(Поле(Оболочка, "data")) Тогда
        ОшибкаКонтракта("load.journal", НСтр("ru='Рабочая запись журнала повреждена. Автоматический повтор запрещён.'"));
    КонецЕсли;
    Возврат Поле(Оболочка, "data");
КонецФункции

Процедура ЗаписатьЗаписьЖурнала(Каталог, Вид, Идентификатор, Данные)
    Старое = ПрочитатьЗаписьЖурнала(Каталог, Вид, Идентификатор);
    Если Старое <> Неопределено Тогда
        Если Не ТочноРавныПереносимыеЗначения(Старое, Данные) Тогда ОшибкаКонтракта("load.journal", НСтр("ru='Рабочая запись уже существует с другим содержимым.'")); КонецЕсли;
        Возврат;
    КонецЕсли;
    Оболочка = Новый Структура("formatVersion,hash,data", 1, ХешЗначенияЗагрузки(Данные), Данные);
    ЗаписатьНовыйТекстФайла(Каталог + "/" + Вид + "-" + Идентификатор + ".json", JSONИзЗначения(Оболочка));
КонецПроцедуры

Функция СнимокОбъектаЗагрузки(Ссылка, Имена)
    Объект = Ссылка.ПолучитьОбъект();
    Если Объект = Неопределено Тогда Возврат Новый Структура("exists,version,fields", Ложь, Новый Структура("kind", "Undefined"), Новый Соответствие); КонецЕсли;
    Поля = Новый Соответствие;
    Для Каждого Имя Из Имена Цикл Поля.Вставить(Имя, НормализоватьЗначение(Объект[Имя])); КонецЦикла;
    Возврат Новый Структура("exists,version,fields", Истина, НормализоватьЗначение(Объект.ВерсияДанных), Поля);
КонецФункции

Функция СсылкаНазначенияЗагрузки(Назначение)
    Возврат МенеджерСсылочногоТипа(Поле(Назначение, "type")).ПолучитьСсылку(Новый УникальныйИдентификатор(Поле(Назначение, "uuid")));
КонецФункции

Функция ЗаписатьКартуЗагрузки(План, Соответствия)
    Текущее = ПрочитатьПоследнююКартуЗагрузки(План.directory, План.source, План.target);
    Карта = Текущее.mapping; Индекс = Новый Соответствие;
    Для Каждого Запись Из Поле(Карта, "entries") Цикл Индекс.Вставить(КлючСсылкиСопоставления(Поле(Запись, "source")), Запись); КонецЦикла;
    Для Каждого Запись Из Соответствия Цикл
        Ключ = КлючСсылкиСопоставления(Поле(Запись, "source")); Старое = Индекс.Получить(Ключ);
        Если Старое <> Неопределено И Не ТочноРавныПереносимыеЗначения(Поле(Старое, "target"), Поле(Запись, "target")) Тогда
            РучнойUUID = Поле(План.manual, Ключ, "");
            Если ПустаяСтрока(РучнойUUID) Или НРег(РучнойUUID) <> Поле(Поле(Запись, "target"), "uuid") Тогда
                ОшибкаКонтракта("load.mapping", НСтр("ru='Новая цель противоречит устойчивой карте и не подтверждена ручным решением.'"));
            КонецЕсли;
        КонецЕсли;
        Индекс.Вставить(Ключ, Запись);
    КонецЦикла;
    Карта.Вставить("entries", Новый Массив);
    Для Каждого Пара Из Индекс Цикл Карта["entries"].Добавить(Пара.Значение); КонецЦикла;
    Карта.Вставить("revision", Текущее.generation + 1); ПроверитьКонтракт("mappings", Карта);
    Путь = План.directory + "/map-" + XMLСтрока(Карта["revision"]) + ".json";
    ЗаписатьНовыйТекстФайла(Путь, JSONИзЗначения(Карта)); Возврат Путь;
КонецФункции

Процедура ОбнаружитьСсылкиСтрокПровайдера(Задание, Поля)
    Для Каждого Пара Из Поля Цикл
        Узел = Пара.Значение; Вид = Поле(Узел, "kind");
        Если ЕстьПоле(Узел, "typedKey") Тогда Задание.virtualReferences.Вставить(КлючСсылкиСопоставления(Узел), Узел);
        ИначеЕсли СтрРазделить("Ref,EmptyRef,Enum,Type,TypeDescription", ",").Найти(Вид) <> Неопределено Тогда
            Значение = ЗначениеПараметраИсточника(Узел); ПоставитьЗависимостьАвтовыгрузки(Задание, Значение, Узел);
        КонецЕсли;
    КонецЦикла;
КонецПроцедуры

Функция АктивироватьШапкуЗависимостиЗапроса(Задание, Ключ)
    Если Не ЕстьПоле(Задание.queryDeferred, Ключ) Или ЕстьПоле(Задание.visited, Ключ) Тогда Возврат Ложь; КонецЕсли;
    ЗаписьШапки = Задание.queryHeaders.Получить(Ключ); Задание.visited.Вставить(Ключ, ЗаписьШапки.identity); Задание.queryOrder.Добавить(Ключ);
    Объект = ЗначениеИзJSON(ПрочитатьТекстФайла(ЗаписьШапки.path, Задание.partLimit)); ОбнаружитьСсылкиСтрокПровайдера(Задание, Поле(Объект, "fields"));
    Для Каждого Набор Из Поле(ЗаписьШапки.rule, "datasets") Цикл
        ИндексСтрок = Задание.queryChildren.Получить(Ключ + ":" + Поле(Набор, "name"));
        Если ИндексСтрок = Неопределено Тогда Продолжить; КонецЕсли;
        Для Каждого ЗаписьСтроки Из ИндексСтрок Цикл ОбнаружитьСсылкиСтрокПровайдера(Задание, ЗначениеИзJSON(ПрочитатьТекстФайла(ЗаписьСтроки.Путь, Задание.partLimit))); КонецЦикла;
    КонецЦикла;
    Если Задание.queryStage = "done" Тогда Задание.queryStage = "objects"; КонецЕсли;
    Возврат Истина;
КонецФункции

Процедура АктивироватьЗависимостиЗапросов(Задание)
    Пока Истина Цикл
        Новых = 0; Ключи = Новый Массив;
        Для Каждого Пара Из Задание.virtualReferences Цикл Ключи.Добавить(Пара.Ключ); КонецЦикла;
        Для Каждого Ссылка Из Задание.pending Цикл Ключи.Добавить(КлючСсылкиСопоставления(НормализоватьЗначение(Ссылка))); КонецЦикла;
        Для Каждого Ключ Из Ключи Цикл Если АктивироватьШапкуЗависимостиЗапроса(Задание, Ключ) Тогда Новых = Новых + 1; КонецЕсли; КонецЦикла;
        Если Новых = 0 Тогда Прервать; КонецЕсли;
    КонецЦикла;
КонецПроцедуры

Функция ПрочитатьПланЗагрузки(Путь, Источник, Приемник) Экспорт
    ФайлПлана = Новый Файл(Путь); Имя = ФайлПлана.Имя;
    Если Не СтрПодобнаПоРегулярномуВыражению(Имя, "^plan-[0-9a-f-]{36}\.json$") Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Укажите сохранённый план загрузки.'")); КонецЕсли;
    Данные = ПрочитатьЗаписьЖурнала(ФайлПлана.Путь, "plan", Сред(Имя, 6, 36));
    План = Новый Структура;
    Для Каждого Пара Из Данные Цикл План.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
    Если План.source <> Источник Или План.target <> Приемник Или План.planFile <> Путь Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Сохранённый план имеет другую пару или путь.'")); КонецЕсли;
    Операции = Новый Массив;
    Для Каждого ДанныеОперации Из План.operations Цикл
        Операция = Новый Структура; Для Каждого Пара Из ДанныеОперации Цикл Операция.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла; Операции.Добавить(Операция);
    КонецЦикла;
    План.operations = Операции; Возврат План;
КонецФункции

Функция ИндексОперацийЗагрузки(План)
    Индекс = Новый Соответствие;
    Для Каждого Операция Из План.operations Цикл Индекс.Вставить(Операция.key, Операция); КонецЦикла;
    Возврат Индекс;
КонецФункции

Процедура ПроверитьОснованиеПланаЗагрузки(План)
    Основание = ПрочитатьОснованиеПакета(План.path, План.source, План.target, План.mapPath, План.rulesPath, План.signature);
    Если Не ПустаяСтрока(План.mode) Тогда Для Каждого Правило Из Поле(Основание.rules, "objects") Цикл Правило.Вставить("writeMode", План.mode); КонецЦикла; КонецЕсли;
    Если Не ТочноРавныПереносимыеЗначения(Основание.rules, План.rules) Или СнимокМетаданныхЗагрузки(План.rules) <> План.schemaHash Тогда
        ОшибкаКонтракта("load.changed", НСтр("ru='Правила или метаданные изменились после подготовки плана.'"));
    КонецЕсли;
    Источники = Новый Соответствие;
    Для Каждого Запись Из Основание.rows Цикл Источники.Вставить(КлючСсылкиСопоставления(Запись.identity), Запись); КонецЦикла;
    Для Каждого Запись Из Основание.constants Цикл Источники.Вставить("constant:" + Поле(Запись.rule, "sourceType"), Запись); КонецЦикла;
    Разрешенные = НазначенияПланаЗагрузки(План);
    Для Каждого Операция Из План.operations Цикл
        Если СтрРазделить("skip,blocked,noop,create,update", ",").Найти(Операция.action) = Неопределено Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Неизвестное действие плана.'")); КонецЕсли;
        Если Операция.action <> "create" И Операция.action <> "update" Тогда Продолжить; КонецЕсли;
        Источник = Источники.Получить(Операция.key);
        Если Источник = Неопределено Или Не ТочноРавныПереносимыеЗначения(Источник.fields, Операция.sourceFields)
            Или Не ТочноРавныПереносимыеЗначения(Источник.rule, Операция.rule) Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Состав операции не соответствует исходному пакету и правилам.'")); КонецЕсли;
        Если Поле(Операция.target, "type") <> Поле(Источник.rule, "targetType") Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Целевой тип операции изменён.'")); КонецЕсли;
        Режим = Поле(Операция.rule, "writeMode");
        Если (Операция.action = "create" И СтрРазделить("createOrUpdate,createOnly", ",").Найти(Режим) = Неопределено)
            Или (Операция.action = "update" И СтрРазделить("createOrUpdate,updateOnly,fillEmpty", ",").Найти(Режим) = Неопределено) Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Действие не разрешено режимом правила.'")); КонецЕсли;
        После = ПоляНазначенияЗагрузки(Операция.sourceFields, Операция.rule, План.rules, Разрешенные, Операция.before, Операция.action = "create");
        Если Не ТочноРавныПереносимыеЗначения(После, Операция.after) Тогда ОшибкаКонтракта("load.plan", НСтр("ru='Значения операции не соответствуют подтверждаемому правилу.'")); КонецЕсли;
    КонецЦикла;
КонецПроцедуры

Функция СовпадаетСнимокЗагрузки(Операция, Снимок)
    Возврат ТочноРавныПереносимыеЗначения(СнимокОперацииЗагрузки(Операция), Снимок);
КонецФункции

Функция ПроверитьВосстановлениеЕдиницы(План, Единица, Идентификатор, Индекс)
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
                Если Не Текущий.exists Или Не ТочноРавныПереносимыеЗначения(Текущий.fields, Поле(Снимок, "fields")) Тогда Совпадает = Ложь; КонецЕсли;
            ИначеЕсли Не ТочноРавныПереносимыеЗначения(Текущий, Снимок) Тогда Совпадает = Ложь; КонецЕсли;
            Если Завершение = Неопределено И Операция.action = "update" И ТочноРавныПереносимыеЗначения(Поле(Операция.before, "version"), Поле(Снимок, "version")) Тогда Доказуемо = Ложь; КонецЕсли;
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
    Если Поле(Узел, "kind") = "Ref" Тогда Возврат СсылкаНазначенияЗагрузки(Узел); КонецЕсли;
    // after содержит уже целевые типы и имена Enum; повторное применение карты источника не требуется.
    ПустыеПравила = Новый Структура("objects", Новый Массив);
    Возврат РазрешитьЗначениеПакета(Узел, Новый Соответствие, ПустыеПравила).value;
КонецФункции

Процедура ПроверитьСвязиЕдиницыЗагрузки(План, Единица, Индекс)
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
                Для Каждого Запись Из Поле(ЗаписьРезультата, "snapshots") Цикл Если Поле(Запись, "key") = Ключ Тогда Ожидаемое = Поле(Запись, "snapshot"); КонецЕсли; КонецЦикла;
            КонецЕсли;
        КонецЦикла;
        Если Ожидаемое = Неопределено Или Не ТочноРавныПереносимыеЗначения(СнимокОбъектаЗагрузки(СсылкаНазначенияЗагрузки(Поле(Связь, "target")), Поле(Связь, "names")), Ожидаемое) Тогда
            ОшибкаКонтракта("load.dependency.changed", НСтр("ru='Целевая зависимость изменилась или не существует. Нужен новый анализ.'"));
        КонецЕсли;
    КонецЦикла;
КонецПроцедуры

Функция СохранитьЕдиницуЗагрузки(План, Единица, Идентификатор, Индекс, ПробнаяОшибка = "")
    Намерение = Новый Структура("planId,planFile,keys", План.planId, План.planFile, Единица);
    ЗаписатьЗаписьЖурнала(План.directory, "intent", Идентификатор, Намерение);
    НачатьТранзакцию();
    Попытка
        // Записываемые типы блокируются исключительным образом, зависимости — разделяемым.
        Блокировка = Новый БлокировкаДанных; Типы = Новый Соответствие;
        Для Каждого Связь Из План.bindings Цикл
            Имя = Поле(Поле(Связь, "target"), "type"); ОписаниеСсылочногоТипаВыгрузки(Имя); Типы.Вставить(Имя, Ложь);
        КонецЦикла;
        Для Каждого Ключ Из Единица Цикл Типы.Вставить(Поле(Индекс.Получить(Ключ).target, "type"), Истина); КонецЦикла;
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
                Для Каждого Существующая Из КандидатыПоТочномуКлючу(НайтиСправочникВыгрузки(Поле(Операция.target, "type")), ИменаКода, ЗначенияКода) Цикл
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
                    НайтиПорциюКлючейПакета(Массив, НомерКлюча, НайтиСправочникВыгрузки(Поле(Операция.target, "type")), Новый Структура("queries,keyBatches", 0, 0));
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
            Если Поле(Операция, "kind", "catalog") = "constant" Тогда
                ОписаниеКонстанты = ОписаниеКонстантыОбмена(Поле(Операция.target, "type"));
                НовоеЗначение = ЗначениеНазначенияЗаписи(Поле(Операция.after, "Значение"), План.rules);
                Если ОписаниеКонстанты.ПроверкаЗаполнения = ПроверкаЗаполнения.ВыдаватьОшибку И Не ЗначениеЗаполнено(НовоеЗначение) Тогда ОшибкаКонтракта("constant.required", НСтр("ru='Не заполнено обязательное значение константы.'")); КонецЕсли;
                Константы[ОписаниеКонстанты.Имя].Установить(НовоеЗначение); Записано = Записано + 1;
                Если ПробнаяОшибка = "during" Тогда ВызватьИсключение НСтр("ru='Синтетический сбой внутри единицы'"); КонецЕсли;
                Продолжить;
            КонецЕсли;
            Ссылка = СсылкаНазначенияЗагрузки(Операция.target);
            Если Операция.action = "create" Тогда
                Менеджер = МенеджерСсылочногоТипа(Поле(Операция.target, "type"));
                Объект = ?(Операция.isGroup, Менеджер.СоздатьГруппу(), Менеджер.СоздатьЭлемент()); Объект.УстановитьСсылкуНового(Ссылка);
                Если ПолитикаКодаЗагрузки(Операция.rule) = "generate" И Объект.Метаданные().ДлинаКода > 0 Тогда Объект.УстановитьНовыйКод(); КонецЕсли;
            Иначе Объект = Ссылка.ПолучитьОбъект(); КонецЕсли;
            Для Каждого Пара Из Операция.after Цикл Объект[Пара.Ключ] = ЗначениеНазначенияЗаписи(Пара.Значение, План.rules); КонецЦикла;
            Объект.ОбменДанными.Загрузка = Поле(Операция.rule, "allowExchangeLoading", Ложь);
            Если Не Объект.ПроверитьЗаполнение() Тогда ОшибкаКонтракта("load.required", НСтр("ru='Проверка заполнения объекта не пройдена.'")); КонецЕсли;
            Объект.Записать(); Записано = Записано + 1;
            Если ПробнаяОшибка = "during" И Записано = 1 Тогда ВызватьИсключение НСтр("ru='Синтетический сбой внутри единицы'"); КонецЕсли;
        КонецЦикла;
        Снимки = Новый Массив;
        Для Каждого Ключ Из Единица Цикл
            Операция = Индекс.Получить(Ключ); Снимок = СнимокОперацииЗагрузки(Операция);
            Если Не Снимок.exists Тогда ОшибкаКонтракта("load.verify", НСтр("ru='Записанный объект не существует.'")); КонецЕсли;
            Для Каждого Пара Из Операция.after Цикл Если Не ТочноРавныПереносимыеЗначения(Пара.Значение, Поле(Снимок.fields, Пара.Ключ)) Тогда ОшибкаКонтракта("load.verify", НСтр("ru='Прикладная запись изменила ожидаемое значение. Единица отменена.'")); КонецЕсли; КонецЦикла;
            Снимки.Добавить(Новый Структура("key,snapshot", Ключ, Снимок));
        КонецЦикла;
        Подготовленное = Новый Структура("snapshots", Снимки); ЗаписатьЗаписьЖурнала(План.directory, "prepared", Идентификатор + "-" + ХешЗначенияЗагрузки(Подготовленное), Подготовленное);
        Если ПробнаяОшибка = "beforeCommit" Тогда ВызватьИсключение НСтр("ru='Синтетический сбой до commit'"); КонецЕсли;
        ЗафиксироватьТранзакцию();
    Исключение
        ТекстОшибки = ОписаниеОшибки(); ОтменитьТранзакцию();
        ЗаписатьЗаписьЖурнала(План.directory, "rollback", Идентификатор, Новый Структура("planId", План.planId)); ВызватьИсключение ТекстОшибки;
    КонецПопытки;
    Если ПробнаяОшибка = "afterCommit" Тогда ВызватьИсключение НСтр("ru='Синтетический сбой после commit до журнала результата'"); КонецЕсли;
    Снимки = Новый Массив;
    Для Каждого Ключ Из Единица Цикл Операция = Индекс.Получить(Ключ); Снимки.Добавить(Новый Структура("key,snapshot", Ключ, СнимокОперацииЗагрузки(Операция))); КонецЦикла;
    ЗаписатьЗаписьЖурнала(План.directory, "done", Идентификатор, Новый Структура("snapshots", Снимки));
    Возврат "committed";
КонецФункции

Функция ВыполнитьПланЗагрузки(План, Подтверждение, НовыйФайлКарты, ПродолжатьНезависимые = Ложь, ПробнаяОшибка = "") Экспорт
    Если Подтверждение <> План.planId Тогда ОшибкаКонтракта("load.confirm", НСтр("ru='Нужно подтвердить конкретный подготовленный план.'")); КонецЕсли;
    Если Не ПустаяСтрока(ПробнаяОшибка) И СтрНайти(НРег(СтрокаСоединенияИнформационнойБазы()), "lab-stage4") = 0 Тогда ОшибкаКонтракта("load.test", НСтр("ru='Имитация сбоя разрешена только в собственной лаборатории.'")); КонецЕсли;
    Выходной = Новый Файл(НовыйФайлКарты); Если Выходной.Существует() Или ПустаяСтрока(НовыйФайлКарты) Тогда ОшибкаКонтракта("load.map", НСтр("ru='Укажите новый файл итоговой карты.'")); КонецЕсли;
    КаталогПлана = Новый Файл(План.directory);
    Хранилище = ОткрытьХранилищеЗагрузки(КаталогПлана.Путь, План.source, План.target);
    Попытка
        ПроверитьОснованиеПланаЗагрузки(План); Индекс = ИндексОперацийЗагрузки(План); Состояния = Новый Соответствие;
        Для Каждого Операция Из План.operations Цикл Состояния.Вставить(Операция.key, ?(Операция.action = "blocked", "failed", ?(Операция.action = "noop" Или Операция.action = "skip", "ready", "pending"))); КонецЦикла;
        Отчет = ТаблицаТекстаПредпросмотра("Единица,Статус,Причина"); ПоследняяКарта = "";
        Для Номер = 0 По План.units.Количество() - 1 Цикл
            Единица = План.units[Номер]; ID = План.planId + "-" + XMLСтрока(Номер); СтрокаОтчета = Отчет.Добавить(); СтрокаОтчета.Единица = ID;
            Попытка
                Для Каждого Ключ Из Единица Цикл
                    Для Каждого Зависимость Из Индекс.Получить(Ключ).dependencies Цикл
                        Если Единица.Найти(Зависимость) = Неопределено И Состояния.Получить(Зависимость) <> "ready" Тогда ОшибкаКонтракта("load.dependency", НСтр("ru='Зависимая единица не завершена успешно.'")); КонецЕсли;
                    КонецЦикла;
                КонецЦикла;
                Состояние = ПроверитьВосстановлениеЕдиницы(План, Единица, ID, Индекс);
                Если Состояние <> "committed" Тогда СохранитьЕдиницуЗагрузки(План, Единица, ID, Индекс, ?(Номер = 0, ПробнаяОшибка, "")); КонецЕсли;
                Соответствия = Новый Массив;
                Для Каждого Ключ Из Единица Цикл
                    Операция = Индекс.Получить(Ключ); Состояния.Вставить(Ключ, "ready");
                    Если Поле(Операция, "kind", "catalog") = "constant" Тогда Продолжить; КонецЕсли;
                    Соответствия.Добавить(Новый Структура("source,target,method,lastPackageId", Операция.source, Операция.target, ?(Операция.action = "create", "created", Операция.matchMethod), План.packageId));
                КонецЦикла;
                ПоследняяКарта = ЗаписатьКартуЗагрузки(План, Соответствия); СтрокаОтчета.Статус = ?(Состояние = "committed", НСтр("ru='Восстановлено / уже выполнено'"), НСтр("ru='Записано'"));
            Исключение
                СтрокаОтчета.Статус = НСтр("ru='Ошибка'"); СтрокаОтчета.Причина = ОписаниеОшибки();
                Для Каждого Ключ Из Единица Цикл Состояния.Вставить(Ключ, "failed"); КонецЦикла;
                Если Не ПродолжатьНезависимые Тогда Прервать; КонецЕсли;
            КонецПопытки;
        КонецЦикла;
        Найденные = Новый Массив;
        Для Каждого Связь Из План.bindings Цикл
            Если Поле(Связь, "created") Тогда Продолжить; КонецЕсли;
            Операция = Индекс.Получить(КлючСсылкиСопоставления(Поле(Связь, "source")));
            Если Операция.action <> "skip" И Операция.action <> "noop" Тогда Продолжить; КонецЕсли;
            Если Не ТочноРавныПереносимыеЗначения(СнимокОбъектаЗагрузки(СсылкаНазначенияЗагрузки(Поле(Связь, "target")), Поле(Связь, "names")), Поле(Связь, "before")) Тогда
                СтрокаОтчета = Отчет.Добавить(); СтрокаОтчета.Статус = НСтр("ru='Ошибка'"); СтрокаОтчета.Причина = НСтр("ru='Неизменяемая цель сопоставления изменилась после анализа.'"); Продолжить;
            КонецЕсли;
            Найденные.Добавить(Новый Структура("source,target,method,lastPackageId", Поле(Связь, "source"), Поле(Связь, "target"), Операция.matchMethod, План.packageId));
        КонецЦикла;
        Если Найденные.Количество() > 0 Тогда ПоследняяКарта = ЗаписатьКартуЗагрузки(План, Найденные); КонецЕсли;
        Если План.units.Количество() = 0 Тогда Отчет.Добавить().Статус = НСтр("ru='Нет изменяющих операций'"); КонецЕсли;
        Если Не ПустаяСтрока(ПоследняяКарта) Тогда СкопироватьОграниченныйФайл(ПоследняяКарта, НовыйФайлКарты, ЛимитыФормата().jsonBytes); КонецЕсли;
        Хранилище.lock.Закрыть(); Возврат Новый Структура("results,mappingPath", Отчет, ?(ПустаяСтрока(ПоследняяКарта), "", НовыйФайлКарты));
    Исключение Хранилище.lock.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецФункции

Процедура ПроверитьИсториюВиртуальныхКлючей(Каталог, Правила)
    Виртуальные = Новый Соответствие;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл Если Поле(Поле(Правило, "identity"), "kind") = "virtual" Тогда Виртуальные.Вставить(Поле(Правило, "ruleId"), Правило); КонецЕсли; КонецЦикла;
    Если Виртуальные.Количество() = 0 Тогда Возврат; КонецЕсли;
    Для Каждого ФайлПлана Из НайтиФайлы(Каталог, "plan-*.json") Цикл
        Предыдущий = ПрочитатьЗаписьЖурнала(Каталог, "plan", Сред(ФайлПлана.Имя, 6, 36));
        Для Каждого Старое Из Поле(Поле(Предыдущий, "rules"), "objects") Цикл
            Новое = Виртуальные.Получить(Поле(Старое, "ruleId")); Если Новое = Неопределено Тогда Продолжить; КонецЕсли;
            Если Не ТочноРавныПереносимыеЗначения(Поле(Старое, "identity"), Поле(Новое, "identity"))
                Или Не ТочноРавныПереносимыеЗначения(Поле(Старое, "sourceType"), Поле(Новое, "sourceType")) Тогда
                ОшибкаКонтракта("load.identity.migration", НСтр("ru='В истории этой пары уже использован другой контракт ключа с тем же ID правила. Требуется отдельное правило или явная миграция соответствий.'"));
            КонецЕсли;
        КонецЦикла;
    КонецЦикла;
КонецПроцедуры

Функция МенеджерСсылочногоТипа(Имя)
    Описание = ОписаниеСсылочногоТипаВыгрузки(Имя);
    Вид = СтрРазделить(Имя, ".")[0];
    Если Вид = "Справочник" Тогда Возврат Справочники[Описание.Имя];
    ИначеЕсли Вид = "Документ" Тогда Возврат Документы[Описание.Имя];
    ИначеЕсли Вид = "ПланВидовХарактеристик" Тогда Возврат ПланыВидовХарактеристик[Описание.Имя];
    Иначе Возврат ПланыСчетов[Описание.Имя]; КонецЕсли;
КонецФункции

Функция ТипПриемникаПоКарте(Имя, Правила)
    Результат = Имя; Явно = Ложь;
    Для Каждого Запись Из Поле(Правила, "metadataMappings", Новый Массив) Цикл
        Если Поле(Запись, "source") = Имя Тогда
            Если Явно И Результат <> Поле(Запись, "target") Тогда ОшибкаКонтракта("schema.mapping", НСтр("ru='Противоречащие соответствия типа.'")); КонецЕсли;
            Результат = Поле(Запись, "target"); Явно = Истина;
        КонецЕсли;
    КонецЦикла;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Если Поле(Правило, "sourceType", "") = Имя Тогда
            Если Явно И Результат <> Поле(Правило, "targetType") Тогда ОшибкаКонтракта("schema.mapping", НСтр("ru='Карта типа противоречит целевому типу правила.'")); КонецЕсли;
            Результат = Поле(Правило, "targetType"); Явно = Истина;
        КонецЕсли;
    КонецЦикла;
    Если СтрНайти(Имя, ".") > 0 И СтрРазделить(Имя, ".")[0] <> СтрРазделить(Результат, ".")[0] Тогда
        ОшибкаКонтракта("schema.kind", НСтр("ru='Соответствие меняет вид объекта метаданных.'"));
    КонецЕсли;
    Возврат Результат;
КонецФункции

Функция ПеренестиОписаниеТиповПакета(Описание, Правила)
    Результат = ЗначениеИзJSON(JSONИзЗначения(Описание));
    Типы = Новый Массив;
    Для Каждого Имя Из Поле(Описание, "types") Цикл Типы.Добавить(ТипПриемникаПоКарте(Имя, Правила)); КонецЦикла;
    Результат.Вставить("types", Типы);
    Возврат Результат;
КонецФункции

Функция ИмяТипаПлатформыПакета(Имя)
    Имена = Новый Соответствие;
    Имена.Вставить("String", "Строка"); Имена.Вставить("Number", "Число"); Имена.Вставить("Boolean", "Булево");
    Имена.Вставить("Date", "Дата"); Имена.Вставить("Undefined", "Неопределено"); Имена.Вставить("Null", "Null");
    Имена.Вставить("UUID", "УникальныйИдентификатор"); Имена.Вставить("Binary", "ДвоичныеДанные");
    Имена.Вставить("Type", "Тип"); Имена.Вставить("TypeDescription", "ОписаниеТипов");
    Имена.Вставить("SystemEnum.ВидДвиженияНакопления", "ВидДвиженияНакопления");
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
        Имя = ТипПриемникаПоКарте(Поле(Узел, "type"), Правила);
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
            Если Описание = Неопределено Тогда ОшибкаКонтракта("schema.enum", НСтр("ru='Перечисление отсутствует в приёмнике.'")); КонецЕсли;
            Менеджер = Перечисления[Описание.Имя];
            Если Вид = "EmptyRef" Тогда Значение = Менеджер.ПустаяСсылка();
            Иначе
                Если Описание.ЗначенияПеречисления.Найти(ЗначениеПеречисления) = Неопределено Тогда ОшибкаКонтракта("schema.enum", НСтр("ru='Значение перечисления отсутствует в приёмнике.'")); КонецЕсли;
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
    Если Поле(ПолеПравила, "export") Или Поле(ПолеПравила, "search", Ложь) Или Поле(ПолеПравила, "write") Тогда Возврат Истина; КонецЕсли;
    Для Каждого Ключ Из Поле(Правило, "matchKeys") Цикл Если Ключ.Найти(Поле(ПолеПравила, "source")) <> Неопределено Тогда Возврат Истина; КонецЕсли; КонецЦикла;
    Возврат Ложь;
КонецФункции

Функция СверитьМетаданныеПакета(Схема, Правила)
    Таблица = ТаблицаТекстаПредпросмотра("ТипИсточника,ПолеИсточника,ТипПриемника,ПолеПриемника,Статус,Причина");
    Ошибки = Новый Соответствие;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Имя = Поле(Правило, "sourceType", "");
        СтрокаКарты = Таблица.Добавить(); СтрокаКарты.ТипИсточника = Имя; СтрокаКарты.ТипПриемника = Поле(Правило, "targetType");
        Попытка
            Если ЭтоИмяКонстанты(Имя) Тогда
                СверитьМетаданныеКонстанты(Схема, Правило, Правила); СтрокаКарты.Статус = НСтр("ru='Совместимо'"); Продолжить;
            КонецЕсли;
            ТипПриемникаПоКарте(Имя, Правила);
            Описание = ОписаниеСсылочногоТипаВыгрузки(СтрокаКарты.ТипПриемника);
            Если СтрРазделить(Имя, ".")[0] <> СтрРазделить(СтрокаКарты.ТипПриемника, ".")[0] Тогда ОшибкаКонтракта("schema.kind", НСтр("ru='Виды исходного и целевого объектов различаются.'")); КонецЕсли;
            ИсходнаяСхема = Неопределено;
            Для Каждого Объект Из Поле(Схема, "objects") Цикл Если Поле(Объект, "name") = Имя Тогда ИсходнаяСхема = Объект; КонецЕсли; КонецЦикла;
            Если ИсходнаяСхема = Неопределено Тогда ОшибкаКонтракта("schema.source", НСтр("ru='Отсутствует схема исходного объекта.'")); КонецЕсли;
            ЦелеваяСхема = СхемаСсылочногоТипа(Описание, Новый Массив);
            Если Поле(ИсходнаяСхема, "hierarchy") <> ЦелеваяСхема["hierarchy"] Тогда ОшибкаКонтракта("schema.hierarchy", НСтр("ru='Виды иерархии различаются.'")); КонецЕсли;
            Для Каждого Владелец Из Поле(ИсходнаяСхема, "ownerTypes") Цикл
                Если ЦелеваяСхема["ownerTypes"].Найти(ТипПриемникаПоКарте(Владелец, Правила)) = Неопределено Тогда ОшибкаКонтракта("schema.owner", НСтр("ru='Тип владельца несовместим с приёмником.'")); КонецЕсли;
            КонецЦикла;
            ЦелиПолей = Новый Соответствие;
            Для Каждого ОписаниеПоля Из Поле(Правило, "fields") Цикл
                СтрокаПоля = Таблица.Добавить(); СтрокаПоля.ТипИсточника = Имя; СтрокаПоля.ТипПриемника = СтрокаКарты.ТипПриемника;
                СтрокаПоля.ПолеИсточника = Поле(ОписаниеПоля, "source"); СтрокаПоля.ПолеПриемника = Поле(ОписаниеПоля, "target");
                Если Не АктивноПолеПравилаПакета(ОписаниеПоля, Правило) Тогда СтрокаПоля.Статус = НСтр("ru='Явно исключено'"); Продолжить; КонецЕсли;
                Попытка
                    Если ЕстьПоле(ЦелиПолей, СтрокаПоля.ПолеПриемника) Тогда ОшибкаКонтракта("schema.field", НСтр("ru='Несколько полей источника направлены в одно поле приёмника.'")); КонецЕсли;
                    ЦелиПолей.Вставить(СтрокаПоля.ПолеПриемника, Истина);
                    ИсходноеПоле = ОписаниеПоляСхемы(ИсходнаяСхема, СтрокаПоля.ПолеИсточника);
                    ЦелевоеПоле = МетаданныеПоляЦели(Описание, СтрокаПоля.ПолеПриемника);
                    ПроверитьСовместимостьТиповПредпросмотра(ПеренестиОписаниеТиповПакета(Поле(ИсходноеПоле, "type"), Правила), КодироватьОписаниеТипов(ЦелевоеПоле.Тип));
                    Если Поле(ОписаниеПоля, "write") И ОписаниеПоляВыгрузки(ЦелевоеПоле, Поле(ИсходноеПоле, "standard"))["readOnly"] Тогда
                        ОшибкаКонтракта("schema.readonly", НСтр("ru='Служебное поле или разделитель нельзя назначить обычной записью.'"));
                    КонецЕсли;
                    СтрокаПоля.Статус = НСтр("ru='Совместимо'");
                Исключение
                    СтрокаПоля.Статус = НСтр("ru='Заблокировано'"); СтрокаПоля.Причина = ОписаниеОшибки(); Ошибки.Вставить(Правило["ruleId"], СтрокаПоля.Причина);
                КонецПопытки;
            КонецЦикла;
            СтрокаКарты.Статус = ?(ЕстьПоле(Ошибки, Правило["ruleId"]), НСтр("ru='Заблокировано'"), НСтр("ru='Совместимо'"));
        Исключение
            СтрокаКарты.Статус = НСтр("ru='Заблокировано'"); СтрокаКарты.Причина = ОписаниеОшибки(); Ошибки.Вставить(Правило["ruleId"], СтрокаКарты.Причина);
        КонецПопытки;
    КонецЦикла;
    Возврат Новый Структура("table,errors", Таблица, Ошибки);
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
    Имя = Имена.Получить(ЗначениеТипа);
    Если Имя <> Неопределено Тогда
        Возврат Имя;
    КонецЕсли;
    ОписаниеМетаданных = Метаданные.НайтиПоТипу(ЗначениеТипа);
    Если ОписаниеМетаданных = Неопределено Тогда
        ОшибкаКонтракта("value", НСтр("ru='Тип значения не поддерживается.'"));
    КонецЕсли;
    ЧастиИмени = СтрРазделить(ОписаниеМетаданных.ПолноеИмя(), ".");
    ВидыСсылок = СтрРазделить("Справочник,Документ,ПланВидовХарактеристик,ПланСчетов,Перечисление", ",");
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
    Если ИмяТипа = "SystemEnum.ВидДвиженияНакопления" Тогда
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
        Если Не СтрПодобнаПоРегулярномуВыражению(Поле(Узел, "type"), "^(Справочник|Документ|ПланВидовХарактеристик|ПланСчетов|Перечисление)\.[^.]+$") Тогда
            ОшибкаКонтракта("value.Ref", НСтр("ru='Неподдерживаемый вид ссылочной зависимости.'"));
        КонецЕсли;
        Если Вид = "Ref" И Поле(Узел, "uuid", "") = "00000000-0000-0000-0000-000000000000" Тогда
            ОшибкаКонтракта("value.Ref", НСтр("ru='Пустая ссылка должна иметь отдельный тип EmptyRef.'"));
        КонецЕсли;
        Если Вид = "Ref" И Лев(Поле(Узел, "type"), 13) = "Перечисление." Тогда
            ОшибкаКонтракта("value.Ref", НСтр("ru='Непустое перечисление передаётся по имени значения тегом Enum.'"));
        КонецЕсли;
        Если ЕстьПоле(Узел, "typedKey") Тогда
            Для Каждого Компонент Из Поле(Узел, "typedKey") Цикл
                ПроверитьСемантикуЗначения(Компонент);
            КонецЦикла;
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
        Возврат ?(Поле(Узел, "name") = "receipt", ВидДвиженияНакопления.Приход, ВидДвиженияНакопления.Расход);
    КонецЕсли;
    // Метаданные и ссылки разрешаются отдельным этапом. UUID источника не ссылка цели.
    Возврат Узел;
КонецФункции

Функция ПрочитатьXMLДерево(Путь, МаксимальныйРазмер)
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
            Если ЕстьПоле(Узел, "predefinedName") Тогда
                Запись.ЗаписатьАтрибут("predefinedName", Поле(Узел, "predefinedName"));
            КонецЕсли;
        ИначеЕсли ЕстьПоле(Узел, "typedKey") Тогда
            Запись.ЗаписатьАтрибут("ruleId", Поле(Узел, "ruleId"));
            Запись.ЗаписатьНачалоЭлемента("Key");
            Для Каждого ЗначениеКлюча Из Поле(Узел, "typedKey") Цикл
                ЗаписатьXMLЗначение(Запись, ЗначениеКлюча);
            КонецЦикла;
            Запись.ЗаписатьКонецЭлемента();
        ИначеЕсли Вид = "Enum" Или Вид = "SystemEnum" Тогда
            Запись.ЗаписатьАтрибут("name", Поле(Узел, "name"));
        КонецЕсли;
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
        ПроверитьФормуXMLУзла(Узел, "type,uuid,ruleId,name,predefinedName");
        Для Каждого Пара Из Узел.attributes Цикл
            Результат.Вставить(Пара.Ключ, Пара.Значение);
        КонецЦикла;
        Если Узел.children.Количество() > 0 Тогда
            Если Вид <> "Ref" Или Узел.children.Количество() <> 1 Или Узел.children[0].name <> "Key" Тогда
                ОшибкаКонтракта("xml.value", НСтр("ru='Неожиданные дочерние элементы.'"));
            КонецЕсли;
            Ключ = Узел.children[0];
            ПроверитьФормуXMLУзла(Ключ, "");
            Компоненты = Новый Массив;
            Для Каждого Компонент Из Ключ.children Цикл
                Компоненты.Добавить(ПрочитатьXMLЗначение(Компонент));
            КонецЦикла;
            Результат.Вставить("typedKey", Компоненты);
        КонецЕсли;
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
    Поля = Новый Массив; Поля.Добавить(Новый Структура("source,target,export,search,write", "Значение", "Значение", Истина, Ложь, Ложь));
    Наборы = Новый Массив; Наборы.Добавить(Новый Структура("role,name,provider,completeness", "constant", "constant", "auto", "complete"));
    Возврат Новый Структура("ruleId,sourceType,targetType,identity,selection,writeMode,uuidMatch,preserveSourceUuid,fields,matchKeys,datasets",
        НРег(Строка(Новый УникальныйИдентификатор)), Имя, Имя, Новый Структура("kind", "constant"), "explicit", "updateOnly", Ложь, Ложь, Поля, Новый Массив, Наборы);
КонецФункции

Процедура ПроверитьПравилоКонстанты(Правило)
    Поля = Поле(Правило, "fields"); Наборы = Поле(Правило, "datasets");
    Если Не ЭтоИмяКонстанты(Поле(Правило, "sourceType", "")) Или Не ЭтоИмяКонстанты(Поле(Правило, "targetType"))
        Или Поле(Поле(Правило, "identity"), "kind") <> "constant" Или Поле(Правило, "uuidMatch") Или Поле(Правило, "preserveSourceUuid")
        Или Поле(Правило, "matchKeys").Количество() <> 0 Или Поля.Количество() <> 1 Или Наборы.Количество() <> 1 Тогда
        ОшибкаКонтракта("constant.rule", НСтр("ru='Для константы нужны отдельная идентичность constant, одно поле Значение и один автоматический набор; UUID и ключи поиска неприменимы.'"));
    КонецЕсли;
    Если Поле(Поля[0], "source") <> "Значение" Или Поле(Поля[0], "target") <> "Значение" Или Поле(Поля[0], "search", Ложь)
        Или Поле(Наборы[0], "role") <> "constant" Или СтрРазделить("auto,query", ",").Найти(Поле(Наборы[0], "provider")) = Неопределено Или Поле(Наборы[0], "completeness") <> "complete"
        Или Поле(Правило, "filters", Новый Массив).Количество() > 0 Или Поле(Наборы[0], "filters", Новый Массив).Количество() > 0
        Или СтрРазделить("explicit,matchOnly", ",").Найти(Поле(Правило, "selection")) = Неопределено Или Поле(Правило, "allowExchangeLoading", Ложь) Тогда
        ОшибкаКонтракта("constant.rule", НСтр("ru='Константа передаёт Значение без отбора и поиска UUID; режим ОбменДанными.Загрузка для констант не поддержан.'"));
    КонецЕсли;
КонецПроцедуры

Функция СнимокКонстантыЗагрузки(Имя)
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
    Если Поле(Операция, "kind", "catalog") = "constant" Тогда Возврат СнимокКонстантыЗагрузки(Поле(Операция.target, "type")); КонецЕсли;
    Возврат СнимокОбъектаЗагрузки(СсылкаНазначенияЗагрузки(Операция.target), Операция.names);
КонецФункции

Процедура ДобавитьКонстантуАвтовыгрузки(Задание, Правило)
    Имя = Поле(Правило, "sourceType"); Описание = ОписаниеКонстантыОбмена(Имя);
    Значение = Константы[Описание.Имя].Получить(); Узел = НормализоватьЗначение(Значение);
    ПоставитьЗависимостьАвтовыгрузки(Задание, Значение, Узел);
    // Учитываем схему перечисления и при пустом значении перечислимого типа.
    Для Каждого ТипЗначения Из Описание.Тип.Типы() Цикл
        МетаданныеТипа = Метаданные.НайтиПоТипу(ТипЗначения);
        Если МетаданныеТипа <> Неопределено И Лев(МетаданныеТипа.ПолноеИмя(), 13) = "Перечисление." Тогда
            Пустое = Перечисления[МетаданныеТипа.Имя].ПустаяСсылка();
            УчестьЗависимостьВыгрузки(Пустое, НормализоватьЗначение(Пустое), Новый Соответствие, Задание.schema);
        КонецЕсли;
    КонецЦикла;
    Запись = Новый ЗаписьXML; Запись.УстановитьСтроку(); Запись.ЗаписатьНачалоЭлемента("Constant");
    Запись.ЗаписатьАтрибут("type", Имя); ЗаписатьXMLЗначение(Запись, Узел); Запись.ЗаписатьКонецЭлемента(); Фрагмент = Запись.Закрыть();
    Байтов = ПолучитьДвоичныеДанныеИзСтроки(Фрагмент).Размер();
    Если Байтов + 512 > Задание.partLimit Тогда ОшибкаКонтракта("constant.size", НСтр("ru='Значение константы превышает предел части пакета.'")); КонецЕсли;
    Если Задание.bufferBytes + Байтов + 512 > Задание.partLimit Тогда СохранитьЧастьАвтовыгрузки(Задание); КонецЕсли;
    Задание.constantBuffer.Добавить(Фрагмент); Задание.constantNames.Добавить(Имя);
    Задание.bufferBytes = Задание.bufferBytes + Байтов; Задание.bufferRecords = Задание.bufferRecords + 1;
КонецПроцедуры

Процедура СверитьМетаданныеКонстанты(Схема, Правило, Правила)
    ПроверитьПравилоКонстанты(Правило); Имя = Поле(Правило, "sourceType"); ТипПриемникаПоКарте(Имя, Правила);
    Для Каждого Другое Из Поле(Правила, "objects") Цикл
        Если Поле(Другое, "ruleId") <> Поле(Правило, "ruleId") И Поле(Другое, "targetType") = Поле(Правило, "targetType") Тогда
            ОшибкаКонтракта("constant.target", НСтр("ru='Несколько правил направлены в одну константу. Однозначно задайте целевое значение.'"));
        КонецЕсли;
    КонецЦикла;
    Целевая = СхемаКонстантыОбмена(Поле(Правило, "targetType")); Найдено = Ложь;
    Для Каждого Исходная Из Поле(Схема, "objects") Цикл
        Если Поле(Исходная, "name") <> Имя Тогда Продолжить; КонецЕсли;
        Найдено = Истина;
        Если Поле(Исходная, "kind") <> "Constant" Тогда ОшибкаКонтракта("constant.kind", НСтр("ru='Исходная схема не описывает константу.'")); КонецЕсли;
        ПроверитьСовместимостьТиповПредпросмотра(ПеренестиОписаниеТиповПакета(Поле(ОписаниеПоляСхемы(Исходная, "Значение"), "type"), Правила), Целевая.fields[0].type);
    КонецЦикла;
    Если Не Найдено Тогда ОшибкаКонтракта("constant.schema", НСтр("ru='В пакете нет схемы константы.'")); КонецЕсли;
КонецПроцедуры

Процедура ДобавитьПредпросмотрКонстант(Основание, Разрешенные, Таблица, Различия)
    Для Каждого Запись Из Основание.constants Цикл
        Правило = Запись.rule; СтрокаДанных = Таблица.Добавить(); СтрокаДанных.Роль = НСтр("ru='Константа'");
        СтрокаДанных.ТипИсточника = Поле(Правило, "sourceType"); СтрокаДанных.ТипПриемника = Поле(Правило, "targetType");
        СтрокаДанных.Статус = НСтр("ru='Метаданные'"); СтрокаДанных.ИсходныеДанные = JSONИзЗначения(Запись.fields);
        Различие = Различия.Добавить(); Различие.ТипИсточника = СтрокаДанных.ТипИсточника; Различие.Поле = "Значение";
        Различие.Будет = JSONИзЗначения(Поле(Запись.fields, "Значение"));
        Попытка
            Если Не ПустаяСтрока(Запись.reason) Тогда ВызватьИсключение Запись.reason; КонецЕсли;
            До = СнимокКонстантыЗагрузки(Поле(Правило, "targetType")); Различие.Было = JSONИзЗначения(Поле(До.fields, "Значение"));
            Если Поле(Правило, "selection") = "matchOnly" Или СтрРазделить("skip,matchOnly,createOnly", ",").Найти(Поле(Правило, "writeMode")) <> Неопределено Тогда
                СтрокаДанных.Действие = НСтр("ru='Пропустить'");
            Иначе
                После = ПоляНазначенияКонстанты(Запись.fields, Правило, Основание.rules, Разрешенные, До);
                СтрокаДанных.Действие = ?(После.Количество() = 0, НСтр("ru='Без изменений'"), НСтр("ru='Изменить значение'"));
                Если После.Количество() > 0 Тогда Различие.Будет = JSONИзЗначения(Поле(После, "Значение")); КонецЕсли;
            КонецЕсли;
            Различие.Решение = СтрокаДанных.Действие;
        Исключение СтрокаДанных.Действие = НСтр("ru='Заблокировано'"); СтрокаДанных.Причина = ОписаниеОшибки(); Различие.Решение = СтрокаДанных.Причина; КонецПопытки;
    КонецЦикла;
КонецПроцедуры

Процедура ДобавитьКонстантыВПлан(План, Основание, Разрешенные)
    Для Каждого Запись Из Основание.constants Цикл
        Правило = Запись.rule; Имя = Поле(Правило, "sourceType"); Имена = Новый Массив; Имена.Добавить("Значение");
        Операция = Новый Структура("kind,key,source,target,rule,sourceFields,action,reason,before,after,names,dependencies,isGroup,matchMethod",
            "constant", "constant:" + Имя, Новый Структура("type", Имя), Новый Структура("type", Поле(Правило, "targetType")), Правило, Запись.fields,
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
    ИмяОбъекта = Поле(Правило, "targetType"); ИмяПоля = Имя; Роль = Поле(Набор, "role");
    Если Шапка Тогда
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл Если Поле(ПолеПравила, "source") = Имя Тогда ИмяПоля = Поле(ПолеПравила, "target"); КонецЕсли; КонецЦикла;
    КонецЕсли;
    Если Роль = "registerSet" Тогда ИмяОбъекта = ТипПриемникаПоКарте(Поле(Набор, "objectType", Поле(Набор, "name")), Задание.rules); КонецЕсли;
    Если ЕстьПоле(Задание.rules, "targetSchema") Тогда
        Схема = Неопределено;
        Для Каждого Описание Из Поле(Поле(Задание.rules, "targetSchema"), "objects") Цикл Если Поле(Описание, "name") = ИмяОбъекта Тогда Схема = Описание; КонецЕсли; КонецЦикла;
        Если Схема = Неопределено Тогда ОшибкаКонтракта("query.schema", НСтр("ru='Целевой контракт набора отсутствует в импортированной схеме.'")); КонецЕсли;
    Иначе Схема = ОписаниеОбъектаСхемыЦели(ИмяОбъекта); КонецЕсли;
    Если Роль = "tablePart" Тогда
        Для Каждого Часть Из Поле(Схема, "tableParts") Цикл
            Если Поле(Часть, "name") <> Поле(Набор, "name") Тогда Продолжить; КонецЕсли;
            Для Каждого ОписаниеПоля Из Поле(Часть, "fields") Цикл Если Поле(ОписаниеПоля, "name") = ИмяПоля Тогда Возврат Поле(ОписаниеПоля, "type"); КонецЕсли; КонецЦикла;
        КонецЦикла;
        ОшибкаКонтракта("query.tablepart", НСтр("ru='Поле табличной части отсутствует в целевом контракте.'"));
    КонецЕсли;
    Возврат Поле(ОписаниеПоляСхемы(Схема, ИмяПоля), "type");
КонецФункции

Процедура ПроверитьЗначениеКонтрактаПровайдера(Узел, ОписаниеТипов, Правила)
    Вид = Поле(Узел, "kind"); ИмяТипа = Вид;
    Если Вид = "SystemEnum" Тогда ИмяТипа = Поле(Узел, "type"); КонецЕсли;
    Если Вид = "Ref" Или Вид = "EmptyRef" Или Вид = "Enum" Тогда ИмяТипа = ТипПриемникаПоКарте(Поле(Узел, "type"), Правила); КонецЕсли;
    Если Поле(ОписаниеТипов, "types").Найти(ИмяТипа) = Неопределено Тогда ОшибкаКонтракта("query.value.type", НСтр("ru='Значение результата не соответствует типу целевого поля.'")); КонецЕсли;
    Если СтрРазделить("Ref,EmptyRef,Enum", ",").Найти(Вид) <> Неопределено Тогда Возврат; КонецЕсли;
    Значение = ЗначениеПараметраИсточника(Узел); Копия = ЗначениеИзJSON(JSONИзЗначения(ОписаниеТипов));
    Копия.Вставить("types", МассивИзОдногоЗначения(ИмяТипа)); ТипСОграничениями = ЗначениеПараметраИсточника(Новый Структура("kind,description", "TypeDescription", Копия));
    ПроверитьЗначениеПоляЦели(Новый Структура("Тип", ТипСОграничениями), Значение);
КонецПроцедуры

Процедура ПроверитьКолонкиРезультатаПровайдера(РезультатПровайдера, Набор, Правило)
    Нужные = Новый Соответствие;
    Для Каждого Пара Из Поле(Набор, "columnMappings", Новый Соответствие) Цикл Нужные.Вставить(Пара.Ключ, Истина); КонецЦикла;
    Для Каждого ИмяНастройки Из СтрРазделить("identityColumns,ownerKeyColumns", ",") Цикл
        Для Каждого Имя Из Поле(Набор, ИмяНастройки, Новый Массив) Цикл Нужные.Вставить(Имя, Истина); КонецЦикла;
    КонецЦикла;
    Для Каждого Пара Из Поле(Набор, "referenceMappings", Новый Соответствие) Цикл
        Для Каждого Имя Из Поле(Пара.Значение, "columns") Цикл Нужные.Вставить(Имя, Истина); КонецЦикла;
    КонецЦикла;
    Порядок = Поле(Набор, "orderColumn", ""); Если Не ПустаяСтрока(Порядок) Тогда Нужные.Вставить(Порядок, Истина); КонецЕсли;
    Роль = Поле(Набор, "role");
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
    Если Роль = "tablePart" Или Роль = "registerSet" Тогда
        ДлинаКлюча = ?(Поле(Поле(Правило, "identity"), "kind") = "virtual", Поле(Поле(Правило, "identity"), "columns").Количество(), 1);
        Если Поле(Набор, "ownerKeyColumns", Новый Массив).Количество() <> ДлинаКлюча Тогда ОшибкаКонтракта("query.owner", НСтр("ru='Колонки владельца не соответствуют полному ключу шапки.'")); КонецЕсли;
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
    Данные = ЗначениеИзJSON(ПрочитатьТекстФайла(Путь, ЛимитыФормата().jsonBytes));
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
        1, НРег(Строка(Новый УникальныйИдентификатор)), 1, Источник, Приемник, Новый Массив, Новый Массив);
    ПроверитьКонтракт("rules", Правила);
    Возврат Правила;
КонецФункции

Процедура ПроверитьНаправление(Данные, Источник, Приемник) Экспорт
    Если Поле(Данные, "sourceParticipantId") <> Источник Или Поле(Данные, "targetParticipantId") <> Приемник Тогда
        ОшибкаКонтракта("participants", НСтр("ru='Файл относится к другой паре участников или другому направлению.'"));
    КонецЕсли;
КонецПроцедуры

Функция СписокСправочниковВыгрузки() Экспорт
    Список = Новый СписокЗначений;
    Для Каждого Описание Из Метаданные.Справочники Цикл
        Список.Добавить(Описание.ПолноеИмя(), Описание.Синоним + " (" + Описание.Имя + ")");
    КонецЦикла;
    Список.СортироватьПоПредставлению();
    Возврат Список;
КонецФункции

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

Функция ВыбранныеПоляВыгрузки(Описание, Настройки)
    Результат = Новый Массив;
    Найденные = Новый Соответствие;
    Для Каждого Настройка Из Настройки Цикл
        Стандартное = НайтиСтандартноеПолеВыгрузки(Описание, Настройка.Имя);
        Реквизит = Описание.Реквизиты.Найти(Настройка.Имя);
        Если Реквизит = Неопределено Тогда
            Реквизит = НайтиОбщееПолеВыгрузки(Описание, Настройка.Имя);
        КонецЕсли;
        Если Стандартное = Неопределено И Реквизит = Неопределено Тогда
            ОшибкаКонтракта("export.fields", НСтр("ru='Поле отсутствует в выбранном справочнике. Обновите список полей.'"));
        КонецЕсли;
        ДобавитьУникальныйКлюч(Найденные, НРег(Настройка.Имя), "export.fields");
        Если Стандартное <> Неопределено Или Настройка.Выгружать Или Настройка.Искать Тогда
            Если Настройка.Записывать И Не Настройка.Выгружать И Стандартное = Неопределено Тогда
                ОшибкаКонтракта("export.fields", НСтр("ru='Записываемое поле нужно включить в выгрузку.'"));
            КонецЕсли;
            Результат.Добавить(Новый Структура("metadata,standard,search,write", ?(Стандартное <> Неопределено, Стандартное, Реквизит),
                Стандартное <> Неопределено, Настройка.Искать, Настройка.Записывать));
        ИначеЕсли Настройка.Записывать Тогда
            ОшибкаКонтракта("export.fields", НСтр("ru='Записываемое поле нужно включить в выгрузку.'"));
        КонецЕсли;
    КонецЦикла;
    Для Каждого Стандартное Из Описание.СтандартныеРеквизиты Цикл
        Если ПрименимоСтандартноеПолеВыгрузки(Описание, Стандартное.Имя) И Не ЕстьПоле(Найденные, НРег(Стандартное.Имя)) Тогда
            Результат.Добавить(Новый Структура("metadata,standard,search,write", Стандартное, Истина, Ложь, Ложь));
        КонецЕсли;
    КонецЦикла;
    Возврат Результат;
КонецФункции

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
    Возврат Новый Структура("name,type,standard,readOnly,required", ПолеМетаданных.Имя,
        КодироватьОписаниеТипов(ПолеМетаданных.Тип), Стандартное, ТолькоЧтение,
        ПолеМетаданных.ПроверкаЗаполнения = ПроверкаЗаполнения.ВыдаватьОшибку);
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

Функция СхемаВыбранногоСправочника(ПолноеИмя, Настройки, Участник) Экспорт
    Описание = НайтиСправочникВыгрузки(ПолноеИмя);
    Поля = ВыбранныеПоляВыгрузки(Описание, Настройки);
    Схема = Новый Структура("formatVersion,participantId,configuration,objects", 1, Участник, СведенияОКонфигурацииВыгрузки(), Новый Массив);
    Схема.objects.Добавить(ОписаниеСправочникаВыгрузки(Описание, Поля));
    ПроверитьКонтракт("metadata", Схема);
    Возврат Схема;
КонецФункции

Функция ЗапросСсылокСправочника(Описание, Ограничение = 0)
    // Имя получено из коллекции метаданных, пользовательский текст не подставляется.
    Запрос = Новый Запрос;
    Запрос.Текст = "ВЫБРАТЬ " + ?(Ограничение > 0, "ПЕРВЫЕ " + Формат(Ограничение, "ЧГ=0") + " ", "")
        + "Данные.Ссылка ИЗ " + Описание.ПолноеИмя() + " КАК Данные УПОРЯДОЧИТЬ ПО Данные.Ссылка";
    Возврат Запрос;
КонецФункции

Функция ПредпросмотрСправочника(ПолноеИмя, Настройки) Экспорт
    Описание = НайтиСправочникВыгрузки(ПолноеИмя);
    Поля = ВыбранныеПоляВыгрузки(Описание, Настройки);
    Выборка = ЗапросСсылокСправочника(Описание, 20).Выполнить().Выбрать();
    Результат = Новый Массив;
    Пока Выборка.Следующий() Цикл
        Данные = Выборка.Ссылка.ПолучитьОбъект();
        Если Данные = Неопределено Тогда
            ОшибкаКонтракта("export.preview", НСтр("ru='Объект исчез во время чтения. Повторите выборку.'"));
        КонецЕсли;
        ПоляСтроки = Новый Соответствие;
        Для Каждого ПолеДанных Из Поля Цикл
            ПоляСтроки.Вставить(ПолеДанных.metadata.Имя, НормализоватьЗначение(Данные[ПолеДанных.metadata.Имя]));
        КонецЦикла;
        Результат.Добавить(ПоляСтроки);
    КонецЦикла;
    Возврат JSONИзЗначения(Результат);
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
КонецПроцедуры

Процедура ЗаписатьИдентичностьПровайдераXML(Запись, Идентичность)
    Узел = ЗначениеИзJSON(JSONИзЗначения(Идентичность)); Узел.Вставить("kind", "Ref"); ЗаписатьXMLЗначение(Запись, Узел);
КонецПроцедуры

Функция XMLОбъектаПровайдера(Объект)
    Запись = Новый ЗаписьXML; Запись.УстановитьСтроку(); Запись.ЗаписатьНачалоЭлемента("Object"); Запись.ЗаписатьАтрибут("type", Поле(Объект, "type")); Запись.ЗаписатьАтрибут("ruleId", Поле(Объект, "ruleId"));
    Запись.ЗаписатьНачалоЭлемента("Identity"); ЗаписатьИдентичностьПровайдераXML(Запись, Поле(Объект, "id")); Запись.ЗаписатьКонецЭлемента();
    Запись.ЗаписатьНачалоЭлемента("Fields"); ЗаписатьПоляВыгрузкиXML(Запись, Поле(Объект, "fields")); Запись.ЗаписатьКонецЭлемента();
    Запись.ЗаписатьНачалоЭлемента("TableParts");
    Для Каждого Часть Из Поле(Объект, "tableParts") Цикл
        Запись.ЗаписатьНачалоЭлемента("TablePart"); Запись.ЗаписатьАтрибут("name", Поле(Часть, "name")); Запись.ЗаписатьАтрибут("complete", ?(Поле(Часть, "complete"), "true", "false"));
        ЗаписатьСтрокиПровайдераXML(Запись, Поле(Часть, "rows"), Ложь); Запись.ЗаписатьКонецЭлемента();
    КонецЦикла;
    Запись.ЗаписатьКонецЭлемента(); Запись.ЗаписатьНачалоЭлемента("RegisterSetIds");
    Для Каждого ИД Из Поле(Объект, "registerSetIds") Цикл Запись.ЗаписатьНачалоЭлемента("Set"); Запись.ЗаписатьАтрибут("id", ИД); Запись.ЗаписатьКонецЭлемента(); КонецЦикла;
    Запись.ЗаписатьКонецЭлемента(); Запись.ЗаписатьКонецЭлемента(); Возврат Запись.Закрыть();
КонецФункции

Процедура ЗаписатьСтрокиПровайдераXML(Запись, Строки, Регистр)
    Запись.ЗаписатьНачалоЭлемента("Rows");
    Для Каждого СтрокаДанных Из Строки Цикл
        Запись.ЗаписатьНачалоЭлемента("Row"); Если Регистр Тогда Запись.ЗаписатьНачалоЭлемента("Fields"); КонецЕсли;
        ЗаписатьПоляВыгрузкиXML(Запись, СтрокаДанных);
        Если Регистр Тогда Запись.ЗаписатьКонецЭлемента(); КонецЕсли; Запись.ЗаписатьКонецЭлемента();
    КонецЦикла;
    Запись.ЗаписатьКонецЭлемента();
КонецПроцедуры

Функция ПолнотаНабораПровайдера(Набор)
    Возврат Поле(Набор, "completeness") = "complete" Или (Поле(Набор, "completeness") = "requiresConfirmation" И Поле(Набор, "confirmedComplete", Ложь));
КонецФункции

Функция ПрочитатьОтдельныйНаборПровайдера(Задание, Правило, Набор, РезультатПровайдера)
    Роль = Поле(Набор, "role"); Выборка = РезультатПровайдера.Выбрать(); Количество = 0;
    Пока Выборка.Следующий() Цикл
        Количество = Количество + 1;
        Если Роль = "constant" Тогда
            Если Количество > 1 Тогда ОшибкаКонтракта("query.constant", НСтр("ru='Запрос значения константы должен вернуть ровно одну строку.'")); КонецЕсли;
            Поля = ПоляСтрокиПровайдера(Выборка, РезультатПровайдера, Набор, Правило, Задание, Истина);
            Если Не ЕстьПоле(Поля, "Значение") Тогда ОшибкаКонтракта("query.constant", НСтр("ru='Не передано единственное значение константы.'")); КонецЕсли;
            Запись = Новый ЗаписьXML; Запись.УстановитьСтроку(); Запись.ЗаписатьНачалоЭлемента("Constant"); Запись.ЗаписатьАтрибут("type", Поле(Правило, "sourceType")); ЗаписатьXMLЗначение(Запись, Поле(Поля, "Значение")); Запись.ЗаписатьКонецЭлемента();
            ДобавитьФрагментПровайдера(Задание, "constant", Запись.Закрыть()); Задание.constantNames.Добавить(Поле(Правило, "sourceType"));
        ИначеЕсли Роль = "independentRegister" Тогда
            Поля = ПоляСтрокиПровайдера(Выборка, РезультатПровайдера, Набор, Правило, Задание); Ключ = Новый Соответствие;
            СхемаРегистра = Неопределено;
            Для Каждого Описание Из Задание.schema.objects Цикл Если Поле(Описание, "name") = Поле(Правило, "sourceType") Тогда СхемаРегистра = Описание; КонецЕсли; КонецЦикла;
            Если СхемаРегистра = Неопределено Тогда ОшибкаКонтракта("query.register.schema", НСтр("ru='Не описана схема независимого регистра.'")); КонецЕсли;
            КлючевыеПоля = Поле(СхемаРегистра, "keyFields"); КолонкиКлюча = Новый Массив;
            Для Каждого КолонкаКлюча Из Поле(Набор, "identityColumns", Новый Массив) Цикл КолонкиКлюча.Добавить(Поле(Поле(Набор, "columnMappings", Новый Соответствие), КолонкаКлюча, КолонкаКлюча)); КонецЦикла;
            Если КолонкиКлюча.Количество() <> КлючевыеПоля.Количество() Тогда ОшибкаКонтракта("query.register.key", НСтр("ru='Нужен полный платформенный ключ независимого регистра.'")); КонецЕсли;
            Для Каждого ИмяКлюча Из КлючевыеПоля Цикл Если КолонкиКлюча.Найти(ИмяКлюча) = Неопределено Тогда ОшибкаКонтракта("query.register.key", НСтр("ru='Пропущено поле полного ключа независимого регистра.'")); КонецЕсли; КонецЦикла;
            Для Каждого Имя Из КолонкиКлюча Цикл
                Если Не ЕстьПоле(Поля, Имя) Тогда ОшибкаКонтракта("query.register.key", НСтр("ru='Не передано поле полного ключа независимого регистра.'")); КонецЕсли; Ключ.Вставить(Имя, Поле(Поля, Имя));
            КонецЦикла;
            Если Ключ.Количество() = 0 Тогда ОшибкаКонтракта("query.register.key", НСтр("ru='Нужен полный ключ независимого регистра.'")); КонецЕсли;
            ДобавитьУникальныйКлюч(Задание.querySeen, Поле(Правило, "sourceType") + КаноническийКлюч(Ключ), "query.register.duplicate");
            Запись = Новый ЗаписьXML; Запись.УстановитьСтроку(); Запись.ЗаписатьНачалоЭлемента("Record"); Запись.ЗаписатьАтрибут("type", Поле(Правило, "sourceType"));
            Запись.ЗаписатьНачалоЭлемента("Key"); ЗаписатьПоляВыгрузкиXML(Запись, Ключ); Запись.ЗаписатьКонецЭлемента(); Запись.ЗаписатьНачалоЭлемента("Fields"); ЗаписатьПоляВыгрузкиXML(Запись, Поля); Запись.ЗаписатьКонецЭлемента(); Запись.ЗаписатьКонецЭлемента();
            ДобавитьФрагментПровайдера(Задание, "independent", Запись.Закрыть());
        ИначеЕсли Роль = "tablePart" Или Роль = "registerSet" Тогда
            Владелец = ИдентичностьСтрокиПровайдера(Выборка, Правило, Поле(Набор, "ownerKeyColumns", Новый Массив)); КлючВладельца = КлючСсылкиСопоставления(Владелец);
            Если Не ЕстьПоле(Задание.queryHeaders, КлючВладельца) Тогда ОшибкаКонтракта("query.orphan", НСтр("ru='Строка дочернего набора не имеет единственной передаваемой шапки.'")); КонецЕсли;
            КлючНабора = КлючВладельца + ":" + Поле(Набор, "name"); Строки = Задание.queryChildren.Получить(КлючНабора);
            Если Строки = Неопределено Тогда Строки = Новый ТаблицаЗначений; Строки.Колонки.Добавить("Порядок"); Строки.Колонки.Добавить("Путь"); Задание.queryChildren.Вставить(КлючНабора, Строки); КонецЕсли;
            ИмяПорядка = Поле(Набор, "orderColumn", ""); Порядок = ?(ПустаяСтрока(ИмяПорядка), Строки.Количество() + 1, Выборка[ИмяПорядка]);
            Если ТипЗнч(Порядок) <> Тип("Число") Или Порядок < 1 Или Порядок <> Цел(Порядок) Тогда ОшибкаКонтракта("query.order", НСтр("ru='Порядок строки должен быть положительным целым числом.'")); КонецЕсли;
            Если Строки.Найти(Порядок, "Порядок") <> Неопределено Тогда ОшибкаКонтракта("query.order", НСтр("ru='Номера строк одного владельца повторяются.'")); КонецЕсли;
            Поля = ПоляСтрокиПровайдера(Выборка, РезультатПровайдера, Набор, Правило, Задание);
            Путь = Задание.directory + "/rows/row-" + Строка(Новый УникальныйИдентификатор) + ".json"; ЗаписатьСтрокуПровайдераВХранилище(Задание, Путь, Поля);
            СтрокаИндекса = Строки.Добавить(); СтрокаИндекса.Порядок = Порядок; СтрокаИндекса.Путь = Путь;
        Иначе ОшибкаКонтракта("query.role", НСтр("ru='Неизвестная роль пользовательского набора.'")); КонецЕсли;
    КонецЦикла;
    Если Роль = "constant" И Количество <> 1 Тогда ОшибкаКонтракта("query.constant", НСтр("ru='Запрос значения константы должен вернуть ровно одну строку.'")); КонецЕсли;
    Возврат Количество;
КонецФункции

Процедура ЗаписатьСтрокуПровайдераВХранилище(Задание, Путь, Данные)
    Текст = JSONИзЗначения(Данные); Байтов = ПолучитьДвоичныеДанныеИзСтроки(Текст).Размер();
    Если Байтов > Задание.partLimit Тогда ОшибкаКонтракта("query.row.size", НСтр("ru='Одна строка провайдера превышает предел части.'")); КонецЕсли;
    Задание.querySpoolBytes = Задание.querySpoolBytes + Байтов + 128;
    Если Задание.querySpoolBytes > ЛимитыФормата().totalBytes Тогда ОшибкаКонтракта("query.spool.size", НСтр("ru='Промежуточные строки и индекс провайдера превышают общий лимит.'")); КонецЕсли;
    ЗаписатьНовыйТекстФайла(Путь, Текст);
КонецПроцедуры

Процедура ПроверитьПривязкиКолонокПровайдера(Набор)
    Цели = Новый Соответствие;
    Для Каждого Пара Из Поле(Набор, "columnMappings", Новый Соответствие) Цикл ДобавитьУникальныйКлюч(Цели, Пара.Значение, "query.columns.duplicate"); КонецЦикла;
    Для Каждого Пара Из Поле(Набор, "referenceMappings", Новый Соответствие) Цикл ДобавитьУникальныйКлюч(Цели, Пара.Ключ, "query.columns.duplicate"); КонецЦикла;
    Если СтрРазделить("tablePart,registerSet,independentRegister", ",").Найти(Поле(Набор, "role")) <> Неопределено И Цели.Количество() = 0 Тогда
        ОшибкаКонтракта("query.columns", НСтр("ru='Для отдельного набора нужны явные привязки колонок к полям.'"));
    КонецЕсли;
КонецПроцедуры

Процедура ДополнитьДочерниеНаборыПровайдера(Задание, КлючВладельца, Объект, Правило)
    Для Каждого Набор Из Поле(Правило, "datasets") Цикл
        Роль = Поле(Набор, "role"); Если Поле(Набор, "completeness") = "absent" Или СтрРазделить("tablePart,registerSet", ",").Найти(Роль) = Неопределено Тогда Продолжить; КонецЕсли;
        Строки = Новый Массив; ИндексСтрок = Задание.queryChildren.Получить(КлючВладельца + ":" + Поле(Набор, "name")); Байтов = 0;
        Если ИндексСтрок <> Неопределено Тогда
            ИндексСтрок.Сортировать("Порядок");
            Для Каждого ЗаписьСтроки Из ИндексСтрок Цикл
                ФайлСтроки = Новый Файл(ЗаписьСтроки.Путь); Байтов = Байтов + ФайлСтроки.Размер();
                Если Байтов > Задание.partLimit Тогда ОшибкаКонтракта("query.dataset.size", НСтр("ru='Один дочерний набор превышает предел части.'")); КонецЕсли;
                Строки.Добавить(ЗначениеИзJSON(ПрочитатьТекстФайла(ЗаписьСтроки.Путь, Задание.partLimit)));
            КонецЦикла;
        КонецЕсли;
        Если Роль = "tablePart" Тогда Поле(Объект, "tableParts").Добавить(Новый Структура("name,complete,rows", Поле(Набор, "name"), ПолнотаНабораПровайдера(Набор), Строки));
        Иначе
            Идентификатор = ХешЗначенияЗагрузки(Новый Структура("owner,dataset", Поле(Объект, "id"), Поле(Набор, "name"))); ТипРегистра = Поле(Набор, "objectType", Поле(Набор, "name"));
            Если Лев(Поле(Поле(Объект, "id"), "type"), 9) <> "Документ." Тогда ОшибкаКонтракта("query.register.owner", НСтр("ru='Владелец набора регистра должен быть документом.'")); КонецЕсли;
            Запись = Новый ЗаписьXML; Запись.УстановитьСтроку(); Запись.ЗаписатьНачалоЭлемента("RegisterSet"); Запись.ЗаписатьАтрибут("id", Идентификатор); Запись.ЗаписатьАтрибут("type", ТипРегистра); Запись.ЗаписатьАтрибут("complete", ?(ПолнотаНабораПровайдера(Набор), "true", "false"));
            Запись.ЗаписатьНачалоЭлемента("Owner"); ЗаписатьИдентичностьПровайдераXML(Запись, Поле(Объект, "id")); Запись.ЗаписатьКонецЭлемента(); ЗаписатьСтрокиПровайдераXML(Запись, Строки, Истина); Запись.ЗаписатьКонецЭлемента();
            ДобавитьФрагментПровайдера(Задание, "register", Запись.Закрыть()); Поле(Объект, "registerSetIds").Добавить(Идентификатор);
        КонецЕсли;
    КонецЦикла;
КонецПроцедуры

Функция ВерсияОбработки() Экспорт
    Возврат "0.8.0";
КонецФункции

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

Функция ПрочитатьТекстФайла(Путь, МаксимальныйРазмер)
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
    Возврат Текст;
КонецФункции

Процедура ЗаписатьНовыйТекстФайла(Путь, Текст)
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
    Хеш = Новый ХешированиеДанных(ХешФункция.SHA256);
    Хеш.ДобавитьФайл(Путь);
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
    Запись = Новый ЗаписьJSON;
    Запись.УстановитьСтроку();
    ЗаписатьJSON(Запись, Значение);
    Возврат Запись.Закрыть();
КонецФункции

Процедура ПроверитьЧислаJSON(Текст)
    // Вне строк допустимы только небольшие управляющие целые числа.
    // Переносимые числа данных всегда представлены типизированной строкой.
    ВСтроке = Ложь;
    Экранирование = Ложь;
    Индекс = 1;
    Пока Индекс <= СтрДлина(Текст) Цикл
        СимволТекста = Сред(Текст, Индекс, 1);
        Если ВСтроке Тогда
            Если Экранирование Тогда
                Экранирование = Ложь;
            ИначеЕсли СимволТекста = "\" Тогда
                Экранирование = Истина;
            ИначеЕсли СимволТекста = """" Тогда
                ВСтроке = Ложь;
            КонецЕсли;
        ИначеЕсли СимволТекста = """" Тогда
            ВСтроке = Истина;
        ИначеЕсли СтрНайти("-0123456789", СимволТекста) > 0 Тогда
            Начало = Индекс;
            Пока Индекс <= СтрДлина(Текст) И СтрНайти(",]} " + Символы.ПС + Символы.ВК + Символы.Таб, Сред(Текст, Индекс, 1)) = 0 Цикл
                Индекс = Индекс + 1;
            КонецЦикла;
            Токен = Сред(Текст, Начало, Индекс - Начало);
            Если Не СтрПодобнаПоРегулярномуВыражению(Токен, "^(0|[1-9][0-9]{0,9})$") Тогда
                ОшибкаКонтракта("json", НСтр("ru='Числа данных должны передаваться типизированными строками; управляющее число недопустимо.'"));
            КонецЕсли;
            Если Число(Токен) > 2147483647 Тогда
                ОшибкаКонтракта("json", НСтр("ru='Управляющее число вне диапазона.'"));
            КонецЕсли;
            Продолжить;
        КонецЕсли;
        Индекс = Индекс + 1;
    КонецЦикла;
КонецПроцедуры

Функция ЗначениеИзJSON(Текст) Экспорт
    Если СтрДлина(Текст) > ЛимитыФормата().jsonBytes Тогда
        ОшибкаКонтракта("json", НСтр("ru='Превышен допустимый размер JSON.'"));
    КонецЕсли;
    ПроверитьЧислаJSON(Текст);
    Чтение = Новый ЧтениеJSON;
    Стек = Новый Массив;
    Попытка
        Чтение.УстановитьСтроку(Текст);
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
            ИначеЕсли Вид = ТипЗначенияJSON.Комментарий Тогда
                ОшибкаКонтракта("json", НСтр("ru='Комментарии в файлах обмена запрещены.'"));
            КонецЕсли;
        КонецЦикла;
        Чтение.Закрыть();
        Чтение.УстановитьСтроку(Текст);
        Значение = ПрочитатьJSON(Чтение, Истина);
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
        ПроверитьФормуXMLУзла(Запись, "type");
        ПроверитьДочерниеXML(Запись, "Key,Fields");
        Результат.independentRecords.Добавить(Новый Структура("type,key,fields", Поле(Запись.attributes, "type"),
            ПрочитатьПоляXML(ЕдинственныйXML(Запись, "Key")), ПрочитатьПоляXML(ЕдинственныйXML(Запись, "Fields"))));
    КонецЦикла;
    КонстантыДанных = ЕдинственныйXML(Корень, "Constants");
    ПроверитьФормуXMLУзла(КонстантыДанных, "");
    ПроверитьДочерниеXML(КонстантыДанных, "Constant");
    Для Каждого Константа Из КонстантыДанных.children Цикл
        ПроверитьФормуXMLУзла(Константа, "type");
        Если Константа.children.Количество() <> 1 Тогда
            ОшибкаКонтракта("data.constant", НСтр("ru='Нет единственного значения константы.'"));
        КонецЕсли;
        Результат.constants.Добавить(Новый Структура("type,value", Поле(Константа.attributes, "type"), ПрочитатьXMLЗначение(Константа.children[0])));
    КонецЦикла;
    ПроверитьКонтракт("data", Результат);
    Возврат Результат;
КонецФункции

Функция ПроверитьПакет(Путь, Источник, Приемник) Экспорт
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
            Архив.Извлечь(Элемент, РабочийКаталог, РежимВосстановленияПутейФайлаАрхива.НеВосстанавливать);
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
        ЧислоОбъектов = 0;
        ЧислоНаборов = 0;
        Для Каждого Пара Из Пути Цикл
            Если ДопустимоеИмяЧасти(Пара.Ключ) Тогда
                Часть = ПрочитатьЧастьДанных(Пара.Значение);
                Для Каждого Объект Из Часть.objects Цикл
                    ДобавитьУникальныйКлюч(КлючиОбъектов, КаноническийКлюч(Поле(Объект, "id")), "data.objects");
                КонецЦикла;
                Для Каждого Набор Из Часть.registerSets Цикл
                    ДобавитьУникальныйКлюч(КлючиНаборов, Поле(Набор, "id"), "data.registerSets");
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
    Если ЕстьПоле(Идентичность, "typedKey") Тогда
        Если Поле(Поле(Правило, "identity"), "kind") <> "virtual" Или Поле(Идентичность, "ruleId") <> Поле(Правило, "ruleId")
            Или Поле(Идентичность, "typedKey").Количество() <> Поле(Поле(Правило, "identity"), "columns").Количество() Тогда
            ОшибкаКонтракта("match.identity", НСтр("ru='Виртуальная идентичность не соответствует правилу.'"));
        КонецЕсли;
    КонецЕсли;
    Если ПустаяСтрока(ПредопределенноеИмя) И Поле(Поле(Поля, "Предопределенный"), "value", Ложь) = Истина Тогда
        ОшибкаКонтракта("match.predefined", НСтр("ru='Предопределённый объект должен содержать машинное имя определения.'"));
    КонецЕсли;
    Возврат Новый Структура("identity,fields,role,rule,targetType,predefinedName,status,reason,target,method,candidates,manual,keyDependencies,uuidTarget,keyRequests,keyEvidence,uuidTraits",
        Идентичность, Поля, Роль, Правило, Поле(Правило, "targetType"), ПредопределенноеИмя,
        "pending", "", Неопределено, "", Новый Массив, "", Новый Массив, Неопределено, Новый Массив, Новый Массив, Неопределено);
КонецФункции

Функция ПризнакиСсылкиПакета(Ссылка)
    Описание = ОписаниеСсылочногоТипаВыгрузки(ОписаниеТипаВКонтракте(ТипЗнч(Ссылка)));
    Возврат Новый Структура("reference,predefined,group", Ссылка,
        ?(Лев(Описание.ПолноеИмя(), 9) = "Документ.", "", Ссылка.ИмяПредопределенныхДанных),
        ?(ПрименимоСтандартноеПолеВыгрузки(Описание, "ЭтоГруппа"), Ссылка.ЭтоГруппа, Неопределено));
КонецФункции

Процедура ПринятьЦельПакета(СтрокаДанных, Признаки, Метод)
    Если ПустаяСтрока(СтрокаДанных["predefinedName"]) И Не ПустаяСтрока(Признаки["predefined"]) Тогда
        ОшибкаКонтракта("match.predefined", НСтр("ru='Обычный элемент нельзя сопоставить с предопределённым.'"));
    КонецЕсли;
    Если Не ПустаяСтрока(СтрокаДанных["predefinedName"]) И СтрокаДанных["predefinedName"] <> Признаки["predefined"] Тогда
        ОшибкаКонтракта("match.predefined", НСтр("ru='Ручная или сохранённая цель нарушает предопределённость.'"));
    КонецЕсли;
    Если ЕстьПоле(СтрокаДанных["fields"], "ЭтоГруппа") И Признаки["group"] <> Неопределено Тогда
        Если Не ТочноРавныПереносимыеЗначения(Поле(СтрокаДанных["fields"], "ЭтоГруппа"), НормализоватьЗначение(Признаки["group"])) Тогда
            ОшибкаКонтракта("match.group", НСтр("ru='Признаки группы источника и приёмника различаются.'"));
        КонецЕсли;
    КонецЕсли;
    СтрокаДанных["target"] = Признаки["reference"]; СтрокаДанных["method"] = Метод; СтрокаДанных["status"] = "matched"; СтрокаДанных["reason"] = "";
    Если Метод = "uuid" Тогда СтрокаДанных["uuidTarget"] = Признаки["reference"]; СтрокаДанных["uuidTraits"] = Признаки; КонецЕсли;
КонецПроцедуры

Функция ПрочитатьЦелиНачальногоСопоставления(ТипЦели, Строки, Ручные, Карта, Метрика)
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
            ИначеЕсли Не ПустаяСтрока(СтрокаДанных["predefinedName"]) Тогда
                Имена.Добавить(СтрокаДанных["predefinedName"]); Продолжить;
            ИначеЕсли Поле(СтрокаДанных["rule"], "uuidMatch") Тогда UUID = Поле(СтрокаДанных["identity"], "uuid"); Метод = "uuid";
            КонецЕсли;
            Если UUID <> Неопределено Тогда
                Ссылка = Менеджер.ПолучитьСсылку(Новый УникальныйИдентификатор(UUID)); Ссылки.Добавить(Ссылка);
                Назначения.Вставить(Ключ, Новый Структура("reference,method", Ссылка, Метод));
            КонецЕсли;
        Исключение СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = ОписаниеОшибки(); КонецПопытки;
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
            + " КАК Данные ГДЕ Данные.Ссылка В (&Ссылки)" + ?(ЕстьПредопределенные, " ИЛИ Данные.ИмяПредопределенныхДанных В (&Имена)", ""));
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
                Если Признаки <> Неопределено Тогда ПринятьЦельПакета(СтрокаДанных, Признаки, Назначение["method"]);
                ИначеЕсли Назначение["method"] <> "uuid" Тогда СтрокаДанных["status"] = "stale"; СтрокаДанных["reason"] = НСтр("ru='Ручная или сохранённая цель не существует.'"); КонецЕсли;
            ИначеЕсли Не ПустаяСтрока(СтрокаДанных["predefinedName"]) Тогда
                Кандидаты = Предопределенные.Получить(КаноническийКлюч(НормализоватьЗначение(СтрокаДанных["predefinedName"])));
                Если Кандидаты <> Неопределено И Кандидаты.Количество() = 1 Тогда
                    ПринятьЦельПакета(СтрокаДанных, Найденные.Получить(Кандидаты[0]), "predefined");
                Иначе СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = НСтр("ru='Предопределённое имя отсутствует или неоднозначно; автоматическое создание запрещено.'"); КонецЕсли;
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
        Если СтрокаДанных["uuidTarget"] <> Неопределено И СтрокаДанных["uuidTarget"] <> Кандидаты[0] Тогда
            СтрокаДанных["status"] = "conflict"; СтрокаДанных["reason"] = НСтр("ru='UUID и ключ поиска указывают на разные объекты.'");
        Иначе ПринятьЦельПакета(СтрокаДанных, Признаки.Получить(Кандидаты[0]), ?(СтрокаДанных["uuidTarget"] = Неопределено, "businessKey", "uuid")); КонецЕсли;
    ИначеЕсли СтрокаДанных["uuidTarget"] <> Неопределено Тогда
        ПринятьЦельПакета(СтрокаДанных, СтрокаДанных["uuidTraits"], "uuid");
    ИначеЕсли Достаточных = 0 Тогда СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = НСтр("ru='Нет достаточного непустого ключа; отсутствие объекта не доказано.'");
    Иначе СтрокаДанных["status"] = "notFound"; СтрокаДанных["reason"] = НСтр("ru='По достаточным точным ключам объект не найден.'"); КонецЕсли;
    Если СтрокаДанных["status"] <> "matched" Тогда СтрокаДанных["target"] = Неопределено; КонецЕсли;
КонецПроцедуры

Функция ВыполнитьПакетноеСопоставление(Основание, Ручные)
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
            Если СтрокаДанных["status"] <> "pending" И СтрокаДанных["status"] <> "waiting" И Не (Проход = 1 И СтрокаДанных["method"] = "uuid") Тогда Продолжить; КонецЕсли;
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

Функция ЗначениеПараметраИсточника(Узел)
    Если ТипЗнч(Узел) = Тип("Массив") Тогда
        Значения = Новый Массив;
        Для Каждого Элемент Из Узел Цикл Значения.Добавить(ЗначениеПараметраИсточника(Элемент)); КонецЦикла;
        Возврат Значения;
    КонецЕсли;
    ПроверитьКонтракт("value", Узел);
    Если СтрРазделить("Ref,EmptyRef,Enum", ",").Найти(Поле(Узел, "kind")) <> Неопределено Тогда Возврат ЗначениеОтбораИсточника(Узел); КонецЕсли;
    Возврат РазрешитьЗначениеПакета(Узел, Новый Соответствие, Новый Структура("objects", Новый Массив)).value;
КонецФункции

Функция ПодготовитьПараметрыЗапросов(Правила, Введенные = Неопределено) Экспорт
    Если Введенные = Неопределено Тогда Введенные = Новый Соответствие; КонецЕсли;
    Если Не ЭтоОбъектJSON(Введенные) Тогда ОшибкаКонтракта("query.parameters", НСтр("ru='Введённые параметры должны быть объектом JSON с типизированными значениями.'")); КонецЕсли;
    Результат = Новый Соответствие;
    Для Каждого Параметр Из Поле(Правила, "commonParameters") Цикл
        Имя = Поле(Параметр, "name");
        Если Поле(Параметр, "mode") = "prompt" Тогда
            Если Не ЕстьПоле(Введенные, Имя) Тогда ОшибкаКонтракта("query.parameter." + Имя, НСтр("ru='Введите значение общего параметра перед выгрузкой.'")); КонецЕсли;
            Узел = Поле(Введенные, Имя);
        Иначе
            Если ЕстьПоле(Параметр, "value") = ЕстьПоле(Параметр, "values") Тогда ОшибкаКонтракта("query.parameter." + Имя, НСтр("ru='Нужно одно значение или один список значений фиксированного параметра.'")); КонецЕсли;
            Узел = Поле(Параметр, ?(ЕстьПоле(Параметр, "value"), "value", "values"));
        КонецЕсли;
        Список = Новый Массив;
        Если ТипЗнч(Узел) = Тип("Массив") Тогда Список = Узел; Иначе Список.Добавить(Узел); КонецЕсли;
        Для Каждого Элемент Из Список Цикл
            Значение = ЗначениеПараметраИсточника(Элемент);
            Ожидаемое = Новый Структура("kind,description", "TypeDescription", Поле(Параметр, "type"));
            ТипПараметра = ЗначениеПараметраИсточника(Ожидаемое);
            ПроверитьЗначениеПоляЦели(Новый Структура("Тип", ТипПараметра), Значение);
        КонецЦикла;
        Результат.Вставить(Имя, Узел);
    КонецЦикла;
    Для Каждого Пара Из Введенные Цикл
        Если Не ЕстьПоле(Результат, Пара.Ключ) Тогда ОшибкаКонтракта("query.parameter." + Пара.Ключ, НСтр("ru='Передан неизвестный общий параметр.'")); КонецЕсли;
    КонецЦикла;
    Возврат Результат;
КонецФункции

Функция СвязатьПараметрыЗапроса(Набор, Общие)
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
        ЗапросДанных.УстановитьПараметр(Имя, ЗначениеПараметраИсточника(Узел)); Найденные.Вставить(Имя, Истина);
    КонецЦикла;
    Для Каждого Пара Из Привязки Цикл
        Если Не ЕстьПоле(Найденные, Пара.Ключ) Тогда ОшибкаКонтракта("query.binding." + Пара.Ключ, НСтр("ru='Привязка указывает на отсутствующий параметр запроса.'")); КонецЕсли;
    КонецЦикла;
    Возврат ЗапросДанных;
КонецФункции

Функция ПолучитьРезультатПровайдера(Набор, Общие)
    ЗапросДанных = СвязатьПараметрыЗапроса(Набор, Общие); Результаты = ЗапросДанных.ВыполнитьПакет();
    Индекс = Поле(Набор, "resultIndex");
    Если Индекс >= Результаты.Количество() Или ТипЗнч(Результаты[Индекс]) <> Тип("РезультатЗапроса") Тогда
        ОшибкаКонтракта("query.result", НСтр("ru='Выбранный результат пакетного запроса отсутствует или не является таблицей.'"));
    КонецЕсли;
    Возврат Результаты[Индекс];
КонецФункции

Функция ПредпросмотрЗапроса(JSONПравил, ИдентификаторПравила, ИмяНабора, ВведенныеJSON = "{}", Предел = 20) Экспорт
    Если Предел < 1 Или Предел > 200 Тогда ОшибкаКонтракта("query.preview", НСтр("ru='Предел предпросмотра должен быть от 1 до 200 строк.'")); КонецЕсли;
    Правила = ЗначениеИзJSON(JSONПравил); ПроверитьКонтракт("rules", Правила);
    Общие = ПодготовитьПараметрыЗапросов(Правила, ЗначениеИзJSON(ВведенныеJSON));
    Набор = НаборПравилаЗапроса(Правила, ИдентификаторПравила, ИмяНабора);
    РезультатЗапроса = ПолучитьРезультатПровайдера(Набор, Общие);
    Колонки = Новый Массив;
    Для Каждого Колонка Из РезультатЗапроса.Колонки Цикл Колонки.Добавить(Новый Структура("name,type", Колонка.Имя, КодироватьОписаниеТипов(Колонка.ТипЗначения))); КонецЦикла;
    Строки = Новый Массив; Выборка = РезультатЗапроса.Выбрать();
    Пока Строки.Количество() < Предел И Выборка.Следующий() Цикл
        СтрокаДанных = Новый Соответствие;
        Для Каждого Колонка Из Колонки Цикл СтрокаДанных.Вставить(Колонка.name, НормализоватьЗначение(Выборка[Колонка.name])); КонецЦикла;
        Строки.Добавить(СтрокаДанных);
    КонецЦикла;
    Возврат Новый Структура("columns,rows,limitReached", Колонки, Строки, Строки.Количество() = Предел И Выборка.Следующий());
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
    Копия = ЗначениеИзJSON(JSONИзЗначения(Правила)); Снимок = Новый Соответствие;
    Для Каждого Параметр Из Поле(Копия, "commonParameters") Цикл
        Если Поле(Параметр, "confidential", Ложь) Тогда
            Параметр.Удалить("value"); Параметр.Удалить("values"); Параметр.Вставить("mode", "prompt");
        Иначе Снимок.Вставить(Поле(Параметр, "name"), Поле(Общие, Поле(Параметр, "name"))); КонецЕсли;
    КонецЦикла;
    Копия.Вставить("parameterSnapshot", Снимок); Возврат Копия;
КонецФункции

Функция ТаблицаПланаЗагрузки(План) Экспорт
    Таблица = ТаблицаТекстаПредпросмотра("ТипИсточника,UUIDИсточника,ТипПриемника,UUIDПриемника,Действие,Было,Будет,Причина");
    Названия = Новый Соответствие; Названия.Вставить("create", НСтр("ru='Создать'")); Названия.Вставить("update", НСтр("ru='Обновить'"));
    Названия.Вставить("skip", НСтр("ru='Пропустить'")); Названия.Вставить("noop", НСтр("ru='Без изменений'")); Названия.Вставить("blocked", НСтр("ru='Заблокировано'"));
    Для Каждого Операция Из План.operations Цикл
        СтрокаДанных = Таблица.Добавить(); СтрокаДанных.ТипИсточника = Поле(Операция.source, "type"); СтрокаДанных.UUIDИсточника = Поле(Операция.source, "uuid");
        СтрокаДанных.ТипПриемника = Поле(Операция.target, "type", ""); СтрокаДанных.UUIDПриемника = Поле(Операция.target, "uuid", "");
        СтрокаДанных.Действие = Названия.Получить(Операция.action); СтрокаДанных.Причина = Операция.reason;
        СтрокаДанных.Было = JSONИзЗначения(Поле(Операция.before, "fields", Новый Соответствие)); СтрокаДанных.Будет = JSONИзЗначения(Операция.after);
        Если Операция.action = "create" И ПолитикаКодаЗагрузки(Операция.rule) = "generate" Тогда СтрокаДанных.Причина = НСтр("ru='Код будет назначен штатной генерацией.'"); КонецЕсли;
    КонецЦикла;
    Возврат Таблица;
КонецФункции

Функция СнимокМетаданныхЗагрузки(Правила)
    Схемы = Новый Массив;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Если ЭтоИмяКонстанты(Поле(Правило, "targetType")) Тогда Схемы.Добавить(СхемаКонстантыОбмена(Поле(Правило, "targetType"))); Продолжить; КонецЕсли;
        Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "targetType")); Поля = Новый Массив;
        Для Каждого ПолеВыбора Из ПоляТипаАвтовыгрузки(Описание) Цикл Поля.Добавить(ПолеАвтовыгрузки(Описание, ПолеВыбора.Имя)); КонецЦикла;
        Схемы.Добавить(СхемаСсылочногоТипа(Описание, Поля));
    КонецЦикла;
    Возврат ХешЗначенияЗагрузки(Схемы);
КонецФункции

Функция ИменаСнимкаЗагрузки(Правило, Описание)
    Имена = Новый Массив;
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        Если АктивноПолеПравилаПакета(ПолеПравила, Правило) И Поле(ПолеПравила, "target") <> "ВерсияДанных" Тогда Имена.Добавить(Поле(ПолеПравила, "target")); КонецЕсли;
    КонецЦикла;
    Для Каждого Имя Из СтрРазделить("Предопределенный,ИмяПредопределенныхДанных,ЭтоГруппа,Родитель,Владелец,ПометкаУдаления,Код", ",") Цикл
        Если НайтиСтандартноеПолеВыгрузки(Описание, Имя) <> Неопределено И Имена.Найти(Имя) = Неопределено Тогда Имена.Добавить(Имя); КонецЕсли;
    КонецЦикла;
    Возврат Имена;
КонецФункции

Функция НазначенияПланаЗагрузки(План)
    Разрешенные = Новый Соответствие;
    Для Каждого Связь Из План.bindings Цикл Разрешенные.Вставить(КлючСсылкиСопоставления(Поле(Связь, "source")), СсылкаНазначенияЗагрузки(Поле(Связь, "target"))); КонецЦикла;
    Возврат Разрешенные;
КонецФункции

Функция ПолитикаКодаЗагрузки(Правило)
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        Если Поле(ПолеПравила, "target") = "Код" И ЕстьПоле(ПолеПравила, "codeNumberPolicy") Тогда Возврат Поле(ПолеПравила, "codeNumberPolicy"); КонецЕсли;
    КонецЦикла;
    Возврат Поле(Правило, "codeNumberPolicy", "");
КонецФункции

Функция ПоляНазначенияЗагрузки(ПоляИсточника, Правило, Правила, Разрешенные, До, Создание)
    Если ЭтоИмяКонстанты(Поле(Правило, "targetType")) Тогда Возврат ПоляНазначенияКонстанты(ПоляИсточника, Правило, Правила, Разрешенные, До); КонецЕсли;
    Результат = Новый Соответствие;
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        Имя = Поле(ПолеПравила, "target"); ИмяИсточника = Поле(ПолеПравила, "source");
        Если Не Поле(ПолеПравила, "write") Или Не ЕстьПоле(ПоляИсточника, ИмяИсточника) Тогда Продолжить; КонецЕсли;
        ОписаниеПоля = МетаданныеПоляЦели(НайтиСправочникВыгрузки(Поле(Правило, "targetType")), Имя);
        Если ОписаниеПоляВыгрузки(ОписаниеПоля, Ложь).readOnly Тогда ОшибкаКонтракта("load.readonly", НСтр("ru='Обычная запись служебного поля или разделителя запрещена.'")); КонецЕсли;
        Если Имя = "ПометкаУдаления" И Не Поле(Правило, "allowDeletionMarkChange", Ложь) Тогда Продолжить; КонецЕсли;
        Если Имя = "Код" Тогда
            Политика = Поле(ПолеПравила, "codeNumberPolicy", Поле(Правило, "codeNumberPolicy", ""));
            Если ПустаяСтрока(Политика) Тогда ОшибкаКонтракта("load.code", НСтр("ru='Для кода нужна явная политика сохранения или генерации.'")); КонецЕсли;
            Если Политика = "generate" Тогда Продолжить; КонецЕсли;
        КонецЕсли;
        Новое = РазрешитьЗначениеПакета(Поле(ПоляИсточника, ИмяИсточника), Разрешенные, Правила);
        Если Не Новое.resolved Тогда ОшибкаКонтракта("load.dependency", НСтр("ru='Записываемое значение не разрешено. Подстановка пустой ссылки запрещена.'")); КонецЕсли;
        ПроверитьЗначениеПоляЦели(ОписаниеПоля, Новое.value);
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

Функция ПодготовитьПланЗагрузки(Путь, Источник, Приемник, ПутьКарты, ТаблицаРучных, ПутьПравил, Каталог, Режим = "") Экспорт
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
        Основание = ПрочитатьОснованиеПакета(Путь, Источник, Приемник, ПутьКарты, ПутьПравил);
        ПроверитьИсториюВиртуальныхКлючей(Хранилище.directory, Основание.rules);
        Если Не ПустаяСтрока(Режим) Тогда
            Если СтрРазделить("matchOnly,createOrUpdate,createOnly,updateOnly,fillEmpty,skip", ",").Найти(Режим) = Неопределено Тогда ОшибкаКонтракта("load.mode", НСтр("ru='Неизвестный режим записи.'")); КонецЕсли;
            Для Каждого Правило Из Поле(Основание.rules, "objects") Цикл Правило.Вставить("writeMode", Режим); КонецЦикла;
        КонецЕсли;
        Устойчивая = ПрочитатьПоследнююКартуЗагрузки(Хранилище.directory, Источник, Приемник);
        Для Каждого Запись Из Поле(Устойчивая.mapping, "entries") Цикл
            Ключ = КлючСсылкиСопоставления(Поле(Запись, "source"));
            Если ЕстьПоле(Основание.mappings, Ключ) И Не ТочноРавныПереносимыеЗначения(Основание.mappings.Получить(Ключ), Поле(Запись, "target")) Тогда ОшибкаКонтракта("load.mapping", НСтр("ru='Входная карта противоречит устойчивой карте загрузок.'")); КонецЕсли;
            Основание.mappings.Вставить(Ключ, Поле(Запись, "target"));
        КонецЦикла;
        Ручные = РучныеЦелиИзТаблицы(ТаблицаРучных); Строки = ВыполнитьПакетноеСопоставление(Основание, Ручные);
        Создаваемые = Новый Соответствие;
        Для Проход = 1 По Строки.Количество() + 1 Цикл
            Новых = 0;
            Для Каждого Запись Из Строки Цикл
                Если Запись.status <> "notFound" Или Запись.role <> "object" Или СтрРазделить("createOrUpdate,createOnly", ",").Найти(Поле(Запись.rule, "writeMode")) = Неопределено Тогда Продолжить; КонецЕсли;
                Если Не ПустаяСтрока(Запись.predefinedName) Тогда ОшибкаКонтракта("load.predefined", НСтр("ru='Автоматическое создание предопределённого элемента запрещено.'")); КонецЕсли;
                UUID = ?(Поле(Запись.rule, "preserveSourceUuid"), Поле(Запись.identity, "uuid"), НРег(Строка(Новый УникальныйИдентификатор)));
                Ссылка = МенеджерСсылочногоТипа(Запись.targetType).ПолучитьСсылку(Новый УникальныйИдентификатор(UUID));
                Если Ссылка.ПолучитьОбъект() <> Неопределено Тогда ОшибкаКонтракта("load.uuid", НСтр("ru='UUID новой цели уже занят.'")); КонецЕсли;
                Запись.target = Ссылка; Запись.status = "matched"; Запись.method = "plannedCreate";
                Создаваемые.Вставить(КлючСсылкиСопоставления(Запись.identity), Истина); Новых = Новых + 1;
            КонецЦикла;
            Если Новых = 0 Тогда Прервать; КонецЕсли;
            Строки = ВыполнитьПакетноеСопоставление(Основание, Ручные);
        КонецЦикла;
        План = Новый Структура("formatVersion,planId,source,target,packageId,signature,path,mapPath,rulesPath,mode,directory,planFile,rules,schemaHash,generation,operations,bindings,units,manual",
            1, НРег(Строка(Новый УникальныйИдентификатор)), Источник, Приемник, Основание.packageId, Основание.signature, Путь, ПутьКарты, ПутьПравил, Режим,
            Хранилище.directory, "", Основание.rules, СнимокМетаданныхЗагрузки(Основание.rules), Устойчивая.generation, Новый Массив, Новый Массив, Новый Массив, Ручные);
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
            План.operations.Добавить(Операция);
            Если Запись.role <> "object" Или РежимЗаписи = "matchOnly" Или РежимЗаписи = "skip" Или (РежимЗаписи = "createOnly" И Не Создание)
                Или ((РежимЗаписи = "updateOnly" Или РежимЗаписи = "fillEmpty") И Запись.status = "notFound") Тогда Продолжить; КонецЕсли;
            Если Запись.status <> "matched" Тогда Операция.action = "blocked"; Операция.reason = Запись.reason; Продолжить; КонецЕсли;
            Попытка
                Описание = НайтиСправочникВыгрузки(Запись.targetType); Операция.names = ИменаСнимкаЗагрузки(Запись.rule, Описание);
                Операция.before = СнимокОбъектаЗагрузки(Запись.target, Операция.names);
                Операция.after = ПоляНазначенияЗагрузки(Запись.fields, Запись.rule, План.rules, Разрешенные, Операция.before, Создание);
                Если Создание И Описание.ДлинаКода > 0 И ПустаяСтрока(Поле(Запись.rule, "codeNumberPolicy", "")) Тогда
                    ЕстьПолитика = Ложь;
                    Для Каждого ПолеПравила Из Поле(Запись.rule, "fields") Цикл Если Поле(ПолеПравила, "target") = "Код" И ЕстьПоле(ПолеПравила, "codeNumberPolicy") Тогда ЕстьПолитика = Истина; КонецЕсли; КонецЦикла;
                    Если Не ЕстьПолитика Тогда ОшибкаКонтракта("load.code", НСтр("ru='Для создания нужна явная политика кода.'")); КонецЕсли;
                КонецЕсли;
                Если Не ПустаяСтрока(Запись.predefinedName) И Операция.after.Количество() > 0 Тогда ОшибкаКонтракта("load.predefined", НСтр("ru='Изменение предопределённых объектов в этом исполнителе запрещено.'")); КонецЕсли;
                Если Создание И Описание.ДлинаКода > 0 И ПолитикаКодаЗагрузки(Запись.rule) = "preserve" И Не ЕстьПоле(Операция.after, "Код") Тогда
                    ОшибкаКонтракта("load.code", НСтр("ru='Политика сохранения кода требует явного записываемого значения кода.'"));
                КонецЕсли;
                Для Каждого Имя Из СтрРазделить("Родитель,Владелец", ",") Цикл
                    Если Создание И ЕстьПоле(Запись.fields, Имя) И Поле(Поле(Запись.fields, Имя), "kind") = "Ref" И Не ЕстьПоле(Операция.after, Имя) Тогда
                        ОшибкаКонтракта("load.structure", НСтр("ru='При создании необходимо явно перенести непустого родителя или владельца.'"));
                    КонецЕсли;
                КонецЦикла;
                Операция.action = ?(Создание, "create", ?(Операция.after.Количество() > 0, "update", "noop"));
                Для Каждого ЗависимостьКлюча Из Запись.keyDependencies Цикл Операция.dependencies.Добавить(ЗависимостьКлюча); КонецЦикла;
                Для Каждого Пара Из Операция.after Цикл
                    Если Поле(Пара.Значение, "kind") <> "Ref" Тогда Продолжить; КонецЕсли;
                    Для Каждого Связь Из План.bindings Цикл
                        Если ТочноРавныПереносимыеЗначения(Поле(Связь, "target"), Новый Структура("type,uuid", Поле(Пара.Значение, "type"), Поле(Пара.Значение, "uuid"))) Тогда Операция.dependencies.Добавить(КлючСсылкиСопоставления(Поле(Связь, "source"))); КонецЕсли;
                    КонецЦикла;
                КонецЦикла;
            Исключение Операция.action = "blocked"; Операция.reason = ОписаниеОшибки(); КонецПопытки;
        КонецЦикла;
        ДобавитьКонстантыВПлан(План, Основание, Разрешенные);
        План.units = КомпонентыПланаЗагрузки(План.operations);
        ЗаписатьЗаписьЖурнала(План.directory, "plan", План.planId, План);
        Хранилище.lock.Закрыть(); Возврат План;
    Исключение Хранилище.lock.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецФункции

Функция МожноПодтвердитьСтрокуПакета(СтрокаДанных) Экспорт
    Возврат СтрокаДанных.Статус = НСтр("ru='Найден'") И Не ПустаяСтрока(СтрокаДанных.UUIDПриемника)
        И СтрНайти(СтрокаДанных.Действие, НСтр("ru='Заблокировано'")) = 0;
КонецФункции

Функция СохранитьСоответствияПредпросмотра(Путь, Источник, Приемник, ПутьКарты, Таблица, ПутьПравил, Подпись, Режим, НовыйПуть) Экспорт
    Если ПустаяСтрока(Подпись) Тогда ОшибкаКонтракта("mappings.confirm", НСтр("ru='Сначала выполните сопоставление.'")); КонецЕсли;
    Повтор = ПостроитьПредпросмотрПакета(Путь, Источник, Приемник, ПутьКарты, Таблица, ПутьПравил, Подпись, Режим);
    Карта = Новый Структура("formatVersion,revision,sourceParticipantId,targetParticipantId,entries", 1, 1, Источник, Приемник, Новый Массив);
    Если Не ПустаяСтрока(ПутьКарты) Тогда Карта["revision"] = Поле(ПрочитатьФайлКонтракта("mappings", ПутьКарты), "revision") + 1; КонецЕсли;
    Для Каждого Запись Из Таблица Цикл
        Если Запись.Подтверждено <> НСтр("ru='Да'") Тогда Продолжить; КонецЕсли;
        Если Не МожноПодтвердитьСтрокуПакета(Запись) Тогда ОшибкаКонтракта("mappings.confirm", НСтр("ru='Отмечена строка без допустимого однозначного результата.'")); КонецЕсли;
        Найдено = Ложь;
        Для Каждого Проверенная Из Повтор["matches"] Цикл
            Если КлючСсылкиСопоставления(ИдентичностьСтрокиПредпросмотра(Проверенная)) <> КлючСсылкиСопоставления(ИдентичностьСтрокиПредпросмотра(Запись)) Тогда Продолжить; КонецЕсли;
            Если Не МожноПодтвердитьСтрокуПакета(Проверенная) Или Проверенная.ТипПриемника <> Запись.ТипПриемника Или Проверенная.UUIDПриемника <> Запись.UUIDПриемника Тогда
                ОшибкаКонтракта("mappings.changed", НСтр("ru='Результат изменился при повторной проверке. Повторите анализ и подтверждение.'"));
            КонецЕсли;
            Карта["entries"].Добавить(Новый Структура("source,target,method,lastPackageId", ИдентичностьСтрокиПредпросмотра(Запись),
                Новый Структура("type,uuid", Проверенная.ТипПриемника, Проверенная.UUIDПриемника), Проверенная.Метод, Повтор["packageId"]));
            Найдено = Истина;
        КонецЦикла;
        Если Не Найдено Тогда ОшибкаКонтракта("mappings.confirm", НСтр("ru='Отмеченная строка отсутствует в повторном результате.'")); КонецЕсли;
    КонецЦикла;
    Если Карта["entries"].Количество() = 0 Тогда ОшибкаКонтракта("mappings.confirm", НСтр("ru='Нет отмеченных соответствий.'")); КонецЕсли;
    ПроверитьКонтракт("mappings", Карта);
    // Отдельный путь публикации: только реально найденные и явно подтверждённые цели после повторного анализа.
    ЗаписатьНовыйТекстФайла(НовыйПуть, JSONИзЗначения(Карта));
    Возврат Карта["entries"].Количество();
КонецФункции

Функция ИмяПредопределенногоИсточника(Ссылка)
    Если Лев(Ссылка.Метаданные().ПолноеИмя(), 9) = "Документ." Тогда Возврат ""; КонецЕсли;
    Возврат Ссылка.ИмяПредопределенныхДанных;
КонецФункции

Процедура ПоставитьЗависимостьАвтовыгрузки(Задание, Значение, Узел)
    Вид = Поле(Узел, "kind");
    Если Вид = "Enum" Или (Вид = "EmptyRef" И Лев(Поле(Узел, "type"), 13) = "Перечисление.") Тогда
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
    Если Вид <> "Ref" Тогда Возврат; КонецЕсли;
    Ключ = КлючСсылкиСопоставления(Узел);
    Если Задание.visited.Получить(Ключ) <> Неопределено Тогда Возврат; КонецЕсли;
    Если Задание.refs.Получить(Ключ) <> Неопределено Тогда Возврат; КонецЕсли;
    Задание.refs.Вставить(Ключ, Ложь); // Метка очереди, не подтверждённая запись References.
    Задание.pending.Добавить(Значение);
КонецПроцедуры

Функция НормализоватьПоляАвтовыгрузки(Задание, Нативные)
    Поля = Новый Соответствие;
    Для Каждого Пара Из Нативные Цикл
        Узел = НормализоватьЗначение(Пара.Значение);
        Поля.Вставить(Пара.Ключ, Узел);
        ПоставитьЗависимостьАвтовыгрузки(Задание, Пара.Значение, Узел);
    КонецЦикла;
    Возврат Поля;
КонецФункции

Процедура СохранитьЧастьАвтовыгрузки(Задание)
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

Процедура ДобавитьОбъектАвтовыгрузки(Задание, Ссылка, Нативные, Правило)
    Идентичность = НормализоватьЗначение(Ссылка); Ключ = КлючСсылкиСопоставления(Идентичность);
    Если Задание.visited.Получить(Ключ) <> Неопределено Тогда Возврат; КонецЕсли;
    Задание.visited.Вставить(Ключ, Новый Структура("type,uuid", Поле(Идентичность, "type"), Поле(Идентичность, "uuid")));
    Поля = НормализоватьПоляАвтовыгрузки(Задание, Нативные);
    Предопределенное = ИмяПредопределенногоИсточника(Ссылка);
    Если Не ПустаяСтрока(Предопределенное) Тогда Идентичность.Вставить("predefinedName", Предопределенное); КонецЕсли;
    Запись = Новый ЗаписьXML; Запись.УстановитьСтроку();
    Запись.ЗаписатьНачалоЭлемента("Object"); Запись.ЗаписатьАтрибут("type", Поле(Правило, "sourceType"));
    Запись.ЗаписатьАтрибут("ruleId", Поле(Правило, "ruleId"));
    Запись.ЗаписатьНачалоЭлемента("Identity"); ЗаписатьXMLЗначение(Запись, Идентичность); Запись.ЗаписатьКонецЭлемента();
    Запись.ЗаписатьНачалоЭлемента("Fields"); ЗаписатьПоляВыгрузкиXML(Запись, Поля); Запись.ЗаписатьКонецЭлемента();
    Для Каждого Имя Из СтрРазделить("TableParts,RegisterSetIds", ",") Цикл
        Запись.ЗаписатьНачалоЭлемента(Имя); Запись.ЗаписатьКонецЭлемента();
    КонецЦикла;
    Запись.ЗаписатьКонецЭлемента(); Фрагмент = Запись.Закрыть();
    Байтов = ПолучитьДвоичныеДанныеИзСтроки(Фрагмент).Размер();
    Если Байтов + 512 > Задание.partLimit Тогда ОшибкаКонтракта("export.record", НСтр("ru='Один объект превышает размер части. Увеличьте размер части в пределах лимита формата.'")); КонецЕсли;
    Если Задание.bufferBytes + Байтов + 512 > Задание.partLimit Тогда СохранитьЧастьАвтовыгрузки(Задание); КонецЕсли;
    Задание.buffer.Добавить(Фрагмент); Задание.bufferBytes = Задание.bufferBytes + Байтов;
    Задание.bufferRecords = Задание.bufferRecords + 1; Задание.objects = Задание.objects + 1;
    Если Не ПустаяСтрока(Предопределенное) Тогда
        Для Каждого Описание Из Задание.schema.objects Цикл
            Если Описание.name = Поле(Правило, "sourceType") И Описание.predefined.Найти(Предопределенное) = Неопределено Тогда
                Описание.predefined.Добавить(Предопределенное);
            КонецЕсли;
        КонецЦикла;
    КонецЕсли;
КонецПроцедуры

Процедура ПрочитатьЗависимостьАвтовыгрузки(Задание, Ссылка)
    ТипИсточника = Ссылка.Метаданные().ПолноеИмя();
    Узел = НормализоватьЗначение(Ссылка); Ключ = КлючСсылкиСопоставления(Узел);
    Если Задание.visited.Получить(Ключ) <> Неопределено Тогда Возврат; КонецЕсли;
    Предопределенное = ИмяПредопределенногоИсточника(Ссылка);
    Правило = Задание.index.Получить(ТипИсточника);
    Если Правило <> Неопределено И ЕстьПровайдерыЗапросов(Новый Структура("objects", МассивИзОдногоЗначения(Правило))) Тогда
        Если ЕстьПоле(Задание, "queryDeferred") И АктивироватьШапкуЗависимостиЗапроса(Задание, Ключ) Тогда Возврат; КонецЕсли;
        Если Задание.refs.Получить(Ключ) <> Неопределено И ТипЗнч(Задание.refs.Получить(Ключ)) <> Тип("Булево") Тогда Возврат; КонецЕсли;
        ОшибкаКонтракта("query.dependency", НСтр("ru='Запрос правила не вернул данные встретившейся зависимости. Автоматическое расширение области запроса запрещено.'"));
    КонецЕсли;
    Если Правило = Неопределено Тогда
        Если ПустаяСтрока(Предопределенное) Тогда
            ОшибкаКонтракта("export.dependency." + ТипИсточника, НСтр("ru='Нет правила поиска для зависимости. Добавьте правило matchOnly, fullDependency либо savedMapping.'"));
        КонецЕсли;
        Правило = Новый Структура("sourceType,fields,matchKeys,datasets,selection", ТипИсточника, Новый Массив, Новый Массив,
            Новый Массив, "matchOnly");
        Правило.datasets.Добавить(Новый Структура("role,name,provider,completeness", "header", "header", "auto", "complete"));
    КонецЕсли;
    Полная = Поле(Правило, "selection") = "fullDependency";
    Если Поле(Правило, "selection") = "savedMapping" И Задание.mappings.Получить(Ключ) = Неопределено Тогда
        ОшибкаКонтракта("export.mapping", НСтр("ru='Для зависимости нет записи в выбранной карте соответствий.'"));
    КонецЕсли;
    Запрос = ЗапросПорцииАвтовыгрузки(Правило, Неопределено, 1, Ссылка, Полная, Не Полная);
    Выборка = Запрос.query.Выполнить().Выбрать();
    Если Не Выборка.Следующий() Тогда
        ОшибкаКонтракта("export.dependency", НСтр("ru='Зависимость не существует, недоступна или исключена отбором полной выгрузки.'"));
    КонецЕсли;
    Нативные = ПоляСтрокиАвтовыгрузки(Выборка, Запрос.fields);
    ПоляПоиска = Новый Соответствие;
    Для Каждого Пара Из Нативные Цикл
        УзелПоля = НормализоватьЗначение(Пара.Значение);
        ПоляПоиска.Вставить(Пара.Ключ, УзелПоля); ПоставитьЗависимостьАвтовыгрузки(Задание, Пара.Значение, УзелПоля);
    КонецЦикла;
    ДополнитьСхемуАвтовыгрузки(Задание.schema, ОписаниеСсылочногоТипаВыгрузки(ТипИсточника), Запрос.fields);
    Идентичность = Новый Структура("type,uuid", ТипИсточника, Поле(Узел, "uuid"));
    ЗаписьСсылки = Новый Структура("identity,presentation,searchFields", Идентичность, Строка(Ссылка), ПоляПоиска);
    Если Не ПустаяСтрока(Предопределенное) Тогда
        ЗаписьСсылки.Вставить("predefinedName", Предопределенное);
        Для Каждого Описание Из Задание.schema.objects Цикл
            Если Описание.name = ТипИсточника И Описание.predefined.Найти(Предопределенное) = Неопределено Тогда
                Описание.predefined.Добавить(Предопределенное);
            КонецЕсли;
        КонецЦикла;
    КонецЕсли;
    Задание.refs.Вставить(Ключ, ЗаписьСсылки);
    Если Полная Тогда ДобавитьОбъектАвтовыгрузки(Задание, Ссылка, Нативные, Правило); КонецЕсли;
КонецПроцедуры

Функция ПродолжитьАвтовыгрузку(Задание, Остановить = Ложь) Экспорт
    Если Остановить Тогда
        Задание.phase = "stopped"; Задание.message = НСтр("ru='Остановлено пользователем. Пакет не опубликован; рабочие части сохранены.'");
        Возврат Задание;
    КонецЕсли;
    Если Задание.phase <> "read" Тогда Возврат Задание; КонецЕсли;
    Попытка
        Если ЕстьПоле(Задание, "queryStage") И Задание.queryStage <> "done" Тогда Возврат ПродолжитьНаборыЗапросов(Задание); КонецЕсли;
        Если Задание.pendingIndex < Задание.pending.Количество() Тогда
            Для Индекс = 1 По Задание.batchSize Цикл
                Если Задание.pendingIndex >= Задание.pending.Количество() Тогда Прервать; КонецЕсли;
                Ссылка = Задание.pending[Задание.pendingIndex]; Задание.pendingIndex = Задание.pendingIndex + 1;
                ПрочитатьЗависимостьАвтовыгрузки(Задание, Ссылка);
            КонецЦикла;
        ИначеЕсли Задание.rootIndex < Задание.roots.Количество() Тогда
            ТипИсточника = Задание.roots[Задание.rootIndex]; Правило = Задание.index.Получить(ТипИсточника);
            Если ЭтоИмяКонстанты(ТипИсточника) Тогда
                ДобавитьКонстантуАвтовыгрузки(Задание, Правило); Задание.rootIndex = Задание.rootIndex + 1;
                Возврат Задание;
            КонецЕсли;
            Запрос = ЗапросПорцииАвтовыгрузки(Правило, Задание.after, Задание.batchSize);
            Выборка = Запрос.query.Выполнить().Выбрать(); Прочитано = 0;
            Пока Выборка.Следующий() Цикл
                ДобавитьОбъектАвтовыгрузки(Задание, Выборка.Идентификатор, ПоляСтрокиАвтовыгрузки(Выборка, Запрос.fields), Правило);
                Задание.after = Выборка.Идентификатор; Прочитано = Прочитано + 1;
            КонецЦикла;
            Если Прочитано < Задание.batchSize Тогда Задание.rootIndex = Задание.rootIndex + 1; Задание.after = Неопределено; КонецЕсли;
        Иначе
            Если Задание.pendingIndex = Задание.pending.Количество() Тогда
                СохранитьЧастьАвтовыгрузки(Задание); ПроверитьКонтракт("metadata", Задание.schema);
                Задание.phase = "ready";
            КонецЕсли;
        КонецЕсли;
        Задание.message = СтрШаблон(НСтр("ru='Объектов: %1; зависимостей обработано: %2 из %3; частей: %4. Состояние: %5.'"),
            Задание.objects, Задание.pendingIndex, Задание.pending.Количество(), Задание.parts.Количество(), Задание.phase);
    Исключение
        Задание.phase = "failed"; Задание.message = ОписаниеОшибки() + НСтр("ru=' Рабочий каталог: '") + Задание.directory;
    КонецПопытки;
    Возврат Задание;
КонецФункции

Функция СоставАвтовыгрузки(Задание) Экспорт
    Полные = Новый Соответствие; Поиск = Новый Соответствие;
    Для Каждого Пара Из Задание.visited Цикл
        Имя = Пара.Значение.type; Полные.Вставить(Имя, ?(Полные.Получить(Имя) = Неопределено, 0, Полные.Получить(Имя)) + 1);
    КонецЦикла;
    Для Каждого Пара Из Задание.refs Цикл
        Если Задание.visited.Получить(Пара.Ключ) <> Неопределено Или ТипЗнч(Пара.Значение) = Тип("Булево") Тогда Продолжить; КонецЕсли;
        Имя = Поле(Пара.Значение.identity, "type"); Поиск.Вставить(Имя, ?(Поиск.Получить(Имя) = Неопределено, 0, Поиск.Получить(Имя)) + 1);
    КонецЦикла;
    Возврат JSONИзЗначения(Новый Структура("fullObjects,matchingReferences,parts,constants,queryDatasets", Полные, Поиск, Задание.parts.Количество(), Задание.constantNames, Поле(Задание, "queryMetrics", Новый Массив)));
КонецФункции

Функция ПодтвердитьАвтовыгрузку(Задание) Экспорт
    Если Задание.phase <> "ready" Тогда ОшибкаКонтракта("export.confirm", НСтр("ru='Состав ещё не подготовлен или операция остановлена.'")); КонецЕсли;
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
        1, НРег(Строка(Новый УникальныйИдентификатор)), Поле(Задание.rules, "sourceParticipantId"), Поле(Задание.rules, "targetParticipantId"),
        XMLСтрока(ТекущаяУниверсальнаяДата()) + "Z", Задание.schema.configuration, Поле(Задание.rules, "rulesId"), Поле(Задание.rules, "revision"), Файлы);
    Для Каждого Имя Из СтрРазделить("Rules.json,Metadata.xml,References.xml", ",") Цикл
        ФайлДанных = Новый Файл(Содержимое + "/" + Имя);
        Количество = ?(Имя = "Rules.json", Поле(Задание.rules, "objects").Количество(), ?(Имя = "Metadata.xml", Задание.schema.objects.Количество(), Реестр.entries.Количество()));
        Манифест.files.Добавить(Новый Структура("name,size,records,sha256", Имя, ФайлДанных.Размер(), Количество, ХешФайла(ФайлДанных.ПолноеИмя)));
    КонецЦикла;
    ЗаписатьМанифестВыгрузки(Содержимое + "/Manifest.xml", Манифест);
    Черновик = Задание.directory + "/container.exchange.zip"; Архив = Новый ЗаписьФайлаАрхива(Черновик);
    Архив.Добавить(Содержимое + "/*", РежимСохраненияПутейФайлаАрхива.СохранятьОтносительныеПути, РежимОбработкиПодкаталоговФайлаАрхива.ОбрабатыватьРекурсивно);
    Архив.Записать(); ПроверитьПакет(Черновик, Манифест.sourceParticipantId, Манифест.targetParticipantId);
    СкопироватьОграниченныйФайл(Черновик, Задание.output, ЛимитыФормата().totalBytes + 1048576);
    Задание.phase = "done";
    Возврат Новый Структура("packageId,objects,references,parts,path,workDirectory,constants", Манифест.packageId, Задание.objects,
        Реестр.entries.Количество(), Задание.parts.Количество(), Задание.output, Задание.directory, Задание.constantNames.Количество());
КонецФункции

Функция ПрочитатьОснованиеПакета(Путь, Источник, Приемник, ПутьКарты, ПутьПравил = "", ОжидаемаяПодпись = "")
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
    ПоПравилам = Новый Соответствие; ПоТипам = Новый Соответствие;
    Для Каждого Правило Из Правила["objects"] Цикл
        Если ЕстьПоле(ПоТипам, Поле(Правило, "sourceType", "")) Тогда ОшибкаКонтракта("preview.rules", НСтр("ru='Несколько правил одного исходного типа требуют отдельного провайдера этапа 5.'")); КонецЕсли;
        Если СтрРазделить("sourceReference,constant,virtual", ",").Найти(Поле(Правило["identity"], "kind")) = Неопределено Тогда ОшибкаКонтракта("preview.identity", НСтр("ru='Неизвестная идентичность правила.'")); КонецЕсли;
        ПоПравилам.Вставить(Правило["ruleId"], Правило); ПоТипам.Вставить(Поле(Правило, "sourceType", ""), Правило);
    КонецЦикла;
    Схема = ПрочитатьXMLКонтракт(Каталог + "/Metadata.xml", "Metadata", "metadata"); Сверка = СверитьМетаданныеПакета(Схема, Правила);
    КонстантыПакета = Новый Массив; ИменаКонстант = Новый Соответствие;
    Строки = Новый Массив; Индекс = Новый Соответствие; Манифест = ПрочитатьМанифест(Каталог + "/Manifest.xml");
    Для Каждого ФайлЧасти Из Поле(Манифест, "files") Цикл
        Если Не ДопустимоеИмяЧасти(Поле(ФайлЧасти, "name")) Тогда Продолжить; КонецЕсли;
        Имя = СтрРазделить(Поле(ФайлЧасти, "name"), "/")[1]; Часть = ПрочитатьЧастьДанных(Каталог + "/" + Имя);
        Если Часть["registerSets"].Количество() + Часть["independentRecords"].Количество() > 0 Тогда ОшибкаКонтракта("preview.scope", НСтр("ru='Наборы регистров и константы подключаются в следующих этапах.'")); КонецЕсли;
        Для Каждого Константа Из Часть["constants"] Цикл
            ИмяКонстанты = Поле(Константа, "type"); ПравилоКонстанты = ПоТипам.Получить(ИмяКонстанты);
            Если ПравилоКонстанты = Неопределено Тогда ОшибкаКонтракта("constant.rule", НСтр("ru='Для значения константы нет правила.'")); КонецЕсли;
            ПроверитьПравилоКонстанты(ПравилоКонстанты); ДобавитьУникальныйКлюч(ИменаКонстант, ИмяКонстанты, "constant.duplicate");
            ПоляКонстанты = Новый Соответствие; ПоляКонстанты.Вставить("Значение", Поле(Константа, "value"));
            КонстантыПакета.Добавить(Новый Структура("rule,fields,reason", ПравилоКонстанты, ПоляКонстанты, Поле(Сверка.errors, Поле(ПравилоКонстанты, "ruleId"), "")));
        КонецЦикла;
        Для Каждого Объект Из Часть["objects"] Цикл
            Правило = ПоПравилам.Получить(Поле(Объект, "ruleId"));
            Если Правило = Неопределено Или Поле(Объект, "type") <> Поле(Правило, "sourceType", "") Тогда ОшибкаКонтракта("preview.rule", НСтр("ru='Объект не соответствует правилу пакета.'")); КонецЕсли;
            Если Лев(Поле(Объект, "type"), 11) <> "Справочник." Или Поле(Объект, "tableParts").Количество() + Поле(Объект, "registerSetIds").Количество() > 0 Тогда ОшибкаКонтракта("preview.scope", НСтр("ru='Полный предпросмотр пока поддерживает шапки справочников; остальные виды используются как ссылки поиска.'")); КонецЕсли;
            Для Каждого Пара Из Поле(Объект, "fields") Цикл
                ЕстьВПакете = Ложь;
                Для Каждого Исходное Из ИсходныеПравила["objects"] Цикл
                    Если Исходное["ruleId"] = Правило["ruleId"] Тогда ПолеЦелиПравила(Исходное, Пара.Ключ); ЕстьВПакете = Истина; КонецЕсли;
                КонецЦикла;
                Если Не ЕстьВПакете Тогда ОшибкаКонтракта("preview.field", НСтр("ru='Передано поле вне исходного правила.'")); КонецЕсли;
            КонецЦикла;
            Идентичность = Поле(Объект, "id");
            ИмяОпределения = Поле(Идентичность, "predefinedName", "");
            Если ЕстьПоле(Поле(Объект, "fields"), "ИмяПредопределенныхДанных") Тогда ИмяОпределения = Поле(Поле(Поле(Объект, "fields"), "ИмяПредопределенныхДанных"), "value", ""); КонецЕсли;
            СтрокаДанных = НоваяСтрокаПакетногоСопоставления(Идентичность, Поле(Объект, "fields"), "object", Правило, ИмяОпределения);
            Если ЕстьПоле(Сверка["errors"], Правило["ruleId"]) Тогда СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = Сверка["errors"].Получить(Правило["ruleId"]); КонецЕсли;
            Индекс.Вставить(КлючСсылкиСопоставления(Идентичность), СтрокаДанных); Строки.Добавить(СтрокаДанных);
        КонецЦикла;
    КонецЦикла;
    Ссылки = ПрочитатьXMLКонтракт(Каталог + "/References.xml", "References", "references");
    Для Каждого Запись Из Поле(Ссылки, "entries") Цикл
        Идентичность = Поле(Запись, "identity"); Ключ = КлючСсылкиСопоставления(Идентичность);
        Если ЕстьПоле(Индекс, Ключ) Тогда Продолжить; КонецЕсли;
        ИмяОпределения = Поле(Запись, "predefinedName", Поле(Идентичность, "predefinedName", ""));
        Правило = ПоТипам.Получить(Поле(Идентичность, "type")); БезПравила = Правило = Неопределено;
        Если БезПравила Тогда
            Правило = Новый Структура("ruleId,sourceType,targetType,writeMode,uuidMatch,matchKeys,fields", НРег(Строка(Новый УникальныйИдентификатор)),
                Поле(Идентичность, "type"), ТипПриемникаПоКарте(Поле(Идентичность, "type"), Правила), "matchOnly", Ложь, Новый Массив, Новый Массив);
        КонецЕсли;
        СтрокаДанных = НоваяСтрокаПакетногоСопоставления(Идентичность, Поле(Запись, "searchFields"), "dependency", Правило, ИмяОпределения);
        Если ЕстьПоле(Сверка["errors"], Правило["ruleId"]) Тогда СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = Сверка["errors"].Получить(Правило["ruleId"]);
        ИначеЕсли БезПравила И ПустаяСтрока(ИмяОпределения) Тогда СтрокаДанных["status"] = "blocked"; СтрокаДанных["reason"] = НСтр("ru='Для зависимости отсутствует правило поиска.'"); КонецЕсли;
        Индекс.Вставить(Ключ, СтрокаДанных); Строки.Добавить(СтрокаДанных);
    КонецЦикла;
    Карта = Новый Соответствие;
    Если Не ПустаяСтрока(ПутьКарты) Тогда
        ДанныеКарты = ПрочитатьФайлКонтракта("mappings", ПутьКарты); ПроверитьНаправление(ДанныеКарты, Источник, Приемник);
        Для Каждого Запись Из Поле(ДанныеКарты, "entries") Цикл Карта.Вставить(КлючСсылкиСопоставления(Поле(Запись, "source")), Поле(Запись, "target")); КонецЦикла;
    КонецЕсли;
    // Проверяем повторно входные файлы после чтения, не связываем подпись с разными редакциями.
    ПовторнаяПодпись = ХешФайла(Путь) + ":" + Источник + ":" + Приемник;
    Если Не ПустаяСтрока(ПутьКарты) Тогда ПовторнаяПодпись = ПовторнаяПодпись + ":" + ХешФайла(ПутьКарты); КонецЕсли;
    Если Не ПустаяСтрока(ПутьПравил) Тогда ПовторнаяПодпись = ПовторнаяПодпись + ":" + ХешФайла(ПутьПравил); КонецЕсли;
    Если Подпись <> ПовторнаяПодпись Тогда ОшибкаКонтракта("preview.changed", НСтр("ru='Входные файлы изменились во время анализа.'")); КонецЕсли;
    Возврат Новый Структура("signature,packageId,rules,rows,mappings,schemaMap,metrics,constants", Подпись, Поле(Манифест, "packageId"), Правила, Строки, Карта, Сверка["table"], Новый Структура("queries,keyBatches,passes", 0, 0, 0), КонстантыПакета);
КонецФункции

Функция ПрочитатьПоляЦелейПакета(Строки, Правила, Метрика)
    Результат = Новый Соответствие;
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Нужные = Новый Массив; Поля = Новый Массив;
        Для Каждого СтрокаДанных Из Строки Цикл Если СтрокаДанных["rule"]["ruleId"] = Правило["ruleId"] И СтрокаДанных["status"] = "matched" И СтрокаДанных["role"] = "object" Тогда Нужные.Добавить(СтрокаДанных["target"]); КонецЕсли; КонецЦикла;
        Если Нужные.Количество() = 0 Тогда Продолжить; КонецЕсли;
        Описание = ОписаниеСсылочногоТипаВыгрузки(Правило["targetType"]); ТекстПолей = Новый Массив;
        Для Каждого ПолеПравила Из Правило["fields"] Цикл
            Если Не АктивноПолеПравилаПакета(ПолеПравила, Правило) Тогда Продолжить; КонецЕсли;
            ПолеДанных = МетаданныеПоляЦели(Описание, ПолеПравила["target"]);
            Если ПолеДанных.Имя = "ВерсияДанных" Тогда Продолжить; КонецЕсли;
            ТекстПолей.Добавить("Данные." + ПолеДанных.Имя + " КАК П" + XMLСтрока(Поля.Количество())); Поля.Добавить(ПолеДанных.Имя);
        КонецЦикла;
        Для Начало = 0 По Цел(Нужные.Количество() / 200) Цикл
            Порция = Новый Массив;
            Для Индекс = Начало * 200 По Мин((Начало + 1) * 200 - 1, Нужные.Количество() - 1) Цикл Порция.Добавить(Нужные[Индекс]); КонецЦикла;
            Если Порция.Количество() = 0 Тогда Продолжить; КонецЕсли;
            Запрос = Новый Запрос("ВЫБРАТЬ Данные.Ссылка КАК Ссылка" + ?(ТекстПолей.Количество() = 0, "", ", " + СтрСоединить(ТекстПолей, ", "))
                + " ИЗ " + Описание.ПолноеИмя() + " КАК Данные ГДЕ Данные.Ссылка В (&Ссылки)");
            Запрос.УстановитьПараметр("Ссылки", Порция); Метрика["queries"] = Метрика["queries"] + 1; Выборка = Запрос.Выполнить().Выбрать();
            Пока Выборка.Следующий() Цикл
                Значения = Новый Соответствие;
                Для Индекс = 0 По Поля.Количество() - 1 Цикл Значения.Вставить(Поля[Индекс], НормализоватьЗначение(Выборка["П" + XMLСтрока(Индекс)])); КонецЦикла;
                Результат.Вставить(Выборка.Ссылка, Значения);
            КонецЦикла;
        КонецЦикла;
    КонецЦикла;
    Возврат Результат;
КонецФункции

Функция ПостроитьПредпросмотрПакета(Путь, Источник, Приемник, ПутьКарты, ТаблицаРучных, ПутьПравил = "", ОжидаемаяПодпись = "", Режим = "") Экспорт
    Основание = ПрочитатьОснованиеПакета(Путь, Источник, Приемник, ПутьКарты, ПутьПравил, ОжидаемаяПодпись);
    Если Не ПустаяСтрока(Режим) Тогда
        Если СтрРазделить("matchOnly,createOrUpdate,createOnly,updateOnly,fillEmpty,skip", ",").Найти(Режим) = Неопределено Тогда ОшибкаКонтракта("preview.mode", НСтр("ru='Неизвестный режим предпросмотра.'")); КонецЕсли;
        Для Каждого Правило Из Основание["rules"]["objects"] Цикл Правило.Вставить("writeMode", Режим); КонецЦикла;
    КонецЕсли;
    Строки = ВыполнитьПакетноеСопоставление(Основание, РучныеЦелиИзТаблицы(ТаблицаРучных));
    Цели = ПрочитатьПоляЦелейПакета(Строки, Основание["rules"], Основание["metrics"]); Разрешенные = РазрешенныеСсылкиСопоставления(Строки);
    Таблица = ТаблицаТекстаПредпросмотра("Роль,ТипИсточника,UUIDИсточника,ИдентичностьИсточника,ТипПриемника,Статус,Метод,UUIDПриемника,РучнойUUID,Кандидаты,Ключи,ИсходныеДанные,Подтверждено,Действие,Причина");
    Различия = ТаблицаТекстаПредпросмотра("ТипИсточника,UUIDИсточника,Поле,Было,Будет,Решение");
    Для Каждого СтрокаДанных Из Строки Цикл
        СтрокаТаблицы = Таблица.Добавить(); СтрокаТаблицы.Роль = ?(СтрокаДанных["role"] = "object", НСтр("ru='Объект'"), НСтр("ru='Зависимость'"));
        СтрокаТаблицы.ТипИсточника = Поле(СтрокаДанных["identity"], "type"); СтрокаТаблицы.UUIDИсточника = Поле(СтрокаДанных["identity"], "uuid"); СтрокаТаблицы.ТипПриемника = СтрокаДанных["targetType"];
        СтрокаТаблицы.ИдентичностьИсточника = JSONИзЗначения(СтрокаДанных["identity"]);
        СтрокаТаблицы.Статус = ТекстСтатусаСопоставления(СтрокаДанных); СтрокаТаблицы.Метод = СтрокаДанных["method"]; СтрокаТаблицы.РучнойUUID = СтрокаДанных["manual"];
        СтрокаТаблицы.ИсходныеДанные = JSONИзЗначения(СтрокаДанных["fields"]); СтрокаТаблицы.Ключи = JSONИзЗначения(СтрокаДанных["keyEvidence"]);
        Если СтрокаДанных["status"] = "matched" Тогда СтрокаТаблицы.UUIDПриемника = НРег(Строка(СтрокаДанных["target"].УникальныйИдентификатор())); КонецЕсли;
        Кандидаты = Новый Массив;
        Для Каждого Кандидат Из СтрокаДанных["candidates"] Цикл Кандидаты.Добавить(НРег(Строка(Кандидат.УникальныйИдентификатор()))); КонецЦикла;
        СтрокаТаблицы.Кандидаты = СтрСоединить(Кандидаты, "; "); СтрокаТаблицы.Действие = ДействиеПредпросмотра(СтрокаДанных, СтрокаДанных["rule"]); СтрокаТаблицы.Причина = СтрокаДанных["reason"];
        Если СтрокаДанных["role"] <> "object" Или (СтрокаДанных["status"] <> "matched" И СтрокаДанных["status"] <> "notFound") Тогда Продолжить; КонецЕсли;
        ЕстьЦель = СтрокаДанных["status"] = "matched"; ЗначенияЦели = ?(ЕстьЦель, Цели.Получить(СтрокаДанных["target"]), Неопределено);
        Если ЕстьЦель И ЗначенияЦели = Неопределено Тогда СтрокаТаблицы.Действие = НСтр("ru='Заблокировано: цель исчезла'"); Продолжить; КонецЕсли;
        Для Каждого ПолеПравила Из СтрокаДанных["rule"]["fields"] Цикл
            Если Не ЕстьПоле(СтрокаДанных["fields"], ПолеПравила["source"]) Тогда Продолжить; КонецЕсли;
            Различие = Различия.Добавить(); Различие.ТипИсточника = СтрокаТаблицы.ТипИсточника; Различие.UUIDИсточника = СтрокаТаблицы.UUIDИсточника; Различие.Поле = ПолеПравила["target"];
            Узел = Поле(СтрокаДанных["fields"], ПолеПравила["source"]); Различие.Будет = JSONИзЗначения(Узел);
            Если Не АктивноПолеПравилаПакета(ПолеПравила, СтрокаДанных["rule"]) Тогда Различие.Решение = НСтр("ru='Явно исключено правилом приёмника'"); Продолжить; КонецЕсли;
            Попытка
                ПолеЦели = МетаданныеПоляЦели(ОписаниеСсылочногоТипаВыгрузки(СтрокаДанных["targetType"]), ПолеПравила["target"]);
                Было = ?(ЕстьЦель, ЗначенияЦели.Получить(ПолеПравила["target"]), Новый Структура("kind", "Undefined"));
                Различие.Было = ?(Было = Неопределено, НСтр("ru='Служебное значение не запрашивалось'"), JSONИзЗначения(Было));
                Если СлужебноеПолеСправочника(ПолеЦели.Имя) Тогда Различие.Решение = НСтр("ru='Служебное поле; обычная запись запрещена'"); Продолжить; КонецЕсли;
                Если Не ПолеПравила["write"] Тогда Различие.Решение = НСтр("ru='Не записывать: флаг выключен'"); Продолжить; КонецЕсли;
                Новое = РазрешитьЗначениеПакета(Узел, Разрешенные, Основание["rules"]);
                Если Не Новое["resolved"] Тогда ОшибкаКонтракта("preview.dependency", НСтр("ru='Значение ожидает разрешения ссылочной зависимости.'")); КонецЕсли;
                ПроверитьЗначениеПоляЦели(ПолеЦели, Новое["value"]); Различие.Будет = JSONИзЗначения(НормализоватьЗначение(Новое["value"]));
                Различие.Решение = РешениеПоляПредпросмотра(СтрокаДанных["rule"], ПолеПравила, ПолеЦели, Было, НормализоватьЗначение(Новое["value"]), ЕстьЦель);
                Если Не ЗначениеЗаполнено(Новое["value"]) И Поле(ПолеПравила, "emptyPolicy", "keep") <> "clear" Тогда Различие.Решение = НСтр("ru='Сохранить: очистка не разрешена'"); КонецЕсли;
                РежимПоля = Поле(СтрокаДанных["rule"], "writeMode");
                Если РежимПоля = "matchOnly" Или РежимПоля = "skip" Или (РежимПоля = "createOnly" И ЕстьЦель)
                    Или ((РежимПоля = "updateOnly" Или РежимПоля = "fillEmpty") И Не ЕстьЦель) Тогда
                    Различие.Решение = НСтр("ru='Не применять при выбранном режиме. '") + Различие.Решение;
                КонецЕсли;
            Исключение Различие.Решение = ОписаниеОшибки(); СтрокаТаблицы.Действие = НСтр("ru='Заблокировано: есть замечания к полям'"); КонецПопытки;
        КонецЦикла;
    КонецЦикла;
    ДобавитьПредпросмотрКонстант(Основание, Разрешенные, Таблица, Различия);
    Возврат Новый Структура("signature,packageId,matches,differences,schemaMap,metrics", Основание["signature"], Основание["packageId"], Таблица, Различия, Основание["schemaMap"], Основание["metrics"]);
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

Функция ТекстСтатусаСопоставления(СтрокаДанных)
    Статусы = Новый Соответствие;
    Статусы.Вставить("matched", НСтр("ru='Найден'"));
    Статусы.Вставить("notFound", НСтр("ru='Не найден'"));
    Статусы.Вставить("conflict", НСтр("ru='Конфликт'"));
    Статусы.Вставить("waiting", НСтр("ru='Ожидает зависимость'"));
    Статусы.Вставить("stale", НСтр("ru='Устаревшее соответствие'"));
    Статусы.Вставить("blocked", НСтр("ru='Заблокирован'"));
    Возврат Статусы.Получить(СтрокаДанных.status);
КонецФункции

Функция ДействиеПредпросмотра(СтрокаДанных, Правило)
    Если СтрокаДанных.role <> "object" Тогда
        Возврат НСтр("ru='Зависимость, без переноса'");
    КонецЕсли;
    Режим = Поле(Правило, "writeMode");
    Если Режим = "skip" Тогда
        Возврат НСтр("ru='Пропустить'");
    КонецЕсли;
    Если СтрокаДанных.status <> "matched" И СтрокаДанных.status <> "notFound" Тогда
        Возврат НСтр("ru='Заблокировано'");
    КонецЕсли;
    Если Режим = "matchOnly" Тогда
        Возврат НСтр("ru='Только сопоставление'");
    ИначеЕсли Режим = "createOnly" И СтрокаДанных.status = "matched" Тогда
        Возврат НСтр("ru='Пропустить: уже существует'");
    ИначеЕсли (Режим = "updateOnly" Или Режим = "fillEmpty") И СтрокаДанных.status = "notFound" Тогда
        Возврат НСтр("ru='Пропустить: не найден'");
    ИначеЕсли СтрокаДанных.status = "notFound" Тогда
        Возврат НСтр("ru='Предложение создания; проверки записи впереди'");
    КонецЕсли;
    Возврат ?(Режим = "fillEmpty", НСтр("ru='Предпросмотр заполнения пустых'"), НСтр("ru='Предпросмотр обновления'"));
КонецФункции

Функция РешениеПоляПредпросмотра(Правило, ПравилоПоля, ПолеМетаданных, Было, Новое, ЕстьЦель)
    Имя = ПолеМетаданных.Имя;
    Если СлужебноеПолеСправочника(Имя) Тогда
        Если Имя = "ЭтоГруппа" И ЕстьЦель И Не ТочноРавныПереносимыеЗначения(Было, Новое) Тогда
            ОшибкаКонтракта("preview.group", НСтр("ru='Совпавшие объекты имеют разные признаки группы.'"));
        КонецЕсли;
        Возврат НСтр("ru='Служебное поле; обычная запись запрещена'");
    КонецЕсли;
    Если Не Поле(ПравилоПоля, "write") Тогда
        Возврат НСтр("ru='Не записывать: флаг выключен'");
    КонецЕсли;
    Если ЕстьЦель И ТочноРавныПереносимыеЗначения(Было, Новое) Тогда
        Возврат НСтр("ru='Без изменений'");
    КонецЕсли;
    Если Имя = "ПометкаУдаления" И Не Поле(Правило, "allowDeletionMarkChange", Ложь) Тогда
        Возврат НСтр("ru='Не изменять пометку удаления: разрешение не задано'");
    КонецЕсли;
    Если Имя = "Код" И Не ЕстьПоле(ПравилоПоля, "codeNumberPolicy") И Не ЕстьПоле(Правило, "codeNumberPolicy") Тогда
        ОшибкаКонтракта("preview.code", НСтр("ru='Для изменения кода нужна явная политика сохранения или генерации.'"));
    КонецЕсли;
    Если Имя = "Код" И Поле(ПравилоПоля, "codeNumberPolicy", Поле(Правило, "codeNumberPolicy", "")) = "generate" Тогда
        Возврат НСтр("ru='Код источника не назначать: штатная генерация'");
    КонецЕсли;
    Если ЕстьЦель И Поле(Правило, "writeMode") = "fillEmpty" Тогда
        Старое = РазрешитьЗначениеПредпросмотра(Было, Новый Соответствие);
        Если Не Старое.resolved Или ЗначениеЗаполнено(Старое.value) Тогда
            Возврат НСтр("ru='Сохранить заполненное значение'");
        КонецЕсли;
    КонецЕсли;
    Возврат НСтр("ru='Различается; перед записью требуется план и подтверждение'");
КонецФункции

Функция СформироватьРазличияСправочника(Строки, Правило, Различия)
    Разрешенные = РазрешенныеСсылкиСопоставления(Строки);
    Действия = Новый Соответствие;
    Для Каждого СтрокаДанных Из Строки Цикл
        Если СтрокаДанных.role <> "object" Тогда
            Продолжить;
        КонецЕсли;
        Ключ = КлючСсылкиСопоставления(СтрокаДанных.identity);
        Действие = ДействиеПредпросмотра(СтрокаДанных, Правило);
        Действия.Вставить(Ключ, Действие);
        Если СтрокаДанных.status <> "matched" И СтрокаДанных.status <> "notFound" Тогда
            Продолжить;
        КонецЕсли;
        ЕстьЦель = СтрокаДанных.status = "matched";
        ДанныеЦели = ?(ЕстьЦель, СтрокаДанных.target.ПолучитьОбъект(), Неопределено);
        Если ЕстьЦель И ДанныеЦели = Неопределено Тогда
            Действия.Вставить(Ключ, НСтр("ru='Заблокировано: цель исчезла'") );
            Продолжить;
        КонецЕсли;
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            ИмяИсточника = Поле(ПолеПравила, "source");
            Если Не ЕстьПоле(СтрокаДанных.fields, ИмяИсточника) Тогда
                Продолжить; // Отсутствие поля не означает очистку.
            КонецЕсли;
            СтрокаРазличия = Различия.Добавить();
            СтрокаРазличия.UUIDИсточника = Поле(СтрокаДанных.identity, "uuid");
            СтрокаРазличия.Поле = Поле(ПолеПравила, "target");
            Узел = Поле(СтрокаДанных.fields, ИмяИсточника);
            СтрокаРазличия.Будет = JSONИзЗначения(Узел);
            Попытка
                ПолеМетаданных = МетаданныеПоляЦели(НайтиСправочникВыгрузки(СтрокаДанных.targetType), СтрокаРазличия.Поле);
                Было = ?(ЕстьЦель, НормализоватьЗначение(ДанныеЦели[ПолеМетаданных.Имя]), Новый Структура("kind", "Undefined"));
                СтрокаРазличия.Было = ?(ЕстьЦель, JSONИзЗначения(Было), НСтр("ru='Цели ещё нет'"));
                Если СлужебноеПолеСправочника(ПолеМетаданных.Имя) Тогда
                    Если ПолеМетаданных.Имя = "ЭтоГруппа" И ЕстьЦель И Не ТочноРавныПереносимыеЗначения(Было, Узел) Тогда
                        ОшибкаКонтракта("preview.group", НСтр("ru='Совпавшие объекты имеют разные признаки группы.'"));
                    КонецЕсли;
                    СтрокаРазличия.Решение = НСтр("ru='Служебное поле; обычная запись запрещена'");
                    Продолжить;
                КонецЕсли;
                Если Не Поле(ПолеПравила, "write") И Не СлужебноеПолеСправочника(ПолеМетаданных.Имя) Тогда
                    СтрокаРазличия.Решение = НСтр("ru='Не записывать: флаг выключен'");
                    Продолжить;
                КонецЕсли;
                Новое = РазрешитьЗначениеПредпросмотра(Узел, Разрешенные);
                Если Не Новое.resolved Тогда
                    ОшибкаКонтракта("preview.dependency", НСтр("ru='Значение ожидает разрешения ссылочной зависимости.'"));
                КонецЕсли;
                Если Не СлужебноеПолеСправочника(ПолеМетаданных.Имя) Тогда
                    ПроверитьЗначениеПоляЦели(ПолеМетаданных, Новое.value);
                КонецЕсли;
                СтрокаРазличия.Будет = JSONИзЗначения(НормализоватьЗначение(Новое.value));
                СтрокаРазличия.Решение = РешениеПоляПредпросмотра(Правило, ПолеПравила, ПолеМетаданных, Было,
                    НормализоватьЗначение(Новое.value), ЕстьЦель);
                Если Поле(ПолеПравила, "write") И Не ЗначениеЗаполнено(Новое.value) И Поле(ПолеПравила, "emptyPolicy", "keep") <> "clear" Тогда
                    СтрокаРазличия.Решение = НСтр("ru='Сохранить: очистка пустым значением не разрешена'");
                КонецЕсли;
                Режим = Поле(Правило, "writeMode");
                Если Режим = "matchOnly" Или Режим = "skip" Или (Режим = "createOnly" И ЕстьЦель)
                    Или ((Режим = "updateOnly" Или Режим = "fillEmpty") И Не ЕстьЦель) Тогда
                    СтрокаРазличия.Решение = НСтр("ru='Не применять при выбранном режиме. '") + СтрокаРазличия.Решение;
                КонецЕсли;
            Исключение
                СтрокаРазличия.Решение = ОписаниеОшибки();
                Действия.Вставить(Ключ, НСтр("ru='Заблокировано: есть замечания к полям'"));
            КонецПопытки;
        КонецЦикла;
    КонецЦикла;
    Возврат Действия;
КонецФункции

Функция ПостроитьПредпросмотрСправочника(Путь, Источник, Приемник, ПутьКарты, ТаблицаРучных, ОжидаемаяПодпись = "", РежимПредпросмотра = "") Экспорт
    Основание = ПрочитатьОснованиеПредпросмотра(Путь, Источник, Приемник, ПутьКарты, ОжидаемаяПодпись);
    Если Не ПустаяСтрока(РежимПредпросмотра) Тогда
        Если СтрРазделить("matchOnly,createOrUpdate,createOnly,updateOnly,fillEmpty,skip", ",").Найти(РежимПредпросмотра) = Неопределено Тогда
            ОшибкаКонтракта("preview.mode", НСтр("ru='Неизвестный режим предпросмотра.'"));
        КонецЕсли;
        // Локальное явное решение пользователя; неизменяемый файл пакета не редактируется.
        Основание.rule = ЗначениеИзJSON(JSONИзЗначения(Основание.rule));
        Основание.rule.Вставить("writeMode", РежимПредпросмотра);
    КонецЕсли;
    Строки = ВыполнитьСопоставлениеСправочника(Основание, РучныеЦелиИзТаблицы(ТаблицаРучных));
    Таблица = ТаблицаТекстаПредпросмотра("Роль,ТипИсточника,UUIDИсточника,Статус,Метод,UUIDПриемника,РучнойUUID,Кандидаты,Действие,Причина");
    Различия = ТаблицаТекстаПредпросмотра("UUIDИсточника,Поле,Было,Будет,Решение");
    Действия = СформироватьРазличияСправочника(Строки, Основание.rule, Различия);
    Для Каждого СтрокаДанных Из Строки Цикл
        СтрокаТаблицы = Таблица.Добавить();
        СтрокаТаблицы.Роль = ?(СтрокаДанных.role = "object", НСтр("ru='Объект'"), НСтр("ru='Зависимость'"));
        СтрокаТаблицы.ТипИсточника = Поле(СтрокаДанных.identity, "type");
        СтрокаТаблицы.UUIDИсточника = Поле(СтрокаДанных.identity, "uuid");
        СтрокаТаблицы.Статус = ТекстСтатусаСопоставления(СтрокаДанных);
        СтрокаТаблицы.Метод = СтрокаДанных.method;
        Если СтрокаДанных.target <> Неопределено Тогда
            СтрокаТаблицы.UUIDПриемника = НРег(Строка(СтрокаДанных.target.УникальныйИдентификатор()));
        КонецЕсли;
        СтрокаТаблицы.РучнойUUID = СтрокаДанных.manual;
        Кандидаты = Новый Массив;
        Для Каждого Кандидат Из СтрокаДанных.candidates Цикл
            Кандидаты.Добавить(НРег(Строка(Кандидат.УникальныйИдентификатор())));
        КонецЦикла;
        СтрокаТаблицы.Кандидаты = СтрСоединить(Кандидаты, "; ");
        СтрокаТаблицы.Действие = ?(СтрокаДанных.role = "object", Действия.Получить(КлючСсылкиСопоставления(СтрокаДанных.identity)), ДействиеПредпросмотра(СтрокаДанных, Основание.rule));
        СтрокаТаблицы.Причина = СтрокаДанных.reason;
    КонецЦикла;
    Возврат Новый Структура("signature,packageId,matches,differences", Основание.signature, Основание.packageId, Таблица, Различия);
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

Функция ПрочитатьОснованиеПредпросмотра(Путь, Источник, Приемник, ПутьКарты, ОжидаемаяПодпись)
    Подпись = ХешФайла(Путь) + ":" + Источник + ":" + Приемник;
    Если Не ПустаяСтрока(ПутьКарты) Тогда
        Подпись = Подпись + ":" + ХешФайла(ПутьКарты);
    КонецЕсли;
    Если Не ПустаяСтрока(ОжидаемаяПодпись) И ОжидаемаяПодпись <> Подпись Тогда
        ОшибкаКонтракта("preview.changed", НСтр("ru='Пакет, карта или участники изменились. Сбросьте прежнее сопоставление и повторите анализ.'"));
    КонецЕсли;
    Проверка = ПроверитьПакет(Путь, Источник, Приемник);
    Каталог = Проверка.workDirectory;
    // Подпись связывается именно с проверенным снимком, а не с повторным чтением исходного ZIP.
    Если Лев(Подпись, 64) <> ХешФайла(Каталог + "/container.exchange.zip") Тогда
        ОшибкаКонтракта("preview.changed", НСтр("ru='Исходный пакет изменился во время чтения.'"));
    КонецЕсли;
    Правила = ПрочитатьФайлКонтракта("rules", Каталог + "/Rules.json");
    Если Поле(Правила, "objects").Количество() <> 1 Тогда
        ОшибкаКонтракта("preview.scope", НСтр("ru='Первый сценарий ожидает одно правило справочника.'"));
    КонецЕсли;
    Правило = Поле(Правила, "objects")[0];
    Если Поле(Поле(Правило, "identity"), "kind") <> "sourceReference" Тогда
        ОшибкаКонтракта("preview.scope", НСтр("ru='Виртуальные объекты пока не подключены к этому предпросмотру.'"));
    КонецЕсли;
    ОписаниеЦели = НайтиСправочникВыгрузки(Поле(Правило, "targetType"));
    Схема = ПрочитатьXMLКонтракт(Каталог + "/Metadata.xml", "Metadata", "metadata");
    СхемаОбъекта = Неопределено;
    Для Каждого Объект Из Поле(Схема, "objects") Цикл
        Если Поле(Объект, "name") = Поле(Правило, "sourceType") И Поле(Объект, "kind") = "Catalog" Тогда
            СхемаОбъекта = Объект;
        КонецЕсли;
    КонецЦикла;
    Если СхемаОбъекта = Неопределено Тогда
        ОшибкаКонтракта("preview.schema", НСтр("ru='В пакете отсутствует схема исходного справочника.'"));
    КонецЕсли;
    ЦелеваяСхема = ОписаниеСправочникаВыгрузки(ОписаниеЦели, Новый Массив);
    Если Поле(СхемаОбъекта, "hierarchy") <> ЦелеваяСхема.hierarchy Тогда
        ОшибкаКонтракта("preview.schema.hierarchy", НСтр("ru='Виды иерархии справочников различаются.'"));
    КонецЕсли;
    Для Каждого Владелец Из Поле(СхемаОбъекта, "ownerTypes") Цикл
        Если ЦелеваяСхема.ownerTypes.Найти(Владелец) = Неопределено Тогда
            ОшибкаКонтракта("preview.schema.owner", НСтр("ru='Тип владельца источника отсутствует среди владельцев приёмника.'"));
        КонецЕсли;
    КонецЦикла;
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        Исходное = ОписаниеПоляСхемы(СхемаОбъекта, Поле(ПолеПравила, "source"));
        Целевое = МетаданныеПоляЦели(ОписаниеЦели, Поле(ПолеПравила, "target"));
        ПроверитьСовместимостьТиповПредпросмотра(Поле(Исходное, "type"), КодироватьОписаниеТипов(Целевое.Тип));
    КонецЦикла;
    Объекты = Новый Массив;
    Манифест = ПрочитатьМанифест(Каталог + "/Manifest.xml");
    Для Каждого ФайлЧасти Из Поле(Манифест, "files") Цикл
        Если Не ДопустимоеИмяЧасти(Поле(ФайлЧасти, "name")) Тогда
            Продолжить;
        КонецЕсли;
        Имя = СтрРазделить(Поле(ФайлЧасти, "name"), "/")[1];
        Часть = ПрочитатьЧастьДанных(Каталог + "/" + Имя);
        Если Часть.registerSets.Количество() + Часть.independentRecords.Количество() + Часть.constants.Количество() <> 0 Тогда
            ОшибкаКонтракта("preview.scope", НСтр("ru='Этот предпросмотр пока поддерживает только шапку справочника.'"));
        КонецЕсли;
        Для Каждого Объект Из Часть.objects Цикл
            Если Поле(Объект, "type") <> Поле(Правило, "sourceType") Или Поле(Объект, "ruleId") <> Поле(Правило, "ruleId")
                Или Поле(Объект, "tableParts").Количество() + Поле(Объект, "registerSetIds").Количество() > 0 Тогда
                ОшибкаКонтракта("preview.scope", НСтр("ru='Состав объекта выходит за пределы выбранного правила шапки справочника.'"));
            КонецЕсли;
            Для Каждого Пара Из Поле(Объект, "fields") Цикл
                ПолеЦелиПравила(Правило, Пара.Ключ);
            КонецЦикла;
            Объекты.Добавить(Объект);
        КонецЦикла;
    КонецЦикла;
    Карта = Новый Соответствие;
    Если Не ПустаяСтрока(ПутьКарты) Тогда
        ДанныеКарты = ПрочитатьФайлКонтракта("mappings", ПутьКарты);
        ПроверитьНаправление(ДанныеКарты, Источник, Приемник);
        Для Каждого Запись Из Поле(ДанныеКарты, "entries") Цикл
            Карта.Вставить(КлючСсылкиСопоставления(Поле(Запись, "source")), Поле(Запись, "target"));
        КонецЦикла;
        Если Прав(Подпись, 64) <> ХешФайла(ПутьКарты) Тогда
            ОшибкаКонтракта("preview.changed", НСтр("ru='Карта изменилась во время чтения.'"));
        КонецЕсли;
    КонецЕсли;
    Ссылки = ПрочитатьXMLКонтракт(Каталог + "/References.xml", "References", "references");
    Возврат Новый Структура("signature,packageId,rule,objects,references,mappings", Подпись, Поле(Манифест, "packageId"), Правило,
        Объекты, Поле(Ссылки, "entries"), Карта);
КонецФункции

Функция СтрокиЗадачСопоставления(Основание)
    Строки = Новый Соответствие;
    Для Каждого Объект Из Основание.objects Цикл
        Идентичность = Поле(Объект, "id");
        Поля = Поле(Объект, "fields");
        ИмяОпределения = Поле(Идентичность, "predefinedName", "");
        Если ЕстьПоле(Поля, "ИмяПредопределенныхДанных") Тогда
            ИмяОпределения = Поле(Поле(Поля, "ИмяПредопределенныхДанных"), "value", "");
        КонецЕсли;
        Строки.Вставить(КлючСсылкиСопоставления(Идентичность), НоваяСтрокаСопоставления(Идентичность, Поля,
            "object", Поле(Основание.rule, "targetType"), ИмяОпределения));
    КонецЦикла;
    Для Каждого Запись Из Основание.references Цикл
        Идентичность = Поле(Запись, "identity");
        Ключ = КлючСсылкиСопоставления(Идентичность);
        Если Не ЕстьПоле(Строки, Ключ) Тогда
            Строки.Вставить(Ключ, НоваяСтрокаСопоставления(Идентичность, Поле(Запись, "searchFields"), "dependency", Поле(Идентичность, "type")));
        КонецЕсли;
        ИмяОпределения = Поле(Запись, "predefinedName", Поле(Идентичность, "predefinedName", ""));
        Если Не ПустаяСтрока(ИмяОпределения) Тогда
            Если Не ПустаяСтрока(Строки.Получить(Ключ).predefinedName) И Строки.Получить(Ключ).predefinedName <> ИмяОпределения Тогда
                ОшибкаКонтракта("preview.predefined", НСтр("ru='Объект и реестр ссылок содержат разные предопределённые имена.'"));
            КонецЕсли;
            Строки.Получить(Ключ).predefinedName = ИмяОпределения;
        КонецЕсли;
    КонецЦикла;
    Возврат Строки;
КонецФункции

Процедура ПроверитьОднозначностьЦелей(Строки, Правило)
    Использованные = Новый Соответствие;
    Для Каждого Пара Из Строки Цикл
        СтрокаДанных = Пара.Значение;
        Если СтрокаДанных.status <> "matched" Тогда
            Продолжить;
        КонецЕсли;
        КлючЦели = КаноническийКлюч(НормализоватьЗначение(СтрокаДанных.target));
        Первая = Использованные.Получить(КлючЦели);
        Если Первая = Неопределено Тогда
            Использованные.Вставить(КлючЦели, СтрокаДанных);
        ИначеЕсли Не (СтрокаДанных.method = "manual" И Первая.method = "manual" И Поле(Правило, "writeMode") = "matchOnly") Тогда
            Первая.status = "conflict";
            Первая.reason = НСтр("ru='Несколько исходных объектов указывают на одну цель.'");
            СтрокаДанных.status = "conflict";
            СтрокаДанных.reason = Первая.reason;
        КонецЕсли;
    КонецЦикла;
КонецПроцедуры

Функция ВыполнитьСопоставлениеСправочника(Основание, Ручные)
    Индекс = СтрокиЗадачСопоставления(Основание);
    Строки = Новый Массив;
    Для Каждого Пара Из Индекс Цикл
        Строки.Добавить(Пара.Значение);
        Попытка
            ПрименитьНачальноеСопоставление(Пара.Значение, Ручные, Основание.mappings,
                Пара.Значение.role = "object" И Поле(Основание.rule, "uuidMatch"));
        Исключение
            Пара.Значение.status = "blocked";
            Пара.Значение.reason = ОписаниеОшибки();
        КонецПопытки;
    КонецЦикла;
    Для Проход = 1 По Строки.Количество() + 1 Цикл
        Разрешенные = РазрешенныеСсылкиСопоставления(Строки);
        Новых = 0;
        Для Каждого СтрокаДанных Из Строки Цикл
            Если СтрокаДанных.role <> "object" Или (СтрокаДанных.status <> "pending" И СтрокаДанных.status <> "waiting"
                И Не (Проход = 1 И СтрокаДанных.method = "uuid")) Тогда
                Продолжить;
            КонецЕсли;
            Попытка
                СопоставитьПоКлючам(СтрокаДанных, Основание.rule, Разрешенные);
                Если СтрокаДанных.status = "matched" Тогда
                    Новых = Новых + 1;
                КонецЕсли;
            Исключение
                СтрокаДанных.status = "blocked";
                СтрокаДанных.reason = ОписаниеОшибки();
            КонецПопытки;
        КонецЦикла;
        Если Новых = 0 Тогда
            Прервать;
        КонецЕсли;
    КонецЦикла;
    ПроверитьОднозначностьЦелей(Индекс, Основание.rule);
    Для Проход = 1 По Строки.Количество() Цикл
        Изменено = Ложь;
        Разрешенные = РазрешенныеСсылкиСопоставления(Строки);
        Для Каждого СтрокаДанных Из Строки Цикл
            Если СтрокаДанных.status = "pending" Тогда
                СтрокаДанных.status = "waiting";
                СтрокаДанных.reason = НСтр("ru='Для зависимости требуется ручное или сохранённое соответствие.'");
            КонецЕсли;
            Если СтрокаДанных.status <> "matched" Тогда
                Продолжить;
            КонецЕсли;
            Для Каждого Ключ Из СтрокаДанных.keyDependencies Цикл
                Если Не ЕстьПоле(Разрешенные, Ключ) Тогда
                    СтрокаДанных.status = "waiting";
                    СтрокаДанных.reason = НСтр("ru='Результат ключа утрачен из-за конфликта зависимости.'");
                    Изменено = Истина;
                    Прервать;
                КонецЕсли;
            КонецЦикла;
        КонецЦикла;
        Если Не Изменено Тогда
            Прервать;
        КонецЕсли;
    КонецЦикла;
    Возврат Строки;
КонецФункции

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
            ПолеПравила.Вставить("export", СтрокаКолонки.Выгружать); ПолеПравила.Вставить("search", СтрокаКолонки.Искать); ПолеПравила.Вставить("write", СтрокаКолонки.Записывать);
        КонецЦикла;
        Если Колонки.Количество() > 0 Тогда Набор.Вставить("columnMappings", Карта); КонецЕсли;
        Если Колонки.Количество() > 0 Тогда
            НовыеПоляКлючей = Новый Массив;
            Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл Если Поле(ПолеПравила, "search", Ложь) И НовыеПоляКлючей.Найти(Поле(ПолеПравила, "source")) = Неопределено Тогда НовыеПоляКлючей.Добавить(Поле(ПолеПравила, "source")); КонецЕсли; КонецЦикла;
            Изменен = СтарыеПоляКлючей.Количество() <> НовыеПоляКлючей.Количество();
            Для Каждого Имя Из НовыеПоляКлючей Цикл Если Не ЕстьПоле(СтарыеПоляКлючей, Имя) Тогда Изменен = Истина; КонецЕсли; КонецЦикла;
            Если Изменен Тогда
                Ключи = Новый Массив; Если НовыеПоляКлючей.Количество() > 0 Тогда Ключи.Добавить(НовыеПоляКлючей); КонецЕсли; Правило.Вставить("matchKeys", Ключи);
            КонецЕсли;
        КонецЕсли;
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
            СтрокаДанных.Выгружать = ?(Авто, Истина, Поле(ПолеПравила, "export")); СтрокаДанных.Искать = Поле(ПолеПравила, "search", Ложь); СтрокаДанных.Записывать = Поле(ПолеПравила, "write");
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
    Для Каждого Старое Из Поле(Исходные, "objects") Цикл
        Для Каждого Новое Из Поле(Правила, "objects") Цикл
            Если Поле(Старое, "ruleId") = Поле(Новое, "ruleId") И (Поле(Поле(Старое, "identity"), "kind") = "virtual" Или Поле(Поле(Новое, "identity"), "kind") = "virtual")
                И (Не ТочноРавныПереносимыеЗначения(Поле(Старое, "identity"), Поле(Новое, "identity")) Или Не ТочноРавныПереносимыеЗначения(Поле(Старое, "sourceType"), Поле(Новое, "sourceType"))) Тогда
                ОшибкаКонтракта("rules.identity.migration", НСтр("ru='Состав виртуального ключа нельзя менять с прежним ID правила. Требуется явная миграция соответствий или отдельное новое правило.'"));
            КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Если Поле(Исходные, "rulesId") = Поле(Правила, "rulesId") И Не РавныЗначенияКонтракта(Исходные, Правила) Тогда
        Правила.Вставить("revision", Поле(Исходные, "revision") + 1);
    КонецЕсли;
    ПроверитьКонтракт("rules", Правила);
КонецПроцедуры

Функция КаноническийКлюч(Данные) Экспорт
    // Учитываются все JSON-поля, включая снимки, правила и журналы.
    // Сортировка UTF-8 hex исключает влияние регистра/локали на порядок ключей.
    Если ЭтоОбъектJSON(Данные) Тогда
        Результат = "O"; Имена = Новый ТаблицаЗначений;
        Имена.Колонки.Добавить("Порядок", Новый ОписаниеТипов("Строка")); Имена.Колонки.Добавить("Имя", Новый ОписаниеТипов("Строка"));
        Для Каждого Пара Из Данные Цикл
            СтрокаИмени = Имена.Добавить(); СтрокаИмени.Имя = Пара.Ключ;
            СтрокаИмени.Порядок = ПолучитьHexСтрокуИзДвоичныхДанных(ПолучитьДвоичныеДанныеИзСтроки(Пара.Ключ, КодировкаТекста.UTF8));
        КонецЦикла;
        Имена.Сортировать("Порядок");
        Для Каждого СтрокаИмени Из Имена Цикл
            Имя = СтрокаИмени.Имя;
            Результат = Результат + КаноническийКлюч(Имя) + КаноническийКлюч(Поле(Данные, Имя));
        КонецЦикла;
        Возврат Результат + "E";
    ИначеЕсли ТипЗнч(Данные) = Тип("Массив") Тогда
        Результат = "A";
        Для Каждого Элемент Из Данные Цикл
            Результат = Результат + КаноническийКлюч(Элемент);
        КонецЦикла;
        Возврат Результат + "E";
    КонецЕсли;
    Текст = JSONИзЗначения(Данные);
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
            ПроверитьУникальныеИмена(Поле(Правило, "fields"), "target", "rules.fields");
            ПроверитьУникальныеИмена(Поле(Правило, "datasets"), "name", "rules.datasets");
            Если Поле(Поле(Правило, "identity"), "kind") = "virtual" Тогда
                Если Не ЕстьПоле(Правило, "sourceType") Или Поле(Правило, "uuidMatch") Или Поле(Правило, "preserveSourceUuid") Тогда
                    ОшибкаКонтракта("rules.virtual", НСтр("ru='Для виртуального объекта нужно устойчивое исходное имя, UUID-политики должны быть выключены.'"));
                КонецЕсли;
            КонецЕсли;
            Если Поле(Поле(Правило, "identity"), "kind") = "sourceReference" И Не ЕстьПоле(Правило, "sourceType") Тогда
                ОшибкаКонтракта("rules.identity", НСтр("ru='Для исходной ссылки требуется исходный тип.'"));
            КонецЕсли;
            Если ЭтоИмяКонстанты(Поле(Правило, "sourceType", "")) Или ЭтоИмяКонстанты(Поле(Правило, "targetType")) Или Поле(Поле(Правило, "identity"), "kind") = "constant" Тогда ПроверитьПравилоКонстанты(Правило); КонецЕсли;
            Для Каждого Набор Из Поле(Правило, "datasets") Цикл
                Если Поле(Набор, "provider") = "query" Тогда
                    Если ПустаяСтрока(Поле(Набор, "queryText", "")) Или Не ЕстьПоле(Набор, "resultIndex") Тогда
                        ОшибкаКонтракта("rules.dataset", НСтр("ru='Для запроса нужны текст и явный индекс результата.'"));
                    КонецЕсли;
                КонецЕсли;
            КонецЦикла;
        КонецЦикла;
    ИначеЕсли Вид = "metadata" Тогда
        ПроверитьУникальныеИмена(Поле(Данные, "objects"), "name", "metadata.objects");
        Для Каждого Объект Из Поле(Данные, "objects") Цикл
            ПроверитьУникальныеИмена(Поле(Объект, "fields"), "name", "metadata.fields");
            ПроверитьУникальныеИмена(Поле(Объект, "tableParts"), "name", "metadata.tableParts");
        КонецЦикла;
    ИначеЕсли Вид = "references" Или Вид = "mappings" Тогда
        Ключи = Новый Соответствие;
        Для Каждого Запись Из Поле(Данные, "entries") Цикл
            Идентичность = Поле(Запись, ?(Вид = "references", "identity", "source"));
            ПроверитьИдентичность(Идентичность);
            ДобавитьУникальныйКлюч(Ключи, КаноническийКлюч(Идентичность), Вид);
            Если Вид = "mappings" Тогда
                ПроверитьИдентичность(Поле(Запись, "target"));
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

Функция КлючСсылкиСопоставления(Идентичность)
    Если Не ЕстьПоле(Идентичность, "uuid") Тогда
        ПроверитьИдентичность(Новый Структура("type,ruleId,typedKey", Поле(Идентичность, "type"), Поле(Идентичность, "ruleId"), Поле(Идентичность, "typedKey")));
        Возврат ПолучитьHexСтрокуИзДвоичныхДанных(ПолучитьДвоичныеДанныеИзСтроки(КаноническийКлюч(Новый Структура("type,ruleId,typedKey", Поле(Идентичность, "type"), Поле(Идентичность, "ruleId"), Поле(Идентичность, "typedKey")))));
    КонецЕсли;
    Возврат КаноническийКлюч(Новый Структура("type,uuid", Поле(Идентичность, "type"), Поле(Идентичность, "uuid")));
КонецФункции

Функция СуществующаяЦельСопоставления(ТипЦели, UUID)
    Описание = НайтиСправочникВыгрузки(ТипЦели);
    Идентификатор = Новый УникальныйИдентификатор(UUID);
    Ссылка = Справочники[Описание.Имя].ПолучитьСсылку(Идентификатор);
    Если Ссылка.Пустая() Или Ссылка.ПолучитьОбъект() = Неопределено Тогда
        Возврат Неопределено;
    КонецЕсли;
    Возврат Ссылка;
КонецФункции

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

Функция НоваяСтрокаСопоставления(Идентичность, Поля, Роль, ТипЦели, ПредопределенноеИмя = "")
    Если ЕстьПоле(Идентичность, "typedKey") Тогда
        ОшибкаКонтракта("match.identity", НСтр("ru='Первый сценарий ожидает обычные ссылочные идентификаторы.'"));
    КонецЕсли;
    НайтиСправочникВыгрузки(ТипЦели);
    Если ПустаяСтрока(ПредопределенноеИмя) И ЕстьПоле(Поля, "Предопределенный") Тогда
        Если Поле(Поле(Поля, "Предопределенный"), "value", Ложь) = Истина Тогда
            ОшибкаКонтракта("match.predefined", НСтр("ru='Для предопределённого элемента нужно передать машинное имя определения.'"));
        КонецЕсли;
    КонецЕсли;
    Возврат Новый Структура("identity,fields,role,targetType,predefinedName,status,reason,target,method,candidates,manual,keyDependencies,uuidTarget",
        Идентичность, Поля, Роль, ТипЦели, ПредопределенноеИмя, "pending", "", Неопределено, "", Новый Массив, "", Новый Массив, Неопределено);
КонецФункции

Процедура ПринятьЦельСопоставления(СтрокаДанных, Ссылка, Метод)
    Если ПустаяСтрока(СтрокаДанных.predefinedName) И Не ПустаяСтрока(Ссылка.ИмяПредопределенныхДанных) Тогда
        ОшибкаКонтракта("match.predefined", НСтр("ru='Обычный элемент нельзя сопоставить с предопределённым в этом сценарии.'"));
    КонецЕсли;
    Если ЕстьПоле(СтрокаДанных.fields, "ЭтоГруппа") Тогда
        Если Не ТочноРавныПереносимыеЗначения(Поле(СтрокаДанных.fields, "ЭтоГруппа"), НормализоватьЗначение(Ссылка.ЭтоГруппа)) Тогда
            ОшибкаКонтракта("match.group", НСтр("ru='Нельзя сопоставить группу справочника с обычным элементом.'"));
        КонецЕсли;
    КонецЕсли;
    СтрокаДанных.target = Ссылка;
    СтрокаДанных.method = Метод;
    СтрокаДанных.status = "matched";
    Если Метод = "uuid" Тогда
        СтрокаДанных.uuidTarget = Ссылка;
    КонецЕсли;
    СтрокаДанных.reason = "";
КонецПроцедуры

Процедура ПрименитьНачальноеСопоставление(СтрокаДанных, Ручные, Карта, UUIDРазрешен)
    Ключ = КлючСсылкиСопоставления(СтрокаДанных.identity);
    UUID = Ручные.Получить(Ключ);
    Если UUID <> Неопределено Тогда
        СтрокаДанных.manual = UUID;
        Цель = СуществующаяЦельСопоставления(СтрокаДанных.targetType, UUID);
        Если Цель = Неопределено Тогда
            СтрокаДанных.status = "stale";
            СтрокаДанных.reason = НСтр("ru='Ручная цель не существует.'");
        Иначе
            ПринятьЦельСопоставления(СтрокаДанных, Цель, "manual");
        КонецЕсли;
        Возврат;
    КонецЕсли;
    Если ЕстьПоле(Карта, Ключ) Тогда
        Сохраненная = Карта.Получить(Ключ);
        Если Поле(Сохраненная, "type") <> СтрокаДанных.targetType Тогда
            ОшибкаКонтракта("match.mapping", НСтр("ru='Сохранённое соответствие указывает на другой целевой тип.'"));
        КонецЕсли;
        Цель = СуществующаяЦельСопоставления(СтрокаДанных.targetType, Поле(Сохраненная, "uuid"));
        Если Цель = Неопределено Тогда
            СтрокаДанных.status = "stale";
            СтрокаДанных.reason = НСтр("ru='Сохранённая цель не существует. Автоматическая замена соответствия запрещена.'");
        Иначе
            ПринятьЦельСопоставления(СтрокаДанных, Цель, "savedMapping");
        КонецЕсли;
        Возврат;
    КонецЕсли;
    Если Не ПустаяСтрока(СтрокаДанных.predefinedName) Тогда
        Описание = НайтиСправочникВыгрузки(СтрокаДанных.targetType);
        Запрос = Новый Запрос("ВЫБРАТЬ Данные.Ссылка ИЗ " + Описание.ПолноеИмя()
            + " КАК Данные ГДЕ Данные.ИмяПредопределенныхДанных = &Имя");
        Запрос.УстановитьПараметр("Имя", СтрокаДанных.predefinedName);
        Выборка = Запрос.Выполнить().Выбрать();
        Пока Выборка.Следующий() Цикл
            Если ТочноРавныПереносимыеЗначения(НормализоватьЗначение(Выборка.Ссылка.ИмяПредопределенныхДанных), НормализоватьЗначение(СтрокаДанных.predefinedName)) Тогда
                СтрокаДанных.candidates.Добавить(Выборка.Ссылка);
                Если СтрокаДанных.candidates.Количество() = 2 Тогда
                    Прервать;
                КонецЕсли;
            КонецЕсли;
        КонецЦикла;
        Если СтрокаДанных.candidates.Количество() = 1 Тогда
            ПринятьЦельСопоставления(СтрокаДанных, СтрокаДанных.candidates[0], "predefined");
        Иначе
            СтрокаДанных.status = "blocked";
            СтрокаДанных.reason = НСтр("ru='Предопределённое значение отсутствует или неоднозначно. Создание запрещено; нужно ручное решение.'");
        КонецЕсли;
        Возврат;
    КонецЕсли;
    Если UUIDРазрешен И ПустаяСтрока(СтрокаДанных.predefinedName) Тогда
        Цель = СуществующаяЦельСопоставления(СтрокаДанных.targetType, Поле(СтрокаДанных.identity, "uuid"));
        Если Цель <> Неопределено Тогда
            ПринятьЦельСопоставления(СтрокаДанных, Цель, "uuid");
        КонецЕсли;
    КонецЕсли;
КонецПроцедуры

Функция РазрешенныеСсылкиСопоставления(Строки)
    Результат = Новый Соответствие;
    Для Каждого СтрокаДанных Из Строки Цикл
        Если СтрокаДанных.status = "matched" Тогда
            Результат.Вставить(КлючСсылкиСопоставления(СтрокаДанных.identity), СтрокаДанных.target);
        КонецЕсли;
    КонецЦикла;
    Возврат Результат;
КонецФункции

Процедура СопоставитьПоКлючам(СтрокаДанных, Правило, Разрешенные)
    Кандидаты = Новый Массив;
    Ожидает = Ложь;
    Использованные = Новый Массив;
    ДостаточныхКлючей = 0;
    СтрокаДанных.keyDependencies = Новый Массив;
    Для Каждого Ключ Из Поле(Правило, "matchKeys") Цикл
        Имена = Новый Массив;
        Значения = Новый Массив;
        Достаточен = Истина;
        Для Каждого Имя Из Ключ Цикл
            Если Не ЕстьПоле(СтрокаДанных.fields, Имя) Тогда
                ОшибкаКонтракта("match.key", НСтр("ru='Поле ключа отсутствует в пакете.'"));
            КонецЕсли;
            Узел = Поле(СтрокаДанных.fields, Имя);
            Значение = РазрешитьЗначениеПредпросмотра(Узел, Разрешенные);
            Если Не Значение.resolved Тогда
                Ожидает = Истина;
                Достаточен = Ложь;
                Продолжить;
            КонецЕсли;
            Если Поле(Узел, "kind") = "Ref" Тогда
                Использованные.Добавить(КлючСсылкиСопоставления(Узел));
            КонецЕсли;
            Если Не ЗначениеЗаполнено(Значение.value) Тогда
                Достаточен = Ложь;
            КонецЕсли;
            Имена.Добавить(ПолеЦелиПравила(Правило, Имя));
            Значения.Добавить(Значение.value);
        КонецЦикла;
        Если Не Достаточен Тогда
            Продолжить;
        КонецЕсли;
        ДостаточныхКлючей = ДостаточныхКлючей + 1;
        Для Каждого Цель Из КандидатыПоТочномуКлючу(НайтиСправочникВыгрузки(СтрокаДанных.targetType), Имена, Значения) Цикл
            Если Кандидаты.Найти(Цель) = Неопределено Тогда
                Кандидаты.Добавить(Цель);
            КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    СтрокаДанных.candidates = Кандидаты;
    Если Кандидаты.Количество() > 1 Тогда
        СтрокаДанных.status = "conflict";
        СтрокаДанных.reason = НСтр("ru='Несколько кандидатов или противоречащие результаты ключей.'");
        СтрокаДанных.target = Неопределено;
    ИначеЕсли Ожидает Тогда
        СтрокаДанных.status = "waiting";
        СтрокаДанных.reason = НСтр("ru='Ключ ожидает разрешения ссылочной зависимости.'");
        СтрокаДанных.target = Неопределено;
    ИначеЕсли Кандидаты.Количество() = 1 Тогда
        Если СтрокаДанных.method = "uuid" И СтрокаДанных.uuidTarget <> Кандидаты[0] Тогда
            СтрокаДанных.status = "conflict";
            СтрокаДанных.reason = НСтр("ru='UUID и ключ поиска указывают на разные объекты.'");
            СтрокаДанных.target = Неопределено;
        Иначе
            ПринятьЦельСопоставления(СтрокаДанных, Кандидаты[0], ?(СтрокаДанных.method = "uuid", "uuid", "businessKey"));
            СтрокаДанных.keyDependencies = Использованные;
        КонецЕсли;
    ИначеЕсли ДостаточныхКлючей = 0 И СтрокаДанных.method <> "uuid" Тогда
        СтрокаДанных.status = "blocked";
        СтрокаДанных.reason = НСтр("ru='Нет достаточного непустого ключа. Требуется ручное сопоставление; отсутствие объекта не доказано.'");
    ИначеЕсли СтрокаДанных.method <> "uuid" Тогда
        СтрокаДанных.status = "notFound";
        СтрокаДанных.reason = НСтр("ru='По достаточным точным ключам объект не найден.'");
    КонецЕсли;
КонецПроцедуры

Функция СхемаПравилАвтовыгрузки(JSONПравил, Источник) Экспорт
    Правила = ЗначениеИзJSON(JSONПравил); ПроверитьКонтракт("rules", Правила);
    Если Поле(Правила, "sourceParticipantId") <> Источник Тогда
        ОшибкаКонтракта("metadata.direction", НСтр("ru='Профиль источника не соответствует правилам.'"));
    КонецЕсли;
    Схема = Новый Структура("formatVersion,participantId,configuration,objects", 1, Источник, СведенияОКонфигурацииВыгрузки(), Новый Массив);
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Если ЭтоИмяКонстанты(Поле(Правило, "sourceType", "")) Тогда
            ПроверитьПравилоКонстанты(Правило); Схема.objects.Добавить(СхемаКонстантыОбмена(Поле(Правило, "sourceType"))); Продолжить;
        КонецЕсли;
        Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType", ""));
        ДополнитьСхемуАвтовыгрузки(Схема, Описание, ПоляПравилаАвтовыгрузки(Правило));
    КонецЦикла;
    ПроверитьКонтракт("metadata", Схема);
    Возврат Схема;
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
    Если СтрРазделить("Справочник,Документ,ПланВидовХарактеристик,ПланСчетов", ",").Найти(Вид) = Неопределено Тогда
        ОшибкаКонтракта("export.type", НСтр("ru='Неподдерживаемый вид ссылочной зависимости.'"));
    КонецЕсли;
    Описание = Метаданные.НайтиПоПолномуИмени(Имя);
    Если Описание = Неопределено Тогда
        ОшибкаКонтракта("export.type", НСтр("ru='Исходный тип отсутствует в метаданных.'"));
    КонецЕсли;
    Возврат Описание;
КонецФункции

Функция ДобавитьОтборыИзТаблицы(Правила, Отборы) Экспорт
    Для Каждого Правило Из Поле(Правила, "objects") Цикл Правило.Вставить("filters", Новый Массив); КонецЦикла;
    Для Каждого СтрокаОтбора Из Отборы Цикл
        Найдено = Ложь;
        Для Каждого Правило Из Поле(Правила, "objects") Цикл
            Если Поле(Правило, "sourceType", "") = СтрокаОтбора.Объект Тогда
                Значения = ЗначениеИзJSON(СтрокаОтбора.Значения);
                Если ТипЗнч(Значения) <> Тип("Массив") Тогда ОшибкаКонтракта("export.filter", НСтр("ru='Значения отбора задаются массивом типизированных значений.'")); КонецЕсли;
                Правило.filters.Добавить(Новый Структура("field,operator,values", СтрокаОтбора.Поле, СтрокаОтбора.Оператор, Значения)); Найдено = Истина;
            КонецЕсли;
        КонецЦикла;
        Если Не Найдено Тогда ОшибкаКонтракта("export.filter", НСтр("ru='В отборе указан невыбранный объект.'")); КонецЕсли;
    КонецЦикла;
    ПроверитьКонтракт("rules", Правила);
    Возврат Правила;
КонецФункции

Функция ОтборыПравилВТаблицу(Правила) Экспорт
    Таблица = ТаблицаТекстаПредпросмотра("Объект,Поле,Оператор,Значения");
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Для Каждого Отбор Из Поле(Правило, "filters", Новый Массив) Цикл
            СтрокаОтбора = Таблица.Добавить(); СтрокаОтбора.Объект = Поле(Правило, "sourceType");
            СтрокаОтбора.Поле = Поле(Отбор, "field"); СтрокаОтбора.Оператор = Поле(Отбор, "operator");
            СтрокаОтбора.Значения = JSONИзЗначения(Поле(Отбор, "values"));
        КонецЦикла;
    КонецЦикла;
    Возврат Таблица;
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
    Виды.Вставить("ПланСчетов", "AccountPlan");
    Объект = Новый Структура("kind,name,fields,tableParts,ownerTypes,hierarchy,predefined,recorders,keyFields,specialProperties,contractOrigin",
        Виды.Получить(Вид), Описание.ПолноеИмя(), Новый Массив, Новый Массив, Новый Массив, "none", Новый Массив, Новый Массив,
        Новый Массив, Новый Соответствие, "actualSource");
    Для Каждого ПолеДанных Из Поля Цикл
        Объект.fields.Добавить(ОписаниеПоляВыгрузки(ПолеДанных.metadata, ПолеДанных.standard));
    КонецЦикла;
    Если Вид = "ПланВидовХарактеристик" Тогда
        Объект.hierarchy = ?(Описание.Иерархический, "groups", "none");
        Объект.specialProperties.Вставить("valueType", НормализоватьЗначение(Описание.Тип));
    ИначеЕсли Вид = "ПланСчетов" Тогда
        Объект.hierarchy = "items";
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
        Если Существующее.name <> Новое.name Тогда
            Продолжить;
        КонецЕсли;
        Для Каждого ПолеДанных Из Новое.fields Цикл
            Найдено = Ложь;
            Для Каждого Старое Из Существующее.fields Цикл
                Если Старое.name = ПолеДанных.name Тогда
                    Найдено = Истина;
                КонецЕсли;
            КонецЦикла;
            Если Не Найдено Тогда
                Существующее.fields.Добавить(ПолеДанных);
            КонецЕсли;
        КонецЦикла;
        Возврат;
    КонецЦикла;
    Схема.objects.Добавить(Новое);
КонецПроцедуры

Функция ДеревоСправочниковВыгрузки() Экспорт
    Дерево = Новый ДеревоЗначений;
    Для Каждого Имя Из СтрРазделить("Имя,Представление,Тип,Объект,Вид,Политика", ",") Цикл
        Дерево.Колонки.Добавить(Имя, Новый ОписаниеТипов("Строка"));
    КонецЦикла;
    Для Каждого Имя Из СтрРазделить("Выбран,Выгружать,Искать,Записывать,Стандартное", ",") Цикл
        Дерево.Колонки.Добавить(Имя, Новый ОписаниеТипов("Булево"));
    КонецЦикла;
    Коллекции = Новый Массив;
    Коллекции.Добавить(Метаданные.Справочники); Коллекции.Добавить(Метаданные.Документы);
    Коллекции.Добавить(Метаданные.ПланыВидовХарактеристик); Коллекции.Добавить(Метаданные.ПланыСчетов);
    Для Каждого Коллекция Из Коллекции Цикл
    Для Каждого Описание Из Коллекция Цикл
        Узел = Дерево.Строки.Добавить();
        Узел.Имя = Описание.ПолноеИмя(); Узел.Объект = Узел.Имя;
        Узел.Представление = Описание.Синоним; Узел.Вид = "object"; Узел.Политика = "explicit";
        Если Лев(Узел.Имя, 11) <> "Справочник." Тогда Узел.Политика = "matchOnly"; КонецЕсли;
        Для Каждого ПолеДанных Из ПоляТипаАвтовыгрузки(Описание) Цикл
            ПолеДерева = Узел.Строки.Добавить();
            ЗаполнитьЗначенияСвойств(ПолеДерева, ПолеДанных);
            ПолеДерева.Вид = "field"; ПолеДерева.Объект = Узел.Имя;
        КонецЦикла;
        Для Каждого Часть Из Описание.ТабличныеЧасти Цикл
            УзелЧасти = Узел.Строки.Добавить(); УзелЧасти.Имя = Часть.Имя;
            УзелЧасти.Представление = Часть.Синоним; УзелЧасти.Вид = "tablePart"; УзелЧасти.Объект = Узел.Имя;
            Для Каждого Реквизит Из Часть.Реквизиты Цикл
                ПолеЧасти = УзелЧасти.Строки.Добавить(); ПолеЧасти.Имя = Реквизит.Имя;
                ПолеЧасти.Представление = Реквизит.Синоним; ПолеЧасти.Тип = Строка(Реквизит.Тип);
                ПолеЧасти.Вид = "tablePartField"; ПолеЧасти.Объект = Узел.Имя;
            КонецЦикла;
        КонецЦикла;
    КонецЦикла;
    КонецЦикла;
    Для Каждого Описание Из Метаданные.Константы Цикл
        Узел = Дерево.Строки.Добавить(); Узел.Имя = Описание.ПолноеИмя(); Узел.Объект = Узел.Имя;
        Узел.Представление = Описание.Синоним; Узел.Вид = "object"; Узел.Политика = "explicit";
        ПолеДерева = Узел.Строки.Добавить(); ПолеДерева.Имя = "Значение"; ПолеДерева.Представление = "Значение";
        ПолеДерева.Тип = Строка(Описание.Тип); ПолеДерева.Вид = "field"; ПолеДерева.Объект = Узел.Имя; ПолеДерева.Выгружать = Истина;
    КонецЦикла;
    Возврат Дерево;
КонецФункции

Функция ПравилаИзДерева(Дерево, Источник, Приемник, ПредыдущийJSON = "") Экспорт
    Правила = СоздатьПравила(Источник, Приемник);
    Предыдущие = Неопределено;
    Если Не ПустаяСтрока(ПредыдущийJSON) Тогда
        Предыдущие = ЗначениеИзJSON(ПредыдущийJSON); ПроверитьКонтракт("rules", Предыдущие);
        ПроверитьНаправление(Предыдущие, Источник, Приемник);
        Правила.rulesId = Поле(Предыдущие, "rulesId"); Правила.revision = Поле(Предыдущие, "revision");
    КонецЕсли;
    Для Каждого Узел Из Дерево.Строки Цикл
        Если Не Узел.Выбран Тогда
            Продолжить;
        КонецЕсли;
        Если ЭтоИмяКонстанты(Узел.Имя) Тогда
            Одно = ПравилоКонстантыОбмена(Узел.Имя); Одно.selection = Узел.Политика;
            Если Предыдущие <> Неопределено Тогда
                Для Каждого Старое Из Поле(Предыдущие, "objects") Цикл
                    Если Поле(Старое, "sourceType", "") = Узел.Имя Тогда
                        Для Каждого Пара Из Старое Цикл Одно.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
                    КонецЕсли;
                КонецЦикла;
            КонецЕсли;
            Одно.Вставить("selection", Узел.Политика);
            Для Каждого ПолеДерева Из Узел.Строки Цикл
                Если ПолеДерева.Имя <> "Значение" Или ПолеДерева.Искать Тогда ОшибкаКонтракта("constant.tree", НСтр("ru='У константы только Значение, без поискового ключа.'")); КонецЕсли;
                Поле(Одно, "fields")[0].Вставить("export", ПолеДерева.Выгружать); Поле(Одно, "fields")[0].Вставить("write", ПолеДерева.Записывать);
            КонецЦикла;
            Правила.objects.Добавить(Одно); Продолжить;
        КонецЕсли;
        Описание = ОписаниеСсылочногоТипаВыгрузки(Узел.Имя);
        Настройки = ПоляТипаАвтовыгрузки(Описание);
        Для Каждого ПолеДерева Из Узел.Строки Цикл
            Если ПолеДерева.Вид <> "field" Тогда
                Если ПолеДерева.Выбран Или ПолеДерева.Выгружать Тогда
                    ОшибкаКонтракта("export.tablePart", НСтр("ru='Данные табличных частей относятся к этапу 6; на этапе 2 выбирается шапка.'"));
                КонецЕсли;
                Для Каждого ПолеЧасти Из ПолеДерева.Строки Цикл
                    Если ПолеЧасти.Выбран Или ПолеЧасти.Выгружать Или ПолеЧасти.Искать Или ПолеЧасти.Записывать Тогда
                        ОшибкаКонтракта("export.tablePart", НСтр("ru='Выбраны данные табличной части. Их перенос относится к этапу 6.'"));
                    КонецЕсли;
                КонецЦикла;
                Продолжить;
            КонецЕсли;
            Строки = Настройки.НайтиСтроки(Новый Структура("Имя", ПолеДерева.Имя));
            Если Строки.Количество() <> 1 Тогда
                ОшибкаКонтракта("export.tree", НСтр("ru='Метаданные изменились. Обновите дерево.'"));
            КонецЕсли;
            ЗаполнитьЗначенияСвойств(Строки[0], ПолеДерева, "Выгружать,Искать,Записывать");
        КонецЦикла;
        Одно = ПравилоСправочникаВыгрузки(Описание, ВыбранныеПоляВыгрузки(Описание, Настройки), Источник, Приемник).objects[0];
        Одно.selection = Узел.Политика;
        Если Предыдущие <> Неопределено Тогда
            Для Каждого Старое Из Поле(Предыдущие, "objects") Цикл
                Если Поле(Старое, "sourceType", "") = Узел.Имя Тогда
                    Одно.ruleId = Поле(Старое, "ruleId");
                    // Сохраняются настройки, которые дерево не редактирует: отборы, политики, альтернативные ключи.
                    Для Каждого Пара Из Старое Цикл
                        Если СтрРазделить("fields,selection,matchKeys", ",").Найти(Пара.Ключ) = Неопределено Тогда
                            Одно.Вставить(Пара.Ключ, Пара.Значение);
                        КонецЕсли;
                    КонецЦикла;
                    КлючИзменен = Ложь;
                    Для Каждого НовоеПоле Из Одно.fields Цикл
                        Для Каждого СтароеПоле Из Поле(Старое, "fields") Цикл
                            Если Поле(СтароеПоле, "source") = НовоеПоле.source Тогда
                                БылПоиск = Поле(СтароеПоле, "search", Ложь);
                                Для Каждого СтарыйКлюч Из Поле(Старое, "matchKeys") Цикл
                                    Если СтарыйКлюч.Найти(НовоеПоле.source) <> Неопределено Тогда БылПоиск = Истина; КонецЕсли;
                                КонецЦикла;
                                Если БылПоиск <> НовоеПоле.search Тогда КлючИзменен = Истина; КонецЕсли;
                                Для Каждого ИмяНастройки Из СтрРазделить("target,emptyPolicy,codeNumberPolicy", ",") Цикл
                                    Если ЕстьПоле(СтароеПоле, ИмяНастройки) Тогда НовоеПоле.Вставить(ИмяНастройки, Поле(СтароеПоле, ИмяНастройки)); КонецЕсли;
                                КонецЦикла;
                            КонецЕсли;
                        КонецЦикла;
                    КонецЦикла;
                    Если Не КлючИзменен Тогда Одно.matchKeys = Поле(Старое, "matchKeys"); КонецЕсли;
                КонецЕсли;
            КонецЦикла;
        КонецЕсли;
        Правила.objects.Добавить(Одно);
    КонецЦикла;
    Если Предыдущие <> Неопределено Тогда
        Для Каждого Пара Из Предыдущие Цикл
            Если СтрРазделить("objects,revision", ",").Найти(Пара.Ключ) = Неопределено Тогда
                Правила.Вставить(Пара.Ключ, Пара.Значение);
            КонецЕсли;
        КонецЦикла;
        Если Не РавныЗначенияКонтракта(Правила, Предыдущие) Тогда
            Правила.revision = Правила.revision + 1;
        КонецЕсли;
    КонецЕсли;
    ПроверитьКонтракт("rules", Правила);
    Возврат Правила;
КонецФункции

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

Функция ЗагрузитьПравилаВДерево(JSONПравил) Экспорт
    Правила = ЗначениеИзJSON(JSONПравил); ПроверитьКонтракт("rules", Правила);
    Дерево = ДеревоСправочниковВыгрузки(); Найденные = Новый Соответствие;
    Для Каждого Узел Из Дерево.Строки Цикл
        Для Каждого Правило Из Поле(Правила, "objects") Цикл
            Если Поле(Правило, "sourceType", "") <> Узел.Имя Тогда Продолжить; КонецЕсли;
            Если ЕстьПоле(Найденные, Узел.Имя) Тогда ОшибкаКонтракта("export.tree", НСтр("ru='Несколько правил одного типа требуют отдельной настройки; дерево их не объединяет.'")); КонецЕсли;
            Найденные.Вставить(Узел.Имя, Истина); Узел.Выбран = Истина; Узел.Политика = Поле(Правило, "selection");
            Для Каждого ПолеДерева Из Узел.Строки Цикл
                Если ПолеДерева.Вид <> "field" Тогда Продолжить; КонецЕсли;
                ПолеДерева.Выгружать = Ложь; ПолеДерева.Искать = Ложь; ПолеДерева.Записывать = Ложь;
                Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
                    Если Поле(ПолеПравила, "source") = ПолеДерева.Имя Тогда
                        ПолеДерева.Выгружать = Поле(ПолеПравила, "export"); ПолеДерева.Искать = Поле(ПолеПравила, "search", Ложь);
                        ПолеДерева.Записывать = Поле(ПолеПравила, "write");
                        Для Каждого Ключ Из Поле(Правило, "matchKeys") Цикл
                            Если Ключ.Найти(ПолеДерева.Имя) <> Неопределено Тогда ПолеДерева.Искать = Истина; КонецЕсли;
                        КонецЦикла;
                    КонецЕсли;
                КонецЦикла;
            КонецЦикла;
        КонецЦикла;
    КонецЦикла;
    Если Найденные.Количество() <> Поле(Правила, "objects").Количество() Тогда ОшибкаКонтракта("export.tree", НСтр("ru='Не все типы правила присутствуют в текущей конфигурации.'")); КонецЕсли;
    Возврат Дерево;
КонецФункции

Функция ОписаниеОбъектаСхемыЦели(Имя)
    Если ЭтоИмяКонстанты(Имя) Тогда Возврат СхемаКонстантыОбмена(Имя); КонецЕсли;
    Описание = Метаданные.НайтиПоПолномуИмени(Имя);
    Если Описание = Неопределено Тогда ОшибкаКонтракта("query.schema", НСтр("ru='Объект схемы отсутствует в текущей конфигурации.'")); КонецЕсли;
    Вид = СтрРазделить(Имя, ".")[0];
    Если СтрРазделить("Справочник,Документ,ПланВидовХарактеристик,ПланСчетов", ",").Найти(Вид) <> Неопределено Тогда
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

Функция ЭкспортироватьСхемуЦели(Участник, ИменаJSON) Экспорт
    Имена = ЗначениеИзJSON(ИменаJSON);
    Если ТипЗнч(Имена) <> Тип("Массив") Или Имена.Количество() = 0 Тогда ОшибкаКонтракта("query.schema", НСтр("ru='Укажите массив полных имён выбранных объектов.'")); КонецЕсли;
    Схема = Новый Структура("formatVersion,participantId,configuration,objects", 1, Участник, СведенияОКонфигурацииВыгрузки(), Новый Массив);
    Для Каждого Имя Из Имена Цикл Схема.objects.Добавить(ОписаниеОбъектаСхемыЦели(Имя)); КонецЦикла;
    ПроверитьКонтракт("metadata", Схема); Возврат Схема;
КонецФункции

Функция НайтиКонтрактЦелиЗапроса(Правила, Имя)
    Схема = Поле(Правила, "targetSchema");
    Если Схема = Неопределено Тогда ОшибкаКонтракта("query.schema", НСтр("ru='Импортируйте схему приёмника или явно опишите целевой контракт.'")); КонецЕсли;
    ПроверитьКонтракт("metadata", Схема);
    Если Поле(Схема, "participantId") <> Поле(Правила, "targetParticipantId") Тогда ОшибкаКонтракта("query.schema", НСтр("ru='Схема принадлежит другому приёмнику.'")); КонецЕсли;
    Для Каждого Объект Из Поле(Схема, "objects") Цикл Если Поле(Объект, "name") = Имя Тогда Возврат Объект; КонецЕсли; КонецЦикла;
    ОшибкаКонтракта("query.schema", НСтр("ru='Целевой объект отсутствует в импортированной схеме.'"));
КонецФункции

Функция СхемаВиртуальногоПравила(Правило, Правила)
    Схема = ЗначениеИзJSON(JSONИзЗначения(НайтиКонтрактЦелиЗапроса(Правила, Поле(Правило, "targetType"))));
    Схема.Вставить("name", Поле(Правило, "sourceType")); Схема.Вставить("contractOrigin", "importedTarget"); Поля = Новый Массив;
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        ОписаниеПоля = ЗначениеИзJSON(JSONИзЗначения(ОписаниеПоляСхемы(Схема, Поле(ПолеПравила, "target"))));
        ОписаниеПоля.Вставить("name", Поле(ПолеПравила, "source")); Поля.Добавить(ОписаниеПоля);
    КонецЦикла;
    Схема.Вставить("fields", Поля); Возврат Схема;
КонецФункции

Функция СоздатьВиртуальноеПравило(ПравилаJSON, ИмяЦели, КолонкиКлючаJSON) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); ПроверитьКонтракт("rules", Правила);
    Схема = НайтиКонтрактЦелиЗапроса(Правила, ИмяЦели); Колонки = ЗначениеИзJSON(КолонкиКлючаJSON);
    Идентификатор = НРег(Строка(Новый УникальныйИдентификатор)); Вид = СтрРазделить(ИмяЦели, ".")[0];
    Правило = Новый Структура("ruleId,sourceType,targetType,identity,selection,writeMode,uuidMatch,preserveSourceUuid,fields,matchKeys,datasets",
        Идентификатор, Вид + ".Виртуальный_" + СтрЗаменить(Идентификатор, "-", ""), ИмяЦели, Новый Структура("kind,columns", "virtual", Колонки), "explicit", "matchOnly", Ложь, Ложь, Новый Массив, Новый Массив, Новый Массив);
    Для Каждого ПолеСхемы Из Поле(Схема, "fields") Цикл
        Если Поле(ПолеСхемы, "readOnly") Тогда Продолжить; КонецЕсли;
        Имя = Поле(ПолеСхемы, "name"); Правило.fields.Добавить(Новый Структура("source,target,export,search,write", Имя, Имя, Ложь, Ложь, Ложь));
    КонецЦикла;
    Правило.datasets.Добавить(Новый Структура("role,name,provider,completeness,queryText,resultIndex,identityColumns,columnMappings,parameterBindings",
        "header", "header", "query", "complete", "ВЫБРАТЬ 1 КАК Ид", 0, Колонки, Новый Соответствие, Новый Соответствие));
    Правила["objects"].Добавить(Правило); ПроверитьКонтракт("rules", Правила); Возврат Правила;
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
    Описание = ЗначениеИзJSON(ОписаниеJSON); Части = Новый Массив;
    Для Каждого Имя Из Поле(Описание, "types") Цикл
        Представление = Имя;
        Если Имя = "Number" Тогда
            Квалификатор = Поле(Описание, "number"); Представление = СтрШаблон("Число (%1, %2)", Поле(Квалификатор, "digits"), Поле(Квалификатор, "scale"));
        ИначеЕсли Имя = "String" Тогда Представление = СтрШаблон("Строка (%1)", Поле(Поле(Описание, "string"), "length"));
        ИначеЕсли Имя = "Boolean" Тогда Представление = "Булево";
        ИначеЕсли Имя = "Date" Тогда Представление = "Дата (" + Поле(Поле(Описание, "date"), "part") + ")";
        ИначеЕсли Имя = "Null" Тогда Представление = "NULL"; КонецЕсли;
        Части.Добавить(Представление);
    КонецЦикла;
    Возврат СтрСоединить(Части, "; ");
КонецФункции

Функция ИмяПравилаПроекта(Корень, ИдентификаторНабора, ИдентификаторПравила) Экспорт
    Документ = ПоследнееИмяПравилаПроекта(Корень, ИдентификаторНабора, ИдентификаторПравила);
    Возврат ?(Документ = Неопределено, "", Поле(Документ, "name"));
КонецФункции

Функция ПоследнееИмяПравилаПроекта(Корень, ИдентификаторНабора, ИдентификаторПравила)
    Каталог = "UI/" + ПроверенныйUUIDПроекта(ИдентификаторНабора) + "/" + ПроверенныйUUIDПроекта(ИдентификаторПравила);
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
    ОткрытьПроектОбмена(Корень); Правила = ЗначениеИзJSON(ПравилаJSON); ПравилоПоИдентификатору(Правила, Идентификатор);
    Если ПустаяСтрока(СокрЛП(Имя)) Или СтрДлина(Имя) > 120 Тогда ОшибкаКонтракта("project.ui.name", НСтр("ru='Задайте понятное имя длиной от 1 до 120 символов.'")); КонецЕсли;
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        Предыдущее = ПоследнееИмяПравилаПроекта(Корень, Поле(Правила, "rulesId"), Идентификатор);
        Если Предыдущее <> Неопределено И Поле(Предыдущее, "name") = Имя Тогда Блокировка.Закрыть(); Возврат; КонецЕсли;
        Номер = ?(Предыдущее = Неопределено, 1, Поле(Предыдущее, "revision") + 1);
        Если Номер > 999999 Тогда ОшибкаКонтракта("project.ui.revision", НСтр("ru='Достигнут предел истории имени правила.'")); КонецЕсли;
        Каталог = "UI/" + ПроверенныйUUIDПроекта(Поле(Правила, "rulesId")) + "/" + ПроверенныйUUIDПроекта(Идентификатор);
        СоздатьКаталог(ПутьВПроекте(Корень, СегментыПутиПроекта(Каталог)));
        ЗаписатьДокументПроекта(Корень, Каталог + "/name-" + Формат(Номер, "ЧЦ=6; ЧВН=; ЧГ=0") + ".json", Новый Структура("revision,ruleId,name", Номер, Идентификатор, Имя));
        Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецПроцедуры

Функция ИмпортироватьПрофильПроекта(Корень, Роль, Путь) Экспорт
    Профиль = ПрочитатьФайлКонтракта("profile", Путь);
    Возврат ДобавитьПрофильПроекта(Корень, Роль, "", JSONИзЗначения(Профиль));
КонецФункции

Функция ИмпортироватьПравилаПроекта(Корень, Приемник, Путь) Экспорт
    ОткрытьПроектОбмена(Корень); Правила = ПрочитатьФайлКонтракта("rules", Путь); Источник = ИсточникПроекта(Корень);
    Если Источник = Неопределено Тогда ОшибкаКонтракта("project.source", НСтр("ru='Сначала создайте или импортируйте профиль источника.'")); КонецЕсли;
    ПроверитьНаправление(Правила, Поле(Источник, "participantId"), Приемник);
    Схема = ПоследняяСхемаПроекта(Корень, Приемник);
    Если Схема = Неопределено Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Перед импортом набора подготовьте схему приёмника.'")); КонецЕсли;
    Если ЕстьПоле(Правила, "targetSchema") И Поле(Поле(Правила, "targetSchema"), "participantId") <> Приемник Тогда ОшибкаКонтракта("project.schema", НСтр("ru='В правилах находится чужая схема приёмника.'")); КонецЕсли;
    Возврат Правила;
КонецФункции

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
    Коллекции.Добавить(Метаданные.РегистрыСведений); Коллекции.Добавить(Метаданные.РегистрыНакопления); Коллекции.Добавить(Метаданные.РегистрыБухгалтерии);
    Коллекции.Добавить(Метаданные.Перечисления); Возврат Коллекции;
КонецФункции

Функция ОписаниеОбъектаДляПроекта(Описание, Диагностика)
    Если Лев(Описание.ПолноеИмя(), 13) = "Перечисление." Тогда
        Схема = Новый Структура("objects", Новый Массив); Пустое = Перечисления[Описание.Имя].ПустаяСсылка();
        УчестьЗависимостьВыгрузки(Пустое, НормализоватьЗначение(Пустое), Новый Соответствие, Схема); Возврат Схема.objects[0];
    КонецЕсли;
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
    Виды.Вставить("ПланВидовХарактеристик", "CharacteristicPlan"); Виды.Вставить("ПланСчетов", "AccountPlan");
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
    Если СтрРазделить("Справочник,Документ,ПланВидовХарактеристик,ПланСчетов", ",").Найти(Вид) <> Неопределено Тогда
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

Функция СписокОбъектовМастера(Корень, Приемник, Роль, Поиск = "") Экспорт
    Если Роль = "target" Тогда
        Документ = ПоследняяСхемаПроекта(Корень, Приемник);
        Если Документ = Неопределено Тогда ОшибкаКонтракта("project.schema", НСтр("ru='В проекте отсутствует схема приёмника.'")); КонецЕсли;
        Объекты = СписокОбъектовСхемыПроекта(Документ);
    Иначе
        Объекты = Новый Массив;
        Для Каждого Коллекция Из КоллекцииСхемыПроекта() Цикл
            Для Каждого Описание Из Коллекция Цикл Объекты.Добавить(Новый Структура("name,kind", Описание.ПолноеИмя(), ?(Лев(Описание.ПолноеИмя(), 13) = "Перечисление.", "Enum", "Source"))); КонецЦикла;
        КонецЦикла;
    КонецЕсли;
    Таблица = ТаблицаТекстаПредпросмотра("Вид,Имя,Представление,Возможности");
    Для Каждого Описание Из Объекты Цикл
        Если Поле(Описание, "kind") = "Enum" Тогда Продолжить; КонецЕсли;
        Имя = Поле(Описание, "name");
        Если Не ПустаяСтрока(Поиск) И СтрНайти(НРег(Имя), НРег(Поиск)) = 0 Тогда Продолжить; КонецЕсли;
        СтрокаОбъекта = Таблица.Добавить(); СтрокаОбъекта.Вид = СтрРазделить(Имя, ".")[0]; СтрокаОбъекта.Имя = Имя;
        СтрокаОбъекта.Представление = СтрРазделить(Имя, ".")[1];
        Если Роль = "source" Тогда
            МетаданныеОбъекта = Метаданные.НайтиПоПолномуИмени(Имя);
            Если Не ПустаяСтрока(МетаданныеОбъекта.Синоним) Тогда СтрокаОбъекта.Представление = МетаданныеОбъекта.Синоним; КонецЕсли;
        КонецЕсли;
        СтрокаОбъекта.Возможности = ?(СтрокаОбъекта.Вид = "Справочник" Или СтрокаОбъекта.Вид = "Константа", "Авто / запрос", "Запрос; запись — последующие этапы");
    КонецЦикла;
    Таблица.Сортировать("Вид,Представление"); Возврат Таблица;
КонецФункции

Функция КонтрактОбъектаПроекта(Документ, Имя) Экспорт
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

Функция ДиагностикаТиповПроекта(Источник, Приемник, Правила) Экспорт
    Попытка ПроверитьСовместимостьТиповПредпросмотра(ПеренестиОписаниеТиповПакета(Источник, Правила), Приемник); Возврат "";
    Исключение Возврат ОписаниеОшибки(); КонецПопытки;
КонецФункции

Функция СоздатьПравилоМастера(ПравилаJSON, ДокументJSON, Источник, Приемник, Способ, КолонкиИдентичности = "Ид") Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Документ = ЗначениеИзJSON(ДокументJSON); ПроверитьКонтракт("rules", Правила);
    Цель = КонтрактОбъектаПроекта(Документ, Приемник); ВключитьЦельВПравилаПроекта(Правила, Документ, Приемник);
    Если Способ = "virtual" Тогда
        Колонки = СтрРазделить(КолонкиИдентичности, ",", Ложь);
        Правила = СоздатьВиртуальноеПравило(JSONИзЗначения(Правила), Приемник, JSONИзЗначения(Колонки));
        Возврат Правила;
    КонецЕсли;
    Для Каждого Существующее Из Поле(Правила, "objects") Цикл
        Если Поле(Существующее, "sourceType") = Источник И Поле(Поле(Существующее, "identity"), "kind") <> "virtual" Тогда
            ОшибкаКонтракта("project.duplicate", НСтр("ru='Реальный тип уже имеет правило. Измените существующее правило или добавьте независимый набор.'"));
        КонецЕсли;
    КонецЦикла;
    Если СтрРазделить(Источник, ".")[0] <> СтрРазделить(Приемник, ".")[0] Тогда ОшибкаКонтракта("project.kind", НСтр("ru='Виды исходного и целевого объекта должны совпадать.'")); КонецЕсли;
    Если ЭтоИмяКонстанты(Источник) Тогда
        Правило = ПравилоКонстантыОбмена(Источник); Правило.targetType = Приемник;
    Иначе
        Описание = ОписаниеСсылочногоТипаВыгрузки(Источник);
        Правило = Новый Структура("ruleId,sourceType,targetType,identity,selection,writeMode,uuidMatch,preserveSourceUuid,fields,matchKeys,datasets",
            НРег(Строка(Новый УникальныйИдентификатор)), Источник, Приемник, Новый Структура("kind", "sourceReference"), "explicit", "matchOnly", Ложь, Ложь, Новый Массив, Новый Массив, Новый Массив);
        Для Каждого ПолеВыбора Из ПоляТипаАвтовыгрузки(Описание) Цикл
            Инфо = ПолеАвтовыгрузки(Описание, ПолеВыбора.Имя); ОписаниеПоля = ОписаниеПоляВыгрузки(Инфо.metadata, Инфо.standard);
            Правило.fields.Добавить(Новый Структура("source,target,export,search,write", ПолеВыбора.Имя, ПолеВыбора.Имя, Инфо.standard, Ложь, Ложь));
        КонецЦикла;
        Правило.datasets.Добавить(Новый Структура("role,name,provider,completeness", "header", "header", "auto", "complete"));
        Если Способ = "auto" И Лев(Источник, 11) <> "Справочник." Тогда Правило.selection = "matchOnly"; КонецЕсли;
    КонецЕсли;
    Если Источник <> Приемник Тогда
        Карты = Поле(Правила, "metadataMappings", Новый Массив);
        Для Каждого Карта Из Карты Цикл Если Поле(Карта, "source") = Источник И Поле(Карта, "target") <> Приемник Тогда ОшибкаКонтракта("project.mapping", НСтр("ru='Тип уже сопоставлен другому целевому типу.'")); КонецЕсли; КонецЦикла;
        Карты.Добавить(Новый Структура("source,target", Источник, Приемник)); Правила.Вставить("metadataMappings", Карты);
    КонецЕсли;
    Если Способ = "query" Тогда
        Набор = Правило.datasets[0]; Набор.provider = "query"; Набор.Вставить("queryText", "ВЫБРАТЬ 1 КАК Ид"); Набор.Вставить("resultIndex", 0);
        Набор.Вставить("columnMappings", Новый Соответствие); Набор.Вставить("parameterBindings", Новый Соответствие);
    КонецЕсли;
    Поле(Правила, "objects").Добавить(Правило);
    // Пустой текст нового запроса — видимый черновик, не готовое к исполнению правило.
    Если Способ <> "query" Тогда ПроверитьКонтракт("rules", Правила); КонецЕсли;
    Возврат Правила;
КонецФункции

Функция ПоляМастераПравила(ПравилаJSON, Идентификатор, ДокументJSON) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Виртуальное = Поле(Поле(Правило, "identity"), "kind") = "virtual";
    Цель = КонтрактОбъектаПроекта(ЗначениеИзJSON(ДокументJSON), Поле(Правило, "targetType"));
    СхемаИсточника = ?(Виртуальное, Цель, ОписаниеОбъектаСхемыЦели(Поле(Правило, "sourceType")));
    Таблица = Новый ТаблицаЗначений;
    Для Каждого Имя Из СтрРазделить("Имя,ТипИсточника,ЦелевоеПоле,ТипПриемника,Диагностика,ПустоеЗначение,ПолитикаКодаПоля", ",") Цикл Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Строка")); КонецЦикла;
    Для Каждого Имя Из СтрРазделить("Выгружать,Искать,Записывать,Стандартное", ",") Цикл Таблица.Колонки.Добавить(Имя, Новый ОписаниеТипов("Булево")); КонецЦикла;
    Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
        СтрокаПоля = Таблица.Добавить(); СтрокаПоля.Имя = Поле(ПолеПравила, "source"); СтрокаПоля.ЦелевоеПоле = Поле(ПолеПравила, "target");
        СтрокаПоля.ПустоеЗначение = Поле(ПолеПравила, "emptyPolicy", ""); СтрокаПоля.ПолитикаКодаПоля = Поле(ПолеПравила, "codeNumberPolicy", "");
        СтрокаПоля.Выгружать = Поле(ПолеПравила, "export"); СтрокаПоля.Записывать = Поле(ПолеПравила, "write"); СтрокаПоля.Искать = Поле(ПолеПравила, "search", Ложь);
        Для Каждого Описание Из Поле(СхемаИсточника, "fields") Цикл
            Если Поле(Описание, "name") = ?(Виртуальное, СтрокаПоля.ЦелевоеПоле, СтрокаПоля.Имя) Тогда
                СтрокаПоля.ТипИсточника = JSONИзЗначения(Поле(Описание, "type")); СтрокаПоля.Стандартное = Поле(Описание, "standard") И Не Виртуальное;
            КонецЕсли;
        КонецЦикла;
        Для Каждого Описание Из Поле(Цель, "fields") Цикл
            Если Поле(Описание, "name") = СтрокаПоля.ЦелевоеПоле Тогда СтрокаПоля.ТипПриемника = JSONИзЗначения(Поле(Описание, "type")); КонецЕсли;
        КонецЦикла;
        Если ПустаяСтрока(СтрокаПоля.ТипИсточника) Тогда СтрокаПоля.Диагностика = НСтр("ru='Поле источника отсутствует; проверьте запрос или метаданные.'");
        ИначеЕсли ПустаяСтрока(СтрокаПоля.ТипПриемника) Тогда СтрокаПоля.Диагностика = НСтр("ru='Выберите целевое поле.'");
        ИначеЕсли Не СовместимыТипыПроекта(ЗначениеИзJSON(СтрокаПоля.ТипИсточника), ЗначениеИзJSON(СтрокаПоля.ТипПриемника), Правила) Тогда СтрокаПоля.Диагностика = НСтр("ru='Типы или квалификаторы несовместимы.'"); КонецЕсли;
        Если Не ПустаяСтрока(СтрокаПоля.ТипИсточника) Тогда СтрокаПоля.ТипИсточника = ПредставлениеТипаПроекта(СтрокаПоля.ТипИсточника); КонецЕсли;
        Если Не ПустаяСтрока(СтрокаПоля.ТипПриемника) Тогда СтрокаПоля.ТипПриемника = ПредставлениеТипаПроекта(СтрокаПоля.ТипПриемника); КонецЕсли;
    КонецЦикла;
    Возврат Таблица;
КонецФункции

Функция ПрименитьПоляМастера(ПравилаJSON, Идентификатор, Таблица, Политика, РежимЗаписи, Ключи) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Для Каждого СтрокаПоля Из Таблица Цикл
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Если Поле(ПолеПравила, "source") <> СтрокаПоля.Имя Тогда Продолжить; КонецЕсли;
            Если СтрокаПоля.Стандартное И Не СтрокаПоля.Выгружать Тогда ОшибкаКонтракта("project.standard", НСтр("ru='Обязательное стандартное поле нельзя отключить.'")); КонецЕсли;
            ПолеПравила.Вставить("target", СтрокаПоля.ЦелевоеПоле); ПолеПравила.Вставить("export", СтрокаПоля.Выгружать); ПолеПравила.Вставить("write", СтрокаПоля.Записывать);
            Если ПустаяСтрока(СтрокаПоля.ПустоеЗначение) Тогда ПолеПравила.Удалить("emptyPolicy"); Иначе ПолеПравила.Вставить("emptyPolicy", СтрокаПоля.ПустоеЗначение); КонецЕсли;
            Если ПустаяСтрока(СтрокаПоля.ПолитикаКодаПоля) Тогда ПолеПравила.Удалить("codeNumberPolicy"); Иначе ПолеПравила.Вставить("codeNumberPolicy", СтрокаПоля.ПолитикаКодаПоля); КонецЕсли;
        КонецЦикла;
    КонецЦикла;
    Правило.Вставить("selection", Политика); Правило.Вставить("writeMode", РежимЗаписи);
    Если Ключи <> Неопределено Тогда
        НовыеКлючи = Новый Массив; Номера = Новый Соответствие;
        Для Каждого СтрокаКлюча Из Ключи Цикл
            Если Не СтрПодобнаПоРегулярномуВыражению(СтрокаКлюча.Номер, "^[1-9][0-9]{0,2}$") Тогда ОшибкаКонтракта("project.keys", НСтр("ru='Укажите номер альтернативного ключа от 1 до 999.'")); КонецЕсли;
            Ключ = Номера.Получить(СтрокаКлюча.Номер);
            Если Ключ = Неопределено Тогда Ключ = Новый Массив; Номера.Вставить(СтрокаКлюча.Номер, Ключ); НовыеКлючи.Добавить(Ключ); КонецЕсли;
            Если Ключ.Найти(СтрокаКлюча.Поле) <> Неопределено Тогда ОшибкаКонтракта("project.keys", НСтр("ru='Повтор поля в одном ключе поиска.'")); КонецЕсли;
            Ключ.Добавить(СтрокаКлюча.Поле);
        КонецЦикла;
        ИзмененыКлючи = Не РавныЗначенияКонтракта(Поле(Правило, "matchKeys"), НовыеКлючи);
        Правило.Вставить("matchKeys", НовыеКлючи);
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Если Не ИзмененыКлючи Тогда Продолжить; КонецЕсли;
            Искать = Ложь; Для Каждого Ключ Из НовыеКлючи Цикл Если Ключ.Найти(Поле(ПолеПравила, "source")) <> Неопределено Тогда Искать = Истина; КонецЕсли; КонецЦикла;
            ПолеПравила.Вставить("search", Искать);
        КонецЦикла;
    КонецЕсли;
    ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции

Функция КлючиМастераПравила(ПравилаJSON, Идентификатор) Экспорт
    Таблица = ТаблицаТекстаПредпросмотра("Номер,Поле"); Номер = 0;
    Для Каждого Ключ Из Поле(ПравилоПоИдентификатору(ЗначениеИзJSON(ПравилаJSON), Идентификатор), "matchKeys") Цикл
        Номер = Номер + 1; Для Каждого Имя Из Ключ Цикл СтрокаКлюча = Таблица.Добавить(); СтрокаКлюча.Номер = XMLСтрока(Номер); СтрокаКлюча.Поле = Имя; КонецЦикла;
    КонецЦикла; Возврат Таблица;
КонецФункции

Функция ПрименитьПолитикиМастера(ПравилаJSON, Идентификатор, ПолитикаКода, ПоискUUID, СохранятьUUID, РазрешитьРежимЗагрузки = Неопределено, РазрешитьПометку = Неопределено) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Если ПустаяСтрока(ПолитикаКода) Тогда Правило.Удалить("codeNumberPolicy"); Иначе Правило.Вставить("codeNumberPolicy", ПолитикаКода); КонецЕсли;
    Если ЕстьПоле(Правило, "uuidMatch") Или ПоискUUID Тогда Правило.Вставить("uuidMatch", ПоискUUID); КонецЕсли;
    Если ЕстьПоле(Правило, "preserveSourceUuid") Или СохранятьUUID Тогда Правило.Вставить("preserveSourceUuid", СохранятьUUID); КонецЕсли;
    Если РазрешитьРежимЗагрузки <> Неопределено И (ЕстьПоле(Правило, "allowExchangeLoading") Или РазрешитьРежимЗагрузки) Тогда Правило.Вставить("allowExchangeLoading", РазрешитьРежимЗагрузки); КонецЕсли;
    Если РазрешитьПометку <> Неопределено И (ЕстьПоле(Правило, "allowDeletionMarkChange") Или РазрешитьПометку) Тогда Правило.Вставить("allowDeletionMarkChange", РазрешитьПометку); КонецЕсли;
    Если Поле(Поле(Правило, "identity"), "kind") <> "sourceReference" И (ПоискUUID Или СохранятьUUID) Тогда ОшибкаКонтракта("project.uuid", НСтр("ru='UUID неприменим к виртуальному объекту или константе.'")); КонецЕсли;
    ПроверитьКонтракт("rules", Правила); Возврат JSONИзЗначения(Правила);
КонецФункции

Функция ОткрытьНаборРедактора(ПравилаJSON, Идентификатор, Имя) Экспорт
    Если Не ПустаяСтрока(Имя) Тогда Возврат КопияДокументаПроекта(НаборПравилаЗапроса(ЗначениеИзJSON(ПравилаJSON), Идентификатор, Имя)); КонецЕсли;
    Возврат Новый Структура("role,name,provider,completeness,queryText,resultIndex,columnMappings,parameterBindings", "tablePart", "", "query", "requiresConfirmation", "ВЫБРАТЬ 1 КАК Ид", 0, Новый Соответствие, Новый Соответствие);
КонецФункции

Функция ПривязкиПараметровРедактора(НаборJSON) Экспорт
    Набор = ЗначениеИзJSON(НаборJSON); Таблица = ТаблицаТекстаПредпросмотра("Имя,Режим,Общий,Представление,Данные");
    Для Каждого Пара Из Поле(Набор, "parameterBindings", Новый Соответствие) Цикл
        СтрокаПривязки = Таблица.Добавить(); СтрокаПривязки.Имя = Пара.Ключ;
        Если ЕстьПоле(Пара.Значение, "commonName") Тогда СтрокаПривязки.Режим = "common"; СтрокаПривязки.Общий = Поле(Пара.Значение, "commonName");
        Иначе
            ЭтоСписок = ЕстьПоле(Пара.Значение, "literals"); СтрокаПривязки.Режим = ?(ЭтоСписок, "literals", "literal");
            СтрокаПривязки.Данные = JSONИзЗначения(?(ЭтоСписок, Поле(Пара.Значение, "literals"), МассивИзОдногоЗначения(Поле(Пара.Значение, "literal"))));
            СтрокаПривязки.Представление = ПредставлениеСпискаРедактора(СтрокаПривязки.Данные);
        КонецЕсли;
    КонецЦикла;
    Возврат Таблица;
КонецФункции

Функция ПараметрЛокальнойПривязкиПроекта(Имя, ДанныеJSON, Режим) Экспорт
    Параметр = НовыйПараметрРедактора(Имя); Параметр.mode = "fixed";
    Если Не ПустаяСтрока(ДанныеJSON) Тогда
        Данные = ЗначениеИзJSON(ДанныеJSON);
        Если Режим = "literals" Тогда Параметр.Вставить("values", Данные); ИначеЕсли Данные.Количество() > 0 Тогда Параметр.Вставить("value", Данные[0]); КонецЕсли;
        Если Данные.Количество() > 0 Тогда
            Параметр.type = КодироватьОписаниеТипов(Новый ОписаниеТипов(ТипЗнч(ЗначениеПараметраИсточника(Данные[0]))));
        КонецЕсли;
    КонецЕсли;
    Возврат JSONИзЗначения(Параметр);
КонецФункции

Функция ИзменитьНаборИзФормыПроекта(ПравилаJSON, Идентификатор, ИсходныйНаборJSON, Настройки, ТаблицаПараметров, ТаблицаСвязей, Колонки) Экспорт
    Набор = ЗначениеИзJSON(ИсходныйНаборJSON);
    Если Не СтрПодобнаПоРегулярномуВыражению(Настройки.Индекс, "^[0-9]{1,6}$") Тогда ОшибкаКонтракта("project.query", НСтр("ru='Индекс табличного результата задаётся целым числом с нуля.'")); КонецЕсли;
    Для Каждого Пара Из Новый Структура("name,role,provider,completeness", Настройки.Имя, Настройки.Роль, Настройки.Провайдер, Настройки.Полнота) Цикл Набор.Вставить(Пара.Ключ, Пара.Значение); КонецЦикла;
    Если Настройки.Провайдер = "query" Или ЕстьПоле(Набор, "queryText") Тогда
        Набор.Вставить("queryText", Настройки.Текст); Набор.Вставить("resultIndex", Число(Настройки.Индекс));
    КонецЕсли;
    Если Настройки.Подтверждена Или ЕстьПоле(Набор, "confirmedComplete") Тогда Набор.Вставить("confirmedComplete", Настройки.Подтверждена); КонецЕсли;
    Для Каждого Пара Из Новый Структура("identityColumns,ownerKeyColumns", Настройки.Идентичность, Настройки.Владелец) Цикл
        Если Не ПустаяСтрока(Пара.Значение) Или ЕстьПоле(Набор, Пара.Ключ) Тогда Набор.Вставить(Пара.Ключ, СтрРазделить(Пара.Значение, ",", Ложь)); КонецЕсли;
    КонецЦикла;
    Если Не ПустаяСтрока(Настройки.Порядок) Тогда Набор.Вставить("orderColumn", Настройки.Порядок); Иначе Набор.Удалить("orderColumn"); КонецЕсли;
    Если Не ПустаяСтрока(Настройки.Тип) Тогда Набор.Вставить("objectType", Настройки.Тип); Иначе Набор.Удалить("objectType"); КонецЕсли;
    Привязки = Новый Соответствие;
    Для Каждого СтрокаПривязки Из ТаблицаПараметров Цикл
        Если ЕстьПоле(Привязки, СтрокаПривязки.Имя) Тогда ОшибкаКонтракта("project.parameter", НСтр("ru='Повтор привязки параметра.'")); КонецЕсли;
        Если СтрокаПривязки.Режим = "common" Тогда Привязки.Вставить(СтрокаПривязки.Имя, Новый Структура("commonName", СтрокаПривязки.Общий));
        Иначе
            Значения = ЗначениеИзJSON(СтрокаПривязки.Данные);
            Если СтрокаПривязки.Режим <> "literals" И Значения.Количество() <> 1 Тогда ОшибкаКонтракта("project.parameter", НСтр("ru='Для скалярной локальной привязки требуется одно значение.'")); КонецЕсли;
            Привязки.Вставить(СтрокаПривязки.Имя, Новый Структура(?(СтрокаПривязки.Режим = "literals", "literals", "literal"), ?(СтрокаПривязки.Режим = "literals", Значения, Значения[0])));
        КонецЕсли;
    КонецЦикла;
    Если Привязки.Количество() > 0 Или ЕстьПоле(Набор, "parameterBindings") Тогда Набор.Вставить("parameterBindings", Привязки); КонецЕсли;
    Связи = Новый Соответствие;
    Для Каждого СтрокаСвязи Из ТаблицаСвязей Цикл
        Если ЕстьПоле(Связи, СтрокаСвязи.Поле) Тогда ОшибкаКонтракта("project.reference", НСтр("ru='Повтор поля виртуальной связи.'")); КонецЕсли;
        Связи.Вставить(СтрокаСвязи.Поле, Новый Структура("ruleId,columns", СтрокаСвязи.Правило, СтрРазделить(СтрокаСвязи.Колонки, ",", Ложь)));
    КонецЦикла;
    Если Связи.Количество() > 0 Или ЕстьПоле(Набор, "referenceMappings") Тогда Набор.Вставить("referenceMappings", Связи); КонецЕсли;
    Возврат JSONИзЗначения(НастроитьНаборЗапроса(ПравилаJSON, Идентификатор, JSONИзЗначения(Набор), Колонки));
КонецФункции

Функция ПодписьЗапросаРедактора(Текст, Индекс, Параметры, ВводJSON) Экспорт
    Строки = Новый Массив;
    Для Каждого СтрокаПараметра Из Параметры Цикл Строки.Добавить(Новый Структура("name,mode,common,data", СтрокаПараметра.Имя, СтрокаПараметра.Режим, СтрокаПараметра.Общий, СтрокаПараметра.Данные)); КонецЦикла;
    Возврат ХешЗначенияЗагрузки(Новый Структура("text,index,bindings,input", Текст, Индекс, Строки, ЗначениеИзJSON(ВводJSON)));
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

Функция ПоляОтборовМастера(ПравилаJSON, Идентификатор) Экспорт
    Правило = ПравилоПоИдентификатору(ЗначениеИзJSON(ПравилаJSON), Идентификатор);
    Таблица = ТаблицаТекстаПредпросмотра("Имя,Тип");
    Если ЭтоИмяКонстанты(Поле(Правило, "sourceType")) Или Поле(Поле(Правило, "identity"), "kind") = "virtual" Тогда Возврат Таблица; КонецЕсли;
    Описание = ОписаниеСсылочногоТипаВыгрузки(Поле(Правило, "sourceType"));
    Для Каждого ПолеВыбора Из ПоляТипаАвтовыгрузки(Описание) Цикл
        Инфо = ПолеАвтовыгрузки(Описание, ПолеВыбора.Имя);
        Попытка ТипПоля = КодироватьОписаниеТипов(Инфо.metadata.Тип); Исключение Продолжить; КонецПопытки;
        СтрокаПоля = Таблица.Добавить(); СтрокаПоля.Имя = ПолеВыбора.Имя; СтрокаПоля.Тип = JSONИзЗначения(ТипПоля);
    КонецЦикла;
    Возврат Таблица;
КонецФункции

Функция ОтборыМастера(ПравилаJSON, Идентификатор) Экспорт
    Правило = ПравилоПоИдентификатору(ЗначениеИзJSON(ПравилаJSON), Идентификатор);
    Таблица = ТаблицаТекстаПредпросмотра("Поле,Оператор,Представление,Данные");
    Для Каждого Отбор Из Поле(Правило, "filters", Новый Массив) Цикл
        СтрокаОтбора = Таблица.Добавить(); СтрокаОтбора.Поле = Поле(Отбор, "field"); СтрокаОтбора.Оператор = Поле(Отбор, "operator");
        СтрокаОтбора.Данные = JSONИзЗначения(Поле(Отбор, "values")); СтрокаОтбора.Представление = ПредставлениеСпискаРедактора(СтрокаОтбора.Данные);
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
        Если ПустаяСтрока(СтрокаОтбора.Данные) Тогда ОшибкаКонтракта("project.filter", НСтр("ru='Задайте типизированное значение каждого условия.'")); КонецЕсли;
        Отборы.Добавить(Новый Структура("field,operator,values", СтрокаОтбора.Поле, СтрокаОтбора.Оператор, ЗначениеИзJSON(СтрокаОтбора.Данные)));
    КонецЦикла;
    Правило.Вставить("filters", Отборы);
    ПроверитьКонтракт("rules", Правила);
    Если Таблица.Количество() > 0 Тогда ЗапросПорцииАвтовыгрузки(Правило, Неопределено, 1); КонецЕсли;
    Возврат JSONИзЗначения(Правила);
КонецФункции

Функция ЗависимостиМастера(ПравилаJSON, Идентификатор) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Правило = ПравилоПоИдентификатору(Правила, Идентификатор);
    Таблица = ТаблицаТекстаПредпросмотра("Поле,Тип,Правило,Диагностика"); Индекс = Новый Соответствие;
    Для Каждого Объект Из Поле(Правила, "objects") Цикл
        Если Поле(Поле(Объект, "identity"), "kind") <> "virtual" Тогда Индекс.Вставить(Поле(Объект, "sourceType"), Поле(Объект, "ruleId")); КонецЕсли;
    КонецЦикла;
    Если Поле(Поле(Правило, "identity"), "kind") <> "virtual" Тогда
        Схема = ОписаниеОбъектаСхемыЦели(Поле(Правило, "sourceType"));
        Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
            Если Не АктивноПолеПравилаПакета(ПолеПравила, Правило) Тогда Продолжить; КонецЕсли;
            Описание = ОписаниеПоляСхемы(Схема, Поле(ПолеПравила, "source"));
            Для Каждого ИмяТипа Из Поле(Поле(Описание, "type"), "types") Цикл
                Если СтрНайти(ИмяТипа, ".") = 0 Или Лев(ИмяТипа, 11) = "SystemEnum." Тогда Продолжить; КонецЕсли;
                СтрокаЗависимости = Таблица.Добавить(); СтрокаЗависимости.Поле = Поле(ПолеПравила, "source"); СтрокаЗависимости.Тип = ИмяТипа;
                СтрокаЗависимости.Правило = ?(Индекс.Получить(ИмяТипа) = Неопределено, "", Индекс.Получить(ИмяТипа));
                СтрокаЗависимости.Диагностика = ?(Лев(ИмяТипа, 13) = "Перечисление.", НСтр("ru='Автоматическое сопоставление по машинному имени; отдельное правило не требуется.'"),
                    ?(ПустаяСтрока(СтрокаЗависимости.Правило), НСтр("ru='Потенциальная зависимость. Можно добавить черновик Только поиск; ключ нужно настроить.'"), НСтр("ru='Используется существующее правило; политика не изменяется.'")));
            КонецЦикла;
        КонецЦикла;
    КонецЕсли;
    Для Каждого Набор Из Поле(Правило, "datasets") Цикл
        Для Каждого Пара Из Поле(Набор, "referenceMappings", Новый Соответствие) Цикл
            СтрокаЗависимости = Таблица.Добавить(); СтрокаЗависимости.Поле = Поле(Набор, "name") + "." + Пара.Ключ;
            СтрокаЗависимости.Правило = Поле(Пара.Значение, "ruleId"); СтрокаЗависимости.Тип = Поле(ПравилоПоИдентификатору(Правила, СтрокаЗависимости.Правило), "sourceType");
            СтрокаЗависимости.Диагностика = НСтр("ru='Явная виртуальная связь по ruleId и упорядоченным колонкам.'");
        КонецЦикла;
    КонецЦикла;
    Возврат Таблица;
КонецФункции

Функция ДобавитьЗависимостьМастера(ПравилаJSON, ДокументJSON, ТипЗависимости) Экспорт
    Если Лев(ТипЗависимости, 13) = "Перечисление." Тогда ОшибкаКонтракта("project.dependency", НСтр("ru='Перечисление не требует отдельного правила.'")); КонецЕсли;
    Правила = СоздатьПравилоМастера(ПравилаJSON, ДокументJSON, ТипЗависимости, ТипЗависимости, "auto");
    Правило = Поле(Правила, "objects")[Поле(Правила, "objects").Количество() - 1]; Правило.Вставить("selection", "matchOnly"); Правило.Вставить("writeMode", "matchOnly");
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

Функция СписокТиповРедактораПроекта() Экспорт
    Список = Новый СписокЗначений;
    Список.Добавить("String", "Строка"); Список.Добавить("Number", "Число"); Список.Добавить("Boolean", "Булево"); Список.Добавить("Date", "Дата");
    Список.Добавить("Undefined", "Неопределено"); Список.Добавить("Null", "NULL результата запроса"); Список.Добавить("UUID", "Уникальный идентификатор");
    Коллекции = Новый Массив; Коллекции.Добавить(Метаданные.Справочники); Коллекции.Добавить(Метаданные.Документы); Коллекции.Добавить(Метаданные.ПланыВидовХарактеристик); Коллекции.Добавить(Метаданные.ПланыСчетов); Коллекции.Добавить(Метаданные.Перечисления);
    Для Каждого Коллекция Из Коллекции Цикл Для Каждого Описание Из Коллекция Цикл Список.Добавить(Описание.ПолноеИмя(), Описание.ПолноеИмя()); КонецЦикла; КонецЦикла;
    Возврат Список;
КонецФункции

Функция НовыйПараметрРедактора(Имя = "") Экспорт
    Возврат Новый Структура("name,type,mode", Имя, КодироватьОписаниеТипов(Новый ОписаниеТипов("Строка")), "prompt");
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

Функция ТипПараметраИзФормы(ИсходныйJSON, Типы, Разрядность, Точность, Неотрицательное, Длина, ЧастьДаты) Экспорт
    Для Каждого ЧислоТекст Из МассивЧиселПараметра(Разрядность, Точность, Длина) Цикл
        Если Не СтрПодобнаПоРегулярномуВыражению(ЧислоТекст, "^[0-9]{1,6}$") Тогда ОшибкаКонтракта("project.parameter", НСтр("ru='Квалификаторы задаются целыми неотрицательными числами.'")); КонецЕсли;
    КонецЦикла;
    Параметр = ЗначениеИзJSON(ИсходныйJSON); Описание = КопияДокументаПроекта(Поле(Параметр, "type")); ИменаТипов = Новый Массив;
    Для Каждого СтрокаТипа Из Типы Цикл
        Если ИменаТипов.Найти(СтрокаТипа.Имя) <> Неопределено Тогда ОшибкаКонтракта("project.parameter", НСтр("ru='Тип повторяется в составе допустимых типов.'")); КонецЕсли;
        ИменаТипов.Добавить(СтрокаТипа.Имя);
    КонецЦикла;
    Описание.Вставить("types", ИменаТипов);
    Поле(Описание, "number").Вставить("digits", Число(Разрядность)); Поле(Описание, "number").Вставить("scale", Число(Точность)); Поле(Описание, "number").Вставить("sign", ?(Неотрицательное, "nonnegative", "any"));
    Поле(Описание, "string").Вставить("length", Число(Длина)); Поле(Описание, "date").Вставить("part", ЧастьДаты);
    ОписаниеТипаРедактораПроекта(JSONИзЗначения(Описание)); Возврат JSONИзЗначения(Описание);
КонецФункции

Функция МассивЧиселПараметра(Первое, Второе, Третье)
    Результат = Новый Массив; Результат.Добавить(Первое); Результат.Добавить(Второе); Результат.Добавить(Третье); Возврат Результат;
КонецФункции

Функция ПараметрИзФормыПроекта(ИсходныйJSON, Имя, ТипJSON, Режим, Конфиденциальный, ЭтоСписок, ЗначенияJSON, Контекст) Экспорт
    Параметр = ЗначениеИзJSON(ИсходныйJSON);
    Параметр.Вставить("name", Имя); Параметр.Вставить("type", ЗначениеИзJSON(ТипJSON));
    Параметр.Вставить("mode", ?(Контекст = "session", "fixed", Режим));
    Если Конфиденциальный Или ЕстьПоле(Параметр, "confidential") Тогда Параметр.Вставить("confidential", Конфиденциальный); КонецЕсли;
    Параметр.Удалить("value"); Параметр.Удалить("values");
    Если Поле(Параметр, "mode") = "fixed" Тогда
        Значения = ЗначениеИзJSON(ЗначенияJSON);
        Если Не ЭтоСписок И Значения.Количество() <> 1 Тогда ОшибкаКонтракта("project.parameter", НСтр("ru='Для скалярного параметра требуется ровно одно значение.'")); КонецЕсли;
        Параметр.Вставить(?(ЭтоСписок, "values", "value"), ?(ЭтоСписок, Значения, Значения[0]));
        ПодготовитьПараметрыЗапросов(Новый Структура("commonParameters", МассивИзОдногоЗначения(Параметр)));
    КонецЕсли;
    ПроверитьУзелСхемы(Параметр, Поле(Поле(ВстроеннаяСхемаКонтрактов(), "$defs"), "commonParameter"), ВстроеннаяСхемаКонтрактов(), "project.parameter");
    Возврат JSONИзЗначения(Параметр);
КонецФункции

Функция ОбщиеПараметрыПроекта(ПравилаJSON, ВводJSON, Контекст) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Ввод = ЗначениеИзJSON(ВводJSON);
    Таблица = ТаблицаТекстаПредпросмотра("Имя,Режим,Тип,Представление");
    Для Каждого Параметр Из Поле(Правила, "commonParameters") Цикл
        СтрокаПараметра = Таблица.Добавить(); СтрокаПараметра.Имя = Поле(Параметр, "name");
        СтрокаПараметра.Режим = ?(Поле(Параметр, "mode") = "prompt", "Ввод перед подготовкой", "Фиксированное значение");
        СтрокаПараметра.Тип = ПредставлениеОписанияТиповПроекта(Поле(Параметр, "type"));
        Значения = Новый Массив;
        Если Контекст = "session" И ЕстьПоле(Ввод, СтрокаПараметра.Имя) Тогда
            Значение = Поле(Ввод, СтрокаПараметра.Имя); Значения = ?(ТипЗнч(Значение) = Тип("Массив"), Значение, МассивИзОдногоЗначения(Значение));
        ИначеЕсли ЕстьПоле(Параметр, "value") Тогда Значения.Добавить(Поле(Параметр, "value"));
        ИначеЕсли ЕстьПоле(Параметр, "values") Тогда Значения = Поле(Параметр, "values"); КонецЕсли;
        СтрокаПараметра.Представление = ?(Поле(Параметр, "confidential", Ложь), "***", ПредставлениеСпискаРедактора(JSONИзЗначения(Значения)));
    КонецЦикла;
    Возврат Таблица;
КонецФункции

Функция ОбщийПараметрПоИмениПроекта(ПравилаJSON, Имя, ВводJSON = "{}") Экспорт
    Для Каждого Параметр Из Поле(ЗначениеИзJSON(ПравилаJSON), "commonParameters") Цикл
        Если Поле(Параметр, "name") <> Имя Тогда Продолжить; КонецЕсли;
        Копия = КопияДокументаПроекта(Параметр); Ввод = ЗначениеИзJSON(ВводJSON);
        Если ЕстьПоле(Ввод, Имя) Тогда
            Значение = Поле(Ввод, Имя); Копия.Удалить("value"); Копия.Удалить("values"); Копия.Вставить(?(ТипЗнч(Значение) = Тип("Массив"), "values", "value"), Значение);
        КонецЕсли;
        Возврат JSONИзЗначения(Копия);
    КонецЦикла;
    ОшибкаКонтракта("project.parameter", НСтр("ru='Общий параметр не найден.'"));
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

Функция ПрименитьСеансовыйПараметрПроекта(ВводJSON, ПараметрJSON) Экспорт
    Ввод = ЗначениеИзJSON(ВводJSON); Параметр = ЗначениеИзJSON(ПараметрJSON);
    Ввод.Вставить(Поле(Параметр, "name"), ?(ЕстьПоле(Параметр, "values"), Поле(Параметр, "values"), Поле(Параметр, "value")));
    Возврат JSONИзЗначения(Ввод);
КонецФункции

Функция ПроверитьПравилаПроекта(Корень, ИмяНабора, ПравилаJSON, ПараметрыJSON = "{}", ПроверятьВвод = Ложь) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); ПроверитьКонтракт("rules", Правила);
    Проект = ОткрытьПроектОбмена(Корень); Источник = ИсточникПроекта(Корень); Приемник = Поле(Правила, "targetParticipantId");
    Если Источник = Неопределено Тогда ОшибкаКонтракта("project.source", НСтр("ru='В проекте отсутствует источник.'")); КонецЕсли;
    ПроверитьНаправление(Правила, Поле(Источник, "participantId"), Приемник);
    Документ = ПоследняяСхемаПроекта(Корень, Приемник);
    Если Документ = Неопределено Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Без схемы приёмника подготовка запрещена.'")); КонецЕсли;
    Конфигурация = Поле(Поле(Документ, "schema"), "configuration"); Текущая = СведенияОКонфигурацииВыгрузки();
    Если Поле(Конфигурация, "name") <> Текущая.name Или Поле(Конфигурация, "version") <> Текущая.version Тогда
        ОшибкаКонтракта("project.configuration", НСтр("ru='Схема относится к другому имени или релизу конфигурации. Межконфигурационный перенос не поддерживается.'"));
    КонецЕсли;
    Если НеоднозначныеТипыПравил(Правила).Количество() > 0 Тогда ОшибкаКонтракта("project.ambiguous", НСтр("ru='Есть несколько реальных правил одного типа. Записи сохранены; неоднозначное исполнение заблокировано.'")); КонецЕсли;
    Диагностика = ТаблицаТекстаПредпросмотра("Правило,Поле,Уровень,Описание");
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Попытка
            Цель = КонтрактОбъектаПроекта(Документ, Поле(Правило, "targetType"));
            Если Поле(Поле(Правило, "identity"), "kind") = "virtual" Тогда
                СохраненнаяЦель = НайтиКонтрактЦелиЗапроса(Правила, Поле(Правило, "targetType")); СхемаИсточника = СхемаВиртуальногоПравила(Правило, Правила);
            Иначе
                СхемаИсточника = ОписаниеОбъектаСхемыЦели(Поле(Правило, "sourceType"));
                Если Поле(СхемаИсточника, "kind") <> Поле(Цель, "kind") Или Поле(СхемаИсточника, "hierarchy") <> Поле(Цель, "hierarchy") Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Несовместимый вид объекта или иерархия.'")); КонецЕсли;
                Владельцы = Новый Массив;
                Для Каждого ИмяВладельца Из Поле(СхемаИсточника, "ownerTypes") Цикл Владельцы.Добавить(ТипПриемникаПоКарте(ИмяВладельца, Правила)); КонецЦикла;
                Если Владельцы.Количество() <> Поле(Цель, "ownerTypes").Количество() Тогда ОшибкаКонтракта("project.owners", НСтр("ru='Состав владельцев несовместим.'")); КонецЕсли;
                Для Каждого ИмяВладельца Из Владельцы Цикл Если Поле(Цель, "ownerTypes").Найти(ИмяВладельца) = Неопределено Тогда ОшибкаКонтракта("project.owners", НСтр("ru='Тип владельца отсутствует в схеме приёмника.'")); КонецЕсли; КонецЦикла;
            КонецЕсли;
            Для Каждого ПолеПравила Из Поле(Правило, "fields") Цикл
                Если Не АктивноПолеПравилаПакета(ПолеПравила, Правило) Тогда Продолжить; КонецЕсли;
                ЦелевоеПоле = ОписаниеПоляСхемы(Цель, Поле(ПолеПравила, "target"));
                Если Поле(ПолеПравила, "write") И Поле(ЦелевоеПоле, "readOnly") Тогда ОшибкаКонтракта("project.readonly", НСтр("ru='Служебное поле нельзя записывать обычным назначением.'")); КонецЕсли;
                ИсходноеПоле = Неопределено;
                Для Каждого Описание Из Поле(СхемаИсточника, "fields") Цикл Если Поле(Описание, "name") = Поле(ПолеПравила, "source") Тогда ИсходноеПоле = Описание; КонецЕсли; КонецЦикла;
                Если ИсходноеПоле <> Неопределено Тогда ПроверитьСовместимостьТиповПредпросмотра(ПеренестиОписаниеТиповПакета(Поле(ИсходноеПоле, "type"), Правила), Поле(ЦелевоеПоле, "type")); КонецЕсли;
            КонецЦикла;
            Для Каждого Ограничение Из ОграниченияОбъектаСхемыПроекта(Документ, Поле(Правило, "targetType")) Цикл
                Если Поле(Ограничение, "object") = Поле(Правило, "targetType") И Поле(Ограничение, "field") = "*" Тогда ОшибкаКонтракта("project.unsupported", Поле(Ограничение, "error")); КонецЕсли;
            КонецЦикла;
            Если ЭтоИмяКонстанты(Поле(Правило, "sourceType")) Тогда ПроверитьПравилоКонстанты(Правило); КонецЕсли;
            Для Каждого Набор Из Поле(Правило, "datasets") Цикл
                Если Поле(Набор, "provider") = "auto" Тогда
                    Если СтрРазделить("header,constant", ",").Найти(Поле(Набор, "role")) = Неопределено Тогда ОшибкаКонтракта("project.adapter", НСтр("ru='Автоматический дочерний адаптер ещё не реализован. Используйте поддержанный запрос.'")); КонецЕсли;
                    Если Поле(Набор, "role") = "header" И Поле(Правило, "selection") <> "savedMapping" Тогда
                        ПоляПравилаАвтовыгрузки(Правило); ЗапросПорцииАвтовыгрузки(Правило, Неопределено, 1);
                        Если СтрРазделить("explicit,fullDependency", ",").Найти(Поле(Правило, "selection")) <> Неопределено Тогда НайтиСправочникВыгрузки(Поле(Правило, "sourceType")); КонецЕсли;
                    КонецЕсли;
                ИначеЕсли Поле(Набор, "completeness") <> "absent" Тогда
                    ПроверитьПривязкиКолонокПровайдера(Набор); ПараметрыТекстаЗапроса(Поле(Набор, "queryText"));
                КонецЕсли;
            КонецЦикла;
            Если Поле(Правило, "selection") = "matchOnly" И Не ЭтоИмяКонстанты(Поле(Правило, "sourceType")) И Поле(Правило, "matchKeys").Количество() = 0 И Не Поле(Правило, "uuidMatch") Тогда
                СтрокаДиагностики = Диагностика.Добавить(); СтрокаДиагностики.Правило = Поле(Правило, "ruleId"); СтрокаДиагностики.Уровень = "Предупреждение"; СтрокаДиагностики.Описание = НСтр("ru='Зависимость Только поиск не имеет ключа. Фактическая непустая ссылка потребует настройки или сохранённого соответствия.'");
            КонецЕсли;
        Исключение
            СтрокаДиагностики = Диагностика.Добавить(); СтрокаДиагностики.Правило = Поле(Правило, "ruleId"); СтрокаДиагностики.Уровень = "Ошибка"; СтрокаДиагностики.Описание = ОписаниеОшибки();
        КонецПопытки;
    КонецЦикла;
    Если ПроверятьВвод Тогда ПодготовитьПараметрыЗапросов(Правила, ЗначениеИзJSON(ПараметрыJSON)); КонецЕсли;
    ПроверитьИсториюВиртуальныхКлючей(КаталогПарыЗагрузки(Корень + "/Storage", Поле(Правила, "sourceParticipantId"), Приемник), Правила);
    Возврат Диагностика;
КонецФункции

Функция СписокКартПроекта(Корень, Источник, Приемник) Экспорт
    Каталог = ПутьВПроекте(Корень, СегментыПутиПроекта("Storage/" + ПроверенныйUUIDПроекта(Источник) + "-" + ПроверенныйUUIDПроекта(Приемник)));
    Таблица = ТаблицаТекстаПредпросмотра("Имя,Редакция");
    Для Каждого ФайлКарты Из НайтиФайлы(Каталог, "map-*.json") Цикл
        Карта = ПрочитатьФайлКонтракта("mappings", ФайлКарты.ПолноеИмя); ПроверитьНаправление(Карта, Источник, Приемник);
        СтрокаКарты = Таблица.Добавить(); СтрокаКарты.Имя = ФайлКарты.Имя; СтрокаКарты.Редакция = XMLСтрока(Поле(Карта, "revision"));
    КонецЦикла;
    Возврат Таблица;
КонецФункции

Функция КонтекстПодготовкиПроекта(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, ВводJSON, ИмяКарты, РазмерПорции, РазмерЧасти) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Приемник = Поле(Правила, "targetParticipantId"); Источник = Поле(Правила, "sourceParticipantId");
    Проект = ОткрытьПроектОбмена(Корень); ПрофильИсточника = ИсточникПроекта(Корень);
    ПрофильПриемника = ПрочитатьФайлКонтракта("profile", ПутьВПроекте(Корень, СегментыПутиПроекта("Profiles/Targets/" + ПроверенныйUUIDПроекта(Приемник) + ".json")));
    Если ПрофильИсточника = Неопределено Или Поле(ПрофильПриемника, "participantId") <> Приемник Тогда ОшибкаКонтракта("project.participants", НСтр("ru='Профили участников изменены или отсутствуют.'")); КонецЕсли;
    ПроверитьНаправление(Правила, Поле(ПрофильИсточника, "participantId"), Поле(ПрофильПриемника, "participantId"));
    Последняя = ПоследняяРедакцияПравилПроекта(Корень, Приемник, ИмяНабора);
    Если Последняя = Неопределено Или Не РавныЗначенияКонтракта(Последняя, Правила) Тогда ОшибкаКонтракта("project.unsaved", НСтр("ru='Перед подготовкой сохраните текущую редакцию правил. Если файл изменён другим сеансом, откройте его заново.'")); КонецЕсли;
    ПроверенноеИмяПроекта(ИмяПакета);
    Путь = ПутьВПроекте(Корень, СегментыПутиПроекта("Packages/" + Приемник + "/" + ИмяПакета + ".exchange.zip"));
    ФайлПакета = Новый Файл(Путь);
    Если ФайлПакета.Существует() Тогда ОшибкаКонтракта("project.package", НСтр("ru='Имя пакета уже занято. Пакеты не перезаписываются; задайте новое имя.'")); КонецЕсли;
    ПутьКарты = ""; ХешКарты = "";
    Если Не ПустаяСтрока(ИмяКарты) Тогда
        ПутьКарты = ПутьВПроекте(Корень, СегментыПутиПроекта("Storage/" + Источник + "-" + Приемник + "/" + ПроверенноеИмяПроекта(ИмяКарты)));
        Карта = ПрочитатьФайлКонтракта("mappings", ПутьКарты); ПроверитьНаправление(Карта, Источник, Приемник); ХешКарты = ХешФайла(ПутьКарты);
    КонецЕсли;
    Схема = ПоследняяСхемаПроекта(Корень, Приемник);
    Если Схема = Неопределено Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Отсутствует схема приёмника.'")); КонецЕсли;
    Контекст = Новый Структура("root,rulesName,rules,schema,input,mapPath,mapHash,output,batchSize,partLimit", КореньКаталогаПроекта(Корень), ИмяНабора, Правила, Схема, ЗначениеИзJSON(ВводJSON), ПутьКарты, ХешКарты, Путь, РазмерПорции, РазмерЧасти);
    Контекст.Вставить("project", Проект.passport); Контекст.Вставить("sourceProfile", ПрофильИсточника); Контекст.Вставить("targetProfile", ПрофильПриемника);
    Возврат Контекст;
КонецФункции

Функция НачатьПодготовкуПроекта(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, ВводJSON, ИмяКарты, РазмерПорции, РазмерЧасти) Экспорт
    Диагностика = ПроверитьПравилаПроекта(Корень, ИмяНабора, ПравилаJSON, ВводJSON, Истина);
    Для Каждого СтрокаДиагностики Из Диагностика Цикл Если СтрокаДиагностики.Уровень = "Ошибка" Тогда ОшибкаКонтракта("project.validation", СтрокаДиагностики.Описание); КонецЕсли; КонецЦикла;
    Контекст = КонтекстПодготовкиПроекта(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, ВводJSON, ИмяКарты, РазмерПорции, РазмерЧасти);
    ФайлНазначения = Новый Файл(Контекст.output); СоздатьКаталог(ФайлНазначения.Путь);
    Ядро = НачатьАвтовыгрузку(JSONИзЗначения(Контекст.rules), Поле(Контекст.rules, "sourceParticipantId"), Поле(Контекст.rules, "targetParticipantId"), Контекст.output, РазмерПорции, РазмерЧасти, Контекст.mapPath, Контекст.input);
    Возврат Новый Структура("context,inputHash,core,effectiveRules", Контекст, ХешЗначенияЗагрузки(Контекст), Ядро, JSONИзЗначения(Ядро.rules));
КонецФункции

Функция ПродолжитьПодготовкуПроекта(Задание, Остановить = Ложь) Экспорт
    Задание.core = ПродолжитьАвтовыгрузку(Задание.core, Остановить); Возврат Задание;
КонецФункции

Функция ОпубликоватьПакетПроекта(Задание, Корень, ИмяНабора, ПравилаJSON, ИмяПакета, ВводJSON, ИмяКарты, РазмерПорции, РазмерЧасти) Экспорт
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        Контекст = КонтекстПодготовкиПроекта(Корень, ИмяНабора, ПравилаJSON, ИмяПакета, ВводJSON, ИмяКарты, РазмерПорции, РазмерЧасти);
        Если ХешЗначенияЗагрузки(Контекст) <> Задание.inputHash Или Не РавныПравиламЗадания(Задание.core, Задание.effectiveRules, Поле(Контекст.rules, "sourceParticipantId"), Поле(Контекст.rules, "targetParticipantId"), Контекст.output) Тогда
            ОшибкаКонтракта("project.stale", НСтр("ru='Схема, правила, параметры, карта или путь изменились после подготовки. Подтверждение запрещено; подготовьте состав заново.'"));
        КонецЕсли;
        Результат = ПодтвердитьАвтовыгрузку(Задание.core); Блокировка.Закрыть(); Возврат Результат;
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
КонецФункции

Функция СоставПодготовкиПроекта(Задание) Экспорт
    Возврат СоставАвтовыгрузки(Задание.core);
КонецФункции

Функция ИзмененыПравилаПроекта(РабочиеJSON, БазовыеJSON) Экспорт
    Если ПустаяСтрока(РабочиеJSON) Тогда Возврат Ложь; КонецЕсли;
    Если ПустаяСтрока(БазовыеJSON) Тогда Возврат Истина; КонецЕсли;
    Возврат Не РавныЗначенияКонтракта(ЗначениеИзJSON(РабочиеJSON), ЗначениеИзJSON(БазовыеJSON));
КонецФункции

Функция ИсключитьПравилоПроекта(ПравилаJSON, Идентификатор) Экспорт
    Правила = ЗначениеИзJSON(ПравилаJSON); Объекты = Поле(Правила, "objects");
    Найденный = -1;
    Для Индекс = 0 По Объекты.Количество() - 1 Цикл Если Поле(Объекты[Индекс], "ruleId") = Идентификатор Тогда Найденный = Индекс; КонецЕсли; КонецЦикла;
    Если Найденный < 0 Тогда ОшибкаКонтракта("project.rule", НСтр("ru='Правило уже отсутствует в наборе.'")); КонецЕсли;
    Объекты.Удалить(Найденный); Возврат JSONИзЗначения(Правила);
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

Функция ПроекцияПравилПроекта(ПравилаJSON) Экспорт
    Дерево = Новый ДеревоЗначений;
    Для Каждого Колонка Из СтрРазделить("Идентификатор,Имя,Источник,Приемник,Политика,Провайдер,Состояние", ",") Цикл Дерево.Колонки.Добавить(Колонка, Новый ОписаниеТипов("Строка")); КонецЦикла;
    Виды = Новый Соответствие;
    Виды.Вставить("Константа", "Константы"); Виды.Вставить("Справочник", "Справочники"); Виды.Вставить("Документ", "Документы");
    Виды.Вставить("ПланВидовХарактеристик", "Планы видов характеристик"); Виды.Вставить("ПланСчетов", "Планы счетов");
    Виды.Вставить("РегистрСведений", "Регистры сведений"); Виды.Вставить("РегистрНакопления", "Регистры накопления"); Виды.Вставить("РегистрБухгалтерии", "Регистры бухгалтерии");
    Группы = Новый Соответствие;
    Для Каждого Пара Из Виды Цикл СтрокаГруппы = Дерево.Строки.Добавить(); СтрокаГруппы.Имя = Пара.Значение; Группы.Вставить(Пара.Ключ, СтрокаГруппы); КонецЦикла;
    Если ПустаяСтрока(ПравилаJSON) Тогда Возврат Дерево; КонецЕсли;
    Правила = ЗначениеИзJSON(ПравилаJSON); ПроверитьКонтракт("rules", Правила);
    Для Каждого Правило Из Поле(Правила, "objects") Цикл
        Вид = СтрРазделить(Поле(Правило, "targetType"), ".")[0]; Группа = Группы.Получить(Вид);
        Если Группа = Неопределено Тогда ОшибкаКонтракта("project.tree", НСтр("ru='Неподдерживаемый вид правила.'")); КонецЕсли;
        СтрокаПравила = Группа.Строки.Добавить(); СтрокаПравила.Идентификатор = Поле(Правило, "ruleId");
        СтрокаПравила.Имя = Поле(Правило, "targetType"); СтрокаПравила.Источник = Поле(Правило, "sourceType"); СтрокаПравила.Приемник = Поле(Правило, "targetType");
        Политики = Новый Соответствие; Политики.Вставить("explicit", "Явный перенос"); Политики.Вставить("matchOnly", "Только поиск"); Политики.Вставить("fullDependency", "Полный перенос зависимости"); Политики.Вставить("savedMapping", "По сохранённой карте");
        СтрокаПравила.Политика = Политики.Получить(Поле(Правило, "selection"));
        Провайдеры = Новый Соответствие;
        Для Каждого Набор Из Поле(Правило, "datasets") Цикл Провайдеры.Вставить(Поле(Набор, "provider"), Истина); КонецЦикла;
        СтрокаПравила.Провайдер = ?(Провайдеры.Количество() > 1, "Смешанный", ?(Провайдеры.Получить("query") = Истина, "Запрос", "Авто"));
        СтрокаПравила.Состояние = НСтр("ru='Требует проверки'");
    КонецЦикла;
    Возврат Дерево;
КонецФункции

Функция ПустаяДиагностикаПроекта() Экспорт
    Возврат ТаблицаТекстаПредпросмотра("Правило,Поле,Уровень,Описание");
КонецФункции

Функция ПроверенныйUUIDПроекта(Значение)
    Нормальный = НРег(Строка(Новый УникальныйИдентификатор(Значение)));
    Если Значение <> Нормальный Тогда ОшибкаКонтракта("project.uuid", НСтр("ru='Недопустимый UUID документа проекта.'")); КонецЕсли;
    Возврат Нормальный;
КонецФункции

Функция ПоследняяРедакцияПравилПроекта(Корень, Приемник, Имя) Экспорт
    Каталог = ПутьВПроекте(Корень, СегментыПутиПроекта("Rules/" + ПроверенныйUUIDПроекта(Приемник) + "/" + ПроверенноеИмяПроекта(Имя)));
    Последняя = Неопределено; Номер = 0;
    Для Каждого ФайлРедакции Из НайтиФайлы(Каталог, "rev-*.json") Цикл
        Если Не СтрПодобнаПоРегулярномуВыражению(ФайлРедакции.Имя, "^rev-[0-9]{6}\.json$") Тогда ОшибкаКонтракта("project.rules", НСтр("ru='Неизвестный файл редакции правил.'")); КонецЕсли;
        Редакция = ПрочитатьФайлКонтракта("rules", ФайлРедакции.ПолноеИмя);
        Если Поле(Редакция, "targetParticipantId") <> Приемник Или ФайлРедакции.Имя <> "rev-" + Формат(Поле(Редакция, "revision"), "ЧЦ=6; ЧВН=; ЧГ=0") + ".json" Тогда
            ОшибкаКонтракта("project.rules", НСтр("ru='Направление или имя редакции правил не совпадает с содержимым.'"));
        КонецЕсли;
        Если Последняя <> Неопределено И Поле(Последняя, "rulesId") <> Поле(Редакция, "rulesId") Тогда ОшибкаКонтракта("project.rules", НСтр("ru='В одном наборе обнаружены разные идентификаторы правил.'")); КонецЕсли;
        Если Поле(Редакция, "revision") > Номер Тогда Последняя = Редакция; Номер = Поле(Редакция, "revision"); КонецЕсли;
    КонецЦикла;
    Возврат Последняя;
КонецФункции

Функция СохранитьПравилаПроекта(Корень, Имя, ПравилаJSON, БазовыеJSON = "") Экспорт
    ПроверенноеИмяПроекта(Имя); ОткрытьПроектОбмена(Корень);
    Правила = ЗначениеИзJSON(ПравилаJSON); ПроверитьКонтракт("rules", Правила);
    Источник = ИсточникПроекта(Корень);
    Если Источник = Неопределено Тогда ОшибкаКонтракта("project.source", НСтр("ru='Создайте или импортируйте профиль источника.'")); КонецЕсли;
    Приемник = Поле(Правила, "targetParticipantId");
    ПроверитьНаправление(Правила, Поле(Источник, "participantId"), Приемник);
    Найден = Ложь;
    Для Каждого Профиль Из ПрофилиПроекта(Корень) Цикл Если Поле(Профиль, "participantId") = Приемник Тогда Найден = Истина; КонецЕсли; КонецЦикла;
    Если Не Найден Тогда ОшибкаКонтракта("project.target", НСтр("ru='Приёмник отсутствует в проекте.'")); КонецЕсли;
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        Последняя = ПоследняяРедакцияПравилПроекта(Корень, Приемник, Имя);
        База = ?(ПустаяСтрока(БазовыеJSON), Неопределено, ЗначениеИзJSON(БазовыеJSON));
        Если Последняя = Неопределено Тогда
            Если База <> Неопределено Тогда ОшибкаКонтракта("project.conflict", НСтр("ru='Базовая редакция отсутствует на диске.'")); КонецЕсли;
        Иначе
            Если База = Неопределено Или Не РавныЗначенияКонтракта(База, Последняя) Тогда ОшибкаКонтракта("project.conflict", НСтр("ru='Набор правил изменён другим сеансом. Откройте актуальную редакцию; автоматического слияния нет.'")); КонецЕсли;
            Если Поле(Правила, "rulesId") <> Поле(Последняя, "rulesId") Тогда ОшибкаКонтракта("project.rules", НСтр("ru='Подмена идентификатора набора запрещена.'")); КонецЕсли;
            Правила.Вставить("revision", Поле(Последняя, "revision"));
            Если РавныЗначенияКонтракта(Правила, Последняя) Тогда Блокировка.Закрыть(); Возврат Последняя; КонецЕсли;
            Правила.Вставить("revision", Поле(Последняя, "revision") + 1);
        КонецЕсли;
        Если Поле(Правила, "revision") > 999999 Тогда ОшибкаКонтракта("project.revision", НСтр("ru='Исчерпан диапазон редакций набора.'")); КонецЕсли;
        Путь = ПутьВПроекте(Корень, СегментыПутиПроекта("Rules/" + Приемник + "/" + Имя + "/rev-" + Формат(Поле(Правила, "revision"), "ЧЦ=6; ЧВН=; ЧГ=0") + ".json"));
        ФайлРедакции = Новый Файл(Путь); СоздатьКаталог(ФайлРедакции.Путь);
        ЗаписатьФайлКонтракта("rules", Путь, Правила); Блокировка.Закрыть();
    Исключение Блокировка.Закрыть(); ВызватьИсключение; КонецПопытки;
    Возврат Правила;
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

Функция КопияДокументаПроекта(Документ) Экспорт
    Возврат ЗначениеИзJSON(JSONИзЗначения(Документ));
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

Функция ПоследняяСхемаПроекта(Корень, Приемник) Экспорт
    Каталог = ПутьВПроекте(Корень, СегментыПутиПроекта("Metadata/" + ПроверенныйUUIDПроекта(Приемник)));
    Последняя = Неопределено; Номер = 0;
    Для Каждого ФайлСхемы Из НайтиФайлы(Каталог, "schema-*.json") Цикл
        Если Не СтрПодобнаПоРегулярномуВыражению(ФайлСхемы.Имя, "^schema-[0-9]{6}\.json$") Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Неизвестный файл версии схемы.'")); КонецЕсли;
        Документ = ПрочитатьДокументПроекта(Корень, "Metadata/" + Приемник + "/" + ФайлСхемы.Имя);
        Схема = Поле(Документ, "schema"); ПроверитьКонтракт("metadata", Схема);
        Если Поле(Схема, "participantId") <> Приемник Или ФайлСхемы.Имя <> "schema-" + Формат(Поле(Документ, "revision"), "ЧЦ=6; ЧВН=; ЧГ=0") + ".json" Тогда
            ОшибкаКонтракта("project.schema", НСтр("ru='UUID приёмника или номер схемы не соответствует каталогу.'"));
        КонецЕсли;
        Если Поле(Документ, "revision") > Номер Тогда Последняя = Документ; Номер = Поле(Документ, "revision"); КонецЕсли;
    КонецЦикла;
    Если Последняя <> Неопределено Тогда
        Последняя.Вставить("root", КореньКаталогаПроекта(Корень));
        Если ЕстьПоле(Последняя, "storageFormat") Тогда
            Если Поле(Последняя, "storageFormat") <> "segmented-1" Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Неизвестный локальный формат схемы.'")); КонецЕсли;
            ПроверитьФрагментыСхемыПроекта(Последняя);
        КонецЕсли;
    КонецЕсли;
    Возврат Последняя;
КонецФункции

Функция СохранитьСхемуПриемникаПроекта(Корень, Приемник) Экспорт
    ОткрытьПроектОбмена(Корень); ПроверенныйUUIDПроекта(Приемник);
    Профиль = ПрочитатьФайлКонтракта("profile", ПутьВПроекте(Корень, СегментыПутиПроекта("Profiles/Targets/" + Приемник + ".json")));
    Если Поле(Профиль, "participantId") <> Приемник Тогда ОшибкаКонтракта("project.target", НСтр("ru='Неверный профиль приёмника.'")); КонецЕсли;
    Блокировка = ОткрытьБлокировкуПроекта(Корень);
    Попытка
        Предыдущая = ПоследняяСхемаПроекта(Корень, Приемник);
        Номер = ?(Предыдущая = Неопределено, 1, Поле(Предыдущая, "revision", 0) + 1);
        Если Номер > 999999 Тогда ОшибкаКонтракта("project.schema.revision", НСтр("ru='Достигнут предел номера редакции схемы.'")); КонецЕсли;
        КаталогВерсии = "Metadata/" + Приемник + "/v-" + Формат(Номер, "ЧЦ=6; ЧВН=; ЧГ=0") + "-" + НРег(Строка(Новый УникальныйИдентификатор));
        СоздатьКаталог(ПутьВПроекте(Корень, СегментыПутиПроекта(КаталогВерсии)));
        Индексы = Новый Соответствие; Всего = 0; Ограничений = 0;
        Для Каждого Коллекция Из КоллекцииСхемыПроекта() Цикл
            Для Каждого Описание Из Коллекция Цикл
                Диагностика = Новый Массив; Объект = ОписаниеОбъектаДляПроекта(Описание, Диагностика);
                ПроверитьКонтракт("metadata", Новый Структура("formatVersion,participantId,configuration,objects", 1, Приемник, СведенияОКонфигурацииВыгрузки(), МассивИзОдногоЗначения(Объект)));
                Всего = Всего + 1; Ограничений = Ограничений + Диагностика.Количество();
                ИмяФайла = "object-" + Формат(Всего, "ЧЦ=6; ЧВН=; ЧГ=0") + ".json";
                ЗаписатьДокументПроекта(Корень, КаталогВерсии + "/" + ИмяФайла, Новый Структура("object,unsupported", Объект, Диагностика));
                Запись = СведенияОФрагментеСхемы(Корень, КаталогВерсии, ИмяФайла); Запись.Вставить("name", Поле(Объект, "name")); Запись.Вставить("kind", Поле(Объект, "kind"));
                Корзина = КорзинаИндексаСхемы(Поле(Объект, "name")); Индекс = Индексы.Получить(Корзина);
                Если Индекс = Неопределено Тогда Индекс = Новый Соответствие; Индексы.Вставить(Корзина, Индекс); КонецЕсли;
                Если ЕстьПоле(Индекс, Поле(Объект, "name")) Тогда ОшибкаКонтракта("project.schema", НСтр("ru='Обнаружен повтор объекта схемы.'")); КонецЕсли;
                Индекс.Вставить(Поле(Объект, "name"), Запись);
            КонецЦикла;
        КонецЦикла;
        ЧастиИндекса = Новый Соответствие;
        Для Каждого Пара Из Индексы Цикл
            ИмяФайла = "index-" + Пара.Ключ + ".json";
            ЗаписатьДокументПроекта(Корень, КаталогВерсии + "/" + ИмяФайла, Пара.Значение);
            ЧастиИндекса.Вставить(Пара.Ключ, СведенияОФрагментеСхемы(Корень, КаталогВерсии, ИмяФайла));
        КонецЦикла;
        Заголовок = Новый Структура("formatVersion,participantId,configuration,objects", 1, Приемник, СведенияОКонфигурацииВыгрузки(), Новый Массив);
        Документ = Новый Структура("storageFormat,revision,createdAt,schema,directory,indexParts,objectsCount,diagnosticCount", "segmented-1", Номер, XMLСтрока(ТекущаяДата()), Заголовок, КаталогВерсии, ЧастиИндекса, Всего, Ограничений);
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
    ПроверитьФайлФрагментаСхемы(Документ, Запись);
    Возврат ПрочитатьДокументПроекта(Поле(Документ, "root"), Поле(Документ, "directory") + "/" + Поле(Запись, "file"));
КонецФункции

Функция ПроверитьФайлФрагментаСхемы(Документ, Запись)
    Корень = Поле(Документ, "root"); Каталог = Поле(Документ, "directory"); Имя = ПроверенноеИмяПроекта(Поле(Запись, "file"));
    Приемник = ПроверенныйUUIDПроекта(Поле(Поле(Документ, "schema"), "participantId"));
    Если Лев(Каталог, СтрДлина("Metadata/" + Приемник + "/v-")) <> "Metadata/" + Приемник + "/v-" Тогда ОшибкаКонтракта("project.schema.path", НСтр("ru='Каталог фрагмента не принадлежит версии схемы этого приёмника.'")); КонецЕсли;
    Путь = ПутьВПроекте(Корень, СегментыПутиПроекта(Каталог + "/" + Имя)); ФайлФрагмента = Новый Файл(Путь);
    Если Не ФайлФрагмента.Существует() Или ФайлФрагмента.ЭтоКаталог() Тогда ОшибкаКонтракта("project.schema.part", НСтр("ru='Фрагмент схемы отсутствует или недоступен. Выбор прежней версии автоматически не выполняется.'")); КонецЕсли;
    Если ФайлФрагмента.Размер() > ЛимитыФормата().jsonBytes Тогда ОшибкаКонтракта("project.schema.part", НСтр("ru='Отдельный фрагмент схемы превышает допустимый размер.'")); КонецЕсли;
    Если ФайлФрагмента.Размер() <> Поле(Запись, "bytes") Или ХешФайла(Путь) <> Поле(Запись, "sha256") Тогда ОшибкаКонтракта("project.schema.part", НСтр("ru='Контрольная сумма фрагмента схемы не совпадает. Работа с этой схемой заблокирована.'")); КонецЕсли;
    Возврат Путь;
КонецФункции

Процедура ПроверитьФрагментыСхемыПроекта(Документ)
    Всего = 0; Имена = Новый Соответствие;
    Для Каждого Пара Из Поле(Документ, "indexParts") Цикл
        Индекс = ПрочитатьФрагментСхемыПроекта(Документ, Пара.Значение);
        Для Каждого Объект Из Индекс Цикл
            Если КорзинаИндексаСхемы(Объект.Ключ) <> Пара.Ключ Или Объект.Ключ <> Поле(Объект.Значение, "name") Или ЕстьПоле(Имена, Объект.Ключ) Тогда ОшибкаКонтракта("project.schema.index", НСтр("ru='Индекс схемы повреждён или содержит повторы.'")); КонецЕсли;
            ПроверитьФайлФрагментаСхемы(Документ, Объект.Значение);
            Имена.Вставить(Объект.Ключ, Истина); Всего = Всего + 1;
        КонецЦикла;
    КонецЦикла;
    Если Всего <> Поле(Документ, "objectsCount") Тогда ОшибкаКонтракта("project.schema.index", НСтр("ru='Число объектов в индексе схемы не совпадает с паспортом версии.'")); КонецЕсли;
КонецПроцедуры

Функция ДанныеОбъектаСхемыПроекта(Документ, Имя)
    Корзина = КорзинаИндексаСхемы(Имя); ЗаписьИндекса = Поле(Поле(Документ, "indexParts"), Корзина);
    Если ЗаписьИндекса = Неопределено Тогда ОшибкаКонтракта("project.target", НСтр("ru='Объект отсутствует в схеме приёмника.'")); КонецЕсли;
    Индекс = ПрочитатьФрагментСхемыПроекта(Документ, ЗаписьИндекса); Запись = Поле(Индекс, Имя);
    Если Запись = Неопределено Тогда ОшибкаКонтракта("project.target", НСтр("ru='Объект отсутствует в схеме приёмника.'")); КонецЕсли;
    Данные = ПрочитатьФрагментСхемыПроекта(Документ, Запись);
    Если Поле(Поле(Данные, "object"), "name") <> Имя Тогда ОшибкаКонтракта("project.schema.index", НСтр("ru='Объект фрагмента не соответствует индексу.'")); КонецЕсли;
    Возврат Данные;
КонецФункции

Функция СписокОбъектовСхемыПроекта(Документ) Экспорт
    Если Не ЕстьПоле(Документ, "storageFormat") Тогда Возврат Поле(Поле(Документ, "schema"), "objects"); КонецЕсли;
    Результат = Новый Массив;
    Для Каждого Пара Из Поле(Документ, "indexParts") Цикл
        Для Каждого Объект Из ПрочитатьФрагментСхемыПроекта(Документ, Пара.Значение) Цикл Результат.Добавить(Новый Структура("name,kind", Объект.Ключ, Поле(Объект.Значение, "kind"))); КонецЦикла;
    КонецЦикла;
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
    Если СтрНайти(НРег(СтрокаСоединенияИнформационнойБазы()), "file=") = 0 Тогда
        ОшибкаКонтракта("project.environment", НСтр("ru='В этой итерации поддерживается файловая информационная база. Передача клиентских файлов на сервер ещё не реализована.'"));
    КонецЕсли;
    Если Не СтрПодобнаПоРегулярномуВыражению(Каталог, "^[A-Za-z]:[\\/].*$") Или СтрНайти(Каталог, "..") > 0 Тогда
        ОшибкаКонтракта("project.root", НСтр("ru='Для файловой базы укажите абсолютный путь на локальном диске без переходов к родительскому каталогу.'"));
    КонецЕсли;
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
    Оболочка = Новый Структура("formatVersion,data,sha256", 1, Данные, ХешЗначенияЗагрузки(Данные));
    Текст = JSONИзЗначения(Оболочка);
    Если ПолучитьДвоичныеДанныеИзСтроки(Текст, КодировкаТекста.UTF8).Размер() > ЛимитыФормата().jsonBytes Тогда
        ОшибкаКонтракта("project.fragment", НСтр("ru='Отдельный фрагмент проекта превышает 4 МиБ. Файл не опубликован; общий размер схемы этим пределом не ограничивается.'"));
    КонецЕсли;
    ЗаписатьНовыйТекстФайла(Путь, Текст);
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

Функция ДобавитьПрофильПроекта(Корень, Роль, Имя, ИмпортJSON = "") Экспорт
    ОткрытьПроектОбмена(Корень);
    Если Роль <> "source" И Роль <> "target" Тогда ОшибкаКонтракта("project.role", НСтр("ru='Неизвестная роль участника.'")); КонецЕсли;
    Профиль = ?(ПустаяСтрока(ИмпортJSON), СоздатьПрофиль(Имя), ЗначениеИзJSON(ИмпортJSON));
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
