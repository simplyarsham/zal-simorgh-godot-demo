# Zal & Simorgh — Jam Art Direction Plan

Give *Child of Alborz* an original, hand-painted Persian fantasy identity that children can read in motion. Zal remains playable, with white hair throughout the story of self-acceptance.

## Production status

The owner welcomed the [Pack 1 concept collection](../../studio/review/pack_1_concepts_v01/index.html). Its nine boards cover the three levels, terrain, interactions, movement, cast, story and interface. Use these as visual references for the Nest pilot and reusable kit. Production assets and in-engine review remain pending.

Use the [story, art and animation checklist](STORY_ASSET_CHECKLIST.md) to track all three packs against the Persian dialogue. It covers the opening through Sistan, with separate tasks for artwork and movement.

Phase 1A's visual direction and concept references are approved. Phase 1B has produced the First Nest character foundation, editable animation cues, and the review gallery. See the [character handoff](FIRST_NEST_CHARACTER_HANDOFF.md), [asset manifest](CHARACTER_ASSET_MANIFEST.md), and [animation gallery](../../studio/review/animations/index.html).

The current character scenes and game-scale composition are art assets for review; they are not core level designs or a finished playable level. The modular Nest environment kit, interactive objects, full UI/effects set, and assembled in-engine visual pilot remain to be produced. Keep implementation within The First Nest and reusable foundations until the visual pilot is reviewed. Do not start the other eight realms in this package.

## In scope

- **Preserve the strongest existing work.** Retain 25 moving parts built from 17 paintings, subject to quality and rights checks. Reuse the infant and Sam plates, terrain geometry and layered sky. Refine the older-looking Zal, mismatched creature finishes and competing bright details near the HUD.

- **Artistic evolution.** Keep Zal and Simorgh recognizable while improving proportions, clothing, expressions and painted detail. Preserve Zal’s white hair across gameplay, dialogue and cinematics. Reuse the segmented rigs where practical.

- **One playable childhood design for the jam.** Zal looks 8–10 in The First Nest. Show growing confidence through posture, expressions and movement across the nine realms. Preserve his white hair and red scarf. The illustrated opening shows infancy separately.

- **Nine connected realms.** Move from warm, sheltered places to cooler reflective settings, then through ember and dawn. Change the materials, silhouettes, landmarks and actions in each place. Keep the path, dangers and interactions recognizable by shape and motion.

**Production approach.** Use painted cutouts with targeted expression and wing swaps. Keep dynamic effects separate. Store references, prompts and rights alongside approved sources. Stage candidates outside the runtime project and compare pivots, imports, hashes and poses before promotion. The technical guide includes the six proposed repository documents.

