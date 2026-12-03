#!/bin/sh
# Checks the Linux programs in release/ start on a plain Debian with the usual desktop libraries: shows the system
# libraries each needs and runs `--version` (which quits before opening a window). Needs Docker.
set -e
cd "$(dirname "$0")/.."
for pair in arm64:Hangar-Linux-arm64 amd64:Hangar-Linux-x64; do
  arch=${pair%%:*}
  file=${pair#*:}
  [ -f "release/$file" ] || continue
  echo "== $file"
  docker run --rm --platform "linux/$arch" -v "$PWD/release":/r:ro debian:bookworm sh -c "
    apt-get update -qq >/dev/null &&
    apt-get install -y -qq libwayland-client0 libwayland-cursor0 libwayland-egl1 libx11-6 libx11-xcb1 libxkbcommon0 \
      libxkbcommon-x11-0 libegl1 libgles2 libxcursor1 libvulkan1 >/dev/null 2>&1 &&
    echo 'needs:' \$(ldd /r/$file | awk '{print \$1}') &&
    /r/$file --version"
done
