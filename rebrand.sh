#!/usr/bin/env bash
set -euo pipefail

APK_IN="${1:-input/ipogo-28.8.apk}"
APK_OUT="${2:-dist/NEXUS-GO-28.8-unsigned.apk}"
WORK="${RUNNER_TEMP:-/tmp}/nexus-go-apktool"

if [[ ! -f "$APK_IN" ]]; then
  echo "Missing input APK: $APK_IN" >&2
  exit 1
fi

rm -rf "$WORK"
mkdir -p "$WORK" "$(dirname "$APK_OUT")"

apktool d -f "$APK_IN" -o "$WORK/decoded"

python3 - "$WORK/decoded/AndroidManifest.xml" <<'PY'
import sys
import xml.etree.ElementTree as ET

path = sys.argv[1]
android = "{http://schemas.android.com/apk/res/android}"
tree = ET.parse(path)
root = tree.getroot()
application = root.find("application")
if application is None:
    raise SystemExit("AndroidManifest.xml has no <application> element")
application.set(android + "label", "NEXUS GO")
tree.write(path, encoding="utf-8", xml_declaration=True)
print("Set launcher/application label to NEXUS GO")
PY

apktool b "$WORK/decoded" -o "$APK_OUT"
echo "Built unsigned APK: $APK_OUT"
