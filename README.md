# BMPCC OG community firmware

Free, community-made firmware changes for the **original Blackmagic Pocket Cinema Camera** (2013, "Pocket OG",
USB ID bd73). The camera has been out of support for years; its last firmware is 2.1. This project keeps it
useful with today's cards and workflows.

> **Not affiliated with Blackmagic Design.** Unofficial, unsupported, no warranty. Flashing
> modified firmware can leave your camera unusable. Read the [disclaimer](#disclaimer) first.

## Releases
| Release | What it does | Status |
|---|---|---|
| [SD card fix (HSFIX)](releases/sdfix/) | Newer SDXC cards are recognised and record RAW. | Tested on hardware ([cards](releases/sdfix/#tested-cards)) |

Each release is one firmware file (`.bin`), built on Blackmagic's stock 2.1 firmware from Camera Setup 2.8.1.
Only one release can be on the camera at a time. Later releases will say whether they include earlier fixes.

## Shout me a coffee
If this has kept your OG Pocket shooting, you can [shout me a coffee](https://www.paypal.com/donate/?hosted_button_id=U8KLZVVYMHBZE) and I'll keep at it. No pressure, it's free either way.

## How to install
Follow [docs/FLASHING.md](docs/FLASHING.md). In short: install Camera Setup 2.8.1 from Blackmagic, patch
its updater with [tools/patch_camerasetup.py](tools/patch_camerasetup.py), swap in the release's `.bin` as
`data-bd73.bin`, and flash. The updater says **"Updating failed" at 100% even when it worked**; that's expected.

Camera Setup itself is **not** included; download it from Blackmagic Design's support site. The updater
program is not redistributed here, only a script that patches your own copy (6 bytes, checked before and after)
so it offers "Update Now" for a 2.1-over-2.1 flash.

## Going back to stock
Before your first flash, the guide has you keep Blackmagic's original `data-bd73.bin` as `data-bd73.stock.bin`.
Flash that to return to stock. Reinstalling Camera Setup 2.8.1 also restores it.

| File | sha256 |
|---|---|
| Stock 2.8.1 `data-bd73.bin` | `652f9da909706cace1ca24b4eb14b7ce4504c2cabce5999ebc54ffc6dc7f162c` |
| Stock 2.8.1 `CameraSetup.exe` | `12675e60c77f4347aa9ad069e7bff3d5631098d5019c2631d33e33df65b7c2ba` |
| Patched `CameraSetup.exe` | `24642ffa6da5cb711d80dcd7e54eaaf2c5533de3c1fe12033c7c0e5494102777` |

## Disclaimer
- **Not affiliated with, endorsed by or supported by Blackmagic Design Pty Ltd.** "Blackmagic", "Blackmagic
  Pocket Cinema Camera" and "Camera Setup" are trademarks of Blackmagic Design and are used here only to say
  which product this works with.
- **The firmware is Blackmagic Design's work.** All rights in the original firmware and Camera Setup software
  belong to Blackmagic Design. This project does not claim it as its own. The only contributions here are the
  small changes each release lists, the patch script and the documentation.
- **Free and non-commercial.** Nothing here is sold, and nobody may charge for it. Donations are optional and
  don't buy anything. It exists only to keep an
  old, discontinued camera working.
- **No warranty. Use at your own risk.** Everything is provided "as is", without warranty of any kind. Flashing
  unofficial firmware may void any remaining warranty and can leave the camera unusable. The authors are not
  responsible for any damage to cameras, cards, footage or anything else.
- **Takedown.** If you represent Blackmagic Design and want any file removed, open an issue and it will be
  taken down.

## Licence
The scripts and documentation are under the MIT licence (see [LICENSE](LICENSE)). The MIT licence does **not**
cover the firmware images in `releases/`, which are Blackmagic Design's firmware with small modifications;
Blackmagic Design's rights in them are unaffected.
