param(
    [ValidateSet('baseline','corrective','stage53','destinations','regression','product')][string]$Mode='corrective',
    [string]$Case='feedback-20261215-01',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
if($Case -notmatch '^feedback-[a-z0-9-]+$') {throw 'Допустима только собственная лаборатория коррекции'}
$root=Split-Path $PSScriptRoot -Parent
$lab="$root/experiments/lab-stage53-$Case"
$evidence="$root/evidence/user-feedback-$Case"
$driver="$root/build/stage53-config-$Case/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl"
& $Python "$PSScriptRoot/verify_user_feedback.py" routes $Case
if($LASTEXITCODE -ne 0) {throw 'Оконный маршрут или ошибка проверки'}
$started=Get-Date
$product=if($Mode -eq 'baseline') {"$root/releases/pre-acceptance-20261215-01/UDE-Next.epf"} else {"$root/build/next/Арт_ПроектОбменаДанными.epf"}
$fingerprint=@{mode=$Mode;started=$started.ToString('o');product=(Get-FileHash -LiteralPath $product).Hash.ToLowerInvariant();driver=(Get-FileHash -LiteralPath $driver).Hash.ToLowerInvariant();formsOpened=$false}
$fingerprint | ConvertTo-Json | Set-Content -LiteralPath "$evidence/binary-$Mode-$($started.ToString('yyyyMMddTHHmmssfff')).json" -Encoding utf8
& "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-feedback-$Mode" -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',$lab,'/C',$Mode)
$protocol="$evidence/runtime.txt"
if(-not (Test-Path -LiteralPath $protocol) -or (Get-Item -LiteralPath $protocol).LastWriteTime -lt $started) {throw 'Нет свежего протокола'}
Copy-Item -LiteralPath $protocol -Destination "$evidence/$Mode-$($started.ToString('yyyyMMddTHHmmssfff')).txt"
$result=Get-Content -LiteralPath $protocol -Raw
Write-Output $result
if($result -match 'END\|FAIL' -or $result -notmatch "END\|PASS\|$Mode") {throw 'Проверка не завершена успешно'}
if($Mode -eq 'regression') {
    $match=[regex]::Match($result,'REGRESSION_EVIDENCE\|([^\r\n]+)')
    if(-not $match.Success) {throw 'Нет протокола регрессии'}
    $result=Get-Content -LiteralPath (Join-Path $match.Groups[1].Value 'results.txt') -Raw
    Write-Output $result
    if($result -match 'FAIL' -or $result -notmatch 'END\|PASS\|feedback') {throw 'Регрессия не пройдена'}
}
