param(
    [switch]$Codex,
    [switch]$Claude,
    [switch]$Pi
)

$ErrorActionPreference = 'Stop'
$skillRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$targets = @()
if ($Codex) { $targets += (Join-Path $HOME '.codex\skills\android-emulator-app-control') }
if ($Claude) { $targets += (Join-Path $HOME '.claude\skills\android-emulator-app-control') }
if ($Pi) { $targets += (Join-Path $HOME '.pi\agent\skills\android-emulator-app-control') }
if ($targets.Count -eq 0) {
    $targets = @(
        (Join-Path $HOME '.codex\skills\android-emulator-app-control'),
        (Join-Path $HOME '.claude\skills\android-emulator-app-control'),
        (Join-Path $HOME '.pi\agent\skills\android-emulator-app-control')
    )
}

foreach ($target in $targets) {
    New-Item -ItemType Directory -Force $target | Out-Null
    Get-ChildItem -Force $skillRoot | Where-Object { $_.Name -ne '.git' } | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination $target -Recurse -Force
    }
    Write-Output "Installed: $target"
}
