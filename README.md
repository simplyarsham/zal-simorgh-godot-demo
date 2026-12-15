# Zal & Simorgh — Godot demo

A short, playable 2D platform-action demo based on the Shahnameh stories of Zal and the Simorgh. The game is presented in Persian and includes a small story, movement lessons, combat encounters, and editable character and environment assets.

## Play the game

1. Install [Godot 4.8](https://godotengine.org/download/).
2. In Godot, import and open [`alborz/project.godot`](alborz/project.godot).
3. Press **F5** to run the demo.

On Windows, `Play Quiet Canopy.cmd` can launch the project when Godot 4.8 is installed beside this folder or `godot.exe` is on your `PATH`. Otherwise, open the project from Godot's Project Manager.

### Controls

- **A / D** or **Left / Right**: move
- **Space**, **W**, or **Up**: jump; jump again after learning the ability
- **X**: feather dash after it is taught
- **Esc**: pause and return to the game
- **Tab**: Shahnameh storybook
- Combat controls appear in the in-game tutorial

See [`alborz/START_HERE.md`](alborz/START_HERE.md) for the full Persian player guide and [`alborz/LEVEL_DESIGN.md`](alborz/LEVEL_DESIGN.md) for the route and mechanics.

## Project contents

- `alborz/` — Godot project, game scenes, scripts, fonts, and runtime art
- `studio/` — source art sheets and scripts used to slice/export character assets
- `painted_proofs/` — source paintings for environment art
- `play_alborz.html` — browser prototype
- `room*.png`, `fight*.png`, and `summit*.png` — gameplay and showcase captures
- `alborz_source.zip` — source archive

The `.godot/` editor cache is intentionally excluded from Git; Godot regenerates it when a teammate imports the project.

## Contribute

For current scope, the First Nest production boundary, the Persian dialogue-linked asset checklist, and setup on a new computer, start with [DEVELOPER_HANDOFF.md](DEVELOPER_HANDOFF.md).

Fork the repository, make a branch for your change, then open a pull request. See [`CONTRIBUTING.md`](CONTRIBUTING.md). The repository is public, so anyone can view and fork it. Direct push access is reserved for collaborators the owner adds in GitHub settings.
