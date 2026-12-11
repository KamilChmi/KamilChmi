[CmdletBinding(SupportsShouldProcess=$true)]
param(
    [Parameter(Mandatory=$true)] [string] $VanillaResources,
    [string] $LabDirectory,
    [ValidateRange(1024,65535)] [int] $Port = 30272,
    [switch] $Lan
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
if (!$LabDirectory) {
    $homeDir = [Environment]::GetFolderPath('LocalApplicationData')
    if (!$homeDir) { throw 'Supply a new LabDirectory explicitly.' }
    $LabDirectory = Join-Path (Join-Path $homeDir 'WIZZARD-Physical-Labs') ('lab-' + [guid]::NewGuid().ToString('N').Substring(0,8))
}
$dest = [IO.Path]::GetFullPath($LabDirectory)
if (Test-Path -LiteralPath $dest) { throw 'The target already exists. Use a new directory; no existing lab is overwritten.' }
$project = Split-Path -Parent $PSScriptRoot
$demo = Join-Path $project 'resources/wizzard_interaction'
$helper = Join-Path $project 'examples/wizzard_lab_spawn'
$template = Join-Path $project 'examples/server.example.cfg'
$launcher = Join-Path $PSScriptRoot 'Start-Isolated-Lab.ps1'
foreach ($file in @((Join-Path $demo 'fxmanifest.lua'),(Join-Path $helper 'fxmanifest.lua'),$template,$launcher)) {
    if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Required sample file missing: $file" }
}
$stock = (Resolve-Path -LiteralPath $VanillaResources).ProviderPath
if (!(Test-Path -LiteralPath $stock -PathType Container)) { throw 'VanillaResources must be a directory.' }
$required = @{}
foreach ($name in @('sessionmanager','spawnmanager')) {
    $exact = @(Get-ChildItem -LiteralPath $stock -Directory -Recurse -Filter $name | Where-Object {
        $_.Name -eq $name -and ((Test-Path -LiteralPath (Join-Path $_.FullName 'fxmanifest.lua') -PathType Leaf) -or
                               (Test-Path -LiteralPath (Join-Path $_.FullName '__resource.lua') -PathType Leaf))
    })
    if ($exact.Count -ne 1) { throw "Provide a clean FiveM server-data resources folder containing one $name." }
    $required[$name] = $exact[0].FullName
}
$bind = if ($Lan) { '0.0.0.0' } else { '127.0.0.1' }
if (!$PSCmdlet.ShouldProcess($dest, "Create isolated FiveM lab on ${bind}:$Port")) { return }
$resources = Join-Path $dest 'resources'
New-Item -ItemType Directory -Path $resources -ErrorAction Stop | Out-Null
foreach ($name in $required.Keys) { Copy-Item -LiteralPath $required[$name] -Destination (Join-Path $resources $name) -Recurse -ErrorAction Stop }
Copy-Item -LiteralPath $demo -Destination (Join-Path $resources 'wizzard_interaction') -Recurse -ErrorAction Stop
Copy-Item -LiteralPath $helper -Destination (Join-Path $resources 'wizzard_lab_spawn') -Recurse -ErrorAction Stop
Copy-Item -LiteralPath $launcher -Destination (Join-Path $dest 'Start-Isolated-Lab.ps1') -ErrorAction Stop
$utf8 = New-Object Text.UTF8Encoding($false)
$cfg = (Get-Content -LiteralPath $template -Raw).Replace('__BIND__',$bind).Replace('__PORT__',[string]$Port)
[IO.File]::WriteAllText((Join-Path $dest 'server.cfg'), $cfg, $utf8)
[IO.File]::WriteAllText((Join-Path $dest 'server.local.cfg'), "# Set your own Cfx Portal key locally: sv_licenseKey then the quoted key.", $utf8)
[IO.File]::WriteAllText((Join-Path $dest '.wizzard-physical-lab'), 'WPI private lab v1.0.0', $utf8)
Write-Host "Lab staged: $dest"
Write-Host "Edit server.local.cfg locally, then run Start-Isolated-Lab.ps1 with -FxServerExe."
if ($Lan) { Write-Host 'LAN is enabled. Keep the port local; do not port forward or publish this lab.' }
