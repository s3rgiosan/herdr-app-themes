#!/bin/sh
# Install a theme, switch to it and save a screenshot of the Herdr window.
# usage: apply.sh theme.json [screenshot.png]   (default screenshot: herdr-shot.png)
set -eu
usage() { echo "usage: $0 theme.json [screenshot.png]" >&2; exit 1; }
[ $# -ge 1 ] && [ -f "$1" ] || usage
command -v herdr-app >/dev/null 2>&1 || { echo "herdr-app is not on PATH" >&2; exit 1; }
python3 -I -m json.tool "$1" >/dev/null || { echo "not valid JSON: $1" >&2; exit 1; }
d="${HERDR_APP_HOME:-$HOME/.config/herdr-app}/themes"
mkdir -p "$d"
cp "$1" "$d/"
n=$(basename "$1" .json)
arg=$(python3 -I -c 'import json,sys; print(json.dumps({"name": sys.argv[1]}))' "$n")
herdr-app do app.theme "$arg" >/dev/null

# Herdr sets a light theme as the light-mode theme and a dark one as the dark-mode theme,
# and shows it only when the appearance matches, so warn when it probably will not show.
mode=$(python3 -I -c 'import json,sys
h = json.load(open(sys.argv[1]))["background"].lstrip("#")
v = [int(h[i:i + 2], 16) / 255 for i in (0, 2, 4)]
v = [x / 12.92 if x <= 0.03928 else ((x + 0.055) / 1.055) ** 2.4 for x in v]
print("light" if 0.2126 * v[0] + 0.7152 * v[1] + 0.0722 * v[2] > 0.18 else "dark")' "$1" 2>/dev/null) || mode=""
system=""
if [ "$(uname)" = Darwin ]; then
  if [ "$(defaults read -g AppleInterfaceStyle 2>/dev/null || true)" = Dark ]; then system=dark; else system=light; fi
fi
if [ -n "$mode" ] && [ -n "$system" ] && [ "$mode" != "$system" ]; then
  echo "note: $n is a $mode theme and macOS is in $system mode. Herdr shows it only when" >&2
  echo "Settings -> Look -> Appearance is set to $mode (or System with macOS in $mode mode), so the screenshot may still show your $system theme." >&2
fi
sleep 1
herdr-app shot "${2:-herdr-shot.png}"
