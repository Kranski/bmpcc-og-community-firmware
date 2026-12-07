# SD card fix (HSFIX)

Lets the Pocket OG record RAW on newer SD cards. Install with [docs/FLASHING.md](../../docs/FLASHING.md).

| | |
|---|---|
| File | `bd73_281_HSFIX.bin` |
| sha256 | `41c3610ecd5d4cf60c5b28d2cd8a7ddcd7ae11734f8cbebb96eed434313e9206` |
| Based on | Blackmagic Camera Setup 2.8.1 package, camera firmware 2.1 |
| Status | Tested on hardware |

## The problem
On stock firmware many newer SDXC cards are not recognised, or start a RAW recording and abort straight away.

## The changes (3 words; FPGA image untouched)
1. The card-register (CSD) check is relaxed, so newer SDXC cards are recognised.
2. An SCR read error is ignored instead of rejecting the card.
3. The speed switch asks for plain High Speed (3.3 V) instead of UHS SDR50/SDR104. The UHS modes need 1.8 V
   signalling, which this camera never sets up. The card refused the switch, and RAW writes then failed.

Colour science, menus and codecs are exactly as Blackmagic shipped them.

## Tested
RAW (CinemaDNG + audio) and ProRes record on a SanDisk Extreme 150 MB/s, a Lexar and a third card, all of which
failed on stock firmware. Cards that already worked still work.
