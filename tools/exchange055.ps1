param([ValidatePattern('^[a-z0-9-]+$')][string]$Case='pair01',
 [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe')
$ErrorActionPreference='Stop'; $root=Split-Path $PSScriptRoot -Parent; $env:PYTHONIOENCODING='utf-8'
& $Python "$PSScriptRoot/prepare_exchange055.py" $Case
if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки обмена 055'}
foreach($side in @('source','target')) {
 $config="$root/build/stages055-$Case-$side"; $lab="$root/experiments/lab-registrar-exchange055-$Case-$side"
 & "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-exchange055-create-$side" -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
 & "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-exchange055-load-$side" -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
}
foreach($mode in @('init','source','load','sourceauto','loadauto','recovery','loss','negative','sourcequery','loadquery','sourcevirtual','loadvirtual','sourceextra','extra','sourceextraempty','extraempty','badempty','sourcemissing','missing','sourceexcluded','excluded','sourceempty','empty')) {
 $side=if($mode.StartsWith('source')) {'source'} else {'target'}
 & "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-exchange055-$mode" -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',"$root/experiments/lab-registrar-exchange055-$Case-$side",'/C',$mode)
 $protocol=Get-Content -LiteralPath "$root/evidence/exchange055-$Case/runtime-$mode.txt" -Raw
 Write-Output $protocol
 if($protocol -match 'END\|FAIL' -or $protocol -notmatch "END\|PASS\|$mode") {throw "Обмен 055: $mode не пройден"}
}
