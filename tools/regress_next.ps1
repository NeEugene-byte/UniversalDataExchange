param([ValidateSet('Old')][string]$Product='Old')
$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$run=Join-Path $root ('evidence\next-regression-'+[guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $run | Out-Null
$records=@()
foreach ($action in @('Stage5Test','ConstantsTest','Stage4Test','Stage3Test','Stage2Test','MatchTest','Test','Roundtrip')) {
    Write-Output "Starting 0.8.0 $action"
    $started=(Get-Date).ToString('o')
    try {
        $output=@(& "$PSScriptRoot\product.ps1" -Action $action)
        $output | Set-Content -LiteralPath (Join-Path $run "$action.txt") -Encoding utf8
        $records+=@{product='0.8.0';action=$action;passed=$true;started=$started;finished=(Get-Date).ToString('o')}
        Write-Output "Completed 0.8.0 $action"
    } catch {
        $_ | Out-String | Set-Content -LiteralPath (Join-Path $run "$action-error.txt") -Encoding utf8
        $records+=@{product='0.8.0';action=$action;passed=$false;error=$_.Exception.Message;started=$started;finished=(Get-Date).ToString('o')}
        $records | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Join-Path $run 'results.json') -Encoding utf8
        throw
    }
    $records | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Join-Path $run 'results.json') -Encoding utf8
}
Write-Output $run
