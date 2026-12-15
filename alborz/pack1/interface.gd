extends Control
const BLOSSOM = preload("painted/mill.png")
const F = preload("res://art/Vazirmatn-Medium.ttf")
const B = preload("res://art/Vazirmatn-ExtraBold.ttf")
const IVORY = Color("fff0cb")
const GOLD = Color("ffc772")
const INK = Color("102238")
const JADE = Color("8edfd0")
const DIM = Color("bfced5")
var g
var book = preload("kohan.gd").new()
var return_to = "game"
var mode = ""
var parent = "main"
var cursor = 0
var rows = []
var actions = []
var fade = 0.0
var ribbon = GradientTexture2D.new()
var shade = GradientTexture2D.new()
var selection = 0
var song_index = 0
const TITLES = ["دروازهٔ البرز  ·  منو","آشیانه و کوهستان  ·  دفتر نخست","آب و نگاره  ·  دفتر دوم","باد و بازگشت  ·  دفتر سوم","طلوع  ·  میان‌پرده","تپش سنگ  ·  رویارویی"]

func _ready():
	size = Vector2(1280,720)
	var grad = Gradient.new()
	grad.colors=PackedColorArray([Color("05172700"),Color("08182da0"),Color("061528fb")])
	grad.offsets=PackedFloat32Array([0,0.55,1])
	shade.gradient=grad
	var wash = Gradient.new()
	wash.colors = PackedColorArray([Color(INK,0),INK,INK,Color(INK,0)])
	wash.offsets = PackedFloat32Array([0,0.16,0.84,1])
	ribbon.gradient = wash
	ribbon.fill_to = Vector2.RIGHT
	shade.fill_from=Vector2(0.31,0)
	shade.fill_to=Vector2(1,0)


func title(i):
	return g.NAMES[i]

func open(next):
	if next=="book":
		return_to = mode
		book.index = g.page_index
		book.revealed = false
	mode = next
	cursor = 0
	fade = 0
	rows.clear()
	actions.clear()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if mode in ["main"]:
		g.story.scene = ""
		g.world.hide()
		g.id = 0
		parent = "main"
		g.music.play_track("menu")
	if mode=="game": g.music.play_track("cutscene" if g.story.scene=="intro" else "pack1")
	if mode=="complete": g.music.play_track("pack1")
	match mode:
		"main":
			if g.last>=0 and not g.saves[g.last].flags.has("done"): actions.append("resume")
			actions.append_array(["start","songs","settings","guide","quit"])
		"pause":
			parent = "pause"
			actions = ["play","retry","book","guide","settings","main"]
		"songs":
			song_index = 0
			for i in TITLES.size(): actions.append("song"+str(i))
			actions.append("back")
		"settings": actions = ["music","sound","full","reduced","hints","back"]
		"guide","book": actions = ["back"]
		"complete":
			parent = "main"
			actions = ["book","repeat","main"]
		"confirm": actions = ["cancel","repeat"]
	for j in actions.size():
		if mode=="main": rows.append(Rect2(789,251+j*51,371,44))
		elif mode in ["guide","book"]: rows.append(Rect2(443,558,394,48))
		else:
			var y = {"songs":182,"pause":225,"settings":182,"confirm":374,"complete":350}.get(mode,205)
			rows.append(Rect2(390,y+j*57,500,47))
	queue_redraw()

func label(k):
	if k=="songs": return "موسیقی بازی"
	if k.begins_with("song"):
		var i = int(k.right(1))
		return ("♫   " if i==song_index else "")+TITLES[i]
	var yes = "روشن"
	var no = "خاموش"
	match k:
		"start": return "سفر تازه"
		"resume": return "ادامهٔ سفر"
		"play": return "ادامه"
		"settings": return "تنظیمات"
		"guide": return "راهنمای بازی"
		"quit": return "خروج"
		"main": return "منوی اصلی"
		"back","cancel": return "بازگشت"
		"book": return "دفتر سفر"
		"retry": return "تلاش دوباره"
		"repeat": return "شروع دوباره"
		"music": return "موسیقی"
		"sound": return "جلوه‌های صوتی"
		"full": return "تمام صفحه"+"    ·    "+(yes if g.cfg.full else no)
		"reduced": return "کاهش حرکت"+"    ·    "+(yes if g.cfg.reduced else no)
		"hints": return "راهنما"+"    ·    "+(yes if g.cfg.hints else no)
	return ""

