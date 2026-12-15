extends Node2D
## Isolated review scene. No movement, collision, saves or combat are simulated here.

const ACTORS := [
	preload("res://character_showcase/zal.tscn"),
	preload("res://character_showcase/simorgh.tscn"),
	preload("res://character_showcase/sepidak.tscn"),
]
const SKY := preload("res://art/world/alborz.webp")
const JUNIPER := preload("res://art/world/juniper.png")
const NEST := preload("res://art/world/nest.png")
const ROCK := preload("res://art/world/rock_platform.png")
const MEDIUM := preload("res://art/Vazirmatn-Medium.ttf")
const BOLD := preload("res://art/Vazirmatn-ExtraBold.ttf")
const PALE := Color("#fce9c7")
const MUTE := Color("#c2d0db")
const GOLD := Color("#ab8050")
const INK := Color("#142035")
const DEMO_ZOOM := 0.794
const WORLD_LIP := 538.0
const REVIEW_LIP := 500.0
const MOTION_BEAT := 0.90
const ACTOR_SCALE := [0.225, 0.31, 0.175]
const MODES := ["lineup", "gameplay", "motion", "expressions"]
const MONTAGE := [
	[&"walk", &"look", &"walk"],
	[&"run", &"wing_display", &"hop"],
	[&"jump_anticipation", &"takeoff", &"hop"],
	[&"jump_ascent", &"flight", &"short_flight"],
	[&"fall", &"flight", &"flap"],
	[&"land", &"land", &"land"],
]
const REACTIONS := [
	[&"curious", &"look", &"curious"],
	[&"listen", &"speak", &"playful"],
	[&"speak", &"listen", &"speak"],
	[&"concerned", &"affection", &"idle"],
	[&"happy", &"breathing", &"playful"],
	[&"interact", &"affection", &"curious"],
]

var actors: Array[Node2D] = []
var mode := "lineup"
var clock := 0.0
var beat := -1
var title: Label
var caption: Label
var dialogue: Label
var speaker: Label
var names: Array[Label] = []

func _ready() -> void:
	for scene: PackedScene in ACTORS:
		var actor := scene.instantiate() as Node2D
		add_child(actor)
		actors.append(actor)
	var ui := CanvasLayer.new()
	add_child(ui)
	title = _label(ui, Rect2(48, 23, 1000, 61), 38, PALE, BOLD)
	caption = _label(ui, Rect2(48, 85, 1170, 35), 16, MUTE)
	for slot: int in 3:
		var label := _label(ui, Rect2(0, 506, 160, 45), 20, PALE, BOLD)
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.text = ["Zal", "Simorgh", "Sepidak"][slot]
		names.append(label)
	speaker = _label(ui, Rect2(64, 572, 1152, 28), 18, PALE, BOLD)
	dialogue = _label(ui, Rect2(64, 601, 1152, 50), 28, PALE)
	for label: Label in [speaker, dialogue]:
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		label.text_direction = Control.TEXT_DIRECTION_RTL
		label.language = "fa"
	var tabs := _label(ui, Rect2(48, 665, 1170, 32), 16, MUTE)
	tabs.text = "1  Lineup       2  Gameplay scale       3  Movement       4  Expressions       Space  Replay"
	var options := OS.get_cmdline_user_args()
	var startup := options[0] if not options.is_empty() and MODES.has(options[0]) else mode
	set_preview(startup)

func _label(parent: Node, rect: Rect2, size: int, color: Color, font: Font = MEDIUM) -> Label:
	var label := Label.new()
	parent.add_child(label)
	label.position = rect.position
	label.size = rect.size
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.add_theme_font_override("font", font)
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	return label

func set_preview(selected: String) -> void:
	if not MODES.has(selected):
		return
	mode = selected
	clock = 0.0
	beat = -1
	var scaled := mode == "gameplay"
	var lane_x := [249.0, 595.0, 1060.0]
	var scene_x := [584.0, 716.0, 622.0]
	for i in actors.size():
		actors[i].position = Vector2(scene_x[i] if scaled else lane_x[i], WORLD_LIP if scaled else REVIEW_LIP)
		var multiplier: float = ACTOR_SCALE[i] * (DEMO_ZOOM if scaled else 2.75)
		actors[i].scale = Vector2.ONE * multiplier
		names[i].visible = not scaled
		names[i].position.x = lane_x[i] - names[i].size.x / 2.0
	speaker.visible = scaled
	dialogue.visible = scaled
	title.text = {
		"lineup": "The First Nest · Character lineup",
		"gameplay": "The First Nest · Gameplay scale",
		"motion": "The First Nest · Movement",
		"expressions": "The First Nest · Expressions",
	}[mode]
	caption.text = "Godot character showcase  /  1280 × 720  /  exploration zoom 0.794" if scaled else "Godot character showcase  /  shared ground anchor and enlarged review scale"
	_step_preview(0)
	queue_redraw()

