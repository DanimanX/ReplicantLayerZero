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