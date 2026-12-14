# Pack 1 · Nest and Mountain Growth

Track scene completion in the [story, art and animation checklist](STORY_ASSET_CHECKLIST.md#pack-1). This inventory identifies the source pieces to reuse.

**Start with the three-branch repair in The First Nest.** It needs nearly every movement cue, plus a small water puzzle and a directed gust. Build those once here. The forest reuses the water response and the cliffs reuse the wall contact.

The [pacing table](../LEVEL_DESIGN.md#prototype-pacing) budgets **8 minutes** for Pack 1 (3:30 + 2:00 + 2:30) inside the nine-level, 30-minute prototype. The Nest returns in level 9 with different staging and light. Production covers the Nest and shared pieces until pilot review. The other rows estimate later needs.

This audit compares tracked files at [e5382f1](https://github.com/simplyarsham/zal-simorgh-godot-demo/tree/e5382f1) with the [playable route](../LEVEL_DESIGN.md#1-first-nest), [Persian scenes](../NARRATIVE_FA.md) and [control requirements](../TECHNICAL_ARCHITECTURE.md#30-minute-three-pack-prototype-boundary). File presence establishes what can be tried. In-game fit, controller transitions, performance and release rights still need review.

## First Nest production checklist

Each row names a reusable piece or action. Counts describe placements and states. Several states can share one painting.

| When | Pieces and visible changes | What to use or make |
| --- | --- | --- |
| Opening · 0:00–0:40 | Sam leaves infant Zal, Simorgh rescues him, seasons pass, the child wakes, a gust scatters three twigs. | Stage [Sam](../../alborz/art/sam/), [infant poses](../../alborz/art/baby/), Simorgh and the mountain plate. Compose the rescue, seasonal transitions, wake and scatter. Provide advance and skip. |
| Home landmark | Large roost on a perch and a distinct small practice nest visible from above. Leave three recognizable gaps, then show a solid rim. | Try the existing nest for the roost. Make one damaged small nest and a fitted woven repair overlay. One interaction completes all three gaps. |
| All three pickups | One forked twig silhouette, three placements, available and collected states. The last twig floats, catches the light, then settles across the gap. | Make a readable pickup separate from scenery. Reuse it for the beak, hand, nest sockets and HUD. Keep count through retries. Reserve Simorgh’s special feather for the farewell. |
| First lip · 0:40–1:10 | Sepidak calls and hops a low root. A higher ledge shows why holding jump helps. | Adapt the hop and run. Supply a root, warm solid ledge, talk marker and pickup prompt. |
| Fork · 1:10–1:50 | Grippable bark, fork, upper perch and thin woven catch shelf with open space underneath. | Make trunk and fork modules. Animate two wingbeats and a peek. Show a distinct second jump, wall slide and push-off. |
| Pool · 1:50–2:30 | Trickle, pool banks, flow direction, tilting bark diverter, floating log, drops, patterned ripples, folded leaf opening in sunlight. | Make separate bark, log and hinged leaf pieces. Animate flow, log travel, ripple timing and reveal with Godot. Bark redirects water. The leaf later aims air. |
| Gust · 2:30–3:00 | Sepidak ruffles before the puff. Leaves indicate direction. Root shelter, narrow gap, lower return and a safe landing remain visible. | Reuse the root, turn the open leaf, animate loose leaves and hair response. Distinguish guard, dodge, drift, dash and recovery. No damage cue for this puff. |
| Repair and exit · 3:00–3:30 | Sepidak tries his beak, Zal kneels and weaves, the rim closes. Simorgh asks a question. A lantern marks the forest path. | Attach the twig to beak and hand in turn. Add a kneel and weave pose, reply selection, repair feedback and lit checkpoint. Show the repaired state on Continue. |
| Pool discovery | Turtle, lit pattern and one illustrated book entry. | The [pilot brief](README.md#in-scope) calls for the turtle as the creature sample. Its encounter is optional for players. Provide idle and point poses. Book and replay controls stay available if skipped. |

## What the repository already provides

| Source | Reuse first | Remaining work |
| --- | --- | --- |
| [Character scenes and libraries](../../alborz/character_showcase/) · [35 preview clips](../../studio/review/animations/README.md) | Zal 15, Simorgh 11, Sepidak 9. Use locomotion, ordinary jump phases, facial acting, flight and conversation. | Check contact and scale when driven by gameplay. Adapt Sepidak’s walk, hop, flap, curious and playful cues for the demonstrations. Add the beak attempt and Zal’s repair action. |
| [Legacy Zal controller](../../alborz/scripts/zal_controller.gd) | Existing procedural poses for sliding, drifting, dash, block and roll are candidates. | The reviewed Zal library lacks named second jump, wall slide and launch, glide, dash, guard, dodge and weave clips. Compare existing poses first. Coordinate state ownership with the Game Director. The demo gates air jump, walls and dash by chapter, while the tutorial needs them from spawn and after retry. |
| [World textures](../../alborz/art/world/) and [skyline](../../alborz/scripts/skyline.gd) | Start with the Alborz panorama, moving cloud, juniper, grass, flowers, branch, rock strip and nest. | Separate near ridge, waterfall and mist, foreground leaf masks and playable plane. Add trunk, roots, fork and canopy pieces. Keep the route readable during pans. |
| [Terrace drawing](../../alborz/scripts/terrace.gd) | Reuse the cliff and shelf drawing approach. | Fit left cap, repeating middle, right cap and tiled face to solid collision. Give climb seams and woven one-way shelves different edges. Vary decoration independently of landing width. |
| [Demo interface and sound](../../alborz/scripts/garden_demo.gd) and [showcase](../../alborz/character_showcase/showcase.gd) | Lamp, panels, notices, chime, melody, Persian labels and bundled Vazirmatn fonts. | Extract reusable states below. The five-passage demo and isolated showcase do not establish a playable Nest. |

## Shared feedback to build in Godot

- **Navigation and progress.** Use one empty and lit lantern component at all three exits, a clear onward cue, resume location, saved feedback and retry notice on save failure. Show a safe landing or repeat demonstration after repeated misses.
- **Persian UI.** Provide a compact three-twig counter, dash readiness, hand bracket, speech marker, page fold, subtle secret movement and pickup notice. Show a single delayed hint with the current keyboard or controller binding and clear it on success.
- **Conversation and book.** Use live right-to-left text, letterbox, speaker, choice focus, speed, reveal, advance, skip and replay. Share focus styling across book, pause, settings and Continue. Include illustration, credit and source fields for optional entries.
- **Motion and audio.** Pair footfalls, jump and landing dust, pickup, weaving, lantern, bird call, wingbeat, gust, drip, splash, stone movement and hazard sounds with visible changes. Reuse particles, shader motion and tweens. Keep wind direction, ripple timing and warnings readable with audio muted and motion reduced.

## Later Pack 1 additions

| Level | Reuse from the Nest | Dedicated work still needed |
| --- | --- | --- |
| [Many-Voiced Forest](../LEVEL_DESIGN.md#2-many-voiced-forest) · 2:00 | Arrange trunks and canopy above a safe basin. Reuse streams, ripples, ledges and lantern at the trail join. | Noushin with a drawing of birds, leaves and Zal (R02_NOUSHIN). Thorn Roller at rest, spines raised, rolling and recovering. Blocked and flowing water, closed bud and open landing flower. Pair calls with visible trail ripples. Optional woodpecker and reviewed forest page. |
| [Alborz Cliffs](../LEVEL_DESIGN.md#3-alborz-cliffs) · 2:30 | Extend the grippable faces over a broad recovery floor. Reuse the lantern on the lower return and show the river valley below. | Stone Clinger at rest, preparing, moving and recovering. One reusable goat design with waiting and crossing poses, movable stone and clear blocked/open passage. Optional geography page. Hold encounter artwork pending the choice below. |

**Cliff encounter remains open.** The pacing table names the shepherd. The detailed level section allows one optional meeting with either the shepherd or the injured eagle. The Persian scene R03_SHEPHERD precedes a hidden eagle rescue. Budget one encounter slot. The shepherd needs a greeting and pointing pose. The eagle needs trapped and released states. Avoid commissioning both.

## First review

Assemble the roost, three pickups, fork, pool and gust in one test scene. Compare a 1280 × 720 capture at 0.794 exploration zoom with 1080p output. Check that the player can distinguish shelf from solid rock, locate the damaged nest, follow the ripples silently, recover a missed jump without losing twigs and recognize the repaired nest after Continue. Time the opening through the lantern against 3:30.

Keep [source sheets](../../studio/sheets/), [approved references](../../studio/review/first_nest_v01/), [character provenance](CHARACTER_ASSET_MANIFEST.md) and runtime files separate. Record new sources, permissions, pivots, dimensions and review captures using the [Godot art specifications](GODOT_ART_SPECIFICATIONS.md).
