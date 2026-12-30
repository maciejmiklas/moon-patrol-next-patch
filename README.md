# Moon Patrol for the ZX Spectrum Next

[![Downloads](https://img.shields.io/github/downloads/maciejmiklas/moon-patrol-next-patch/total)](https://github.com/maciejmiklas/moon-patrol-next-patch/releases)

A patch that turns your own copy of **Moon Patrol** (ZX Spectrum, Atarisoft 1984) into a native ZX Spectrum Next
game, `MoonPat.nex`.

## What the patch improves

- **Hardware scrolling.** The mountains and the ground scroll with the Next's hardware (one scroll offset per band,
  set by the Copper) instead of shifting every pixel in software.
- **Hardware sprites.** The buggy, rocks, shots, enemies and explosions are Next hardware sprites, drawn over the
  scenery instead of XOR-ed into it.
- **Faster game.** The original runs about 7 game steps per second. The Next version runs at 28 MHz with a frame lock;
  the default is 3 frames per step (about 2.3× faster).
- **Sound on the AY.** The tune plays on the AY chip instead of the beeper, so it no longer stops the game while a
  note plays.

## Controls

| Key | Action |
|---|---|
| A / D | Slower / faster (keyboard option `K` in the game's options page) |
| O / P | Jump / fire |
| CAPS SHIFT + 1…5 | Game speed: frames per game step (1 = fastest, 5 = slowest) |

Joystick options are the same as in the original. On the Next, select `Z` (Sinclair, 1 joystick) for a joystick
or `K` for the keyboard: with `X` (Kempston) the buggy keeps jumping.

## What you need

- A ZX Spectrum Next (or an emulator of it, such as ZEsarUX or CSpect).
- Your own copy of the **48K tape edition** of Moon Patrol (Atarisoft, 1984) as a `.tzx` or `.tap` file. A `.z80` or
  `.sna` snapshot works only if it was made right after loading, before the game ran.
- `MoonPatrolPatch.nex`: download it from the [releases](https://github.com/maciejmiklas/moon-patrol-next-patch/releases).

This repository holds no part of the original game. The patch only works with a copy that you provide.

You need a legally obtained copy of Moon Patrol, for example a tape you own or an image made from it. This project
doesn't provide the game and doesn't tell you where to get it: please don't ask for copies in issues.

The patch checks the game code of your file and refuses a file it can't patch, so it never writes a broken game.

## Patching on the Next

1. Copy `MoonPatrolPatch.nex` and your Moon Patrol file into the same folder on the SD card.
2. On the Next, open that folder in the Browser and run `MoonPatrolPatch.nex`.
3. Select your file with **Q**/**A** or the cursor keys and press **ENTER**.
4. `Patch successful!`: it wrote `MoonPat.nex` into the same folder. `Cannot patch this file`: select another one.
5. Restart the Next and run `MoonPat.nex`.

## Patching on a PC

```
python3 tools/patch.py "Moon Patrol.tzx"            # writes MoonPat.nex
python3 tools/patch.py "Moon Patrol.tap" Out.nex    # or give the output name
```

It writes the same `MoonPat.nex` as the Next version, byte for byte.

## Known limits

- Loading and saving the hi-score table (L, J, G on the title screen) uses the tape routines of the original and is
  not supported.

## Building (maintainer)

The Next port is built separately (`MoonPatrol.nex`), then:

```
python3 tools/make_patch.py MoonPatrol.nex ORIGINAL.tap   # data/template.nex, data/patch_info.json, src/patch_info.asm
./build.sh                                                # build/MoonPatrolPatch.nex (needs sjasmplus)
```

## Credits

- Moon Patrol © 1982 Irem; ZX Spectrum version © 1984 Atarisoft. This is an unofficial fan project, not affiliated
  with or endorsed by them.
- Next port and patch: Claude and Maciej Miklas.
