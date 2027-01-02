# Lets Blackmagic Camera Setup 10.4 for Windows flash community firmware onto the ORIGINAL Pocket Cinema Camera (2013).
# Normally started by the .bat files next to it (they ask for admin rights).
#   install [x.bin]  patch + QUICK4 (or the given firmware)    stock  patch + Blackmagic's original Pocket firmware
#   restore          undo everything
param([string]$Action = '', [string]$Firmware = '')
$ErrorActionPreference = 'Stop'

$ORIG_SHA     = 'E5138BADA72A09214E31D59DCD23D6EAD51BA04094C9AE9CB5CCBE59695E1240'  # 10.4 LegacyCameraPlugin.dll
$PATCHED_SHA  = 'A3BA6EC61A3D53CE07723A57A8464AAC8B0FE26A0E960D4308F6BE89186FACF3'
$STOCK_FW_SHA = '652F9DA909706CACE1CA24B4EB14B7CE4504C2CABCE5999EBC54FFC6DC7F162C'  # Blackmagic's Pocket firmware
$VERSION      = 'v2.2'
$QUICK4       = 'bd73_281_QUICK4.bin'
$QUICK4_SHA   = 'EC8C79431FF834A410EE93D426D6BE1D97F4FA68FA339609E9BAC9BFE76DD1B3'
# VisibleUSBCamera::firmwareUpdateAvailable -> always yes; skip the after-reboot check (else "Update Failed")
$PATCHES = @(@{ Off = 0x10FD0; Bytes = [byte[]](0xB0, 0x01, 0xC3, 0x90) },
             @{ Off = 0x15E5F; Bytes = [byte[]](0x90, 0x90) })

function Stop-With($msg) { Write-Host ''; Write-Host $msg -ForegroundColor Red; exit 1 }
function Sha($p) { (Get-FileHash -Algorithm SHA256 -LiteralPath $p).Hash }
function Name-Of($p) {   # which firmware is this file?
    switch (Sha $p) {
        $QUICK4_SHA   { return "community firmware $VERSION (QUICK4)" }
        'A9242F582BA8E84BD47F094D133AD18F38CF553D89A35C4B3E43A4E42E7447AA' { return 'OLD community firmware v2.0 (QUICK2)' }
        $STOCK_FW_SHA { return "Blackmagic's original firmware" }
    }
    return "another firmware file ($(Split-Path -Leaf $p))"
}

function Find-PlugDir {
    if ($env:BMD_PLUGDIR) { return $env:BMD_PLUGDIR }
    $roots = @($env:ProgramW6432, $env:ProgramFiles, ${env:ProgramFiles(x86)}) | Where-Object { $_ } | Select-Object -Unique
    $found = @()
    foreach ($r in $roots) {
        $top = Join-Path $r 'Blackmagic Design'
        if (Test-Path -LiteralPath $top) {
            $found += Get-ChildItem -LiteralPath $top -Recurse -Filter 'LegacyCameraPlugin.dll' -ErrorAction SilentlyContinue |
                      ForEach-Object { $_.DirectoryName }
        }
    }
    $found = @($found | Select-Object -Unique)
    if ($found.Count -eq 0) { Stop-With 'Camera Setup 10.4 not found. Install it from Blackmagic first.' }
    if ($found.Count -gt 1) { Stop-With ("Found more than one Camera Setup plug-in folder:`n  " + ($found -join "`n  ")) }
    return $found[0]
}

$Here = $PSScriptRoot
if ($env:OS -eq 'Windows_NT') {
    $admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
             [Security.Principal.WindowsBuiltInRole]::Administrator)
    if (-not $admin) { Stop-With 'Needs admin rights. Use the .bat files, or right-click > Run as administrator.' }
}

$PlugDir = Find-PlugDir
$Dll = Join-Path $PlugDir 'LegacyCameraPlugin.dll'
$Fw  = Join-Path (Join-Path $PlugDir 'Resources') 'data-bd73.bin'
Write-Host "Camera Setup plug-in folder: $PlugDir"

function Install-Patch($fwin) {
    if (-not (Test-Path -LiteralPath $Fw)) { Stop-With "Not found: $Fw" }
    if (-not (Test-Path -LiteralPath $fwin)) { Stop-With "Firmware file not found: $fwin" }
    if ((Split-Path -Leaf $fwin) -eq $QUICK4 -and (Sha $fwin) -ne $QUICK4_SHA) {
        Stop-With "$QUICK4 doesn't match the expected checksum (bad download?). Nothing changed." }
    $label = Name-Of $fwin; $want = Sha $fwin
    Write-Host "Flasher $VERSION. Putting in place: $label"
    $src = $Dll; if (Test-Path -LiteralPath "$Dll.orig") { $src = "$Dll.orig" }
    if ((Sha $src) -ne $ORIG_SHA) { Stop-With "The plug-in isn't the Camera Setup 10.4 one. Nothing changed." }
    $data = [IO.File]::ReadAllBytes($src)
    foreach ($p in $PATCHES) { [Array]::Copy($p.Bytes, 0, $data, $p.Off, $p.Bytes.Length) }
    $hash = ([BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($data))) -replace '-', ''
    if ($hash -ne $PATCHED_SHA) { Stop-With 'Patch check failed. Nothing changed.' }
    $fwdata = [IO.File]::ReadAllBytes((Resolve-Path -LiteralPath $fwin).Path)   # read first: fwin may be the .orig
    if (-not (Test-Path -LiteralPath "$Dll.orig")) { Copy-Item -LiteralPath $Dll -Destination "$Dll.orig" }
    if (-not (Test-Path -LiteralPath "$Fw.orig"))  { Copy-Item -LiteralPath $Fw  -Destination "$Fw.orig" }
    try {
        [IO.File]::WriteAllBytes($Dll, $data)
        [IO.File]::WriteAllBytes($Fw, $fwdata)
    } catch { Stop-With "Couldn't write the files. Close Camera Setup and try again.`n$($_.Exception.Message)" }
    if ((Sha $Fw) -ne $want) { Stop-With "The firmware didn't copy over. Don't flash. Close Camera Setup and try again." }
    Write-Host ''
    Write-Host "Plug-in patched (sha256 $((Sha $Dll).Substring(0,8).ToLower())...)" -ForegroundColor Green
    Write-Host "Firmware in place: $label (sha256 $((Sha $Fw).Substring(0,8).ToLower())...)" -ForegroundColor Green
    Write-Host 'Now open Camera Setup, plug in the camera and click Update Now.'
}

switch ($Action) {
    'install' { if ($Firmware) { Install-Patch $Firmware } else { Install-Patch (Join-Path $Here $QUICK4) } }
    'stock' {
        $o = $Fw; if (Test-Path -LiteralPath "$Fw.orig") { $o = "$Fw.orig" }
        if ((Sha $o) -ne $STOCK_FW_SHA) { Stop-With "Can't find Blackmagic's original Pocket firmware. Reinstall Camera Setup 10.4." }
        Install-Patch $o
    }
    'restore' {
        try {
            foreach ($p in @($Dll, $Fw)) { if (Test-Path -LiteralPath "$p.orig") { Move-Item -LiteralPath "$p.orig" -Destination $p -Force } }
        } catch { Stop-With "Couldn't restore. Close Camera Setup and try again.`n$($_.Exception.Message)" }
        Write-Host ''
        Write-Host "Restored Blackmagic's files (firmware sha256 $((Sha $Fw).Substring(0,8).ToLower())...)" -ForegroundColor Green
    }
    default { Stop-With 'Usage: patch_camerasetup_win.ps1 install [firmware.bin] | stock | restore' }
}
