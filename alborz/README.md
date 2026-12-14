# Zal & Simorgh | The Mountain Path

The main Godot project now opens **The Quiet Canopy**, a playable level-design demo. See `START_HERE.md` for launch steps and `LEVEL_DESIGN.md` for its route and mechanics. The original browser trail remains in `../play_alborz.html`; `preview.tscn` remains available for puppet studies.

## Play and inspect

- Use A / D or the arrow keys to move. Jump with Space, W or Up. Jump just before the end of each ledge and hold right through the landing. The touch buttons are an alternative.
- P pauses and R restarts. A fall returns Zal to his latest ledge. Two misses extend the takeoff ledge.
- Puppets shows both actors at a larger scale. Click the scene to cycle poses, press J to see the joints, and pause to inspect a pose. Story poses shows the five stills together. Play returns to the trail.
- The five ledges span 2,360 pixels in a 1,280 × 720 view. Two memories lead to the nest. This short test omits the full storybook, narration, localization and quiz.

## Art and animation

| Actor | Independent pieces or poses | Artwork |
| --- | --- | --- |
| Zal | 16 | Head, hair, scarf, robe and two chains each of sleeve, forearm, hand, thigh, shin and shoe |
| Simorgh | 9 | Head, neck, crest, body, tail, two wings and two feet |
| Sam | 3 | Regret, kneeling reunion, welcome |
| Baby Zal | 2 | Asleep and awake |

The near and far limbs have separate pivots, draw order and motion. They share PNGs to keep the kit small. The 25 moving parts use 17 unique paintings. The gait uses a two-segment leg solve with a planted stance. Simorgh is designed for perching and greeting. The folded wings have limited travel.

Import project.godot in Godot 4.8. Open zal.tscn or simorgh.tscn and select AnimationPlayer. Zal has idle, run and jump. Simorgh has idle and greeting. Each named Node2D is a joint. Its Paint child holds the sprite offset. Use the root as the foot anchor. Place the art folder at res://art/ when transferring scenes to another Godot project. Keep the node paths intact when editing keys. The five story poses are PNGs in art/sam and art/baby.

The browser reads rigs.js and motion.js. The portable pivots.json uses pixels from the parent joint, clockwise degrees, width and height in rig space, normalized texture pivots u and v from top left, and draw order z. Equal z values follow array order. Each part uses art/<actor>/<part>.png. The world folder has the mountain backdrop, rock, juniper, branch, flowers, grass, cloud, feather and nest. A single ledge sprite scales to each platform. Art and collision remain separate.

These are original AI-generated painted cutouts based on the project's earlier art direction. The supplied rig diagrams informed the part structure. The supplied reference images are not distributed. The climb is an adaptation of Zal's childhood in the Shahnameh. The character parts are editable layers in Godot, with raster paint inside each layer.

## Source kit

The archive includes studio/sheets with the full-resolution generated atlases. To rebuild with Node.js from the archive root, use studio/slice.cjs with sharp, then studio/export.cjs to bake the animation scenes. Export overwrites generated scenes. Save manual adjustments separately first. The original rock and tree are in painted_proofs. The headless browser check uses Playwright and installed Chrome. The Godot verification script checks texture counts and changes to transforms during playback. These checks do not measure child comprehension or mobile performance.

