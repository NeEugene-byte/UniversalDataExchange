param([ValidatePattern('^[a-z0-9-]+$')][string]$Case='native01',
 [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe')
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$env:PYTHONIOENCODING='utf-8'
& $Python "$PSScriptRoot/prepare_uuid_timer053.py" $Case
if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки лаборатории 053'}
$config="$root/build/uuid-timer053-$Case"
$lab="$root/experiments/lab-uuid-timer053-$Case"
& "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-uuid053-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
& "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-uuid053-load -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
& "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-uuid053-run -TimeoutSeconds 120 -PlatformArguments @('ENTERPRISE','/F',$lab)
$protocol=Get-Content -LiteralPath "$root/evidence/uuid-timer053-$Case/runtime.txt" -Raw
Write-Output $protocol
if($protocol -match 'END\|FAIL' -or $protocol -notmatch 'END\|PASS\|uuid-timer053') {throw 'Проверки 053 не пройдены'}
