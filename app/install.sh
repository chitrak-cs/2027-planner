#!/usr/bin/env bash
# Adds the planner to the app menu on Linux, with its own window and icon.
#   app/install.sh            add it (run again after moving this folder)
#   app/install.sh --remove   take it out of the menu; your planner data is kept
set -euo pipefail

id=space-planner
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
share="${XDG_DATA_HOME:-$HOME/.local/share}"
entry="$share/applications/$id.desktop"
icon="$share/icons/hicolor/512x512/apps/$id.png"
data="$share/$id"   # the planner's own browser profile: everything you save in the app is here

refresh() {
  update-desktop-database "$share/applications" 2>/dev/null || true
  gtk-update-icon-cache -q -t "$share/icons/hicolor" 2>/dev/null || true
}

if [[ "${1:-}" == --remove ]]; then
  rm -f "$entry" "$icon"; refresh
  echo "Removed from the app menu. Your planner data is still in $data"
  exit
fi

browser=""
for b in google-chrome google-chrome-stable chromium chromium-browser brave-browser microsoft-edge; do
  if browser="$(command -v "$b")"; then break; fi
done
[[ -n "$browser" ]] || { echo "Chrome, Chromium, Brave or Edge is needed." >&2; exit 1; }

url="$(python3 -c 'import pathlib,sys; print(pathlib.Path(sys.argv[1]).as_uri())' "$here/index.html")"
url="${url//%/%%}"   # a lone % has a meaning of its own in a .desktop file

mkdir -p "$data" "$(dirname "$entry")" "$(dirname "$icon")"
chmod 700 "$data"
cp "$here/app/icon.png" "$icon"
cat > "$entry" <<EOF
[Desktop Entry]
Type=Application
Name=2027 Planner
Comment=Calendar, tasks, goals, habits, money and journal for 2027
Exec="$browser" "--app=$url" "--user-data-dir=$data" --class=$id --no-first-run --no-default-browser-check --password-store=basic --window-size=1440,900
Icon=$id
Terminal=false
Categories=Office;Calendar;
Keywords=planner;calendar;tasks;habits;goals;journal;budget;
StartupNotify=true
StartupWMClass=$id
EOF
refresh
echo "Added “2027 Planner” to the app menu."
