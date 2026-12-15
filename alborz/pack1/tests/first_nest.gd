extends SceneTree
# Real input at 60 Hz. r/l run to a local x, s stops, w waits, j jumps, g climbs, d/u dash.
const ROUTE = [
	"r310 j r491 s25 r587 j r794 s26 r892 j r1095 s21 r1180",
	"r270 j w19 j r560 s25 r647 j w19 j r912 s32 r958 j r1110 s28 r1180",
	"r252 j w20 j w12 d r749 s28 r810 j w19 j r1080 s25 r1180",
	"r298 j w18 j r460 g w69 r578 s10 r734 d r897 s38 r949 j w17 j r1111 s30 r1180",
	"r259 j w17 j r448 s29 j w18 j w12 u w6 r549 s44 r575 j w18 j w12 d r1072 s36 r1180",
	"r448 d r609 j w16 d r884 s42 r925 j w18 j r1132 s32 r1180",
	"r226 j w16 j r469 s59 j r733 s36 r778 w22 d r1100 s45 r1180",
	"r232 j w22 d r514 j w20 d r844 u r1050 s42 r1180",
	"r250 j w19 j r458 s25 r486 j w19 j r706 s26 r752 j w19 j r1070 s20"
]

class Preview extends "res://pack1/journey.gd":
	func save_game(): pass
var g
var z
var start
var index
func _initialize(): call_deferred("run")
func step(n):
	for i in n:
		if g.death>0 or g.room!=index or g.story.scene!="": return
		await physics_frame
func run():
	g=Preview.new()
	g.save_path="user://ascent_no_save.cfg"
	root.add_child(g)
	g.begin()
	g.story.advance(g,true)
	z=g.player
	for room in ROUTE.size():
		index = room
		var line = ROUTE[index]
		for i in 25:
			if g.passage<=0: break
			await physics_frame
		start=g.origins[index]
		await step(10)
		var log=""
		for token in line.split(" "):
			var n=int(token.substr(1))
			match token[0]:
				"r","l":
					var d=1 if token[0]=="r" else -1
					Input.action_release("west" if d>0 else "east")
					Input.action_press("east" if d>0 else "west")
					for i in 95:
						if (z.position.x-start.x-n)*d>=0 or g.room!=index or g.death>0 or g.story.scene!="": break
						await step(1)
				"s","w":
					if token[0]=="s": clear()
					await step(n)
				"j":
					Input.action_release("hop")
					await step(1)
					Input.action_press("hop")
					await step(1)
				"g":
					Input.action_press("grab")
					Input.action_press("north")
				"d","u":
					if token=="u": Input.action_press("north")
					Input.action_press("surge")
					await step(1)
					Input.action_release("surge")
					await step(1)
					Input.action_release("north")
			log+=token+str((z.position-start).round())+("+" if z.charged else "-")+("F " if z.is_on_floor() else " ")
			if g.death>0 or g.room!=index or g.story.scene!="":break
		clear()
		if g.retries>0 or (g.room!=index+1 and g.story.scene!="home"):
			push_error("Crossing failed in room %d at %s" % [index+1,log])
			quit(1)
			return
		print("Cleared ",index+1)
	if g.story.scene=="home": g.story.advance(g,true)
	if not g.flags.has("done") or g.ui.mode!="complete" or g.collected()!=5:
		quit(1)
		return
	print("Reached the nest. Flowers collected ",g.collected())
	g.queue_free()
	for i in 12:
		await process_frame
		OS.delay_msec(15)
	quit()
func clear():
	for a in ["east","west","north","grab","hop","surge"]:Input.action_release(a)