- **First pilot.** In [Simorgh’s Nest](../LEVEL_DESIGN.md#1-first-nest), prepare concept references separately from playable art. Include Zal, Simorgh, Sepidak, the turtle, the mountain and waterfall layers, modular nest and cliff surfaces, vegetation, a branch pickup, a nest repair, Persian dialogue, movement and environmental effects.

- **One illustrated Sistan closing scene.** After the mountain descent, show the beginning of Zal’s life with Sam in a single still. This adds no playable area. Keep the closing illustration outside the Nest pilot.

- Preserve useful rigging. Phase 1A approval is complete; review the First Nest pilot before expanding asset production beyond the first realm.

**Ownership.** Astra handles art direction and final visual review, Sol handles approved painting and integration, and Luna handles repeatable checks. The Game Director owns the playable route and release. The owner approves any expansion beyond the pilot or additional spending.

## Three-day jam

The [team roadmap](../ROADMAP.md#L7-L15) targets nine playable sections, a 30-minute maximum, and at most three shared asset packs. Art production is underway only for the First Nest and reusable foundations. No after-jam production phase or second childhood design is committed; revisit later work after the jam results.

| Target | Work | Evidence before moving on |
| --- | --- | --- |
| Day 1 | Prove the Windows baseline and complete only the Nest art pilot. | Compare matched frames, an uninterrupted gameplay recording, Persian text, collision alignment and frame times. Review the pilot before expanding. |
| Day 2, if cleared | Apply the accepted kit to eight more realms and the ending. | Show a nine-frame contact sheet, the Sistan still and a full run with checkpoint recovery. Flag any missing section. |
| Day 3 | Freeze art and address release blockers. | Verify the unpacked Windows build, player feedback, performance, attribution and credits. |

**Proposed pilot test.** Follow the [full tutorial sequence](../LEVEL_DESIGN.md#1-first-nest) from Sepidak’s first hop through the glide, water, light, defense, wind and dash cues. Zal finds three copies of one branch and repairs the small nest. Show a clear change from damaged to repaired. Use the optional turtle as the creature and save Simorgh’s special feather for the farewell. Reuse painted rigs, modular ledges, sky layers and Vazirmatn where they pass review.

**Acceptance.** A newcomer can identify the landing, find all three branches, see the repair and recognize the lantern without coaching. At 1080p, check Persian shaping, readable warnings, character separation and motion on integrated graphics where available. Target 60 FPS over three runs. Report actual frame times, hitches and hardware.

**Schedule risk.** These are targets for one developer directing Codex. The local prototype cannot prove the nine-realm route. If the Windows build, tutorial mechanics or rights checks are missing, label the pilot incomplete. Cut optional ornament, variants and extra animation before reducing visual cues. Keep a recoverable build. No route, generator throughput or performance test has run during planning.

## Design sources and constraints

The [approved game design](../GAME_DESIGN.md#L99-L107) identifies the [Persian narrative](../NARRATIVE_FA.md) as the creative reference. The game is for children roughly 8–12. Follow the nine-realm journey in the [level plan](../LEVEL_DESIGN.md). The [five-passage demo](https://github.com/simplyarsham/zal-simorgh-godot-demo/tree/034252b/alborz) is the technical baseline.

The [existing poses](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/zal_poses.png) suggest an older Zal. Check his silhouette at the estimated 55 pixels tall in 720p exploration and at actual 1080p output. The [technical plan](../TECHNICAL_ARCHITECTURE.md) targets Windows at 1920 × 1080 and 60 FPS. Browser support is conditional. Performance remains unmeasured.

The [homecoming scene](../NARRATIVE_FA.md#L1710-L1722) returns to the opening nest with Zal looking older and more experienced. The [optional epilogue](../NARRATIVE_FA.md#L1955-L1963) takes place years later.

**Forest and cliffs.** The [forest route](../LEVEL_DESIGN.md#2-many-voiced-forest) calls for a Thorn Roller and water that opens flower platforms. The [Pack 1 audit](PACK_1_ASSET_INVENTORY.md#later-pack-1-additions) records the open choice between the shepherd and eagle for the cliffs. Confirm the encounter before painting it.

**Finale.** Follow the [Persian script](../NARRATIVE_FA.md#L1780-L1951) for the art proposal. Zal meets Sam, receives the feather from Simorgh and descends with Sam. The [English design](../GAME_DESIGN.md#L27-L35) places the gift earlier. Flag the timing difference before illustrating the farewell.

## Approval and open questions

**Phase 1A approved; Phase 1B in review.** The current package records the approved direction and the revised character foundation. Complete and review the First Nest environment and assembled visual pilot before expanding production. The two Game Director questions above affect later scenes, not this character package. There is no commitment to after-jam production.

### Supporting documents

- [Visual direction and asset inventory](VISUAL_DIRECTION_AND_INVENTORY.md)
- [Godot art specifications and production safeguards](GODOT_ART_SPECIFICATIONS.md)
- [Three-day art schedule and acceptance checks](JAM_SCHEDULE_AND_QA.md)
- [Pack 1 asset inventory: Nest and Mountain Growth](PACK_1_ASSET_INVENTORY.md)
- [First Nest character handoff](FIRST_NEST_CHARACTER_HANDOFF.md)
- [Character asset manifest and provenance](CHARACTER_ASSET_MANIFEST.md)
