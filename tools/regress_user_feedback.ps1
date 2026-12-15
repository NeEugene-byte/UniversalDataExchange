param(
    [ValidateSet('Registrar','Loading')][string]$Suite='Registrar',
    [ValidateSet('01','02')][string]$Iteration='02',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$core="audit-feedback-core-20261215-$Iteration"
$references="feedback-refs-20261215-$Iteration"
if($Suite -eq 'Registrar') {
    & "$PSScriptRoot/registrar.ps1" -Action Prepare -Case $core -LabVariant Core
    & "$PSScriptRoot/registrar.ps1" -Action Prepare -Case $references
    & $Python "$PSScriptRoot/verify_registrar_no_forms.py" "$root/evidence/user-feedback-feedback-20261215-01/registrar-routes.json" "$root/build/registrar-config-$core/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl"
    if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут регистраторов'}
    foreach($number in @((1..26) + (30..34) + 36 + 37 + 39 + 44)) {
        & "$PSScriptRoot/registrar.ps1" -Action Run -Case $core -Test $number
    }
    foreach($number in @(27,28,29,35)) {
        & "$PSScriptRoot/registrar.ps1" -Action Run -Case $references -Test $number
    }
    & $Python "$PSScriptRoot/prepare_registrar_negative_packages.py" "$root/evidence/stage6-7-registrar-$references" "$root/evidence/stage6-7-registrar-$core"
    if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки отрицательных пакетов'}
    foreach($number in @(38,41,42,43)) {
        & "$PSScriptRoot/registrar.ps1" -Action Run -Case $references -Test $number
    }
    & $Python "$PSScriptRoot/prepare_pre_acceptance_driver.py" $core
    if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки A06/A14'}
    & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-feedback-audit-model -PlatformArguments @('DESIGNER','/F',"$root/experiments/lab-registrar-$core",'/LoadConfigFromFiles',"$root/build/registrar-config-$core",'/UpdateDBCfg')
    & "$PSScriptRoot/pre_acceptance.ps1" -Case $core -Mode audit-plan -Phase final
    & "$PSScriptRoot/pre_acceptance.ps1" -Case $core -Mode audit-size -Phase final
} else {
    $case='feedback-20261215-01'
    & "$PSScriptRoot/loading.ps1" -Action Prepare -Case $case
    foreach($side in @('source','target')) {
        & $Python "$PSScriptRoot/verify_user_feedback.py" "loading-$side" $case
        if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут загрузки'}
    }
    $digest=(Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДанными.epf").Hash.ToLowerInvariant()
    @{product=$digest;formsOpened=$false;started=(Get-Date).ToString('o')} | ConvertTo-Json | Set-Content -LiteralPath "$root/evidence/loading-$case/binary.json" -Encoding utf8
    foreach($action in @('source1','target1','source2','target2','source3','target3','checks','modes')) {
        & "$PSScriptRoot/loading.ps1" -Action $action -Case $case
    }
    & $Python "$PSScriptRoot/verify_loading.py" "$root/evidence/loading-$case"
    if($LASTEXITCODE -ne 0) {throw 'Независимая проверка загрузки не пройдена'}
}
