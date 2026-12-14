param([string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe')
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$before=@(Get-ChildItem "$root/evidence" -Directory -Filter 'product52-run-*' | Select-Object -ExpandProperty Name)
& "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label 'product52-runtime' -TimeoutSeconds 300 -PlatformArguments @('ENTERPRISE','/F',"$root/experiments/lab-stage4",'/Execute',"$root/build/next/Арт_ПроектОбменаДаннымиТесты.epf",'/C','product52')
$runs=@(Get-ChildItem "$root/evidence" -Directory -Filter 'product52-run-*' | Where-Object {$_.Name -notin $before})
if($runs.Count -ne 1) {throw 'Нет единственного нового протокола продуктовой EPF'}
$result=Get-Content (Join-Path $runs[0].FullName 'results.txt') -Raw
Write-Output $runs[0].FullName
Write-Output $result
if($result -match 'FAIL' -or $result -notmatch 'PRODUCT\|PASS') {throw 'Продуктовая EPF не прошла проверку'}
