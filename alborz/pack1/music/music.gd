extends Node

# Use an independent playback voice for each cue, including during interrupted fades.
const TRACKS = ["menu", "pack1", "pack2", "pack3", "cutscene", "fight"]
var _voices := {}
var _mix := {}
var _current := ""
var _volume := 0.5

func play_track(key: String) -> void:
	if key == _current or key not in TRACKS:
		return
	if not _voices.has(key):
		var song := load("res://pack1/music/" + key + ".wav") as AudioStreamWAV
		if not song:
			return
		song.loop_mode = AudioStreamWAV.LOOP_FORWARD
		song.loop_begin = 0
		song.loop_end = int(round(song.get_length() * song.mix_rate))
		var voice := AudioStreamPlayer.new()
		voice.stream = song
		voice.volume_linear = 0.0
		add_child(voice)
		_voices[key] = voice
		_mix[key] = 0.0
	_current = key
	if not _voices[key].playing:
		_voices[key].play()

func set_volume(value: float) -> void:
	_volume = clampf(value, 0.0, 1.0)

func _process(delta: float) -> void:
	for key in _voices:
		var voice: AudioStreamPlayer = _voices[key]
		if not voice.playing:
			continue
		var goal := 1.0 if key == _current else 0.0
		var span := 0.75 if key == "fight" or _current == "fight" else 1.65
		_mix[key] = move_toward(_mix[key], goal, delta / span)
		voice.volume_linear = sin(_mix[key] * PI * 0.5) * _volume
		if goal == 0.0 and _mix[key] <= 0.0:
			voice.stop()

func _exit_tree() -> void:
	for voice in _voices.values():
		voice.stop()
