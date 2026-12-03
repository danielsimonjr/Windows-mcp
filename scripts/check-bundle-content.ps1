# Checks that the committed bundle matches the source it was recorded from.
#
# The manifest (bundle/WindowsMcp.manifest.json) records the SHA-256 of the bundle
# and the SHA-256 of every source input at the time the bundle was recorded. This
# script recomputes both from the tree and fails when either differs.
#
# What a pass proves: the bundle file is the one the manifest names, and the
# source inputs are the ones the manifest names. What a pass does NOT prove: that
# the bundle was built from those inputs. The build is byte-reproducible only with the
# pinned SDK; scripts/check-reproducible-build.ps1 proves it for one SDK.
#
# Usage:
#   pwsh -NoProfile -File scripts/check-bundle-content.ps1           # check (CI)
#   pwsh -NoProfile -File scripts/check-bundle-content.ps1 -Write    # record after a build
#
# -Write refuses to record changed inputs while the bundle file is unchanged.
# Limit: the check cannot tell a rebuilt bundle from any other changed file.
#
# Exit 0: the bundle and the inputs match the manifest (or -Write recorded them).
# Exit 1: a mismatch, a refused -Write, a missing manifest or a missing input.
param(
    [string]$Root = (Split-Path -Parent $PSScriptRoot),
    [string]$Bundle = 'bundle/WindowsMcp.exe',
    [string]$Manifest = 'bundle/WindowsMcp.manifest.json',
    [switch]$Write
)

# One default list of inputs, in one place. The exe depends on these files only.
$InputDirs = @('src')
$InputFiles = @('Directory.Build.props', 'global.json')
$ExcludedDirs = '(^|/)(bin|obj)/'

$ErrorActionPreference = 'Stop'
$latin1 = [Text.Encoding]::GetEncoding(28591)
$rebuildHint = "Build the bundle with the documented publish, copy it to $Bundle, then run: pwsh -NoProfile -File scripts/check-bundle-content.ps1 -Write"

function Stop-Check {
    param([string]$Message)
    [Console]::Error.WriteLine("FAIL: $Message")
    exit 1
}

function Get-Sha256Text {
    param([byte[]]$Bytes)
    $sha = [Security.Cryptography.SHA256]::Create()
    try {
        return ([BitConverter]::ToString($sha.ComputeHash($Bytes)) -replace '-', '').ToLowerInvariant()
    }
    finally { $sha.Dispose() }
}

# Hash of one source file. CRLF is read as LF, so a checkout with CRLF line
# endings gives the same hash as the LF checkout the manifest was written from.
function Get-InputSha256 {
    param([string]$Path)
    $text = $latin1.GetString([IO.File]::ReadAllBytes($Path)).Replace("`r`n", "`n")
    return Get-Sha256Text -Bytes $latin1.GetBytes($text)
}

# Map of relative path (forward slashes) to SHA-256, sorted by ordinal path order.
function Get-InputRecord {
    $found = @{}
    $prefix = $Root.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar
    foreach ($dir in $InputDirs) {
        $base = Join-Path $Root $dir
        if (-not (Test-Path -LiteralPath $base -PathType Container)) { Stop-Check "input folder missing: $dir" }
        Get-ChildItem -LiteralPath $base -Recurse -File -Force | ForEach-Object {
            $rel = $_.FullName.Substring($prefix.Length).Replace('\', '/')
            if ($rel -notmatch $ExcludedDirs) { $found[$rel] = $_.FullName }
        }
    }
    foreach ($file in $InputFiles) {
        $full = Join-Path $Root $file
        if (-not (Test-Path -LiteralPath $full -PathType Leaf)) { Stop-Check "input file missing: $file" }
        $found[$file] = $full
    }
    $keys = [string[]]$found.Keys
    [Array]::Sort($keys, [StringComparer]::Ordinal)
    $record = [ordered]@{}
    foreach ($key in $keys) { $record[$key] = Get-InputSha256 -Path $found[$key] }
    return $record
}

# One digest over the whole record, in the sha256sum line format.
function Get-RecordSha256 {
    param($Record)
    $lines = foreach ($key in $Record.Keys) { "$($Record[$key])  $key`n" }
    return Get-Sha256Text -Bytes $latin1.GetBytes(-join $lines)
}

$bundlePath = Join-Path $Root $Bundle
$manifestPath = Join-Path $Root $Manifest
if (-not (Test-Path -LiteralPath $bundlePath -PathType Leaf)) { Stop-Check "bundle missing: $Bundle" }

$record = Get-InputRecord
$recordSha = Get-RecordSha256 -Record $record
$bundleSha = Get-Sha256Text -Bytes ([IO.File]::ReadAllBytes($bundlePath))

if ($Write) {
    # Refuse to record a source change against the same bundle file. The bundle must be rebuilt first.
    if (Test-Path -LiteralPath $manifestPath -PathType Leaf) {
        $prior = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
        if ($prior.inputsSha256 -ne $recordSha -and $prior.bundleSha256 -eq $bundleSha) {
            Stop-Check "the source changed but the bundle is the same file ($bundleSha). Rebuild the bundle first, then run -Write."
        }
    }
    $manifestObj = [ordered]@{
        bundle       = $Bundle.Replace('\', '/')
        bundleSha256 = $bundleSha
        inputsSha256 = $recordSha
        inputs       = $record
    }
    $json = $manifestObj | ConvertTo-Json -Depth 4
    [IO.File]::WriteAllText($manifestPath, $json + "`n", (New-Object Text.UTF8Encoding($false)))
    Write-Output "recorded: $Manifest (bundle $bundleSha, $($record.Count) inputs, inputs $recordSha)"
    exit 0
}

if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf)) { Stop-Check "manifest missing: $Manifest. $rebuildHint" }
$saved = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json

if ($saved.bundleSha256 -ne $bundleSha) {
    Stop-Check "$Bundle differs from the recorded bundle (recorded $($saved.bundleSha256), found $bundleSha). $rebuildHint"
}

if ($saved.inputsSha256 -ne $recordSha) {
    $savedInputs = @{}
    foreach ($p in $saved.inputs.PSObject.Properties) { $savedInputs[$p.Name] = [string]$p.Value }
    $changed = @(); $added = @(); $removed = @()
    foreach ($key in $record.Keys) {
        if (-not $savedInputs.ContainsKey($key)) { $added += $key }
        elseif ($savedInputs[$key] -ne $record[$key]) { $changed += $key }
    }
    foreach ($key in $savedInputs.Keys) { if (-not $record.Contains($key)) { $removed += $key } }
    $detail = @()
    if ($changed) { $detail += "changed: $($changed -join ', ')" }
    if ($added) { $detail += "added: $($added -join ', ')" }
    if ($removed) { $detail += "removed: $($removed -join ', ')" }
    Stop-Check "source inputs differ from the recorded bundle ($($detail -join '; ')). The bundle is stale. $rebuildHint"
}

Write-Output "bundle content: $Bundle matches the recorded build ($($record.Count) inputs, bundle $bundleSha)"
exit 0
