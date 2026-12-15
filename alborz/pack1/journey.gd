extends Node2D
const Routes = preload("routes.gd")
const NAMES = ["هنوز اینجام"]
var trial = "--ridge-test" in OS.get_cmdline_user_args() or "--nest-test" in OS.get_cmdline_user_args()
var save_path = "user://cedar_trial.cfg" if trial else "user://alborz_cedar.cfg"
var id = 0
var world = Node2D.new()
var camera = Camera2D.new()
var player = preload("spark.gd").new()
var sky = preload("landscape.gd").new()
var decor = preload("details.gd").new()
var ui = preload("interface.gd").new()
var story = preload("story.gd").new()
var cfg = {"music":5,"sound":7,"reduced":false,"hints":true,"full":false}
var saves = {}
var flags = {}
var last = -1
var clock = 0.0
var elapsed = 0.0
var retries = 0
var room = 0
var origins = []
var starts = []
var spikes = []
var ceilings = []
var plumes = {}
var notice = ""
var notice_time = 0.0
var page_index = 0
var prompted = {}
var settled = false
var supports = []
var feathers = []
var blocks = []
var spring = Vector2.ZERO
var spring_timer = 0.0
var finish = Vector2.ZERO
var passage = 0.0
var crossing = Vector2.ZERO
var previous = Vector2.ZERO
var death = 0.0
var help_time = 0.0
var music = preload("music/music.gd").new()
var pad = false
var failed_save = false
var clips = {}
var effects = []
var next_effect = 0
var birds = []

func _ready():
	var config = ConfigFile.new()
	if config.load(save_path)==OK:
		for k in cfg: cfg[k] = config.get_value("options",k,cfg[k])
		saves = config.get_value("route","slots",{})
		last = config.get_value("route","last",-1)
	bind("west",[KEY_A,KEY_LEFT],JOY_BUTTON_DPAD_LEFT,0,-1)
	bind("east",[KEY_D,KEY_RIGHT],JOY_BUTTON_DPAD_RIGHT,0,1)
	bind("north",[KEY_W,KEY_UP],JOY_BUTTON_DPAD_UP,1,-1)
	bind("south",[KEY_S,KEY_DOWN],JOY_BUTTON_DPAD_DOWN,1,1)
	bind("hop",[KEY_SPACE,KEY_C],JOY_BUTTON_A)
	bind("surge",[KEY_SHIFT,KEY_X],JOY_BUTTON_X)
	bind("grab",[KEY_L,KEY_Z],JOY_BUTTON_LEFT_SHOULDER)
	bind("use",[KEY_E,KEY_ENTER],JOY_BUTTON_Y)
	bind("hint",[KEY_Q],JOY_BUTTON_MISC1)
	bind("retry",[KEY_R],JOY_BUTTON_BACK)
	bind("menu",[KEY_ESCAPE],JOY_BUTTON_START)
	bind("journal",[KEY_TAB,KEY_B],JOY_BUTTON_B)

	for i in 8:
		var effect = AudioStreamPlayer.new()
		add_child(effect)
		effects.append(effect)
	for key in ["reply","knock","paper","slab","wing","leap","rise","rush","step","land","grit","feather","flower","break","scatter","spring","return","select"]:
		clips[key] = load("res://pack1/ascent_audio/"+key+".wav")
	add_child(music)
	options()
	var back = CanvasLayer.new()
	back.layer = -2
	add_child(back)
	sky.g = self
	back.add_child(sky)
	add_child(world)
	world.hide()
	add_child(camera)
	camera.position = Vector2(640,360)
	world.add_child(player)
	player.cue.connect(sound)
	decor.g = self
	decor.z_index = 3
	world.add_child(decor)
	var panel = CanvasLayer.new()
	add_child(panel)
	ui.g = self
	panel.add_child(ui)
	ui.open("main")
	Routes.build(self)
	if trial: begin(0,true)

