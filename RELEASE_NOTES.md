## ReplicantLayerZero 0.0.3 — RayForce native recompilation host

- **Target**: RayForce (Taito F3, 1994), MAME `gunlock` ROM set. ROM supplied by the user, never
  redistributed; the loader matches ROMs by CRC32 so the zip's file names do not matter.
- **Decompilation**: hosted from [Taitof3Decomp](https://github.com/DanimanX/Taitof3Decomp)
  `gunlock/` (2178 routines, verified bit-exact vs MAME). Compiled and linked as `rlznative`.
- **Native dispatch**: generated table (`tools/gen_native_table.py`) maps call-evidenced addresses
  to decompiled routines; dispatch is gated by `src/native/native_profile.tsv` (currently empty, so
  the game runs on the verified interpreter until a clean `--native-verify` profile is measured).
- **Bezel**: 16:9 cabinet side art cropped from the supplied RayForce bezel
  (`assets/bezel-left.bmp` / `assets/bezel-right.bmp`), live control + HUD overlays, scanlines.
- **Banner**: `assets/banner.jpg` (Gemini-generated).
- **Host**: SDL3 (or SDL2 via `RLZ_SDL2`), Musashi 68EC020, remastered audio, HD upscale, PortMaster
  port under `ports/portmaster/`.