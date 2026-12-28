param([ValidatePattern('^[a-z0-9-]+$')][string]$Case='ude056-nativeflags01',
 [string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
 [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe')
$ErrorActionPreference='Stop'; $root=Split-Path $PSScriptRoot -Parent; $env:PYTHONIOENCODING='utf-8'
& $Python "$PSScriptRoot/generate_next.py"
if($LASTEXITCODE -ne 0) {throw 'Ошибка генерации'}
& $Python "$PSScriptRoot/prepare_completion056.py" $Case
if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки собственной конфигурации 056'}
$lab="$root/experiments/lab-stages055-$Case"; $config="$root/build/stages055-$Case"
& "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label stage53-completion056-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
& "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label stage53-completion056-load -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
& "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label stage53-completion056-run -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',$lab)
$protocol=Get-Content -LiteralPath "$root/evidence/stages055-$Case/runtime.txt" -Raw
Write-Output $protocol
if($protocol -match 'END\|FAIL' -or $protocol -notmatch 'END\|PASS\|stages055') {throw 'Проверки 056 не пройдены'}
