# Visual direction and asset priorities

## Pack 1 playtest direction

Check each new asset in a gameplay screenshot alongside the approved cast, terrain and interface. Match the painted texture, light direction, scale and contrast of its surroundings. Give each object a reason to be there. Align visible surfaces with collisions and keep water inside its banks. In the forest, connect the aqueduct, lanterns and bridges through weathered turquoise tile, warm brass, timber and ivy. Reserve the strongest accents for hazards and interaction cues.

Keep the in-world character shapes unanimated during movement testing. Use illustrated portraits in the Persian dialogue letterbox and tutorial prompts. The production milestones below describe the earlier character pilot.

Approved visual direction for the nine-realm prototype. The current production package covers the First Nest character foundation and reusable character systems. Later realm entries describe planned needs and reuse opportunities; they are not assets already produced. Keep implementation in The First Nest until its complete visual pilot is reviewed.

## Phase 1B delivered for review

The three First Nest characters have an isolated Godot showcase and editable cue libraries. The [character handoff](FIRST_NEST_CHARACTER_HANDOFF.md) records rig anchors, playback cues, integration boundaries and the rendered review material. The [character asset manifest](CHARACTER_ASSET_MANIFEST.md) tracks the new painted parts, source sheets, prompts and hashes.

The complete first-pack list for levels 1–3, including present reuse candidates and missing art, is in the [Pack 1 asset inventory](PACK_1_ASSET_INVENTORY.md). Its Level 2 and Level 3 entries are planning only; current asset production remains scoped to The First Nest pilot.

## What the existing art can carry

**Retain.** The [painted cast and source sheets](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/alborz/README.md) already share warm contours, detailed feathers and botanical patterns. Keep the two infant poses, three Sam poses, Simorgh’s crest and tail, Zal’s hair and scarf, and the segmented rigs where they pass inspection. Confirm usage rights before release.

**Refine.** The [pose study](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/zal_poses.png) shows an elongated figure. Give the young Zal a shorter torso, fuller cheeks and a larger head relative to the body. Test the profile, planted foot and scarf separation at camera scale. Adjust the existing parts before considering a redraw. Recheck the shader masks after any change.

**Replace selectively.** The flat animal silhouettes in the [creature capture](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/creature_0.png) sit uneasily beside the painted cast. Keep the motion cues, then match the contour weight and shadow shapes. The [opening capture](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/summit0.png) places a bright collectible close to the HUD. Move decorative detail away from ledges and keep the story feather for the farewell.

**Regenerate only if needed.** Check the branch, rock platform, nest and mountain painting for usable crops and edges. Request new painted surfaces only where stretching, missing depth or old masks prevent reuse. Use separate painted pieces for Sepidak and the old turtle if existing sheets cannot supply them.

These observations use stored captures from different builds and static inspection. They do not establish current gameplay quality, rights clearance or performance.

## Proposed visual direction

Give the mountain broad bands of atmospheric color. Use fine ink contours on figures, chipped bands of stone below ledges and small floral repeats at cuffs and hems. Keep the face, hands and landing edge clear. Reserve the richest pattern for the illustrated book, story close-ups and Garden.

Use one family of pigments across three emotional phases. Carry a recognizable mountain profile and the direction of running water across transitions. Keep the scarf red and hair white in every light. Change the local backdrop behind them when they lose contrast.

