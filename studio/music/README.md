# Child of Alborz score

Run `node studio/music/score.mjs` from the repository root to regenerate six stereo, 24 kHz, 16-bit PCM cues. Import the resulting files in Godot after rebuilding. The renderer synthesizes every voice and room reflection locally using a fixed seed. No third-party recordings or sampled melodies are used. The instrument colors are synthesized interpretations.

| Key | Cue | Seconds | Arrangement |
| --- | --- | ---: | --- |
| menu | First Light | 74.88 | A falling felt-piano phrase answered by breathy reed over bowed bass |
| pack1 | Juniper Trail | 46.08 | Plucked lute, quick ornaments, light frame drum and a reed reprise |
| pack2 | Water on Paper | 61.776 | A lower reed with an inflected second and answering high hammered strings |
| pack3 | Above the Clouds | 52.56 | Open rising strings, high answering melody and rolling percussion |
| cutscene | A Wing Above | 40 | Birth, thinning texture at abandonment, reed entrance for rescue, flight and a quiet cadence |
| fight | Spines in Motion | 45.312 | Low plucked pulse, doubled strings and syncopated drum strokes |

`res://pack1/music/music.gd` manages a shared volume and fades between cues. Call `play_track(key)` on scene changes. The cutscene caller should switch to the next cue on skip or completion. When exporting a selected subset of scenes, explicitly include these dynamically loaded WAV resources.
