#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/out"
docker run --rm --privileged -v "$ROOT:/build" archlinux:latest bash -lc '
  pacman -Sy --noconfirm archiso
  cd /build
  rm -rf work
  mkarchiso -v -w work -o out profile
'
sha256sum "$ROOT/out/FemboyOS-0.1.0-x86_64.iso" > "$ROOT/out/SHA256SUMS"
