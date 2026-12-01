# Starts the title with the settings this fork is played with (README.md, "How to run it").
# It runs as the Series S, at 1280x720.
#   scripts\play.ps1 -Exe <path of your own copy's executable>
# -Safe         without the newer, faster ways (the first thing to try when something is wrong)
# -RayTracing   the title's own ray-traced indirect light: lit interiors, about a third slower
# -Build        target\diag (the default, the build all measurements are of) or target\release
# -More         other settings: -More @{VitoriaBR_PANEL='1'}
# Device-removed data keeps page faults only (VitoriaBR_D3D12_DRED=faults): the runtime's breadcrumbs
# after every command (=light) cost an RTX 2080 Ti about 37 ms of card time a frame. For a device
# loss: -More @{VitoriaBR_D3D12_DRED='light'}
# Run it from a normal window, not as administrator: the driver then keeps its shader cache elsewhere.
# These are the settings docs\findings.md was measured with. scripts\play-foxhound.ps1 and VitoriaBR.exe play set
# more since (the heaps' records at the submit, write-combined copies left on the card, the texture pool's): to
# compare with those, pass them with -More.
param(
    [Parameter(Mandatory)][string]$Exe,
    [switch]$Safe,
    [switch]$RayTracing,
    [ValidateSet('diag', 'release')][string]$Build = 'diag',
    [hashtable]$More = @{}
)
$settings = @{
    VitoriaBR_TEXTURE_NO_WAIT = '1'; VitoriaBR_RELAY = '2'; VitoriaBR_WIDE_BACK = '1'; VitoriaBR_CARD_REHASH_RUNS = '1'
    VitoriaBR_JOIN_COPIES = '1'; VitoriaBR_INDIRECT_WINDOW = '1'; VitoriaBR_RELAY_COPY = '1'; VitoriaBR_CARD_STEPS = '2'
    VitoriaBR_INDIRECT_BATCH = '2'; VitoriaBR_MAP_THREADS = '1'; VitoriaBR_TITLE_PRIORITIES = '0'; VitoriaBR_CARD_AWAKE = '0'
    VitoriaBR_SHOW_AFTER = '1'; VitoriaBR_AMBIENT = '0.8'; VitoriaBR_D3D12_DRED = 'faults'; VitoriaBR_SKIP_PIPELINES = 'none'
    VitoriaBR_DISPLAY_MODE = '1280x720'
}
if ($Safe) {
    $settings.VitoriaBR_UNDER_WIDE = '0'; $settings.VitoriaBR_LAND_ECHO = '0'
} else {
    $settings.VitoriaBR_THIN = '1'; $settings.VitoriaBR_JOIN_PARTS = '8'; $settings.VitoriaBR_UPLOAD_AHEAD = '1'
}
if ($RayTracing) { $settings.VitoriaBR_BVH_BUILDER = '1' }
foreach ($k in $More.Keys) { $settings[$k] = $More[$k] }

$VitoriaBR = Join-Path $PSScriptRoot "..\target\$Build\VitoriaBR.exe"
if (-not (Test-Path $VitoriaBR)) { Write-Host "No $VitoriaBR. Build it first (README.md)."; exit 1 }
if (-not (Test-Path $Exe)) { Write-Host "No $Exe."; exit 1 }
# (Other settings left over in this window go; where your files are, and which card, stay: the launcher's KEPT,
# apps\VitoriaBR\src\play.rs. Without VitoriaBR_HOME here the files went to %LOCALAPPDATA%, #751.)
$paths = 'VitoriaBR_MENU_PAD', 'VitoriaBR_HOME', 'VitoriaBR_ADAPTER', 'VitoriaBR_CONFIG', 'VitoriaBR_GAME_DIR', 'VitoriaBR_CACHE_DIR', 'VitoriaBR_DATA_DIR', 'VitoriaBR_STREAMLINE_DIR', 'VitoriaBR_FIDELITYFX_DIR', 'VitoriaBR_LOG'
Get-ChildItem Env:VitoriaBR_* | Where-Object { $_.Name -notin $paths } | ForEach-Object { Remove-Item "Env:$($_.Name)" }
foreach ($k in $settings.Keys) { Set-Item "Env:$k" $settings[$k] }
$Exe = (Resolve-Path $Exe).Path
Push-Location (Join-Path $PSScriptRoot '..')   # VitoriaBR.toml is looked for here
try { & $VitoriaBR run $Exe --console series-s --execute } finally { Pop-Location }
exit $LASTEXITCODE