**Cultural grounding.** [The Met’s Nest folio](https://www.metmuseum.org/art/collection/search/452627) and [Berlin’s Simorgh study](https://islamic-art.smb.museum/en/story/shahnameh-simurgh-painting) offer examples of family groupings and varied plumage. Study how eye lines connect the figures. Give Simorgh an attentive head tilt and a wing that shelters the chicks without covering Zal.

**Craft and landscape.** [Safavid silk](https://www.metmuseum.org/fr/essays/silk-textiles-from-safavid-iran-1501-1722) offers examples of repeated floral designs. This is a later artistic influence. The costume is an invention. [Alborz geography](https://www.iranicaonline.org/articles/alborz-geography/) supports a dense, layered forest and drier slopes. The route and architecture belong to mythic Alborz.

**Story provenance.** Use [Iranica on Zal](https://www.iranicaonline.org/articles/zal/) and [Simorgh](https://www.iranicaonline.org/articles/simorg/) to distinguish traditional material from the adaptation. The exact childhood age, scarf, Sepidak, additional companions and realm puzzles belong to this game. Review cultural claims and Persian quotations with a qualified reader.

## Asset priorities

**Pilot essentials.** Establish a child profile and color reference for Zal, a wing pose and face study for Simorgh, a distinct Sepidak silhouette, a scale lineup and a gameplay composition with Persian dialogue. These concept references guide approval and stay separate from the playable layers.

**Pilot runtime assets.** Reuse the rigs and test new parts against established pivots. Separate the distant peaks, waterfall, cloud, perch, solid cliff, thin shelf and foreground leaves. Reuse juniper, grass and flowers. Supply Sepidak, the turtle, one branch pickup used three times, a broken and repaired small nest, a lantern, an interaction cue and a Persian dialogue panel. Include a landing puff, scarf follow-through, leaf movement and a light waterfall mist.

**Reusable across the route.** Prioritize solid and one-way surfaces, cliff ends, climbing edges, foreground masks, checkpoint states, interaction and optional discovery symbols, book frames, effect templates and shared animation poses. Keep distant decoration, alternate flowers, extra costume patterns and elaborate transitions optional.

**Three packs maximum.** Build from the Nest foundation and reuse it across the [nine short levels](../LEVEL_DESIGN.md#prototype-pacing). The assignments below are proposed. Use fewer packs if existing pieces work. Count shared rigs, UI, effects and platform geometry within A. Reuse those files directly throughout B and C. Treat the detailed ideas below as choices within each pack. Prioritize one recognizable landmark and one action per level.

| Pack | Levels | Pieces to reuse |
| --- | --- | --- |
| A · Nest and Alborz | 1–3, return in 9 | Fit the same branches, cliffs and mountain layers into a nest bowl, vertical canopy and exposed climb. Reuse the cast and the assembled Nest at the reunion. |
| B · Water and reflection | 4–6 | Reuse A’s rock shelves with channels, pools, patterned stones and reflected light. Turn the river into an enclosed cave and then a painted courtyard through framing and color. |
| C · High passes | 7–9 | Reuse A’s ridges and B’s gate with cloth, gusts, steam and dawn lighting. Frame the dragon from shelter. Include the Sistan still here. |

### Belonging and exploration

1. **Simorgh’s Nest.** Honey light and muted blue ridges. Woven edges and cupped branches lead to the repaired nest. Separate the upper perch from the distant falls. The forest canopy rises beneath the exit.

2. **Juniper Forest.** Moss, cedar green and dappled sun. Tall trunks divide the vertical path. Add Noushin, a woodpecker, a Thorn Roller that opens its spines, a blocked stream and flowers that unfold into platforms. Tree roots expose the rock face ahead.

3. **Alborz Cliffs.** Dry ochre and blue shadows. Repeat vertical seams on climbable walls. Add the shepherd, goats, movable stones, the crouching Stone Clinger and optional trapped eagle. Look down toward the river.

### Uncertainty and discovery

4. **Running Waters.** Jade pools and pale wet stone. A floating log and foam show current direction. Add Aban, signed gates, a wheel, a garden channel and a moving platform. Let the falling water darken into the cave mouth.

5. **Cave of Echoes.** Indigo rock and reflected amber light. Keep dry ledges visible. Add a lamp, three patterned stones, distinct light responses and the Echo Div’s dispersing silhouette. Reflections resolve into the garden pool.

6. **Garden of Miniatures.** Lapis tile, madder red and warm paper. Use a courtyard with a central pool, three missing color areas and their restored states, the Painter, Storyteller and a portrait that keeps Zal’s hair white. The page edge gives way to moving cloth.

### Courage and homecoming

7. **Wild Wind Pass.** Slate, cloud white and weathered cloth. Align leaves, flags and bent branches with the gust. Include the pass hawk, windmill and moving ledge. Warm air from the next pass disturbs the clouds.

8. **Dragon’s Passage.** Iron red and smoky violet. Frame the dragon and shelter together. Show an expanding chest, vent steam, safe recesses, cooling water and the optional trapped tail. The steam clears into snow.

9. **Dawn Peak and return.** Rose dawn and cool snow. Repeat the mountain profile and Nest from the opening. Use the same child rig with steadier posture. Reuse kneeling Sam and plan a distinct farewell pose for Simorgh. Check feather timing against the Persian scene.

**Cinematic assets.** Reuse infant and Sam plates in the rescue and seasonal montage. Budget a dream insert, a homecoming composition, a farewell and descent using the cast, and one new Sistan closing illustration after the descent. Keep the optional years-later epilogue outside the required childhood asset count.

## Gameplay references

Use [GRIS](https://www.gamereactor.eu/news/715353/What%2Bdoes%2BGRIS%2Bmean%2BWe%2Btalk%2Bto%2BNomada%2BStudio/) to study emotional color changes and [Rayman Origins](https://www.cgw.com/Publications/CGW/2012/Volume-35-Issue-5-Aug-Sept-2012-/Fine-Tooning.aspx) for how posed painted parts preserve silhouettes. [Rayman Legends](https://store.steampowered.com/app/242550/Rayman_Legends/) suggests timing moving leaves and branches as a sequence that stays readable with audio muted.

Study [Celeste’s player feedback](https://github.com/NoelFB/Celeste/blob/master/Source/Player/Player.cs#L1131-L1151) for cues near the player. A curl of wind can signal readiness while Zal’s hair stays white. Use [Nintendo’s movement discussion](https://www.nintendo.com/sg/interview/aqmx/02.html) to check facing direction and [Ubisoft’s accessibility discussion](https://news.ubisoft.com/en-us/article/5vqDY410zawiRST6wzTH1H/prince-of-persia-the-lost-crown-accessibility-spotlight) to test lower background contrast and multiple warning cues. Develop all artwork independently.
