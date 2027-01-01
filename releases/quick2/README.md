# QUICK2

Everything so far in one firmware file. Flash it with the [flasher](../../flasher/) for Camera Setup 10.4.

| | |
|---|---|
| File | `bd73_281_QUICK2.bin` |
| sha256 | `a9242f582ba8e84bd47f094d133ad18f38cf553d89a35c4b3e43a4e42e7447aa` |
| Based on | Blackmagic's Pocket firmware 2.1 (the one in Camera Setup 2.8.1 to 10.4) |
| Status | Tested on hardware |

## What's new
- **SD card fix**: newer SDXC cards work, including RAW. Same fix as the [SD card fix release](../sdfix/).
- **Menus on HDMI**: menus and settings pages show on your HDMI monitor too, at 2x size, even with HDMI
  overlays turned off. Live view on HDMI is unchanged.
- **Quick access buttons** in live view (also while recording):

  | Button | Does |
  |---|---|
  | Rewind | ISO |
  | Fast forward | Shutter angle |
  | Play | White balance |
  | Up / Down | Change the selected setting (stops at the ends) |
  | OK | Confirm |
  | Hold Play | Playback (like the stock Play button) |
  | Hold OK | Metadata (slate) |
  | Double-press OK | Zoom for focusing; press OK again to leave |

  The selected setting gets orange bars on the LCD (and a white frame on HDMI if HDMI overlays are on).
  In playback and in the menus the buttons work as normal.
- **Deeper zoom**: 2x on top of the stock 1:1 zoom, centred, on the LCD.
- **Clock**: if the camera's clock has reset (year shows 2000), it starts from the firmware's build date
  (1 Jan 2027) instead. You'll still want to set the real time in the menu.

Colour science, codecs and recording are exactly as Blackmagic shipped them.
