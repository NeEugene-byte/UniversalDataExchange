param(
    [Parameter(Mandatory)][string]$Case,
    [ValidateSet('audit-plan','audit-size','bench-100','bench-1000','bench-10000','repeat-100','repeat-1000','repeat-10000','race-reader','race-writer')][string]$Mode,
    [ValidateSet('baseline','final')][string]$Phase,
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
if($Case -notmatch '^audit-[a-z0-9-]+$') {throw 'Допустима только собственная лаборатория аудита'}
$root=Split-Path $PSScriptRoot -Parent
$lab=[IO.Path]::GetFullPath("$root/experiments/lab-registrar-$Case")
$allowed=[IO.Path]::GetFullPath("$root/experiments/lab-registrar-audit-")
if(-not $lab.StartsWith($allowed,[StringComparison]::OrdinalIgnoreCase)) {throw 'Путь вне лаборатории аудита'}
$evidence="$root/evidence/stage6-7-registrar-$Case"
$id=[guid]::NewGuid().ToString('N')
$routes="$evidence/routes-$Phase-$Mode-$id.json"
& $Python "$PSScriptRoot/verify_pre_acceptance_routes.py" $Case $routes
if($LASTEXITCODE -ne 0) {throw 'Небезопасный маршрут'}
$product="$root/build/next/Арт_ПроектОбменаДанными.epf"
$binary=@{mode=$Mode;phase=$Phase;started=(Get-Date).ToString('o');product=(Get-FileHash -LiteralPath $product -Algorithm SHA256).Hash.ToLowerInvariant();route=$routes;formsOpened=$false}
if($Mode.StartsWith('race-')) {$binary.probe=(Get-FileHash -LiteralPath "$root/build/race-probe-$Case/probe.epf").Hash.ToLowerInvariant()}
$binary | ConvertTo-Json | Set-Content -LiteralPath "$evidence/binary-$Phase-$Mode-$id.json" -Encoding utf8
& "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-preaccept-$Phase-$Mode" -TimeoutSeconds $(if($Mode.StartsWith('race-')) {90} else {180}) -PlatformArguments @('ENTERPRISE','/F',$lab,'/C',$Mode)
$protocols=Get-ChildItem -LiteralPath $evidence -Filter "audit-$Mode-*.txt" | Where-Object LastWriteTime -ge ([datetime]$binary.started)
if(@($protocols).Count -ne 1) {throw 'Нет единственного свежего протокола'}
$text=Get-Content -LiteralPath $protocols.FullName -Raw
Write-Output $text
if($text -match 'END\|FAIL' -or $text -notmatch "END\|PASS\|$Mode") {throw 'Драйвер аудита завершился с ошибкой; протокол сохранён'}
