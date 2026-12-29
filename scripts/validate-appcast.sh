#!/bin/sh
set -eu

repository_root="$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)"
appcast="$repository_root/updates/appcast.xml"
info_plist="$repository_root/ExileRoute/Info.plist"
xmllint --noout "$appcast"
xcrun swift "$repository_root/scripts/validate-appcast.swift" "$appcast" "$info_plist"
