# Proves that the release build is reproducible: the same source, built from two
# different folders, gives a byte-identical exe.
#
# The script copies the tracked files into two folders with different names, runs the
# documented publish in each (build flags come from Directory.Build.props), and
# compares the SHA-256 of the two exes.
#
# Usage:
#   pwsh -NoProfile -File scripts/check-reproducible-build.ps1
#
# Exit 0: the two exes are identical. Exit 1: they differ, or a build failed.
param(
    [string]$Root = (Split-Path -Parent $PSScriptRoot),
    [string]$Work = (Join-Path ([IO.Path]::GetTempPath()) ("repro-" + [guid]::NewGuid().ToString('N'))),
    [string[]]$PublishArgs = @(
        'src/WindowsMcp', '-c', 'Release', '-o', 'dist', '-r', 'win-x64', '--self-contained',
        '-p:PublishSingleFile=true', '-p:EnableCompressionInSingleFile=true', '-p:RestoreLockedMode=true')
)

$ErrorActionPreference = 'Stop'

function Build-Copy {
    param([string]$Name)
    $dest = Join-Path $Work $Name
    New-Item -ItemType Directory -Path $dest | Out-Null
    $files = git -C $Root ls-files
    if ($LASTEXITCODE -ne 0) { throw 'git ls-files failed' }
    foreach ($f in $files) {
        $target = Join-Path $dest $f
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $target) | Out-Null
        Copy-Item -LiteralPath (Join-Path $Root $f) -Destination $target
    }
    Push-Location $dest
    try {
        dotnet publish @PublishArgs | Out-Host
        if ($LASTEXITCODE -ne 0) { throw "publish failed in $Name" }
    }
    finally { Pop-Location }
    return (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $dest 'dist/WindowsMcp.exe')).Hash
}

try {
    $first = Build-Copy -Name 'first-folder'
    $second = Build-Copy -Name 'second'
    Write-Host "first : $first"
    Write-Host "second: $second"
    if ($first -ne $second) {
        [Console]::Error.WriteLine('FAIL: the two builds differ. The release build is not reproducible.')
        exit 1
    }
    Write-Host 'OK: the two builds are byte-identical.'
}
finally {
    if (Test-Path -LiteralPath $Work) { Remove-Item -LiteralPath $Work -Recurse -Force -ErrorAction SilentlyContinue }
}
