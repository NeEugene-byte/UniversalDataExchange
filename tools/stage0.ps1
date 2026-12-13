param(
    [Parameter(Mandatory)][ValidateSet('Prepare','Build','Run','Constructor','Roundtrip')][string]$Action,
    [string]$Platform = 'C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$Python = 'C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe',
    [string]$LabDirectory,
    [string]$BuildDirectory,
    [string]$ConfigurationDirectory
)
$ErrorActionPreference = 'Stop'
$env:PYTHONIOENCODING = 'utf-8'
$root = Split-Path $PSScriptRoot -Parent
$lab = if ($LabDirectory) { [IO.Path]::GetFullPath($LabDirectory) } else { Join-Path $root 'experiments\lab-8.3.27.2490' }
$buildRoot = if ($BuildDirectory) { [IO.Path]::GetFullPath($BuildDirectory) } else { Join-Path $root 'build\8.3.27.2490' }
$configRoot = if ($ConfigurationDirectory) { [IO.Path]::GetFullPath($ConfigurationDirectory) } else { Join-Path $root 'experiments\config-8.3.27' }
New-Item -ItemType Directory -Path $buildRoot -Force | Out-Null
$name = 'Арт_ИсследованияПлатформы'
$epf = Join-Path $buildRoot "$name.epf"
$invoke = Join-Path $PSScriptRoot 'Invoke-Platform.ps1'
function Invoke-Lab([string]$Label, [string[]]$Arguments, [switch]$Interactive) {
    & $invoke -Platform $Platform -Label $Label -PlatformArguments $Arguments -Interactive:$Interactive
}
switch ($Action) {
    Prepare {
        if (-not (Test-Path -LiteralPath "$lab\1Cv8.1CD")) {
            Invoke-Lab 'create-lab' @('CREATEINFOBASE',"File=$lab;")
        }
        if (-not (Test-Path -LiteralPath "$configRoot\Configuration.xml")) {
            Invoke-Lab 'dump-empty-config' @('DESIGNER','/F',$lab,'/DumpConfigToFiles',$configRoot)
        }
        & $Python "$PSScriptRoot\prepare_experiments.py" $configRoot
        if ($LASTEXITCODE -ne 0) { throw 'Генератор метаданных завершился с ошибкой' }
        & $Python "$PSScriptRoot\prepare_safety_fixtures.py"
        if ($LASTEXITCODE -ne 0) { throw 'Генератор отрицательных примеров завершился с ошибкой' }
        Invoke-Lab 'load-model' @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$configRoot,'/UpdateDBCfg')
    }
    Build {
        Invoke-Lab 'build-probe' @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$root\experiments\epf\$name.xml",$epf)
        Get-FileHash -LiteralPath $epf
    }
    Run {
        $before = @(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'runtime-*' | Select-Object -ExpandProperty Name)
        Invoke-Lab 'run-probe' @('ENTERPRISE','/F',$lab,'/Execute',$epf)
        $created = @(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'runtime-*' | Where-Object { $_.Name -notin $before })
        if ($created.Count -ne 1) { throw 'Не получен единственный новый протокол выполнения' }
        $result = Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $result
        if ($result -match '\|FAIL\|' -or $result -notmatch 'END\|COMPLETE') { throw 'Эксперименты не прошли; см. протокол' }
    }
    Constructor {
        Invoke-Lab 'constructor' @('ENTERPRISE','/F',$lab,'/Execute',$epf,'/C','constructor') -Interactive
    }
    Roundtrip {
        $destination = Join-Path $buildRoot ('roundtrip-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path "$destination\first","$destination\second" | Out-Null
        Invoke-Lab 'roundtrip-dump1' @('DESIGNER','/F',$lab,'/DumpExternalDataProcessorOrReportToFiles',"$destination\first\$name.xml",$epf)
        Invoke-Lab 'roundtrip-build' @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$destination\first\$name.xml","$destination\rebuilt.epf")
        Invoke-Lab 'roundtrip-dump2' @('DESIGNER','/F',$lab,'/DumpExternalDataProcessorOrReportToFiles',"$destination\second\$name.xml","$destination\rebuilt.epf")
        & $Python "$PSScriptRoot\verify_roundtrip.py" "$destination\first" "$destination\second" "$root\experiments\epf" "$destination\verification.json"
        if ($LASTEXITCODE -ne 0) { throw 'Обратная выгрузка отличается; см. verification.json' }
        Write-Output $destination
    }
}
