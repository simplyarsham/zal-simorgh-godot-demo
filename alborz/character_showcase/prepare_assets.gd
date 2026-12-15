extends SceneTree
## Generate staged PNGs from immutable sheets. This script never writes scenes.

const SHEETS := {
	"sepidak_wing_v2.png": [
		["sepidak_wing_open_v2.png", Rect2i(0, 0, 1536, 1024), Vector2i(312, 218)],
	],
	"zal_components.png": [
		["zal_head.png", Rect2i(105, 23, 423, 486), Vector2i(192, 218)],
		["zal_speak.png", Rect2i(711, 23, 427, 486), Vector2i(192, 218)],
		["zal_concerned.png", Rect2i(98, 605, 431, 478), Vector2i(192, 218)],
		["zal_robe.png", Rect2i(746, 547, 400, 670), Vector2i(224, 275)],
	],
	"simorgh_open_wing.png": [
		["simorgh_wing_open.png", Rect2i(0, 0, 2032, 774), Vector2i(576, 224)],
	],
	"sepidak_components.png": [
		["sepidak_body.png", Rect2i(91, 87, 427, 313), Vector2i(150, 112)],
		["sepidak_head.png", Rect2i(733, 24, 354, 406), Vector2i(116, 132)],
		["sepidak_wing.png", Rect2i(1315, 96, 358, 258), Vector2i(112, 82)],
		["sepidak_wing_open.png", Rect2i(91, 502, 461, 319), Vector2i(154, 104)],
		["sepidak_foot.png", Rect2i(790, 594, 248, 157), Vector2i(74, 47)],
		["sepidak_speak.png", Rect2i(1326, 456, 347, 402), Vector2i(116, 132)],
	],
}

func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() != 1 or not args[0].is_absolute_path() or DirAccess.dir_exists_absolute(args[0]):
		push_error("Pass a new absolute staging directory after --")
		quit(1)
		return
	var stage := args[0]
	if DirAccess.make_dir_recursive_absolute(stage) != OK:
		quit(2)
		return
	for sheet_name: String in SHEETS:
		var source := ProjectSettings.globalize_path("res://../studio/source/first_nest_characters/" + sheet_name)
		var sheet := Image.load_from_file(source)
		if sheet == null or sheet.is_empty() or sheet.detect_alpha() == Image.ALPHA_NONE:
			push_error("Missing or opaque paint source " + source)
			quit(3)
			return
		for part: Array in SHEETS[sheet_name]:
			if not Rect2i(Vector2i.ZERO, sheet.get_size()).encloses(part[1]):
				push_error("Crop exceeds its source: " + part[0])
				quit(4)
				return
			var crop := sheet.get_region(part[1])
			crop.convert(Image.FORMAT_RGBA8)
			for y in crop.get_height():
				for x in crop.get_width():
					if crop.get_pixel(x, y).a < 0.065:
						crop.set_pixel(x, y, Color.TRANSPARENT)
			var used := crop.get_used_rect()
			if not used.has_area() or crop.detect_alpha() == Image.ALPHA_NONE:
				push_error("Empty or opaque crop " + part[0])
				quit(5)
				return
			crop = crop.get_region(used)
			var size: Vector2i = part[2]
			crop.resize(size.x - 6, size.y - 6, Image.INTERPOLATE_LANCZOS)
			var output := Image.create_empty(size.x, size.y, false, Image.FORMAT_RGBA8)
			output.blit_rect(crop, Rect2i(Vector2i.ZERO, crop.get_size()), Vector2i(3, 3))
			output.fix_alpha_edges()
			if output.save_png(stage.path_join(part[0])) != OK:
				quit(6)
				return
			print(part[0], " ", size, " alpha bounds ", used)
	quit()
