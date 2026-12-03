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

For Player 1, BBCF uses the arrow keys for keyboard movement even though the in-game controls menu appears to allow rebinding movement. Character scripts should therefore send arrow keys for movement; do not substitute H/B/N/M for the Player 1 direction inputs.

## Es

The first character script is [Es, left position](Left%20Position/BBCF%20Es.ahk). It covers Specials, Distortion Drives, and Astral Heat from [Dustloop's Es page](https://www.dustloop.com/w/BBCF/Es).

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
| `Numpad1` | Breunor, ground `236A` |
| `Numpad2` | Breunor, air `j.236A` |
| `Numpad3` | Griflet, ground `623C` |
| `Numpad4` | Erec `214A` |
| `Numpad5` | Gawain `214B` |
| `Numpad6` | Mordred `214C` (repeat this hotkey for its follow-up) |
| `Numpad7` | Bors `214D` |
| `Numpad8` | Tristan, air `j.2B` first hit |
| `Numpad9` | Tristan follow-up input, up to twice after air `j.2B` |
| `NumpadEnter` | Palamedes, ground `632146A` |
| `NumpadAdd` | Galahad `632146C` |
| `NumpadSub` | Percival `632146D` |
| `NumpadDot` | Artorius Astral Heat `236236C` |

## Finisher Key Convention

Es's Specials follow Dustloop's listed order: ground Breunor, air Breunor, Griflet, Erec, Gawain, Mordred, Bors, then Tristan. They use `Numpad1` through `Numpad8`; `Numpad9` triggers Tristan's additional air `j.2B` input. Mordred's rekka follow-up is performed by pressing its `Numpad6` hotkey again; it does not need a separate binding.

The intended shared finisher slots are `Numpad0` and `NumpadDot`. Character-specific finishers use these keys; universal Exceed Accel and Astral Heat conditions must still be met in-game. In this initial Es file, the character-specific Astral Heat Artorius uses `NumpadDot`. Exceed Accel is not scripted because `A+B+C+D` is universal and is performed during Overdrive.

Distortion Drives are meter-spending super moves, not Street Fighter-style EX versions of Special Moves. Es uses the numpad symbol cluster: `NumpadEnter`, `NumpadAdd`, and `NumpadSub` for Palamedes, Galahad, and Percival. Use the same symbol cluster for other characters' Distortion Drives, assigning the symbols in each character's move-list order; test character-specific assignments in-game.

## Current Coverage

- Ground Specials: Breunor, Griflet, Erec, Gawain, Mordred, Bors
- Air Specials: Breunor, Tristan
- Distortion Drives: Palamedes, Galahad, Percival
- Astral Heat: Artorius

No right-position script or master launcher exists yet. The initial script should be tested in-game before expanding to another character or mirroring it.
