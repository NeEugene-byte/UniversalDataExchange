param(
    [ValidateSet('Prepare','Sync','Baseline','Current','Probe')][string]$Action='Current',
    [ValidateSet('small','large','matrix')][string]$Size='small',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$case="feedback040-$Size-01"
$config="$root/build/registrar-config-$case"
$lab="$root/experiments/lab-registrar-$case"
$evidence="$root/evidence/stage6-7-registrar-$case"
if($Action -in @('Prepare','Sync')) {
    & $Python "$PSScriptRoot/prepare_feedback040.py" $case $Size
    if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки стенда'}
    & $Python "$PSScriptRoot/verify_registrar_no_forms.py" "$evidence/routes040.json" "$config/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl" Прогнать040
    if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут'}
    if($Action -eq 'Prepare') { & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-feedback040-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;") }
    & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-feedback040-load -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
    exit
}
& $Python "$PSScriptRoot/verify_registrar_no_forms.py" "$evidence/routes040.json" "$config/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl" Прогнать040
if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут'}
$mode=switch($Action) { Baseline {'baseline040'} Probe {'probe043'} default {'current040'} }
$product=if($Action -eq 'Baseline') {"$root/releases/user-feedback-027-039-20261215-01/UDE-Next.epf"} else {"$root/build/next/Арт_ПроектОбменаДанными.epf"}
$started=Get-Date; $stamp=$started.ToString('yyyyMMddTHHmmssfff')
@{product=(Get-FileHash -LiteralPath $product).Hash.ToLowerInvariant();driver=(Get-FileHash -LiteralPath "$config/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl").Hash.ToLowerInvariant();formsOpened=$false;started=$started.ToString('o')} | ConvertTo-Json | Set-Content -LiteralPath "$evidence/binary-$mode-$stamp.json" -Encoding utf8
& "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-feedback040-$mode" -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',$lab,'/C',$mode)
$protocol="$evidence/$mode.txt"
if(-not (Test-Path -LiteralPath $protocol) -or (Get-Item -LiteralPath $protocol).LastWriteTime -lt $started) {throw 'Нет свежего протокола'}
Copy-Item -LiteralPath $protocol -Destination "$evidence/$mode-$stamp.txt"
$result=Get-Content -LiteralPath $protocol -Raw
Write-Output $result
if($result -match 'END\|FAIL' -or $result -notmatch "END\|PASS\|$mode") {throw 'Неоконная проверка не пройдена'}
