extends Control
const Nest = preload("nest_mechanisms.gd")
const F = preload("res://art/Vazirmatn-Medium.ttf")
const B = preload("res://art/Vazirmatn-ExtraBold.ttf")
const IVORY = Color("fff0cb")
const GOLD = Color("ffc772")
const INK = Color("102238")
const JADE = Color("8edfd0")
const DIM = Color("bfced5")
var g
var mode = ""
var parent = "main"
var cursor = 0
var rows = []
var actions = []
var fade = 0.0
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
	shade.fill_from=Vector2(0.31,0)
	shade.fill_to=Vector2(1,0)


func title(i):
	return g.NAMES[i]

func open(next):
	mode = next
	cursor = 0
	fade = 0
	rows.clear()
	actions.clear()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if mode in ["main","select"]:
		g.story.scene = ""
		g.world.hide()
		g.id = 0
		parent = "main"
		g.music.play_track("menu")
	if mode=="game": g.music.play_track("cutscene" if g.story.scene=="intro" else "fight" if g.danger_left>0 else "pack1")
	if mode=="complete": g.music.play_track("pack1")
	match mode:
		"main":
			if g.last>=0 and not g.saves[g.last].flags.has("done"): actions.append("resume")
			actions.append_array(["start","select","songs","settings","guide","quit"])
		"pause":
			parent = "pause"
			actions = ["play","retry","book","guide","settings","main"]
		"songs":
			song_index = 0
			for i in TITLES.size(): actions.append("song"+str(i))
			actions.append("back")
		"select": actions = ["0","1","2","main"]
		"settings": actions = ["music","sound","full","reduced","hints","back"]
		"guide","book": actions = ["back"]
		"complete":
			parent = "main"
			actions = ["next","repeat","select","main"] if g.id<2 else ["repeat","select","main"]
		"confirm": actions = ["cancel","repeat"]
	for j in actions.size():
		if mode=="main": rows.append(Rect2(789,251+j*51,371,44))
		elif mode=="select" and j<3: rows.append(Rect2(80+381*j,186,358,322))
		elif mode=="select": rows.append(Rect2(455,568,370,50))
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
		"select": return "انتخاب مرحله"
		"settings": return "تنظیمات"
		"guide": return "راهنمای بازی"
		"quit": return "خروج"
		"main": return "منوی اصلی"
		"back","cancel": return "بازگشت"
		"book": return "دفتر سفر"
		"next": return "مرحلهٔ بعد"
		"retry": return "آخرین فانوس"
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
		"0","1","2":
			var idx = int(k)
			if g.saves.has(idx) and not g.saves[idx].flags.has("done"): g.begin(idx,true)
			else: g.begin(idx)
		"resume": g.begin(g.last,true)
		"play": open("game")
		"retry":
			g.recover()
			open("game")
		"back": open(parent)
		"repeat": g.begin(selection if mode=="confirm" else g.id)
		"next": choose(g.id+1)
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
	if mode=="game":
		if g.story.scene!="":
			if e.is_action_pressed("menu"):
				g.story.advance(g,true)
			elif not g.story.choosing() and e.is_action_pressed("west"):
				g.story.previous()
			elif g.story.choosing() and (e.is_action_pressed("east") or e.is_action_pressed("west")):
				g.story.choice = 1-g.story.choice
			elif e.is_action_pressed("use") or e.is_action_pressed("hop"):
				g.story.advance(g)
			elif e is InputEventMouseButton and e.pressed and e.button_index==MOUSE_BUTTON_LEFT:
				var at = get_local_mouse_position()
				if g.story.presentation.SKIP.has_point(at):
					g.story.advance(g,true)
				elif g.story.choosing():
					for i in 2:
						if g.story.REPLIES[i].has_point(at):
							g.story.choice = i
							g.story.advance(g)
							break
				elif g.story.line>0 and g.story.presentation.BACK.has_point(at):
					g.story.previous()
				else: g.story.advance(g)
			g.decor.queue_redraw()
			return
		if e is InputEventMouseButton and e.pressed and e.button_index==MOUSE_BUTTON_LEFT and Rect2(200,20,60,55).has_point(get_local_mouse_position()):
			g.record()
			open("pause")
			return
		if e.is_action_pressed("menu") or e.is_action_pressed("journal"):
			g.record()
			open("pause")
			if e.is_action_pressed("journal"): open("book")
		return
	if actions.is_empty(): return
	if e.is_action_pressed("menu") or e.is_action_pressed("ui_cancel") or e.is_action_pressed("journal"):
		if mode=="pause": open("game")
		elif mode in ["select","complete","confirm"]: open("main")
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
	elif mode in ["main","select"] and g.story.presentation.current!="": g.story.presentation.reset()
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
	if mode=="game":
		if g.story.scene!="": g.story.bubble(self)
		else: hud()
		return
	if mode=="main":
		draw_texture_rect(preload("painted/title.png"),Rect2(0,0,1280,720),false)
		draw_texture_rect(shade,Rect2(0,0,1280,720),false)
		draw_texture_rect(shade,Rect2(0,0,1280,720),false)
		Nest.art(self,7,Rect2(1135,30,123,118))
		ornament(975,110,147)
		txt("زال و سیمرغ",746,190,458,52,IVORY,true)
		txt("فرزند البرز",748,229,454,21,GOLD)
		txt("◈    "+"دفتر نخست   •   البرز"+"    ◈",750,632,450,15,DIM)
	elif mode=="select":
		draw_rect(Rect2(0,0,1280,720),Color("07182deb"))
		txt(label("select"),0,107,1280,44,IVORY,true)
		ornament(640,148,165)
	else:
		draw_rect(Rect2(0,0,1280,720),Color("05152aa5"))
		plate(Rect2(295,66,690,582),Color("0c2137fa"),GOLD)
		Nest.art(self,7,Rect2(275,47,112,107))
		Nest.art(self,7,Rect2(891,562,110,104))
		var heading = label(mode)
		if mode=="pause": heading = title(g.id)
		if mode=="complete": heading = "مرحله تمام شد"
		if mode=="confirm": heading = "مرحله از اول شروع شود؟"
		txt(heading,300,132,680,35,IVORY,true)
		ornament(640,157,191)
		if mode=="guide": guide()
		if mode=="book": journal()
		if mode=="confirm":
			txt(title(selection),300,246,680,28,GOLD)
			txt("ذخیرهٔ این مرحله جایگزین می‌شود.",300,310,680,21)
		if mode=="complete":
			txt(title(g.id),300,211,680,28,GOLD)
			txt("زمان  "+duration()+"      •      "+"تلاش مجدد  "+str(g.retries),300,261,680,21)
			txt("برگ دفتر   "+("پیدا شد" if g.flags.has("page") else "پیدا نشد")+"     •     انارها   "+str(g.count_of("berry"))+" از "+str(g.props.keys().filter(func(k): return k.begins_with("berry")).size()),300,300,680,20,JADE)
	for j in rows.size():
		var r = rows[j]
		var active = cursor==j
		var k = actions[j]
		if mode=="select" and j<3:
			plate(r,INK,GOLD if active else Color("567078"))
			draw_texture_rect(g.sky.scenes[j],Rect2(r.position+Vector2(6,6),Vector2(346,195)),false)
			txt("0"+str(j+1)+"    /    "+title(j),r.position.x,436,358,23,GOLD if active else IVORY,true)
			var status = "شروع"
			if g.saves.has(j): status = "تکرار" if g.saves[j].flags.has("done") else label("resume")
			txt(status,r.position.x,481,358,18,JADE)
			if active: draw_rect(r.grow(4),GOLD,false,2)
			continue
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
	var names = ["حرکت و جهت باد","پرش، پرش دوم و پرش از دیوار","نگه داشتن پرش برای فرود آرام","دش در هشت جهت","بادِ شال، رو به بالا یا پایین","دفاع و گرفتن دیوار  /  جاخالی","سه نفس برای درمان یا تندباد","تعامل، بازگشت و راهنما","دفتر سفر و مکث"]
	var keys = ["W A S D   /   ← →","Space","Space","Shift   /   X","J    ↑    ↓","L   /   K","H   /   L + J","E   /   R   /   Q","Tab   /   Esc"]
	if g.pad: keys = ["D-pad","A","A","X","RT","LB   /   RB","RS   /   LB + RT","Y   /   Back   /   Misc","B   /   Start"]
	for i in names.size():
		txt(names[i],535,192+i*42,425,20)
		txt(keys[i],325,192+i*42,220,20,GOLD,true)

