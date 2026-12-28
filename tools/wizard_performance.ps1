param(
    [Parameter(Mandatory)][ValidatePattern('^[a-z0-9-]+$')][string]$Case,
    [string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$Python='C:/Program Files/WindowsApps/OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt/dependencies/python/python.exe'
)
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$lab="$root/build/wizard-performance/$Case-db"
$config="$root/build/wizard-performance/$Case"
$invoke="$PSScriptRoot/Invoke-Platform.ps1"
& $Python "$PSScriptRoot/prepare_wizard_performance.py" $Case
if ($LASTEXITCODE -ne 0) { throw 'Ошибка подготовки лаборатории мастера' }
& $invoke -Platform $Platform -Label wizard-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
& $invoke -Platform $Platform -Label wizard-load -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
& $invoke -Platform $Platform -Label wizard-run -PlatformArguments @('ENTERPRISE','/F',$lab)
$profile="$root/evidence/wizard-performance-$Case/profile.jsonl"
Get-Content -LiteralPath $profile -Tail 1
if ((Get-Content -LiteralPath $profile -Tail 1) -ne 'END|PASS') { throw "Сценарий мастера завершился с ошибкой. Протокол $profile" }
