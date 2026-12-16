param([string]$Python='C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe')
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$out="$root/evidence/background046/benchmark"
$env:PYTHONIOENCODING='utf-8'
& $Python "$PSScriptRoot/verify_registrar_no_forms.py" "$out/routes.json" "$root/build/registrar-config-background046-bench-01/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl" Прогнать045
if($LASTEXITCODE -ne 0) {throw 'Непроверенный маршрут замеров'}
$newSha=(Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДанными.epf").Hash.ToLowerInvariant()
@{baseline=(Get-FileHash -LiteralPath "$root/releases/preparation-045-20261216-01/UDE-Next.epf").Hash.ToLowerInvariant();current=$newSha;driver=(Get-FileHash -LiteralPath "$root/build/registrar-config-background046-bench-01/CommonModules/Арт_ПрограммныеПроверки/Ext/Module.bsl").Hash.ToLowerInvariant();formsOpened=$false;otherPlatformProcessesAtStart=@(Get-Process -Name 1cv8t,1cv8 -ErrorAction SilentlyContinue).Count;scope='synchronous native core; 200 documents x 4 rows + literal virtual query; batch 50; no UI; not BSP timing'} | ConvertTo-Json | Set-Content -LiteralPath "$out/binary.json" -Encoding utf8
foreach($trial in 1..3) {
    $modes=if($trial % 2 -eq 1) {@('baselineprofile045','profile045')} else {@('profile045','baselineprofile045')}
    foreach($mode in $modes) {
        $started=Get-Date
        & "$PSScriptRoot/Invoke-Platform.ps1" -Label "stage53-background046-bench-$mode-$trial" -MeasureMemory -TimeoutSeconds 180 -PlatformArguments @('ENTERPRISE','/F',"$root/experiments/lab-background046-bench-01",'/C',$mode)
        $protocol="$out/$mode.txt"
        if((Get-Item -LiteralPath $protocol).LastWriteTime -lt $started) {throw 'Нет свежего протокола'}
        $text=Get-Content -LiteralPath $protocol -Raw
        if($text -match 'END\|FAIL' -or $text -notmatch "END\|PASS\|$mode" -or $text -notmatch 'BENCH045\|200\|50\|1\|[0-9]+\|[0-9]+\|201') {throw "Сравнительный прогон не завершён: $protocol"}
        Copy-Item -LiteralPath $protocol -Destination "$out/$mode-trial$trial.txt"
        if((Get-FileHash -LiteralPath "$root/build/next/Арт_ПроектОбменаДанными.epf").Hash.ToLowerInvariant() -ne $newSha) {throw 'Бинарник изменился во время замеров'}
    }
}
& $Python "$PSScriptRoot/summarize_background046_benchmark.py"
if($LASTEXITCODE -ne 0) {throw 'Ошибка анализа замеров'}
