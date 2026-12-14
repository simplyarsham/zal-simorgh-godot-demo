extends Node2D
## An art-only cue adapter. The caller owns movement, collision and conversation state.

const EYE_SHADER := preload("res://character_showcase/eye.gdshader")
const WING_COVERTS := preload("res://character_showcase/wing_coverts.gdshader")
static var _filtered_textures: Dictionary[String, Texture2D] = {}

@export var performance_library: AnimationLibrary
@export var head_path: NodePath
@export var speaking_face: Texture2D
@export var concerned_face: Texture2D
@export var eye_center := Vector2(0.82, 0.47)
@export var eye_radius := Vector2(0.085, 0.036)
@export var lid_color := Color("#ce9970")
@export var wing_joints: Array[NodePath] = []
@export var open_wing_texture: Texture2D
@export var open_wing_offset := Vector2.ZERO
@export var open_wing_scale := Vector2.ONE
@export var keep_wing_coverts := false
@export var initial_cue: StringName = &"idle"

@export_range(0, 2) var face := 0:
	set(value):
		face = value
		if _head:
			_head.texture = [ _neutral_face,
				speaking_face if speaking_face else _neutral_face,
				concerned_face if concerned_face else _neutral_face ][face]

@export_range(0.0, 1.0) var blink := 0.0:
	set(value):
		blink = value
		if _eye:
			_eye.set_shader_parameter("blink", blink)

@export_range(-1.0, 1.0) var gaze := 0.0:
	set(value):
		gaze = value
		if _eye:
			_eye.set_shader_parameter("gaze", gaze)

@export var wings_open := false:
	set(value):
		wings_open = value
		wing_spread = 1.0 if value else 0.0

@export_range(0.0, 1.0) var wing_spread := 0.0:
	set(value):
		wing_spread = value
		for i in _wings.size():
			var wing := _wings[i]
			var spread := _spread_wings[i]
			if keep_wing_coverts:
				_pose_feather_fan(wing, spread, value, i == 0)
				continue
			wing.self_modulate.a = 1.0 - smoothstep(0.25, 0.85, value)
			spread.self_modulate.a = smoothstep(0.12, 0.78, value)
			spread.scale = open_wing_scale * Vector2(lerpf(0.60, 1.0, value), lerpf(0.83, 1.0, value)) * (0.9 if i == 0 else 1.0)
			# Keep the painted shoulder close to its joint as the tips extend.
			spread.position = open_wing_offset * (spread.scale / open_wing_scale)

func _pose_feather_fan(wing: Sprite2D, fan: Sprite2D, value: float, far_side: bool) -> void:
	# The far feathers lift slightly before the near ones. Both share the
	# same attachment point with the painted part of their own shoulder.
	var unfold := smoothstep(0.0 if far_side else 0.07, 0.92 if far_side else 1.0, value)
	var coverts := wing.material as ShaderMaterial
	coverts.set_shader_parameter("spread", unfold)
	fan.self_modulate.a = smoothstep(0.06, 0.30, unfold)
	fan.scale = open_wing_scale * Vector2(lerpf(0.70, 1.0, unfold), lerpf(0.46, 1.0, unfold))
	if far_side:
		fan.scale *= Vector2(0.88, 0.91)
	fan.rotation = lerpf(0.17, -0.035, unfold)
	var shoulder_px := Vector2(75, 96)
	var shoulder_joint := wing.position + Vector2(86, 102) * wing.scale
	fan.position = shoulder_joint - (shoulder_px * fan.scale).rotated(fan.rotation)

var _head: Sprite2D
var _neutral_face: Texture2D
var _eye: ShaderMaterial
var _wings: Array[Sprite2D] = []
var _spread_wings: Array[Sprite2D] = []
var _active := StringName()

@onready var player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	for node: Node in find_children("Paint", "Sprite2D", true, false):
		var sprite := node as Sprite2D
		sprite.texture = _filtered(sprite.texture)
	speaking_face = _filtered(speaking_face)
	concerned_face = _filtered(concerned_face)
	open_wing_texture = _filtered(open_wing_texture)
	_head = get_node(head_path) as Sprite2D
	_neutral_face = _head.texture
	_eye = ShaderMaterial.new()
	_eye.shader = EYE_SHADER
	_eye.set_shader_parameter("eye_center", eye_center)
	_eye.set_shader_parameter("eye_radius", eye_radius)
	_eye.set_shader_parameter("lid_color", lid_color)
	_head.material = _eye
	for path in wing_joints:
		var wing := get_node(path) as Sprite2D
		var spread := Sprite2D.new()
		spread.centered = wing.centered
		spread.texture = open_wing_texture
		spread.modulate = wing.modulate
		wing.get_parent().add_child(spread)
		if keep_wing_coverts:
			var coverts := ShaderMaterial.new()
			coverts.shader = WING_COVERTS
			wing.material = coverts
			spread.z_index = wing.z_index
			wing.get_parent().move_child(spread, wing.get_index())
		_wings.append(wing)
		_spread_wings.append(spread)
	wing_spread = 0.0
	if performance_library:
		if player.has_animation_library(&""):
			player.remove_animation_library(&"")
		player.add_animation_library(&"nest", performance_library)
	play_cue(initial_cue)

func _filtered(texture: Texture2D) -> Texture2D:
	if texture == null:
		return null
	var path := texture.resource_path
	if _filtered_textures.has(path):
		return _filtered_textures[path]
	var source := texture.get_image()
	if source == null or source.is_empty() or source.has_mipmaps():
		return texture
	if source.is_compressed() and source.decompress() != OK:
		return texture
	source.convert(Image.FORMAT_RGBA8)
	source.fix_alpha_edges()
	if source.generate_mipmaps() != OK:
		return texture
	var result := ImageTexture.create_from_image(source)
	result.resource_name = path.get_file()
	if not path.is_empty():
		_filtered_textures[path] = result
	return result

## Repeated calls with the same cue keep its current playback time.
func play_cue(cue: StringName, blend: float = 0.07) -> bool:
	var name_with_library := StringName("nest/" + String(cue))
	var target := name_with_library if player.has_animation(name_with_library) else cue
	if not player.has_animation(target) or cue == &"rest_pose":
		return false
	if target == _active and player.is_playing():
		return true
	var changed_library := String(target).contains("/") != String(_active).contains("/")
	if changed_library and player.has_animation(&"nest/rest_pose"):
		player.play(&"nest/rest_pose", 0.0)
		player.advance(0.0)
		blend = 0.0
	_active = target
	player.play(target, blend)
	return true
