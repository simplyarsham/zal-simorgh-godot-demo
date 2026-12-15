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

func strike(side):
	z.facing = side
	Input.action_press("gust")
	await frames(2)
	Input.action_release("gust")
	await frames(20)

func leap_left(to_x):
	Input.action_press("west")
	Input.action_press("hop")
	await frames(19)
	Input.action_release("hop")
	for i in 58:
		if z.position.x<to_x+16: break
		await physics_frame
	Input.action_release("west")
	for i in 36:
		if z.is_on_floor(): break
		await physics_frame
	await frames(2)

func run():
	g = Trial.new()
	g.save_path = "user://ridge_memory_only.cfg"
	root.add_child(g)
	g.begin(0)
	g.story.advance(g,true)
	g.flags = {"read_intro":true,"cone":true,"twig1":true,"read_ridge":true,"lamp1":true,"lamp2":true}
	g.spawn = g.props.lamp2
	z = g.player
	var t = g.mill.trials
	g.restore(Vector2(4375,-490))
	await frames(122)
	check(t.ages[1]<1.6 and t.ages[0]<0.9 and not g.flags.has("page"),"both notes demonstrated, page locked")
	await strike(1)
	check(t.progress==0 and t.cue>=0,"wrong note replays pattern")
	await strike(-1)
	await strike(1)
	await strike(-1)
	check(g.flags.has("echo") and g.props.page.y < -674 and t.secret_run,"three gusts release the page")
	await frames(70)
	check(g.props.page.y==-674,"page settles on high ledge")
	g.restore(Vector2(4011,-553))
	await frames(54)
	check(t.planks[0].body.position.y > -550,"broken ledge falls")
	await frames(15)
	check(not t.planks[0].body.visible,"falling ledge disables")
	await frames(90)
	check(t.planks[0].body.visible and t.planks[0].body.collision_layer==1,"ledge returns")
	g.restore(Vector2(4375,-490))
	await frames(6)
	z.position = Vector2(4067,-325)
	await frames(2)
	check(z.position.x==4375 and g.spawn==g.props.lamp2,"missed secret retries at bells, lantern unchanged")
	Input.action_press("west")
	await frames(23)
	await leap_left(4010)
	check(t.planks[0].age>=0,"jump to first cracked plank")
	await leap_left(3720)
	check(t.planks[1].age>=0,"jump to second cracked plank")
	await leap_left(3495)
	check(g.flags.has("page"),"hidden page collected via falling route")
	g.flags.merge({"twig2":true,"water":true,"filled":true,"blocked":true})
	g.restore(Vector2(10900,-62))
	await frames(6)
	var a = t.wheels[0]
	await frames(15)
	check(a!=t.wheels[0],"moving bramble path")
	z.immune = 0
	z.position = t.wheels[0]
	z.dash = 0.1
	check(not t.collides(z),"dash crosses thorn wheel")
	z.dash = 0
	check(t.collides(z),"exposed contact")
	await frames(2)
	check(absf(z.position.x-10900)<1 and g.hp==2,"fast local retry on contact")
	g.restore(Vector2(11583,-188))
	await frames(6)
	g.recover()
	check(z.position.x==11583 and g.spawn==g.props.lamp2,"mid-crossing retry")
	await frames(6)
	Input.action_press("hop")
	await frames(15)
	Input.action_release("hop")
	await frames(2)
	Input.action_press("hop")
	var poses = {}
	for i in 21:
		await physics_frame
		if z.motion.sheet==5: poses[z.motion.pose] = true
	Input.action_release("hop")
	check(poses.size()==4 and not z.air,"four unique air jump frames")
	g.restore(Vector2(4900,214))
	await frames(6)
	Input.action_press("east")
	Input.action_press("hop")
	await frames(10)
	Input.action_release("hop")
	Input.action_press("shield")
	Input.action_press("north")
	var start_height = z.position.y
	await frames(22)
	check(z.gripping and z.position.y<start_height-30 and z.grip<z.GRIP_TIME,"limited wall climb")
	Input.action_press("hop")
	await frames(2)
	check(z.velocity.x<0 and z.velocity.y<0 and z.air and not z.gripping,"wall kick preserves air jump")
	for key in ["east","hop","shield","north"]: Input.action_release(key)
	g.restore(Vector2(10900,-62))
	await frames(7)
	z.reset(Vector2(10900,-74))
	z.charged = false
	z.velocity.y = 256
	Input.action_press("north")
	Input.action_press("east")
	Input.action_press("surge")
	await frames(2)
	for key in ["north","east","surge"]: Input.action_release(key)
	await frames(3)
	check(z.dash>0 and z.velocity.y<0 and is_equal_approx(z.velocity.x,-z.velocity.y),"diagonal dash buffered before landing")
	g.flags.merge({"leaf":true,"read_ibex":true})
	g.restore(Vector2(15646,58))
	var boss = t.ibex
	await frames(6)
	await strike(-1)
	check(t.ages[2]<0.5 and boss.target.x<15600,"left bell redirects ibex from rest")
	boss.change("recover")
	z.reset(Vector2(16152,58))
	await frames(4)
	await strike(1)
	check(t.ages[3]<0.5 and boss.heard==16231,"right bell queues during recovery")
	await frames(80)
	check(boss.target.x>16200 and boss.state=="warn","queued charge toward right bell")
	check(g.clips.size()==13 and g.clips.bell_high!=g.clips.bell_low,"distinct audio assets")
	var voice = g.effects[g.next_effect]
	t.ring(g,2)
	check(voice.stream==g.clips.bell_low and voice.playing,"bell plays through effects mixer")
	g.cfg.sound = 0
	g.options()
	check(voice.volume_linear<0.001,"mute applies to ringing bells")
	g.queue_free()
	for i in 12:
		await process_frame
		OS.delay_msec(15)
	quit(failed)
