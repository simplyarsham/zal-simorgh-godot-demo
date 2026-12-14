# First Nest character validation

The final revised character scenes and cue libraries were checked with Godot 4.8 stable in headless mode. The validator exited successfully with zero character errors.

| Check | Result |
| --- | --- |
| Runtime character PNGs | 12 imported transparent images; nonempty alpha bounds and guard borders checked |
| Zal | 15 cues checked |
| Simorgh | 11 cues checked |
| Sepidak | 9 cues checked |
| Animation nodes | 31 sprite nodes checked for valid resources and track paths |
| Cue behavior | Pose changes, loop endpoints, and fixed scene anchors checked |
| Review render | 35 clips rendered into the offline gallery at 960 × 720 |

The validator is [validate.gd](../../../alborz/character_showcase/validate.gd). It checks the isolated character scenes and their animation resources. It does not validate controller-driven locomotion, the complete playable level, release hardware performance, or environmental art.

The [gameplay-scale screenshot](final_gameplay.png) is a 1280 × 720 Godot composition. It demonstrates character scale and Persian dialogue over existing scenery; it is not evidence that the planned modular environment kit or a complete level has been built.
