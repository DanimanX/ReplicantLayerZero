# RG DS Plus (BananaOS)

A build for the Anbernic RG DS Plus running [BananaOS](https://github.com/Bananalinux/BananaLinux), as a Ports entry on
the top screen. Other systems and handhelds are untested; for those, see the PortMaster package.

**No game data is included.** You need your own `gunlock.zip` ROM set.

## Build and install

You need Docker. It has only been built on a Mac.

```sh
ports/rgds/build.sh
```

Put your `gunlock.zip` in `ports/rgds/out/ports/replicantlayerzero/`, then copy what is in `ports/rgds/out/ports/` to
`roms/ports/` on the card. If the game is not in Ports, restart the handheld.

Select is the coin, Start starts. Select+Start opens the menu, and holding both for a second quits
(`RLZ_QUIT_HOLD_MS=1000`, set by the launcher).

## Speed

Measured on the handheld: about 59 pictures a second at `render_scale=1`. At 2 (tried with 0.3.2) the game keeps its speed but
shows only 36 to 43 pictures a second, so the settings here use 1.
