# Flasher for Camera Setup 10.4

Lets Blackmagic's current Camera Setup (10.4) flash community firmware onto the original Pocket.
It patches your own copy of Camera Setup on your computer; nothing of Blackmagic's is included here.
Each folder has the firmware ([QUICK4](../releases/quick4/)) and a README with the steps.

| | What you run | Steps |
|---|---|---|
| **Windows** | `Install.bat` (no Python needed) | [windows/README.txt](windows/README.txt) |
| **Mac** (Apple Silicon or Intel) | `patch_camerasetup_mac.sh` in Terminal | [mac/README.txt](mac/README.txt) |

To download: get `BMPCC_OG_Windows_Flasher_v2.2.zip` or `BMPCC_OG_Mac_Flasher_v2.2.zip` from the
[latest release](https://github.com/Kranski/bmpcc-og-community-firmware/releases/latest). They hold the same
files as the folders here.

In short: install Camera Setup 10.4 from Blackmagic, run the installer here, open Camera Setup,
click **Update Now**, and wait about 10 minutes for **"Update Complete!"**.
Camera Setup keeps offering "Update Now" afterwards; that's normal.

## Flashing a different release
The flasher puts QUICK4 in place by default. To flash another `.bin` instead (e.g. the SD-fix-only one):
- **Windows**: open PowerShell as administrator in `flasher\windows` and run
  `powershell -ExecutionPolicy Bypass -File .\patch_camerasetup_win.ps1 install ..\..\releases\sdfix\bd73_281_HSFIX.bin`
- **Mac**: `bash patch_camerasetup_mac.sh install ../../releases/sdfix/bd73_281_HSFIX.bin`

Then flash as usual. **Going back to stock**: `Go back to stock.bat` on Windows, `... stock` on Mac.

## What the patch changes
- Windows: 6 bytes in `LegacyCameraPlugin.dll`. Mac: the same change in `libLegacyCameraPlugin.dylib`
  (both slices), which is then signed locally, plus a locally signed copy of the app called
  "Blackmagic Camera Setup (Pocket OG)" to flash with.
- First change: Camera Setup always offers the update (the Pocket's only firmware is 2.1, so every flash is
  2.1 over 2.1). Second: it skips the check after the camera restarts, which would otherwise report
  "Update Failed" even though the flash worked.
- The scripts check every file's checksum before and after, keep Blackmagic's originals as `.orig`, and can
  put them back (`Undo patch.bat` / `... restore`).
