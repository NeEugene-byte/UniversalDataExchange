param(
    [ValidateSet('Prepare','UpdateDriver','Build','Run')][string]$Action,
    [string]$Case='20261215-01',
    [ValidateSet('References','Core')][string]$LabVariant='References',
    [ValidateRange(1,44)][int]$Test=1,
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
if($Case -notmatch '^[a-zA-Z0-9-]+$') {throw 'Неверный ID лаборатории'}
$root=Split-Path $PSScriptRoot -Parent
$lab="$root/experiments/lab-registrar-$Case"
$config="$root/build/registrar-config-$Case"
$evidence="$root/evidence/stage6-7-registrar-$Case"
if($Action -eq 'Prepare') {
    if($LabVariant -eq 'Core') { & $Python "$PSScriptRoot/generate_registrar_lab.py" $Case '--core' }
    else { & $Python "$PSScriptRoot/generate_registrar_lab.py" $Case }
    if($LASTEXITCODE -ne 0) {throw 'Ошибка генерации'}
    if($LabVariant -eq 'Core' -and (Get-Content -LiteralPath "$config/AccumulationRegisters/Арт_Остатки67.xml" -Raw).Contains('<Name>Аналитика67</Name>')) {throw 'Неверный профиль лаборатории: ожидался Core'}
    & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-registrar-create -PlatformArguments @('CREATEINFOBASE',"File=$lab;")
}
if($Action -in @('Prepare','UpdateDriver')) {
    $handlers=Get-Content -LiteralPath "$root/tests/registrar/МодульДокумента67.bsl" -Raw
    Set-Content -LiteralPath "$config/Documents/Арт_Регистратор/Ext/ObjectModule.bsl" -Value $handlers -Encoding utf8
    $module=Get-Content -LiteralPath "$root/tests/registrar/ПлатформенныеЭксперименты67.bsl" -Raw
    $module=$module.Replace('    Журнал = Новый ЗаписьТекста("@EVIDENCE@/runtime-platform.txt"', '    Если Лев(Режим, 7) = "product" Тогда ПрогнатьПродукт67(Режим); Возврат; КонецЕсли;' + [Environment]::NewLine + '    Журнал = Новый ЗаписьТекста("@EVIDENCE@/runtime-platform.txt"')
    $module += [Environment]::NewLine + (Get-Content -LiteralPath "$root/tests/registrar/ПродуктовыеПроверки67.bsl" -Raw)
    $module=$module.Replace('@EVIDENCE@',$evidence.Replace('\','/')).Replace('@PRODUCT@',"$root/build/next/Арт_ПроектОбменаДанными.epf".Replace('\','/'))
    Set-Content -LiteralPath "$config/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl" -Value $module -Encoding utf8
    & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-registrar-model -PlatformArguments @('DESIGNER','/F',$lab,'/LoadConfigFromFiles',$config,'/UpdateDBCfg')
} elseif($Action -eq 'Build') {
    & $Python "$PSScriptRoot/generate_next.py"
    if($LASTEXITCODE -ne 0) {throw 'Ошибка генерации'}
    foreach($suffix in @('','Тесты')) {
        $name="Арт_ПроектОбменаДанными$suffix"
        $source=if($suffix) {"$root/build/next-tests-src"} else {"$root/src_next/epf"}
        & "$PSScriptRoot/Invoke-Platform.ps1" -Label stage53-registrar-build -PlatformArguments @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$source/$name.xml","$root/build/next/$name.epf")
    }
} elseif($Action -eq 'Run') {
    $started=Get-Date
    $fingerprint=@{test=$Test;started=$started.ToString('o');product=(Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДанными.epf" -Algorithm SHA256).Hash.ToLowerInvariant();formsOpened=$false}
    $fingerprint | ConvertTo-Json | Set-Content -LiteralPath "$evidence/binary-product-$Test-$([guid]::NewGuid().ToString('N')).json" -Encoding utf8
    & "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-registrar-product$Test" -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',$lab,'/C',"product$Test")
    $files=Get-ChildItem -LiteralPath $evidence -Filter "runtime-product-$Test-*.txt" | Where-Object LastWriteTime -ge $started
    if(@($files).Count -ne 1) {throw 'Нет единственного свежего протокола'}
    $result=Get-Content -LiteralPath $files.FullName -Raw
    Write-Output $result
    if($result -match 'FAIL' -or $result -notmatch "PRODUCT$Test\|PASS") {throw 'Продуктовая проверка не пройдена'}
}
