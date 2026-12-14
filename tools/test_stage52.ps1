param(
    [string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$caseId=[guid]::NewGuid().ToString('N')
$config=Join-Path $root "build/stage52-config-$caseId"
$lab=Join-Path $root "experiments/lab-stage52-$caseId"
$invoke=Join-Path $PSScriptRoot 'Invoke-Platform.ps1'
& $Python "$PSScriptRoot/generate_stage52_lab.py" $config
if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки новой синтетической конфигурации'}
& $invoke -Platform $Platform -Label 'stage52-create-lab' -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
& $invoke -Platform $Platform -Label 'stage52-load-model' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
$before=@(Get-ChildItem "$root/evidence" -Directory -Filter 'stage52-run-*' | Select-Object -ExpandProperty Name)
& $invoke -Platform $Platform -Label 'stage52-runtime' -TimeoutSeconds 300 -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$root/build/next/Арт_ПроектОбменаДаннымиТесты.epf",'/C','stage52')
$runs=@(Get-ChildItem "$root/evidence" -Directory -Filter 'stage52-run-*' | Where-Object {$_.Name -notin $before})
if($runs.Count -ne 1) {throw 'Нет единственного нового протокола этапа 5.2'}
@{lab=$lab;configuration=$config;epfSha256=(Get-FileHash "$root/build/next/Арт_ПроектОбменаДаннымиТесты.epf").Hash} | ConvertTo-Json | Set-Content (Join-Path $runs[0].FullName 'environment.json') -Encoding utf8
$result=Get-Content (Join-Path $runs[0].FullName 'results.txt') -Raw
Write-Output $runs[0].FullName
Write-Output $result
if($result -match 'FAIL' -or $result -notmatch 'END\|PASS\|stage52') {throw 'Этап 5.2: лабораторные проверки не пройдены'}
