#!/usr/bin/env bash
# Unpacks the game zip (GAME_ZIP, default carmageddon.zip in the build folder) into the build folder's carmaged/
# for setup-native.sh. The build folder is CARMA_BUILD_DIR (relative to the current folder) or build/ in the repository.
set -euo pipefail

root="$(CDPATH='' cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
build="${CARMA_BUILD_DIR:-$root/build}"
[[ "$build" == /* ]] || build="$PWD/$build"
game_zip="${GAME_ZIP:-$build/carmageddon.zip}"
dest="$build/carmaged"

if [[ -e "$dest" ]]; then
    echo "$dest already exists; remove it to re-extract." >&2
    exit 1
fi
if [[ ! -f "$game_zip" ]]; then
    echo "Game zip not found at $game_zip. Set GAME_ZIP to its path." >&2
    exit 1
fi

mkdir -p "$build"
tmp="$(mktemp -d "$build/.extract.XXXXXX")"
trap 'rm -rf "$tmp"' EXIT

unzip -q "$game_zip" -d "$tmp"
mv "$tmp/Carmaged" "$dest"

echo "Done. Next run ./setup-native.sh"
