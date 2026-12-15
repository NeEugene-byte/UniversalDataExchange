param(
    [string]$Case='20261215-01',
    [string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
if($Case -notmatch '^[a-zA-Z0-9-]+$') {throw 'Неверный ID лаборатории'}
$root=Split-Path $PSScriptRoot -Parent
$config="$root/build/stage53-compile-config-$Case"
$lab="$root/experiments/lab-stage53-compile-$Case"
& $Python "$PSScriptRoot/generate_stage53_compile.py" $config
if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки конфигурации компиляции'}
& "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label 'stage53-compile-create' -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
& "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label 'stage53-compile-load' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
& "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label 'stage53-compile-modules' -PlatformArguments @('DESIGNER','/F',$lab,'/CheckConfig','-ThinClient','-Server','-HandlersExistence')