func seek_preview(seconds: float) -> void:
	clock = seconds
	_step_preview(seconds)
	for actor: Node2D in actors:
		var player := actor.get_node("AnimationPlayer") as AnimationPlayer
		player.advance(0.0)
		player.seek(maxf(0.0, fposmod(seconds, MOTION_BEAT if mode == "motion" else 1.85)), true)
	set_process(false)

func _process(delta: float) -> void:
	clock += delta
	_step_preview(clock)

func _step_preview(seconds: float) -> void:
	var sequence: Array = MONTAGE if mode == "motion" else REACTIONS
	var period := MOTION_BEAT if mode == "motion" else 1.85
	var next := int(seconds / period) % sequence.size()
	if mode == "lineup":
		next = 0
	elif mode == "gameplay":
		next = int(seconds / 2.8) % 2
	if mode == "motion":
		# Position the review instance along an illustrative arc. Its rig remains foot anchored.
		var ascent := fposmod(seconds, MOTION_BEAT)
		var height := 0.0
		if next == 3:
			height = 48.0 * sin(ascent / MOTION_BEAT * PI * 0.5)
		elif next == 4:
			height = 48.0 * cos(ascent / MOTION_BEAT * PI * 0.5)
		actors[0].position.y = REVIEW_LIP - height
	if next == beat:
		return
	beat = next
	var cues: Array = sequence[beat]
	if mode == "lineup":
		cues = [&"breathing", &"breathing", &"idle"]
	elif mode == "gameplay":
		if beat == 0:
			cues = [&"speak", &"listen", &"idle"]
			speaker.text = "زال"
			dialogue.text = "چرا من بال ندارم؟"
		else:
			cues = [&"listen", &"affection", &"curious"]
			speaker.text = "سیمرغ"
			dialogue.text = "چون تو پرنده نیستی، زال."
	for i in actors.size():
		actors[i].call("play_cue", cues[i])
	if mode in ["motion", "expressions"]:
		for i in names.size():
			names[i].text = String(cues[i]).replace("_", " ").capitalize()
	elif mode == "lineup":
		for i in names.size():
			names[i].text = ["Zal", "Simorgh", "Sepidak"][i]

func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode >= KEY_1 and event.keycode <= KEY_4:
			set_preview(MODES[event.keycode - KEY_1])
		elif event.keycode == KEY_SPACE:
			set_preview(mode)

func _draw() -> void:
	draw_texture_rect(SKY, Rect2(-170, -10, 1620, 745), false, Color("#b9b8ba"))
	draw_rect(Rect2(0, 0, 1280, 128), Color(0.05, 0.09, 0.15, 0.9))
	draw_rect(Rect2(0, 657, 1280, 63), INK)
	draw_line(Vector2(0, 128), Vector2(1280, 128), GOLD, 1.0)
	draw_line(Vector2(0, 657), Vector2(1280, 657), GOLD, 1.0)
	if mode == "gameplay":
		draw_texture_rect(JUNIPER, Rect2(888, 151, 335, 369), false, Color("#ded2ba"))
		draw_texture_rect(NEST, Rect2(919, 458, 201, 80), false)
		draw_texture_rect(ROCK, Rect2(265, WORLD_LIP, 785, 97), false, Color("#d5c6b6"))
		draw_rect(Rect2(33, 566, 1214, 87), Color(0.06, 0.11, 0.18, 0.95))
		draw_line(Vector2(33, 566), Vector2(1247, 566), GOLD, 1.0)
	else:
		draw_rect(Rect2(0, 128, 1280, 529), Color(0.06, 0.10, 0.17, 0.58))
		draw_line(Vector2(67, 500), Vector2(1213, 500), GOLD, 1.0)
