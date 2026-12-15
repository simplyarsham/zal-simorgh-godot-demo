# The First Nest · Character asset manifest

These assets were made from the approved Phase 1A references using built-in ImageGen on 2026-12-14. The service did not expose a model version. The original component sheets are kept outside the Godot project. The references were supplied or produced for this project and guided the art rather than serving as runtime assets. Release rights for inherited artwork and generated assets remain subject to the project owner’s review. Vazirmatn uses its [bundled license](../../alborz/art/Vazirmatn-LICENSE.txt).

## Original sheets

| Sheet | Size | Tool output ID | SHA-256 |
| --- | --- | --- | --- |
| [Zal](../../studio/source/first_nest_characters/zal_components.png) | 1254 × 1254 | `exec-6ac3cdf1-46e4-4a4d-8c43-945e7290c3e4` | `75a349b824d45676eb094319d89c64fac1046dffba42106e72b4d728bde58d3e` |
| [Simorgh](../../studio/source/first_nest_characters/simorgh_open_wing.png) | 2032 × 774 | `exec-0a038466-be3d-49aa-8d09-7873c727574c` | `f37d0175cb5e81ce68ae6c6bb4319042fdc785877bff566fd1781e7ab281e4a4` |
| [Sepidak](../../studio/source/first_nest_characters/sepidak_components.png) | 1774 × 887 | `exec-c1006bb5-e8cb-43b4-9889-5ac02730f7ff` | `4dd9c4ac1c1383878b58fa2b3833f8963cb8dbf9f602e42faF84ac14902d4fdd` |

Approved reference inputs are preserved in the [Phase 1A review packet](../../studio/review/first_nest_v01/README.md). The Zal request also used the inherited head and coat as crop fit guides. The Simorgh request used the inherited folded wing as a painting guide.

## Runtime parts

All parts are under `alborz/art/first_nest_characters/`.

| File | Dimensions | Purpose | SHA-256 |
| --- | --- | --- | --- |
| [zal_head.png](../../alborz/art/first_nest_characters/zal_head.png) | 192 × 218 | Zal neutral face | `6c83ddd1f0f3a212da892625add35381e8cba6600ea23a5dfaf15922f4a245a7` |
| [zal_speak.png](../../alborz/art/first_nest_characters/zal_speak.png) | 192 × 218 | Zal speaking and happy face | `342acf205b66061c3688e034e49541ae936ffa1d69cad767591bde9e048b035c` |
| [zal_concerned.png](../../alborz/art/first_nest_characters/zal_concerned.png) | 192 × 218 | Zal concerned face | `2fafe3b57648d62506392607fbcc0702f658430e9b49d73f07d8e7cf9c1b5cca` |
| [zal_robe.png](../../alborz/art/first_nest_characters/zal_robe.png) | 224 × 275 | Zal coat and scarf wrap | `f3fc9027ef8a5f1021ae453fc5e4530cbc46eb61183d1240124b4aa37186ae7b` |
| [simorgh_wing_open.png](../../alborz/art/first_nest_characters/simorgh_wing_open.png) | 576 × 224 | Simorgh extended wing for both shoulders | `bfb612d39365029bf62fd870adbc399a709803dd5d41953fdc5e6a2588b1f99e` |
| [sepidak_body.png](../../alborz/art/first_nest_characters/sepidak_body.png) | 150 × 112 | Sepidak torso and tail | `87ede5fb1ee6f4c208c17525cc0fde7d778ab1c41eaaf3644d6a50e4623a3f0b` |
| [sepidak_head.png](../../alborz/art/first_nest_characters/sepidak_head.png) | 116 × 132 | Sepidak neutral head and tuft | `4662643d231b41c8b5a73155193b1d534386872db3179291e3359484c32bcf62` |
| [sepidak_speak.png](../../alborz/art/first_nest_characters/sepidak_speak.png) | 116 × 132 | Sepidak speaking head | `e1394d7479a96bce03023807bf8573af90a94636a9d5d421dc4d6da1465956f9` |
| [sepidak_wing.png](../../alborz/art/first_nest_characters/sepidak_wing.png) | 112 × 82 | Sepidak folded wing | `7f46ff382c6090fc0f41474c9d9a1504a3ca56c062fad1b19c02f36674837154` |
| [sepidak_wing_open.png](../../alborz/art/first_nest_characters/sepidak_wing_open.png) | 154 × 104 | Superseded Sepidak spread wing, retained for comparison | `1999363fe257f286cc94ac73fa03f826643d8e21b0e3a703e7f3efcfff661956` |
| [sepidak_foot.png](../../alborz/art/first_nest_characters/sepidak_foot.png) | 74 × 47 | Sepidak shared ankle and foot | `3f7577bb6a06a938e59569d387e983ebb235d2819fd475fd8dc6c3c7d87f7477` |
| [sepidak_wing_open_v2.png](../../alborz/art/first_nest_characters/sepidak_wing_open_v2.png) | 312 × 218 | Current revised Sepidak spread wing used by the rig | `de69fa9cd7cfa782b11cb5ed3ff0d79d33d6417664e820ff50dcba57d3244b29` |

