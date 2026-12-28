param(
    [Parameter(Mandatory)][ValidatePattern('^[a-z0-9-]+$')][string]$Case,
    [string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$Python='C:/Program Files/WindowsApps/OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt/dependencies/python/python.exe'
)
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$lab="$root/build/bsp-monitoring/$Case-db"
$config="$root/build/bsp-monitoring/$Case"
$invoke="$PSScriptRoot/Invoke-Platform.ps1"
& $Python "$PSScriptRoot/prepare_bsp_monitoring.py" $Case
if ($LASTEXITCODE -ne 0) { throw 'Ошибка подготовки лаборатории мониторинга' }
& $invoke -Platform $Platform -Label bsp-monitoring-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
& $invoke -Platform $Platform -Label bsp-monitoring-load -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
& $invoke -Platform $Platform -Label bsp-monitoring-run -PlatformArguments @('ENTERPRISE','/F',$lab)
$protocol="$root/evidence/bsp-monitoring-$Case/runtime.txt"
Get-Content -LiteralPath $protocol
if ((Get-Content -LiteralPath $protocol -Tail 1) -ne 'END|PASS') { throw "Сценарий мониторинга завершился с ошибкой. Протокол $protocol" }
