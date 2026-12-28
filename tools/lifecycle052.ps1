param([ValidatePattern('^[a-z0-9-]+$')][string]$Case='acceptance',
    [ValidateSet('Functional','Before','After','Cycle','FastProfile','ParallelRules')][string]$Mode='Functional',
    [ValidateSet('10','500','1500')][string]$Volume='10',
    [string]$Fixture='',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe')
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$env:PYTHONIOENCODING='utf-8'
& $Python "$PSScriptRoot/prepare_lifecycle052.py" $Case $Mode $Volume $Fixture
if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки лаборатории'}
$config="$root/build/lifecycle052-$Case"
$lab="$root/experiments/lab-lifecycle052-$Case"
foreach($name in 'before','after') {
    $module=Get-Content -LiteralPath "$config/DataProcessors/Арт_Цикл052$name/Ext/ObjectModule.bsl" -Raw
    $code=[regex]::Replace($module,'"(?:[^"]|"")*"|//[^\r\n]*','')
    if($code -match '(?i)\b(ОткрытьФорму|ПолучитьФорму|СоздатьФорму|Вопрос|Предупреждение|ПоказатьВопрос|ПоказатьПредупреждение)\s*\(') {throw 'Оконный вызов в лаборатории'}
}
& "$PSScriptRoot/Invoke-Platform.ps1" -Label lifecycle052-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
& "$PSScriptRoot/Invoke-Platform.ps1" -Label lifecycle052-load -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
& "$PSScriptRoot/Invoke-Platform.ps1" -Label lifecycle052-run -MeasureMemory -TimeoutSeconds 300 -PlatformArguments @('ENTERPRISE','/F',$lab)
$protocol=Get-Content -LiteralPath "$root/evidence/lifecycle052-$Case/runtime.txt" -Raw
Write-Output ($protocol -split "`n" | Where-Object {$_ -match '^(REPRO|A[0-9]|B[0-9]|C[0-9]|D[0-9]|SCHEMA|CYCLE|CANON|END)'})
if($protocol -match 'END\|FAIL' -or $protocol -notmatch 'END\|PASS\|lifecycle052') {throw 'Проверки 052 не пройдены'}