func journal():
	var notes = ["باد شاخه‌ها را برد، اما راه خانه را هم نشانم داد.","از فراز طاق‌ها، جویبار را زیر برگ‌ها دیدم.","از بالای صخره، رود مثل نخی آبی میان ابرها بود."]
	var clues = ["بالای دیوار، سمت چپ دنبال دو تا زنگ بگرد.","از فراز نخستین طاق‌ها، از راه بالایی برو.","از سنگ سوم به سمت قلهٔ سمت چپ برگرد."]
	for i in 3:
		var y = 179+i*120
		var found = g.saves.has(i) and g.saves[i].flags.has("page")
		plate(Rect2(326,y,628,106),Color("102c40"),GOLD if found else Color("385265"))
		draw_texture_rect(g.sky.scenes[i],Rect2(790,y+7,156,92),false,Color.WHITE if found else Color("778493"))
		draw_texture_rect_region(g.decor.WAY,Rect2(760,y+24,47,63),g.decor.PAGE,Color.WHITE if found else Color("7a878f"))
		txt(title(i),334,y+40,425,22,GOLD if found else JADE,true)
		txt(notes[i] if found else clues[i],334,y+78,425,17,IVORY if found else DIM)

func hud():
	plate(Rect2(24,22,227,61),Color("0a2335db"),Color("b58a54"))
	for i in g.MAX_HP:
		Nest.art(self,6,Rect2(40+i*40,26,34,36),Color.WHITE if i<g.hp else Color("53565d"))
		draw_line(Vector2(43+i*40,70),Vector2(71+i*40,70),JADE if i<g.player.breath else Color("43595e"),4,true)
	draw_texture_rect_region(g.decor.RELICS,Rect2(164,32,31,40),Rect2(672,0,550,606),Color.WHITE if g.player.charged else Color("434f59"))
	for x in [215,223]: draw_line(Vector2(x,45),Vector2(x,61),IVORY,3,true)
	if g.hurt_time>0 and not g.cfg.reduced:
		draw_rect(Rect2(0,0,1280,720),Color("e95442",g.hurt_time*0.25),false,18)
	elif g.player.immune>0 and g.hp<g.MAX_HP:
		draw_line(Vector2(40,79),Vector2(40+135*g.player.immune/1.4,79),JADE,2)
	var help = g.help_time>0 or (g.cfg.hints and (g.still>3.7 or g.elapsed<5 or g.id!=0))
	if help:
		plate(Rect2(826,22,426,55),Color("0c2137ee"),Color("ba925a"))
		txt(g.objective(),830,57,418,19,IVORY,true)
	var info = g.tip
	if g.pad and info!="": info = "پرش   A     •     جهش   X     •     تعامل   Y     •     باد   RT     •     دفاع   LB"
	if g.pad and g.mill and g.player.position.distance_to(Vector2(4700,214))<320: info = "با LB دیوار رو بگیر و برو بالا   •   با A بپر"
	if g.pad and g.mill and g.mill.trials.nearby: info = "ترتیب زنگ‌ها رو با RT تکرار کن   •   پخش دوباره با Y"
	if g.wait>0: info = g.toast
	if g.near!="": info = ("Y" if g.pad else "E")+"     ◈     "+g.objective()
	if g.id==0 and g.goal()=="water" and g.flags.has("filled") and not g.flags.has("blocked") and absf(g.player.position.x-7920)<230:
		info = "کنده رو هل بده سمت راست   •   "+("RT" if g.pad else "J")
	if g.id==0 and g.goal()=="cone" and absf(g.player.position.x-g.mill.cone_x)<260: info = "با شالت میوه‌ی کاج رو هل بده سمت راست   •   "+("RT" if g.pad else "J")
	if g.near=="talk": info = ("Y" if g.pad else "E")+"   •   گفت‌وگو با سپیدک"
	if g.near=="rain" and g.channel!=2: info = "با بالا و پایین دو نشان را روی هم بینداز"
	if g.failed_save: info="ذخیره انجام نشد"
	if info!="" and info==g.tip and g.id<2:
		var width = clampf(F.get_string_size(info,HORIZONTAL_ALIGNMENT_LEFT,-1,20).x+148,340,1120)
		var left = 640-width/2
		plate(Rect2(left,619,width,69),Color("0a1c30f7"),GOLD)
		txt(info,left+12,662,width-112,20,IVORY)
		var pos = Vector2(left+width-43,648)
		draw_circle(pos,43,GOLD)
		draw_circle(pos,41,INK)
		draw_texture_rect_region(g.story.PORTRAITS,Rect2(pos-Vector2(45,50),Vector2(90,90)),Rect2(1024,0,512,512))
	elif info!="":
		var w = clampf(F.get_string_size(info,HORIZONTAL_ALIGNMENT_LEFT,-1,20).x+80,230,1100)
		plate(Rect2(640-w/2,634,w,55),Color("0c2137f5"),Color("d4ad70"))
		txt(info,640-w/2,669,w,20,IVORY)
	if g.near=="rain":
		var center = Vector2(640,188)
		draw_circle(center,70,INK)
		draw_arc(center,45,0,TAU,36,GOLD,2,true)
		var pin = Vector2.from_angle(PI/2*g.channel)*45
		gem(center-Vector2(45,0),15,GOLD)
		gem(center+pin,10,JADE)
		draw_line(center,center+pin,JADE,3,true)
		gem(center,7,IVORY)
	if not help: return
	var mark = g.destination()-g.camera.position+Vector2(640,360)
	var safe = Rect2(48,149,1184,437)
	if safe.has_point(mark) and g.destination()!=g.props[g.goal()]-Vector2(0,55):
		draw_set_transform(mark,PI/2)
		draw_texture_rect_region(g.decor.WAY,Rect2(-19,-11,38,22),g.decor.NEEDLE)
		draw_set_transform(Vector2.ZERO)
	elif not safe.has_point(mark):
		var anchor = mark.clamp(safe.position,safe.end)
		var heading = (mark-Vector2(640,360)).angle()
		draw_set_transform(anchor,heading)
		draw_texture_rect_region(g.decor.WAY,Rect2(-32,-17,64,34),g.decor.NEEDLE)
		draw_set_transform(Vector2.ZERO)
