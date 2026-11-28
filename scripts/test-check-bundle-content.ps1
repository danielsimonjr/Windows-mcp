# Tests for scripts/check-bundle-content.ps1.
#
# Each case copies the source tree, the bundle and the manifest into a temporary
# folder, changes the copy, and runs the check against that copy. The real tree
# is read only. Run it with both hosts:
#   powershell -NoProfile -File scripts/test-check-bundle-content.ps1
#   pwsh -NoProfile -File scripts/test-check-bundle-content.ps1
# Exit 0: every case behaves as expected. Exit 1: at least one case does not.
param(
    [string]$Check = (Join-Path $PSScriptRoot 'check-bundle-content.ps1')
)

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$host_exe = (Get-Process -Id $PID).Path
$work = Join-Path ([IO.Path]::GetTempPath()) ('bundle-check-test-' + [guid]::NewGuid().ToString('N'))
$script:passed = 0
$script:failed = 0

function Copy-Tree {
    param([string]$Name)
    $dst = Join-Path $work $Name
    $items = @('src', 'bundle', 'scripts')
    foreach ($item in $items) {
        $from = Join-Path $repo $item
        Get-ChildItem -LiteralPath $from -Recurse -File -Force |
            Where-Object { ($_.FullName.Substring($repo.Length + 1) -replace '\\', '/') -notmatch '(^|/)(bin|obj)/' } |
            ForEach-Object {
                $rel = $_.FullName.Substring($repo.Length + 1)
                $target = Join-Path $dst $rel
                New-Item -ItemType Directory -Force -Path (Split-Path -Parent $target) | Out-Null
                Copy-Item -LiteralPath $_.FullName -Destination $target
            }
    }
    foreach ($file in @('Directory.Build.props', 'global.json')) {
        New-Item -ItemType Directory -Force -Path $dst | Out-Null
        Copy-Item -LiteralPath (Join-Path $repo $file) -Destination (Join-Path $dst $file)
    }
    return $dst
}

function Invoke-Check {
    param([string]$Root, [switch]$Write)
    # Windows PowerShell turns native stderr into error records. Lift Stop for the call only.
    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    $mode = @(); if ($Write) { $mode = @('-Write') }
    try { $output = & $host_exe -NoProfile -File $Check -Root $Root @mode 2>&1 | Out-String }
    finally { $ErrorActionPreference = $previous }
    return [pscustomobject]@{ Code = $LASTEXITCODE; Output = $output.Trim() }
}

function Assert-Case {
    param([string]$Name, [int]$ExpectCode, [string]$ExpectText, $Result)
    $ok = ($Result.Code -eq $ExpectCode)
    if ($ok -and $ExpectText) { $ok = $Result.Output -match [regex]::Escape($ExpectText) }
    if ($ok) {
        $script:passed++
        Write-Output "PASS: $Name (exit $($Result.Code))"
    } else {
        $script:failed++
        Write-Output "FAIL: $Name (expected exit $ExpectCode, got $($Result.Code))"
        Write-Output "      output: $($Result.Output)"
    }
}

function Add-OneByte {
    param([string]$Path)
    $bytes = [IO.File]::ReadAllBytes($Path)
    $extended = New-Object byte[] ($bytes.Length + 1)
    [Array]::Copy($bytes, $extended, $bytes.Length)
    $extended[$bytes.Length] = 0x20
    [IO.File]::WriteAllBytes($Path, $extended)
}

