# Production Roadmap — Zal & Simorgh: Child of Alborz

> This roadmap follows the creator’s Persian [full narrative](NARRATIVE_FA.md), the shared [game design](GAME_DESIGN.md), the compact [nine level plan](LEVEL_DESIGN.md), and the [technical architecture](TECHNICAL_ARCHITECTURE.md).

## Prototype scope

The jam prototype covers nine levels in at most 30 minutes, including the opening and ending. Simorgh’s Nest is level one and contains the tutorial. Use the [25-minute route and five-minute allowance](LEVEL_DESIGN.md#prototype-pacing) for playtest planning. Cap asset and level design production at [three shared packs](art/VISUAL_DIRECTION_AND_INVENTORY.md#asset-priorities). Current art production remains scoped to The First Nest and reusable foundations.

Plan around three working days, one developer directing Codex, ready access to the existing artwork and a short review window with Persian readers and new players. No assumed overnight production, extra staff or proven model throughput. Effort ratings compare work within this project. They are estimates. The first exported crossing will show whether nine playable sections can be completed in time. Keep optional scenes brief and test real first playthroughs; 30 minutes is a design target, not a guaranteed time limit.

Limit environment and design production to three packs. Reuse the same base terrain, Zal and Simorgh rigs, UI, checkpoint, puzzle, hazard and interaction components. Use composition, lighting and a few signature props to distinguish the nine levels. Do not make nine separate art libraries.

The full [NARRATIVE_FA.md](NARRATIVE_FA.md) is the creative reference. Implement a concise arc from abandonment and rescue to Zal choosing how to meet Sam, the farewell and the reunion. Prioritize the Echo Demon and the painter scenes because they express the central theme. Keep all other dialogue, hidden characters, the 27 keepsake catalogue and later-life epilogue as optional design reference unless they fit without exceeding the session target.

## Pack plan

| Pack | Levels | Reusable foundation |
|---|---|---|
| **Nest and Mountain Growth** | 1–3 | Nest, branches, foliage, rocks, ledges, mountain silhouettes and small wildlife kit |
| **Water and Story** | 4–6 | Shared rock geometry, water and pool pieces, cave lighting and crystals, manuscript borders and painted surfaces |
| **Wind and Return** | 7–9 | High mountain ledges, clouds, wind indicators, reusable gust and fire cues, dawn palette, dragon silhouette |

Treat these as three shared packs, not hard limits on small variations. Any proposed fourth environment kit requires finding that an existing pack cannot support a needed story beat, and rebalancing schedule and scope first.

## Three day sequence

### Day 1 — Recoverable build and first pack

- Use the pinned GitHub source in an isolated checkout. Preserve the older local prototype.
- Confirm Godot 4.8, acquire matching Windows export templates and verify a standalone Windows launch.
- Record baseline route and recovery test results without changing the existing source.
- Establish shared project conventions for three packs and level data.
- Play through [the full Nest tutorial](LEVEL_DESIGN.md#1-first-nest) before extending the route. Check every action, safe recovery and the lantern save. Reuse these controls throughout levels 2–9.
- Build the nest, forest and cliff route using the first pack. Complete the first connected transition and one checkpoint resume.
- Keep an unchanged working build and capture for rollback.

### Day 2 — Full nine level route

- Complete the water, cave and miniature levels using pack two.
- Complete the wind, dragon and dawn levels using pack three.
- Add one essential story beat per level and brief optional cultural entries.
- Complete a full run from the illustrated rescue through the reunion.
- Verify local branches rejoin, all levels finish without combat and progress restores at the last lantern.
- Time the route and trim redundant traversal or dialogue if needed.

### Day 3 — Validate, polish and package

- Freeze new features and watch unfamiliar players complete the game.
- Aim for a main path near 25 minutes and a session no longer than 30 minutes as a tested design target.
- Confirm the 1080p and 60 FPS target on integrated graphics and an ordinary second PC where available. Report measurements and misses.
- Fix blockers, inspect Persian text, audio, pause, recovery and ending.
- Rebuild and test the Windows package from a cleanly unpacked folder.
- Attempt browser export only if the Windows build is reliable and sufficient time remains.

## Milestones and acceptance

1. **Windows launch is proven.** A clean standalone build opens outside the Godot editor and preserves the baseline. If templates or export fail, stop new environment production and resolve the release path first.
2. **The three packs can carry the full story.** Each pack supports its assigned levels with shared assets and restrained variations. Reject per-level art pipelines.
3. **Nine level prototype is complete.** A new player can complete the main route. Every level has a clear purpose and exit. The story is understandable without optional collectibles.
4. **Session target is met.** At least five first playthroughs are timed. Use the results to remove repetition, not to make children rush. No claim of 30 minutes maximum should be made unless the tested build supports it.
5. **Release candidate is recoverable.** Windows package passes clean-machine startup, Persian text, sound, pause, checkpoints and ending. Keep the last known working package.

## Risks and cut order

The nine levels remain a significant three day schedule risk even with a 30 minute cap. The test on day one is whether the shared kit can produce a polished connected crossing quickly. The critical risks are export setup, stale source packaging, asset regeneration overwrites, checkpoint persistence, Persian display and unmeasured ordinary-PC performance.

If the plan slips, cut in this order:

1. Extra hidden characters and optional conversations.
2. Collectible count beyond one short entry per level.
3. Decorative background animations and unique set dressing.
4. Secondary puzzle steps and repeated enemy variations.
5. Browser export and extra music layers.

Keep the nine level story arc, the three pack limit, readable movement, the Echo Demon’s noncombat resolution, Zal’s choice, the farewell and Sam’s reunion. If those do not fit, report the schedule gap and replan instead of quietly claiming the smaller build fulfills the scope.

## Model use

Use the model assignments from the fuller roadmap only as a starting recommendation. Apply the least costly model that passes the actual task checks. No comparative benchmark on this repository has been run. Human reviewers remain responsible for cultural accuracy, narrative sensitivity, play feel and final art quality.