func bind(action,keys,button,axis=-1,direction=0):
	InputMap.add_action(action,0.28)
	for key in keys:
		var event = InputEventKey.new()
		event.physical_keycode = key
		InputMap.action_add_event(action,event)
	var joy = InputEventJoypadButton.new()
	joy.button_index = button
	InputMap.action_add_event(action,joy)
	if axis>=0:
		var motion = InputEventJoypadMotion.new()
		motion.axis = axis
		motion.axis_value = direction
		InputMap.action_add_event(action,motion)

func options():
	music.set_volume(cfg.music*0.1)
	player.reduced = cfg.reduced
	for v in effects: v.volume_linear = cfg.sound*0.1*v.get_meta("gain",1.0)
	var mode = DisplayServer.WINDOW_MODE_FULLSCREEN if cfg.full else DisplayServer.WINDOW_MODE_WINDOWED
	if DisplayServer.window_get_mode()!=mode: DisplayServer.window_set_mode(mode)

func save_game():
	var c = ConfigFile.new()
	for k in cfg: c.set_value("options",k,cfg[k])
	c.set_value("route","slots",saves)
	c.set_value("route","last",last)
	failed_save = c.save(save_path)!=OK


func record():
	saves[0] = {"flags":flags.duplicate(),"room":room,"time":elapsed,"falls":retries,"ending":story.scene}
	last = 0
	save_game()

func begin(_index=0,resume=false):
	var slot = saves.get(0,{}) if resume else {}
	if slot.get("flags",{}).has("done"): slot = {}
	room = clampi(slot.get("room",0),0,starts.size()-1)
	flags = slot.get("flags",{}).duplicate()
	retries = slot.get("falls",0)
	elapsed = slot.get("time",0.0)
	story.scene = ""
	prompted.clear()
	page_index = 0
	story.block_use = false
	story.presentation.reset()
	world.show()
	restore()
	if not flags.has("intro"): story.start("intro")
	elif slot.get("ending","") in ["sam","farewell","sistan","door","answer"]: story.start(slot.ending)
	ui.open("game")
	record()

func stone(at,w,h=0,kind="stone",delta=Vector2.ZERO):
	var mobile = kind in ["fragile","lift","slab"]
	var body = AnimatableBody2D.new() if mobile else StaticBody2D.new()
	body.position = at
	var shape = CollisionShape2D.new()
	shape.shape = RectangleShape2D.new()
	shape.shape.size = Vector2(w,h if h and kind!="fragile" else 900)
	shape.position = shape.shape.size*0.5
	shape.one_way_collision = kind=="alcove"
	body.add_child(shape)
	var art = preload("terrain.gd").new()
	art.width = w
	art.height = h
	art.kind = kind
	art.causeway = origins.size()==2 and w in [124,96]
	art.snow = origins.size()>=7 or (origins.size()==6 and at.x-origins.back().x>=1088)
	if kind=="pit": art.z_index = 1
	art.texture_filter = TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	body.add_child(art)
	world.add_child(body)
	if kind=="lift":
		var rail = preload("terrain.gd").new()
		rail.kind = "track"
		rail.position = at+Vector2(w/2,24)
		rail.rotation = Vector2.UP.angle_to(delta)
		rail.height = delta.length()
		rail.z_index = -1
		world.add_child(rail)
	if mobile:
		blocks.append({"body":body,"art":art,"at":at,"w":w,"kind":kind,"delta":delta,"age":-1.0,"room":origins.size()-1})

	if kind=="slab" or kind=="alcove":
		for x in ([55,w-55] if kind=="slab" else [w*0.5]):
			var post = Sprite2D.new()
			post.texture = decor.RELICS
			post.region_enabled = true
			post.region_rect = decor.CUTS[7]
			var rise = 588-at.y-h
			post.scale = Vector2(0.38,rise/post.region_rect.size.y)
			post.offset.y = -post.region_rect.size.y/2
			post.position = Vector2(at.x+x,568)
			if kind=="slab": supports.append(post)
			post.z_index = -1
			post.modulate = Color("ac9b89")
			world.add_child(post)

