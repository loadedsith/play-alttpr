#!/bin/zsh
set -eu
cd "${0:A:h}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/Home With Spaces"
dest="$HOME/Applications/ALttPR"
mkdir -p "$dest" "$tmp/bin"
echo keep > "$dest/sentinel"
if ./install.command > "$tmp/log" 2>&1; then exit 1; fi
grep -q "already exists" "$tmp/log"
test "$(cat "$dest/sentinel")" = keep
cat > "$tmp/bin/open" <<'MOCK'
#!/bin/zsh
print -l -- "$@" >> "$HOME/events"
MOCK
chmod +x "$tmp/bin/open"
export PATH="$tmp/bin:$PATH"
rom="$HOME/Test Seed.SFC"
touch "$rom" "$HOME/no.txt"
if /bin/zsh launch "$HOME/no.txt" 2>"$tmp/error"; then exit 1; fi
grep -Fq ".sfc or .smc" "$tmp/error"
test ! -e "$HOME/events"
/bin/zsh launch "$rom"
grep -Fxq "$rom" "$HOME/events"
grep -Fxq "$dest/session.cfg" "$HOME/events"
grep -Fxq "$dest/Hutch-ALTTPR Tracker.app" "$HOME/events"
grep -Fxq "$dest/bsnes_mercury_balanced_libretro.dylib" "$HOME/events"
grep -Fxq -- "--disable-background-timer-throttling" "$HOME/events"
grep -Fxq -- "--disable-backgrounding-occluded-windows" "$HOME/events"
./build.command "$tmp/Play ALttPR.app"
cmp Play.icns "$tmp/Play ALttPR.app/Contents/Resources/Play.icns"
test "$(plutil -extract CFBundleIconFile raw "$tmp/Play ALttPR.app/Contents/Info.plist")" = Play.icns
codesign --verify --strict "$tmp/Play ALttPR.app"
echo "Launcher checks passed."
