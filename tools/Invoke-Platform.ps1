param(
    [Parameter(Mandatory)][string[]]$PlatformArguments,
    [Parameter(Mandatory)][string]$Label,
    [string]$Platform = 'C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [switch]$Interactive,
    [switch]$MeasureMemory,
    [string]$CrashReadyFile,
    [ValidateRange(1,300)][int]$TimeoutSeconds=120
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
if ($CrashReadyFile) {
    $baseArgumentIndex = [Array]::IndexOf($PlatformArguments, '/F')
    $crashBase = if ($baseArgumentIndex -ge 0 -and $baseArgumentIndex + 1 -lt $PlatformArguments.Count) {
        [IO.Path]::GetFullPath($PlatformArguments[$baseArgumentIndex + 1])
    } else { '' }
    $allowedCrashBases = @("$root\experiments\lab", "$root\experiments\lab-8.3.27.2490")
    $resolvedReady = [System.IO.Path]::GetFullPath($CrashReadyFile)
    $allowedPrefix = [System.IO.Path]::GetFullPath("$root\evidence\recovery-")
    if (-not $resolvedReady.StartsWith($allowedPrefix, [StringComparison]::OrdinalIgnoreCase) -or
        [System.IO.Path]::GetFileName($resolvedReady) -ne 'ready.json' -or
        ($PlatformArguments -join ' ') -notmatch 'recovery\|[a-f0-9-]{36}\|(before|after|ambiguous)$' -or
        $crashBase -notin $allowedCrashBases -or
        (Test-Path -LiteralPath $resolvedReady)) { throw 'Небезопасные параметры исследовательской остановки' }
}
$run = Join-Path "$root\evidence" ($Label + '-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $run | Out-Null
$arguments = @($PlatformArguments) + @('/DisableStartupDialogs','/Out',"$run\platform.log")
$line = ($arguments | ForEach-Object {
    if ($_.Contains('"')) { throw 'Вложенные кавычки не поддерживаются' }
    if ($_ -match '^/' -or $_ -in @('DESIGNER','ENTERPRISE','CREATEINFOBASE')) { $_ } else { '"' + $_ + '"' }
}) -join ' '
$recordedArguments=@($arguments)
for($argumentIndex=0;$argumentIndex -lt $recordedArguments.Count-1;$argumentIndex++) {
    if($recordedArguments[$argumentIndex] -in @('/N','/P')) {$recordedArguments[$argumentIndex+1]='<скрыто>'}
}
@{platform=$Platform; arguments=$recordedArguments; started=(Get-Date).ToString('o')} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath "$run\command.json" -Encoding utf8
$sourceRoots = @("$root\experiments\epf", "$root\experiments\config")
if ($Label.StartsWith('product-')) { $sourceRoots += @("$root\src", "$root\schemas", "$root\tests", "$root\tools") }
if ($Label.StartsWith('stage53-')) { $sourceRoots += @("$root\src_next", "$root\tests\feedback", "$root\tools") }
if (Test-Path -LiteralPath "$root\experiments\config-8.3.27") { $sourceRoots += "$root\experiments\config-8.3.27" }
Get-ChildItem -LiteralPath $sourceRoots -Recurse -File |
    Get-FileHash -Algorithm SHA256 |
    Export-Csv -LiteralPath "$run\source-sha256.csv" -NoTypeInformation -Encoding utf8
$process = Start-Process -FilePath $Platform -ArgumentList $line -WindowStyle $(if ($Interactive) {'Normal'} else {'Hidden'}) -RedirectStandardOutput "$run\stdout.log" -RedirectStandardError "$run\stderr.log" -PassThru
@{pid=$process.Id; started=(Get-Date).ToString('o'); timeoutSeconds=$TimeoutSeconds} | ConvertTo-Json | Set-Content -LiteralPath "$run\process.json" -Encoding utf8
if ($CrashReadyFile) {
    $timer = [Diagnostics.Stopwatch]::StartNew()
    $ready = $null
    while ($timer.ElapsedMilliseconds -lt 30000 -and -not $process.HasExited) {
        if (Test-Path -LiteralPath $resolvedReady) {
            try { $ready = Get-Content -LiteralPath $resolvedReady -Raw | ConvertFrom-Json } catch { $ready = $null }
            if ($ready.phase -in @('before','after','ambiguous') -and $ready.targetUuid) { break }
        }
        Start-Sleep -Milliseconds 100
    }
    if ($ready -and -not $process.HasExited) {
        # The Process object was returned by our own Start-Process above.
        Stop-Process -Id $process.Id -Force
        $null = $process.WaitForExit(5000)
        @{pid=$process.Id;status='stopped-after-ready';ready=$ready;readyFile=$resolvedReady;finished=(Get-Date).ToString('o')} |
            ConvertTo-Json -Depth 5 | Set-Content -LiteralPath "$run\result.json" -Encoding utf8
        Write-Output "crash-injected; evidence=$run"
        return
    }
    @{pid=$process.Id;status='ready-not-observed-process-not-stopped'} | ConvertTo-Json |
        Set-Content -LiteralPath "$run\result.json" -Encoding utf8
    if (Test-Path -LiteralPath "$run\platform.log") { Get-Content -LiteralPath "$run\platform.log" }
    throw "Сигнал контролируемой остановки не получен: $run"
}
if ($Interactive) {
    @{pid=$process.Id;status='interactive-running'} | ConvertTo-Json | Set-Content -LiteralPath "$run\result.json" -Encoding utf8
    Write-Output "pid=$($process.Id); evidence=$run"
    return
}
$waitTimer=[Diagnostics.Stopwatch]::StartNew()
$peakWorkingSet = 0L; $peakPrivateBytes = 0L; $memorySamples = 0
while (-not $process.WaitForExit(1000) -and $waitTimer.Elapsed.TotalSeconds -lt $TimeoutSeconds) {
    if ($MeasureMemory) {
        $process.Refresh()
        if (-not $process.HasExited) {
            $peakWorkingSet = [Math]::Max($peakWorkingSet, $process.PeakWorkingSet64)
            $peakPrivateBytes = [Math]::Max($peakPrivateBytes, $process.PrivateMemorySize64)
            $memorySamples++
        }
    }
}
if (-not $process.HasExited) {
    # Kill only the process tree rooted at the process created above.
    try {
        $process.Kill($true)
        'System.Diagnostics.Process.Kill(entireProcessTree=true)' | Set-Content -LiteralPath "$run\termination.log" -Encoding utf8
    } catch {
        $_ | Out-String | Set-Content -LiteralPath "$run\termination.log" -Encoding utf8
    }
    $null = $process.WaitForExit(5000)
    @{pid=$process.Id;status='timeout';stopped=$process.HasExited;elapsedSeconds=$waitTimer.Elapsed.TotalSeconds;finished=(Get-Date).ToString('o')} | ConvertTo-Json | Set-Content -LiteralPath "$run\result.json" -Encoding utf8
    throw "Ожидание превышено; завершение собственного дерева процесса $($process.Id): $($process.HasExited). Журнал: $run"
}
$process.Refresh()
@{pid=$process.Id;exitCode=$process.ExitCode;elapsedSeconds=$waitTimer.Elapsed.TotalSeconds; finished=(Get-Date).ToString('o');memoryMeasured=[bool]$MeasureMemory;peakWorkingSetBytes=$peakWorkingSet;sampledPeakPrivateBytes=$peakPrivateBytes;memorySamples=$memorySamples;memoryScope='launched platform process; 1-second sampling; not server-cluster RSS'} | ConvertTo-Json | Set-Content -LiteralPath "$run\result.json" -Encoding utf8
if (Test-Path -LiteralPath "$run\platform.log") { Get-Content -LiteralPath "$run\platform.log" }
Write-Output "exit=$($process.ExitCode); evidence=$run"
if ($process.ExitCode -ne 0) { throw 'Ошибка запуска платформы; см. протокол' }
