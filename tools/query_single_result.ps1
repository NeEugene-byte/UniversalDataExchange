param(
    [ValidatePattern('^[a-z0-9-]+$')][string]$Case='acceptance',
    [string]$BaselineRevision='',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$env:PYTHONIOENCODING='utf-8'
& $Python "$PSScriptRoot/prepare_query_single_result.py" $Case $BaselineRevision
if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки собственной лаборатории'}
$config="$root/build/query-single-$Case"
$lab="$root/experiments/lab-query-single-$Case"
$out="$root/evidence/query-single-$Case"
$module="$config/DataProcessors/Арт_ПроверкаЕдинственногоРезультата/Ext/ObjectModule.bsl"
# Проверяется весь модуль, а не только объявленный корень тестов.
$bsl=Get-Content -LiteralPath $module -Raw
$code=[regex]::Replace($bsl,'"(?:[^"]|"")*"|//[^\r\n]*','')
if($code -match '(?i)\b(ОткрытьФорму|ПолучитьФорму|СоздатьФорму|Вопрос|Предупреждение|ПоказатьВопрос|ПоказатьПредупреждение)\s*\(') {throw 'Обнаружен оконный вызов'}
@{formsOpened=$false;securityDialogs=$false;productModule=(Get-FileHash -LiteralPath "$root/src_next/epf/Арт_ПроектОбменаДанными/Ext/ObjectModule.bsl").Hash;nativeModule=(Get-FileHash -LiteralPath $module).Hash} | ConvertTo-Json | Set-Content -LiteralPath "$out/identity.json" -Encoding utf8
& "$PSScriptRoot/Invoke-Platform.ps1" -Label query-single-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
& "$PSScriptRoot/Invoke-Platform.ps1" -Label query-single-load -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
& "$PSScriptRoot/Invoke-Platform.ps1" -Label query-single-run -TimeoutSeconds $(if($Case.StartsWith('composition-large-')){180}else{60}) -PlatformArguments @('ENTERPRISE','/F',$lab)
$result=Get-Content -LiteralPath "$out/runtime.txt" -Raw
Write-Output $result
if($result -match 'END\|FAIL' -or $result -notmatch 'END\|PASS\|query-single') {throw 'Проверка не пройдена'}
