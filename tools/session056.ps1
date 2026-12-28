param([ValidatePattern('^[a-z0-9-]+$')][string]$Case='available01',
 [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe')
$ErrorActionPreference='Stop'; $root=Split-Path $PSScriptRoot -Parent; $env:PYTHONIOENCODING='utf-8'
& $Python "$PSScriptRoot/prepare_session056.py" $Case
if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки собственного стенда доступности'}
$lab="$root/experiments/lab-session056-$Case"; $config="$root/build/session056-$Case"; $out="$root/evidence/session056-$Case"
& "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-session056-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
& "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-session056-model -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
$record=[ordered]@{regular='NOT RUN';educationalSecondSession='NOT RUN';customerBasesTouched=$false;formsOpened=$false}
try {& "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-session056-regular -Platform 'C:\Program Files\1cv8\8.3.27.1989\bin\1cv8.exe' -TimeoutSeconds 30 -PlatformArguments @('ENTERPRISE','/F',$lab,'/C','probe056'); $record.regular='PASS'}
catch {$record.regular='BLOCKED'; $record.regularError=$_.Exception.Message}
$edu='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe'
$process=Start-Process -FilePath $edu -ArgumentList @('ENTERPRISE','/F',('"'+$lab+'"'),'/C','hold056','/DisableStartupDialogs','/Out',('"'+$out+'/hold-platform.log"')) -WindowStyle Hidden -PassThru
$timer=[Diagnostics.Stopwatch]::StartNew()
while(-not (Test-Path -LiteralPath "$out/hold-ready.txt") -and $timer.Elapsed.TotalSeconds -lt 12) {Start-Sleep -Milliseconds 100}
if(-not (Test-Path -LiteralPath "$out/hold-ready.txt")) {throw 'Первый собственный сеанс не сообщил готовность'}
try {& "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-session056-second -TimeoutSeconds 10 -PlatformArguments @('ENTERPRISE','/F',$lab,'/C','second056'); $record.educationalSecondSession='PASS'}
catch {$record.educationalSecondSession='BLOCKED'; $record.secondError=$_.Exception.Message}
if(-not $process.WaitForExit(20000)) {throw 'Собственный удерживающий сеанс не завершился в ожидаемый срок'}
$record | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath "$out/summary.json" -Encoding utf8
Get-Content -LiteralPath "$out/summary.json"
