# The First Nest · Visual approval

## Reference sheets

| ID | Sheet | Design to review |
| --- | --- | --- |
| R01-ZAL-REF | [Young Zal](zal_reference.png) | One child design, apparent age 8–10. White hair, rust-red scarf, cream coat with simple cuffs and hem, and clearly separated boots. |
| R01-SIMORGH-REF | [Simorgh](simorgh_reference.png) | Copper crest, ivory breast and slate-teal wing. Use the folded side view for the gameplay silhouette and the bowed study for the greeting. |
| R01-SEPIDAK-REF | [Sepidak](sepidak_reference.png) | Small cream chick with one copper curl, teal wing tips and broad feet. The hop and landing convey the chick learning by doing. |
| R01-NEST-COMP | [Gameplay composition](first_nest_composition.png) | Morning ridges and waterfall, a solid cliff lip, a thinner branch shelf, the family group, turtle, lantern, twig pickup and practice nest. |

## Readability and rig handoff

The composition is painted at roughly the expected exploration camera scale. Zal’s visible height is about 66 pixels in the 941-pixel image, equivalent to about 51 pixels at 720p. The baseline estimate was about 55 pixels. Verify the actual scale, terrain collision and jump reach in Godot.

Use the clothing, faces and silhouettes as design references. Keep the existing named joints, foot anchors, pivots, draw order and animation tracks. Check the scarf overlap and hand separation in idle, run and jump. Keep the longest feather curls out of the landing silhouette. Simorgh’s open wing study is a candidate for a pose swap. Keep Sepidak’s body, wing and feet separable for the hop and landing.

Give the upper branch shelf its own thin woven profile and clear space below. Its edge and the twig pickup still need an in-engine contrast check. The empty dialogue band marks UI space. Shape and render the approved Persian lines in Godot with Vazirmatn. The concept does not establish collision, parallax, practical texture sizes or runtime performance.

