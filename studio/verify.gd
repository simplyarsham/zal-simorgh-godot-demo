extends SceneTree

func _initialize():
    call_deferred("verify")

func verify():
    var scene = load("res://preview.tscn").instantiate()
    root.add_child(scene)
    await process_frame
    for actor in ["Zal", "Simorgh"]:
        var node = scene.get_node(actor)
        var sprites = node.find_children("Paint", "Sprite2D", true, false)
        var expected = 16 if actor == "Zal" else 9
        if sprites.size() != expected:
            push_error("Wrong part count")
            quit(1)
            return
        for sprite in sprites:
            if not sprite.texture:
                quit(1)
                return
        var player = node.get_node("AnimationPlayer")
        for clip in player.get_animation_list():
            player.play(clip)
            player.advance(0)
            var before = sprites.map(func(s): return s.global_transform)
            player.advance(0.13)
            var after = sprites.map(func(s): return s.global_transform)
            if before == after:
                push_error("Static clip")
                quit(1)
                return
            print(actor, " / ", clip, " / ", sprites.size(), " painted parts")
    quit()

