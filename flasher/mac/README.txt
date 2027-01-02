BMPCC OG community firmware - Mac flasher
=========================================

This lets Blackmagic Camera Setup 10.4 for Mac flash community firmware onto the ORIGINAL
Pocket Cinema Camera (2013, the "Pocket OG"). Don't use it on any other camera.

Tested on macOS 26 Tahoe (Apple Silicon): flash ends with "Update Complete!" and the camera's fine.

What's in here
- patch_camerasetup_mac.sh   puts everything in place (and can undo it)
- bd73_281_QUICK4.bin        the firmware: newer SD cards work, menu on HDMI, quick-access buttons,
                             deeper zoom, clock fix
  sha256 ec8c79431ff834a410ee93d426d6be1d97f4fa68fa339609e9bac9bfe76dd1b3

Before you start
- Camera Setup 10.4 for Mac installed from Blackmagic's site (Apple Silicon or Intel both fine).
- Camera Setup closed.
- Camera battery charged or on mains power.

Install
1. Unzip this folder somewhere, e.g. your Downloads.
2. Open Terminal, type   bash   and a space, drag patch_camerasetup_mac.sh into the window,
   then type   install   and press Return. It looks like:
       bash /Users/you/Downloads/BMPCC_OG_Mac_Flasher_v2.2/patch_camerasetup_mac.sh install
3. Enter your Mac password when asked (nothing shows while you type, that's normal).
4. It should finish with:
       Done. Firmware in place: community firmware v2.2 (QUICK4)
   If it says "Refusing" or "Patch check failed", stop there. Nothing's been flashed.
   If macOS says Terminal was blocked from changing apps, allow Terminal in
   System Settings > Privacy & Security > App Management, then run step 2 again.

Flash
5. Open "Blackmagic Camera Setup (Pocket OG)" in Applications > Blackmagic Cameras.
   Use this copy, not the normal one (the normal one won't see the camera while the patch is in).
6. Plug the camera in by USB and turn it on. Click Update Now.
7. The camera goes dark while it updates, then turns itself back on. Takes around 10 minutes.
   Don't unplug it during that. You should get "Update Complete!".
   It'll still say "Update Now" afterwards, that's normal (the patch always offers it).

If a flash goes wrong (black screen, or it stops before the end)
- Hold the camera's power button until the Mac drops the USB connection, turn it back on,
  open the (Pocket OG) app again and it should offer Update Now. Flash again.

Going back to stock firmware
- Run the same command with   stock   instead of   install , then flash with the (Pocket OG) app.
  That puts Blackmagic's original Pocket firmware back on the camera.

Undo the patch on the Mac
- Same command with   restore . Puts Blackmagic's files back and removes the (Pocket OG) app.
  Reinstalling Camera Setup also does it.

The fine print
Not affiliated with Blackmagic Design. The firmware and Camera Setup are Blackmagic's work; this
only makes small changes to them. Free, nothing's for sale, no warranty. Flashing unofficial
firmware can leave your camera unusable, so it's at your own risk.
