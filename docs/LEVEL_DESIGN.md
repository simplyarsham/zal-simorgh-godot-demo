# Level Design — Zal & Simorgh: Child of Alborz

> This is the compact playable prototype route. The creator’s full Persian blueprint remains the story source in [NARRATIVE_FA.md](NARRATIVE_FA.md). The design principles are in [GAME_DESIGN.md](GAME_DESIGN.md). Checkpoint behavior and implementation guidance are in [TECHNICAL_ARCHITECTURE.md](TECHNICAL_ARCHITECTURE.md).

## Prototype pacing

Budget **25 minutes** from the opening image through the Sistan still, including required Persian dialogue, transitions and normal traversal. Reserve **5 minutes** for learning, retries and brief discoveries within the 30-minute ceiling. These are planning estimates. The table sets the prototype priorities for the detailed realm ideas below.

| Level | Shared pack | Target | Main action and essential story beat |
| --- | --- | ---: | --- |
| 1. The First Nest | A | 3:30 | Open with the rescue and passing seasons in about 40 seconds. Repair Sepidak’s nest with three nearby branches. Zal discovers what his hands can do. |
| 2. Juniper Forest | A | 2:00 | Double jump through the canopy to Noushin. She welcomes Zal and shares her drawing. |
| 3. Alborz Cliffs | A | 2:30 | Use wall jumps to open a path for the goats. The shepherd accepts Zal as he is. |
| 4. Running Waters | B | 2:30 | Follow the floating log to one water gate. Help Aban share the flow. |
| 5. Cave of Echoes | B | 2:30 | Light three patterned stones in one chamber. Zal recognizes the source of the hurtful voices. |
| 6. Garden of Miniatures | B | 2:30 | Restore color around a single pool. Let the painter’s choice to keep Zal’s hair white carry the scene. |
| 7. Wild Wind Pass | C | 2:30 | Read the cloth and redirect a gust for a dash across the pass. Simorgh tells Zal that Sam is coming. |
| 8. Dragon’s Passage | C | 3:00 | Read the dragon’s breath, reach shelter and reuse the water gate to cool the path. |
| 9. Dawn Peak and return | C + A reuse | 4:00 | Allow about one minute for the last climb. Return directly to the Nest for Zal’s choice, Sam’s arrival, the farewell feather, descent and one illustrated Sistan scene. |

Keep required conversations to a few short Persian lines at the point of action. Give the reunion room for pauses and Zal’s uncertainty. Put extra lore in optional interactions along the route. Reuse the opening Nest for the return with changed light and staging.

Time a new player reading at their own pace from the first image to the closing still. Record each exit time and count retries. If the run exceeds 30 minutes, shorten repeated crossings, secondary puzzles and repeated exposition first. Keep all nine exits, the portrait and the farewell.

## Route principles

Build nine short levels with a first-play target under 30 minutes. Include the tutorial in level one. Preserve the full emotional arc from abandonment and rescue to Sam’s approach, Zal’s choice, farewell and reunion. The prototype samples the larger Persian blueprint. It does not include every dialogue line, all four secret characters, every optional question, all 27 keepsakes or a fully playable later-life epilogue.

Limit new environment production to three reusable packs. Each pack serves three levels. Level identity comes from a distinct story event, layout, palette variation and a small set of signatures. Reuse geometry, surfaces, actors, interactable patterns, VFX and audio cues. These pack groupings are proposed production boundaries.

Keep optional interactions concise and skippable, with at most one small keepsake or cultural entry per level. Player skill and exploration change completion time, so test actual first runs and shorten repeated challenges or dialogue where needed. Do not hide the ending behind optional content.

## Shared route rules

