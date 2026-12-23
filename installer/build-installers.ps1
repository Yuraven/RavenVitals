#Requires -Version 5.1
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$ExePath,
    [string]$OutDir = (Join-Path $PSScriptRoot 'out'),
    [string]$Wix = 'wix',
    [string]$Version = '1.0.2'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$exe = (Resolve-Path -LiteralPath $ExePath).Path
$out = $OutDir
$icon = Join-Path $repoRoot 'icon.ico'
$licenseRtf = Join-Path $PSScriptRoot 'GPL-3.0.rtf'
$msi = Join-Path $out 'RavenVitals.msi'
$setup = Join-Path $out 'RavenVitals-Setup.exe'

$required = @(
    $exe,
    (Join-Path $repoRoot 'README.md'),
    (Join-Path $repoRoot 'PROVENANCE.md'),
    (Join-Path $repoRoot 'RELEASE_NOTES.md'),
    (Join-Path $repoRoot 'LICENSE'),
    $icon,
    $licenseRtf
)
foreach ($path in $required) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Missing installer input: $path"
    }
}

$fileVersion = [Diagnostics.FileVersionInfo]::GetVersionInfo($exe).FileVersion
if ($fileVersion -notlike "$Version*") {
    throw "The executable is version $fileVersion, not $Version."
}

New-Item -ItemType Directory -Path $out -Force | Out-Null

$extensionVersion = '6.0.2'
foreach ($extension in @(
    "WixToolset.UI.wixext/$extensionVersion",
    "WixToolset.BootstrapperApplications.wixext/$extensionVersion"
)) {
    & $Wix extension add $extension
    if ($LASTEXITCODE -ne 0) {
        throw "Failed to add the WiX extension $extension."
    }
}

& $Wix build (Join-Path $PSScriptRoot 'RavenVitals.wxs') `
    -arch x64 `
    -ext WixToolset.UI.wixext `
    -pdbtype none `
    -d "Version=$Version" `
    -d "ExePath=$exe" `
    -d "RepoRoot=$repoRoot" `
    -d "IconPath=$icon" `
    -d "LicenseRtf=$licenseRtf" `
    -o $msi
if ($LASTEXITCODE -ne 0) {
    throw 'The MSI build failed.'
}

& $Wix build (Join-Path $PSScriptRoot 'RavenVitals.Bundle.wxs') `
    -arch x64 `
    -ext WixToolset.BootstrapperApplications.wixext `
    -pdbtype none `
    -d "Version=$Version" `
    -d "MsiPath=$msi" `
    -d "IconPath=$icon" `
    -d "LicenseRtf=$licenseRtf" `
    -o $setup
if ($LASTEXITCODE -ne 0) {
    throw 'The setup EXE build failed.'
}

foreach ($artifact in @($msi, $setup)) {
    $hash = (Get-FileHash -LiteralPath $artifact -Algorithm SHA256).Hash
    Write-Host ("$artifact`n  SHA-256: $hash")
}
