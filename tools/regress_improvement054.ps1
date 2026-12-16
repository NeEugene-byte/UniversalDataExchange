param([ValidatePattern('^[a-z0-9-]+$')][string]$Run='final01')
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$out="$root/evidence/improvement054-regress-$Run"
New-Item -ItemType Directory -Path $out -ErrorAction Stop | Out-Null
$record=[ordered]@{productSha256=(Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДанными.epf").Hash.ToLowerInvariant();formsOpened=$false;started=(Get-Date).ToString('o');checks=@()}
$checks=@(
 @{name='native054';run={& "$PSScriptRoot/improvement054.ps1" -Case "final-$Run"}},
 @{name='uuid-timer';run={& "$PSScriptRoot/uuid_timer053.ps1" -Case "improvement054-$Run"}},
 @{name='compile';run={& "$PSScriptRoot/stage53_compile.ps1" -Case "improvement054-$Run"}},
 @{name='roundtrip';run={& "$PSScriptRoot/next.ps1" -Action Roundtrip}},
 @{name='query-single';run={& "$PSScriptRoot/query_single_result.ps1" -Case "improvement054-$Run"}},
 @{name='lifecycle052';run={& "$PSScriptRoot/lifecycle052.ps1" -Case "improvement054-$Run" -Mode Functional}},
 @{name='historical-non-window';run={& "$PSScriptRoot/regress_feedback040.ps1" -Run "improvement054-$Run"}}
)
foreach($check in $checks) {
 $item=[ordered]@{name=$check.name;started=(Get-Date).ToString('o');status='FAIL'}
 try {& $check.run *> "$out/$($check.name).log"; $item.status='PASS'}
 catch { $item.error=$_.Exception.Message; $_ | Out-String | Add-Content -LiteralPath "$out/$($check.name).log" }
 $item.finished=(Get-Date).ToString('o'); $record.checks+=@($item)
 $record | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath "$out/summary.json" -Encoding utf8
 Write-Output "$($check.name): $($item.status)"
}
$record.finished=(Get-Date).ToString('o')
$record | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath "$out/summary.json" -Encoding utf8
if(@($record.checks | Where-Object status -eq 'FAIL').Count -gt 0) {throw 'Есть неуспешные проверки; см. summary.json'}
