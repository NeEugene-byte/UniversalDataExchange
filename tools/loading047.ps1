param(
    [ValidateSet('Sync','Run')][string]$Action='Run',
    [ValidateSet('projection047','prepare047','stop047','product1','product2','product15','product16','product17','product18','product19','product21','product22','product44')][string]$Mode='projection047',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$config="$root/build/registrar-config-loading047-02"
$lab="$root/experiments/lab-registrar-loading047-02"
$evidence="$root/evidence/loading047"
if($Action -eq 'Sync') {
    & $Python "$PSScriptRoot/prepare_loading047.py"
    if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки собственного стенда'}
}
& $Python "$PSScriptRoot/verify_registrar_no_forms.py" "$evidence/routes-final.json" "$config/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl" Прогнать047
if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут без форм'}
if($Action -eq 'Sync') {
    if(-not (Test-Path -LiteralPath "$lab/1Cv8.1CD")) {
        & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-loading047-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
    }
    & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-loading047-sync -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
    exit
}
$previous=@(Get-ChildItem -LiteralPath $evidence -Filter "runtime-$Mode-*.txt" | ForEach-Object {$_.FullName})
$record=[ordered]@{mode=$Mode;productSha256=(Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДанными.epf").Hash.ToLowerInvariant();driverSha256=(Get-FileHash -LiteralPath "$config/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl").Hash.ToLowerInvariant();formsOpened=$false;started=(Get-Date).ToString('o')}
& "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-loading047-verified-$Mode" -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',$lab,'/C',$Mode)
$protocol=@(Get-ChildItem -LiteralPath $evidence -Filter "runtime-$Mode-*.txt" | Where-Object {$_.FullName -notin $previous})
if($protocol.Count -ne 1) {throw 'Нет единственного нового протокола'}
$text=Get-Content -LiteralPath $protocol[0].FullName -Raw
$record.protocol=$protocol[0].FullName
$record.passed=$text.Contains("END|PASS|$Mode") -and -not $text.Contains('END|FAIL')
$record.finished=(Get-Date).ToString('o')
$record | ConvertTo-Json | Set-Content -LiteralPath "$evidence/verified-$Mode-$([guid]::NewGuid().ToString('N')).json" -Encoding utf8
Write-Output $text
if(-not $record.passed) {throw 'Неоконная проверка не пройдена'}
