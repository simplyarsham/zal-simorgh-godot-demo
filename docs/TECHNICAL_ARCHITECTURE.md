# Technical Architecture — Zal & Simorgh: Child of Alborz

> This is a proposed design for the Godot 4.8 source at [revision 034252b](https://github.com/simplyarsham/zal-simorgh-godot-demo/tree/034252bbb901436e9d4c6364421f53b4a1095839). The creative source is [NARRATIVE_FA.md](NARRATIVE_FA.md). Section definitions are in [LEVEL_DESIGN.md](LEVEL_DESIGN.md), and delivery order is in [ROADMAP.md](ROADMAP.md).

# Executive assessment

Use the [GitHub main snapshot at 034252b](https://github.com/simplyarsham/zal-simorgh-godot-demo/tree/034252bbb901436e9d4c6364421f53b4a1095839/) as the source baseline. The inspected branch listing showed main. The local G drive workspace has no Git working tree and starts an older puppet preview. There is no local branch or clean status to assert. The default executable search did not find Godot, but a Godot 4.8 stable Windows binary was identified under Downloads. Verify the exact executable and revision again before testing.

The [project](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/project.godot#L13-L26) launches [a single scripted Node2D](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/garden_demo.tscn) with the Compatibility renderer. The most reusable work is the movement controller, painted rig, segmented landscapes, Persian type, lesson progression and scripted checks. The main obstacle is that the game treats a location, lesson, reward, enemy group and story page as the same number.

**Evidence boundary.** Static review covered source, stored captures, package contents and environment checks. The workspace and ZIP cannot reproduce the current game. No fresh checkout, engine import, live route, profiling, playtest, export or model benchmark ran during planning. Existing logs cannot establish a current pass. After approval, begin from an isolated checkout of the pinned revision and leave the older local prototype intact.

# Specific risks and remedies

- [Five maps, markers, prizes and title entries](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/garden_demo.gd#L17-L41) and [five sky tones](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/skyline.gd#L1-L20) have fixed indices. A sixth location can index past the existing data. Give each section a validated definition with stable names for its art, spawn, exit, checkpoint and lesson.

- [Room entry](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/garden_demo.gd#L180-L225) hides the world and enables a page. [The arena](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/garden_demo.gd#L116-L142) discards the terrain. [Encounter selection](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/duel.gd#L57-L82) assumes four enemy sets. Replace the transition first. Keep the old flow available in the baseline until the new crossing works.

- [Lessons and collectibles](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/garden_demo.gd#L391-L430) use horizontal thresholds and room indices. A new shortcut might skip a skill or grant it early. Check all essential skills before the first required use and let both branches teach or restore the same skill.

- [Camera bounds](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/garden_demo.gd#L219-L225) limit vertical tracking to 231 units. [The controller](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/zal_controller.gd#L195-L220) clamps the player at the top. Test a descent and a wall jump near the upper edge before building cliff layouts. Use section bounds, a modest look down before drops and a steady dead zone. Never hide a required landing.

- [The README](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/README.md#L13-L21) lists W and Up for jumping. [The controller](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/zal_controller.gd#L70-L86) uses Space or C and assigns W and Up to aiming. The [Persian start guide](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/START_HERE.md) assumes a Downloads layout that the [launcher](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/Play%20Quiet%20Canopy.cmd) does not generally discover. Test the final package instructions with a new player.

- [Pause click rectangles](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/garden_demo.gd#L298-L307) differ from [drawn button positions](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/garden_demo.gd#L718-L725). The book and retry areas overlap. Give actual Control buttons ownership of layout, focus and input. Test their edges at both resolutions, with mouse and keyboard.

# A small migration that stays playable

Start by wrapping the existing flow. Introduce a new path only for the nest, forest and waterfall. Keep later sections on a compatible route until the next section is ready. Remove the bridge from the release once nine real sections connect. Use one game root and one active section. Add preloading only when the transition measurement justifies it.

- **Game root.** Keep the player, camera, run progress, music and interface alive across transitions. Own a single mode for play, dialogue, pause, transition and ending. Prevent a second exit or overlapping interaction while a transition is active. No global service is needed for a single playable root.

- **Section scenes and data.** Give each a named entrance, exit, safe lanterns, bounds, terrain and actors. Reuse shared terrain code with a small resource for palette, ambience, available lessons and book references. An exit reports its destination to the root. Validate links from the nest to Sistan, including both branches. A matched foreground element and continuous ambience hide a short swap.

- **Reusable pieces.** [Terrace](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/terrace.gd) draws surfaces, [Skyline](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/skyline.gd) draws the far view and [Creatures](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/creatures.gd) supplies poses. Keep the drawing logic. Put patrol, warning, contact, retreat and reset in a small encounter component. Share the gust’s timing with the leaves and sound. Keep player movement in the existing controller.

- **Player.** Replace chapter comparisons with explicit learned abilities before reordering sections. Reuse movement, collisions, [actor posing](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/zal_controller.gd#L249-L378) and input actions. [The feather drawing](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/zal_feather.gd) supports the older attack pose. Avoid signaling possession of Simorgh’s special gift before the farewell. Keep the full combat path in the recoverable baseline.

- **Interaction and book.** A nearby actor offers an action. The root pauses hazards, frames the speakers and opens the dialogue control. A single completion event sets narrative flags, updates the book and returns control. A replay only displays content. Use a small set of text resources with stable IDs for lines, sources, reactions and accessibility labels.

- **Audio and UI.** Keep music players and volume settings at the root. Let actions report landing, gust, discovery and greeting events. The interface observes the same progress record that controls the route. Prefer local signals between an actor and its owner. No general event bus, inventory framework or world streaming system is needed.

# Resume at the last lantern

**Agreed behavior.** Continue returns Zal to the last activated checkpoint after reopening. The section entrance is a safe initial checkpoint. The proposed single local save needs no sign-in. New Game is a deliberate action with confirmation if it would replace an existing run. Keep accessibility preferences separate.

**Example.** Zal lights the forest lantern, discovers a page and exits before reaching the waterfall. On Continue he starts at the forest lantern. The page is in his book, the pickup is absent, the wolf starts on its patrol and both paths remain possible. A missed jump gives the same result. A replay of the page cannot give another reward.

- **Persist by stable ID.** Store a format version, section and checkpoint, learned moves, claimed pages, completed conversations, permanently solved puzzles, feather and ending state. Update the record at safe checkpoints and immediately after durable discoveries or story changes. The spawn stays at the last lantern until another safe point activates. Do not record velocity, active attacks, a paused camera, unfinished dialogue or moving-platform phase.

- **Make transitions consistent.** Validate the destination and spawn before recording a new section. Commit gift and completion flags together. An interrupted line starts again at a safe point. A skipped scene reaches the same result once. An irreversible change must leave a route from the saved lantern. Otherwise reset that puzzle or advance the safe spawn as part of the same update.

- **Protect progress.** Follow [Godot’s local saving guidance](https://docs.godotengine.org/en/stable/tutorials/io/saving_games.html). Use simple validated data under user://. Write a temporary file, validate it, retain the previous known-good record and replace the active save. Check write errors. Never load arbitrary object data. A failed write leaves progress playable in memory and shows a retry notice. Keep unrecognized newer saves untouched.

- **Recovery.** Reject missing or impossible identifiers. Try the backup, then offer a safe section entrance if its identity is valid. Explain any loss before offering a fresh start. Restore solved geometry, spawn the player, clear transient movement, then return input. Mark a completed game separately so reopening cannot replay the ending endlessly.

- **Tests.** Close and reopen before a lantern, after a page, before and after a permanent puzzle change, during the farewell and after the ending. Test an interrupted write, full or inaccessible save location, corrupt active data and an unknown version using isolated test saves. Verify no duplicate gifts or lost skills. Test browser persistence under its own origin if a web build is offered.

# Movement and measurement

[Authored values](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/scripts/zal_controller.gd#L143-L224) use game coordinates. Run speed is 350 units/s, ground and air acceleration are 4,200 and 2,900 units/s². Initial jump speed is 680 upward, gravity 1,700, early release caps ascent at 285, glide caps descent at 215 and wall slide at 105. The jump buffer is 125 ms, ledge grace 105 ms and wall grace 115 ms. Dash speed is 1,120 for 145 ms. Wind currently adds horizontal motion outside a dash.

**Estimates only.** An unobstructed full jump reaches its ideal apex after 0.40 seconds and rises 136 units before discrete physics corrections. A nominal dash covers about 162 units. Ground acceleration reaches full running speed in about 83 ms. Glide changes airtime. Never use these estimates alone to place a mandatory landing.

Record takeoff speed, apex, distance, landing margin and recovery at a fixed physics rate. Compare taps, held jumps, standing and running starts, late and buffered presses, double jumps, opposite wall kicks, dash endpoints and gusts. Test one physics tick inside and outside each grace window. Try corner collisions and repeated jumps under a low ceiling. Confirm identical mechanics at different display rates.

Start with mandatory gaps at most 70% of measured reliable reach for the approach and elevation. Use 80–90% only for optional paths with safe returns. Tune after observing newcomers. Measure adjustment times before changing acceleration. Keep platform collision consistent with the gold edge. Hold the camera steady during aiming and ease back after landing.

# Test and release evidence

Run the baseline commands from [the level design notes](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/LEVEL_DESIGN.md#L27-L35) after a clean import. Record executable version, commit, OS, active GPU, output resolution, logs and exit codes. [check_route.gd](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/check_route.gd#L25-L99) uses coordinates, a combat loop and two gift choices. [check_recovery.gd](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252bbb901436e9d4c6364421f53b4a1095839/alborz/check_recovery.gd#L18-L50) injects state. Keep those checks pinned to the original until the new tests prove equal or stronger coverage.

- **Automated checks.** Load every section from its valid entrance. Run a direct path and a discovery path with real inputs. Exercise deliberate falls, stuck timers, wrong turns, alternate branches, paused inputs, dialogue skip and replay, controller focus, repeated interactions, hazard retries and all save cases. Assert order and final state. Fail on hangs, script errors or invalid spawns. Keep direct state injection for focused recovery checks.

- **Visual and audio checks.** Compare actual gameplay images at the nest, forest fork, waterfall, cliff wall, gust, farewell and home. Capture both warning and impact frames. Check silhouette, right-to-left shaping, pause clicks, input hints, lack of clipping, subtitle timing, transitions and sound after resume. Staged shots and headless checks cannot test feel, composition in motion or sound.

- **Accessible path.** Provide a forgiving main route with adjustable text speed and music and effects levels. Offer reduced flash and shake, a visual cue for each sound and optional hints. Keep action names independent of physical keys. Test controller focus and remapping where included. Document any untested device rather than claiming support.

- **Human trial.** Aim for five newcomers, including beginners. Use appropriate adult supervision for children. Ask players to start without coaching. Record time to first jump and first exit, wrong turns, hints, deaths and retries per obstacle, secrets found and voluntary book use. Ask what changed about Sam and why Zal kept the feather. Avoid collecting personal data.

- **Proposed review thresholds.** Four of five should leave the nest without help and explain that Zal’s difference was never wrong. Investigate any place where two players stall for a minute or need more than three retries. No softlock or lost save is acceptable. A smaller sample is qualitative only. Optional discoveries are observations, never a completion requirement.

## Approved requirements to apply during implementation

- Target a standalone Windows release first. Add a web export only after Windows succeeds and spare time remains.
- Target 1920 × 1080 at 60 FPS on ordinary Windows PCs. Benchmark the Intel integrated GPU first where available. Keep actual results distinct from targets. The development PC also has an RTX 3060 Ti.
- Preserve the local older animation prototype. Start from the pinned GitHub source in an isolated checkout.
- Continue after closing at the last lantern. Save discoveries as they happen without moving the spawn. Persist acquired skills, keepsakes, conversations, lasting puzzle changes, feather and ending state. Restore hazards and transient states safely.
- Keep all nine short levels playable within a 30 minute prototype target. Simorgh’s Nest contains the tutorial. Branches rejoin locally before the forward exit.
- The legacy controller gates the air jump, wall slide, wall jump and dash by chapter. For the prototype, enable all four on the first spawn and retain them after landing, retry, transition and Continue. Keep normal airborne use limits. Match dash readiness cues to the actual charge. Save tutorial hints separately from ability availability.
- Limit environment and design production to three shared packs at most. Reuse base geometry, characters, encounter patterns, props and interface.
- Every main story scene is reachable without optional rewards or combat.
- Do not overwrite approved hand edits through asset regeneration.
- Preserve provenance and submission records for source, art, fonts, sounds, generated content and licenses.

## Saving and resume contract

Store a small versioned local record in Godot’s user data directory using the documented [saving games flow](https://docs.godotengine.org/en/stable/tutorials/io/saving_games.html). Validate IDs and values before applying them. Do not deserialize arbitrary objects.

Write to a temporary file, validate that file, retain the previous known good version, and replace the active save. Check write errors. A failure to save leaves the current session playable and gives the player a clear retry notice. Keep unrecognized newer saves untouched.

Save on safe checkpoints, durable discoveries, dialogue outcomes and permanent puzzle changes. Do not save velocity, an in flight attack, camera easing, unfinished dialogue or moving platform phase.

Load sequence: validate the save, resolve last safe section and checkpoint, build persistent section state, restore skills and collected items, reset hazards and transient player motion, set spawn position, then re-enable input. If the current save is damaged, try the backup and then a safe valid section start. Explain any loss before offering a fresh game.

A mid dialogue quit resumes at the last checkpoint. The interrupted line begins again. A replay produces the same result once and cannot duplicate an item. A solved puzzle remains solved if its checkpoint has a safe route forward. Otherwise, reset it or advance the saved checkpoint as part of the same safe transaction.

## Resolution and performance

The source project uses a 1280 × 720 design size, Canvas Items stretch and Compatibility rendering. The chosen target is 1920 × 1080. Test actual 1080p output for legibility, collision alignment, crisp Persian text, pointer targets, camera framing and composition.

The 60 FPS target means 16.67 ms per frame. Proposed acceptance measurement uses a fixed route three times in a Windows release build. Aim for 95 percent of gameplay frames at or below 17 ms and no repeated stalls over 33 ms. Report transition hitches separately. Include waterfall effects, gusts, dialogue, transitions, audio and one retry. These criteria are proposed targets. No performance measurement has passed yet.

Log OS, CPU, GPU and driver, RAM, active adapter, output resolution, display mode, Godot version, build revision and frame time method. Test integrated graphics if available and repeat on an ordinary second PC. An RTX 3060 Ti result alone does not establish ordinary PC performance. A 720p option may be offered as a separately reported fallback.

Use Godot’s profiler for script and physics time, then the Visual Profiler for CPU and GPU rendering costs when available. Record draw calls, texture memory, audio start time and scene load time. Measure before optimizing. If slow, test one change at a time. Preserve readable warnings, Persian text and movement response.

## Windows and conditional web export

The default Godot export template directory was inspected and had zero version folders and zero matching Windows or web release templates. Other custom template locations remain unverified. The repository has no tracked export presets. Locate or install matching templates and create a preset on day one.

Windows acceptance means launching the packaged game from a freshly unpacked folder on a machine without the editor. Verify fonts, input, audio, pause, recovery and an uninterrupted run through all nine sections. Keep the last known working package for rollback.

The project’s HTML packaging script excludes required GDScript, shaders, font files, licenses and other project data. The tracked source archive opens the older animation preview. The HTML demo is an earlier separate prototype. Neither is the Godot release. Rebuild source packaging from a reviewed manifest, extract elsewhere, import cleanly, run checks and verify the resulting Windows export.

Only after the Windows candidate is safe, test browser export from a web server. Validate audio after first input, keyboard focus, resize, pause and resume, persistent storage, route completion and performance. If the web build is unresolved or threatens delivery, ship Windows only.

## Assets, licenses and generated content

The existing Zal segmented rig, Simorgh rig, terrace drawing, skyline, creatures, Persian font and movement controller are valuable assets. Preserve actor pivots, joint names, animation tracks, shader masks and collision separations.

The asset slicer writes into runtime art. The rig exporter overwrites actor scenes and pivot data. Generate candidate assets to a separate staging folder, compare output and retain manual approvals. Record source sheet, tool version, transformations, crop and resulting paths.

The repository includes Vazirmatn license text. A repository wide license, export preset, CI workflow and studio dependency manifest were not found in the reviewed tree. Confirm game asset provenance and license, including recording and composition rights. Track AI assisted content separately for the jam disclosure. Prefer public domain, CC0, or properly attributed CC BY assets where appropriate and retain their original source files and notices as the terms require.

## Safety and fallback

Keep the original pinned revision and its verified package. Each milestone must leave the game launchable. Build each new section behind a valid route. Replace the broken old archive only after the new archive independently passes extraction, import and route checks. Do not claim a runtime, performance, export or playtest result until that check has been executed.



## 30 minute, three pack prototype boundary

The 30 minute figure is a design target for a typical first play session, not a guaranteed wall-clock limit for every player. Plan approximately 25 minutes for the core route and reserve a few minutes for optional discoveries and retries. Measure at least five first playthroughs. If the route runs long, remove repeated traversal, optional scenes and redundant dialogue before cutting required story beats.

Create no more than three environment and design packs for all nine levels. Keep shared base geometry, actor rigs, collision patterns, visual warning language, dialogue UI, checkpoint, interaction and audio systems reusable. Level-specific art should be limited to small signature props, material and palette changes, and layout composition. Do not create a unique biome system, shader or mechanic for each level.

Group levels 1–3 as Nest and Mountain Growth, 4–6 as Water and Story, and 7–9 as Wind and Return. These groups are proposed asset boundaries. Validate that one pack can visually support its three levels before expanding the pack inventory. A pack that needs a separate bespoke sub-library for each level defeats the production constraint.

The full Persian narrative document remains the creative reference. The prototype implements a concise representative arc. Prioritize rescue, childhood curiosity, the Echo Demon conversation, the painter’s acceptance, news of Sam, the dragon passage, Zal’s choice, Simorgh’s farewell and the reunion. Hidden characters, all 27 keepsakes, every line and the later epilogue are optional reference material, not required scope.

Each level should include only its central play lesson, one essential story exchange and at most one brief optional discovery. Keep interactions skippable and avoid forced reading. Use persistent progress to resume safely at the last lantern.
