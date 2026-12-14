param([string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe', [ValidateSet('feedback','schema-stress')][string]$Mode='feedback')
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$pattern=if($Mode -eq 'feedback') {'feedback-run-*'} else {'next-schema-stress-*'}
$before=@(Get-ChildItem -LiteralPath "$root/evidence" -Directory -Filter $pattern | Select-Object -ExpandProperty Name)
& "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label 'next-feedback-runtime' -TimeoutSeconds 300 -PlatformArguments @('ENTERPRISE','/F',"$root/experiments/lab-stage4",'/Execute',"$root/build/next/Арт_ПроектОбменаДаннымиТесты.epf",'/C',$Mode)
$runs=@(Get-ChildItem -LiteralPath "$root/evidence" -Directory -Filter $pattern | Where-Object {$_.Name -notin $before})
if($runs.Count -ne 1) {throw 'Нет единственного протокола актуальной проверки'}
$result=Get-Content -LiteralPath (Join-Path $runs[0].FullName 'results.txt') -Raw
Write-Output $runs[0].FullName
Write-Output $result
if($Mode -eq 'schema-stress') {
    if($result -match 'FAIL' -or $result -notmatch 'SCHEMA-STRESS\|PASS\|') {throw 'Проверка большой схемы не пройдена'}
    return
}
if($result -match 'FAIL' -or $result -notmatch 'END\|PASS\|feedback') {throw 'Проверка Next не пройдена; см. протокол'}
$forms=Get-Content -LiteralPath (Join-Path $runs[0].FullName 'forms.txt') -Raw
Write-Output $forms
if($forms -match 'FAIL' -or @($forms -split "`n" | Where-Object {$_ -match 'PASS\|created-at-client-and-server'}).Count -ne 14) {throw 'Проверка форм Next не пройдена'}
@{passed=$true;epfSha256=(Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДаннымиТесты.epf").Hash} | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $runs[0].FullName 'complete.json') -Encoding utf8
