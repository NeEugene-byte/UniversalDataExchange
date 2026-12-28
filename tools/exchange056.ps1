param([ValidatePattern('^[a-z0-9-]+$')][string]$Case='ude056-pairflags-predef01',
 [switch]$Resume, [string]$From='',
 [string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
 [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe')
$ErrorActionPreference='Stop'; $root=Split-Path $PSScriptRoot -Parent; $env:PYTHONIOENCODING='utf-8'
if($Resume) {& $Python "$PSScriptRoot/prepare_exchange056.py" $Case '--driver'} else {& $Python "$PSScriptRoot/prepare_exchange056.py" $Case}
if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки собственного обмена 056'}
foreach($side in @('source','target')) {
 $config="$root/build/stages055-$Case-$side"; $lab="$root/experiments/lab-registrar-exchange056-$Case-$side"
 if(-not $Resume) {& "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label stage53-exchange056-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")}
 & "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label stage53-exchange056-model -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
}
$modes=@('init','source','load')
foreach($scenario in @('flagsloss','flagsshared','flagsadd','refloss','refshared','dynamic','typenumber','typeboolean','typedate','typeref','typeenum','typeemptyref')) {$modes+=@("prep-$scenario","source-$scenario","target-$scenario")}
$modes+=@('target-stop','target-negative','target-conflict')
$modes+=@('source-predefined','target-predefined','prep-refpair','source-refpair','target-refpair')
$modes+=@('prep-dynamicref','source-dynamicref','target-dynamicref')
$modes+=@('prep-inactive','source-inactive','target-inactive')
if(-not [string]::IsNullOrEmpty($From) -and $modes -notcontains $From) {throw "Неизвестный начальный режим: $From"}
foreach($mode in $modes) {
 if(-not [string]::IsNullOrEmpty($From)) {if($mode -ne $From) {continue}; $From=''}
 $side=if($mode.StartsWith('source')) {'source'} else {'target'}
 $runtime="$root/evidence/exchange056-$Case/runtime-$mode.txt"
 if(Test-Path -LiteralPath $runtime) {Copy-Item -LiteralPath $runtime -Destination "$root/evidence/exchange056-$Case/runtime-$mode-history-$([guid]::NewGuid().ToString('N')).txt"}
 if($mode -eq 'target-negative') {& $Python "$PSScriptRoot/negative_exchange056.py" $Case; if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки отрицательных пакетов'}}
 & "$PSScriptRoot/Invoke-Platform.ps1" -Platform $Platform -Label "stage53-exchange056-$mode" -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',"$root/experiments/lab-registrar-exchange056-$Case-$side",'/C',$mode)
 $protocol=Get-Content -LiteralPath "$root/evidence/exchange056-$Case/runtime-$mode.txt" -Raw; Write-Output $protocol
 if($protocol -match 'END\|FAIL' -or $protocol -notmatch "END\|PASS\|$mode") {throw "Обмен 056: $mode не пройден"}
}
