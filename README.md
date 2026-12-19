# ReplicantLayerZero

![ReplicantLayerZero](assets/banner.jpg)

A native recompilation of **RayForce** (Taito, 1994 — Taito F3 hardware, MAME `gunlock`) for
desktop and handhelds, in the spirit of [Symphony68k](https://github.com/DanimanX/Symphony68k)
(Bubble Bobble II) and [ReplicantGaiden](https://github.com/DanimanX/ReplicantGaiden) (Gaiden Game).

Follow development and release news on X: **[@DanimanX](https://x.com/DanimanX)**.

The game's 68EC020 program is decompiled to C in
[Taitof3Decomp](https://github.com/DanimanX/Taitof3Decomp) (`gunlock/`, 2178 routines, verified
bit-exact against MAME). This project hosts that decompilation: a Musashi 68EC020 interpreter runs
the original ROM, and recompiled routines from the decompilation are dispatched natively at the same
addresses once they have been measured clean against the interpreter.

> **The game is NOT included.** You must own an original copy (the `gunlock.zip` ROM set from your
> own arcade board or a legally obtained dump) and supply it yourself. Nothing ROM-derived is stored
> in this repository.

<p align="center">
  <img src="assets/bezel-m2-preview.jpg" alt="ReplicantLayerZero 16:9 M2-style technical telemetry bezel (TACTICAL STATUS + SYSTEM TELEMETRY)" width="760">
</p>

<p align="center">
  <img src="assets/demo-coin-play.gif" alt="ReplicantLayerZero demo — tate mode with live 1UP SCORE HUD" width="640">
</p>

## Status

- Boots and plays RayForce (`gunlock.zip`) at full speed on the verified 68EC020 interpreter.
- The decompiled routines are compiled and linked (`rlznative`); native dispatch is gated by a
  verification profile (`src/native/native_profile.tsv`) and is currently empty, so the game runs
  entirely on the interpreter until a clean `--native-verify` profile is measured.
- Original 16:9 M2 ShotTriggers-style technical telemetry bezel (`TACTICAL STATUS` + `SYSTEM TELEMETRY` with F3 hardware specs, Lock-On multiplier ladder, and Area 01–07 descent gauge — zero copyrighted logos or character art), live control / HUD overlays, optional scanlines, HD upscale, remastered audio.

## Building

```sh
cmake -S . -B build -DRLZ_NATIVE=ON
cmake --build build -j"$(nproc)"
./build/replicantlayerzero        # with gunlock.zip next to the executable or in ./roms/
```

- `RLZ_NATIVE=ON` (default) links the decompiled routines from `external/Taitof3Decomp`
  (auto-cloned if absent; override with `-DRLZ_DECOMP_DIR=<path>`).
- `RLZ_NATIVE=OFF` builds the interpreter-only fallback (no decompilation needed).
- `RLZ_SDL2=ON` builds against system SDL2 (for handheld firmware that drives the GPU with SDL2).
- SDL3 is fetched automatically if no system SDL3 is found (`RLZ_FETCH_SDL=ON`).

## Tools

- `build/romcheck gunlock.zip` — verify the ROM set CRCs against the expected `gunlock` set.
- `build/replicantlayerzero --native-verify --native-profile-out p.tsv` — measure native routines
  against the interpreter and emit a verification profile.
- `build/f3run` — headless machine runner.

## Other projects

- [Taitof3Decomp](https://github.com/DanimanX/Taitof3Decomp) — C decompilation of Taito F3 games (`gunlock/` is the source for this project).
- [Symphony68k](https://github.com/DanimanX/Symphony68k) — Bubble Bobble II / Bubble Symphony native recompilation.
- [ReplicantGaiden](https://github.com/DanimanX/ReplicantGaiden) — Darius Gaiden native recompilation.
- [ProjectRedDoor](https://github.com/DanimanX/ProjectRedDoor) — Elevator Action Returns native recompilation.
- [Replicant303](https://github.com/DanimanX/Replicant303) / [Replicant909](https://github.com/DanimanX/Replicant909) / [ReplicantFM1](https://github.com/DanimanX/ReplicantFM1) / [ReplicantDaw](https://github.com/DanimanX/ReplicantDaw) — music software and synths.
- More at [github.com/DanimanX](https://github.com/DanimanX).

## Contact

News, test reports and questions: **[@DanimanX on X](https://x.com/DanimanX)** · [danimanx.org](https://danimanx.org) · [GitHub issues](https://github.com/DanimanX/ReplicantLayerZero/issues).

## Legal

RayForce is (c) Taito. This project is a non-commercial preservation / recompilation effort and
contains no game data. The decompiled routines are derived from the game's program and must not be
redistributed. Do not commit or redistribute ROMs.