# SD card fix (HSFIX)

Lets the Pocket OG record RAW on newer SD cards. [QUICK2](../quick2/) includes this fix plus more, so most people want that instead.
This file only has the SD fix, if that's all you want. Flash it with the [flasher](../../flasher/) (see "Flashing a different release").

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

## Tested cards
| Card | Result on this fix |
|---|---|
| SanDisk Extreme 64GB 150MB/s (U3 V30) | RAW + ProRes record. Failed RAW on stock. |
| Lexar Professional SILVER PRO 128GB (280/120MB/s, V60) | RAW + ProRes record. Failed RAW on stock. |
| SanDisk Extreme PRO 64GB microSD, in a SanDisk SD adapter | RAW + ProRes record. |
| SanDisk Extreme PRO 64GB 95MB/s (U3 V30) | RAW + ProRes record (also worked on stock). |
| SanDisk Extreme 64GB 45MB/s (U1 C10) | Starts RAW but drops frames: too slow for RAW. |

RAW means CinemaDNG + audio. Tried another card? Open an issue with the exact name printed on it and the result.

## How fast does a card need to be?
The fix lets a card be recognised and written to; it can't make a slow card fast. RAW frames on this camera are
about 2.0-2.1 MB each (lossless CinemaDNG, measured from real clips), so RAW needs roughly:

| Recording | Data rate | Minimum sustained write (with headroom) |
|---|---|---|
| RAW 23.98 / 24 / 25p | ~50-53 MB/s | **60 MB/s** |
| RAW 29.97 / 30p | ~62-63 MB/s | **75 MB/s** |
| ProRes HQ 1080p30 | ~28 MB/s | 35 MB/s |

Very detailed scenes compress less, so leave headroom. The speed on the label is usually the **read** speed;
write speed is often much lower (the "45MB/s" card above can't keep up with RAW).

**Check your card with CrystalDiskMark** (free, Windows):
1. Use a fast USB 3 card reader (a slow reader will under-report the card), and format the card first.
2. In CrystalDiskMark pick the card's drive letter and set the test size to **8 GiB** (a small test can fit in
   the card's cache and look faster than it really is).
3. Run **SEQ1M Q1T1** (the camera writes one stream at a time). Read the **Write** figure.
4. Compare it with the table above. If it's below the minimum, use the card for ProRes, not RAW.
