extends SceneTree
## Verify the production character resources using Godot's imported textures and player.

const DIR := "res://character_showcase/"
const ART := "res://art/first_nest_characters/"
const ACTORS := {
	"zal": [["idle", "breathing", "walk", "run", "jump", "jump_anticipation", "jump_ascent", "fall",
		"land", "interact", "speak", "listen", "happy", "curious", "concerned"], 16, 0.225],
	"simorgh": [["idle", "greeting", "breathing", "look", "wing_display", "takeoff", "flight", "land",
		"speak", "listen", "affection"], 9, 0.31],
	"sepidak": [["idle", "walk", "hop", "flap", "short_flight", "land",
		"speak", "playful", "curious"], 6, 0.175],
}

var failures := 0

func _initialize() -> void:
	call_deferred("_validate")

func _check(passed: bool, message: String) -> void:
	if not passed:
		push_error(message)
		failures += 1

func _stamp(actor: Node2D, sprites: Array[Node]) -> Array:
	var signature: Array = [actor.get("face"), actor.get("blink"), actor.get("gaze"), actor.get("wing_spread")]
	for node: Node in sprites:
		var sprite := node as Sprite2D
		signature.append([sprite.global_transform, sprite.texture])
	return signature

func _validate() -> void:
	var bytes := 0
	var count := 0
	for file: String in DirAccess.get_files_at(ART):
		if not file.ends_with(".png"):
			continue
		var texture := load(ART + file) as Texture2D
		_check(texture != null, "Missing imported " + file)
		if texture == null:
			continue
		var image := texture.get_image()
		var used := image.get_used_rect()
		_check(image.detect_alpha() != Image.ALPHA_NONE and used.has_area(), "Missing alpha " + file)
		_check(Rect2i(Vector2i.ONE, image.get_size() - Vector2i(2, 2)).encloses(used),
			"Expected a transparent guard border " + file)
		_check(maxi(image.get_width(), image.get_height()) <= 576, "Texture too large " + file)
		bytes += image.get_width() * image.get_height() * 4
		count += 1
	_check(count == 12, "Unexpected number of PNG components")
	print("Imported ", count, " alpha PNGs, ", bytes, " bytes RGBA8 before mipmaps")
	for name: String in ACTORS:
		_check_actor(name)
	print("Character errors: ", failures)
	quit(1 if failures else 0)

func _check_actor(name: String) -> void:
	var scene := load(DIR + name + ".tscn") as PackedScene
	if scene == null:
		_check(false, "Scene failed to load " + name)
		return
	var actor := scene.instantiate() as Node2D
	root.add_child(actor)
	var sprites := actor.find_children("Paint", "Sprite2D", true, false)
	var player := actor.get_node("AnimationPlayer") as AnimationPlayer
	var wanted: Array = ACTORS[name][0]
	_check(sprites.size() == ACTORS[name][1], "Wrong sprite count on " + name)
	for sprite: Sprite2D in sprites:
		_check(sprite.texture != null and sprite.get_parent() is Node2D, "Invalid sprite " + name)
	var stance := &"idle" if name == "sepidak" else &"breathing"
	actor.call("play_cue", stance, 0.0)
	player.advance(0.0)
	player.seek(0.05, true)
	var bounds := Rect2()
	for sprite: Sprite2D in sprites:
		var drawn := sprite.global_transform * sprite.get_rect()
		bounds = drawn if not bounds.has_area() else bounds.merge(drawn)
	print(name, " logical bounds at exploration zoom: ", bounds.size * float(ACTORS[name][2]) * 0.794)
	for cue: String in wanted:
		if not actor.call("play_cue", cue, 0.0):
			_check(false, name + " missing " + cue)
			continue
		player.advance(0.0)
		var animation := player.get_animation(player.current_animation)
		for track in animation.get_track_count():
			var path := animation.track_get_path(track)
			_check(actor.get_node_or_null(NodePath(String(path.get_concatenated_names()))) != null,
				"%s %s dangling track %s" % [name, cue, path])
		player.seek(0.0, true)
		var stamp := _stamp(actor, sprites)
		var changed := false
		for part in [0.19, 0.47, 0.82]:
			player.seek(animation.length * part, true)
			changed = changed or _stamp(actor, sprites) != stamp
		_check(changed, name + " static cue " + cue)
		_check(actor.position == Vector2.ZERO, name + " moved its world anchor in " + cue)
		if animation.loop_mode != Animation.LOOP_NONE and player.current_animation.begins_with("nest/"):
			_check_loop(animation, name, cue)
	_check(not actor.call("play_cue", &"undefined_cue"), name + " accepted undefined cue")
	print(name, " checked ", wanted.size(), " cues and ", sprites.size(), " sprite nodes")
	actor.free()

func _check_loop(animation: Animation, actor: String, cue: String) -> void:
	for index in animation.get_track_count():
		var count := animation.track_get_key_count(index)
		_check(count == 1 or animation.track_get_key_value(index, 0) ==
			animation.track_get_key_value(index, count - 1),
			"%s %s has a mismatched loop endpoint on %s" % [actor, cue, animation.track_get_path(index)])