func roof(at,w):
	stone(at-Vector2(0,540),w,540,"ceiling")
	var trap = Rect2(at,Vector2(w,42))
	ceilings.append(trap)
	spikes.append(trap)

func prop(index,at,h):
	var sprite = Sprite2D.new()
	sprite.texture = decor.ART
	sprite.region_enabled = true
	sprite.region_rect = decor.PARTS[index]
	sprite.scale = Vector2.ONE*h/sprite.region_rect.size.y
	sprite.position = at+Vector2(0,6-h*0.5)
	sprite.texture_filter = TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	sprite.z_index = -1
	world.add_child(sprite)

func tree(at,w):
	var sprite = Sprite2D.new()
	sprite.texture = decor.WAY
	sprite.region_enabled = true
	sprite.region_rect = Rect2(4,651,675,547)
	sprite.scale = Vector2.ONE*w/675.0
	sprite.position = at-Vector2(0,w*0.326)
	sprite.modulate = Color("99a6ae")
	sprite.texture_filter = TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	sprite.z_index = -2
	world.add_child(sprite)

func bird(mother,at):
	var b = preload("res://character_showcase/simorgh.tscn").instantiate() if mother else preload("res://character_showcase/sepidak.tscn").instantiate()
	b.position = at+Vector2(0,5)
	b.scale = Vector2(0.39,0.39) if mother else Vector2(0.37,0.37)
	b.z_index = 2
	world.add_child(b)
	birds.append(b)

func restore():
	passage = 0
	death = 0
	notice_time = 0
	prompted.erase("dash")
	prompted.erase("roof")
	settled = false
	for post in supports: post.rotation = 0
	player.capacity = 2 if collected()==plumes.size() else 1
	help_time = 7
	spring_timer = 0
	for f in feathers: f.cool = 0
	for b in blocks:
		b.age = -1
		b.body.collision_layer = 1
		b.body.position = b.at+b.delta*(0.5-0.5*cos(TAU*(b.age-0.18)/3.2))
		b.art.position = Vector2.ZERO
		b.art.modulate = Color.WHITE
	camera.position = origins[room]+Vector2(640,360)
	camera.force_update_scroll()
	decor.bursts.clear()
	player.self_modulate = Color.WHITE
	player.reset(starts[room])

func recover():
	if death>0: return
	retries += 1
	death = 0.48
	player.after.clear()
	player.queue_redraw()
	var point = player.position-Vector2(0,12)
	point.y = minf(point.y,origins[room].y+665)
	decor.burst(point,Color("ffba74"),16)
	sound("scatter")

func collected():
	return flags.keys().filter(func(k): return k.begins_with("plume")).size()

func tell(key,message,seconds=5.0):
	if prompted.has(key): return
	prompted[key] = true
	notice = message
	notice_time = seconds

func collapse(b,dt):
	if settled or room!=0: return
	if b.age<0:
		if player.position.x<740: return
		b.age = 0
		sound("break")
	b.age += dt
	var t = clampf((b.age-0.31)/0.42,0,1)
	if not cfg.reduced: b.art.position.x = sin(b.age*64)*2.5*(1-t)
	# If the player doubles back early, wait for a clear landing.
	if player.position.x>b.at.x-14 and player.position.x<b.at.x+b.w+14 and player.position.y>b.body.position.y+16:
		b.age -= dt
		return
	for i in supports.size():
		supports[i].rotation = (1 if i==0 else -1)*1.48*smoothstep(0,0.93,t)
	b.body.position = b.at+Vector2(0,196*t*t)
	if t>=1:
		settled = true
		sound("slab")
		for x in [9,330]: decor.burst(b.at+Vector2(x,268),Color("deb980"),8)
		if not flags.has("folio"): tell("roof","برگرد روی سقف! نزدیک اوجِ پرش، دوباره بپر تا برسی به اون کاغذ.",8)

