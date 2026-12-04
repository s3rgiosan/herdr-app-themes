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
sleep 1
herdr-app shot "${2:-herdr-shot.png}"
