# ReplicantLayerZero — plan

## Goal
Run RayForce (Taito F3, `gunlock`) natively by hosting the C decompilation from Taitof3Decomp on a
Musashi 68EC020 interpreter, with a Symphony68k-style host (bezel, HUD, audio, PortMaster port).

## Architecture
- `src/machine/` — Taito F3 machine (f3.c), EEPROM, native dispatch hook (f3_native.c).
- `src/native/` — generated native table + f3mem shim + verification profile.
- `src/video/` — F3 video renderer (320x224) + HD upscale.
- `src/host/` — SDL host: main loop, ROM loader (CRC32-matched), bezel, menu, audio remaster.
- `external/Taitof3Decomp` — the decompilation (submodule / auto-cloned), `gunlock/src/*.c`.

## Native dispatch model
The interpreter runs the ROM. When the PC hits a hooked address whose routine has a measured cost in
the verification profile, the decompiled C routine runs instead. Routines without a clean profile
entry stay interpreted (safe default). The table only contains call-evidenced addresses (a routine
entered by a jump has no return address on the stack and is left to the interpreter).

## Current state
- Builds and boots; runs on the interpreter.
- Native profile empty pending a clean `--native-verify` measurement for gunlock.

## Next
- Measure a gunlock verification profile; enable dispatch for routines that verify clean.
- Investigate the `--native-verify` mismatches reported for some gunlock routines.