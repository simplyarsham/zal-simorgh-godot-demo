extends SceneTree
# Run with Godot --headless --fixed-fps 60 --script res://pack1/tests/first_nest.gd
# This replay uses the same actions, physics and dialogue path as a player.
const ROUTE = "s10 r535 j r730 j r1030 s50 r1110 j w22 j r1375 s50 r1430 j r1680 s55 a r1800 s20 a r2020 j w22 j r2300 s50 r2380 j w22 j r2610 s50 r2700 j r3020 s50 r3110 j r3380 j r3750 s70 r3810 j w22 j r4160 s60 r4210 j r4540 s60 j w22 j r4760 s60 j w22 j l4640 s100 j w22 j r4840 s60 j w22 j r4990 s55 r5080 j r5400 s50 r5460 j r5770 s55 r6030 j w33 j r6590 s50 r6640 j w25 j r7200 s60 r7250 j r7620 s55 r7880 s15 e s50 r7925 s10 a e r8180 s165 j r8885 s20 r9010 j r9320 s42 j r9750 s22 r9880 j r10190 s60 r10255 j w22 j r10610 s45 r10925 j w23 j r11105 d r11315 j r11555 s65 r11650 j w26 j r11965 s55 j w23 j r12440 s55 r12510 j w28 j r12880 s55 j r13205 s65 r13355 s15 e r13515 j w40 j r14070 w25 j r14525 w26 j d r15000 s65 r15240 j w35 j r15644 s65 f r16194 s25 j w21 j r16585 s55 r16650 j w22 j r17070 s50 r17470 s20 e s10 r410 s15 e s15 l106 s15 e s15"
class Preview extends "res://pack1/journey.gd":
	func save_game(): pass
var g
var p
func _initialize(): call_deferred("run")
func step():
	while g.story.scene!="":
		var event=InputEventAction.new()
		event.pressed=true
		event.action="use"
		g.ui._input(event)
		await physics_frame
	await physics_frame
func run():
	g=Preview.new()
	g.save_path="user://first_nest_no_disk_test.cfg"
	root.add_child(g)
	g.begin(0)
	p=g.player
	for token in ROUTE.split(" "):
		var n=int(token.substr(1))
		match token[0]:
			"f":
				var boss=g.hazards.back()
				for i in 960:
					if g.flags.has("guardian"): break
					var delta=boss.position.x-p.position.x

					if p.strike>0 or boss.state!="recover": Input.action_release("gust")
					if boss.state!="rush": Input.action_release("shield")
					for side in ["east","west"]:Input.action_release(side)
					if sign(delta)!=p.facing or (boss.state=="recover" and abs(delta)>84):
						Input.action_press("east" if delta>0 else "west")
					if boss.state=="rush" and abs(delta)<88 and not Input.is_action_pressed("shield"):
						Input.action_press("shield")
					if boss.state=="recover" and boss.timer>0.14 and abs(delta)<100 and p.strike<=0 and not Input.is_action_pressed("gust"):
						Input.action_press("gust")
					await step()

				for side in ["east","west","shield","gust"]:Input.action_release(side)
				await step()
			"r","l":
				var d = 1 if token[0]=="r" else -1
				Input.action_release("west" if d>0 else "east")
				Input.action_press("east" if d>0 else "west")
				for j in 240:
					if (p.position.x-n)*d>=0 or g.retries: break
					await step()
				if (p.position.x-n)*d<0 or g.retries:
					print("STUCK ",token," ",p.position," ",g.goal())
					break
			"s","w":
				if token[0]=="s":
					for a in ["east","west","hop"]: Input.action_release(a)
				for i in n: await step()
			"j":
				Input.action_release("hop")
				await step()
				Input.action_press("hop")
				await step()
			"a":
				Input.action_press("gust")
				await step()
				Input.action_release("gust")
				for i in 20: await step()
			"e","d","u":
				var action="use" if token=="e" else "surge"
				if token=="u": Input.action_press("north")
				Input.action_press(action)
				await step()
				Input.action_release(action)
				Input.action_release("north")
				await step()
		if g.retries:
			print("DEAD ",token)
			break

	if g.ui.mode!="complete" or g.retries!=0 or not g.flags.has("guardian") or g.count_of("twig")!=3:
		push_error("Nest replay stopped at "+g.goal()+" "+str(p.position))
		quit(1)
		return
	print("PASS   First Nest completed in ",snappedf(g.elapsed,0.01)," seconds")
	g.begin(0)
	g.story.advance(g,true)
	g.flags={"lamp1":true,"lamp2":true,"lamp3":true,"lamp4":true,"cone":true,"twig1":true,"twig2":true,"read_intro":true,"read_mill":true}
	g.spawn=g.props.lamp4
	g.restore()
	g.interact("water")
	g.interact("water")
	check(not g.flags.has("water") and not g.flags.has("filled"),"open drain")
	g.interact("water")
	# A normal gust must work even when no creature remains to move the log.
	for creature in g.hazards:
		if creature.kind==2: creature.change("free")
	p.reset(Vector2(7925,376))
	for j in 49: await step()
	Input.action_press("gust")
	for j in 9: await step()
	Input.action_release("gust")
	check(g.flags.has("blocked"),"mill without frog")
	g.interact("water")
	g.hp=2
	p.breath=3
	g.record()
	g.begin(0,true)
	check(g.spawn==g.props.lamp4 and g.flags.has("water") and g.blooms[0][0].visible and g.hp==2 and p.breath==3,"resume mill")
	for j in 8: await step()
	Input.action_press("heal")
	for j in 47: await step()
	Input.action_release("heal")
	check(g.hp==3 and p.breath==0,"healing")
	p.breath=3
	Input.action_press("shield")
	Input.action_press("gust")
	for j in 5: await step()
	Input.action_release("shield")
	Input.action_release("gust")
	check(p.powerful and p.strike>0 and p.breath==0,"power gust")
	g.hp=1
	g.damage(true)
	check(g.hp==3 and p.position.x==g.props.lamp4.x and g.flags.has("water"),"death and checkpoint")
	g.flags.erase("blocked")
	g.flags.erase("water")
	p.reset(Vector2(7750,5))
	for j in 132: await step()
	check(g.flags.has("blocked") and g.flags.has("brace"),"upper mill route")
	g.flags.erase("blocked")
	g.flags.erase("brace")
	p.reset(Vector2(7850,376))
	for j in 6: await step()
	for creature in g.hazards:
		if creature.kind==2:
			creature.visible=true
			creature.modulate.a=1
			creature.change("rest")
			creature.speed=-295
			creature.shot=p.position+Vector2(50,0)
	Input.action_press("shield")
	for j in 8: await step()
	Input.action_release("shield")
	check(g.flags.has("blocked"),"reflected frog ripple")
	for i in [1,2,0]:
		g.begin(i)
		g.story.advance(g,true)
		for j in 10: await step()
		check(g.ui.mode=="game" and g.id==i,"chapter "+str(i))
	g.queue_free()
	for j in 14:
		await process_frame
		OS.delay_msec(15)
	quit(failed)

var failed = 0
func check(ok,label):
	if not ok:
		failed=1
		push_error(label)
	else: print("PASS   ",label)
