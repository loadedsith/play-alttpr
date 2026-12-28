#!/bin/zsh
set -eu
app=${1:?Pass the path for the new app bundle.}
[[ "$app" = /* ]] || app="$PWD/$app"
cd "${0:A:h}"
osacompile -o "$app" play.applescript
# Remove the asset catalog reference so macOS uses the cartridge icon.
plist="$app/Contents/Info.plist"
if plutil -extract CFBundleIconName raw "$plist" >/dev/null 2>&1; then
  plutil -remove CFBundleIconName "$plist"
fi
plutil -replace CFBundleIconFile -string Play.icns "$plist"
install -m 644 Play.icns "$app/Contents/Resources/Play.icns"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