func choose(i):
	selection = i
	if g.saves.has(i) and not g.saves[i].flags.has("done"):
		open("confirm")
	else: g.begin(i)

func activate(delta=1):
	var k = actions[cursor]
	if mode=="songs" and k!="back":
		song_index = cursor
		g.music.play_track(g.music.TRACKS[cursor])
		return
	g._chime(523)
	match k:
		"quit": get_tree().quit()
		"start": choose(0)
		"resume": g.begin(g.last,true)
		"play": open("game")
		"retry":
			g.recover()
			open("game")
		"back": open(parent)
		"repeat": g.begin(selection if mode=="confirm" else g.id)
		"cancel": open("main")
		"music","sound","full","reduced","hints":
			if k in ["music","sound"]:
				g.cfg[k] = posmod(g.cfg[k]+delta,11)
			else: g.cfg[k]=not g.cfg[k]
			g.options()
			g.save_game()
		_: open(k)

func _input(e):
	if e is InputEventKey and e.echo: return
	if e is InputEventJoypadButton: g.pad = true
	if e is InputEventKey: g.pad = false
	if e is InputEventKey and e.pressed and e.keycode==KEY_F11:
		g.cfg.full = not g.cfg.full
		g.options()
		g.save_game()
		return
	if mode=="book":
		if e.is_action_pressed("journal") or e.is_action_pressed("menu") or e.is_action_pressed("ui_cancel"):
			open(return_to)
		elif e.is_action_pressed("hop") or e.is_action_pressed("use"): book.revealed = true
		elif e.is_action_pressed("west"): book.turn(g,1)
		elif e.is_action_pressed("east"): book.turn(g,-1)
		elif e is InputEventMouseButton and e.pressed and e.button_index==MOUSE_BUTTON_LEFT:
			var x = get_local_mouse_position().x
			if get_local_mouse_position().y<545: book.revealed = true
			elif x<520: book.turn(g,-1)
			elif x>750: book.turn(g,1)
			else: open(return_to)
		return
	if mode=="game":
		if g.story.scene!="":
			if e.is_action_pressed("menu"):
				g.story.advance(g,true)
			elif e.is_action_pressed("west"):
				g.story.previous()
			elif e.is_action_pressed("use") or e.is_action_pressed("hop"):
				g.story.advance(g)
			elif e is InputEventMouseButton and e.pressed and e.button_index==MOUSE_BUTTON_LEFT:
				var at = get_local_mouse_position()
				if g.story.presentation.SKIP.has_point(at):
					g.story.advance(g,true)
				elif g.story.line>0 and g.story.presentation.BACK.has_point(at):
					g.story.previous()
				else: g.story.advance(g)
			g.decor.queue_redraw()
			return
		if e is InputEventMouseButton and e.pressed and e.button_index==MOUSE_BUTTON_LEFT and Rect2(16,16,58,50).has_point(get_local_mouse_position()):
			g.record()
			open("pause")
			return
		if e.is_action_pressed("menu") or e.is_action_pressed("journal"):
			g.record()
			open("book" if e.is_action_pressed("journal") else "pause")
		return
	if actions.is_empty(): return
	if e.is_action_pressed("menu") or e.is_action_pressed("ui_cancel") or e.is_action_pressed("journal"):
		if mode=="pause": open("game")
		elif mode in ["complete","confirm"]: open("main")
		elif mode!="main": open(parent)
		return
	if e is InputEventMouseMotion or e is InputEventMouseButton:
		for i in rows.size():
			if rows[i].has_point(get_local_mouse_position()):
				cursor = i
				if e is InputEventMouseButton and e.pressed and e.button_index==MOUSE_BUTTON_LEFT:
					activate(-1 if get_local_mouse_position().x<rows[i].get_center().x else 1)
				break
		return
	if e is InputEventJoypadMotion: return
	if e.is_action_pressed("ui_accept") or e.is_action_pressed("use") or e.is_action_pressed("hop"):
		activate()
		return
	var dx = int(e.is_action_pressed("east"))-int(e.is_action_pressed("west"))
	var dy = int(e.is_action_pressed("south"))-int(e.is_action_pressed("north"))
	if dx and mode=="settings" and actions[cursor]!="back":
		activate(dx)
	elif dx or dy:
		cursor = posmod(cursor+dx+dy,actions.size())
		if mode!="songs": g._chime(392)

