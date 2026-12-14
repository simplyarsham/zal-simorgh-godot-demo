# Three-day art schedule and acceptance checks

Use the Nest to decide how much new painting the game can afford. Plan for one developer directing Codex across three working days, with brief reviews by the owner, a Persian reader and available players. The time windows are estimates. No generation rate or running build has been verified.

**Scope of the first approval.** Prepare and evaluate the Nest art package only. The Game Director owns the playable route, gameplay changes, packaging and release. Coordinate through the shared repository. Later sections below describe the team schedule if the pilot passes and the owner authorizes expansion. No part of this plan authorizes external publication.

## Day 1 · Prove the Nest

### First quarter · Establish the baseline

**Dependency.** Pair the [game snapshot](https://github.com/simplyarsham/zal-simorgh-godot-demo/blob/034252b/alborz/project.godot) with the [approved design documents](../GAME_DESIGN.md). Confirm current revisions and isolate concurrent work in a separate branch or worktree after approval. Keep the older local prototype intact. Ask the Game Director for the working Godot 4.8 Windows baseline, matching templates and the current tutorial scene. Confirm the editor, rendering mode, installed fonts and release output.

**Sol and Luna.** Inventory the six sheets, 31 runtime raster files, font notices, import settings and rig pivots. Check source rights and generation access. Capture a baseline at 720p and 1080p, with the original camera and pose. Compare gameplay, dialogue and an enlarged character view. Preserve the reference build and its asset hashes.

**If blocked.** Continue approved concept and static asset review while the team resolves missing templates, permissions or scene dependencies. Record exactly what is missing. The older five-passage route can test scale and movement but cannot establish that the new tutorial works.

### Middle half · Build only the pilot

**Astra and owner.** Review one size lineup and one composition before committing to detailed painting. Look for an 8–10-year-old profile, white hair, rust-red scarf, maternal Simorgh and a chick distinct from both. Reject details that cover feet, ledges or facial expressions. Use a single targeted revision before reevaluating time.

**Sol.** Adapt the current rigs, refine the priority silhouette, prepare Sepidak and the turtle, separate the mountain layers, and assemble the shared nest and cliff kit. Stage the branch pickup, two nest states, Persian exchange, landing and ambient effects. Reuse existing painted pieces wherever they meet the quality bar.

**Luna.** Check the staged exports, alpha edges, pivots, hashes, reference paths, origin records and required notices. Compare an approved preview with the game import. Keep manual edits intact.

### Last quarter · Review before expanding

**Evidence packet.** Supply matched before and after frames of the same view. Include one gameplay-scale view with Zal on a light ridge and one against shadow, a close dialogue frame, damaged and repaired nests, a debug collision overlay and one uninterrupted short recording of the jump, collection and repair. Keep concept images labeled separately.

**Decision.** Accept the visual foundation only if the required checks below pass in Godot. Send the owner the captures, blockers, measured cost and a short list of reuse decisions. Stop new realm art here until authorized. The wider team can test its forest and waterfall crossing with available material under its own plan.

**If the pilot slips.** Reduce new ornament, secondary motion and variation first. Keep the required pilot list visible. A pending turtle, unsupported interaction, missing capture or unreadable Persian exchange means a partial pilot. Report it and propose a focused repair. Do not silently substitute concept art.

## Day 2 · Apply the approved kit across the route

**Conditional on pilot acceptance and permission to expand.** In the first half, test the kit on the forest, cliffs, waterways and cave. In the second half, carry it into the garden, wind pass, dragon passage and summit. Reserve time for the return, farewell and one Sistan still. Prefer one distinct landmark and action per realm over multiple scenic variants.

**Game Director dependencies.** Resolve the forest encounter and feather timing in the shared design files before illustrating them. Use the Persian scenes as the proposal. Confirm that the Sistan still follows the descent and adds no new gameplay, dialogue or forced forgiveness. Keep the young Zal design.

**End-of-day evidence.** Assemble a nine-frame contact sheet at matched scale plus the ending. Confirm the team can run from the illustrated opening through the return, descent and Sistan image. Check an optional detour, a checkpoint restore, and a route that skips keepsakes. Record missing sections explicitly.

**If behind.** Reuse approved platforms, sky layers, dialogue portraits and transitions. Cut extra flowers, duplicate prop variants, optional side illustrations and complex cutscenes first. Preserve the three color phases, each realm’s distinguishing silhouette, required cues and the Sistan still. Flag an incomplete route at the end of day two.

## Day 3 · Freeze and verify

**First half.** Freeze new content. Run the final route on the packaged Windows build. Compare quiet and busy frames, test Arabic-script shaping with a Persian reader, and review the protagonist and all danger cues at 1080p. Have the team verify every lantern, recovery, chapter change and ending.

**Second half.** Correct release blockers only. Retest the affected sequence and the full ending. Supply captures, timings, file and credit lists, unresolved issues and the last working package to the Game Director. Test a freshly unpacked build outside the editor. Reserve the remaining time for submission preparation. Browser testing is optional only after Windows passes.

## Acceptance checklist

Use pass, fail or untested for each check. Record the build revision, scene, hardware, evidence and reviewer. Any unresolved required check keeps that milestone open.

- **Character.** Zal is identifiable in profile against both sky and rock. Hair stays white through every effect. The scarf, hands and feet separate in motion. Simorgh and Sepidak remain distinguishable in silhouette. No joint detaches or slides through a planted pose.

- **Interaction.** A newcomer can point to the landing, distinguish the upper shelf from solid rock, find the three branches, see the repair and recognize the lantern without coaching. Confirm the branch never looks like the farewell feather.

- **Composition.** At both design and target sizes, test stills, movement, grayscale and muted play. No foreground leaf hides a required ledge. No HUD element overlaps an essential pickup. Verify particles fade before hiding the next decision.

- **Controls and text.** Test short and held jumps with the actual collision overlay. Confirm right-to-left flow, punctuation, key prompts, variable text speed, reveal, skip, replay, focus and input labels. Ensure that menu hit areas match their visible panels.

- **Story and learning.** The player can complete the route without optional finds. Sam accepts responsibility regardless of performance. The closing illustration retains Zal’s identity and his bond with Simorgh. A Persian reviewer checks attribution and child suitability.

- **Performance.** Follow the [technical proposal](../TECHNICAL_ARCHITECTURE.md). Run a fixed route three times in a 1920 × 1080 Windows release build, prioritizing integrated graphics. Target 60 FPS, at least 95% of gameplay frames at or below 17 ms and no repeated stalls over 33 ms. Report transition hitches, frame times, texture memory, draw calls, load time and adapter separately. Label any 720p fallback.

- **Build and rights.** Confirm a clean import, portable font and shader references, valid source records, credits and license notices, no accidental changes to gameplay or collision, and successful startup on a second ordinary PC where available. Record untested hardware.

**Player check.** Aim for five newcomers including beginners if available, with appropriate adult supervision for children. Observe first jump, wrong turns, repeated misses, hint use and what players understand about the feather and Sam. Record aggregate observations only. Retest any recurring misread after a targeted change.

## Roles and handoff

**Astra** handles ambiguous character and composition decisions, difficult visual tradeoffs and final review. **Sol** owns approved art iterations, animation and Godot art integration. **Luna** handles deterministic file checks, metadata, atlas packing and repeatable capture comparisons. Start with standard effort and escalate only for a specific unresolved issue. Confirm model availability at production time.

**Human owners.** The project owner approves direction, expansion and any new cost. The Game Director owns gameplay and release readiness. The Persian and cultural reviewers confirm accuracy. A missing reviewer leaves the relevant check unverified.
