#!/bin/zsh
# Maintainers need librsvg and macOS iconutil. Players use the bundled files.
set -eu
cd "${0:A:h:h}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
setdir="$tmp/Play.iconset"
mkdir "$setdir"
for n in 16 32 128 256 512; do
  rsvg-convert -w "$n" docs/icon.svg -o "$setdir/icon_${n}x${n}.png"
  rsvg-convert -w "$((n*2))" docs/icon.svg -o "$setdir/icon_${n}x${n}@2x.png"
done
iconutil -c icns "$setdir" -o Play.icns
cat > "$tmp/card.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" width="1280" height="640" viewBox="0 0 1280 640">
<defs>
 <pattern id="grid" width="40" height="40" patternUnits="userSpaceOnUse"><path d="M0 40V0H40" fill="none" stroke="#235655" stroke-width="1"/></pattern>
 <path id="spark" d="M0-16L4-4 16 0 4 4 0 16-4 4-16 0-4-4Z" fill="#9aefd0"/>
</defs>
<rect width="1280" height="640" fill="#092f33"/>
<rect width="1280" height="640" fill="url(#grid)"/>
<g fill="none" stroke="#34736a" stroke-width="2">
SVG
for r in 235 253 276 306 345 395 460; do
  echo "<circle cx='966' cy='320' r='$r'/>" >> "$tmp/card.svg"
done
cat >> "$tmp/card.svg" <<'SVG'
</g>
<defs><linearGradient id="fade"><stop stop-color="#092f33"/><stop offset=".76" stop-color="#092f33"/><stop offset="1" stop-color="#092f33" stop-opacity="0"/></linearGradient></defs>
<rect width="780" height="640" fill="url(#fade)"/>
<use href="#spark" x="762" y="94"/><use href="#spark" x="1180" y="530"/>
<g font-family="Helvetica Neue,Arial,sans-serif">
<text x="82" y="176" font-size="24" font-weight="bold" letter-spacing="4" fill="#99efd0">MACOS   /   APPLE SILICON</text>
<text x="74" y="318" font-size="108" font-weight="bold" letter-spacing="-5" fill="#fff5d9">Play <tspan fill="#ffcf57">ALttPR</tspan></text>
<g x="82" fill="#edf7ef" font-size="37"><text x="82" y="407">One drop starts RetroArch</text><text x="82" y="457">and Hutch’s tracker.</text></g>
</g>
<g transform="translate(730 84) scale(1.84375)">
SVG
cat docs/icon.svg >> "$tmp/card.svg"
echo '</g></svg>' >> "$tmp/card.svg"
rsvg-convert "$tmp/card.svg" -o docs/share.png
