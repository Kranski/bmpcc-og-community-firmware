"""Make a patched copy of Blackmagic Camera Setup 2.8.1's CameraSetup.exe that always offers "Update Now".

Usage (Windows, Python 3):
    python patch_camerasetup.py
        reads  C:\\Program Files (x86)\\Blackmagic Design\\Blackmagic Camera Setup\\CameraSetup.exe
        writes CameraSetup_281_patched.exe in the current folder
    python patch_camerasetup.py <input CameraSetup.exe> <output.exe>

The original file is never changed. The script refuses any exe that is not the exact 2.8.1 CameraSetup.exe.

Patch: isUpdateAvailable (VA 0x4300C0, file offset 0x2F4C0)
  83 79 04 00 74 1A  (cmp [ecx+4],0 ; je)  ->  B8 01 00 00 00 C3  (mov eax,1 ; ret)
Without it, 2.8.1 sees the camera is already on firmware 2.1 (the OG's only version) and won't flash.
"""
import hashlib
import sys

DEFAULT_IN = r"C:\Program Files (x86)\Blackmagic Design\Blackmagic Camera Setup\CameraSetup.exe"
DEFAULT_OUT = "CameraSetup_281_patched.exe"
ORIG_SHA = "12675e60c77f4347aa9ad069e7bff3d5631098d5019c2631d33e33df65b7c2ba"
PATCHED_SHA = "24642ffa6da5cb711d80dcd7e54eaaf2c5533de3c1fe12033c7c0e5494102777"
OFF = 0x2F4C0
OLD = bytes.fromhex("83790400741a")
NEW = bytes.fromhex("b801000000c3")


def main():
    if len(sys.argv) == 1:
        src, dst = DEFAULT_IN, DEFAULT_OUT
    elif len(sys.argv) == 3:
        src, dst = sys.argv[1], sys.argv[2]
    else:
        sys.exit(__doc__)
    with open(src, "rb") as f:
        data = bytearray(f.read())
    h = hashlib.sha256(data).hexdigest()
    if h == PATCHED_SHA:
        sys.exit("%s is already patched. Nothing to do." % src)
    if h != ORIG_SHA or data[OFF:OFF + 6] != OLD:
        sys.exit("%s is not the original Camera Setup 2.8.1 CameraSetup.exe (sha256 %s). Refusing to patch." % (src, h))
    data[OFF:OFF + 6] = NEW
    assert hashlib.sha256(data).hexdigest() == PATCHED_SHA
    with open(dst, "wb") as f:
        f.write(data)
    print("Wrote %s (sha256 %s)" % (dst, PATCHED_SHA))


if __name__ == "__main__":
    main()