- The levels connect in sequence. Short branches rejoin before a clearly signaled exit.
- Players may turn back locally before leaving a level. The return to Simorgh’s Nest in level nine is the story destination, not a requirement for free world backtracking.
- Every level has a clear landmark, one safe checkpoint, one key play event, one short story beat and one exit cue.
- Show a safe example before a required use of a move, hazard or puzzle rule.
- Keep gameplay information available without sound or color distinction alone.
- Avoid long tutorials, mandatory book reading and repeat dialogue after a retry.
- A missed optional discovery never removes an ability, blocks a route or changes whether Sam welcomes Zal.
- The Echo Demon resolves through observation and light. The Dragon of the Passage is avoided or helped, not defeated in a long boss fight.
- Keep the full blueprint’s other ideas available for later work, without treating them as prototype requirements.

## Shared asset and design packs

| Pack | Levels | Shared production kit |
|---|---|---|
| **1. Nest and Mountain Growth** | 1–3 | Nest branches, foliage, common rock ledges, trees, mountain silhouettes and a small wildlife kit. Variations in height and framing carry the forest and cliff lessons. |
| **2. Water and Story** | 4–6 | Reusable rock platforms, water channel and pool pieces, cave light and crystal accents, manuscript frames and painted garden surfaces. Reuse stone shapes and change surface, palette and lighting to mark cave and imagined book world. |
| **3. Wind and Return** | 7–9 | High mountain ledges, cloud layers, streamers and leaf cues, shared gust effects, reusable steam and fire cues, dawn variant and a small dragon silhouette. The dragon passage and peak use the same mountain kit. |

These are three asset and design packs, not nine sets of unique art. Reuse Zal, Simorgh, Sepidak, shared interface, checkpoint lantern, dialogue framing, book entries, jump rules and interaction behavior throughout.

## Pack 1 playtest notes

The current Godot prototype uses the following route experiments. The chapter briefs below describe the narrative targets.

| Area | Route choice | What to watch in the next playtest |
|---|---|---|
| Nest | A high glide over the gorge or lower stepping stones with a moving recovery platform | Can a first-time player see the lower landing before committing? |
| Forest | A journal page above the arcade or a pomegranate between the hazards below | Can players spot the reward and anticipate which threats they will face? |
| Cliffs | A crystal-assisted jump above the ridge or a sheltered lift past the rolling stones | Can players read the lift cycle and find the turn back at the last flag? |

Pomegranates restore one missing heart and count toward the mission total even at full health. Holding up or down on the ground lets the player inspect a landing. The compass points to intermediate footholds at switchbacks. A scripted finish checks reachability. Compare human route choices, first falls and missed dialogue before tuning difficulty again.

### Design references

