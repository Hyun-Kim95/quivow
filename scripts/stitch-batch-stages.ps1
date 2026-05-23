# Stitch CLI batch: 42 stage WebP assets → app/assets/stages/
# Requires: stitch-design-cli, API key in ~/.cursor/mcp.json (do not commit)
# SSOT: docs/design/stitch-screens.json f2ToxinDrain.heroes

param(
    [int]$BatchSize = 7,
    [string]$ExportDir = "docs/design/stitch-export/stages"
)

$ErrorActionPreference = "Stop"
$projectRoot = Split-Path $PSScriptRoot -Parent

$appStages = Join-Path $projectRoot "app/assets/stages"
New-Item -ItemType Directory -Force -Path $ExportDir, $appStages | Out-Null

Write-Host "Stitch batch: generate 42 stages (batch size $BatchSize)"
Write-Host "Export: $ExportDir -> $appStages"
Write-Host "After export, normalize to stage_00.webp .. stage_41.webp and run:"
Write-Host "  dart run tool/create_stage_placeholders.dart  # only if placeholders needed"

for ($start = 0; $start -lt 42; $start += $BatchSize) {
    $end = [Math]::Min($start + $BatchSize - 1, 41)
    $p = [Math]::Round($start / 41, 3)
    Write-Host "Batch indices $start..$end (progress ~$p)"
    # Example (uncomment when stitch-design-cli is on PATH):
    # stitch-design-cli screen generate --prompt "..." --out $ExportDir
}

Write-Host "Done (template). Copy WebP files to $appStages with stage_NN.webp naming."
