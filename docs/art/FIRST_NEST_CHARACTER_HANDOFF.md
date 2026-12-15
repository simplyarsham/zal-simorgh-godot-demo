# The First Nest · Phase 1B character handoff

The isolated character showcase uses the approved [visual inventory](VISUAL_DIRECTION_AND_INVENTORY.md), [Godot specifications](GODOT_ART_SPECIFICATIONS.md), and [Persian narrative](../NARRATIVE_FA.md). This handoff covers the revised First Nest character foundation for Zal, Simorgh and Sepidak. It is not a finished level layout or a full environment kit.

## Open the showcase

Open `alborz/project.godot` with Godot 4.8 and run [showcase.tscn](../../alborz/character_showcase/showcase.tscn) with F6. Use **1** for the lineup, **2** for dialogue at gameplay scale, **3** for movement, **4** for expressions, and **Space** to replay the current view.

| Evidence | File |
| --- | --- |
| Gameplay-scale composition | [Godot screenshot, 1280 × 720](../../studio/review/animations/final_gameplay.png) |
| All current character animation cues | [Offline animation gallery](../../studio/review/animations/index.html) and its [usage notes](../../studio/review/animations/README.md) |
| Source character sheets | [Zal](../../studio/source/first_nest_characters/zal_components.png) · [Simorgh](../../studio/source/first_nest_characters/simorgh_open_wing.png) · [Sepidak](../../studio/source/first_nest_characters/sepidak_components.png) |
| Revised Sepidak wing source | [Wing painting](../../studio/source/first_nest_characters/sepidak_wing_v2.png) |

The showcase uses existing scenery as a stage. The Persian lines come from `R01_IDENTITY` and use native right-to-left labels and the bundled Vazirmatn fonts. The character sources remain separate from the optimized runtime parts. The gallery is rendered from the current Godot character scenes at 960 × 720; it is for animation review and does not simulate level travel.

## Rig and cue contract

| Actor | Scene and editable cues | Rig | World scale before camera zoom | Approx. 720p painted bounds |
| --- | --- | --- | --- | --- |
| Zal | [Scene](../../alborz/character_showcase/zal.tscn) · [Cues](../../alborz/character_showcase/zal_cues.tres) | 16 sprite nodes. Inherits the scene and joint paths for head, hair, scarf, limbs and coat. Three matching head textures and a new coat override the existing paint. | 0.225 | 42 × 56 px |
| Simorgh | [Scene](../../alborz/character_showcase/simorgh.tscn) · [Cues](../../alborz/character_showcase/simorgh_cues.tres) | 9 sprite nodes. Inherits body, neck, head, crest, tail, feet and both wing joints. The open wing swaps at each shoulder. | 0.31 | 131 × 107 px |
| Sepidak | [Scene](../../alborz/character_showcase/sepidak.tscn) · [Cues](../../alborz/character_showcase/sepidak_cues.tres) | 6 sprite nodes. Body carries neck, wings and feet. The compact tail stays attached to the body. Wing and beak swaps reuse the same joints. | 0.175 | 16 × 19 px |

Bounds are a single neutral pose at the demo exploration zoom of 0.794. They include the sprite rectangles and transparent margins. Sepidak’s world scale is new. Adjust it with the Game Director if visibility changes in the first playable layout.

- **Anchors.** Each scene origin marks the nominal ground contact in rig coordinates. Zal and Simorgh keep their parent offsets and joint paths. Sepidak’s body starts at `(0, -37)`, head at `(15, -33)` relative to the body, near wing at `(0, -5)` and far wing at `(9, -11)`. Both feet extend to about `y = 0` in the rest pose. Flight keyframes can lift sprite parts above the origin. The review scene moves Zal’s instance along an illustrative arc.
- **Animation entry point.** Call `play_cue(name, blend = 0.07)` once per state or conversation beat. It prefers the `nest/` library and falls back to inherited names. It returns `false` for unknown cues. Listen to the child `AnimationPlayer.animation_finished` on one-shot actions. The caller owns velocity, platform contact, input and any movement of the scene root.
- **Dialogue.** Key and blend gait, posture and gestures in the cue libraries. The adapter exposes `face` (0 neutral, 1 open/speaking, 2 concerned where available), `blink` (0–1) and `gaze` (−1 to 1). The small CanvasItem shader keeps glances and blinks localized to the eye. Simorgh speaks through head and neck motion. Zal and Sepidak use an alternate painted mouth pose. Use keyframes to combine these with arms, wings and posture.
- **Zal cues.** `breathing`, `walk`, inherited `run` and `jump`, `jump_anticipation`, `jump_ascent`, `fall`, `land`, `interact`, `speak`, `listen`, `happy`, `curious`, `concerned`.
- **Simorgh cues.** `breathing`, `look`, `wing_display`, `takeoff`, `flight`, `land`, `speak`, `listen`, `affection`. Inherited `idle` and `greeting` remain available.
- **Sepidak cues.** `idle`, `walk`, `hop`, `flap`, `short_flight`, `land`, `speak`, `playful`, `curious`.

## Game Director integration

1. Instance the three character scenes in the First Nest when its playable scene is ready. Feed state transitions from the existing controller and story events. Drive ascent, fall and landing from velocity and contact events, with anticipation limited by the current input timing.
2. Zal’s current controller hardcodes `res://zal.tscn`, writes joint poses for locomotion, and applies its own UV paint shader. Make the visual scene configurable at that boundary. Coordinate which tracks the controller and cue adapter each own. Avoid applying the existing UV retouching to replacement textures until its masks and the head material are checked together.
3. For the birds, call takeoff or hop, then enter flight as the scene moves the actor, then play land at the destination. Review the readable silhouette through wing swaps with the actual platform and dialogue framing.
4. Sample the full playable Nest again for contact resolution, continuous locomotion, animation blends, and release hardware performance. Character texture sizes are verified here. Level frame times and memory are still to be measured with the final scene. The wing transitions use pose swaps and can step visibly in enlarged shots. The dialogue system supports expression cues and simple mouth swaps, with no phoneme timing.

## Validation

- The [current Godot character validator](../../alborz/character_showcase/validate.gd) checks 12 transparent runtime PNGs, 35 character cues across 31 sprite nodes, animation track paths, pose changes, loop endpoints, and fixed scene anchors. Its result is summarized in [validation.md](../../studio/review/animations/validation.md).
- The character checks cover the isolated visual scenes and cue resources. They do not measure level performance, validate controller-driven movement, or certify the first playable level.
- The source art, output hashes, deterministic crop coordinates and rights status are recorded in the [character asset manifest](CHARACTER_ASSET_MANIFEST.md).
