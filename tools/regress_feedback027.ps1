param(
    [ValidateSet('Registrar','Loading')][string]$Suite='Loading',
    [string]$Case='feedback027-final',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
if($Case -notmatch '^feedback027-[a-z0-9-]+$') {throw 'Допустим только собственный стенд 027'}
$root=Split-Path $PSScriptRoot -Parent
$env:PYTHONIOENCODING='utf-8'
if($Suite -eq 'Loading') {
    & "$PSScriptRoot/loading.ps1" -Action Prepare -Case $Case
    foreach($side in @('source','target')) {
        & $Python "$PSScriptRoot/verify_registrar_no_forms.py" "$root/evidence/loading-$Case/routes-$side.json" "$root/build/loading-config-$Case-$side/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl" Прогнать
        if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут загрузки'}
    }
    @{product=(Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДанными.epf").Hash.ToLowerInvariant();tests=(Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДаннымиТесты.epf").Hash.ToLowerInvariant();formsOpened=$false;started=(Get-Date).ToString('o')} | ConvertTo-Json | Set-Content -LiteralPath "$root/evidence/loading-$Case/binary.json" -Encoding utf8
    foreach($action in @('source1','target1','source2','target2','source3','target3','checks','modes')) { & "$PSScriptRoot/loading.ps1" -Action $action -Case $Case }
    & $Python "$PSScriptRoot/verify_loading.py" "$root/evidence/loading-$Case"
    if($LASTEXITCODE -ne 0) {throw 'Независимая проверка загрузки не пройдена'}
} else {
    $core="$Case-core"; $references="$Case-refs"
    & "$PSScriptRoot/registrar.ps1" -Action Prepare -Case $core -LabVariant Core
    & "$PSScriptRoot/registrar.ps1" -Action Prepare -Case $references
    foreach($labCase in @($core,$references)) {
        & $Python "$PSScriptRoot/verify_registrar_no_forms.py" "$root/evidence/stage6-7-registrar-$labCase/routes.json" "$root/build/registrar-config-$labCase/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl" ПрогнатьПродукт67
        if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут регистраторов'}
    }
    # Explicit reviewed non-window list. Native crash reproduction Test=40 is absent.
    foreach($number in @((1..26) + (30..34) + 36 + 37 + 39 + 44)) { & "$PSScriptRoot/registrar.ps1" -Action Run -Case $core -Test $number }
    foreach($number in @(27,28,29,35)) { & "$PSScriptRoot/registrar.ps1" -Action Run -Case $references -Test $number }
    & $Python "$PSScriptRoot/prepare_registrar_negative_packages.py" "$root/evidence/stage6-7-registrar-$references" "$root/evidence/stage6-7-registrar-$core"
    if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки отрицательных пакетов'}
    foreach($number in @(38,41,42,43)) { & "$PSScriptRoot/registrar.ps1" -Action Run -Case $references -Test $number }
}
