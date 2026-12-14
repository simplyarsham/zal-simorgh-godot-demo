# Production Roadmap — Zal & Simorgh: Child of Alborz

> This roadmap follows the creator’s Persian [full narrative](NARRATIVE_FA.md), the shared [game design](GAME_DESIGN.md), the [nine realm plan](LEVEL_DESIGN.md), and the [technical architecture](TECHNICAL_ARCHITECTURE.md).

# Scope and assumptions

The jam prototype covers nine levels in at most 30 minutes, including the opening and ending. Use the [25-minute route and five-minute allowance](LEVEL_DESIGN.md#prototype-pacing) for playtest planning. Cap asset and level design production at [three shared packs](art/VISUAL_DIRECTION_AND_INVENTORY.md#asset-priorities). Current art production remains scoped to The First Nest and reusable foundations.

Plan around three working days, one developer directing Codex, ready access to the existing artwork and a short review window with Persian readers and new players. No assumed overnight production, extra staff or proven model throughput. Effort ratings compare work within this project. They are estimates. The first exported crossing will show whether nine playable sections can be completed in time.

- **Minimum jam release.** All nine sections remain connected and playable. Keep one distinct action and one relevant learning moment in each. Reuse actors, terrain, cues and dialogue controls. Include local branches, a small set of discoveries, one defensive action, a wind puzzle, automatic checkpoint resume, the farewell and life in Sistan. Ship a verified standalone Windows package. Target 1080p at 60 FPS and report actual measurements.

- **Preferred polished release.** Add richer Simorgh arrivals, contextual voice reactions, more animated scenery, a second optional route, better music transitions, expanded controller and remapping support, additional accessibility options and browser testing. Ship a browser build only after it passes its checks.

- **Post-jam expansion.** Consider hand-authored transitions, professionally performed music, a wider range of rigs, more manuscript comparisons and broader hardware testing. A separate set of dream stories could explore other heroes if they fit later goals. No change to the childhood ending is required.

**Critical path.** Prove the Windows package, then one connected crossing with checkpoint resume, then the complete route, then clean-machine acceptance. Cut unique scenery, elaborate cutscenes, secondary puzzles, extra music layers and browser work before touching the nine sections. If the route is incomplete at the end of day two, flag the shortfall immediately. Do not silently substitute the old demo or claim a smaller build meets the brief.

# Milestones after approval

## 1. Recoverable build and measurements · day 1 · medium

**Objective and dependencies.** Establish the first reliable Windows build from the reviewed snapshot. Requires the source repository, the correct Godot 4.8 binary and matching export templates. Use GPT-6.2 Sol Medium for setup and GPT-6 Luna High for the manifest and instructions.

**Deliverables.** Obtain a separate clean checkout, record the starting hash, reconcile any later remote changes, preserve the current files and prepare an isolated development branch when authorized. Inventory source and asset rights. Import with the editor, verify startup, prepare a Windows preset and keep an unchanged baseline package with logs and captures.

**Pass and rollback.** Run both route variants and the recovery script. Record any existing failures and reproduce them before attributing them to new work. Launch outside the source tree without the editor. Measure representative gameplay and capture the ending. The stale archive is never the recovery source. If packaging fails, isolate its cause in the clean copy and leave the baseline intact.

## 2. Nest to forest to waterfall · day 1 · high

**Objective and dependencies.** Prove the shared approach before multiplying content. Depends on milestone 1. Use GPT-6.2 Sol High for controller, transitions and checkpoints. Use GPT-6.3 Astra Medium for a bounded review only if coupled state, camera or movement failures resist a reproducible fix.

**Deliverables.** One polished crossing with the nest lesson, Persian exchange, branch, manuscript discovery, wolf bypass and guard, a small environmental puzzle and sound transition. For the puzzle, read a ripple of water through a fork to identify the ledge sheltered from the gust. The other path drops safely to another attempt. Reuse that rule at Wind Pass.

**Pass and rollback.** Show the path in a running export. Test fast and slow approaches, a missed jump, guard and bypass, a local secret, pause, quit and resume. Confirm no duplicate pickup, clipped text, black transition, dead end or need to fight. Demonstrate the art and movement quality at 1080p. If the crossing fails, revert to the last playable entry path and simplify the shared interaction before building other encounters.

## 3. Complete the nine-section story · day 2 · high

**Objective and dependencies.** Deliver an uninterrupted journey from birth to the home scene using the verified crossing. Use GPT-6.2 Sol Medium for integration, High for progression edge cases and GPT-6 Luna High for approved data, repeated placement and test fixtures. Human reviewers own Persian meaning and suitability for children.

**Deliverables.** Validate nine section definitions, safe checkpoints, branch joins, palettes, cues and story sources. Finish the mountain lessons, Sam’s dream, Simorgh’s promise and reunion. Complete the home scene. Verify new route checks alongside equivalent recovery tests. Preserve the prior playable branch until replacements are proven.

**Pass and rollback.** Finish direct and exploratory runs. Relaunch from each lantern, interrupt a dialogue and recover after a failed puzzle. Confirm that Zal’s appearance and Sam’s welcome are independent of performance. Revert unstable section details individually to the shared layout while retaining each distinct action. Restore only compatible saves and leave the previous version intact.

## 4. Windows release candidate · day 3 · high

**Objective and dependencies.** Freeze features and verify the full game with fresh players. Requires milestone 3. Use GPT-6.2 Sol Medium for diagnostics, High for a reproducible regression and GPT-6 Luna High for credits, checklists and documentation. Humans decide whether movement, art, dialogue and sound work together.

**Deliverables.** Record the real adapter, frame times, resolution, memory, load times and known limitations. Fix blocking problems, complete clean-machine tests and package the executable, data, short launch guide, credits and license notices. Record the archive checksum and keep a copy outside the working build directory.

**Pass and rollback.** Verify startup without Godot, Persian shaping, audio, input, pause, checkpoint recovery and complete play on the unpacked package. Test the final archive again after any packaging change. Report missed targets accurately. Restore the last tested candidate if a late change regresses. Reserve time for submission. External publication requires explicit authorization.

## 5. Conditional browser package · day 3 only if time remains · medium

**Objective and dependencies.** Offer immediate browser play once the Windows release is safe. Use GPT-6.2 Sol Medium. Requires matching templates, web hosting for the test and spare verification time. Keep web changes in a separate preset.

**Deliverables and pass.** Export the same Godot project. Test a fresh browser session, audio after input, focus loss, tab switching, full screen, font loading, storage persistence after reload and both route endpoints. Confirm the full game on the target host before advertising it. Disable the optional release if checks fail. Never replace the Windows package with the older HTML prototype.

# Repository and asset safeguards

[The package filter](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/studio/package.cjs#L4-L14) skips GDScript, shaders, font files, license text, UIDs and other inputs. [The later CRC check](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/studio/package.cjs#L17-L24) checks integrity only. The tracked ZIP opens the old preview. Build a fresh source archive from a reviewed file manifest and compare it with tracked runtime dependencies and notices. Exclude credentials, editor cache, user saves and build outputs. Extract elsewhere, import cleanly, run checks and export again. A source archive cannot substitute for the playable package.

[The slicer](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/studio/slice.cjs#L49-L62) writes into runtime art. [The exporter](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/studio/export.cjs#L22-L54) overwrites actor scenes and pivot data. Keep generated candidates separate from manually approved files. Record source sheet, tool version, crop and asset origin. Compare pivots, hashes, joint names, transparency, poses and in-game captures before accepting specific changes. Freeze regeneration during final testing.

The tree includes [the Vazirmatn license](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/art/Vazirmatn-LICENSE.txt). No repository-wide license, export preset, CI workflow or dependency manifest for the studio tooling was found in the reviewed tree. Confirm distribution rights separately from any decision on licensing the source. Keep a generated-content ledger for the owner’s submission disclosures. Jam eligibility and rules are owner-checked.

Keep the root README for players and build entry points, the project README for rigs and dependencies, the Persian start guide for actual controls, and the level notes for source mapping, route and command details. Pin the Godot version and any tooling required for the chosen build. Document that the standalone browser prototype is separate.

**Lightweight CI proposal.** On pull requests, import with a pinned engine, validate the route and assets, run headless startup, movement, both routes and recovery tests with timeouts, then retain logs. Run scratch extraction and a Windows export on a release candidate. Keep visual checks and playtests separate. If CI setup threatens the deadline, use the same local checklist for the jam.

# Model selection and cost check

These recommendations are provisional. The session’s available model list includes GPT-6 Luna, GPT-6.2 Sol and GPT-6.3 Astra. [OpenAI’s Codex guidance](https://learn.chatgpt.com/guides/best-practices) gives starting points. Availability and reasoning settings do not demonstrate comparative performance on this repository. No model trial or usage comparison has run.

- **GPT-6 Luna High.** Start with data entry against a reviewed example, documentation, routine asset registration, repetitive component instances and simple tests. Compare Extra High when a bounded task needs more reasoning. Keep it only if fewer repairs offset additional usage and elapsed time.

- **GPT-6.2 Sol Medium.** Start here for normal gameplay components, integration, exports, regression tests and debugging with clear reproduction. Use High for movement physics, complex save restoration and failure analysis involving several systems.

- **GPT-6.3 Astra Low or Medium.** Reserve for consequential architecture conflicts, ambiguous cross-system failures or review of hard visual and animation tradeoffs. Escalate only if the cheaper attempt misses a defined check. A human judges the final motion, readability and cultural content. No project-specific case for persistent or maximum reasoning has been established.

**Trial after approval.** Use the same clean snapshot, instructions, tool access, time allowance and acceptance checks for independent attempts. Start with one bounded task such as restoring a claimed forest fragment after a fall and relaunch. Compare Luna High and Extra High with Sol Medium. Use Astra as a comparison on a complex failure or a separately budgeted benchmark. Do not block the deadline on a full comparison.

Use one additional movement task with early and late inputs, and one animation task with a reference capture and a visible landing event before drawing conclusions across categories. Compare first-pass and final results. Have a reviewer inspect coupling, naming, duplication, unnecessary changes, pose timing and visual differences without knowing the model. Recheck all applicable regressions.

Log model, effort, duration to accepted result, usage units or actual billed cost if available, failed tests, regressions, retries, repair time and reviewer corrections. A candidate must pass required tests and visual review with no lost progress or unresolved severe regression. Prefer the least costly passing choice including repairs. One success is insufficient to establish reliability. Repeat on a second task before standardizing a category.

## User approved decisions

- Zal is the protagonist. The complete childhood story covers abandonment, rescue, growing up in nature, discovery, meeting Sam, saying goodbye to Simorgh and beginning a life with Sam.
- The central message is that children should not feel ashamed of being different. Zal does not change his white hair or earn affection through ability, combat or collectibles.
- The jam target includes all nine connected realms. The opening tutorial is realm one, Simorgh’s Nest.
- Players explore local branches and rejoin before moving forward.
- Exploration and action lead. Combat is limited and avoidable where practical. The Echo Demon is resolved through light and discovery. The Dragon of the Passage is an environmental obstacle with an optional rescue choice.
- Windows release is required. Browser is feasible only after Windows succeeds.
- Target 1920 × 1080 at 60 FPS on ordinary Windows PCs. This remains an unmeasured target.
- Continue resumes at the last lantern and retains keepsakes, moves, conversations and lasting changes.
- The owner has checked the jam rules and eligibility. No rules review is outstanding.
- Implementation has not started. The plan is pending the owner’s review of the story and explicit implementation request.

## Risks, dependencies and replan signals

The three day scope is ambitious. The earliest proof is a launchable Windows export and a complete playable crossing from Nest to Forest to Waterfall with a saved checkpoint and a small discovery. Keep the nine sections in the intended story. Simplify custom art, optional collectibles, puzzle variations, soundtrack layers and cutscenes before cutting the main route.

Stop scope expansion and report a replan if the pinned project cannot import, matching export templates remain unavailable, the Windows build cannot launch outside the editor, the first connected crossing repeatedly loses progress, or integrated graphics cannot approach the performance target. A conditional browser build does not take priority over a complete Windows release.

A working candidate stays archived before each large progression change. Revert only the unstable section if possible. No public release, default branch write or external publication is included in this roadmap.
