# Older route: Camera Setup 2.8.1 (Windows)

The main way to flash is now Camera Setup 10.4 with the flasher in `flasher/` (see the main README).
This older route still works on Windows if you'd rather use 2.8.1.

Original Blackmagic Pocket Cinema Camera only (2013 model, USB ID bd73). Windows PC.
One flash takes about 10 minutes. **At your own risk; see the disclaimer in the main README.**

You need: this repository (green **Code** button > **Download ZIP**), Python 3 for Windows
(python.org), a USB cable, and a charged battery or the power adapter.

## 1. Install Camera Setup 2.8.1
1. Download **Blackmagic Camera Setup 2.8.1** from Blackmagic Design's support site and install it as normal.
2. If a newer Camera Setup is installed, uninstall that first, then install 2.8.1.
3. Reboot the PC (changing updaters confuses the USB driver; a reboot clears it).

It installs to `C:\Program Files (x86)\Blackmagic Design\Blackmagic Camera Setup\`.
Windows asks for admin permission when you change files in that folder.

## 2. Patch the updater
1. Open a Command Prompt in the repository's `legacy-2.8.1` folder and run:
   ```
   python patch_camerasetup.py
   ```
   It reads `CameraSetup.exe` from the install folder (without changing it) and writes
   `CameraSetup_281_patched.exe` next to the script. It refuses anything that isn't the exact 2.8.1 file.
2. In the install folder, rename `CameraSetup.exe` to `CameraSetup.281.exe` (keeps the original).
3. Copy `CameraSetup_281_patched.exe` into the install folder and rename it to `CameraSetup.exe`.

The patch only makes the updater always show **Update Now**. Without it, 2.8.1 says the camera is
up to date and won't flash.

## 3. Swap in the release firmware
In the install folder:
1. Rename the existing `data-bd73.bin` to `data-bd73.stock.bin` (your way back to stock).
2. Copy the release's `.bin` (for example `releases\quick4\bd73_281_QUICK4.bin`) into the folder and rename it to `data-bd73.bin`.

The updater only loads the file named exactly `data-bd73.bin`.

## 4. Flash
1. Take the SD card out of the camera.
2. Connect the camera to the PC with USB, straight into a port on the PC, and turn it on.
3. Run `CameraSetup.exe` from the install folder, select the camera and click **Update Now**.
4. Wait. Don't unplug or power off while the bar is moving. The camera screen goes black during the flash.

## 5. "Updating failed" at 100% is normal
The patched updater **always** says **"Updating failed" at the end, even when the flash worked.**
If the progress bar reached 100% before the message, the flash is good:
1. Close the updater, unplug USB, and power the camera off and on.
2. Check the change the release describes (for the SD fix: put the card back and record a few seconds of RAW).

## If something goes wrong
**Failed before 100%, or the camera stays on a black screen:**
1. Hold the camera's power button until the PC plays the USB disconnect sound.
2. Power the camera back on (still connected by USB).
3. Open `CameraSetup.exe` again. It shows the camera as ready to flash. Click **Update Now** again.

**Going back to stock:** delete `data-bd73.bin`, rename `data-bd73.stock.bin` back to `data-bd73.bin`, and flash
again. (Its sha256 should be `652f9da9...7f162c`; reinstalling 2.8.1 also restores it.)

**"Connect camera via USB" even though Windows chimes:** reboot the PC, use a direct USB port and a good
cable, and make sure the camera's card isn't mounted as a drive.

**Switching between releases:** only steps 3 and 4 are needed. Replace `data-bd73.bin` with the other release's
`.bin` and flash. The patched updater stays in place.
