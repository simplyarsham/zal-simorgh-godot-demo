extends SceneTree
## Render every Phase 1B character cue into local sprite sheets for review.

const CELL := Vector2i(960, 720)
const FULL_FRAME := Vector2i(1280, 720)
const FRAME_CROP := Rect2i(160, 0, 960, 720)
const FPS := 30
const COLUMNS := 4
const MAX_ROWS := 5
const HOLD_SECONDS := 0.35
const GROUND_Y := 600.0
const STAGE := Color("#13263d")
const GOLD := Color("#ab8050")
const ACTORS := {
	"zal": {
		"scene": "res://character_showcase/zal.tscn",
		"height_at_game_scale": 56.0,
		"game_scale": 0.225,
		"cues": [
			["breathing", "Nest cue"], ["walk", "Nest cue"], ["run", "Nest cue"],
			["jump_anticipation", "Nest cue"], ["jump_ascent", "Nest cue"], ["fall", "Nest cue"],
			["land", "Nest cue"], ["interact", "Nest cue"], ["speak", "Nest cue"],
			["listen", "Nest cue"], ["happy", "Nest cue"], ["curious", "Nest cue"],
			["concerned", "Nest cue"], ["idle", "Nest cue"], ["jump", "Nest cue"],
		],
	},
	"simorgh": {
		"scene": "res://character_showcase/simorgh.tscn",
		"height_at_game_scale": 107.0,
		"game_scale": 0.31,
		"cues": [
			["breathing", "Nest cue"], ["look", "Nest cue"], ["wing_display", "Nest cue"],
			["takeoff", "Nest cue"], ["flight", "Nest cue"], ["land", "Nest cue"],
			["speak", "Nest cue"], ["listen", "Nest cue"], ["affection", "Nest cue"],
			["idle", "Nest cue"], ["greeting", "Nest cue"],
		],
	},
	"sepidak": {
		"scene": "res://character_showcase/sepidak.tscn",
		"height_at_game_scale": 19.0,
		"game_scale": 0.175,
		"cues": [
			["idle", "Nest cue"], ["walk", "Nest cue"], ["hop", "Nest cue"],
			["flap", "Nest cue"], ["short_flight", "Nest cue"], ["land", "Nest cue"],
			["speak", "Nest cue"], ["playful", "Nest cue"], ["curious", "Nest cue"],
		],
	},
}

var output_dir := ""
var background: ColorRect
var baseline: ColorRect
var actor_root: Node2D
var actor_player: AnimationPlayer

func _initialize() -> void:
	call_deferred("_render_all")

