# Stitch CLI batch: 42 stage WebP -> app/assets/stages/
# Fallback: dart run tool/generate_stage_assets.dart (procedural, no API)

param(
    [int]$BatchSize = 7,
    [string]$ExportDir = "docs/design/stitch-export/stages",
    [switch]$ProceduralOnly
)

$ErrorActionPreference = "Stop"
$projectRoot = Split-Path $PSScriptRoot -Parent
$appDir = Join-Path $projectRoot "app"
$appStages = Join-Path $appDir "assets/stages"
New-Item -ItemType Directory -Force -Path (Join-Path $projectRoot $ExportDir), $appStages | Out-Null

if ($ProceduralOnly) {
    Push-Location $appDir
    dart run tool/generate_stage_assets.dart
    Pop-Location
    Write-Host "Procedural 42 stages written to $appStages"
    exit 0
}

Write-Host "1) Procedural baseline (always runs)..."
Push-Location $appDir
dart run tool/generate_stage_assets.dart
Pop-Location

Write-Host "2) Stitch CLI batches (optional, requires stitch-design-cli + API key)..."
for ($start = 0; $start -lt 42; $start += $BatchSize) {
    $end = [Math]::Min($start + $BatchSize - 1, 41)
    $p = [Math]::Round($start / 41, 3)
    $fill = [Math]::Round((1 - $p) * 100)
    Write-Host "  indices $start..$end toxin~${fill}%"
    # stitch-design-cli screen generate --prompt "..." --out $ExportDir
}

Write-Host "Copy Stitch exports to $appStages as stage_NN.webp when available."
Write-Host "SSOT anchors: docs/design/stitch-screens.json f2ToxinDrain.heroes"
