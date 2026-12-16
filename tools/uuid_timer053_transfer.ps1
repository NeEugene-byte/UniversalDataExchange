param([ValidatePattern('^[a-z0-9-]+$')][string]$Case='pair01',
 [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe')
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$env:PYTHONIOENCODING='utf-8'
& $Python "$PSScriptRoot/prepare_uuid_timer053_transfer.py" $Case
if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки парной лаборатории 053'}
foreach($side in 'source','target') {
 $config="$root/build/uuid-timer053-transfer-$Case-$side"
 $lab="$root/experiments/lab-uuid-timer053-transfer-$Case-$side"
 & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-transfer053-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
 & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-transfer053-load -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
 & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-transfer053-run -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',$lab)
 $protocol=Get-Content -LiteralPath "$root/evidence/uuid-timer053-transfer-$Case/runtime-$side.txt" -Raw
 Write-Output $protocol
 if($protocol -match 'END\|FAIL' -or $protocol -notmatch "END\|PASS\|transfer053-$side") {throw 'Перенос 053 не пройден'}
}
