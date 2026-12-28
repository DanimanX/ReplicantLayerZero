#!/bin/sh
# Builds ReplicantLayerZero for the RG DS Plus (aarch64 BananaOS, the firmware's SDL2) in an arm64 container (Docker) and
# puts what goes on the handheld in ports/rgds/out/ports/. No ROM inside.
# RLZ_NATIVE=OFF: the native profile is empty, so the game is interpreted either way.
set -e
cd "$(dirname "$0")"
docker build --platform linux/arm64 -t replicantlayerzero-rgds-port .
game=out/ports/replicantlayerzero
rm -rf out/ports
mkdir -p "$game/assets"
docker run --rm --platform linux/arm64 -v "$PWD/../..:/src:ro" -v "$PWD/out:/out" replicantlayerzero-rgds-port sh -c '
  set -e
  cmake -S /src -B /out/build -G Ninja -DCMAKE_BUILD_TYPE=Release -DRLZ_NATIVE=OFF -DRLZ_SDL2=ON -DRLZ_STATIC_CXX=ON \
    -DCMAKE_C_FLAGS="-mcpu=cortex-a55" -DCMAKE_CXX_FLAGS="-mcpu=cortex-a55" >/dev/null
  ninja -C /out/build
  (cd /out/build && ctest --output-on-failure)
  strip -o /out/ports/replicantlayerzero/replicantlayerzero /out/build/replicantlayerzero'
cp RayForce.sh out/ports/
cp gamecontrollerdb.txt ../../LICENSE ../../THIRD_PARTY_LICENSES.md "$game/"
cp ../../assets/bezel-*.bmp "$game/assets/"
# render_scale=1 is the full-speed setting on this handheld (see README.md)
cat > "$game/settings.ini" <<'INI'
rom=gunlock.zip
render_scale=1
aspect=0
rotation=90
linear=0
fullscreen=1
bezel=0
renderer=auto
INI
echo "ports/rgds/out/ports/ is ready; your gunlock.zip goes in its replicantlayerzero folder"