func tick_blocks(dt):
	for b in blocks:
		if b.kind=="slab":
			collapse(b,dt)
			continue
		if b.kind=="lift":
			if room!=b.room: continue
			b.age += dt
			b.body.position = b.at+b.delta*(0.5-0.5*cos(TAU*(b.age-0.18)/3.2))
			continue
		if b.age<0:
			var feet = player.position+Vector2(0,16)-b.at
			if not player.is_on_floor() or absf(feet.y)>3 or feet.x < -11 or feet.x>b.w+11: continue
			b.age = 0
			sound("break")
		b.age += dt
		var t = b.age-0.36
		if t<0:
			if not cfg.reduced: b.art.position.x = sin(t*67)*2
			b.art.modulate = Color.WHITE.lerp(Color("ff976a"),b.age/0.36)
		elif t<0.6:
			b.body.position = b.at+Vector2(0,t*t*1240)
			b.art.modulate.a = 1-smoothstep(0.32,0.57,t)
			if t>0.42: b.body.collision_layer = 0
		elif t>1.3:
			b.body.position = b.at
			b.art.position = Vector2.ZERO
			b.art.modulate = Color(1,1,1,smoothstep(1.3,1.58,t))
			if t>1.58 and not Rect2(b.at-Vector2(13,17),Vector2(b.w+26,934)).has_point(player.position):
				b.body.collision_layer = 1
				b.age = -1

func _process(dt):
	if ui.mode!="game": return
	clock += dt
	for b in birds: b.player.speed_scale = 0 if cfg.reduced else 1
	if story.scene!="":
		story.tick(self,dt)
		player.motion.act(story.LINES[story.scene][story.line][0],"wonder",2 if cfg.reduced else story.presentation.line_time)
		player.queue_redraw()
	sky.queue_redraw()
	decor.queue_redraw()

