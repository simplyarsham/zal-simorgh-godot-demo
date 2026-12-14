extends SceneTree
var game
var frame:=0
func _initialize():
	game=load("res://garden_demo.tscn").instantiate()
	root.add_child(game)
func press(action):
	var e=InputEventAction.new()
	e.action=action
	e.pressed=true
	game._unhandled_input(e)
func check(ok,msg):
	print(msg," ",ok)
	if not ok: quit(1)
func _physics_process(_dt):
	frame+=1
	var p=game.player
	match frame:
		3:
			game._enter_room(3)
			press("advance")
			game.phase=2.55
			game.checkpoint=true
			p.position=Vector2(1540,620)
		4:
			check(game.retries==1 and p.position.distance_to(game.MARK[3])<3,"Fire checkpoint")
			game._enter_room(2)
			press("advance")
			p.position=Vector2(1210,352)
		5:
			check(game.caught,"Akvan lifted Zal")
			press("rightward")
		9:
			check(not game.caught and p.velocity.x<0,"Reverse throw without recapture")
			press("pause_game")
			check(not p.is_physics_processing(),"Pause")
			press("retry")
			check(p.is_physics_processing() and not game.paused and not game.caught,"Retry")
			game._enter_room(0)
			var key=InputEventKey.new()
			key.pressed=true
			key.physical_keycode=KEY_F
			game._unhandled_input(key)
			check(game.duel!=null and p.in_combat and p.visible,"Direct arena")
			press("advance")
			game.duel.hp=1
			game.duel._hurt(game.duel.enemies[0])
		60:
			check(game.duel.hp==game.duel.maximum and p.is_physics_processing(),"Arena retry")
			quit()
	return false
