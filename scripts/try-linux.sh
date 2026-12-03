#!/bin/sh
# Runs the Linux Hangar programs in Docker, each on its own small Linux desktop that you open in your web browser:
#   Hangar-Linux-x64    http://localhost:6080/vnc.html?autoconnect=1&resize=scale
#   Hangar-Linux-arm64  http://localhost:6081/vnc.html?autoconnect=1&resize=scale
# Each starts with its own copy of a Hangar data folder (by default your Mac's), so trying things changes nothing real.
# Stop them with:  scripts/try-linux.sh stop
#
# Usage: scripts/try-linux.sh [Hangar folder to copy, holding settings.json and data/]  |  stop
set -e
cd "$(dirname "$0")/.."
if [ "$1" = "stop" ]; then
  docker stop hangar-linux-x64 hangar-linux-arm64 2>/dev/null || true
  exit 0
fi
SOURCE="${1:-$HOME/Library/Application Support/Hangar}"
# the hangar those settings use: their data folder setting (e.g. a share), else the data folder beside them
DATA=$(sed -n 's/^ *"data_dir": "\(.*\)",*$/\1/p' "$SOURCE/settings.json" 2>/dev/null)
[ -n "$DATA" ] && [ -f "$DATA/ships.db" ] || DATA="$SOURCE/data"

for arch in amd64 arm64; do
  docker build -q --platform "linux/$arch" -t "hangar-linux-desktop:$arch" scripts/linux-desktop >/dev/null
done

start() { # start <arch> <program> <port> <name>
  home=$(mktemp -d "${TMPDIR:-/tmp}/hangar-$4.XXXXXX")
  mkdir -p "$home/data"
  if [ -f "$DATA/ships.db" ]; then
    cp "$DATA/ships.db" "$home/data/"
    [ -d "$DATA/images" ] && cp -R "$DATA/images" "$home/data/"
    # the settings come along, but the copy is the data folder now: the Mac's folder paths mean nothing in Linux
    [ -f "$SOURCE/settings.json" ] && sed -e 's/^\( *"data_dir": \).*[^,]\(,*\)$/\1null\2/' \
      -e 's/^\( *"previous_data_dir": \).*[^,]\(,*\)$/\1null\2/' "$SOURCE/settings.json" > "$home/settings.json"
  fi
  docker stop "$4" >/dev/null 2>&1 || true
  while docker inspect "$4" >/dev/null 2>&1; do sleep 1; done # until the old one is gone, so its name is free
  docker run -d --rm --name "$4" --platform "linux/$1" -p "127.0.0.1:$3:6080" \
    -v "$PWD/release/$2:/hangar-program:ro" -v "$home:/hangar" "hangar-linux-desktop:$1" >/dev/null
  echo "$2: http://localhost:$3/vnc.html?autoconnect=1&resize=scale   (its Hangar folder: $home)"
}
start amd64 Hangar-Linux-x64 6080 hangar-linux-x64
start arm64 Hangar-Linux-arm64 6081 hangar-linux-arm64
