BMPCC OG community firmware - Windows flasher
==============================================

This lets Blackmagic Camera Setup 10.4 for Windows flash community firmware onto the ORIGINAL
Pocket Cinema Camera (2013, the "Pocket OG"). Don't use it on any other camera.
No Python or anything else needed, just Camera Setup 10.4.

What's in here
- Install.bat              patches Camera Setup and puts QUICK2 in place
- Go back to stock.bat     same patch, but with Blackmagic's original Pocket firmware
- Undo patch.bat           puts Blackmagic's Camera Setup files back
- patch_camerasetup_win.ps1  the script the .bat files run
- bd73_281_QUICK2.bin      the firmware: newer SD cards work, menu on HDMI, quick-access buttons,
                           deeper zoom, clock fix
  sha256 a9242f582ba8e84bd47f094d133ad18f38cf553d89a35c4b3e43a4e42e7447aa

Before you start
- Camera Setup 10.4 installed from Blackmagic's site, and closed.
- Camera battery charged or on mains power.

Install
1. Right-click the zip > Extract All. (Don't run things from inside the zip.)
2. Double-click Install.bat and click Yes when Windows asks for admin rights.
   If Windows warns about the file, click Run (or More info > Run anyway).
3. It should finish with:
       Plug-in patched (sha256 a3ba6ec6...)
       Firmware in place (sha256 a9242f58...)
   Anything in red means nothing was changed. Read the message (usually "close Camera Setup").

Flash
4. Open Camera Setup, plug the camera in by USB and turn it on. Click Update Now.
5. The camera goes dark while it updates, then turns itself back on. Takes around 10 minutes.
   Don't unplug it during that. You should get "Update Complete!".
   It'll still say "Update Now" afterwards, that's normal (the patch always offers it).

If a flash goes wrong (black screen, or it stops before the end)
- Hold the camera's power button until Windows drops the USB connection, turn it back on,
  open Camera Setup again and it should offer Update Now. Flash again.

Going back to stock firmware
- Run "Go back to stock.bat", then flash as above. That puts Blackmagic's original Pocket
  firmware back on the camera.

Undo the patch on the PC
- Run "Undo patch.bat". Reinstalling Camera Setup also does it.

The fine print
Not affiliated with Blackmagic Design. The firmware and Camera Setup are Blackmagic's work; this
only makes small changes to them. Free, nothing's for sale, no warranty. Flashing unofficial
firmware can leave your camera unusable, so it's at your own risk.
