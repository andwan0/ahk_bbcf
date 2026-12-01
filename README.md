# BlazBlue: Central Fiction AHK

This folder is the start of the BBCF AHK set. Character scripts will be added and tested one at a time.

## Controls

| BBCF control | Keyboard key |
|---|---|
| Movement | Arrow keys |
| A / Weak | `U` |
| B / Medium | `I` |
| C / Strong | `O` |
| D / Drive | `J` |
| Taunt | `L` |
| SP | `;` |
| Function 1 | `K` |
| Function 2 | `P` |

## Es

The first character script is [Es, left position](Left%20Position/BBCF%20Es.ahk). It covers Specials, Distortion Drives, Exceed Accel, and Astral Heat from [Dustloop's Es page](https://www.dustloop.com/w/BBCF/Es).

It intentionally excludes Normal Moves, Drive Moves, Universal Mechanics, Forward Air Dash, and colors.

The script uses numpad keys as convenient local hotkeys. These trigger AHK sequences that send arrow-key directions and the configured attack keys. They are separate from BBCF's numeric directional notation:

```text
7 8 9    up-back, up, up-forward
4 5 6    back, neutral, forward
1 2 3    down-back, down, down-forward
```

The script uses the first listed A/B alternative where the page gives alternatives. C-button attacks are given separate hotkeys when Dustloop lists a C input; C is not invented as a stronger variant for moves whose listed command does not include C.

Ground versions are used for moves marked `Air OK`. Air-only Specials are included.

| Hotkey | Move |
|---|---|
| `Numpad9` | Breunor, ground `236A` |
| `Numpad8` | Griflet, ground `623C` |
| `Numpad7` | Erec `214A` |
| `Numpad6` | Gawain `214B` |
| `Numpad5` | Mordred `214C` |
| `Numpad4` | Mordred follow-up `214C` |
| `Numpad3` | Bors `214D` |
| `Numpad2` | Breunor, air `j.236A` |
| `Numpad1` | Tristan, air `j.2B` first hit |
| `NumpadDot` | Tristan follow-up input, up to twice |
| `NumpadAdd` | Palamedes, ground `632146A` |
| `NumpadMult` | Galahad `632146C` |
| `NumpadDiv` | Percival `632146D` |
| `NumpadSub` | Lancelot Exceed Accel during Overdrive |
| `Numpad0` | Artorius Astral Heat `236236C` |

## Finisher Key Convention

The intended shared finisher slots are `NumpadSub` for Exceed Accel and `Numpad0` for Astral Heat. Keep these reserved consistently as more character files are added. Exceed Accel is performed during Overdrive; Astral Heat has its own match conditions.

Distortion Drives are meter-spending super moves, not Street Fighter-style EX versions of Special Moves. Es currently uses `NumpadAdd`, `NumpadMult`, and `NumpadDiv` for Palamedes, Galahad, and Percival. Whether those three keys should be a universal Distortion Drive layout for every character remains unconfirmed; treat them as Es's current assignments until more character scripts are tested.

## Current Coverage

- Ground Specials: Breunor, Griflet, Erec, Gawain, Mordred, Bors
- Air Specials: Breunor, Tristan
- Distortion Drives: Palamedes, Galahad, Percival
- Exceed Accel: Lancelot
- Astral Heat: Artorius

No right-position script or master launcher exists yet. The initial script should be tested in-game before expanding to another character or mirroring it.
