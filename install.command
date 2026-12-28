#!/bin/zsh
set -euo pipefail
cd "${0:A:h}"
dest="$HOME/Applications/ALttPR"
fail() { print -u2 -- "$1"; exit 1; }
[[ ! -e "$dest" && ! -L "$dest" ]] || fail "$dest already exists. Move it aside before installing."
[[ $(uname -s) == Darwin && $(uname -m) == arm64 ]] || fail "Run in native Terminal on an Apple silicon Mac."
mkdir -p "$HOME/Applications"
tmp=$(mktemp -d "$HOME/Applications/.alttpr.XXXXXXXX")
stage="$tmp/ALttPR"
mount="$tmp/disk"
cleanup() {
  if [[ -d "$mount" ]] && /sbin/mount | grep -Fq " on $mount ("; then
    hdiutil detach "$mount" || return
  fi
  rm -rf "$tmp"
}
trap cleanup EXIT
mkdir "$stage"
verify() {
  local result=$(shasum -a 256 "$1")
  [[ ${result%% *} == "$2" ]] || fail "Checksum mismatch for ${1:t}. Check the project for an updated installer."
}
fetch() {
  curl --proto '=https' --proto-redir '=https' -fLS --retry 2 --connect-timeout 20 "$1" -o "$tmp/$2"
}
add_app() {
  print "Downloading $1"
  fetch "$2" app.dmg
  verify "$tmp/app.dmg" "$3"
  hdiutil attach -readonly -nobrowse -mountpoint "$mount" "$tmp/app.dmg"
  ditto "$mount/$1" "$stage/$1"
  hdiutil detach "$mount"
}
osacompile -o "$stage/Play ALttPR.app" play.applescript
install -m 644 launch session.cfg "$stage/"
add_app RetroArch.app \
  https://buildbot.libretro.com/stable/1.22.2/apple/osx/universal/RetroArch_Metal.dmg \
  81b79121ba26d539064ae13b4d0419a120c3d165afbe656cf5f5412b15fdb434
add_app 'Hutch-ALTTPR Tracker.app' \
  https://github.com/hutchch/ALTTPR-Tracker/releases/download/v1.1.22.1/Hutch-ALTTPR.Tracker-1.1.22.1-arm64.dmg \
  20a23892fb6da694b9840190ae4f56a668636e40282c985a6e2408d66461e56d
core=bsnes_mercury_balanced_libretro.dylib
print "Downloading bsnes-mercury Balanced"
fetch "https://buildbot.libretro.com/nightly/apple/osx/arm64/latest/$core.zip" core.zip
unzip -p "$tmp/core.zip" "$core" > "$stage/$core"
verify "$stage/$core" 7aff52c25e7881a4c9b970fa5c58593e18fd6eb84397524ae0e27a4adb9ae6b1
chmod 755 "$stage/$core"
[[ ! -e "$dest" && ! -L "$dest" ]] || fail "$dest already exists."
mv "$stage" "$dest"
print "Installed. Open $dest/Play ALttPR.app"
