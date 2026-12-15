param([string]$Run='final', [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe')
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$env:PYTHONIOENCODING='utf-8'
if($Run -notmatch '^[a-z0-9-]+$') {throw 'Неверный ID прогона'}
$evidence=if($Run -eq 'final') {"$root/evidence/feedback040/regressions"} else {"$root/evidence/feedback040/regressions-$Run"}
New-Item -ItemType Directory -Path $evidence -ErrorAction Stop | Out-Null
@{product=(Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДанными.epf").Hash.ToLowerInvariant();tests=(Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДаннымиТесты.epf").Hash.ToLowerInvariant();started=(Get-Date).ToString('o');formsOpened=$false} | ConvertTo-Json | Set-Content -LiteralPath "$evidence/binary.json" -Encoding utf8
& "$PSScriptRoot/feedback027.ps1" -Action Test *> "$evidence/027.log"
& "$PSScriptRoot/feedback027.ps1" -Action Current *> "$evidence/007.log"
$case="feedback040-$Run"
& "$PSScriptRoot/stage53.ps1" -Action Prepare -Case $case *> "$evidence/stage53-prepare.log"
& $Python "$PSScriptRoot/verify_registrar_no_forms.py" "$evidence/stage53-routes.json" "$root/build/stage53-config-$case/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl" Прогнать
if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут 5.3'}
foreach($action in @('Test','Destinations','Regression','Roundtrip')) {
    & "$PSScriptRoot/stage53.ps1" -Action $action -Case $case *> "$evidence/stage53-$action.log"
}
& "$PSScriptRoot/regress_feedback027.ps1" -Suite Loading -Case "feedback027-040-$Run" *> "$evidence/loading.log"
& "$PSScriptRoot/regress_feedback027.ps1" -Suite Registrar -Case "feedback027-040-$Run" *> "$evidence/registrar.log"
@{status='PASS';finished=(Get-Date).ToString('o');formsOpened=$false;excluded=@('Test=40','A05','managed forms')} | ConvertTo-Json | Set-Content -LiteralPath "$evidence/result.json" -Encoding utf8
Write-Output 'Разрешённые неоконные регрессии завершены; протоколы evidence/feedback040/regressions'
