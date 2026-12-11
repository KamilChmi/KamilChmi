[CmdletBinding()]
param([Parameter(Mandatory=$true)] [string] $FxServerExe)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$marker = Join-Path $root '.wizzard-physical-lab'
if (!(Test-Path -LiteralPath $marker -PathType Leaf)) {
    throw 'Run this script from a newly prepared WIZZARD lab, not a production server.'
}
$localCfg = Join-Path $root 'server.local.cfg'
if (!(Test-Path -LiteralPath $localCfg -PathType Leaf)) { throw 'Missing server.local.cfg in isolated lab.' }
if (!(Get-Content -LiteralPath $localCfg | Where-Object { $_ -match '^\s*sv_licenseKey\s+"[^"]+"\s*$' } | Select-Object -First 1)) {
    throw 'Add sv_licenseKey with your quoted Cfx Portal key to server.local.cfg. The script does not read it aloud or print it.'
}
$exe = Get-Item -LiteralPath $FxServerExe -ErrorAction Stop
if ($exe.PSIsContainer -or $exe.Name -ine 'FXServer.exe') { throw 'Choose the existing official Windows FXServer.exe.' }
Push-Location -LiteralPath $root
try {
    & $exe.FullName '+exec' 'server.cfg'
    if ($LASTEXITCODE -ne 0) { throw "FXServer exited ($LASTEXITCODE)." }
}
finally { Pop-Location }
