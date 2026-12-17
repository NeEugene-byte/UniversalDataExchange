$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$out="$root/evidence/ude055-baseline-resume01"
New-Item -ItemType Directory -Path $out -ErrorAction Stop | Out-Null
$rows=@()
foreach($item in @(
 @{name='uuid-timer';config='uuid-timer053-improvement054-ude055-baseline01';lab='uuid-timer053-improvement054-ude055-baseline01';protocol='uuid-timer053-improvement054-ude055-baseline01'},
 @{name='query-single';config='query-single-improvement054-ude055-baseline01';lab='query-single-improvement054-ude055-baseline01';protocol='query-single-improvement054-ude055-baseline01'},
 @{name='lifecycle052';config='lifecycle052-improvement054-ude055-baseline01';lab='lifecycle052-improvement054-ude055-baseline01';protocol='lifecycle052-improvement054-ude055-baseline01'},
 @{name='compile';config='stage53-compile-config-improvement054-ude055-baseline01';lab='stage53-compile-improvement054-ude055-baseline01';protocol=''}
)) {
 $row=@{name=$item.name;status='FAIL'}
 try {
  & "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-ude055-baseline-$($item.name)-load" -PlatformArguments @('DESIGNER','/F',"$root/experiments/lab-$($item.lab)",'/LoadConfigFromFiles',"$root/build/$($item.config)",'/UpdateDBCfg') *> "$out/$($item.name)-load.log"
  if($item.name -eq 'compile') {
   & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-ude055-baseline-compile -PlatformArguments @('DESIGNER','/F',"$root/experiments/lab-$($item.lab)",'/CheckConfig','-ThinClient','-Server','-HandlersExistence') *> "$out/compile.log"
  } else {
   & "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-ude055-baseline-$($item.name)-run" -TimeoutSeconds 300 -PlatformArguments @('ENTERPRISE','/F',"$root/experiments/lab-$($item.lab)") *> "$out/$($item.name)-run.log"
   $protocol=Get-Content -LiteralPath "$root/evidence/$($item.protocol)/runtime.txt" -Raw
   if($protocol -match 'END\|FAIL' -or $protocol -notmatch 'END\|PASS') {throw 'Нет PASS в runtime.txt'}
  }
  $row.status='PASS'
 } catch {$row.error=$_.Exception.Message}
 $rows+=@($row); $rows | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath "$out/summary.json" -Encoding utf8
 Write-Output "$($item.name): $($row.status)"
}
& "$PSScriptRoot/regress_feedback040.ps1" -Run ude055-baseline02 *> "$out/historical.log"
