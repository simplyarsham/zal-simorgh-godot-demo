# Story, art and animation checklist

Use this list when preparing a scene for the [nine-level prototype](../LEVEL_DESIGN.md#prototype-pacing). Each scene links to its Persian dialogue at the reviewed revision. The short Persian phrases below are cues for timing. Keep the complete lines in the [live script](../NARRATIVE_FA.md).

| Pack | Levels | Main route | First shared pieces |
| --- | --- | ---: | --- |
| [1 · Nest and Mountain Growth](#pack-1) | 1–3 | 8:00 | Cast, climbing surfaces, pickups, water and gusts |
| [2 · Water and Story](#pack-2) | 4–6 | 7:30 | Channels, reflected light, patterned stones, manuscript |
| [3 · Wind and Return](#pack-3) | 7–9 | 9:30 | Windmill, dragon, dawn lighting and homecoming |

These targets include the opening and closing still. Allow five more minutes for retries and discoveries within the 30-minute target. Work starts with the Nest pilot. Later scenes are planned here for reuse and scheduling.

**How to check a scene off**

Check **Art** when the pieces and all visible states are available at gameplay scale. Check **Motion** after watching the action with the Persian lines, including the listener’s reaction. Attach a capture or clip to the review. A file in the gallery alone leaves the scene open. **Optional** items may be skipped. **Hold** marks a story decision that affects commissioning.

## Shared work

- [x] Locate the [35 character cues](../../studio/review/animations/README.md) in the editable libraries for [Zal](../../alborz/character_showcase/zal_cues.tres), [Simorgh](../../alborz/character_showcase/simorgh_cues.tres) and [Sepidak](../../alborz/character_showcase/sepidak_cues.tres). The counts are 15, 11 and 9 respectively, excluding rest poses.
- [x] Identify the [world pieces](../../alborz/art/world/), [Sam poses](../../alborz/art/sam/), [infant poses](../../alborz/art/baby/) and [reference sheets](../../studio/review/first_nest_v01/). See the [Pack 1 audit](PACK_1_ASSET_INVENTORY.md) for missing parts.
- [ ] **Character continuity** — Keep one child rig, white hair and red scarf. Show growing confidence with posture. Match hands, feet, beaks, wings and carried props at both facings. Check the [legacy poses](../../alborz/scripts/zal_controller.gd) before adding movement clips.
- [ ] **Dialogue** — Build gentle camera focus, thin letterbox bars, speaker name, live RTL Vazirmatn text, choice focus, speed, reveal, advance, skip and book replay. Use the existing speak/listen cues. End speaking motion on advance, including early skip. Restore camera, control and hazard timing. Replay must leave rewards and choices intact.
- [ ] **[Voice and gesture](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L2206)** — Pair Zal’s curious sounds with head and hand movement, Simorgh’s warm calls with neck and wing gestures, and Sepidak’s chirps with hops. Prepare short nonverbal cues for Sam, Noushin, Aban, painter, Echo Demon and dragon. Leave quiet holds for hesitation.
- [ ] **[Gameplay reactions](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L2139)** — Connect curiosity, surprise, success, a missed jump, brief recoil, safe return, a blocked interaction and meeting Simorgh again to the correct event. Limit repeats. Give hints after hesitation and dismiss them on success.
- [ ] **[HUD and book](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L2235)** — Prepare current keyboard/controller glyphs, speech marker, hand bracket, quest count, dash charge, page fold, secret hint, pickup notice, pause, settings, Continue, illustrated entry, credits and adaptation notice. Keep one optional sourced entry at most per level.
- [ ] **[Quest objects](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L2084)** — Match each object to its use. Where the compact route omits a separate pickup, the proposed treatment below embeds it in the puzzle. Avoid adding fetch steps. Preserve lasting states after retry.
- [ ] **World and feedback** — Assemble layered skyline, clouds, near ridge, foreground masks, capped rock strips, one-way shelves, grip seams, safe floors and unlit/lit lanterns. Share landing dust, wind, splash, light, interaction and exit effects. Pair sounds with visible movement or shape changes.

## Pack 1

### 1 · The First Nest · 3:30 including opening

**Opening montage · first 40 seconds**

[INTRO_BIRTH](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L135) · [INTRO_DISCOVERY](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L189) · [INTRO_GROWING_UP](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L237)

- [ ] **Art** — Compose the hall, nurse, infant, Sam, night rocks, roost, chicks and seasonal overlays from the existing plates. Use a single montage.
- [ ] **Motion** — Sam sees the hair, pauses and turns away. Simorgh lands and lowers her head. Baby grips an attached feather. Show the rescue, first steps, imitation, catch and seasons before the wake-up.

**Sepidak calls «بیا اینجا!»**

[R01_ENTRY](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L299) · [R01_TUT_MOVE](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L321) · [R01_TUT_JUMP](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L341) · [R01_TUT_HIGH_JUMP](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L361)

- [ ] **Art** — Place the roost, low root, higher lip and visible first twig. Frame the run and both landing points.
- [ ] **Motion** — Wake Zal, hop ahead, wait and look back. Contrast a tapped jump with a held jump. Show the closer landing or repeat the demonstration after misses.

**Three scattered branches**

[R01_PUZZLE_NEST](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L377)

- [ ] **Art** — Make a damaged small nest, fitted rim overlay and one forked twig used three times. Add trunk, climb fork, woven catch shelf, lower return, pool, tilting bark, log and hinged leaf.
- [ ] **Motion** — Scatter twigs. Show double wingbeat, peek, second jump, wall slide, push-off, glide, bark tilt, log ride, patterned drops, leaf opening and the last twig drifting into light.

**Zal asks «چرا من بال ندارم؟»**

[R01_IDENTITY](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L411)

- [ ] **Art** — Keep a twig and Zal’s hands in view alongside the chicks. Use the existing child and bird rigs.
- [ ] **Motion** — Chicks lift off. Zal imitates them and stops. Simorgh points to the twig. On «من!» show a clear grasp. Use the same gesture for repair.

**Gust, repair and departure**

[R01_PUZZLE_NEST](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L377) · [R01_EXIT](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L495)

- [ ] **Art** — Add leaf direction markers, root shelter, gap, repaired rim, forest overlook and lantern. Track all three pickups.
- [ ] **Motion** — Ruffle, flap, flutter hair, guard, dodge or wait, turn the leaf, drift and dash. Sepidak tries his beak. Zal kneels and weaves. Close the rim, play the reply and light the lantern.

**Optional encounter · pilot creature sample**

[R01_SECRET_TURTLE](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L455)

- [ ] **Art** — Place a turtle, small flower, lit pool pattern and a single book illustration.
- [ ] **Motion** — Slow the turtle’s steps. On the question about the flower, shift Zal’s gaze to it. Reveal the entry once.

### 2 · Many-Voiced Forest · 2:00

**A knock among the trees**

[R02_ENTRY](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L531) · [R02_TUT_DOUBLE_JUMP](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L571)

- [ ] **Art** — Reuse trunks and rock shelves for a canopy, safe basin and two paths meeting at a stream lantern. Add a visible pulse by the sound source.
- [ ] **Motion** — Sepidak turns toward the knock. Zal looks up. Simorgh beats a wing, Zal repeats the air jump from the Nest and celebrates.

**Thorn Roller and waking flowers**

[§603](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L603) · [§619](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L619)

- [ ] **Art** — Make the Roller, thorn silhouette, blocked channel and bud/open flower platforms. Integrate the glowing seed into the root sign.
- [ ] **Motion** — Show rest, spines opening, roll and recovery. Let Zal wait or bypass. Run water to roots, then open the flowers on «بیدار شدند!».

**Noushin shows her drawing**

[R02_NOUSHIN](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L647)

- [ ] **Art** — Create Noushin, sketch material and a drawing showing birds, leaves and white-haired Zal.
- [ ] **Motion** — Noushin stops sketching and studies the light. Zal touches his hair. After her question about fearing hair, let him laugh before she shows the drawing. Reuse the hair touch at Sam’s arrival.

**Optional forest discovery**

[R02_WOODPECKER](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L549) · [R02_COLLECTIBLE_TREE](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L703)

- [ ] **Art** — Prepare a pecking bird if retained and one reviewed forest entry.
- [ ] **Motion** — Match the tap to bark movement. Direct Zal’s gaze to the beak before Simorgh explains it.

### 3 · Alborz Cliffs · 2:30

**«من راه خودم را پیدا کردم!»**

[R03_ENTRY](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L735) · [R03_TUT_WALL](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L761) · [§777](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L777)

- [ ] **Art** — Reuse vertical seams and safe floors. Add ochre faces, Stone Clinger, high perch and river view.
- [ ] **Motion** — Sepidak flies up, Zal looks up, Simorgh lands. Show foot contact, slide, compression, launch and landing. The Clinger curls before moving, then settles.

**Three goats block the path**

[§791](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L791)

- [ ] **Art** — Instance one goat design three times. Add movable obstacles, a marked stone, an opening and a lantern on the lower route.
- [ ] **Motion** — Show hesitation, push, stone settling and three staggered crossings. Keep the goats calm. Clear the route after the last crossing.

**Hold · one encounter slot**

[R03_SHEPHERD](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L809) · [§839](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L839)

- [ ] **Art** — The pacing table features the shepherd. The detailed route allows a shepherd or injured eagle. Choose before painting. Reserve one optional Alborz entry.
- [ ] **Motion** — For the shepherd, share a laugh over the snow comparison and point uphill. For the eagle, release the trapped wing and show takeoff.

## Pack 2

### 4 · Running Waters · 2:30

**Sepidak cancels the race and Aban warns of wet rocks**

[R04_ENTRY](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L871) · [R04_ABAN](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L901)

- [ ] **Art** — Reuse the Nest log, water and falls. Add mossy banks, foam, a dry landing, cave mouth and Aban with a pointing hand.
- [ ] **Motion** — Sepidak shoots ahead, drifts off course and brakes. Zal balances on the log. Aban greets him and traces the channels.

**Water for three destinations**

[§923](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L923)

- [ ] **Art** — Proposed compact layout uses one station with three instances of the same handle. Make matching signs, a dry/wet garden, wheel and floating platform.
- [ ] **Motion** — Turn each handle and show its result immediately. Water reaches roots, the wheel turns and the platform rises. Give two escalating hints and a safe reset. Show Aban’s approval only when all three receive water.

**Zal asks «چرا همه اول به موهایم نگاه می‌کنند؟»**

[R04_HUMAN_ENCOUNTER](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L953) · [§983](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L983)

- [ ] **Art** — Stage two passing travelers with distinct profiles, Aban and Zal on the dry ledge. Add the exit lantern. Optional water systems page.
- [ ] **Motion** — The pair glance and walk on. Zal stops, lowers his eyes and speaks. Aban turns fully to listen before replying. Let Zal stay hurt through the reassurance.

### 5 · Echo Cave · 2:30

**The cave repeats «بیا... بیا... بیا...»**

[R05_ENTRY](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1001) · [§1023](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1023) · [§1035](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1035)

- [ ] **Art** — Build one rock chamber, rain curtain, lamp and light cone, three distinct patterned crystals and a dry checkpoint before the last stone. Distinguish the carried lamp from the lantern.
- [ ] **Motion** — Zal beckons, Sepidak startles at the echo. Raise the lamp and pulse the three shapes in sequence. Animate selection, safe retry and correct activation with sound muted.

**The Echo Demon repeats judgments**

[R05_ECHO_DIV](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1055) · [R05_ECHO_PHASE_1](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1093) · [R05_ECHO_PHASE_2](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1103) · [R05_ECHO_PHASE_3](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1113)

- [ ] **Art** — Adapt the [demo creature drawing](../../alborz/scripts/creatures.gd) if it fits. Link the shadow and each fading echo source to the three crystals.
- [ ] **Motion** — Whisper before the silhouette forms. Zal steps back, recognizes the repetition, steadies himself and lights the last source. Shrink and disperse the shadow with the final reply. Keep the sequence free of combat animations.

**«باز هم زال من هستی.»**

[R05_SIMORGH](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1139) · [§1181](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1181)

- [ ] **Art** — Frame both faces and a resting wing at the cave mouth. Prepare receding rain and a page edge. Optional echo illustration.
- [ ] **Motion** — Let Zal finish describing his fear. Simorgh stays silent, lowers a wing beside him and listens before answering. Hold their eye line, soften the rain and turn the page.

### 6 · Garden of Miniatures · 2:30

**The picture begins to move**

[R06_ENTRY](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1199) · [R06_PAINTER](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1215) · [§1237](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1237)

- [ ] **Art** — Reuse the pool and manuscript border. Make the imagined courtyard, tiles, painter, brush and three missing color regions with matching painted fragments.
- [ ] **Motion** — Touch the page, unfold the scene and let Sepidak react. The painter welcomes Zal. Restore one region at a time, beginning with the sky if retaining that line.

**«سپید.» → «پس سپید.»**

[R06_PORTRAIT](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1261) · [§1339](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1339)

- [ ] **Art** — Prepare the portrait surface, sketch, finished white-haired portrait, ridge-shaped page edge and lantern. Use a framing that works for either sitting or standing.
- [ ] **Motion** — Zal holds still, then asks whether the painter will darken his hair. Pause the brush. Let the painter answer and reveal the likeness. Zal smiles on recognizing himself. Turn the page into the ridge.

**Optional storyteller**

[R06_SECRET_NARRATOR](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1293) · [§1325](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1325)

- [ ] **Art** — Use one book inset for the unnamed storyteller and one reviewed subject, such as Ferdowsi. Distinguish later history from the epic setting.
- [ ] **Motion** — Reveal the inset behind the painting. Use a greeting and storytelling gesture, then return to the same garden state.

## Pack 3

### 7 · Wild Wind Pass · 2:30

**«به حرکت برگ‌ها نگاه کن.»**

[R07_ENTRY](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1359) · [R07_TUT_WIND](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1373) · [R07_TUT_DASH](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1395) · [§1419](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1419)

- [ ] **Art** — Reuse cliffs, clouds and loose leaves. Add bent trees, flags, exposed gaps, a moving shelf and a windmill with three adjustable panels using the small sail motif.
- [ ] **Motion** — Toss hair and feathers together. Align cloth and leaf motion before the glide and dash. Turn the panels, redirect the gust and move the shelf when aligned.

**«پدر توست.»**

[R07_FATHER_NEWS](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1443)

- [ ] **Art** — Stage a sheltered landing for Simorgh, a lantern before the exposed crossing, seasonal lighting and the distant dragon.
- [ ] **Motion** — Simorgh lands and speaks. Hold Zal still after the revelation. He looks up before asking about his hair. Simorgh gives him time. Let the player leave without deciding. Change season and reveal the next pass.

**Optional pass details**

[§1409](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1409) · [§1509](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1509)

- [ ] **Art** — If kept, add an avoidable hawk and a reviewed ney illustration for the book.
- [ ] **Motion** — Open the hawk’s wings before the airflow reverses. Mark the instrument sound with visible movement at the crevice.

### 8 · Dragon’s Passage · 3:00

**Read the dragon’s chest**

[R08_ENTRY](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1529) · [§1563](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1563) · [§1575](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1575)

- [ ] **Art** — Adapt the demo dragon silhouette for the distant view. Prepare separate head, jaw, chest, tail, hot cracks, stone shelters, steam and a visible breath path.
- [ ] **Motion** — Reveal the head behind rock. Time the jaw to the challenge. Expand and brighten the chest before exhaling. Track the flame to the mouth, then show recovery and a safe crossing interval.

**Cool the path and trap the tail**

[§1587](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1587) · [§1603](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1603)

- [ ] **Art** — Reuse the gate, wind direction cues and movable rock. Show the cooling stone within the hot/cooled floor. Prepare a trapped and free tail.
- [ ] **Motion** — Redirect wind and water, vent steam, reveal a safe surface and shift the dragon. Drop the rock only after the shift. Show the trapped tail and the open bypass together.

**Help or pass**

[§1607](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1607) · [§1631](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1631) · [§1643](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1643) · [§1661](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1661)

- [ ] **Art** — Provide a release point, safe bypass, common landing with Simorgh, lantern and dawn opening. Optional dragon page identifying this creature as invented.
- [ ] **Motion** — If helped, Zal lifts the obstruction and the dragon pauses before softening. Otherwise the dragon frees itself and calls after him. Play the matching exchange, then the common conversation about fear. Both exits remain open.

### 9 · Dawn Peak and return · 4:00

**Recognizing the journey · about one minute of climbing**

[R09_ENTRY](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1677) · [§1693](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1693)

- [ ] **Art** — Frame snow, sunrise, distant forest and river using earlier layers. Place a safe lantern and familiar climb surfaces.
- [ ] **Motion** — Zal indicates Noushin’s forest. Sepidak identifies the river. Simorgh guides the climb at successive heights. Reuse movement with steadier landings and posture.

**Three memories**

[R09_HOMECOMING](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1713)

- [ ] **Art** — Return to the repaired Nest in dawn light. Offer three responses about friends, learning or accepting oneself.
- [ ] **Motion** — Mirror the first overlook. Give each reply a corresponding listening beat and answer from Simorgh. Save the selected response and rejoin before Sam arrives.

**Zal decides whether to meet Sam**

[R09_SAM_ARRIVAL](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1771) · [R09_REUNION](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1795)

- [ ] **Art** — Stage Sam and companions below, a visible descent to the meeting ledge, a close two-shot and Simorgh within Zal’s sight. Reuse regret and kneeling plates.
- [ ] **Motion** — Zal touches his hair, pauses and lowers his hand. On acceptance, Simorgh carries him to the ledge. Sam approaches, pauses, kneels and apologizes. Zal looks to Simorgh and may remain unsure. Give Sam’s reply room without forcing an embrace.

**Simorgh gives the feather**

[R09_FAREWELL](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1871)

- [ ] **Art** — Reuse the feather texture as a single gift with wing and hand anchors. Reserve subtitle space for a verified verse and plain-language gloss if retained.
- [ ] **Motion** — Look back at the Nest, transfer the feather once, embrace Simorgh, open her wings and hold. Keep this transfer exclusive to the farewell. Replay leaves the gift state intact.

**«این زال، فرزند من است.»**

[ENDING_MAIN](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1928)

- [ ] **Art** — Prepare the descent, companions, passing Simorgh and **one illustrated Sistan closing scene** with room for live closing text and credits.
- [ ] **Motion** — Sam turns to the onlookers before they speak. Zal looks up as Simorgh passes. Dissolve to the Sistan still, hold the closing line and finish once.

**Outside the jam** — [EPILOGUE_ROSTAM](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/7ac33b744e28e6826fe0e37028513556168bf5b8/docs/NARRATIVE_FA.md#L1960) stays outside the single-still ending. No additional childhood design or playable level is planned.

## Decisions and review

- [ ] **Hold · cliffs** — Confirm the encounter and whether it is required before committing to character art. See the [level 3 brief](../LEVEL_DESIGN.md#3-alborz-cliffs).
- [ ] **Hold · meeting Sam** — The [level 9 brief](../LEVEL_DESIGN.md#9-dawn-peak) offers a choice. The Persian scene writes the meeting. Confirm what happens if Zal waits or declines before animating that branch. Keep his homecoming memory choice separate.
- [ ] **Timing** — Check first runs with the selected lines at player reading speed. Shorten repeated travel first. Protect the cave pause, portrait reveal and apology. Keep optional encounters and pages off the critical path.
- [ ] **Review each pack** — Capture action and dialogue at 1280 × 720 and inspect 1080p output. Check silhouette, contact, Persian shaping, muted warnings, skip during gestures, replay, retry and Continue. Verify each exit reaches the next scene with the correct state.
- [ ] **Release** — Record sources, rights, credits and approvals for each new piece. Check Persian quotations against a named edition and cultural entries with a reviewer. Keep generated art, inherited work and original game dialogue distinguishable in the records.
