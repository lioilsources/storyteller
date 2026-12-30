#!/bin/sh
# Raw store screenshots: runs integration_test/store_screenshots_test.dart on
# a booted simulator and captures the screen each time the test prints
# `SHOT <name>`. Czech by default, status bar at 9:41 / full battery.
#
#   tool/store_screenshots.sh [simulator] [out dir] [test] [lang]
#
# Needs the packs and the model in assets/rag/ (see .github/workflows/release-ios.yml).
# The raw PNGs then go through tool/appstore_shots.py.
set -eu
SIM="${1:-Pohadkomat-iPhone}"
OUT="${2:-build/store_screenshots}"
TEST="${3:-integration_test/store_screenshots_test.dart}"
LANG_CODE="${4:-cs}"
cd "$(dirname "$0")/.."
mkdir -p "$OUT"
rm -f "$OUT"/*.png

xcrun simctl status_bar "$SIM" override --time 9:41 \
  --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
xcrun simctl spawn "$SIM" defaults write -g AppleLanguages -array "$LANG_CODE"
xcrun simctl spawn "$SIM" defaults write -g AppleLocale "$LANG_CODE"

flutter test "$TEST" -d "$SIM" --dart-define=STORYTELLER_LANG="$LANG_CODE" 2>&1 |
  while IFS= read -r line; do
    echo "$line"
    case "$line" in
      *"SHOT "*)
        name="${line##*SHOT }"
        sleep 1
        xcrun simctl io "$SIM" screenshot "$OUT/$name.png" >/dev/null 2>&1
        ;;
    esac
  done

xcrun simctl status_bar "$SIM" clear
ls -1 "$OUT"
