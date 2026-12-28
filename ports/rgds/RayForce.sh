#!/bin/sh
# ReplicantLayerZero for BananaOS on the Anbernic RG DS Plus, on the top screen.
# Select = coin, Start = start, Select+Start = menu, held for 1 s = quit
DIR="$(cd "$(dirname "$0")" && pwd)/replicantlayerzero"
cd "$DIR" || exit 1
# the menu's launch sound may still hold the speaker (no dmix): wait up to 3 s for it
i=0
while [ $i -lt 30 ] && ls -l /proc/[0-9]*/fd 2>/dev/null | grep -q '/dev/snd/pcmC[0-9]D[0-9]p'; do
  sleep 0.1; i=$((i+1))
done
export SDL_VIDEODRIVER=kmsdrm SDL_AUDIODRIVER=alsa
export SDL_KMSDRM_FIRST="${BANANA_TOP:-DSI-2}"   # BananaOS's SDL2: which screen to use
export SDL_GAMECONTROLLERCONFIG_FILE="$DIR/gamecontrollerdb.txt"
export RLZ_RENDERER=opengles2 RLZ_QUIT_HOLD_MS=1000
exec ./replicantlayerzero --handheld gunlock.zip > "$DIR/log.txt" 2>&1
