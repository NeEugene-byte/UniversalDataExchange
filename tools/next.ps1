param(
    [Parameter(Mandatory)][ValidateSet('Build','Test','Concurrency','Open','Roundtrip','Regression','SchemaStress','CloseProbe')][string]$Action,
    [ValidateSet('Stage5Test','ConstantsTest','Stage4Test','Stage3Test','Stage2Test','MatchTest','Test')][string]$RegressionFrom='Stage5Test',
    [string]$Platform='C:\Program Files (x86)\1cv8t\8.3.27.2490\bin\1cv8t.exe',
    [string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe'
)
$ErrorActionPreference='Stop'
$env:PYTHONIOENCODING='utf-8'
$root=Split-Path $PSScriptRoot -Parent
$lab=Join-Path $root 'experiments\lab-stage4'
$name='Арт_ПроектОбменаДанными'
$destination=Join-Path $root 'build\next'
$invoke=Join-Path $PSScriptRoot 'Invoke-Platform.ps1'
New-Item -ItemType Directory -Path $destination -Force | Out-Null
switch ($Action) {
    Regression {
        $run=Join-Path $root ('evidence/next-core-suite-'+[guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $run | Out-Null
        $records=@()
        $checks=@('Stage5Test','ConstantsTest','Stage4Test','Stage3Test','Stage2Test','MatchTest','Test')
        $first=[Array]::IndexOf($checks,$RegressionFrom)
        foreach ($check in $checks[$first..($checks.Count-1)]) {
            Write-Output "Starting new core $check"
            try {
                & "$PSScriptRoot/next_core_regression.ps1" -Action $check -Platform $Platform | Tee-Object -FilePath (Join-Path $run "$check.txt")
                $records+=@{action=$check;passed=$true}
            } catch {
                $records+=@{action=$check;passed=$false;error=$_.Exception.Message}
                $records | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $run 'results.json') -Encoding utf8
                throw
            }
            $records | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $run 'results.json') -Encoding utf8
        }
        Write-Output $run
    }
    Build {
        & $Python "$PSScriptRoot\generate_next.py"
        if ($LASTEXITCODE -ne 0) {throw 'Ошибка независимой генерации'}
        & $invoke -Platform $Platform -Label 'next-build' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$root\src_next\epf\$name.xml","$destination\$name.epf")
        & $invoke -Platform $Platform -Label 'next-test-build' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$root\build\next-tests-src\${name}Тесты.xml","$destination\${name}Тесты.epf")
        & $invoke -Platform $Platform -Label 'next-close-build' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$root/build/next-close-src/${name}Закрытие.xml","$destination/${name}Закрытие.epf")
        Get-FileHash -LiteralPath "$destination\$name.epf","$destination\${name}Тесты.epf"
    }
    Test {
        & "$PSScriptRoot/next_core_regression.ps1" -Action Foundation -Platform $Platform
    }
    SchemaStress {
        & "$PSScriptRoot/next_core_regression.ps1" -Action SchemaStress -Platform $Platform
    }
    CloseProbe {
        & $invoke -Platform $Platform -Label 'next-close-probe-driver' -Interactive -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$destination/${name}Закрытие.epf")
    }
    Open {
        & $invoke -Platform $Platform -Label 'next-open' -Interactive -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$destination\$name.epf")
    }
    Concurrency {
        $caseId=[guid]::NewGuid().ToString()
        $run=Join-Path $root "evidence\next-lock-$caseId"
        New-Item -ItemType Directory -Path $run | Out-Null
        $holderLab=Join-Path $root 'experiments\lab-8.3.27.2490'
        $holderArgs=@('ENTERPRISE','/F',$holderLab,'/Execute',"$destination\${name}Тесты.epf",'/C',"lock|holder|$caseId",'/DisableStartupDialogs','/Out',"$run\holder-platform.log")
        $line=($holderArgs | ForEach-Object { if ($_ -match '^/' -or $_ -eq 'ENTERPRISE') {$_} else {'"'+$_+'"'} }) -join ' '
        $holder=Start-Process -FilePath $Platform -ArgumentList $line -WindowStyle Hidden -PassThru
        @{pid=$holder.Id;platform=$Platform;arguments=$holderArgs} | ConvertTo-Json | Set-Content -LiteralPath "$run\holder-command.json" -Encoding utf8
        $timer=[Diagnostics.Stopwatch]::StartNew()
        while (-not (Test-Path -LiteralPath "$run\ready.txt") -and $timer.Elapsed.TotalSeconds -lt 15) {Start-Sleep -Milliseconds 100}
        if (-not (Test-Path -LiteralPath "$run\ready.txt")) {throw "Нет сигнала держателя блокировки; PID=$($holder.Id)"}
        & $invoke -Platform $Platform -Label 'next-lock-contender' -TimeoutSeconds 30 -PlatformArguments @('ENTERPRISE','/F',$lab,'/Execute',"$destination\${name}Тесты.epf",'/C',"lock|contender|$caseId")
        $null=$holder.WaitForExit(15000)
        $result=Get-Content -LiteralPath "$run\holder.txt","$run\contender.txt" -Raw
        Write-Output $run
        Write-Output $result
        if ($result -match 'FAIL' -or ($result -join '') -notmatch 'LOCK_PROCESS\|PASS' -or ($result -join '') -notmatch 'CREATE_NEW_PROCESS\|PASS') {throw 'Межпроцессный эксперимент не пройден'}
    }
    Roundtrip {
        $run=Join-Path $destination ('roundtrip-'+[guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path "$run\first","$run\second" | Out-Null
        & $invoke -Platform $Platform -Label 'next-roundtrip-1' -PlatformArguments @('DESIGNER','/F',$lab,'/DumpExternalDataProcessorOrReportToFiles',"$run\first\$name.xml","$destination\$name.epf")
        & $invoke -Platform $Platform -Label 'next-roundtrip-build' -PlatformArguments @('DESIGNER','/F',$lab,'/LoadExternalDataProcessorOrReportFromFiles',"$run\first\$name.xml","$run\rebuilt.epf")
        & $invoke -Platform $Platform -Label 'next-roundtrip-2' -PlatformArguments @('DESIGNER','/F',$lab,'/DumpExternalDataProcessorOrReportToFiles',"$run\second\$name.xml","$run\rebuilt.epf")
        & $Python "$PSScriptRoot\verify_roundtrip.py" "$run\first" "$run\second" "$root\src_next\epf" "$run\verification.json"
        if ($LASTEXITCODE -ne 0) {throw 'Различаются обратные выгрузки'}
        Write-Output $run
    }
}
