extends RefCounted

# Dialogue timing is presentation-only. Even a rapid tap advances immediately.
const SCREEN = Rect2(0,0,1280,720)
const SHOTS = ["sistan","ledge","rescue","flight","nest"]
const SHOT_BY_LINE = [0,0,0,0,1,2,3,4]
const FOCUS = [Vector2(0.52,0.42),Vector2(0.66,0.46),Vector2(0.49,0.43),Vector2(0.55,0.40),Vector2(0.48,0.4)]
const SKIP = Rect2(18,15,168,47)
const BACK = Rect2(55,635,196,63)
const CONTINUE = Rect2(741,635,220,63)
const GOLD = Color("ffce83")
const LIGHT = Color("fff3db")
const MUTED = Color("b8cace")
var wash = GradientTexture2D.new()
var images = []
var shot = -1
var last_shot = -1
var old_time = 0.0
var shot_time = 0.0
var line_time = 0.0
var speaker_time = 0.0
var speaker = ""
var current = ""
var reduced = false

func _init():
	var grad = Gradient.new()
	grad.offsets = PackedFloat32Array([0.0,0.4,0.57,0.70,0.81,1.0])
	grad.colors = PackedColorArray([Color("051a2700"),Color("051a2700"),Color("061a2b36"),Color("071d30c9"),Color("081c2cf5"),Color("061724ff")])
	wash.gradient = grad
	wash.width = 4
	wash.height = 720
	wash.fill_to = Vector2(0,1)

func reset():
	shot = -1
	last_shot = -1
	shot_time = 0
	current = ""
	speaker = ""
	images.clear()

func update(story,dt,reduce_motion):
	reduced = reduce_motion
	if story.scene.is_empty():
		if current!="": reset()
		return
	var key = story.scene+str(story.line)
	if key!=current:
		current = key
		line_time = 0
		var who = story.LINES[story.scene][story.line][0]
		if speaker!=who:
			speaker = who
			speaker_time = 0
		var next = SHOT_BY_LINE[story.line] if story.scene=="intro" and story.line<SHOT_BY_LINE.size() else -1
		if next!=shot:
			if next>=0 and images.is_empty():
				for id in SHOTS:
					images.append(load("res://pack1/painted/opening/"+id+".png"))
			last_shot = shot
			old_time = shot_time
			shot = next
			shot_time = 0
	line_time += dt
	speaker_time += dt
	shot_time += dt
	if reduced or shot_time>0.42:
		last_shot = -1
		if shot<0: images.clear()

func paint_shot(ui,idx,age,alpha):
	var image = images[idx]
	var size = image.get_size()
	var zoom = 1.0
	if not reduced:
		var t = smoothstep(0.0,9.0 if idx==0 else 6.0,age)
		zoom += 0.032*(1.0-t if idx==1 else t)
	var scaled = size*maxf(1280.0/size.x,720.0/size.y)*zoom
	var at = (SCREEN.size-scaled)*FOCUS[idx]
	ui.draw_texture_rect(image,Rect2(at,scaled),false,Color(1,1,1,alpha))

func flourish(ui,x,y,width,alpha):
	# A pair of fine tapered stems at the speaker's name.
	for direction in [-1,1]:
		var color = Color(GOLD,alpha*0.78)
		var root = Vector2(x+direction*width,y)
		var right = Vector2(direction,0)
		ui.draw_line(root,root+right*51,color,1.1,true)
		for j in 3:
			var a = root+right*(12+j*10)
			var b = Vector2(direction*8,-5 if j%2==0 else 5)
			ui.draw_colored_polygon([a,a+b*0.56+Vector2(0,2),a+b,a+b*0.5-Vector2(0,1.5)],color)
		ui.gem(root+right*52,2.6,color)

func draw(ui,story):
	var line = story.line
	var row = story.LINES[story.scene][line]
	var who = row[0]
	var index = story.SPEAKERS.find(who)
	var mix = 1.0 if reduced else smoothstep(0.0,0.40,shot_time)
	if shot>=0: paint_shot(ui,shot,shot_time,1.0)
	if last_shot>=0: paint_shot(ui,last_shot,old_time,1.0-mix)
	ui.draw_texture_rect(wash,SCREEN,false)
	ui.plate(SKIP,Color("071b2bad"),Color("00000000"))
	ui.txt("رد کردن    "+("Start" if ui.g.pad else "Esc"),SKIP.position.x,46,SKIP.size.x,17,LIGHT)
	var appear = 1.0 if reduced else 1.0-pow(1.0-clampf(speaker_time/0.32,0,1),3)
	var reveal = 1.0 if reduced else smoothstep(0.0,0.17,line_time)
	var middle = 521 if index>=0 else 640
	var name_y = 519 if story.choosing() else 535
	var offset = roundf((1-reveal)*8)
	if index>=0:
		var portrait = story.EXPRESSIONS if line in story.ALTERNATE.get(story.scene,[]) else story.PORTRAITS
		var src = Rect2(index%3*512,512 if index>=3 else 0,512,512)
		var box = Rect2(936+roundf((1-appear)*35),420+roundf((1-appear)*18),283,283)
		if index>=3: box.size.x *= -1
		ui.draw_texture_rect_region(portrait,box,src,Color(1,1,1,appear))
		var span = ui.B.get_string_size(who,HORIZONTAL_ALIGNMENT_LEFT,-1,24).x*0.5+17
		flourish(ui,middle,name_y-8,span,appear)
		ui.txt(who,middle-130,name_y,260,24,Color(GOLD,appear),true)
	else:
		flourish(ui,middle,name_y-8,12,1)
		ui.gem(Vector2(middle,name_y-8),6,GOLD)
	var size = 28
	var width = 848 if index>=0 else 1020
	while size>19 and ui.F.get_string_size(row[1],HORIZONTAL_ALIGNMENT_LEFT,-1,size).x>width:
		size -= 1
	var baseline = name_y+55+offset
	ui.txt(row[1],middle-width/2,baseline+2,width,size,Color("03111d",reveal*0.8))
	ui.txt(row[1],middle-width/2,baseline,width,size,Color(LIGHT,reveal))
	if story.choosing():
		for i in 2:
			var rect = story.REPLIES[i]
			var on = i==story.choice
			ui.plate(rect,Color("ebc182") if on else Color("102b3c"),GOLD if on else Color("548487"))
			ui.txt(["با کمک هم","من هم پرواز کردم"][i],rect.position.x,661,318,21,Color("102334") if on else LIGHT,true)
		ui.txt("انتخاب با جهت‌ها  •  تأیید با "+("Y" if ui.g.pad else "E"),205,610,600,16,MUTED)
	else:
		if line>0: ui.txt("قبلی    ←",BACK.position.x,672,BACK.size.x,17,MUTED)
		ui.txt("ادامه    "+("A" if ui.g.pad else "E"),CONTINUE.position.x,672,CONTINUE.size.x,19,LIGHT,true)
		var total = story.LINES[story.scene].size()
		for j in total:
			var at = Vector2(521+(j-(total-1)*0.5)*15,665)
			if j==line: ui.gem(at,5,GOLD)
			else: ui.draw_circle(at,2.2,GOLD if j<line else Color("647780"))
