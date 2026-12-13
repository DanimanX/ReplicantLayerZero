#!/usr/bin/env bash
# Package an aarch64 build as a PortMaster-style folder + zip (no ROM inside; the user adds gunlock.zip).
#   tools/package_portmaster.sh path/to/aarch64/replicantlayerzero [out_dir]
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
bin="${1:?usage: package_portmaster.sh path/to/aarch64/replicantlayerzero [out_dir]}"; out="${2:-$here/dist}"
if command -v file >/dev/null; then file "$bin" | grep -qi 'aarch64' || echo "warning: $bin does not look like an aarch64 binary" >&2; fi
rm -rf "$out/ReplicantLayerZero"; mkdir -p "$out/ReplicantLayerZero/replicantlayerzero/conf"
cp "$here/ports/portmaster/ReplicantLayerZero.sh" "$out/ReplicantLayerZero/"
cp "$here/ports/portmaster/replicantlayerzero.gptk" "$here/ports/portmaster/gamecontrollerdb.txt" "$bin" "$out/ReplicantLayerZero/replicantlayerzero/"
# The 16:9 bezel side panels; without them the bezel falls back to procedural panels.
mkdir -p "$out/ReplicantLayerZero/replicantlayerzero/assets"
cp "$here"/assets/bezel-*.bmp "$out/ReplicantLayerZero/replicantlayerzero/assets/"
cp "$here/THIRD_PARTY_LICENSES.md" "$here/README.md" "$out/ReplicantLayerZero/replicantlayerzero/"
printf 'Put your own gunlock.zip (MAME romset) in this folder.\n' > "$out/ReplicantLayerZero/replicantlayerzero/PUT_gunlock.zip_HERE.txt"
# PortMaster zips have the launcher script and the game folder at the archive root (extracted into ports/).
(cd "$out/ReplicantLayerZero" && rm -f ../ReplicantLayerZero-portmaster.zip && { command -v zip >/dev/null && zip -qr ../ReplicantLayerZero-portmaster.zip . || cmake -E tar cf ../ReplicantLayerZero-portmaster.zip --format=zip ReplicantLayerZero.sh replicantlayerzero; })
echo "$out/ReplicantLayerZero-portmaster.zip"
