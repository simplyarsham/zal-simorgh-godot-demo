extends SceneTree
var game
var held := []
var jump_timer := 0
var frame := 0
var fight_frames := 0
func _initialize():
	game = load("res://garden_demo.tscn").instantiate()
	root.add_child(game)
func press(action):
	var e := InputEventAction.new()
	e.action=action
	e.pressed=true
	game._unhandled_input(e)
func _physics_process(_dt):
	frame+=1
	if frame<4: return false
	var p=game.player
	var x=p.position.x
	if game.duel:
		fight_frames+=1
		if fight_frames>4800:
			quit(7)
			return false
		frame-=1
		for k in held: Input.action_release(k)
		held=[]
		var duel=game.duel
		if duel.intro: press("advance")
		if duel.won:
			print("won ",game.room," hp ",duel.hp)
			for k in ["strike","spell","leftward","rightward","leap","north"]: Input.action_release(k)
			if game.room==3: press("advance")
			else:
				var pick=InputEventKey.new()
				pick.physical_keycode=KEY_2 if "--alternate" in OS.get_cmdline_user_args() else KEY_1
				pick.pressed=true
				game._unhandled_input(pick)
			return false
		var target=null
		for enemy in duel.enemies:
			if enemy.hp>0 and (target==null or absf(enemy.pos.x-x)<absf(target.pos.x-x)): target=enemy
		if target:
			for k in ["leftward","rightward"]: Input.action_release(k)
			if absf(target.pos.x-x)>100 or signf(target.pos.x-x)!=p.face:
				Input.action_press("leftward" if target.pos.x<x else "rightward")
			if target.kind=="eye" and fight_frames%48==0: Input.action_press("leap")
			if fight_frames%48==25: Input.action_release("leap")
			if fight_frames%30==0: Input.action_press("strike")
			if fight_frames%30==(5 if game.room==0 else 23): Input.action_release("strike")
			if fight_frames%18==0: Input.action_press("spell")
			if fight_frames%18==3: Input.action_release("spell")
		return false
	var keys=["rightward"]
	if game.reading:
		if game.room==0:
			var tab=InputEventKey.new()
			tab.physical_keycode=KEY_TAB
			tab.pressed=true
			game._unhandled_input(tab)
			if not game.book: quit(8)
			press('advance')
		press("advance")
		print("chapter ",game.room," double ",p.air_jump," dash ",p.ready_dash)
	if game.caught and p.position.y<319:
		press("leftward")
		if p.velocity.x<=0: quit(4)
	if frame%180==0: print(frame," ",game.room," ",p.position," ",p.velocity," ",game.retries)
	if game.done and not game.epilogue and frame<3500: return false
	if game.epilogue or game.retries>0 or frame>2660:
		print("finished ",game.done)
		quit(0 if game.epilogue else 1)
		return false
	var jumps=[
		[395,743,1046,1520,1826,2166],
		[240,375,644,777,1077,1215,1617,2084,2221],
		[368,884,1825,2105],
		[390,1128,1260,1647,1790,2290,2420],
		[302,438,670,802,1155,1285,1642,2156,2288]
	]
	for start in jumps[game.room]:
		if x>=start and x<start+115: keys.append("leap")
	if game.room==2:
		if p.touching_wall and jump_timer<=0 and not "leap" in held:
			jump_timer=43
		if jump_timer>0:
			if jump_timer>23 or jump_timer<21: keys.append("leap")
			jump_timer-=1
	if game.room==3 and ((x>519 and x<583) or (x>736 and x<791) or (x>1920 and x<1980)):
		keys.append("burst")
	if game.room==4:
		if x>1790 and x<1860: keys.append("burst")
		if x>2650: press("call_bird")
	for k in held:
		if not k in keys: Input.action_release(k)
	for k in keys:
		if not k in held: Input.action_press(k)
	held=keys
	return false