func _process(dt):
	if mode=="game": g.story.presentation.update(g.story,dt,g.cfg.reduced)
	elif mode in ["main"] and g.story.presentation.current!="": g.story.presentation.reset()
	fade = minf(1,fade+dt*4)
	queue_redraw()

func txt(s,x,y,w,sz,c=IVORY,bold=false):
	for i in 10: s = s.replace(str(i),"۰۱۲۳۴۵۶۷۸۹"[i])
	draw_string(B if bold else F,Vector2(x,y),s,HORIZONTAL_ALIGNMENT_CENTER,w,sz,c)

var plates = {}

func plate(rect,fill,edge):
	if not plates.has(fill): plates[fill] = {}
	if not plates[fill].has(edge):
		var box = StyleBoxFlat.new()
		box.bg_color = fill
		box.border_color = edge
		box.set_border_width_all(1)
		box.set_corner_radius_all(8)
		plates[fill][edge] = box
	draw_style_box(plates[fill][edge],rect)

func gem(p,r,c):
	draw_colored_polygon([p-Vector2(0,r),p+Vector2(r,0),p+Vector2(0,r),p-Vector2(r,0)],c)

func ornament(x,y,w):
	for side in [-1,1]:
		draw_line(Vector2(x+side*22,y),Vector2(x+side*w,y),Color("e5bd7f92"),1,true)
		gem(Vector2(x+side*w,y),3,GOLD)
	for i in 8: gem(Vector2(x,y)+Vector2.from_angle(PI*i/4)*9,4,GOLD)
	gem(Vector2(x,y),4,JADE)

func _draw():
	if mode=="": return
	if mode=="book":
		book.paint(self)
		return
	if mode=="game":
		if g.story.scene!="": g.story.bubble(self)
		else: hud()
		return
	if mode=="main":
		draw_texture_rect(preload("painted/title.png"),Rect2(0,0,1280,720),false)
		draw_texture_rect(shade,Rect2(0,0,1280,720),false)
		draw_texture_rect(shade,Rect2(0,0,1280,720),false)
		draw_texture_rect_region(BLOSSOM,Rect2(1135,30,123,118),Rect2(424,859,382,365))
		ornament(975,110,147)
		txt("زال و سیمرغ",746,190,458,52,IVORY,true)
		txt("فرزند البرز",748,229,454,21,GOLD)
		txt("◈    "+"هنوز اینجام   •   از البرز تا سیستان"+"    ◈",750,632,450,15,DIM)

	else:
		draw_rect(Rect2(0,0,1280,720),Color("05152aa5"))
		plate(Rect2(295,66,690,582),Color("0c2137fa"),GOLD)
		draw_texture_rect_region(BLOSSOM,Rect2(275,47,112,107),Rect2(424,859,382,365))
		draw_texture_rect_region(BLOSSOM,Rect2(891,562,110,104),Rect2(424,859,382,365))
		var heading = label(mode)
		if mode=="pause": heading = title(g.id)
		if mode=="complete": heading = "هنوز اینجام"
		if mode=="confirm": heading = "مرحله از اول شروع شود؟"
		txt(heading,300,132,680,35,IVORY,true)
		ornament(640,157,191)
		if mode=="guide": guide()

		if mode=="confirm":
			txt(title(selection),300,246,680,28,GOLD)
			txt("ذخیرهٔ این مرحله جایگزین می‌شود.",300,310,680,21)
		if mode=="complete":
			txt("پایان سفر   •   سیستان",300,211,680,28,GOLD)
			txt("زمان  "+duration()+"      •      "+"تلاش مجدد  "+str(g.retries),300,261,680,21)
			txt("پرهای سیمرغ   "+str(g.collected())+" از "+str(g.plumes.size()),300,300,680,20,JADE)
	for j in rows.size():
		var r = rows[j]
		var active = cursor==j
		var k = actions[j]
		var color = INK if active else IVORY
		if mode=="main":
			if active:
				plate(r,Color("f1d29a"),GOLD)
				draw_texture_rect_region(g.decor.PROPS,Rect2(r.position.x-45,r.position.y-12,42,65),Rect2(765,24,344,548))
		else: plate(r,GOLD if active else Color("142e47dc"),IVORY if active else Color("43606f"))
		if active:
			for side in [-1,1]: gem(r.get_center()+Vector2(side*(r.size.x/2-22),0),5,INK)
		if k in ["music","sound"]:
			txt(label(k),r.position.x+20,r.position.y+31,175,19,color)
			for i in 10: draw_rect(Rect2(r.position+Vector2(215+i*21,17),Vector2(16,13)),color if i<g.cfg[k] else Color("66889780"))
			txt("−",423,r.position.y+31,18,19,color)
			txt("+",834,r.position.y+31,18,19,color)
		else: txt(label(k),r.position.x,r.position.y+31,r.size.x,21,color,true)
	if fade<1 and not g.cfg.reduced: draw_rect(Rect2(0,0,1280,720),Color(0.03,0.08,0.14,(1-fade)*0.45))

