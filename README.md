# Zal & Simorgh — Godot prototype

A Persian language platform adventure inspired by the Shahnameh story of Zal and Simorgh. This branch contains a complete, playable first mission, The Quiet Canopy, with a Celeste inspired emphasis on precise jumping, air control, dashes, wall jumps, readable hazards, and quick retries. The setting, characters, story, and painted art are original to this project.

## Play The Quiet Canopy

Install [Godot 4.8](https://godotengine.org/download/) and open `alborz/project.godot`, then press **F6** or **F5**. On Windows, double click `Play First Nest.cmd` to launch a fresh, separate playtest save. `Play Quiet Canopy.cmd` runs the usual game save. Godot regenerates its local import cache after opening the project.

| Input | Action |
|---|---|
| A / D or ← / → | Move |
| Space, W, or ↑ | Jump, then double jump |
| Hold Space while falling | Glide slowly |
| Shift or X with a direction | Dash in eight directions |
| L + direction at a wall | Grab and climb, then jump away |
| J | Attack, operate wind mechanisms, or ring bells |
| K | Dodge |
| Hold L while facing an attack | Guard or parry |
| H | Heal at a safe checkpoint with three breaths |
| E | Interact, talk, or repeat the bell clue |
| Q | Show a hint |
| R | Retry at the latest lantern or local challenge start |
| Tab | Open the journal |
| Esc | Pause |

The mission includes three hearts, story dialogue, creature encounters, a water and wind puzzle, optional collapsing footholds, a bell sequence, and a hidden collectible. `alborz/START_HERE.md` has the in-game route explained in Persian. `alborz/LEVEL_DESIGN.md` and `docs/LEVEL_DESIGN.md` describe the route and design goals.

## Project map

- `alborz/` is the Godot 4.8 project and runtime content.
- `alborz/pack1/` contains the first mission, movement, creatures, terrain, story scenes, painted game sheets, music, and sound effects.
- `alborz/pack1/tests/` contains replay scripts for the full mission and the movement, bells, traps, and recovery systems.
- `studio/` contains original artwork prompts, music and sound source scripts, and animation review material.
- `docs/` contains the game design, narrative, level plan, technical architecture, and asset handoff documents.
- `painted_proofs/` and the archived `studio/review/` directories retain previous art and review work.

The project is about 120 MB of source media. All runtime images and sound are committed alongside the project. Godot's `.godot/` cache and local save files are excluded from Git.

## Team workflow

Read [DEVELOPER_HANDOFF.md](DEVELOPER_HANDOFF.md) for branch setup and what this build includes. Follow [CONTRIBUTING.md](CONTRIBUTING.md) to create a task branch and open a pull request. Keep the nine level story within its three planned art packs. Ask for review before changing shared movement, input, and save behavior.