try {
    New-Item -ItemType Directory -Force -Path $work | Out-Null

    # Case 1: the untouched copy matches its recorded manifest.
    $clean = Copy-Tree 'clean'
    Assert-Case 'clean tree passes' 0 '' (Invoke-Check $clean)

    # Case 2: CRLF line endings are not a change of content.
    $crlf = Copy-Tree 'crlf'
    Get-ChildItem -LiteralPath (Join-Path $crlf 'src') -Recurse -Filter *.cs | ForEach-Object {
        $text = [IO.File]::ReadAllText($_.FullName)
        $text = $text -replace "(?<!`r)`n", "`r`n"
        [IO.File]::WriteAllText($_.FullName, $text, (New-Object Text.UTF8Encoding($false)))
    }
    Assert-Case 'CRLF copy of the sources passes' 0 '' (Invoke-Check $crlf)

    # Case 3: one byte added to a source file makes the bundle stale.
    $src = Copy-Tree 'src-byte'
    $cs = Get-ChildItem -LiteralPath (Join-Path $src 'src') -Recurse -Filter Program.cs | Select-Object -First 1
    Add-OneByte $cs.FullName
    Assert-Case 'one byte added to a .cs file fails' 1 'Program.cs' (Invoke-Check $src)

    # Case 4: a new source file makes the bundle stale.
    $added = Copy-Tree 'src-added'
    Set-Content -LiteralPath (Join-Path $added 'src/WindowsMcp/Extra.cs') -Value 'class Extra { }'
    Assert-Case 'added source file fails' 1 'Extra.cs' (Invoke-Check $added)

    # Case 5: one byte changed in the bundle makes the bundle differ from the record.
    $exe = Copy-Tree 'exe-byte'
    $path = Join-Path $exe 'bundle/WindowsMcp.exe'
    $bytes = [IO.File]::ReadAllBytes($path)
    $bytes[1000] = [byte]($bytes[1000] -bxor 1)
    [IO.File]::WriteAllBytes($path, $bytes)
    Assert-Case 'one byte changed in the bundle fails' 1 'WindowsMcp.exe' (Invoke-Check $exe)

    # Case 6: a missing manifest fails and names the fix.
    $nomanifest = Copy-Tree 'no-manifest'
    Remove-Item -LiteralPath (Join-Path $nomanifest 'bundle/WindowsMcp.manifest.json')
    Assert-Case 'missing manifest fails' 1 '-Write' (Invoke-Check $nomanifest)

    # Case 7: -Write refuses a source change when the bundle is the same file.
    $stale = Copy-Tree 'write-stale'
    $stalecs = Get-ChildItem -LiteralPath (Join-Path $stale 'src') -Recurse -Filter Program.cs | Select-Object -First 1
    Add-OneByte $stalecs.FullName
    $before = Get-Content -LiteralPath (Join-Path $stale 'bundle/WindowsMcp.manifest.json') -Raw
    Assert-Case '-Write refuses a source change with the same bundle' 1 'rebuild' (Invoke-Check $stale -Write)
    $after = Get-Content -LiteralPath (Join-Path $stale 'bundle/WindowsMcp.manifest.json') -Raw
    if ($before -eq $after) { $script:passed++; Write-Output 'PASS: refused -Write leaves the manifest unchanged' }
    else { $script:failed++; Write-Output 'FAIL: refused -Write changed the manifest' }

    # Case 8: -Write records a source change once the bundle changed too.
    $rebuilt = Copy-Tree 'write-rebuilt'
    $rcs = Get-ChildItem -LiteralPath (Join-Path $rebuilt 'src') -Recurse -Filter Program.cs | Select-Object -First 1
    Add-OneByte $rcs.FullName
    $rexe = Join-Path $rebuilt 'bundle/WindowsMcp.exe'
    $rbytes = [IO.File]::ReadAllBytes($rexe)
    $rbytes[1000] = [byte]($rbytes[1000] -bxor 1)
    [IO.File]::WriteAllBytes($rexe, $rbytes)
    Assert-Case '-Write records a source and bundle change' 0 'recorded' (Invoke-Check $rebuilt -Write)
    Assert-Case 'check passes after a recorded rebuild' 0 '' (Invoke-Check $rebuilt)

    # Case 9: -Write with nothing changed is allowed and idempotent.
    $idem = Copy-Tree 'write-idempotent'
    Assert-Case '-Write with no change is allowed' 0 'recorded' (Invoke-Check $idem -Write)

    # Case 10: first record with no manifest is allowed.
    $first = Copy-Tree 'write-first'
    Remove-Item -LiteralPath (Join-Path $first 'bundle/WindowsMcp.manifest.json')
    Assert-Case 'first -Write with no manifest is allowed' 0 'recorded' (Invoke-Check $first -Write)
}
finally {
    if (Test-Path -LiteralPath $work) { Remove-Item -LiteralPath $work -Recurse -Force }
}

Write-Output "bundle check tests: $script:passed passed, $script:failed failed"
if ($script:failed -gt 0) { exit 1 }
exit 0
