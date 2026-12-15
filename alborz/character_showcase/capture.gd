extends SceneTree
## Capture an actual Compatibility renderer frame from the baseline or showcase.

func _initialize() -> void:
	call_deferred("_capture")

func _capture() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() < 2:
		push_error("Expected a scene path and output PNG after --")
		quit(1)
		return
	var scene := load(args[0]) as PackedScene
	if scene == null:
		quit(2)
		return
	var instance := scene.instantiate()
	root.add_child(instance)
	if args.size() > 2 and instance.has_method("set_preview"):
		instance.call("set_preview", args[2])
		if args.size() > 3 and instance.has_method("seek_preview"):
			instance.call("seek_preview", args[3].to_float())
	elif args.size() > 2 and args[2] == "baseline":
		await process_frame
		var advance := InputEventAction.new()
		advance.action = &"advance"
		advance.pressed = true
		instance.call("_unhandled_input", advance)
	for frame in range(12):
		await process_frame
	await RenderingServer.frame_post_draw
	var frame_image := root.get_texture().get_image()
	if frame_image == null:
		push_error("Viewport returned no rendered image")
		quit(3)
		return
	var result := frame_image.save_png(args[1])
	print("Capture ", frame_image.get_size(), " ", args[1], " result=", result)
	quit(result)
