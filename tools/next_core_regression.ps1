# Independent harness for unchanged legacy test modules embedded in the next EPF.
param(
    [Parameter(Mandatory)][ValidateSet('Foundation','SchemaStress','Test','ExportTest','Stage2Test','Stage3Test','Stage4Test','Stage5Test','ConstantsTest','MatchTest','Open','Roundtrip')][string]$Action,
    [string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
$env:PYTHONIOENCODING='utf-8'
$root=Split-Path $PSScriptRoot -Parent
$lab=Join-Path $root 'experiments\lab-8.3.27.2490'
$name='Арт_ПроектОбменаДанными'
$buildRoot=Join-Path $root 'build\next'
New-Item -ItemType Directory -Path $buildRoot -Force | Out-Null
$invoke=Join-Path $PSScriptRoot 'Invoke-Platform.ps1'
function Invoke-VisibleNext {
    param([string]$Platform,[string]$Label,[string[]]$PlatformArguments)
    $launch=@(& $invoke -Platform $Platform -Label $Label -Interactive -PlatformArguments $PlatformArguments)
    $launch | Write-Output
    $pidLine=@($launch | Where-Object {$_ -match '^pid=[0-9]+;'})
    if ($pidLine.Count -ne 1) {throw 'No unique platform process returned'}
    $nextProcessId=[int]([regex]::Match($pidLine[0],'^pid=([0-9]+);').Groups[1].Value)
    $nextProcess=Get-Process -Id $nextProcessId -ErrorAction SilentlyContinue
    if ($nextProcess) {
        $clock=[Diagnostics.Stopwatch]::StartNew()
        while (-not $nextProcess.WaitForExit(1000) -and $clock.Elapsed.TotalSeconds -lt 300) {}
        if (-not $nextProcess.HasExited) {throw "Visible next test timed out; process $nextProcessId retained"}
        $nextProcess.Refresh()
        if ($null -ne $nextProcess.ExitCode -and $nextProcess.ExitCode -ne 0) {throw "Visible next test failed: $($nextProcess.ExitCode)"}
    }
}
switch ($Action) {
    {$_ -in @('Foundation','SchemaStress')} {
        $stress=$Action -eq 'SchemaStress'
        $pattern=if($stress){'next-schema-stress-*'}else{'next-foundation-*'}
        $before=@(Get-ChildItem -LiteralPath "$root/evidence" -Directory -Filter $pattern | Select-Object -ExpandProperty Name)
        $mode=if($stress){'schema-stress'}else{'foundation'}
        $runtimeLab=Join-Path $root 'experiments/lab-stage4'
        Invoke-VisibleNext -Platform $Platform -Label 'next-foundation-runtime' -PlatformArguments @('ENTERPRISE','/F',$runtimeLab,'/Execute',"$buildRoot/${name}Тесты.epf",'/C',$mode)
        $created=@(Get-ChildItem -LiteralPath "$root/evidence" -Directory -Filter $pattern | Where-Object {$_.Name -notin $before -and (Test-Path -LiteralPath (Join-Path $_.FullName 'results.txt'))})
        if($created.Count -ne 1){throw 'No unique next runtime result'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        $expected=if($stress){'SCHEMA-STRESS\|PASS\|'}else{'END\|PASS\|foundation-only'}
        if($result -match 'FAIL' -or $result -notmatch $expected){throw 'Next scenario failed'}
        if(-not $stress){
            $forms=Get-Content -LiteralPath (Join-Path $created[0].FullName 'forms.txt') -Raw
            Write-Output $forms
            if($forms -match 'FAIL' -or @($forms -split "`n" | Where-Object {$_ -match '\|PASS\|created-at-client-and-server'}).Count -ne 8){throw 'Next form initialization failed'}
            if($forms -notmatch 'M02_CREATE_EMPTY\|PASS\|'){throw 'Empty rule set scenario failed'}
        }
        @{passed=$true;testEpfHash=(Get-FileHash -LiteralPath "$buildRoot/${name}Тесты.epf").Hash;result=$created[0].FullName} | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $created[0].FullName 'complete.json') -Encoding utf8
    }

    Test {
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage1-*' | Select-Object -ExpandProperty Name)
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-test-run' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','regression|foundation')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage1-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного нового протокола этапа 1'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        if ($result -match 'FAIL' -or $result -notmatch 'PASS') {throw 'Проверки не пройдены'}
        $profileHash=(Get-FileHash -LiteralPath (Join-Path $created[0].FullName 'profile.json')).Hash
        $caseId=$created[0].Name.Substring(7)
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-profile-restart' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C',"regression|reload|$caseId")
        $restart=Get-Content -LiteralPath (Join-Path $created[0].FullName 'restart.txt') -Raw
        if ($restart -notmatch '^S09\|PASS\|' -or $profileHash -ne (Get-FileHash -LiteralPath (Join-Path $created[0].FullName 'profile.json')).Hash) {throw 'Профиль изменился в новом сеансе'}
        @{passed=$true;runtimeDirectory=$created[0].FullName;testEpfHash=(Get-FileHash -LiteralPath "$buildRoot\${name}Тесты.epf").Hash;profileHash=$profileHash} | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $created[0].FullName 'complete.json') -Encoding utf8
        Write-Output $restart
    }
    Open {
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-open' -Interactive -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\$name.epf")
    }
    ExportTest {
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage2-export-*' | Select-Object -ExpandProperty Name)
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-export-test' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','regression|export')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage2-export-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола выгрузки'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        if ($result -match 'FAIL' -or $result -notmatch '^EXPORT\|PASS\|') {throw 'Проверка выгрузки не пройдена'}
    }
    Stage2Test {
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage2-full-*' | Select-Object -ExpandProperty Name)
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-stage2-test' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','regression|stage2')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage2-full-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола этапа 2'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        if ($result -match 'FAIL' -or $result -notmatch 'STAGE2\|PASS\|' -or $result -notmatch 'DEPENDENCIES\|PASS') {throw 'Проверка этапа 2 не пройдена'}
    }
    Stage3Test {
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage3-package-*' | Select-Object -ExpandProperty Name)
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-stage3-test' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','regression|stage3')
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
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-stage4-test' -PlatformArguments @('ENTERPRISE','/F',$stage4Lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','regression|stage4')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage4-write-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола записи этапа 4'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        if ($result -match 'FAIL' -or $result -notmatch 'WRITE\|PASS\|4') {throw 'Проверка записи не пройдена'}
        $caseId=$created[0].Name.Substring(13)
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-stage4-restart' -PlatformArguments @('ENTERPRISE','/F',$stage4Lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C',"regression|stage4-reload|$caseId")
        $restart=Get-Content -LiteralPath (Join-Path $created[0].FullName 'restart-results.txt') -Raw
        Write-Output $restart
        if ($restart -notmatch '^RESTART\|PASS\|4') {throw 'Повтор загрузки в новом процессе не прошёл'}
    }
    Stage5Test {
        $stage5Lab=Join-Path $root 'experiments\lab-stage4'
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage5-query-*' | Select-Object -ExpandProperty Name)
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-stage5-test' -PlatformArguments @('ENTERPRISE','/F',$stage5Lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','regression|stage5')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage5-query-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола запросов'}
        Write-Output $created[0].FullName
        foreach($check in @(@('results.txt','QUERY'),@('virtual\results.txt','VIRTUAL'),@('datasets\results.txt','DATASETS'),@('real\results.txt','REAL'),@('dependencies\results.txt','DEPENDENCIES'))) {
            $result=Get-Content -LiteralPath (Join-Path $created[0].FullName $check[0]) -Raw
            Write-Output $result
            if ($result -notmatch ('^'+$check[1]+'\|PASS\|') -or $result -match 'FAIL') {throw 'Проверка запросов не пройдена'}
        }
        $caseId=$created[0].Name.Substring(13)
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-stage5-restart' -PlatformArguments @('ENTERPRISE','/F',$stage5Lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C',"regression|stage5-reload|$caseId")
        $restart=Get-Content -LiteralPath (Join-Path $created[0].FullName 'virtual\restart-results.txt') -Raw
        Write-Output $restart
        if ($restart -notmatch '^QUERY-RESTART\|PASS\|2') {throw 'Повтор виртуальной загрузки в новом сеансе не прошёл'}
    }
    ConstantsTest {
        $constantsLab=Join-Path $root 'experiments\lab-stage4'
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage4-constants-*' | Select-Object -ExpandProperty Name)
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-constants-test' -PlatformArguments @('ENTERPRISE','/F',$constantsLab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','regression|constants')
        $created=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage4-constants-*' | Where-Object {$_.Name -notin $before})
        if ($created.Count -ne 1) {throw 'Нет единственного протокола констант'}
        $result=Get-Content -LiteralPath (Join-Path $created[0].FullName 'results.txt') -Raw
        Write-Output $created[0].FullName
        Write-Output $result
        $reference=Get-Content -LiteralPath (Join-Path $created[0].FullName 'reference\results.txt') -Raw
        Write-Output $reference
        if ($result -notmatch '^CONSTANTS\|PASS\|' -or $reference -notmatch '^REFERENCE\|PASS\|') {throw 'Проверка констант не пройдена'}
        $caseId=$created[0].Name.Substring(17)
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-constants-restart' -PlatformArguments @('ENTERPRISE','/F',$constantsLab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C',"regression|constants-reload|$caseId")
        $restart=Get-Content -LiteralPath (Join-Path $created[0].FullName 'restart-results.txt') -Raw
        Write-Output $restart
        if ($restart -notmatch '^CONSTANTS-RESTART\|PASS\|2') {throw 'Повтор констант в новом сеансе не прошёл'}
    }
    MatchTest {
        $before=@(Get-ChildItem -LiteralPath "$root\evidence" -Directory -Filter 'stage3-match-*' | Select-Object -ExpandProperty Name)
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-match-test' -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$buildRoot\${name}Тесты.epf",'/C','regression|match')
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
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-roundtrip-1' -PlatformArguments @('DESIGNER','/F',$lab,'/DumpExternalDataProcessorOrReportToFiles',"$destination\first\$name.xml","$buildRoot\$name.epf")
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-roundtrip-build' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$destination\first\$name.xml","$destination\rebuilt.epf")
        Invoke-VisibleNext -Platform $Platform -Label 'next-core-roundtrip-2' -PlatformArguments @('DESIGNER','/F',$lab,'/DumpExternalDataProcessorOrReportToFiles',"$destination\second\$name.xml","$destination\rebuilt.epf")
        & $Python "$PSScriptRoot\verify_roundtrip.py" "$destination\first" "$destination\second" "$root\src\epf" "$destination\verification.json"
        if ($LASTEXITCODE -ne 0) {throw 'Различаются обратные выгрузки'}
        Write-Output $destination
    }
}
