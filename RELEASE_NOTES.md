## ReplicantLayerZero 0.3.5 — Anbernic RG DS Plus (BananaOS) support

- **RG DS Plus (BananaOS) port & release package** ([#4](https://github.com/DanimanX/ReplicantLayerZero/pull/4), thanks `@KClough`):
  adds `ports/rgds/` with a Docker ARM64 build script, top-screen `RayForce.sh` launcher,
  `gamecontrollerdb.txt` mapping, and `settings.ini` defaults for BananaOS. Pre-built release
  archives now include `ReplicantLayerZero-0.3.5-rgds-bananaos.zip` (extract into `roms/ports/`
  and add your own `gunlock.zip` to `replicantlayerzero/`).
- **Hold Select+Start to quit (`RLZ_QUIT_HOLD_MS`)**: optional environment variable in
  `src/host/main.cpp` (off unless set; `1000` in the RG DS Plus launcher) so handhelds without a
  system-wide quit button can exit cleanly from the pad while keeping short-press menu toggle.

## ReplicantLayerZero 0.3.4 — SDL2 tate rotation fix

- **SDL2 tate rotation fix** ([#3](https://github.com/DanimanX/ReplicantLayerZero/pull/3), thanks `@KClough`):
  `rlz_draw_rot` in the SDL2 backend (`src/host/sdl_compat.h`) now passes `deg` directly to
  `SDL_RenderCopyEx` instead of `360 - deg`, matching the clockwise convention of SDL2 and the SDL3
  backend. Fixes the upside-down picture with the default `rotation=90` on SDL2 / PortMaster
  handheld builds.

## ReplicantLayerZero 0.3.1 — tate-mode demo GIF and 0.3 packaging refresh

- **Demo GIF**: `assets/demo-coin-play.gif` re-recorded at 960x540 in the default tate orientation
  (90 degrees, portrait game screen centered on the widescreen cabinet backdrop), matching the
  cabinet bezel layout used before. The 1UP SCORE module (player 1 score) stays at the top left inside the cabinet artwork panel, and the capture
  shows the title/attract sequence plus Area 1 gameplay from the real game.
- **Release refresh**: republishes the 0.3 build artifacts for all platforms with the corrected GIF
  and README alt text.

## ReplicantLayerZero 0.3 — HIGH SCORE bezel module and live RayForce HUD

- **1UP SCORE module**: the left cabinet panel carries a dedicated `1UP SCORE` plate at the top
  with player 1's score, above the `P1 CONTROLS` deck, in both landscape and tate (cabinet backdrop)
  orientations. In tate the plate stays inside the cabinet artwork's left panel. The control deck and
  the side artwork are laid out below it so nothing overlaps.
- **Working telemetry**: score, high score, lives, area/level and game-active state are now read from
  the actual RayForce companion offsets in the gunlock decompilation (BCD scores at `A5-0x5D16`/
  `A5-0x5D12`, high score at `A5-0x5D06`, lives at `A4+0x80`, level at `A4+0x82`, P1/P2 active flags
  at `A5-0x5D1A`/`A5-0x5D18`), replacing the earlier generic offsets.
- **Demo GIF**: regenerated at 960x540 in tate mode with the cabinet bezel backdrop (the previous
  bezel layout), showing the new HIGH SCORE module, title/attract sequence and Area 1 gameplay.

## ReplicantLayerZero 0.0 — first public release (RayForce native recompilation host)

- **Target**: RayForce (Taito F3, 1994), MAME `gunlock` ROM set. ROM supplied by the user, never
  redistributed; the loader matches ROMs by CRC32 so the zip's file names do not matter.
- **Decompilation**: hosted from [Taitof3Decomp](https://github.com/DanimanX/Taitof3Decomp)
  `gunlock/` (2178 routines, verified bit-exact vs MAME). Compiled and linked as `rlznative`.
- **Native dispatch**: generated table (`tools/gen_native_table.py`) maps call-evidenced addresses
  to decompiled routines; dispatch is gated by `src/native/native_profile.tsv` (currently empty, so
  the game runs on the verified interpreter until a clean `--native-verify` profile is measured).
- **Orientation**: `rotation` setting (0/90/180/270), tate (90°) by default; portrait window with the
cabinet backdrop (`assets/bezel-cabinet.bmp`, Gemini-generated) and the screen centered on top.
- **Bezel**: cabinet side art (`assets/bezel-left.bmp` / `assets/bezel-right.bmp`) with live control +
  HUD overlays and scanlines; in tate the art becomes the full-screen backdrop behind the portrait view.
- **Banner**: `assets/banner.jpg` (Gemini-generated).
- **Host**: SDL3 (or SDL2 via `RLZ_SDL2`), Musashi 68EC020, remastered audio, HD upscale, PortMaster
  port under `ports/portmaster/`.