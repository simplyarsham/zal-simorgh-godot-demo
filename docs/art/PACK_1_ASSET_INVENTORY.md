# Pack 1 Asset Inventory — Nest and Mountain Growth

## Scope and status

Pack 1 serves levels 1–3: The First Nest, Many-Voiced Forest, and Alborz Cliffs. It includes the shared character, terrain, interface, and effect foundations reused across those levels. The route budget is 25 minutes plus a five-minute allowance, within the 30-minute prototype target.

This is an inventory, not a production approval or a claim that Pack 1 is complete. Current production remains limited to The First Nest visual pilot and reusable foundations. Level 2 and 3 entries below are planning requirements only. Existing files are reuse candidates until they pass gameplay-scale, collision, style, and rights checks.

**Status terms:** *Present* means a matching file or system exists. *Reuse candidate* means an older/demo resource that still needs review and integration. *Missing* means no dedicated production asset was found in the repository. *Procedural* means Godot code, shaders, or particles can provide the visual without a new painted image.

## Shared foundations

| Asset family | Pack 1 need | Current repository status |
| --- | --- | --- |
| Playable and story characters | Young Zal, Simorgh, and Sepidak with consistent in-world scale, portraits or dialogue presentation, and the reviewed cues needed by levels 1–3. | **Present:** Phase 1B character parts, Godot scenes, cue libraries, and review gallery. Controller integration into a complete level remains unverified. |
| Forest and cliff characters | Noushin for the forest meeting; the shepherd for the cliffs story beat; a small goat group for the passage puzzle. | **Missing:** no dedicated Pack 1 art found for these characters or animals. The current level timing table treats the shepherd meeting as a core beat; retain the eagle encounter as optional/cut unless the Game Director changes that decision. |
| Environment depth | Sky, distant and near mountain ridges, moving clouds, a waterfall or stream view, playable terrain, and optional foreground foliage on separate depth layers. | **Reuse candidates:** `alborz/art/world/alborz.webp`, `cloud.png`, and `alborz/scripts/skyline.gd`. The panorama is a single image; individual production parallax layers and a separate waterfall asset were not found. |
| Modular ground and climbing terrain | Repeatable rock middle, left and right caps, vertical cliff/wall faces, climbable seams, broad safe recovery floor, and a thin one-way branch shelf. Match each visual top to its collision shape. | **Partial:** `rock_platform.png` and `terrace.gd` provide a starting strip and procedural geometry. A reviewed modular platform set and level-specific collision layouts are not present. |
| Trees and vegetation | Reusable trunk, roots, branch forks and canopy silhouettes; juniper, grass, flower and leaf clusters with enough variation for the nest, forest, and cliffs. | **Reuse candidates:** `juniper.png`, `grass.png`, `flowers.png`, and `branch.png`. A modular trunk/root/canopy kit, distinct climb forks, and nonrepeating variations are missing. |
| Shared interface and typography | Persian dialogue panel, speaker label, interaction prompt, current-control tutorial hint, brief collectible/checkpoint feedback, and one optional illustrated-book frame. Keep text live and right-to-left shaped in Godot. | **Present:** Vazirmatn fonts and license. **Reuse candidate:** older UI is drawn in `garden_demo.gd`; there is no approved reusable First Nest UI scene yet. Build simple frames, prompts, and transitions with native Godot UI. |
| Common effects | Readable jump/landing, branch pickup and repair feedback, wind direction, drifting leaves, water ripples/splashes, flower opening, stone movement, and clear enemy warning/recovery cues. | **Partial/procedural:** the demo draws some particles and cues. A reviewed, reusable First Nest effect set is missing. Prefer particles, tweens, and shaders over one-off raster art. |
| Checkpoint and interaction language | Unlit/lit checkpoint lantern, required-object prompt, optional-discovery marker, and save/continue feedback. Reuse the same shapes and states across the three levels. | **Procedural candidate:** `garden_demo.gd` draws a checkpoint lamp and interaction feedback. These are not yet a production component integrated with the pilot. |

## Level-specific asset checklist

| Level | Minimum scene assets and states | Current status and scope notes |
| --- | --- | --- |
| **1. The First Nest** | Main roost and small practice nest; damaged/repaired nest states; one branch pickup design placed three times; tree trunk, roots, forked branch and woven one-way shelf; solid ledges and a safe lower return path; pool/stream, bark or leaf water deflector, floating log, ripple/pattern states; checkpoint lamp; gust/leaf indicators; landing and repair feedback. Optional turtle with one book entry. | **Partial:** existing nest, branch, rock, and landscape images are candidates. No nest repair state pair, dedicated water/log/puzzle art, or turtle art was found. The turtle and book can be cut without blocking repair. |
| **2. Many-Voiced Forest** | Pack 1 tree and cliff pieces arranged as a canopy route; safe double-jump basin; blocked/open water path; flowers with closed and open platform states; Noushin dialogue actor; one Thorn Roller with rest, warning, rolling, and recovery poses; a visual route cue for bird calls or ripples. | **Partial:** juniper, grass, flowers, and generic bird code are candidates. Flower-platform states, water-route art, Noushin, and a Thorn Roller were not found. A small woodpecker silhouette is optional; ripples or sound can carry the cue with less art. |
| **3. Alborz Cliffs** | Reusable cliff faces, climbable seams and safe ledges; a small movable-stone set with its before/after route states; goat group and shepherd dialogue actor; one Stone Clinger with rest, preparation, attack, and recovery poses; dust or impact feedback. | **Partial:** rock strip and procedural terrace code are candidates. Goat, shepherd, movable-stone states, and Stone Clinger production art were not found. The trapped eagle is optional and excluded from the minimum pack. |

## Reuse and production rules

- Paint one branch pickup and place it three times; create nest repair through a clear swap or overlay rather than three unique branch assets.
- Reuse Pack 1 tree, rock, cloud, and ridge pieces across levels 1–3. Change layout, scale, overlap, light, and palette to avoid obvious repetition.
- Keep required and optional content distinct. The turtle/book, woodpecker, and trapped eagle are optional candidates; exclude them before cutting required route readability or story beats.
- Use one readable enemy design per planned encounter. Four distinct poses/states are enough to establish rest, warning, action, and recovery; avoid a large enemy animation library for this short prototype.
- Treat legacy files and demo drawing code as candidates, not approved finished assets. Preserve their source, test art and collision together at the 1280 × 720 logical view and 0.794 exploration zoom, and keep source artwork separate from optimized runtime files.
- Do not generate the Level 2 or Level 3 assets as part of the current First Nest pilot. Review and approve the completed Pack 1 scope before expanding production beyond the first realm.

## Repository reference

The current art files are under `alborz/art/`; procedural candidates are under `alborz/scripts/`; Phase 1B character sources, review renders, and provenance are indexed by the [character handoff](FIRST_NEST_CHARACTER_HANDOFF.md) and [character asset manifest](CHARACTER_ASSET_MANIFEST.md). The story and route source is [LEVEL_DESIGN.md](../LEVEL_DESIGN.md).
