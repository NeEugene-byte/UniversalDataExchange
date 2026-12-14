param(
    [Parameter(Mandatory)][ValidateSet('Build','Test','ExportTest','Stage2Test','Stage3Test','Stage4Test','Stage5Test','ConstantsTest','MatchTest','Open','Roundtrip')][string]$Action,
    [string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
$env:PYTHONIOENCODING='utf-8'
$root=Split-Path $PSScriptRoot -Parent
$lab=Join-Path $root 'experiments\lab-8.3.27.2490'
$name='Арт_УправляемыйОбменДанными'
$buildRoot=Join-Path $root 'build\product'
New-Item -ItemType Directory -Path $buildRoot -Force | Out-Null
$invoke=Join-Path $PSScriptRoot 'Invoke-Platform.ps1'
switch ($Action) {
    Build {
        & $Python "$PSScriptRoot\generate_contracts.py"
        if ($LASTEXITCODE -ne 0) {throw 'Ошибка генерации схем'}
        & $Python "$PSScriptRoot\generate_stage1_examples.py"
        if ($LASTEXITCODE -ne 0) {throw 'Ошибка генерации примеров'}
        & $Python "$PSScriptRoot\generate_product.py"
        if ($LASTEXITCODE -ne 0) {throw 'Ошибка генерации исходников'}
        & $invoke -Platform $Platform -Label 'product-build' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$root\src\epf\$name.xml","$buildRoot\$name.epf")
        & $invoke -Platform $Platform -Label 'product-test-build' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$root\build\product-tests-src\${name}Тесты.xml","$buildRoot\${name}Тесты.epf")
        $artifacts=Get-FileHash -LiteralPath "$buildRoot\$name.epf","$buildRoot\${name}Тесты.epf"
        $buildManifest=Join-Path $buildRoot ('build-'+[guid]::NewGuid().ToString('N')+'.json')
        @{built=(Get-Date).ToString('o');platform=$Platform;artifacts=$artifacts;note='Сборка не подтверждает компиляцию при исполнении и поведение формы.'} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $buildManifest -Encoding utf8
        $artifacts
    }
    Test {
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage1-*' | Select-Object -ExpandProperty Name)
        & $invoke -Platform $Platform -Label 'product-test-run' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf")
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage1-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного нового протокола этапа 1'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        if ($result -match 'FAIL' -or $result -notmatch 'PASS') {throw 'Проверки не пройдены'}
        $profileHash=(Get-FileHash -LiteralPath (Join-Path $created[0].FullName 'profile.json')).Hash
        $caseId=$created[0].Name.Substring(7)
        & $invoke -Platform $Platform -Label 'product-profile-restart' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C',"reload|$caseId")
        $restart=Get-Content -LiteralPath (Join-Path $created[0].FullName 'restart.txt') -Raw
        if ($restart -notmatch '^S09\|PASS\|' -or $profileHash -ne (Get-FileHash -LiteralPath (Join-Path $created[0].FullName 'profile.json')).Hash) {throw 'Профиль изменился в новом сеансе'}
        @{passed=$true;runtimeDirectory=$created[0].FullName;testEpfHash=(Get-FileHash -LiteralPath "$buildRoot\${name}Тесты.epf").Hash;profileHash=$profileHash} | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $created[0].FullName 'complete.json') -Encoding utf8
        Write-Output $restart
    }
    Open {
        & $invoke -Platform $Platform -Label 'product-open' -Interactive -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\$name.epf")
    }
    ExportTest {
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage2-export-*' | Select-Object -ExpandProperty Name)
        & $invoke -Platform $Platform -Label 'product-export-test' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','export')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage2-export-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола выгрузки'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        if ($result -match 'FAIL' -or $result -notmatch '^EXPORT\|PASS\|') {throw 'Проверка выгрузки не пройдена'}
    }
    Stage2Test {
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage2-full-*' | Select-Object -ExpandProperty Name)
        & $invoke -Platform $Platform -Label 'product-stage2-test' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','stage2')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage2-full-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола этапа 2'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        if ($result -match 'FAIL' -or $result -notmatch 'STAGE2\|PASS\|' -or $result -notmatch 'DEPENDENCIES\|PASS') {throw 'Проверка этапа 2 не пройдена'}
    }
    Stage3Test {
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage3-package-*' | Select-Object -ExpandProperty Name)
        & $invoke -Platform $Platform -Label 'product-stage3-test' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','stage3')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage3-package-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола пакетного сопоставления'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        if ($result -match 'FAIL' -or $result -notmatch 'PACKAGE-MATCH\|PASS\|') {throw 'Проверка пакетного сопоставления не пройдена'}
    }
    Stage4Test {
        $stage4Lab=Join-Path $root 'experiments\lab-stage4'
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage4-write-*' | Select-Object -ExpandProperty Name)
        & $invoke -Platform $Platform -Label 'product-stage4-test' -PlatformArguments @('ENTERPRISE','/F',$stage4Lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','stage4')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage4-write-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола записи этапа 4'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        if ($result -match 'FAIL' -or $result -notmatch 'WRITE\|PASS\|4') {throw 'Проверка записи не пройдена'}
        $caseId=$created[0].Name.Substring(13)
        & $invoke -Platform $Platform -Label 'product-stage4-restart' -PlatformArguments @('ENTERPRISE','/F',$stage4Lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C',"stage4-reload|$caseId")
        $restart=Get-Content -LiteralPath (Join-Path $created[0].FullName 'restart-results.txt') -Raw
        Write-Output $restart
        if ($restart -notmatch '^RESTART\|PASS\|4') {throw 'Повтор загрузки в новом процессе не прошёл'}
    }
    Stage5Test {
        $stage5Lab=Join-Path $root 'experiments\lab-stage4'
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage5-query-*' | Select-Object -ExpandProperty Name)
        & $invoke -Platform $Platform -Label 'product-stage5-test' -PlatformArguments @('ENTERPRISE','/F',$stage5Lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','stage5')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage5-query-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола запросов'}
        Write-Output $created[0].FullName
        foreach($check in @(@('results.txt','QUERY'),@('virtual\results.txt','VIRTUAL'),@('datasets\results.txt','DATASETS'),@('real\results.txt','REAL'),@('dependencies\results.txt','DEPENDENCIES'))) {
            $result=Get-Content -LiteralPath (Join-Path $created[0].FullName $check[0]) -Raw
            Write-Output $result
            if ($result -notmatch ('^'+$check[1]+'\|PASS\|') -or $result -match 'FAIL') {throw 'Проверка запросов не пройдена'}
        }
        $caseId=$created[0].Name.Substring(13)
        & $invoke -Platform $Platform -Label 'product-stage5-restart' -PlatformArguments @('ENTERPRISE','/F',$stage5Lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C',"stage5-reload|$caseId")
        $restart=Get-Content -LiteralPath (Join-Path $created[0].FullName 'virtual\restart-results.txt') -Raw
        Write-Output $restart
        if ($restart -notmatch '^QUERY-RESTART\|PASS\|2') {throw 'Повтор виртуальной загрузки в новом сеансе не прошёл'}
    }
    ConstantsTest {
        $constantsLab=Join-Path $root 'experiments\lab-stage4'
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage4-constants-*' | Select-Object -ExpandProperty Name)
        & $invoke -Platform $Platform -Label 'product-constants-test' -PlatformArguments @('ENTERPRISE','/F',$constantsLab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','constants')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage4-constants-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола констант'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        $reference=Get-Content -LiteralPath (Join-Path $created[0].FullName 'reference\results.txt') -Raw
        Write-Output $reference
        if ($result -notmatch '^CONSTANTS\|PASS\|' -or $reference -notmatch '^REFERENCE\|PASS\|') {throw 'Проверка констант не пройдена'}
        $caseId=$created[0].Name.Substring(17)
        & $invoke -Platform $Platform -Label 'product-constants-restart' -PlatformArguments @('ENTERPRISE','/F',$constantsLab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C',"constants-reload|$caseId")
        $restart=Get-Content -LiteralPath (Join-Path $created[0].FullName 'restart-results.txt') -Raw
        Write-Output $restart
        if ($restart -notmatch '^CONSTANTS-RESTART\|PASS\|2') {throw 'Повтор констант в новом сеансе не прошёл'}
    }
    MatchTest {
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage3-match-*' | Select-Object -ExpandProperty Name)
        & $invoke -Platform $Platform -Label 'product-match-test' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','match')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage3-match-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола сопоставления'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        if ($result -match 'FAIL' -or $result -notmatch '^MATCH\|PASS\|') {throw 'Проверка сопоставления не пройдена'}
    }
    Roundtrip {
        $destination=Join-Path $buildRoot ('roundtrip-'+[guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path "$destination\first","$destination\second" | Out-Null
        & $invoke -Platform $Platform -Label 'product-roundtrip-1' -PlatformArguments @('DESIGNER','/F',$lab,'/DumpExternalDataProcessorOrReportToFiles',"$destination\first\$name.xml","$buildRoot\$name.epf")
        & $invoke -Platform $Platform -Label 'product-roundtrip-build' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$destination\first\$name.xml","$destination\rebuilt.epf")
        & $invoke -Platform $Platform -Label 'product-roundtrip-2' -PlatformArguments @('DESIGNER','/F',$lab,'/DumpExternalDataProcessorOrReportToFiles',"$destination\second\$name.xml","$destination\rebuilt.epf")
        & $Python "$PSScriptRoot\verify_roundtrip.py" "$destination\first" "$destination\second" "$root\src\epf" "$destination\verification.json"
        if ($LASTEXITCODE -ne 0) {throw 'Различаются обратные выгрузки'}
        Write-Output $destination
    }
}
