param(
    [Parameter(Mandatory)][ValidateSet('before','after','ambiguous')][string]$Phase,
    [string]$Platform = 'C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$LabDirectory,
    [string]$BuildDirectory
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$caseId = [guid]::NewGuid().ToString()
$caseRoot = Join-Path "$root\evidence" "recovery-$caseId"
$lab = if ($LabDirectory) { [IO.Path]::GetFullPath($LabDirectory) } else { Join-Path $root 'experiments\lab-8.3.27.2490' }
$buildRoot = if ($BuildDirectory) { [IO.Path]::GetFullPath($BuildDirectory) } else { Join-Path $root 'build\8.3.27.2490' }
$epf = Join-Path $buildRoot 'Арт_ИсследованияПлатформы.epf'
$invoke = Join-Path $PSScriptRoot 'Invoke-Platform.ps1'
$arguments = @('ENTERPRISE','/F',$lab,'/Execute',$epf,'/C',"recovery|$caseId|$Phase")
& $invoke -Platform $Platform -Label "crash-$Phase" -PlatformArguments $arguments -CrashReadyFile "$caseRoot\ready.json"
if (Test-Path -LiteralPath "$caseRoot\not-stopped.json") { throw 'Процесс дошёл до таймаута вместо принудительной остановки' }
$checks = @()
foreach ($attempt in @(1,2)) {
    $existing = @(Get-ChildItem -LiteralPath $caseRoot -Filter 'check-*.json' | Select-Object -ExpandProperty Name)
    & $invoke -Platform $Platform -Label "recovery-check-$Phase-$attempt" -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',$epf,'/C',"recovery|$caseId|check")
    $new = @(Get-ChildItem -LiteralPath $caseRoot -Filter 'check-*.json' | Where-Object { $_.Name -notin $existing })
    if ($new.Count -ne 1) { throw 'Нет единственного нового результата проверки восстановления' }
    $checks += Get-Content -LiteralPath $new[0].FullName -Raw | ConvertFrom-Json
}
$expectedInitial = if ($Phase -eq 'before') {0} else {1}
$expectedFirst = switch ($Phase) {'before' {'RETRY-CREATED'} 'after' {'RELINKED'} 'ambiguous' {'BLOCKED'}}
$expectedSecond = if ($Phase -eq 'ambiguous') {'BLOCKED'} else {'ALREADY-MAPPED'}
$expectedMap = $Phase -ne 'ambiguous'
$passed = $checks[0].decision -eq $expectedFirst -and $checks[0].initialCount -eq $expectedInitial -and
    $checks[0].finalCount -eq 1 -and $checks[0].mappingExists -eq $expectedMap -and
    $checks[1].decision -eq $expectedSecond -and $checks[1].initialCount -eq 1 -and
    $checks[1].finalCount -eq 1 -and $checks[1].mappingExists -eq $expectedMap
@{caseId=$caseId;phase=$Phase;passed=$passed;checks=$checks;scope='Process termination in synthetic file database; not power-loss durability.'} |
    ConvertTo-Json -Depth 6 | Set-Content -LiteralPath "$caseRoot\summary.json" -Encoding utf8
Write-Output "passed=$passed; case=$caseRoot"
if (-not $passed) { throw 'Не выполнен критерий восстановления' }
