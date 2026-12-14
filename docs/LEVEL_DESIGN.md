# Level Design — Zal & Simorgh: Child of Alborz

> This is the compact playable prototype route. The creator’s full Persian blueprint remains the story source in [NARRATIVE_FA.md](NARRATIVE_FA.md). The design principles are in [GAME_DESIGN.md](GAME_DESIGN.md). Checkpoint behavior and implementation guidance are in [TECHNICAL_ARCHITECTURE.md](TECHNICAL_ARCHITECTURE.md).

## Prototype boundaries

Build nine short levels with a first-play target under 30 minutes. Include the tutorial in level one. Preserve the full emotional arc from abandonment and rescue to Sam’s approach, Zal’s choice, farewell and reunion. The prototype samples the larger Persian blueprint. It does not include every dialogue line, all four secret characters, every optional question, all 27 keepsakes or a fully playable later-life epilogue.

Limit new environment production to three reusable packs. Each pack serves three levels. Level identity comes from a distinct story event, layout, palette variation and a small set of signatures. Reuse geometry, surfaces, actors, interactable patterns, VFX and audio cues. These pack groupings are proposed production boundaries.

### Prototype timing targets

| Level | Main path target | Core moment |
|---|---:|---|
| 1. First Nest | 3 min | Rescue, growing-up montage and first movement |
| 2. Many-Voiced Forest | 2.5 min | Nature, one obstacle and meeting Noushin |
| 3. Alborz Cliffs | 2.5 min | Wall movement and helping a mountain animal |
| 4. Running Waters | 2.5 min | Aban, water puzzle and prejudice |
| 5. Echo Cave | 3.5 min | Light and sound puzzle, Echo Demon, Simorgh listens |
| 6. Garden of Miniatures | 2.5 min | Painter accepts Zal as he is |
| 7. Wild Wind Pass | 2.5 min | Wind and dash, news Sam is coming |
| 8. Dragon’s Passage | 3 min | Observe, cross, then choose whether to help |
| 9. Dawn Peak | 3 min | Familiar moves, return, choice, reunion and farewell |
| **Main route total** | **25 min** | **Design target before optional exploration and retries** |

Keep optional interactions concise and skippable. Limit the prototype to one small keepsake or cultural entry per level at most. The total prototype session should remain around or below 30 minutes. Player skill and exploration change completion time, so test actual first runs and shorten repeated challenges or dialogue where needed. Do not hide the ending behind optional content.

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

## 1. First Nest

**Pack 1.** Start with two brief illustrated moments for Sam’s decision and Simorgh’s rescue, followed by a short growth montage. Young Zal wakes in the warm nest. A chick demonstrates walking and a short hop. Teach movement and variable jump height. A low branch catches a missed jump. A high perch offers one optional view.

Use the nest rebuilding puzzle only if it can be solved with three nearby branches in a few interactions. Keep Zal’s question about why he cannot fly and Simorgh’s answer short. The point is that Zal is human and has ways of moving that the birds do not.

**Exit.** Zal looks down at the forest and chooses to explore. Set a checkpoint before the first drop. One optional turtle encounter can replace other hidden characters in this level.

## 2. Many-Voiced Forest

**Pack 1.** Teach double jump over a safe basin. Follow bird calls or visible ripples to the next trail. Use one invented Thorn Roller with a clear warning pose. The player can wait, climb around it or use a forgiving defensive move. A simple water path opens flowers and demonstrates cause and effect.

Meet Noushin as the single major social moment. She notices Zal’s hair with curiosity and treats it naturally. Keep the Hyrkanian forest entry optional and brief, with reviewed sourcing. Do not include every hidden character and dialogue tree from the full blueprint.

**Exit.** Two branches rejoin above a stream and lead to the cliff base. A lantern sits at the join.

## 3. Alborz Cliffs

**Pack 1.** Teach wall jump over a broad recovery floor. Use one timing obstacle, the invented Stone Clinger, with a visible preparation movement. A goat passage puzzle opens a safe route by moving obstacles. Use either the shepherd or the injured eagle as one short optional encounter.

Teach persistence and problem solving through movement rather than an additional cutscene. The optional Alborz entry distinguishes the epic setting from documented geography.

**Exit.** A lower route rejoins at a lantern before the descent into the water valley.

## 4. Running Waters

**Pack 2.** Introduce environmental flow with one floating object. Aban explains the water channels through the task. Balance a small number of gates so a garden, wheel and platform each receive water. Show the result immediately. Reset safely and offer an optional hint after repeated attempts.

Include the short moment where passersby react to Zal’s white hair. Let him feel hurt. Aban validates his feelings and reminds him he does not have to change.

**Exit.** All channel branches reconnect at a dry ledge and lantern before the cave. Cultural notes on qanat or water systems are optional and must be checked.

## 5. Echo Cave

**Pack 2.** Shelter from a storm. Teach one lamp interaction and one light puzzle. Then use three tone stones with visual equivalents so the player can solve the sequence with sound muted. The Echo Demon repeats others’ judgments about Zal.

Do not turn this into a combat encounter. Find and light the echo sources. Zal may say that the words hurt, then recognize that the Demon only repeats what it heard. Simorgh listens and reassures him. This is the prototype’s main emotional turning point, so preserve time here by removing secondary cave challenges.

**Exit.** A dry shelf and lantern precede the last stone. The rain softens into a page-turn transition.

## 6. Garden of Miniatures

**Pack 2.** Mark the scene as an imagined book world outside ordinary time. Restore a few missing color accents in one compact puzzle. The painter asks Zal to sit for a portrait. Zal asks whether the painter will change his white hair. The painter depicts him as he is.

The unnamed storyteller can provide one optional short book entry about Ferdowsi or storytelling. Keep historical and later cultural periods distinct from the epic period. Reuse manuscript framing and existing art styles rather than making a new full environment library.

**Exit.** A page edge becomes a ridge path. One lantern marks the transition back to the mountain.

## 7. Wild Wind Pass

**Pack 3.** Teach wind direction with leaves and cloth. Teach dash over a safe ledge, then combine the two. Wind changes horizontal distance in a predictable direction. Use an invented pass hawk as a visual obstacle only if it can be avoided without new combat rules. A small windmill puzzle directs the airflow.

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

- Time at least five first playthroughs with players unfamiliar with the game. Record total time, pauses, deaths, retries, hints and optional detours.
- Target 20–25 minutes for the main route and no more than 30 minutes for the planned prototype session, including a small selection of optional content. Treat these numbers as design targets to validate.
- If the story exceeds the target, remove repeated platforming, repeated dialogue and optional encounters first. Preserve the nine levels and the emotional beats.
- Verify every level can be completed without fighting or collecting an item.
- Verify both branches rejoin, checkpoint recovery retains progress and the ending plays once.
- Ask children what Zal learned and whether they think he needed to earn Sam’s love. Revise any moment that implies his appearance or skills justify care.
