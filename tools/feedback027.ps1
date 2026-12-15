param(
    [ValidateSet('Test','Current')][string]$Action='Test',
    [string]$Case='feedback007-027-01',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
if($Case -notmatch '^feedback007-027-[a-z0-9-]+$') {throw 'Допустима только собственная лаборатория 027'}
$root=Split-Path $PSScriptRoot -Parent
$evidence="$root/evidence/stage6-7-registrar-$Case"
$driver="$root/build/registrar-config-$Case/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl"
& $Python "$PSScriptRoot/verify_registrar_no_forms.py" "$evidence/routes027.json" $driver
if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут'}
if($Action -eq 'Current') { & "$PSScriptRoot/feedback007.ps1" -Action Current -Case $Case; exit }
$started=Get-Date
$stamp=$started.ToString('yyyyMMddTHHmmssfff')
$product="$root/build/next/Арт_ПроектОбменаДанными.epf"
@{product=(Get-FileHash -LiteralPath $product).Hash.ToLowerInvariant();driver=(Get-FileHash -LiteralPath $driver).Hash.ToLowerInvariant();started=$started.ToString('o');formsOpened=$false} | ConvertTo-Json | Set-Content -LiteralPath "$evidence/binary-correction027-$stamp.json" -Encoding utf8
& "$PSScriptRoot/Invoke-Platform.ps1" -Label correction027 -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',"$root/experiments/lab-registrar-$Case",'/C','correction027')
$protocol="$evidence/correction027.txt"
if(-not (Test-Path -LiteralPath $protocol) -or (Get-Item -LiteralPath $protocol).LastWriteTime -lt $started) {throw 'Нет свежего протокола'}
Copy-Item -LiteralPath $protocol -Destination "$evidence/correction027-$stamp.txt"
$result=Get-Content -LiteralPath $protocol -Raw
Write-Output $result
if($result -match 'END\|FAIL' -or $result -notmatch 'END\|PASS\|correction027') {throw 'Коррекция 027 не пройдена'}