The [GitHub art plan](https://github.com/simplyarsham/zal-simorgh-godot-demo/tree/docs/art-direction-jam-plan/docs/art) and the [Persian script](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/docs/zal-simorgh-overhaul/docs/NARRATIVE_FA.md) guide these concepts. The GitHub demo uses a 1280 × 720 logical view. The local project is an earlier puppet study. Use the GitHub project as the playable integration baseline.

## Provenance and review status

Built-in ImageGen, 2026-12-14. Exact model version was unavailable. The owner approved this Phase 1A visual foundation. These sheets and the composition remain opaque concept references, not runtime sprites. Phase 1B transparent runtime art, cue resources and the current Godot checks are documented in the [character handoff](../../../docs/art/FIRST_NEST_CHARACTER_HANDOFF.md), [asset manifest](../../../docs/art/CHARACTER_ASSET_MANIFEST.md) and [validation log](../animations/validation.log). Release rights for inherited and generated artwork still need the project owner's review before distribution.

| File | Dimensions | Output ID | SHA-256 |
| --- | --- | --- | --- |
| `zal_reference.png` | 1536 × 1024 | `exec-cbb236de-bf54-40c6-bfe7-e892e014eaea` | `12df068504b5800cd87301d2a9a45170eaf4d1e7b52135dcd9781ece9011acc0` |
| `simorgh_reference.png` | 1774 × 887 | `exec-1e7a57f7-a762-41d8-a837-efe5a6b2aa93` | `6299693e08f2064cd9131a3136916897054110acdf96c87d14fad045736e2e68` |
| `sepidak_reference.png` | 1774 × 887 | `exec-4d97b7b0-2afe-491f-9633-218127ccc229` | `5fd3dbc2824da15c6e407434eac27693a92f66d410e294effa592c52d4821d47` |
| `first_nest_composition.png` | 1672 × 941 | `exec-a2c8be2a-5995-4c1c-924e-f1c023461e46` | `5dce5c5eecde2bbf2d40d7c718a48df6fc7847f8cb20dc4d742e7c1a1d6d7e50` |

- [Existing painted cast contact sheet](../../../painted_proofs/asset_contact.png) informed all three character sheets. SHA-256 `50f3f01e66976c9ec205c191e7ada79c746c776812d32c8cd453e0205538de0e`.
- [Existing environment study](../../../painted_proofs/level_concept.png) and the three character sheets informed the first composition. SHA-256 for the environment study `02b48a2ca8e6f6ff390e0ce3718b3dd698d857ab53e49af7cbdbb8cc60870334`.
- The first composition, output `exec-3a4f9f30-8e4a-4f3f-a038-b61614b822ac`, was revised once in ImageGen to match exploration framing. The selected files were copied from the original outputs without resampling.

## Generation prompts

### Young Zal

```text
Use case: stylized-concept. Create one landscape character reference sheet for the original Godot game Zal & Simorgh: Child of Alborz, for art-direction approval. Image 1 is the project's own existing painted art contact sheet, a reference for identity and medium. The visual language is Iranian miniature-inspired ink contours and matte opaque gouache, with strongly legible outer shapes, broad masses of color, fine restrained feather or textile details. Clean ivory paper study background, neat aligned studies with ample gutters, no captions or generated writing, no watermark, no frame. Keep every body fully in frame. Main views should represent exactly the same character with consistent landmarks and palette. Add a row of 5 flat color swatches. No decorative objects.
Subject: Young playable Zal, Iranian boy who reads as age 8–10. Evolve the reference's elegant cream floral robe, white hair, rust-red scarf, brown leather boots and warm olive complexion. Use a proportion around 5 heads tall, compact torso, rounded cheeks, brows and a gentle youthful jaw, distinct few swept-back chalk-white hair locks around the ears and shoulder, no headwear. Keep the hair visibly white throughout. A warm ivory knee-length coat with small madder floral embroidery only at cuffs/hem, narrow ochre textile sash, cream trousers and flexible warm-brown boots. One short rust-red scarf with a single tail, clear of the legs and hands. Layout: four full-body views in one aligned lineup, front, right-facing game profile with both feet grounded and elbows readable, three-quarter, back. Below them, three small face studies with curious attention, open delight, and quiet determination. Consistent hem, scarf wrap and hairstyle. The profile must read at a tiny in-game size. No older adolescent proportions, weapons, armor or magical glow.
```

### Simorgh

```text
Use case: stylized-concept. Create one landscape character reference sheet for the original Godot game Zal & Simorgh: Child of Alborz, for art-direction approval. Image 1 is the project's own existing painted art contact sheet, a reference for identity and medium. The visual language is Iranian miniature-inspired ink contours and matte opaque gouache, with strongly legible outer shapes, broad masses of color, fine restrained feather or textile details. Clean ivory paper study background, neat aligned studies with ample gutters, no captions or generated writing, no watermark, no frame. Keep every body fully in frame. Main views should represent exactly the same character with consistent landmarks and palette. Add a row of 5 flat color swatches. No decorative objects.
Subject: Simorgh, Zal's adult foster mother, recognizable from the reference bird. A patient alert gaze, pale hooked beak, curved copper-gold two-to-three plume crest, soft ivory breast, muted slate-teal layered flight feathers with ochre/copper edges, and graceful swept copper-and-teal tail. Give the body grounded weight, front feet able to perch, gentle protective presence. Layout: a large left-facing folded-wing gameplay profile as the clearest pose, front and three-quarter views at matching perch baseline, one smaller side view of head lowered in greeting, a separate clear open-wing pose to show the wing's fold and primary feathers. Keep her bird anatomy and face consistent. Distinct masses for head, crest, neck, body, wings, tail and feet to guide an existing cutout rig. Avoid flames, humanoid anatomy or literal crowns.
```

### Sepidak

```text
Use case: stylized-concept. Create one landscape character reference sheet for the original Godot game Zal & Simorgh: Child of Alborz, for art-direction approval. Image 1 is the project's own existing painted art contact sheet, a reference for identity and medium. The visual language is Iranian miniature-inspired ink contours and matte opaque gouache, with strongly legible outer shapes, broad masses of color, fine restrained feather or textile details. Clean ivory paper study background, neat aligned studies with ample gutters, no captions or generated writing, no watermark, no frame. Keep every body fully in frame. Main views should represent exactly the same character with consistent landmarks and palette. Add a row of 5 flat color swatches. No decorative objects.
Subject: Sepidak, one of Simorgh's chicks, curious and clumsy, learning to fly. Create an original baby bird that visually belongs with the adult Simorgh in the reference. Cream down, a round pear-shaped body, a single short copper curved tuft, muted slate-teal wing tips, stubby copper tail, small soft ochre beak, dark alert eyes and broad grounded ochre toes. Simplify the head to one tuft and the tail to a few short feathers. Visually about one third of young Zal's apparent height, readable at a very small gameplay scale. Layout: aligned front, right-facing gameplay profile, three-quarter and rear portraits of the full body, plus two small full-body action poses, a poised two-foot hop and an awkward wings-out landing. No outfit, jewelry, halo or text. Ink and gouache with a few broad graphic value groups, characterful expression through gaze and posture, no generic cartoon treatment.
```

### Initial composition

```text
Use case: stylized-concept. A single 16:9 screen composition for art approval, The First Nest in the original 2D game Zal & Simorgh: Child of Alborz. Match the characters from image 1 (young Zal, exact white hair, rust scarf and cream coat), image 2 (Simorgh's identity and folded-wing pose), and image 3 (Sepidak). Image 4 is the project team's environment craft reference; preserve its ink and gouache painting, but compose a new, closer-to-play view with less ornament and more legible feet and ledges. Show the real scale of a side-view fixed exploration camera: Zal is a small figure whose full standing height is only 7.6 percent of the frame height, about 55 logical px within a 720p viewport. Sepidak beside him is about a third of Zal's height. Simorgh is about twice Zal's height including crest, perched facing him on the far side of the main ledge, lowering her head attentively. A small optional old turtle with sage gray shell remains near a flower at the left, away from the mandatory route. Show all the characters only once. The moment is a quiet first exchange, not a battle or heroic pose.
Composition: a morning mountain ledge. Solid walkable cliff occupies the middle third with a clear continuous sandstone top lip. Below the lip, chunky slate and ochre rock make it visibly solid. One narrow woven upper branch shelf to the right, with air underneath and a short safe gap. Give the player and camera space. The ancient large nest is in a fork to the right behind Simorgh and the separately visible small practice nest has a clearly broken rim. One forked twig pickup rests on the nearby reachable shelf with a restrained pale ring; one small amber checkpoint lantern rests away from that pickup. No feather collectible. Keep white hair against a mid-value blue-green mountain and the characters' feet on strong edges. Behind them, warm pale dawn sky, cool faded distant Alborz silhouettes, nearer juniper ridges and a soft waterfall well behind the play path. One dark foliage corner in front adds depth and stays below the playable surface. Warm paper lights, slate-blue air, clay sandstone and muted juniper. Resist bloom, clutter, isometric camera, excessive contrast far away or sky ornaments. Subtle dust or leaves only, kept off the platform lips.
Reserve the bottom 13 percent of the frame for a restrained translucent dark-indigo dialogue bar with a thin ochre line; leave its interior empty to indicate where real right-to-left Persian text will sit in Godot. No generated letters, numerals, labels, controls, mock platform UI or logos. Sharpest detail at the gameplay plane. Return one scene with no outer sheet margins, a visual target for Godot and intentionally painted rather than photographic.
```

### Composition revision

```text
Use case: precise-object-edit. Image 1 is the exact composition to revise. Make a very wide 16:9 platform-game exploration view from this existing art, with a much more distant camera. The trio currently take about a quarter to a third of the frame's height. Reduce ALL THREE characters to about one THIRD of their current apparent height. At 720 pixels tall Zal should be only about 55 pixels tall (7.6 percent of the entire image height); he must read as a tiny white-head and red-scarf dot of a playable boy, dwarfed by terrain and sky, occupying one of 13 equal imaginary vertical units. Make Sepidak shorter still at about 20 pixels, and Simorgh about 105 pixels. Also reduce the lantern, branch and turtle proportionally so they read as small play objects. Do not zoom the boy back up to feature him. Keep the same costumes, poses, warm edge of sandstone, dark bird outlines, blue Alborz ridges and waterfall. Recompose for the distant view: keep feet on a shared solid ochre ledge, a distinctly thin woven branch shelf with open air beneath it on the right, a reachable twig cue, one small broken practice nest, the big roost behind it and a simple blank low indigo dialogue band. Reveal more mountain, an open sky and more distinct modular ledges with a clear safe landing. The landscape should be quiet behind the small actors. Preserve matte painted textures and Persian miniature influence. No rendered text or logos, no labels, no duplicate characters. The only approved change is framing and visual scale, with landforms adjusted to fit.
```