func duration():
	return "%02d:%02d" % [int(g.elapsed/60),int(g.elapsed)%60]

func guide():
	var names = ["حرکت و جهت دش","پرش و پرش دوم","دش در هشت جهت","گرفتن دیوار و بالا رفتن","پریدن از دیوار","راهنمای مسیر","تلاش دوباره","دفتر سفر و مکث"]
	var keys = ["W A S D   /   ← →","Space   /   C","Shift   /   X","L   /   Z   +   ↑","Space","Q","R","Tab   /   Esc"]
	if g.pad: keys = ["D-pad","A","X","LB + ↑","A","Misc","Back","B   /   Start"]
	for i in names.size():
		txt(names[i],535,192+i*46,425,20)
		txt(keys[i],325,192+i*46,220,20,GOLD,true)

func hud():
	plate(Rect2(18,16,157,49),Color("091e32db"),Color("ba925a"))
	for x in [41,49]: draw_line(Vector2(x,32),Vector2(x,49),IVORY,3,true)
	g.decor.icon(self,3,Vector2(88,56),37)
	txt(str(g.collected())+" / "+str(g.plumes.size()),102,47,63,18,IVORY,true)
	for i in g.player.capacity:
		g.decor.icon(self,4,Vector2(210+i*55,59),40,Color.WHITE if i<g.player.charges else Color("506e8499"))
	if g.death>0:
		draw_rect(Rect2(0,0,1280,720),Color("071731",0.57*smoothstep(0.0,0.35,0.48-g.death)))
	if g.failed_save: txt("ذخیره انجام نشد",360,106,560,20,GOLD)
	if g.passage>0: return
	var extra = g.notice_time>0
	if not extra and (g.help_time<=0 or (not g.cfg.hints and not Input.is_action_pressed("hint"))): return
	var hint = g.Routes.HINTS[g.room].replace("{jump}","A" if g.pad else "Space").replace("{dash}","X" if g.pad else "Shift").replace("{grab}","LB" if g.pad else "L")
	if extra: hint = g.notice
	var heading = "سپیدک   ·   "+g.Routes.TITLES[g.room]
	var opacity = smoothstep(0,0.4,g.notice_time if extra else g.help_time)
	var hint_size = 20
	while hint_size>16 and F.get_string_size(hint,HORIZONTAL_ALIGNMENT_LEFT,-1,hint_size).x>778: hint_size -= 1
	var w = clampf(F.get_string_size(hint,HORIZONTAL_ALIGNMENT_LEFT,-1,hint_size).x+74,400,850)
	draw_texture_rect(ribbon,Rect2(560-w/2,9,w+160,86),false,Color(1,1,1,0.88*opacity))
	var gap = B.get_string_size(heading,HORIZONTAL_ALIGNMENT_LEFT,-1,20).x/2+21
	for side in [-1,1]:
		var edge = Vector2(640+side*gap,36)
		draw_line(edge,edge+Vector2(side*49,0),Color(GOLD,0.6*opacity),1.2,true)
		draw_set_transform(edge,PI/4)
		draw_rect(Rect2(-3,-3,6,6),Color(GOLD,opacity))
		draw_set_transform(Vector2.ZERO)
	txt(heading,640-w/2,43,w,20,Color(GOLD,opacity),true)
	txt(hint,640-w/2,77,w,hint_size,Color(IVORY,opacity))
