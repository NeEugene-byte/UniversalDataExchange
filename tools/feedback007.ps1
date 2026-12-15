param(
    [ValidateSet('Sync','Current','Baseline','Code','Natural','Bench')][string]$Action='Current',
    [string]$Case='feedback007-20261215-01',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
if($Case -notmatch '^feedback007-[a-z0-9-]+$') {throw 'Допустима только собственная лаборатория коррекции 007–026'}
$root=Split-Path $PSScriptRoot -Parent
$config="$root/build/registrar-config-$Case"
$lab="$root/experiments/lab-registrar-$Case"
$evidence="$root/evidence/stage6-7-registrar-$Case"
if($Action -eq 'Sync') {
    & $Python "$PSScriptRoot/prepare_feedback007.py" $Case
    if($LASTEXITCODE -ne 0) {throw 'Не подготовлен драйвер'}
    & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-feedback007-driver -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
    exit
}
& $Python "$PSScriptRoot/verify_registrar_no_forms.py" "$evidence/routes-current.json" "$config/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl"
if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут'}
$mode=switch($Action) { Baseline {'baseline007'} Code {'code007'} Natural {'natural007'} Bench {'bench007'} default {'correction007'} }
$product=if($Action -eq 'Baseline') {"$root/releases/user-feedback-001-006-20261215-02/UDE-Next.epf"} else {"$root/build/next/Арт_ПроектОбменаДанными.epf"}
$started=Get-Date
$stamp=$started.ToString('yyyyMMddTHHmmssfff')
@{mode=$mode;product=(Get-FileHash -LiteralPath $product).Hash.ToLowerInvariant();driver=(Get-FileHash -LiteralPath "$config/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl").Hash.ToLowerInvariant();formsOpened=$false;started=$started.ToString('o')} | ConvertTo-Json | Set-Content -LiteralPath "$evidence/binary-$mode-$stamp.json" -Encoding utf8
& "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-feedback007-$mode" -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',$lab,'/C',$mode)
$protocol="$evidence/$mode.txt"
if(-not (Test-Path -LiteralPath $protocol) -or (Get-Item -LiteralPath $protocol).LastWriteTime -lt $started) {throw 'Нет свежего протокола'}
Copy-Item -LiteralPath $protocol -Destination "$evidence/$mode-$stamp.txt"
$result=Get-Content -LiteralPath $protocol -Raw
Write-Output $result
if($result -match 'END\|FAIL' -or $result -notmatch "END\|PASS\|$mode") {throw 'Проверка коррекции не пройдена'}
