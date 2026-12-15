# Godot art specifications and production safeguards

These are proposed production standards for the jam. Measurements refer to the current source or matching local artwork. Verify projected sizes, motion and performance in the approved build before changing any art.

## Composition at gameplay scale

The [project](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/alborz/project.godot#L13-L26) uses a 1280 × 720 canvas, Compatibility rendering and a 60 FPS cap. The [demo camera](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/alborz/scripts/garden_demo.gd#L219-L225) uses 0.794 in exploration and 1.0 in the old duel. At 1920 × 1080 multiply world extent by zoom and 1.5. The estimated 55-pixel explorer at 720p is about 83 pixels tall at 1080p. Confirm with a capture before repainting.

**Size by use.** Map each texture to its largest visible on-screen bounds after the actor transform, camera and output scaling. Aim for one source texel per output pixel at that size, with a small margin for movement. Use larger working masters for editing. Crop transparent margins only when the offset is recorded. Keep the existing parts at their current resolution for the first comparison.

**Starting sizes.** Keep the existing 2022 × 778 mountain panorama, 1280 × 192 rock strip and 455 × 151 nest as initial candidates. Check the mountain crop during pans. A new full-screen still should cover 1920 × 1080. Start dialogue portraits at 384 × 384 if displayed within that box. Prefer 32–64 px pickup symbols, 64–128 px small effects and 256–512 px modular scenery where the display size supports them.

**Depth.** Keep the far skyline, moving cloud and waterfall, near ridge, playable ledges and optional foreground separate. Trial camera travel fractions of 0.1, 0.25, 0.5, 1.0 and 1.1 respectively. Keep the UI fixed. Test seams at both ends, slow scrolling and reduced motion. Adjust existing skyline drawing before adding more layers.

**Palette proposal.** Anchor outlines in ink `#16243A`, paper in `#F5E7C8`, scarf in `#B54332` and hair in warm white `#FFF8EA`. Try ochre and juniper for realms 1–3, indigo and turquoise for 4–6, then slate, ember and apricot for 7–9. Vary form, materials and light within each group. Check contrast in grayscale and preserve shaded outlines against snow.

## Character model sheets and performance

**Reference package.** For Zal, Simorgh and Sepidak, start with profile, front and three-quarter views, scale lineup, color swatches, proportion landmarks and key expressions. Add a rear view only where visible. Map face, eyes, hair mass, collar, scarf, elbows, knees and soles for Zal. Map beak, crest, shoulder, wing fold, tail and feet for both birds. Keep the same identity in portraits and cutscenes.

**Acting.** Use curious, delighted, doubtful, hurt and quietly confident poses for Zal. Show Simorgh listening by lowering her head to his eye line. Give Sepidak a shorter crest and quick hops. Let Sam kneel and allow space for Zal’s hesitation. Carry the established white hair into infant, player, painted portrait and closing still.

**Animation choice.** Reuse the segmented cutout rig for consistency and low redraw cost. Add a small number of hand-painted swaps for a blink, mouth, open wing or difficult silhouette. Full skeletal deformation could soften wing bends but adds weights and testing. An entirely hand-drawn sequence gives freedom for a rare gesture and costs many more drawings. Reserve that option for a demonstrable failure of the hybrid approach.

**Rig contract.** Preserve [named joints and pivot data](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/alborz/README.md) for Zal’s 16 moving parts and Simorgh’s 9, using 17 unique paintings. Retain the root at the foot contact and offsets relative to parent pivots. Keep normalized pivots measured from the top left, draw order and near/far limb separation. A trimmed sprite must compensate its origin by the same crop offset. Test both directions without changing the existing player collision.

**Controller integration.** The [controller](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/alborz/scripts/zal_controller.gd) applies pose changes over animation tracks. Preserve the 0.225 normal rig scale and 24 × 62 world collision as starting values. Place the planted foot on the contact line. Compare a frame overlay before and after each adjustment. Anchor flight, roaming creatures and pickups to their existing scene origins. Fix the drawing when hitbox and art disagree. Refer gameplay changes to the Game Director.

**Movement coverage.** For the Nest, prioritize idle breath, walk and run contacts, jump takeoff, rise, apex, fall, grounded recovery, reaching, dialogue and a curious glance. Let hair and scarf follow the body. Keep anticipation within the current input timing. Show later confidence through a steadier gaze and landing.

**First Nest practice.** Use a clear wall contact, compressed wall launch, a second jump accent, extended glide silhouette, directional dash, and distinct defend, dodge, recoil and recovery poses during the branch hunt. Review existing attacks against approved mechanics before retaining them. Avoid showing possession of the farewell feather early. Preserve enemy rest, warning, motion and recovery intervals.

**Birds.** Keep Simorgh’s idle and greeting. For takeoff, lower the body, unfold the wing and lift the feet. For landing, spread the feathers and settle the weight. Use a separate open-wing painting if rotating the folded wing breaks anatomy. Keep wingbeats legible behind the child.

## Readability and effects

**Terrain.** Build from the [terrace geometry](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/alborz/scripts/terrace.gd). Use left cap, repeatable middle and right cap over independently tiled rock faces. Keep a continuous warm lip over solid mass, a thin woven lip with open space below a pass-through shelf, and vertical grip seams on climbable faces. Anchor the top to collision. Keep hanging decoration away from jump arcs.

**Interaction.** A bracket and a hand prompt mark a usable object. Match a required object’s contour to the empty socket where it belongs. Give optional discoveries a small page fold. Hint at secrets with a broken pattern or moving leaves. Show a checkpoint changing from an empty lantern to a steady flame. Use a sheltered unbroken landing for a safe zone and a speech marker for a nearby speaker.

**State and direction.** Show damaged, available and completed states through physical changes, such as a gap closing in the nest. Leaves and cloth point with wind. Foam and drifting wood show water flow. Use jagged profiles and a repeating preparation pose for danger. Match the reach and onset to existing behavior. Avoid warning through hue or sound alone.

**Dynamic effects.** Use small particles for dust, feathers, sparks and impacts, animated strips for fire or flowing edges, and restrained shader motion for water, magic and heat. Reserve full-screen effects for exceptional transitions. Show feedback near the relevant actor. Limit simultaneous translucent layers, reduce flashes and shake, and test with sound off.

**Persian interface.** Retain Vazirmatn Medium for copy and ExtraBold for headings. Start at 24–28 logical pixels for dialogue at 720p and test actual output. Use right-aligned shaped text, separate key glyphs, generous baselines and an opaque ink panel with a thin manuscript border. Keep letters live in Godot. Test the longest line, numbers, punctuation, mixed direction prompts, reveal, skip and replay. Use the same focus treatment for menus, pause, settings, credits and the illustrated book.

## Source and runtime rules

**Preserve sources.** Keep `studio/sheets/` untouched. Existing master dimensions are Zal 1254 × 1254, Simorgh 1536 × 1024, infant 1774 × 887, family and flora each 2172 × 724, and sky 2022 × 778. Keep studies in `painted_proofs/` and new approved masters under `studio/source/<group>/`. Keep editable layers and lossless exports. Store comparisons under `studio/review/<revision>/` outside the runtime project.

**Runtime paths.** Retain `alborz/zal.tscn`, `alborz/simorgh.tscn` and `alborz/art/{zal,simorgh,sam,baby,world}/`. Extend only where needed with `art/world/r01_nest/`, `art/characters/sepidak/`, `art/ui/`, `art/fx/` and `art/story/`. Use lowercase ASCII snake case and stable names such as `nest_repaired.png`. Put versions on masters such as `nest_repaired_v003.png`. Keep source references to the matching narrative IDs.

**Import.** Use true-alpha RGBA PNG for painted cutouts and UI. Use opaque WebP for broad backgrounds if gradients survive comparison. Match the inspected lossless imports for sprites with alpha-border correction, straight alpha and linear filtering. Keep UI mipmaps off. For heavily reduced art compare mipmaps against shimmer at camera scale. Do not apply a second runtime conversion without profiling.

**Known dependency.** The [Zal controller](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/alborz/scripts/zal_controller.gd#L50-L63) builds mipmaps and cleans transparency at runtime. The [paint shader](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/alborz/scripts/zal_paint.gdshader#L22-L47) masks and tints parts by texture coordinates. Check masks before repacking, recropping or retinting. Keep character parts separate in the pilot.

**Atlas policy.** Start with individual textures. If measured draw calls justify packing, group small UI or effect frames by filtering, material and lifetime. Start with a 1024 px page, two pixels of edge extrusion and a four-pixel gap. Disable rotation and preserve pivots. Increase padding or separate textures if mipmaps bleed. Keep animation canvases and contact points aligned.

**Memory.** A decoded 1920 × 1080 RGBA8 image uses about 7.9 MiB before mipmaps. A full mip chain adds about a third. Profile simultaneous backgrounds, duplicate actor caches and transparent overdraw before reducing resolution. Prefer removing hidden layers and idle effects before shrinking readable art.

## Generation, rights and recovery

**Production access.** The built-in image generation tool and skill are present. Recheck availability and approved reference access at production time. Use the built-in workflow for painted raster generation and edits. Do not install services, use paid external APIs or incur extra charges without permission. If unavailable, reuse cleared work or report the missing painting.

**Provenance.** For each source and output, record ID, purpose, creator, source URL or file hash, reference permission, date, exact prompt, tool and version when exposed, output ID, edits, dimensions, alpha, crop, anchors, license, attribution, reviewer and status. Separate original, licensed, generated and research-only material. Preserve the font license. Unknown rights block inclusion until resolved or replaced.

**Staging.** The [slicer](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/studio/slice.cjs#L49-L62) targets runtime files and expects local rock and juniper proofs. Verify those inputs exist in the isolated checkout. The [exporter](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/studio/export.cjs#L52-L54) overwrites both scenes and pivots. Run equivalent deterministic processing only against a mirrored staging tree under `studio/staging/<revision>/`. Compare and promote explicitly reviewed files only. Do not run these defaults on the working project.

**Automated checks.** Compare a manifest against actual files and hashes. Flag missing sources, case collisions, duplicate content, zero-sized images, unintended opaque backgrounds, empty alpha, border contamination, unsupported sizes and atlas bleed. Check pivot bounds, frame alignment, joint names, track targets, resource paths, import flags, fonts, licenses and shader references. Treat intended duplicate limb reuse as documented.

**Engine checks.** Import a clean copy with the matching Godot version. Load both rigs and the pilot, inspect errors and warnings, compare approved poses on dark and light backgrounds and capture the playable path. Preserve the team’s baseline route and recovery tests for the five-passage reference. Require separate coverage for the new route. Revert only the affected art set to the last accepted manifest on failure.

## Shared documentation

Use the [game design](../GAME_DESIGN.md), [Persian script](../NARRATIVE_FA.md), [technical architecture](../TECHNICAL_ARCHITECTURE.md), and current [Pack 1 asset inventory](PACK_1_ASSET_INVENTORY.md) as references. Keep approvals and unresolved design choices in shared repository notes so the Game Director can review changes independently. The additional documents below are optional follow-ups, not prerequisites for the current First Nest pilot.

- `docs/ART_BIBLE.md` covers the visual promise, historical boundaries, palette, materials, texture, lighting, composition, UI, effects, reference frames and review criteria.

- A later whole-game `docs/ASSET_INVENTORY.md` could track IDs, counts, priorities, reuse, dependencies, owner, revision and acceptance evidence across all three packs.

- `docs/CHARACTER_DESIGN.md` holds scale, turnarounds, expression sheets, silhouette rules, separated parts and portrait continuity.

- `docs/BIOME_DESIGN.md` maps each realm to materials, layers, interactions, enemies, hazards, landmarks and transitions.

- `docs/ANIMATION_GUIDELINES.md` defines pivots, state timing, foot contacts, secondary motion, warnings and effect boundaries.

- `docs/ASSET_PROVENANCE.md` records sources, references, prompts, rights, tool history and release credits.
