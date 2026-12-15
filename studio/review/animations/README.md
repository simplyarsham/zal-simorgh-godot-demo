# The First Nest animation review

Open [index.html](index.html) in a browser. The gallery works offline and contains 35 clips rendered from the Phase 1B Godot character scenes at 960 × 720 and 30 fps.

- Zal: 15 First Nest cues
- Simorgh: 11 First Nest cues
- Sepidak: 9 First Nest cues

Select any cue from the list, use the timeline to scrub, or select **Play all** to play the complete sequence. Looping clips repeat at their authored duration. One-shot clips include a short hold on their final pose. The gallery enlarges each character to a comparable review height; it does not simulate level travel.

## Render archives

`frames_final/` contains the 35 current cue renders used by the gallery. The sibling `frames/`, `frames_v2/` and `frames_v3/` folders preserve earlier review passes and provenance. Do not treat those earlier passes as the current animation set. Gameplay-scale character screenshots, source logs and the short Godot recording are in `../characters/`.

## Rebuild

From the `phase_1b` directory, run the renderer with Godot 4.8:

```powershell
$projectRoot = (Resolve-Path '.').Path
$godotPath = 'C:\path\to\Godot_v4.8-stable_win64_console.exe'
& $godotPath --path (Join-Path $projectRoot 'alborz') --script 'res://character_showcase/render_animation_gallery.gd' -- (Join-Path $projectRoot 'studio\review\animations\frames_final')
node (Join-Path $projectRoot 'studio\review\animations\build_gallery.mjs')
```

The renderer writes WebP pages and a manifest. The builder embeds the manifest in the offline HTML page.

The revised movement lives in editable Godot animation libraries. Zal's walk and run tracks use ankle targets during stance and swing, with hip motion and counter-swing baked onto the existing joints. The Game Director should match the clips' stride to controller speed and drive the separate jump cues from velocity and landing contact.
