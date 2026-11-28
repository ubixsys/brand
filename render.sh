#!/usr/bin/env bash
# Regenerate every PNG in this repo from its SVG source.
# Project marks are read from each project's own repo (their source of record), checked out
# next to this one: ../ubixshepherd, ../ubixvault, ../ubixgate, ../ubixcore, ../replikate
# (uBixReplikate) and ../ubixkelpie. A missing checkout is skipped with a warning.
# Needs rsvg-convert (librsvg). Install IBM Plex Sans (weights 300 and 600) for the exact face.
set -euo pipefail
cd "$(dirname "$0")"

rsvg-convert -w 1024 -h 1024 marks/ubixsys/icon.svg -o marks/ubixsys/icon.png
rsvg-convert -w 1024 -h 1024 bellwether/icon.svg -o bellwether/icon.png
rsvg-convert -w 1360 -h 480 bellwether/banner.svg -o bellwether/banner.png
for f in community/discord/onboarding/*.svg; do rsvg-convert -w 256 -h 256 "$f" -o "${f%.svg}.png"; done

# Discord emojis: 128 x 128 renders of each mark.
rsvg-convert -w 128 -h 128 marks/ubixsys/icon.svg -o community/discord/emoji/ubixsys.png
projects="ubixshepherd:ubixshepherd ubixvault:ubixvault ubixgate:ubixgate ubixcore:ubixcore replikate:ubixreplikate ubixkelpie:ubixkelpie"
for p in $projects; do
  repo="${p%%:*}"; name="${p#*:}"; src="../$repo/docs/brand/icon.svg"
  if [ -f "$src" ]; then rsvg-convert -w 128 -h 128 "$src" -o "community/discord/emoji/$name.png"
  else echo "warning: $src not found; kept the existing $name emoji" >&2; fi
done

# The family sheet, built from the emoji renders so it always shows what is in use.
{
  echo '<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="420"><rect width="1200" height="420" fill="#ffffff"/>'
  echo '<text x="40" y="56" font-family="IBM Plex Sans, Helvetica Neue, Arial, sans-serif" font-size="28" font-weight="600" fill="#161616">The uBix family</text>'
  i=0
  for name in ubixsys ubixshepherd ubixvault ubixgate ubixcore ubixreplikate ubixkelpie bellwether; do
    if [ "$name" = bellwether ]; then f=bellwether/icon.png; else f="community/discord/emoji/$name.png"; fi
    x=$((40 + i * 142))
    b64="$(base64 < "$f" | tr -d '\n')"
    echo "<image x=\"$x\" y=\"100\" width=\"112\" height=\"112\" href=\"data:image/png;base64,$b64\"/>"
    echo "<image x=\"$((x + 44))\" y=\"240\" width=\"24\" height=\"24\" href=\"data:image/png;base64,$b64\"/>"
    echo "<text x=\"$((x + 56))\" y=\"300\" font-family=\"IBM Plex Sans, Helvetica Neue, Arial, sans-serif\" font-size=\"15\" text-anchor=\"middle\" fill=\"#393939\">$name</text>"
    i=$((i + 1))
  done
  echo '<text x="40" y="380" font-family="IBM Plex Sans, Helvetica Neue, Arial, sans-serif" font-size="15" fill="#6f6f6f">Top: 112 px. Middle: 24 px, the size a mark must still read at in chat and in a browser tab.</text>'
  echo '</svg>'
} > sheet/family.svg
rsvg-convert sheet/family.svg -o sheet/family.png
echo "done"
