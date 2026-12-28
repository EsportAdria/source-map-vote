#!/usr/bin/env bash
# Builds the release zips that CS:GO and CS:S servers install from the panel.
# Both zips hold the same files: a node that serves both games unpacks them over each other.
# Usage: scripts/build-release.sh <sourcemod dir> <version> <output dir>
# <sourcemod dir> is addons/sourcemod of a SourceMod 1.12 package.
set -euo pipefail
sm=$(realpath "$1") version=$2; mkdir -p "$3"; out=$(realpath "$3")
root=$(realpath "$(dirname "$0")/..")
stage=$(mktemp -d); trap 'rm -rf "$stage"' EXIT
base=$stage/addons/sourcemod
mkdir -p "$base"/{plugins,configs,scripting/map-vote/include}
cd "$root/addons/sourcemod/scripting"
for plugin in mapchooser rockthevote nominations mapvote_setup; do
  "$sm/scripting/spcomp64" "$plugin.sp" -E -i include -i "$sm/scripting/include" -o "$base/plugins/$plugin.smx"
done
# A folder of its own: SourceMod's package has the first three under scripting/ as well.
cp ./*.sp "$root/LICENSE" "$root/README.md" "$base/scripting/map-vote/"
cp include/*.inc "$base/scripting/map-vote/include/"
cp ../configs/mapvote_settings.cfg "$base/configs/"
find "$stage" -exec touch -d "@$(git -C "$root" log -1 --format=%ct)" {} +
for game in csgo css; do
  zip=$out/$game-map-vote-$version.zip; rm -f "$zip"
  (cd "$stage" && find addons -type f | LC_ALL=C sort | zip -q -X "$zip" -@)
  sha256sum "$zip"; stat -c %s "$zip"
done
