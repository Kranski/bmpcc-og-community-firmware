# BMPCC OG community firmware

Free, community-made firmware changes for the **original Blackmagic Pocket Cinema Camera** (2013, "Pocket OG",
USB ID bd73). The camera has been out of support for years; its last firmware is 2.1. This project keeps it
useful with today's cards and workflows.

> **Not affiliated with Blackmagic Design.** Unofficial, unsupported, no warranty. Flashing
> modified firmware can leave your camera unusable. Read the [disclaimer](#disclaimer) first.

## Releases
| Release | What it does | Status |
|---|---|---|
| [QUICK2](releases/quick2/) | SD card fix, menus on HDMI, quick access buttons (ISO, shutter, WB), deeper zoom, clock fix | Tested on hardware |
| [SD card fix (HSFIX)](releases/sdfix/) | Just the SD card fix: newer SDXC cards are recognised and record RAW | Tested on hardware ([cards](releases/sdfix/#tested-cards)) |

Each release is one firmware file (`.bin`), built on Blackmagic's stock 2.1 firmware. Only one can be on the
camera at a time. QUICK2 includes the SD card fix, so most people want QUICK2.

## Shout me a coffee
If this has kept your OG Pocket shooting, you can [shout me a coffee](https://www.paypal.com/donate/?hosted_button_id=U8KLZVVYMHBZE) and I'll keep at it. No pressure, it's free either way.

## How to install
Install **Camera Setup 10.4** from Blackmagic as normal. Then download the zip for your system from the
[latest release](https://github.com/Kranski/bmpcc-og-community-firmware/releases/latest) and extract it
(or use **Code** > **Download ZIP** and the [flasher](flasher/) folder):
- **Windows**: run `Install.bat`, open Camera Setup, click **Update Now**.
- **Mac** (Apple Silicon or Intel): run `patch_camerasetup_mac.sh` in Terminal, open "Blackmagic Camera Setup (Pocket OG)", click **Update Now**.

A flash takes about 10 minutes and ends with **"Update Complete!"**. Full steps are in each folder's README.

Camera Setup isn't included here. The flasher is a script that patches your own copy (a few bytes, checked
before and after) so it'll flash community firmware.

The older route with Camera Setup 2.8.1 on Windows still works: [legacy-2.8.1/FLASHING.md](legacy-2.8.1/FLASHING.md).

## Going back to stock
Run `Go back to stock.bat` (Windows) or `bash patch_camerasetup_mac.sh stock` (Mac), then flash. That puts
Blackmagic's original Pocket firmware back. `Undo patch.bat` / `... restore` puts Camera Setup back to normal.

| File | sha256 |
|---|---|
| Blackmagic's Pocket firmware (`data-bd73.bin`, same in 2.8.1 and 10.4) | `652f9da909706cace1ca24b4eb14b7ce4504c2cabce5999ebc54ffc6dc7f162c` |
| QUICK2 | `a9242f582ba8e84bd47f094d133ad18f38cf553d89a35c4b3e43a4e42e7447aa` |
| SD card fix (HSFIX) | `41c3610ecd5d4cf60c5b28d2cd8a7ddcd7ae11734f8cbebb96eed434313e9206` |

## Disclaimer
- **Not affiliated with, endorsed by or supported by Blackmagic Design Pty Ltd.** "Blackmagic", "Blackmagic
  Pocket Cinema Camera" and "Camera Setup" are trademarks of Blackmagic Design and are used here only to say
  which product this works with.
- **The firmware is Blackmagic Design's work.** All rights in the original firmware and Camera Setup software
  belong to Blackmagic Design. This project does not claim it as its own. The only contributions here are the
  small changes each release lists, the patch scripts and the documentation.
- **Free and non-commercial.** Nothing here is sold, and nobody may charge for it. Donations are optional and
  don't buy anything. It exists only to keep an old, discontinued camera working.
- **No warranty. Use at your own risk.** Everything is provided "as is", without warranty of any kind. Flashing
  unofficial firmware may void any remaining warranty and can leave the camera unusable. The authors are not
  responsible for any damage to cameras, cards, footage or anything else.
- **Takedown.** If you represent Blackmagic Design and want any file removed, open an issue and it will be
  taken down.

## Licence
The scripts and documentation are under the MIT licence (see [LICENSE](LICENSE)). The MIT licence does **not**
cover the firmware images in `releases/`, which are Blackmagic Design's firmware with small modifications;
Blackmagic Design's rights in them are unaffected.
