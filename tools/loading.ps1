param(
    [ValidateSet('Prepare','Build','source1','target1','source2','target2','source3','target3','checks','modes')][string]$Action,
    [string]$Case='20261215-01',
    [ValidateRange(1,3)][int]$Attempt=1,
    [string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
if($Case -notmatch '^[a-zA-Z0-9-]+$') {throw 'Неверный ID лаборатории'}
$root=Split-Path $PSScriptRoot -Parent
$evidence="$root/evidence/loading-$Case"
if($Action -eq 'Prepare') {
    New-Item -ItemType Directory -Path $evidence -ErrorAction Stop | Out-Null
    foreach($side in @('source','target')) {
        $config="$root/build/loading-config-$Case-$side"
        & $Python "$PSScriptRoot/generate_loading_lab.py" $config "$evidence/$side" $evidence
        if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки лаборатории'}
        & "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label "stage53-loading-create-$side" -PlatformArguments @('CREATEINFOBASE',"File=$root/experiments/lab-loading-$Case-$side;")
        & "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label "stage53-loading-model-$side" -PlatformArguments @('DESIGNER','/F',"$root/experiments/lab-loading-$Case-$side",'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
    }
} elseif($Action -eq 'Build') {
    & "$PSScriptRoot/stage53.ps1" -Action Build -Case '002-20261215-04' -Platform $Platform -Python $Python
} else {
    $side=if($Action.StartsWith('source')) {'source'} else {'target'}
    $mode=if($Attempt -gt 1) {"${Action}retry$Attempt"} else {$Action}
    $result="$evidence/runtime-$mode.txt"
    if(Test-Path -LiteralPath $result) {throw 'Прежний протокол не перезаписываем; используйте новый Case для полного прогона'}
    & "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label "stage53-loading-$mode" -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',"$root/experiments/lab-loading-$Case-$side",'/C',$mode)
    if(-not (Test-Path -LiteralPath $result)) {throw 'Нет фактического протокола'}
    $text=Get-Content -LiteralPath $result -Raw
    Write-Output $text
    if($text -match 'FAIL' -or $text -notmatch "END\|PASS\|$mode") {throw 'Программная загрузка не прошла'}
    if($Action -eq 'source1') {
        & $Python "$PSScriptRoot/prepare_loading_negative_packages.py" $evidence
        if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки отрицательных пакетов'}
    }
}
