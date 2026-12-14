extends SceneTree
func _initialize():
	var s=load("res://garden_demo.tscn").instantiate()
	root.add_child(s)
	capture.call_deferred(s)
func capture(s):
	for i in range(-1,6):
		if i>=0:
			s._enter_room(mini(i,4))
			s.reading=false
			s.portrait.hide()
			s.world.show()
			s.player.show()
			s.fade=0
			s.learned=i==0
			if i==2: s.player.position=Vector2(780,539)
			if i==3:
				s.player.position=Vector2(1290,475)
				s.phase=2.7
			if i==4:
				s.player.position=Vector2(2660,316)
			if i==5:
				s.room=3
				s.gifts=[0,1,1]
				s._arena(true)
			s._camera(true)
		await process_frame
		await RenderingServer.frame_post_draw
		var img = root.get_texture().get_image()
		img.resize(960,540)
		img.save_png("res://../summit%d.png"%i)
	quit()
