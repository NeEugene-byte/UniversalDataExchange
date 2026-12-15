param(
    [ValidateSet('Prepare','Build','Roundtrip','Probe','Product','Test','Destinations','Regression')][string]$Action,
    [string]$Case='20261215-01',
    [string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
if($Case -notmatch '^[a-zA-Z0-9-]+$') {throw 'Неверный ID лаборатории'}
$root=Split-Path $PSScriptRoot -Parent
$config="$root/build/stage53-config-$Case"
$lab="$root/experiments/lab-stage53-$Case"
$evidence="$root/evidence/stage53-$Case"
$invoke="$PSScriptRoot/Invoke-Platform.ps1"
if($Action -eq 'Prepare') {
    & $Python "$PSScriptRoot/generate_stage53_lab.py" $config $evidence
    if($LASTEXITCODE -ne 0) {throw 'Ошибка подготовки лаборатории'}
    & $invoke -Platform $Platform -Label 'stage53-create' -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
    & $invoke -Platform $Platform -Label 'stage53-model' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
} elseif($Action -eq 'Build') {
    & $Python "$PSScriptRoot/generate_next.py"
    if($LASTEXITCODE -ne 0) {throw 'Ошибка генерации'}
    foreach($suffix in @('','Тесты')) {
        $name="Арт_ПроектОбменаДанными$suffix"
        $source=if($suffix) {"$root/build/next-tests-src"} else {"$root/src_next/epf"}
        & $invoke -Platform $Platform -Label 'stage53-build' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$source/$name.xml","$root/build/next/$name.epf")
    }
} elseif($Action -eq 'Roundtrip') {
    $destination="$root/build/next/stage53-roundtrip-$([guid]::NewGuid().ToString('N'))"
    New-Item -ItemType Directory -Path "$destination/first","$destination/second" | Out-Null
    $name='Арт_ПроектОбменаДанными'
    & $invoke -Platform $Platform -Label 'stage53-roundtrip-1' -PlatformArguments @('DESIGNER','/F',$lab,'/DumpExternalDataProcessorOrReportToFiles',"$destination/first/$name.xml","$root/build/next/$name.epf")
    & $invoke -Platform $Platform -Label 'stage53-roundtrip-build' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$destination/first/$name.xml","$destination/rebuilt.epf")
    & $invoke -Platform $Platform -Label 'stage53-roundtrip-2' -PlatformArguments @('DESIGNER','/F',$lab,'/DumpExternalDataProcessorOrReportToFiles',"$destination/second/$name.xml","$destination/rebuilt.epf")
    & $Python "$PSScriptRoot/verify_roundtrip.py" "$destination/first" "$destination/second" "$root/src_next/epf" "$destination/verification.json"
    if($LASTEXITCODE -ne 0) {throw 'Обратные выгрузки EPF различаются'}
    Write-Output $destination
} else {
    $mode=if($Action -eq 'Test') {'stage53'} else {$Action.ToLowerInvariant()}
    $previous="$evidence/runtime.txt"
    $before=if(Test-Path -LiteralPath $previous) {(Get-Item -LiteralPath $previous).LastWriteTimeUtc} else {[datetime]::MinValue}
    if(Test-Path -LiteralPath $previous) {Copy-Item -LiteralPath $previous -Destination "$evidence/runtime-$([guid]::NewGuid().ToString('N')).txt"}
    & $invoke -Platform $Platform -Label "stage53-$mode" -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',$lab,'/C',$mode)
    if(-not (Test-Path -LiteralPath $previous)) {throw 'Программный протокол не создан'}
    if((Get-Item -LiteralPath $previous).LastWriteTimeUtc -le $before) {throw 'Не появился свежий программный протокол; прежний PASS не принимается'}
    $result=Get-Content -LiteralPath $previous -Raw
    if($Action -eq 'Regression') {
        $match=[regex]::Match($result,'REGRESSION_EVIDENCE\|([^\r\n]+)')
        if(-not $match.Success) {throw 'Нет пути к фактическому протоколу регрессии'}
        $protocol=Join-Path $match.Groups[1].Value 'results.txt'
        $result += [Environment]::NewLine + (Get-Content -LiteralPath $protocol -Raw)
        if($result -notmatch 'END\|PASS\|feedback') {Write-Output $result; throw "Регрессия не завершена: $protocol"}
    }
    Write-Output $result
    if($result -match 'FAIL' -or $result -notmatch "END\|PASS\|$mode") {throw 'Программная проверка не пройдена'}
}
