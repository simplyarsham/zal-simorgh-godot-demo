extends SceneTree
# Real input at 60 Hz. r/l run to a local x, s stops, w waits, j jumps, g climbs, d/u dash.
const ROUTE = [
	"r530 r769 s53 l734 j l414 s12 j w17 j l255 s41 r640 r786 j r1034 s36 r1180",
	"r249 j r387 s31 r446 j w18 j r487 g w54 r568 s14 r601 j w19 d r933 s35 r1080 s45 r1180",
	"r337 j r518 s30 r621 j r836 s30 r920 j r1116 s35 r1180",
	"r298 j w18 j r460 g w69 r578 s10 r734 d r897 s38 r949 j w17 j r1111 s30 r1180",
	"r259 j w17 j r448 s29 j w18 j w12 u w6 r549 s44 r575 j w18 j w12 d r1072 s36 r1180",
	"r448 d r609 j w16 d r884 s42 r925 j w18 j r1132 s32 r1180",
	"r226 j w16 j r469 s59 j r733 s36 r778 w22 d r1100 s45 r1180",
	"r232 j w22 d r514 j w20 d r844 u r1050 s42 r1180",
	"r250 j w19 j r458 s25 r486 j w19 j r706 s26 r752 j w19 j r1070 s20"
]

# A second route skips the manuscript and high feather and rests between gusts.
const DIRECT = {
	0:"r530 r769 s53 r798 j r1034 s36 r1180",
	4:"r259 j w17 j r464 s18 r493 j w18 j r767 s18 r787 j w17 j r1072 s24 r1180",
	7:"r231 j w20 d r490 j r621 s44 r678 j w17 j w14 d r1050 s40 r1180"
}
class Preview extends "res://pack1/journey.gd":
	func save_game(): pass
var g
var z
var start
var index
func _initialize(): call_deferred("run")
func step(n):
	for i in n:
		if g.death>0 or g.room!=index: return
		await physics_frame
		if g.story.scene in ["wind","garden","stone"]:
			g.story.advance(g,true)
			await physics_frame
func run():
	var direct = "--direct" in OS.get_cmdline_user_args()
	g=Preview.new()
	g.save_path="user://ascent_no_save.cfg"
	root.add_child(g)
	g.begin()
	g.story.advance(g,true)
	z=g.player
	for room in ROUTE.size():
		index = room
		var line = DIRECT.get(index,ROUTE[index]) if direct else ROUTE[index]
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
			log+=token+str((z.position-start).round())+("+" if z.charges>0 else "-")+("F " if z.is_on_floor() else " ")
			if g.death>0 or g.room!=index or g.story.scene!="":break
		clear()
		if g.retries>0 or (g.room!=index+1 and g.story.scene!="sam"):
			push_error("Crossing failed in room %d at %s" % [index+1,log])
			quit(1)
			return
		print("Cleared ",index+1)
	for chapter in ["sam","farewell","sistan"]:
		if g.story.scene!=chapter:
			push_error("Missing chapter "+chapter)
			quit(1)
			return
		for i in g.story.LINES[chapter].size(): g.story.advance(g)
	if g.story.scene=="door":
		g.story.advance(g)
		g.story.advance(g)
		for i in 90: await physics_frame
	if g.story.scene=="answer": g.story.advance(g,true)
	if not g.flags.has("done") or g.ui.mode!="complete" or not g.flags.has("gift"):
		quit(1)
		return
	if direct and (z.capacity!=1 or g.flags.has("folio")):
		quit(1)
		return
	if not direct and (g.collected()!=3 or not g.flags.has("folio") or g.ui.book.available(g).size()!=7):
		push_error(str(g.flags))
		quit(1)
		return
	print("Sistan ending reached with single dash." if direct else "Sistan ending reached with all plumes, folio and seven pages.")
	g.queue_free()
	for i in 12:
		await process_frame
		OS.delay_msec(15)
	quit()
func clear():
	for a in ["east","west","north","grab","hop","surge"]:Input.action_release(a)
