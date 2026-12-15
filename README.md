# Zal & Simorgh — Still Here

Follow the child Zal from the nest on Alborz to his first meeting with Sam. The Persian story unfolds over nine checkpoint rooms and an interactive ending in Sistan. Read [the story and sources](docs/STILL_HERE.md) or [the Farsi script](docs/Still-Here.html). The HTML script can be opened locally in a browser.

## Play

Open `alborz/project.godot` in [Godot 4.8](https://godotengine.org/download/), allow the first asset import to finish and press **F5**. On Windows, `Play First Nest.cmd` opens the climb directly with its own checkpoint save. `Play Quiet Canopy.cmd` opens the main menu with the normal save.

| Keyboard | Action |
|---|---|
| WASD or arrows | Move and aim |
| Space or C | Hold for a higher jump, press again in the air for a second jump |
| Shift or X | Dash in eight directions. Land or pass through a turquoise wind curl to recharge |
| Hold Z or L against a wall | Grab, then use up or down to climb. Jump to push away. Rest on a ledge to recover grip |
| E, Enter or Space | Advance dialogue. Left revisits the previous line and Esc skips |
| Q / R | Show the current hint / retry the room |
| Tab / Esc | Book / pause. Use left and right to turn pages, Space to reveal a reading |

## Verify

Run from `alborz/` using the Godot 4.8 command line.

```sh
godot --headless --import
godot --headless --audio-driver Dummy --fixed-fps 60 --script res://pack1/tests/first_nest.gd
godot --headless --audio-driver Dummy --fixed-fps 60 --script res://pack1/tests/ridge.gd
```

Add `-- --direct` to the first replay to skip the high feather and take the resting ledge with a single dash. By default it checks all three feathers, the manuscript, the seven journal entries and the door interaction. The second test checks movement, retries, pickups and checkpoint state. Both use an in-memory save.

## Project map

- [Route and playtest notes](alborz/START_HERE.md)
- [Room geometry and hints](alborz/pack1/routes.gd), [movement](alborz/pack1/spark.gd) and [game flow](alborz/pack1/journey.gd)
- [Painting prompts](studio/ascent_art.md) and [sound generator](studio/ascent_sounds.mjs)
- [Developer handoff](DEVELOPER_HANDOFF.md) and [contributing](CONTRIBUTING.md)

The longer story plans in `docs/` and older art reviews are background material for future work.