The [staging script](../../alborz/character_showcase/prepare_assets.gd) crops by explicit coordinates, drops alpha below 0.065, trims, resizes and adds a three-pixel guard border. It requires a new staging directory. Review the output and copy selected images into the runtime folder. Scene and cue edits are outside the script's output paths. At runtime the cue adapter caches linearly filtered mip chains by source texture, including reused painted parts. The original runtime art remains in its existing directories.

## Exact production prompts

### Zal

```text
Original Zal & Simorgh game art. Paint matte fine-contour Persian miniature-inspired gouache, matching the reference's shadow and colors. Export transparent PNG with authentic alpha; no background of any kind, shadows, label, border or checkerboard. Components isolated from each other with wide transparent gutters. All art is seen orthographically from the side for an existing 2D rig. Reference 1 is the approved face and costume; references 2 and 3 supply rig crop shapes. Paint a 2-by-2 arrangement in a square transparent image. Top-left: neutral right-facing head of young Zal, age 8–10, soft face, collarless neck cut at the base, white hair cap around the ear and swept back, with no long loose locks beyond the head (existing separate hair sprite handles those). Top-right: exactly that same head with warm open-mouth speaking expression. Lower-left: exactly the same head with raised brow and concerned mouth. Heads all same size and consistent profile and warm tan skin. Lower-right: armless continuous cream coat torso with the red neck wrap, warm narrow ochre sash, simple madder floral decoration at the hem ONLY, no sleeves or torso limbs, match reference 3's neckline, shoulder and hem silhouette, side profile facing right. Separate all four components with empty padding and center each entirely inside its quadrant. No overlap, no props, no repeated scarf tail, no stray components.
```

### Simorgh

```text
Original Zal & Simorgh game art. Paint matte fine-contour Persian miniature-inspired gouache, matching the reference's shadow and colors. Export transparent PNG with authentic alpha; no background of any kind, shadows, label, border or checkerboard. Components isolated from each other with wide transparent gutters. All art is seen orthographically from the side for an existing 2D rig. Paint one standalone fully extended wing for the approved adult Simorgh. Use image 1 open wing pose for silhouette and exact color blocks, and image 2 current folded wing for feather motifs. The thick rounded shoulder joint must be on the left near mid-height and the tapered primaries should extend straight toward the right with a slight graceful upward sweep. Chestnut copper coverts at shoulder transition to cream coverts and dusty slate-teal primaries. Short lengths of skin or blank feather base are unnecessary. All feathers connected into a single wing silhouette. Subtle detail, completely isolated, no body, face, background, or other wing.
```

### Sepidak

```text
Original Zal & Simorgh game art. Paint matte fine-contour Persian miniature-inspired gouache, matching the reference's shadow and colors. Export transparent PNG with authentic alpha; no background of any kind, shadows, label, border or checkerboard. Components isolated from each other with wide transparent gutters. All art is seen orthographically from the side for an existing 2D rig. Paint components from the approved round cream chick with one copper curl, teal wing tips, stubby copper tail and amber feet. Exact 3 column by 2 row grid with only 6 parts, separated by wide clear transparent gutters, no text. Top left round cream torso with short copper tail built into it, pointing left, no head, no wings, feathers continue at upper neck. Top center right-facing round head with one copper tuft, a small closed ochre beak extending right, dark eye, and enough cream neck down to overlap torso. Top right folded cream-and-teal near wing entirely detached, shoulder right and teal taper left. Bottom left spread cream and teal wing, shoulder right and feather tips extend left and upward. Bottom center one amber side-view chick foot and short ankle, points to the right, with no body. Bottom right exactly the original head at the same scale with a small open ochre beak. No full bird or unrelated details. Match the reference chick in every component and keep every part entirely in its cell.
```

## Animation review revision

Sepidak's spread-wing source is [sepidak_wing_v2.png](../../studio/source/first_nest_characters/sepidak_wing_v2.png) (SHA-256 `D2EEAEEA1B800A75106C11F2438748D0FEC39330C8A4B11F1E093D30312CF440`). Built-in OpenAI ImageGen produced the artwork using the original Sepidak components as the reference. The prompt called for one transparent, isolated spread wing in Persian miniature gouache, with ivory coverts, warm gray teal primaries, and copper-gold quill lines. The shoulder sits on the right, with the feather fan extending left and up.

The deterministic Godot preparation script crop uses the full 1536 × 1024 source, trims the low alpha border, and writes [sepidak_wing_open_v2.png](../../alborz/art/first_nest_characters/sepidak_wing_open_v2.png) at 312 × 218 (SHA-256 `DE69FA9CD7CFA782B11CB5ED3FF0D79D33D6417664E820FF50DCBA57D3244B29`). The original remains archived. The generated revision follows the same provenance and rights status as the rest of the generated character art.
