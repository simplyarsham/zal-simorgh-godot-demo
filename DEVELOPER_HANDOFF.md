# Developer handoff

## Repository and access

The canonical project is the public GitHub repository [simplyarsham/zal-simorgh-godot-demo](https://github.com/simplyarsham/zal-simorgh-godot-demo). Anyone can clone and run it. A GitHub account with write permission is needed to push directly to this repository. Other contributors can fork it and open pull requests.

The playable First Nest delivery is on `docs/art-direction-jam-plan`, the head branch of [PR 1](https://github.com/simplyarsham/zal-simorgh-godot-demo/pull/1). To try this exact build, clone that branch. After the pull request is merged, use `main` as the team starting point.

## Set up on a new computer

1. Install Git and Godot 4.8.
2. Clone the playable branch with `git clone --branch docs/art-direction-jam-plan https://github.com/simplyarsham/zal-simorgh-godot-demo.git`.
3. Open `alborz/project.godot` in Godot and allow the editor to import resources.
4. Run the existing project with **F5**. On Windows, `Play First Nest.cmd` opens a separate first mission playtest save.

The `.godot/` editor cache is generated locally and is not required in Git. For ongoing development, use a short-lived branch and open a pull request against `main` unless the owner has granted direct write access.

## Project status

This branch includes the playable first mission, The Quiet Canopy, its Godot project and painted runtime assets, Farsi story and UI, player movement and combat, creatures, environmental puzzles, original music and sound effects, and source prompts and generators. The player movement emphasizes precise jumps, double jumps, dashes, wall climbs, responsive retries, and clearly signposted optional routes.

The nine mission story remains a prototype planned around three reusable art packs. Only the first mission is playable in this build. The second and third packs remain design documents. The files under `alborz/pack1/tests/` are deterministic input replays and focused system checks, not a substitute for a human first playthrough. Review the character asset provenance, third party attributions, and licenses before a public release build.

## Where to continue

- [Game design](docs/GAME_DESIGN.md) and [technical architecture](docs/TECHNICAL_ARCHITECTURE.md)
- [Level route and prototype timing](docs/LEVEL_DESIGN.md)
- [Persian source narrative](docs/NARRATIVE_FA.md)
- [Art direction index](docs/art/README.md)
- [All three pack checklists, linked to Persian dialogue](docs/art/STORY_ASSET_CHECKLIST.md)
- [Pack 1 inventory, current assets and missing pieces](docs/art/PACK_1_ASSET_INVENTORY.md)
- [Character rig and cue handoff](docs/art/FIRST_NEST_CHARACTER_HANDOFF.md)
- [Asset provenance and rights notes](docs/art/CHARACTER_ASSET_MANIFEST.md)
- [Offline animation gallery instructions](studio/review/animations/README.md)
- [First Nest painted asset and movement prompts](studio/first_nest_ridge_prompts.md)
- [Music source and asset notes](studio/music/README.md)
- [Quickstart and complete controls](README.md)
- [Contributor setup](CONTRIBUTING.md)

## Review decisions still open

- Choose whether level 3 includes the shepherd encounter or the optional injured eagle. The Persian narrative and English level outline currently differ in emphasis.
- Resolve the finale branch where the level outline offers Zal a choice about meeting Sam, while the Persian scene scripts the meeting.
- Review rights and credits for inherited and generated artwork before a public release build.