func _render_all() -> void:
	var args := OS.get_cmdline_user_args()
	if args.is_empty():
		push_error("Pass an absolute output folder after --")
		quit(2)
		return
	output_dir = args[0]
	var absolute_output := ProjectSettings.globalize_path(output_dir)
	if DirAccess.make_dir_recursive_absolute(absolute_output) != OK:
		push_error("Could not create gallery output folder: " + absolute_output)
		quit(3)
		return

	root.size = FULL_FRAME
	root.transparent_bg = false
	background = ColorRect.new()
	background.z_index = -100
	background.color = STAGE
	background.position = Vector2.ZERO
	background.size = Vector2(FULL_FRAME)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(background)
	baseline = ColorRect.new()
	baseline.z_index = -99
	baseline.color = GOLD
	baseline.position = Vector2(FRAME_CROP.position.x + 36, GROUND_Y)
	baseline.size = Vector2(FRAME_CROP.size.x - 72, 1)
	baseline.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(baseline)

	var manifest := {"fps": FPS, "cell": {"width": CELL.x, "height": CELL.y}, "columns": COLUMNS, "actors": {}}
	var total := 0
	var marks := Node2D.new()
	marks.z_index = -90
	root.add_child(marks)
	for i in 28:
		var tick := ColorRect.new()
		tick.size = Vector2(3, 10)
		tick.color = Color("#d5aa72")
		tick.position = Vector2(i*54, GROUND_Y+6)
		marks.add_child(tick)
	for actor_name: String in ACTORS:
		var actor_data: Dictionary = ACTORS[actor_name]
		var packed := load(actor_data["scene"]) as PackedScene
		if packed == null:
			push_error("Could not load " + String(actor_data["scene"]))
			quit(4)
			return
		actor_root = packed.instantiate() as Node2D
		root.add_child(actor_root)
		actor_root.position = Vector2(554 if actor_name == "simorgh" else 640, GROUND_Y)
		# Equal painted heights keep tiny Sepidak readable beside the larger designs.
		actor_root.scale = Vector2.ONE * float(actor_data["game_scale"]) * 0.794 * 435.0 / float(actor_data["height_at_game_scale"])
		actor_player = actor_root.get_node("AnimationPlayer") as AnimationPlayer
		actor_player.callback_mode_process = AnimationMixer.ANIMATION_CALLBACK_MODE_PROCESS_MANUAL
		await process_frame
		await RenderingServer.frame_post_draw

		var rendered_cues: Array[Dictionary] = []
		var actor_dir := absolute_output.path_join(actor_name)
		if DirAccess.make_dir_recursive_absolute(actor_dir) != OK:
			push_error("Could not create actor folder: " + actor_dir)
			quit(5)
			return
		for cue_data: Array in actor_data["cues"]:
			var cue: String = cue_data[0]
			var origin: String = cue_data[1]
			var requested := StringName(cue)
			var selected := StringName("nest/" + cue) if actor_player.has_animation(StringName("nest/" + cue)) else requested
			if not actor_player.has_animation(selected):
				push_error("Missing animation %s on %s" % [cue, actor_name])
				quit(6)
				return

			# Every clip starts from the same neutral rest pose, including when both
			# clips are from the same AnimationLibrary.
			var rest := StringName("nest/rest_pose")
			if actor_player.has_animation(rest):
				actor_player.play(rest, 0.0)
				actor_player.advance(0.0)
			actor_player.play(selected, 0.0)
			actor_player.advance(0.0)
			var animation := actor_player.get_animation(selected)
			var looped := animation.loop_mode != Animation.LOOP_NONE
			var playback_seconds := float(animation.length)
			var hold_frames := 0 if looped else int(round(HOLD_SECONDS * FPS))
			var frame_count := maxi(2, int(ceil(playback_seconds * FPS)) + hold_frames)
			var columns := mini(COLUMNS, frame_count)
			var page_size := columns * MAX_ROWS
			var rows := mini(MAX_ROWS, int(ceil(float(frame_count) / columns)))
			var sheet := Image.create(columns * CELL.x, rows * CELL.y, false, Image.FORMAT_RGBA8)
			var files: Array[String] = []
			for frame_index in frame_count:
				var elapsed := playback_seconds * frame_index / frame_count if looped else minf(float(frame_index) / FPS, playback_seconds)
				var animation_time := fposmod(elapsed, animation.length) if looped else minf(elapsed, animation.length)
				actor_player.seek(animation_time, true)
				var stride := 0.0
				if actor_name == "zal" and cue in ["walk","run"]:
					stride = 92.0/0.60 if cue == "walk" else 118.0/0.39
				elif actor_name == "sepidak" and cue == "walk":
					stride = 24.0/0.60
				marks.visible = stride > 0
				marks.position.x = -fposmod(elapsed * stride * actor_root.scale.x / animation.length, 54.0)
				await RenderingServer.frame_post_draw
				var rendered := root.get_texture().get_image()
				if rendered == null or rendered.is_empty():
					push_error("No rendered frame for %s / %s" % [actor_name, cue])
					quit(7)
					return
				rendered = rendered.get_region(FRAME_CROP)
				if rendered.get_size() != CELL:
					rendered.resize(CELL.x, CELL.y, Image.INTERPOLATE_LANCZOS)
				var local_index := frame_index % page_size
				var origin_px := Vector2i((local_index % columns) * CELL.x, (local_index / columns) * CELL.y)
				sheet.blit_rect(rendered, Rect2i(Vector2i.ZERO, CELL), origin_px)
				if local_index == page_size - 1 or frame_index == frame_count - 1:
					var file_name := "%s_%02d.webp" % [cue, files.size()]
					var path := actor_dir.path_join(file_name)
					if sheet.save_webp(path, true, 0.9) != OK:
						push_error("Could not save sprite sheet: " + path)
						quit(8)
						return
					files.append(actor_name + "/" + file_name)
					var remaining := frame_count - frame_index - 1
					if remaining > 0:
						var next_rows := mini(MAX_ROWS, int(ceil(float(remaining) / columns)))
						sheet = Image.create(columns * CELL.x, next_rows * CELL.y, false, Image.FORMAT_RGBA8)
			rendered_cues.append({
				"name": cue,
				"origin": origin,
				"files": files,
				"pageSize": page_size,
				"frames": frame_count,
				"columns": columns,
				"rows": rows,
				"looped": looped,
				"duration": playback_seconds if looped else float(frame_count) / FPS,
			})
			total += 1
			print("Rendered ", actor_name, " / ", cue, " (", frame_count, " frames, ", snappedf(playback_seconds, 0.01), "s)")
		actor_root.queue_free()
		actor_root = null
		actor_player = null
		manifest["actors"][actor_name] = {"cues": rendered_cues}
		await process_frame

	var manifest_path := absolute_output.path_join("gallery.json")
	var manifest_file := FileAccess.open(manifest_path, FileAccess.WRITE)
	if manifest_file == null:
		push_error("Could not write gallery manifest: " + manifest_path)
		quit(9)
		return
	manifest_file.store_string(JSON.stringify(manifest, "\t"))
	manifest_file.close()
	print("Rendered ", total, " animations to ", absolute_output)
	quit(0)
