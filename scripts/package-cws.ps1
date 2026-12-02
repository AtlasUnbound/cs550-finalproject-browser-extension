<#
.SYNOPSIS
    Packages PrintShield into a clean ZIP archive ready for Chrome Web Store upload.
#>
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$manifestPath = Join-Path $repoRoot 'manifest.json'

if (-not (Test-Path $manifestPath)) {
    throw "manifest.json not found at $manifestPath"
}

$manifest = Get-Content -Path $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json

# 1. Validate Manifest V3 and Chrome Web Store field constraints
if ($manifest.manifest_version -ne 3) {
    throw "manifest_version must be 3 (found $($manifest.manifest_version))"
}
if ($manifest.name.Length -gt 75) {
    throw "manifest.name exceeds 75 chars ($($manifest.name.Length))"
}
if ($manifest.description.Length -gt 132) {
    throw "manifest.description exceeds 132 chars ($($manifest.description.Length))"
}

# 2. Verify all files referenced in manifest.json exist
$referencedPaths = @()
if ($manifest.action.default_popup) { $referencedPaths += $manifest.action.default_popup }
if ($manifest.background.service_worker) { $referencedPaths += $manifest.background.service_worker }
if ($manifest.icons) {
    $manifest.icons.PSObject.Properties | ForEach-Object { $referencedPaths += $_.Value }
}
if ($manifest.action.default_icon) {
    $manifest.action.default_icon.PSObject.Properties | ForEach-Object { $referencedPaths += $_.Value }
}
if ($manifest.content_scripts) {
    foreach ($cs in $manifest.content_scripts) {
        if ($cs.js) { $referencedPaths += $cs.js }
        if ($cs.css) { $referencedPaths += $cs.css }
    }
}

foreach ($relPath in ($referencedPaths | Select-Object -Unique)) {
    $fullPath = Join-Path $repoRoot $relPath
    if (-not (Test-Path $fullPath)) {
        throw "Missing file referenced in manifest.json: $relPath"
    }
}

# 3. Stage only runtime extension directories/files
$version = $manifest.version
$zipName = "printshield-v$version.zip"
$zipPath = Join-Path $repoRoot $zipName
$stagingDir = Join-Path ([System.IO.Path]::GetTempPath()) ("printshield-cws-" + [guid]::NewGuid().ToString('N'))

New-Item -ItemType Directory -Force -Path $stagingDir | Out-Null

try {
    $runtimeItems = @('manifest.json', 'background', 'content', 'popup', 'sandbox', 'icons')
    foreach ($item in $runtimeItems) {
        $src = Join-Path $repoRoot $item
        if (-not (Test-Path $src)) {
            throw "Required runtime path missing: $item"
        }
        Copy-Item -Path $src -Destination (Join-Path $stagingDir $item) -Recurse -Force
    }

    if (Test-Path $zipPath) {
        Remove-Item -Path $zipPath -Force
    }

    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [System.IO.Compression.ZipFile]::CreateFromDirectory(
        $stagingDir,
        $zipPath,
        [System.IO.Compression.CompressionLevel]::Optimal,
        $false
    )

    $zipInfo = Get-Item $zipPath
    $sizeKB = [Math]::Round($zipInfo.Length / 1KB, 2)
    $stagedFiles = (Get-ChildItem -Path $stagingDir -Recurse -File).Count

    Write-Output "Packaged: $zipPath ($sizeKB KB, $stagedFiles files)"
}
finally {
    if (Test-Path $stagingDir) {
        Remove-Item -Path $stagingDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
