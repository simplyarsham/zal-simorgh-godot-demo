extends SceneTree
func _initialize():
	var scene = load("res://garden_demo.tscn").instantiate()
	root.add_child(scene)
	capture.call_deferred(scene)
func capture(s):
	s.gifts=[0,1,0]
	s._enter_room(3)
	s.reading=false
	s._arena()
	await RenderingServer.frame_post_draw
	for i in 3:
		if i==1:
			s.duel.intro=false
			s.duel.enemies[0].pos.x=610
			s.duel.flight=0.46
			s.duel.fist=Vector2(429,519)
			s.duel.outbound=Vector2.RIGHT
		if i==2:
			s.room=1
			s.duel.level=1
			s.duel.won=true
		s.hud.queue_redraw()
		await RenderingServer.frame_post_draw
		var img = root.get_texture().get_image()
		img.resize(800,450)
		img.save_png("res://../fight%d.png"%i)
	quit()
