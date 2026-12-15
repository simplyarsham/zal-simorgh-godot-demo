extends SceneTree
# Godot --headless --fixed-fps 60 --script res://pack1/tests/ridge.gd
class Trial extends "res://pack1/journey.gd":
	func save_game(): pass
var g
var z
var failed = 0

func _initialize(): call_deferred("run")

func frames(count):
	for i in count: await physics_frame

func check(ok,label):
	if not ok:
		failed = 1
		push_error(label+" at "+str(z.position))
	else: print("PASS   ",label)

func run():
	g = Trial.new()
	g.save_path = "user://ascent_no_save.cfg"
	root.add_child(g)
	g.begin()
	g.story.advance(g,true)
	z = g.player
	await frames(8)
	check(z.is_on_floor() and z.air and z.charges==1,"Fresh start")
	g.room = 2
	g.flags.garden = true
	g.restore()
	Input.action_press("east")
	await frames(48)
	Input.action_release("east")
	await frames(12)
	check(g.death>0 and g.retries==1 and not g.decor.bursts.is_empty(),"Spike fall and scatter")
	await frames(36)
	check(z.is_on_floor() and z.position.distance_to(g.starts[2]-Vector2(0,16))<2 and z.self_modulate.a==1,"Quick retry")
	g.room = 3
	g.restore()
	g.record()
	z.reset(g.origins[3]+Vector2(463,560))
	Input.action_press("east")
	Input.action_press("grab")
	Input.action_press("north")
	await frames(20)
	check(z.gripping and z.motion.sheet==4 and z.motion.pose<8 and z.grip<z.GRIP,"Wall hold and climb pose")
	await frames(65)
	check(z.grip==0 and not z.gripping and z.sliding,"Grip runs out")
	Input.action_press("hop")
	await frames(3)
	check(z.velocity.x<0 and z.velocity.y<0,"Wall jump away")
	for key in ["east","grab","north","hop"]: Input.action_release(key)
	g.begin(0,true)
	await frames(5)
	check(g.room==3 and z.grip==z.GRIP and z.is_on_floor() and g.story.scene=="","Checkpoint restores grip without repeating intro")
	g.room = 4
	g.restore()
	var b = g.blocks[1]
	z.reset(b.at+Vector2(50,0))
	await frames(34)
	check(b.body.position.y>b.at.y+10,"Cracked rock falls")
	g.restore()
	await frames(5)
	check(b.body.position==b.at and b.body.collision_layer==1,"Rock resets on retry")
	g.room = 7
	g.restore()
	z.reset(g.feathers[1].at+Vector2(-67,24))
	z.charges = 0
	await frames(2)
	check(z.charges==1,"Wide wind pickup without golden plumes")
	for i in g.plumes: g.flags["plume"+str(i)] = true
	g.restore()
	await frames(5)
	Input.action_press("north")
	for i in 2:
		Input.action_press("surge")
		await frames(2)
		Input.action_release("surge")
		await frames(10)
		check(z.charges==1-i,"Air dash "+str(i+1))
	Input.action_release("north")
	g.flags.folio = true
	g.flags.wind = true
	g.flags.dream = true
	g.flags.gift = true
	g.flags.done = true
	g.ui.open("book")
	var entry_count = g.ui.book.available(g).size()
	for i in entry_count:
		g.ui.book.turn(g,1)
		g.ui.book.revealed = true
		await frames(2)
	check(entry_count==7 and g.ui.book.index==0,"All seven pages turn and wrap")
	var fit = true
	for scene in g.story.LINES:
		for row in g.story.LINES[scene]:
			if g.ui.F.get_string_size(row[1],HORIZONTAL_ALIGNMENT_LEFT,-1,19).x>848:
				push_error(row[1])
				fit = false
	check(fit,"Farsi dialogue fits the minimum reading width")
	g.queue_free()
	for i in 12:
		await process_frame
		OS.delay_msec(15)
	quit(failed)
