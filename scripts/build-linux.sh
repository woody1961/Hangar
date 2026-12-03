#!/bin/sh
# Builds the Hangar desktop app for Linux.
#   On Linux:       needs Go (the version in go.mod), a C compiler and the window libraries, e.g. on Debian/Ubuntu:
#                     sudo apt install gcc pkg-config libwayland-dev libx11-dev libx11-xcb-dev libxkbcommon-x11-dev \
#                       libgles2-mesa-dev libegl1-mesa-dev libffi-dev libxcursor-dev libvulkan-dev
#   Anywhere else:  with Docker running, the same happens inside a Linux container.
# Usage: scripts/build-linux.sh [output file] [version] [arch: amd64 (default) or arm64]
set -e
cd "$(dirname "$0")/.."
OUT="${1:-release/Hangar-Linux-x64}"
VERSION="${2:-dev}"
ARCH="${3:-amd64}"
if [ "$(uname -s)" = "Linux" ] && [ "$(go env GOARCH)" = "$ARCH" ]; then
  CGO_ENABLED=1 go build -trimpath -ldflags "-s -w -X main.version=$VERSION" -o "$OUT" .
  exit 0
fi
GO_IMAGE="golang:$(sed -n 's/^toolchain go\([0-9]*\.[0-9]*\).*/\1/p' go.mod)-bookworm"
mkdir -p "$(dirname "$OUT")"
docker run --rm --platform "linux/$ARCH" -v "$PWD":/src -w /src \
  -v hangar-go-mod:/go/pkg/mod -v "hangar-go-build-$ARCH":/root/.cache/go-build \
  "$GO_IMAGE" sh -c "
  apt-get update -qq && apt-get install -y -qq pkg-config libwayland-dev libx11-dev libx11-xcb-dev libxkbcommon-x11-dev \
    libgles2-mesa-dev libegl1-mesa-dev libffi-dev libxcursor-dev libvulkan-dev >/dev/null &&
  CGO_ENABLED=1 GOTOOLCHAIN=auto go build -buildvcs=false -trimpath -ldflags '-s -w -X main.version=$VERSION' -o /src/$OUT ."
