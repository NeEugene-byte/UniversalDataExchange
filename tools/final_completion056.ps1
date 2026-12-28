param([ValidatePattern('^[a-z0-9-]+$')][string]$Run='final01')
$ErrorActionPreference='Stop'; $root=Split-Path $PSScriptRoot -Parent
$out="$root/evidence/completion056-final-$Run"; New-Item -ItemType Directory -Path $out -ErrorAction Stop | Out-Null
$binary=(Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДанными.epf").Hash.ToLowerInvariant()
$record=[ordered]@{productSha256=$binary;started=(Get-Date).ToString('o');formsOpened=$false;checks=@()}
$checks=@(
 @{name='core055';scope='generated core';run={& "$PSScriptRoot/stages055.ps1" -Case "ude056-oldnativeflags-$Run"}},
 @{name='core056';scope='generated core';run={& "$PSScriptRoot/completion056.ps1" -Case "ude056-newnativeflags-predef-$Run"}},
 @{name='rn-guard';scope='generated core;reject before dangerous native operation';run={& "$PSScriptRoot/stages055.ps1" -Case "ude056-compound-guard-refresource-$Run"}},
 @{name='pair055';scope='actual EPF';run={& "$PSScriptRoot/exchange055.ps1" -Case "ude056-finalflags-$Run"}},
 @{name='regression';scope='actual EPF + seven groups';run={& "$PSScriptRoot/regress_improvement054.ps1" -Run "ude056-$Run"}}
)
foreach($check in $checks) {
 $item=[ordered]@{name=$check.name;scope=$check.scope;started=(Get-Date).ToString('o');status='FAIL'}
 try {
  if((Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДанными.epf").Hash.ToLowerInvariant() -ne $binary) {throw 'EPF изменилась во время контрольного прогона'}
  & $check.run *> "$out/$($check.name).log"; $item.status='PASS'
 } catch {$item.error=$_.Exception.Message; $_ | Out-String | Add-Content -LiteralPath "$out/$($check.name).log"}
 $item.finished=(Get-Date).ToString('o'); $record.checks+=@($item)
 $record | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath "$out/summary.json" -Encoding utf8
 Write-Output "$($check.name): $($item.status)"
}
$record.finished=(Get-Date).ToString('o'); $record | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath "$out/summary.json" -Encoding utf8
if(@($record.checks | Where-Object status -eq 'FAIL').Count -gt 0) {throw 'Есть FAIL; независимые проверки выполнены, см. summary.json'}
