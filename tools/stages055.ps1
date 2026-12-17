param([ValidatePattern('^[a-z0-9-]+$')][string]$Case='native01',
 [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe')
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$env:PYTHONIOENCODING='utf-8'
& $Python "$PSScriptRoot/generate_next.py"
if($LASTEXITCODE -ne 0) {throw 'Ошибка генерации'}
& $Python "$PSScriptRoot/prepare_stages055.py" $Case
if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки лаборатории 055'}
$config="$root/build/stages055-$Case"; $lab="$root/experiments/lab-stages055-$Case"
& "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-stages055-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
& "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-stages055-load -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
& "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-stages055-run -TimeoutSeconds 120 -PlatformArguments @('ENTERPRISE','/F',$lab)
$protocol=Get-Content -LiteralPath "$root/evidence/stages055-$Case/runtime.txt" -Raw
Write-Output $protocol
if($protocol -match 'END\|FAIL' -or $protocol -notmatch 'END\|PASS\|stages055') {throw 'Проверки 055 не пройдены'}
