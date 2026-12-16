param(
    [ValidateSet('Sync','Regress','Measure','BaselineMemory','CurrentMemory')][string]$Action='Regress',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$env:PYTHONIOENCODING='utf-8'
$config="$root/build/registrar-config-preparation045-01"
$lab="$root/experiments/lab-preparation045-01"
$evidence="$root/evidence/preparation045"
if($Action -eq 'Sync') {
    & $Python "$PSScriptRoot/prepare_preparation045.py"
    if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки собственного стенда'}
}
& $Python "$PSScriptRoot/verify_registrar_no_forms.py" "$evidence/routes-current.json" "$config/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl" Прогнать045
if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут без форм'}
if($Action -eq 'Sync') {
    & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-preparation045-sync -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
    exit
}
$mode=switch($Action) {Measure {'current045'} BaselineMemory {'baselineprofile045'} CurrentMemory {'profile045'} default {'regress045'}}
$stamp=(Get-Date).ToString('yyyyMMddTHHmmssfff')
$product=if($Action -eq 'BaselineMemory') {"$evidence/baseline-c066aa0.epf"} else {"$root/build/next/Арт_ПроектОбменаДанными.epf"}
@{product=(Get-FileHash -LiteralPath $product).Hash.ToLowerInvariant();driver=(Get-FileHash -LiteralPath "$config/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl").Hash.ToLowerInvariant();mode=$mode;formsOpened=$false;started=(Get-Date).ToString('o')} | ConvertTo-Json | Set-Content -LiteralPath "$evidence/binary-$mode-$stamp.json" -Encoding utf8
if(Test-Path -LiteralPath "$evidence/$mode.txt") {Copy-Item -LiteralPath "$evidence/$mode.txt" -Destination "$evidence/$mode-before-$stamp.txt"}
& "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-preparation045-$mode" -MeasureMemory -TimeoutSeconds 300 -PlatformArguments @('ENTERPRISE','/F',$lab,'/C',$mode)
$protocol=Get-Content -LiteralPath "$evidence/$mode.txt" -Raw
Copy-Item -LiteralPath "$evidence/$mode.txt" -Destination "$evidence/$mode-$stamp.txt"
if($protocol -match 'END\|FAIL' -or $protocol -notmatch "END\|PASS\|$mode") {Write-Output $protocol; throw 'Неоконная проверка не пройдена'}
Write-Output "PASS $mode; $evidence/$mode-$stamp.txt"
