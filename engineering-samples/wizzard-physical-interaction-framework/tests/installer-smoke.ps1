# Synthetic filesystem fixture only. Does not launch FXServer or contain a license key.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$scenario = Join-Path ([IO.Path]::GetTempPath()) ('wpi-install-test-' + [guid]::NewGuid().ToString('N'))
function Check([bool] $Condition, [string] $Label) {
    if (!$Condition) { throw "FAILED: $Label" }
    Write-Output "PASS $Label"
}
try {
    foreach ($file in (Get-ChildItem -LiteralPath (Join-Path $root 'scripts') -File -Filter '*.ps1')) {
        $tokens = $null; $errors = $null
        $null = [System.Management.Automation.Language.Parser]::ParseFile($file.FullName, [ref]$tokens, [ref]$errors)
        Check ($errors.Count -eq 0) ('syntax ' + $file.Name)
    }
    $stock = Join-Path $scenario 'stock'
    foreach ($name in @('sessionmanager','spawnmanager')) {
        $fixture = Join-Path $stock ('[system]/' + $name)
        $null = [IO.Directory]::CreateDirectory($fixture)
        [IO.File]::WriteAllText((Join-Path $fixture 'fxmanifest.lua'), '-- synthetic fixture')
    }
    $dest = Join-Path $scenario 'test lab'
    $dry = Join-Path $scenario 'dry-run'
    $install = Join-Path $root 'scripts/Install-Isolated-Lab.ps1'
    & $install -VanillaResources $stock -LabDirectory $dry -WhatIf
    Check (!(Test-Path -LiteralPath $dry)) 'WhatIf writes nothing'
    & $install -VanillaResources $stock -LabDirectory $dest
    Check (Test-Path -LiteralPath (Join-Path $dest 'resources/wizzard_interaction/fxmanifest.lua')) 'stages complete resource'
    Check (Test-Path -LiteralPath (Join-Path $dest 'resources/wizzard_lab_spawn/spawn.lua')) 'stages optional lab spawn'
    $cfg = Get-Content -LiteralPath (Join-Path $dest 'server.cfg') -Raw
    Check ($cfg.Contains('127.0.0.1:30272')) 'loopback default'
    Check ($cfg.Contains('set onesync on')) 'isolated configuration enables OneSync'
    $blocked = $false
    try { & $install -VanillaResources $stock -LabDirectory $dest } catch { $blocked = $_.Exception.Message -like '*already exists*' }
    Check $blocked 'rejects existing destination'
    $launch = Join-Path $dest 'Start-Isolated-Lab.ps1'
    $blocked = $false
    try { & $launch -FxServerExe 'not-present/FXServer.exe' } catch { $blocked = $_.Exception.Message -like '*sv_licenseKey*' }
    Check $blocked 'missing registration key blocks launch before process execution'
    $lan = Join-Path $scenario 'lan'
    & $install -VanillaResources $stock -LabDirectory $lan -Lan -Port 30273
    $lanCfg = Get-Content -LiteralPath (Join-Path $lan 'server.cfg') -Raw
    Check ($lanCfg.Contains('0.0.0.0:30273')) 'explicit LAN and port only'
    Check ((Get-Content -LiteralPath (Join-Path $dest 'server.cfg') -Raw) -eq $cfg) 'first lab unchanged'
}
finally {
    if (Test-Path -LiteralPath $scenario) { Remove-Item -LiteralPath $scenario -Recurse -Force }
}
