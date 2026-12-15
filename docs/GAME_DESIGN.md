# Zal & Simorgh: Child of Alborz — Game Design

> The creative reference is the creator’s Persian [full narrative and design document](NARRATIVE_FA.md). This document summarizes the decisions and gives the production team a shared design frame. Detailed section plans are in [LEVEL_DESIGN.md](LEVEL_DESIGN.md), implementation choices in [TECHNICAL_ARCHITECTURE.md](TECHNICAL_ARCHITECTURE.md), and priorities in [ROADMAP.md](ROADMAP.md).

## Jam prototype

The prototype has **nine playable levels**, a **30-minute maximum** for a typical first playthrough including story and ending, and **at most three shared art and design packs**. Use the [level budgets](LEVEL_DESIGN.md#prototype-pacing) when selecting scenes from the full Persian narrative. The opening, return and Sistan illustration fit inside the nine levels. The time limit guides editing and playtesting. Players control reading speed.

## Purpose

Create a story driven 2D platform adventure for children roughly 8 to 12, with a world that older players can enjoy. Players control Zal from infancy through his life in the Alborz mountains, discover the Shahnameh and Iranian culture through play, and reach a meeting with the father who abandoned him.

The core message is that a child does not have to become like someone else to find a place in the world. Zal’s white hair remains part of his identity. Power, collectibles and success never determine whether he deserves care.

## Audience experience

Players should feel safe enough to experiment, curious about the world, capable of learning movement, and free to feel hurt or uncertain when others judge Zal. Failure is a prompt to try again, take a different route or ask for help. The story gives Zal time to decide what he feels about Sam. It does not force instant forgiveness.

The game teaches through action, environmental clues, character interaction and optional entries in the illustrated book. Short Persian dialogue carries essential story. Cultural details are checked and sourced. Fictional characters and episodes are clearly identified as additions.

## Design pillars

1. **Warm, responsive movement.** Running, jumping, double jumping, wall jumping, gliding and dashing feel consistent. The player can predict landings and recover from reasonable mistakes.
2. **Curiosity and care.** Local side paths reward looking closely, helping animals and testing the environment. The main story never depends on optional finds.
3. **A childhood seen through play.** Mechanics express what Zal learns at different ages. Safe observation, movement and puzzles carry more of the journey than combat.
4. **Cultural learning with context.** The Shahnameh, Persian language, Iranian nature, literature, art, music and water traditions appear in settings where they make sense.
5. **One clear artistic and audio identity.** Iranian miniature painting informs composition and ornament while the game keeps original character designs, readable play spaces and its own score.

Check new features against all five pillars. If a feature adds cost but does not support a pillar, leave it out of the three day release.

## Story shape

The player controls Zal. Sam abandons his white haired newborn because he fears what others will think. Simorgh rescues the baby and raises him with her chicks. Zal grows up with a loving family, learns from the natural world, wonders why he cannot fly and starts a journey to understand his identity. He meets human friends, mythical and invented creatures, learns about art and culture, and decides for himself whether to meet Sam.

Sam regrets abandoning his son before he sees Zal’s achievements. He accepts responsibility and promises to stand beside him. Zal is allowed to be uncertain and to need time. Simorgh gives Zal her feather before the two descend. Their later reunion with Sam begins a new life without erasing Zal’s bond with Simorgh. An optional epilogue connects the story to the later birth of Rostam.

The full Persian dialogue, scenes, cast and educational notes are preserved in [NARRATIVE_FA.md](NARRATIVE_FA.md). It is the creative source of truth. This game design document describes the play experience rather than replacing that material.

## The player’s verbs

- Move and explore at a readable pace.
- Jump with variable height. Learn double and wall jumps through safe demonstrations and recoverable practice.
- Glide and dash from the First Nest onward. Wind can extend horizontal reach, with visible and predictable direction.
- Observe animal and enemy patterns. Wait, take another path or use a forgiving defensive move.
- Interact with objects, characters, water, light, wind and cultural discoveries.
- Read optional entries, replay important conversations and continue from the last checkpoint after reopening.

Teach every prototype action during [Sepidak’s nest repair](LEVEL_DESIGN.md#1-first-nest). Give the player one reason to try each action before combining moves. Keep all abilities available from the start. Levels 2–9 vary the terrain, timing and story consequences using the same controls. Where the full Persian story introduces a skill later, use that scene to show Zal growing more confident.

## Combat and danger

The Pack 1 playtest gives Zal three hearts. Contact with an active hazard costs one heart and gives 1.4 seconds of protection. Falls and water cost one heart and return Zal to the checkpoint. A newly lit lantern or losing the last heart restores full health. Retries keep discoveries and activated mechanisms.

Exploration and environmental action lead. Limited combat appears only when it serves character or place. Wildlife should have understandable goals and telegraphs. The player can wait, climb around a threat or defend at a forgiving moment. Combat never blocks the story or measures whether Zal deserves acceptance.

The Echo Demon is an invented figure that repeats other people’s judgments. The encounter is resolved by finding and illuminating the source of the echoes. The Dragon of the Passage is an original creature and an environmental hazard. Zal studies its breath timing and uses the terrain to pass. The player may help free its trapped tail or continue by the safe route. These encounters do not become conventional boss health bars.

No collectible, puzzle or action choice forces Zal to forgive Sam. Hidden characters have their own aims and may decline interaction.

## Exploration, puzzles and rewards

The nine realms form a continuous forward journey with local branches. A side route rejoins the trail before a clear exit. Players may turn back within a realm until crossing that exit. Essential abilities, story scenes and endings stay on the main path.

Use items only when they have an identifiable purpose, such as repairing a small nest, opening a water channel, lighting a cave or restoring a painted scene. A required item must be visible and reachable. It cannot be hidden behind its own lock. Optional keepsakes add illustrations, vocabulary or short cultural context. They are never a completion gate.

Checkpoint progress records acquired keepsakes and completed lasting changes. A retry restores hazards and temporary states while preserving meaningful progress. After closing the game, Continue starts at the last checkpoint.

## Cultural learning and story sources

Clearly separate four kinds of content:

- **Shahnameh source.** Cite the Persian passage and a named edition. Do not label paraphrase as a quotation.
- **Traditional account.** Identify the tradition or source and its limits.
- **Documented culture or history.** Cite a reliable reference and have the claim reviewed.
- **Creative game material.** Mark invented characters, dialogue, encounters and routes as adaptation.

The optional illustrated book records source, translation status, credit and review for each entry. An Iranian cultural reviewer checks dates, language, geography, music and age suitability. Children never need prior cultural knowledge to solve a puzzle. The five characters Sepidak, Noushin, Aban, the unnamed storyteller and the painter are inventions for this game.

References for research include [Ferdowsi’s account of Zal](https://ganjoor.net/ferdousi/shahname/manoochehr/sh2), [Encyclopaedia Iranica on Zal](https://www.iranicaonline.org/articles/zal/), and the later [Rostam birth episode](https://ganjoor.net/ferdousi/shahname/manoochehr/sh25). See the [Metropolitan Museum’s nest folio](https://www.metmuseum.org/art/collection/search/452627) and [Fitzwilliam’s reunion folio](https://shahnameh.fitzmuseum.cam.ac.uk/explore/objects/no-45-the-simorgh-restores-zal-to-sam) as examples of later artistic interpretations. Study them without copying protected imagery.

## Dialogue, access and comfort

The game’s story language is Persian. Support correct right to left layout, Persian shaping, readable Vazirmatn typography, mixed direction text and clear key labels. Text speed is adjustable. The player may reveal a complete line, advance or skip. Essential scenes can be replayed in the book. Simorgh offers optional hints after repeated difficulty. Dialogue does not repeat on every retry.

Offer keyboard and controller play, remappable actions when feasible, separate music and sound levels, reduced flashing and screen shake, clear visual warnings for sound cues, and a forgiving route. Audio is never the sole source of puzzle information. The main game avoids intrusive menus and long mandatory reading.

## Art direction

Use Iranian miniature painting as inspiration for layered composition, patterned surfaces, painted rocks, clouds, gardens and illuminated manuscript framing. The setting is an original interpretation of mythic Alborz, not a reconstruction of historical architecture.

Keep Zal’s white hair and red scarf visible against each background. Silhouette and platform contrast matter more than ornament. Walkable edges, hazards, interactive objects, checkpoints and optional discoveries use consistent shapes and colors. Use three related emotional color movements across the nine realms rather than nine separately produced art styles.

Preserve the existing painted rigs and animation pivots where practical. Animate anticipation, landing weight, planted feet, scarf follow through and Simorgh’s breathing, gaze, takeoff and farewell. Manually improved art must be protected from automatic regeneration. See [LEVEL_DESIGN.md](LEVEL_DESIGN.md) and [TECHNICAL_ARCHITECTURE.md](TECHNICAL_ARCHITECTURE.md).

## Music and sound

Make one original motif that can change as Zal grows. A light plucked phrase supports exploration. A breathy response suggests Simorgh. A bowed reply supports the farewell. Thin the motif in the cave and bring its fuller form back at the reunion. A small percussion accent can mark a discovery.

Sound palette is Iranian inspired and contemporary. It does not claim to reproduce a specific historical performance or musical system without evidence. Distinguish the traditions associated with instruments rather than treating Iranian music as one style. Check [Encyclopaedia Iranica’s music survey](https://www.iranicaonline.org/articles/iran-xi-persian-music/) and [daf overview](https://www.iranicaonline.org/articles/daff-and-dayera-daf-ar/). Track licenses for both the composition and recordings. Use original synthesis when cleared assets are unavailable.

## Reference principles

The full reference review is in [Design references for Zal’s journey](https://chatgpt.com/space/page_6db56590c87c8191aef6abf58c004213). In brief, use forgiving jump inputs and repeated safe chances, tune movement and camera before mass level production, let wind cues appear in motion and sound, connect color to emotion while preserving hazard readability, keep new puzzle rules visible, and use short expressive character calls beside text. Apply those ideas to the existing game rather than copying art, music, characters or layouts.

## Scope decisions

- The prototype has a 30 minute maximum target. Its main path includes all nine concise connected levels, with the tutorial in Simorgh’s Nest.
- Create at most three shared asset and design packs, with about three levels per pack. Build variation through layout, lighting and selected story props.
- Keep the main story within about 25 minutes, with a small allowance for short optional scenes and retries. Validate actual first-play times with children and inexperienced players.
- The player is Zal, and his full childhood story ends with reunion and a new life with Sam.
- Exploration and action lead. Combat is limited and avoidable where practical.
- Windows is required. A browser build is conditional on successful testing and remaining time.
- The performance target is 1920 × 1080 at 60 FPS on ordinary Windows PCs. This is a target, not a measured result.
- Continue resumes at the last checkpoint and retains discoveries, skills, conversations and lasting puzzle changes.
- The planning interview is complete. These docs describe an approved creative direction. Implementation has not been authorized.


## Prototype length and reusable packs

The full Persian creative blueprint in [NARRATIVE_FA.md](NARRATIVE_FA.md) records the broader story, character dialogue, hidden characters, 27 keepsake ideas and optional epilogue. It is the reference for the game's mindset and future growth. The playable prototype is a focused selection of its core arc. It has nine short levels and a 30 minute maximum design target. It does not need every dialogue branch, hidden scene or collectible in the complete blueprint.

Use three shared environment and design packs at most. Pack boundaries are production groupings, not hard story boundaries. Reuse base platforms, props, lighting treatments, actors, creature behaviors and puzzle rules. Make each level feel different through composition, a few signature features and the story beat. Do not make nine bespoke biome asset libraries.

A proposed time budget gives the main route roughly 22 to 25 minutes, with only a few minutes of optional content. Keep dialogue scenes short and skippable. A full book entry or hidden character should be optional. First-play tests establish whether the prototype fits the intended time. This is a target until measured.
