#!/bin/bash
# Lets Blackmagic Camera Setup 10.4 for Mac flash community firmware onto the ORIGINAL Pocket Cinema Camera (2013).
# Apple Silicon and Intel. Needs your Mac password (sudo). Close Camera Setup first.
#
#   bash patch_camerasetup_mac.sh install           puts the patch + the QUICK4 firmware (in this folder) in place
#   bash patch_camerasetup_mac.sh install <x.bin>   same, with another firmware file
#   bash patch_camerasetup_mac.sh stock             patch + Blackmagic's original Pocket firmware (to go back to stock)
#   bash patch_camerasetup_mac.sh restore           undoes everything
#
# install / stock:
#  1. keeps Blackmagic's plug-in and Pocket firmware as *.orig (first run only)
#  2. patches libLegacyCameraPlugin.dylib so Camera Setup always offers the update, and so a good flash ends with
#     "Update Complete", then signs the plug-in locally (ad-hoc)
#  3. copies the firmware over Resources/data-bd73.bin
#  4. makes "Blackmagic Camera Setup (Pocket OG).app" next to the original, signed locally so it loads the patched
#     plug-in. Flash with that copy. The original app is left alone.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
PLUG="/Library/Application Support/Blackmagic Design/Cameras/AdminUtility/PlugIns/Cameras"
DYLIB="$PLUG/libLegacyCameraPlugin.dylib"
FW="$PLUG/Resources/data-bd73.bin"
APP="/Applications/Blackmagic Cameras/Blackmagic Camera Setup.app"
APP2="/Applications/Blackmagic Cameras/Blackmagic Camera Setup (Pocket OG).app"
ORIG_SHA=657c79602f84a54c44a5a79eb62f41a44269aefa278527b8643841b8896e6ab4      # 10.4 plug-in
PATCHED_SHA=8a01e16792740f764ea4706405d041061a2deeb23eb7201c3a47c3af89ca94ed   # before signing
STOCK_FW_SHA=652f9da909706cace1ca24b4eb14b7ce4504c2cabce5999ebc54ffc6dc7f162c  # Blackmagic's Pocket firmware
VERSION=v2.2
QUICK4=bd73_281_QUICK4.bin
QUICK4_SHA=ec8c79431ff834a410ee93d426d6be1d97f4fa68fa339609e9bac9bfe76dd1b3
X86_OFF=$((0x1DCA0)); ARM_OFF=$((0x3BF550))     # VisibleUSBCamera::firmwareUpdateAvailable -> always yes
X86_OFF2=$((0x15193)); ARM_OFF2=$((0x3B6350))   # skip the after-reboot check (else "Update Failed")

sha() { shasum -a 256 "$1" | cut -d' ' -f1; }
name_of() {   # which firmware is this file?
  case "$(sha "$1")" in
    "$QUICK4_SHA") echo "community firmware $VERSION (QUICK4)" ;;
    a9242f582ba8e84bd47f094d133ad18f38cf553d89a35c4b3e43a4e42e7447aa) echo "OLD community firmware v2.0 (QUICK2)" ;;
    "$STOCK_FW_SHA") echo "Blackmagic's original firmware" ;;
    *) echo "another firmware file ($(basename "$1"))" ;;
  esac
}

install() {
  local fwin="$1"
  [ -f "$DYLIB" ] && [ -f "$FW" ] && [ -d "$APP" ] || { echo "Camera Setup 10.4 not found. Install it from Blackmagic first."; exit 1; }
  [ -f "$fwin" ] || { echo "Firmware file not found: $fwin"; exit 1; }
  if [ "$(basename "$fwin")" = "$QUICK4" ] && [ "$(sha "$fwin")" != "$QUICK4_SHA" ]; then
    echo "$QUICK4 doesn't match the expected checksum (bad download?). Refusing."; exit 1
  fi
  local src="$DYLIB"; [ -f "$DYLIB.orig" ] && src="$DYLIB.orig"
  [ "$(sha "$src")" = "$ORIG_SHA" ] || { echo "Plug-in isn't the Camera Setup 10.4 one. Refusing."; exit 1; }
  local label; label=$(name_of "$fwin")
  echo "Flasher $VERSION. Putting in place: $label"
  sudo -v
  [ -f "$DYLIB.orig" ] || sudo cp -p "$DYLIB" "$DYLIB.orig"
  [ -f "$FW.orig" ] || sudo cp -p "$FW" "$FW.orig"
  local fwcopy; fwcopy=$(mktemp); cp "$fwin" "$fwcopy"   # copy first, in case fwin is the .orig itself
  local tmp; tmp=$(mktemp -d)/libLegacyCameraPlugin.dylib
  cp "$DYLIB.orig" "$tmp"; chmod u+w "$tmp"
  printf '\xb0\x01\xc3' | dd of="$tmp" bs=1 seek=$X86_OFF conv=notrunc 2>/dev/null
  printf '\x20\x00\x80\x52\xc0\x03\x5f\xd6' | dd of="$tmp" bs=1 seek=$ARM_OFF conv=notrunc 2>/dev/null
  printf '\x90\x90' | dd of="$tmp" bs=1 seek=$X86_OFF2 conv=notrunc 2>/dev/null
  printf '\x06\x00\x00\x14' | dd of="$tmp" bs=1 seek=$ARM_OFF2 conv=notrunc 2>/dev/null
  [ "$(sha "$tmp")" = "$PATCHED_SHA" ] || { echo "Patch check failed. Nothing was changed except the .orig backups."; exit 1; }
  codesign --force --sign - "$tmp"
  sudo cp "$tmp" "$DYLIB"
  sudo cp "$fwcopy" "$FW"
  sudo rm -rf "$APP2"
  sudo ditto "$APP" "$APP2"
  sudo codesign --force --deep --sign - "$APP2"
  sudo xattr -cr "$APP2"
  echo
  [ "$(sha "$FW")" = "$(sha "$fwcopy")" ] || { echo "The firmware didn't copy over. Don't flash. Close Camera Setup and try again."; exit 1; }
  echo "Done. Firmware in place: $label"
  echo "sha256 $(sha "$FW")"
  echo "Now open \"Blackmagic Camera Setup (Pocket OG)\" in /Applications/Blackmagic Cameras, plug in the camera and click Update Now."
}

restore() {
  [ -f "$DYLIB.orig" ] && sudo mv -f "$DYLIB.orig" "$DYLIB"
  [ -f "$FW.orig" ] && sudo mv -f "$FW.orig" "$FW"
  sudo rm -rf "$APP2"
  echo "Restored Blackmagic's plug-in and firmware. Firmware: $(sha "$FW")"
}

stock() {
  local o="$FW"; [ -f "$FW.orig" ] && o="$FW.orig"
  [ "$(sha "$o")" = "$STOCK_FW_SHA" ] || { echo "Can't find Blackmagic's original Pocket firmware. Reinstall Camera Setup 10.4 and try again."; exit 1; }
  install "$o"
}

case "${1:-}" in
  install) install "${2:-$HERE/$QUICK4}" ;;
  stock) stock ;;
  restore) restore ;;
  *) sed -n '2,8p' "$0"; exit 1 ;;
esac