- [Itay Keren on side-scrolling cameras](https://www.gamedeveloper.com/design/scroll-back-the-theory-and-practice-of-cameras-in-side-scrollers) informed the camera window, directional lead and grounded look controls.
- [Motion Twin on the art direction of Dead Cells](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-) informed the contrast between the skyline, architecture, playable edges and interactive objects.
- [The Celeste level design workshop](https://gdcvault.com/play/1024307/Level-Design-Workshop-Designing-Celeste) connects stage layouts to the story. Check that shortcuts preserve character encounters.
- [Koichi Hayashida on Mario level design](https://www.gamedeveloper.com/design/the-secret-to-i-mario-i-level-design) informed how the cliffs introduce an ascent, repeat it, add a choice and bring the paths together.

## 1. First Nest

**Pack 1.** A gust scatters three branches from Sepidak’s nest. Sepidak can fly after them but cannot weave them back in. Zal can. Keep the damaged nest visible from the upper path so the player always knows where to return.

| Time | What happens | What the player tries |
| --- | --- | --- |
| 0:00–0:40 | Sam leaves the baby, Simorgh rescues him and seasons pass. Young Zal wakes to the gust. | Let players advance or skip the illustrated opening. |
| 0:40–1:10 | Sepidak calls, runs ahead and hops over a root. The first branch rests on a higher lip. | Approach and talk, follow at a run, tap jump over the root, hold for the higher ledge and interact to take the branch. |
| 1:10–1:50 | The second branch catches in a fork. Sepidak beats his wings twice, then peeks down from the bark. | Jump again in the air to reach the trunk. Press toward the bark to slide, then jump away onto the fork. Collect the branch. A woven shelf catches a miss. |
| 1:50–2:30 | The last branch floats downstream. Across the pool, drops tap a folded leaf. A pattern ripples with each sound. | Hold jump on descent to glide down. Tilt a strip of bark to divert the trickle and ride a floating log across. Follow the ripple or tap to unfold the leaf. Sunlight reveals the branch on a ledge. |
| 2:30–3:00 | Sepidak ruffles up before a playful flap. Loose leaves show where the air will go. The branch settles across a narrow gap. | Guard against the puff, dodge behind a root or wait for shelter. Turn the leaf to aim the breeze, drift with it, land and dash toward the branch. Take it. The lower path loops back. |
| 3:00–3:30 | Sepidak tries to fit a twig with his beak. Zal kneels beside him. | Interact once to weave all three into place. The nest holds. Choose a reply when Simorgh asks how they managed it together. Walk to the lantern overlooking the forest. |

**Teaching cues.** Let Sepidak show the destination first. After hesitation, show one short Persian prompt with the current binding. Clear it on success. After repeated misses, offer a closer landing or a repeat demonstration. A gust only rustles Zal’s hair. Keep collected branches through retries and let players practice again without repeating dialogue.

**Optional discovery.** A turtle beside the pool points out the newly lit pattern. Offer one illustrated entry and show how to open and close the book, pause, skip or replay a conversation. Keep these controls available even if the player passes the turtle.

**Exit.** The lantern lights and shows where Continue will resume. Save the repair and conversation before the descent. Let Zal choose to follow Sepidak toward the forest without a move checklist or a forced restart. Reserve Simorgh’s feather for the farewell.

## 2. Many-Voiced Forest

**Pack 1.** Practice the double jump over a safe basin. Follow bird calls or visible ripples to the next trail. Use one invented Thorn Roller with a clear warning pose. The player can wait, climb around it or use a forgiving defensive move. A simple water path opens flowers and demonstrates cause and effect.

Meet Noushin as the single major social moment. She notices Zal’s hair with curiosity and treats it naturally. Keep the Hyrkanian forest entry optional and brief, with reviewed sourcing. Do not include every hidden character and dialogue tree from the full blueprint.

**Exit.** Two branches rejoin above a stream and lead to the cliff base. A lantern sits at the join.

## 3. Alborz Cliffs

**Pack 1.** Chain wall slides and jumps over a broad recovery floor. Use one timing obstacle, the invented Stone Clinger, with a visible preparation movement. A goat passage puzzle opens a safe route by moving obstacles. Use either the shepherd or the injured eagle as one short optional encounter.

Teach persistence and problem solving through movement rather than an additional cutscene. The optional Alborz entry distinguishes the epic setting from documented geography.

**Exit.** A lower route rejoins at a lantern before the descent into the water valley.

## 4. Running Waters

**Pack 2.** Repeat the Nest’s log ride on a larger floating log. Aban explains the water channels through the task. Balance a small number of gates so a garden, wheel and platform each receive water. Show the result immediately. Reset safely and offer an optional hint after repeated attempts.

Include the short moment where passersby react to Zal’s white hair. Let him feel hurt. Aban validates his feelings and reminds him he does not have to change.

**Exit.** All channel branches reconnect at a dry ledge and lantern before the cave. Cultural notes on qanat or water systems are optional and must be checked.

## 5. Echo Cave

**Pack 2.** Shelter from a storm. Use the Nest’s light pattern to guide the first lamp placement. Then use three tone stones with visual equivalents so the player can solve the sequence with sound muted. The Echo Demon repeats others’ judgments about Zal.

Do not turn this into a combat encounter. Find and light the echo sources. Zal may say that the words hurt, then recognize that the Demon only repeats what it heard. Simorgh listens and reassures him. This is the prototype’s main emotional turning point, so preserve time here by removing secondary cave challenges.

**Exit.** A dry shelf and lantern precede the last stone. The rain softens into a page-turn transition.

## 6. Garden of Miniatures

**Pack 2.** Mark the scene as an imagined book world outside ordinary time. Restore a few missing color accents in one compact puzzle. The painter asks Zal to sit for a portrait. Zal asks whether the painter will change his white hair. The painter depicts him as he is.

The unnamed storyteller can provide one optional short book entry about Ferdowsi or storytelling. Keep historical and later cultural periods distinct from the epic period. Reuse manuscript framing and existing art styles rather than making a new full environment library.

**Exit.** A page edge becomes a ridge path. One lantern marks the transition back to the mountain.

## 7. Wild Wind Pass

**Pack 3.** Read the familiar leaves and cloth, then combine gliding and dashing across longer gaps. Wind changes horizontal distance in a predictable direction. Use an invented pass hawk as a visual obstacle only if it can be avoided without new combat rules. A small windmill puzzle directs the airflow.

Simorgh tells Zal that Sam is coming and regrets abandoning him. Zal is not required to decide immediately whether to meet his father. Keep the conversation short, skippable and replayable.

**Exit.** A lantern precedes the highest exposure. A change of season signals years passing. The dragon is visible before the next level begins.

## 8. Dragon’s Passage

**Pack 3.** Label the dragon as invented for this game. Its fire and movement are visible from the entrance. Three quick phases ask players to observe a chest cue, cross using familiar moves, then redirect a current to cool a passage. Keep hazards tied to the dragon’s position and warning animation.

A rock traps the dragon’s tail. The player can help or move along the safe route. Both choices continue. No health bar, arena transition or long fight. The cultural entry about dragons is optional and sourced.

**Exit.** A lantern sits beyond the hazard. The path opens to dawn.

## 9. Dawn Peak

**Pack 3.** Combine learned movement in one final climb without adding a new ability. Return Zal to the nest through an obvious path. Sam waits below. The player chooses whether Zal meets him.

Sam admits his fear of others’ judgment and apologizes. Zal can say he does not know how he feels. Sam accepts that it takes time. Simorgh gives Zal her feather before carrying him down. End with Sam publicly accepting Zal as his son. Keep Zal’s white hair unchanged.

An optional postscript can connect to Rostam’s birth in a short illustrated card. Do not build a tenth playable level or require the epilogue to understand the ending.

## Cultural and narrative checks

Use [Ferdowsi’s Persian text for Zal](https://ganjoor.net/ferdousi/shahname/manoochehr/sh2), a named scholarly edition and [Encyclopaedia Iranica’s Zal entry](https://www.iranicaonline.org/articles/zal/). Verify quotations against the selected edition. Label fictional characters, dialogue and story additions. The [later Rostam birth episode](https://ganjoor.net/ferdousi/shahname/manoochehr/sh25) belongs to an optional epilogue.

For the prototype, select the single most relevant cultural discovery per level. Keep claims brief, optional and reviewed. Record sources in the illustrated book or project notes. Never make historical knowledge a prerequisite for solving a puzzle.

## Validation

- Watch a newcomer repair the nest without coaching. Record which moves they attempt, which cues they miss and whether they can reuse each move later. If the Nest exceeds 3:30, shorten travel and dialogue first. Check that waiting works in place of defense and that Continue restores the repair.
- Time at least five first playthroughs with players unfamiliar with the game. Record total time, pauses, deaths, retries, hints and optional detours.
- Target 20–25 minutes for the main route and no more than 30 minutes for the planned prototype session, including a small selection of optional content. Treat these numbers as design targets to validate.
- If the story exceeds the target, remove repeated platforming, repeated dialogue and optional encounters first. Preserve the nine levels and the emotional beats.
- Verify every level can be completed without fighting or collecting an item.
- Verify both branches rejoin, checkpoint recovery retains progress and the ending plays once.
- Ask children what Zal learned and whether they think he needed to earn Sam’s love. Revise any moment that implies his appearance or skills justify care.
