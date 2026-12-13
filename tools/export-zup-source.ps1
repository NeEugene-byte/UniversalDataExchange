param(
    [string]$Platform = 'C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$DemoBase = 'D:\Work\Базы\ЗУП',
    [string]$User
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$runId = [guid]::NewGuid().ToString('N')
$evidence = Join-Path "$root\evidence" "export-zup-$runId"
$destination = Join-Path "$root\reference\ZUP" "source-$runId"
New-Item -ItemType Directory -Path $evidence,$destination | Out-Null
# Read-only configuration export: no UpdateDBCfg, LoadConfig or Enterprise launch.
$arguments = @('DESIGNER','/F',$DemoBase,'/DumpConfigToFiles',$destination,'/DisableStartupDialogs','/Out',"$evidence\platform.log")
if ($User) { $arguments += @('/N',$User) }
$line = ($arguments | ForEach-Object {
    if ($_.Contains('"')) { throw 'Вложенные кавычки не поддерживаются' }
    if ($_ -match '^/' -or $_ -eq 'DESIGNER') { $_ } else { '"'+$_+'"' }
}) -join ' '
$recordedArguments = @($arguments)
if ($User) { $recordedArguments[-1] = '<user supplied; redacted>' }
@{platform=$Platform;arguments=$recordedArguments;started=(Get-Date).ToString('o');source=$DemoBase;destination=$destination} |
    ConvertTo-Json -Depth 5 | Set-Content -LiteralPath "$evidence\command.json" -Encoding utf8
$process = Start-Process -FilePath $Platform -ArgumentList $line -WindowStyle Hidden -PassThru
@{pid=$process.Id;status='running'} | ConvertTo-Json | Set-Content -LiteralPath "$evidence\result.json" -Encoding utf8
Write-Output "Export started; evidence=$evidence; destination=$destination; pid=$($process.Id)"
$timer = [Diagnostics.Stopwatch]::StartNew()
while (-not $process.WaitForExit(30000)) {
    Write-Output "Export running; elapsedSeconds=$([int]$timer.Elapsed.TotalSeconds)"
    if ($timer.Elapsed.TotalMinutes -gt 15) { throw 'Выгрузка не завершилась за 15 минут; процесс оставлен для диагностики' }
}
$process.Refresh()
@{pid=$process.Id;status='finished';exitCode=$process.ExitCode;finished=(Get-Date).ToString('o')} |
    ConvertTo-Json | Set-Content -LiteralPath "$evidence\result.json" -Encoding utf8
if (Test-Path -LiteralPath "$evidence\platform.log") { Get-Content -LiteralPath "$evidence\platform.log" }
if ($process.ExitCode -ne 0) { throw "Ошибка выгрузки ЗУП: $evidence" }
$configPath = Join-Path $destination 'Configuration.xml'
if (-not (Test-Path -LiteralPath $configPath)) { throw 'Не получен Configuration.xml' }
[xml]$config = Get-Content -LiteralPath $configPath -Raw
$properties = $config.MetaDataObject.Configuration.Properties
$files = @(Get-ChildItem -LiteralPath $destination -Recurse -File)
@{name=[string]$properties.Name;version=[string]$properties.Version;compatibilityMode=[string]$properties.CompatibilityMode;
  defaultRunMode=[string]$properties.DefaultRunMode;files=$files.Count;source=$DemoBase;destination=$destination;platform=$Platform} |
    ConvertTo-Json -Depth 4 | Set-Content -LiteralPath "$evidence\configuration-summary.json" -Encoding utf8
$files | Get-FileHash -Algorithm SHA256 | Export-Csv -LiteralPath "$evidence\source-sha256.csv" -NoTypeInformation -Encoding utf8
Get-Content -LiteralPath "$evidence\configuration-summary.json"