func _physics_process(dt):
	if ui.mode!="game" or story.scene!="": return
	if story.block_use:
		story.block_use = false
		return
	if death>0:
		death -= dt
		player.self_modulate.a = smoothstep(0.31,0.48,death)
		if death<=0:
			restore()
			sound("return")
			decor.burst(player.position,Color("abfff6"),6)
		return
	if passage>0:
		passage = maxf(0,passage-dt)
		camera.position = previous.lerp(origins[room]+Vector2(640,360),smoothstep(0,0.38,0.38-passage))
		player.position = crossing.lerp(starts[room]-Vector2(0,16),1-passage/0.38)
		player.motion.set_pose(0,int((0.38-passage)*18)%8)
		player.queue_redraw()
		if passage==0: player.reset(starts[room])
		return
	if Input.is_action_just_pressed("retry"):
		recover()
		return
	elapsed += dt
	help_time -= dt
	notice_time -= dt
	if Input.is_action_just_pressed("hint"):
		help_time = 6
		notice_time = 0
	tick_blocks(dt)
	spring_timer = maxf(0,spring_timer-dt)
	var old_center = player.position-Vector2(0,8)
	player.move(dt)
	var o = origins[room]
	player.position.x = clampf(player.position.x,o.x+16,o.x+1255)
	if player.position.y<o.y+38:
		player.position.y = o.y+38
		player.velocity.y = maxf(0,player.velocity.y)
	var p = player.position
	var hit = Rect2(p-Vector2(9,29),Vector2(18,43))
	if p.y>o.y+730:
		recover()
		return
	for trap in spikes:
		if trap.grow(-5).intersects(hit):
			recover()
			return
	if absf(p.x-spring.x)<48 and p.y>=spring.y-54 and p.y<=spring.y-12 and player.velocity.y>=0 and spring_timer<=0:
		spring_timer = 0.29
		player.bounce()
	for f in feathers:
		f.cool = maxf(0,f.cool-dt)
		if f.cool<=0 and player.charges<player.capacity:
			var closest = Geometry2D.get_closest_point_to_segment(f.at,old_center,p-Vector2(0,8))
			if f.at.distance_to(closest)<76:
				f.cool = 1.15
				player.charges = player.capacity
				decor.burst(f.at,Color("bffff6"))
				sound("feather")
	var key = "plume"+str(room)
	if plumes.has(room) and not flags.has(key) and plumes[room].distance_to(p+Vector2(0,8))<71:
		flags[key] = true
		decor.burst(plumes[room]-Vector2(0,25),Color("ffbf51"))
		sound("wing")
		if collected()==plumes.size():
			player.capacity = 2
			player.charges = 2
			tell(key,"هر سه پَر رو پیدا کردی! حالا توی هوا دو بار پشت سر هم دش بزن.",7)
		else: tell(key,"پَرِ سیمرغه! هر سه تا رو پیدا کنی، می‌تونی دو بار پشت سر هم دش بزنی.",6)
		record()
	var local = p-o
	if room==0 and settled and not flags.has("folio") and local.distance_to(Routes.PAGE-Vector2(0,28))<50:
		flags.folio = true
		page_index = 1
		sound("paper")
		tell("folio","یه برگ از کهن‌نامه! توی دفتر سفر بخونش.   "+("B" if pad else "Tab"),8)
		record()
	if room==0 and not settled and local.x>220 and local.x<320:
		tell("flag","اون پرچم‌ها رو دیدی؟ اگه بیفتی، از آخرین پرچم راه می‌افتی.")
	if room==0 and settled and local.x>740 and local.x<835 and notice_time<=0:
		tell("jump","برای پریدن از شکاف، "+("A" if pad else "Space")+" رو نگه دار.")
	if room==1 and local.x>490 and local.y<248:
		tell("dash","از لبه بپر و با "+("X" if pad else "Shift")+" به راست دش بزن. بعد از شکاف برو پایین.",8)
	if room==2 and local.x>430 and local.x<610:
		tell("vines","پیچک‌های خاردار از سقف آویزونن. از زیرشون رد شو.")
	if not player.is_on_floor(): return
	if room==2 and not flags.has("garden") and local.x>=176:
		page_index = 2
		story.start("garden")
		return
	if room==3 and local.x>500 and local.x<626:
		tell("under","تهِ این سکو، بذار یه کم بیفتی. بعد به راست دش بزن.")
	if room==5 and not flags.has("wind"):
		story.start("wind")
		return
	if room==6 and local.x>690 and local.x<792 and notice_time<=0:
		tell("rail","وقتی از لبه افتادی، زیر پیچک‌ها به راست دش بزن.")
	if room==8 and not flags.has("stone"):
		story.start("stone")
		return
	if room==starts.size()-1:
		if p.x>=finish.x and p.y<finish.y:
			story.start("sam")
			record()
			music.play_track("cutscene")
	elif p.x>=o.x+1174:
		crossing = player.position
		previous = camera.position
		room += 1
		notice_time = 0
		help_time = 7
		passage = 0.38
		if cfg.reduced: restore()
		sound("return")
		record()

func _notification(what):
	if what==NOTIFICATION_WM_CLOSE_REQUEST and ui.mode=="game": record()
	if what==NOTIFICATION_APPLICATION_FOCUS_OUT and ui.mode=="game": ui.open("pause")

func _chime(_hz):
	sound("select")

func sound(key,gain=1.0,pitch=1.0):
	if cfg.sound==0: return
	var v = effects[next_effect]
	next_effect = (next_effect+1)%effects.size()
	v.stream = clips[key]
	v.set_meta("gain",gain)
	v.volume_linear = cfg.sound*0.1*gain
	v.pitch_scale = pitch*(0.91+0.035*next_effect) if key in ["step","land","grit"] else pitch
	v.play()


func _exit_tree():
	for effect in effects: effect.stop()
