extends Node2D
const Routes = preload("routes.gd")
var forest_test = "--forest-test" in OS.get_cmdline_user_args()
var ridge_test = "--ridge-test" in OS.get_cmdline_user_args()
var nest_test = ridge_test or "--nest-test" in OS.get_cmdline_user_args() or "--cube-test" in OS.get_cmdline_user_args()
var save_path = "user://ridge_trial.cfg" if ridge_test else "user://forest_trial.cfg" if forest_test else "user://first_nest_painted.cfg" if nest_test else "user://alborz_trails.cfg"
const START = [Vector2(200,540),Vector2(220,530),Vector2(230,570)]
const NAMES = ["آشیانهٔ نخستین","جنگل هزارآوا","دیواره‌های البرز"]
var id = 0
var world = Node2D.new()
var camera = Camera2D.new()
var lead = 0.0
var focus_y = 0.0
var player = preload("spark.gd").new()
var sky = preload("landscape.gd").new()
var decor = preload("details.gd").new()
var ui = preload("interface.gd").new()
var cfg = {"music":5,"sound":7,"reduced":false,"hints":true,"full":false}
var saves = {}
var flags = {}
var last = -1
var spawn: Vector2
var bounds: Rect2
var clock = 0.0
var elapsed = 0.0
const MAX_HP = 3
var hp = MAX_HP
var hurt_time = 0.0
var retries = 0
var props = {}
var hints = []
var story = preload("story.gd").new()
var spikes = []
var gems = []
var pools = []
var surface = ShaderMaterial.new()
var winds = []
var movers = []
var hazards = []
var blooms = []
var stones = []
var spring_cooldown = 0.0
var channel = 0
var near = ""
var tip = ""
var toast = ""
var wait = 0.0
var voices = []
var voice_index = 0
var sounds = {}
var music = preload("music/music.gd").new()
var danger_left = 0.0
var pad = false
var failed_save = false
var mill
var birds = []
var help_time = 0.0
var still = 0.0
var last_point = Vector2.ZERO
var last_speaker = ""
var clips = {}
var effects = []
var next_effect = 0
const NEST_REVISION = 4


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
	bind("gust",[KEY_J],JOY_BUTTON_LEFT_STICK,JOY_AXIS_TRIGGER_RIGHT,1)
	bind("heal",[KEY_H],JOY_BUTTON_RIGHT_STICK)
	bind("shield",[KEY_L],JOY_BUTTON_LEFT_SHOULDER)
	bind("dodge",[KEY_K],JOY_BUTTON_RIGHT_SHOULDER)
	bind("use",[KEY_E,KEY_ENTER],JOY_BUTTON_Y)
	bind("hint",[KEY_Q],JOY_BUTTON_MISC1)
	bind("retry",[KEY_R],JOY_BUTTON_BACK)
	bind("menu",[KEY_ESCAPE],JOY_BUTTON_START)
	bind("journal",[KEY_TAB,KEY_B],JOY_BUTTON_B)
	for i in 6:
		var v = AudioStreamPlayer.new()
		add_child(v)
		voices.append(v)
		var effect = AudioStreamPlayer.new()
		add_child(effect)
		effects.append(effect)
	for key in ["bell_high","bell_low","boar","crack","frog","hoof","ibex","moth","roller","spider","snort","chirp","wing"]:
		clips[key] = load("res://pack1/sfx/"+key+".wav")
	add_child(music)
	options()
	var back = CanvasLayer.new()
	back.layer = -2
	add_child(back)
	sky.g = self
	back.add_child(sky)
	surface.shader = preload("spring.gdshader")
	add_child(world)
	world.hide()
	add_child(camera)
	camera.position = Vector2(640,360)
	world.add_child(player)
	player.note.connect(_chime)
	player.restored.connect(heal)
	decor.g = self
	decor.z_index = 3
	world.add_child(decor)
	var panel = CanvasLayer.new()
	add_child(panel)
	ui.g = self
	panel.add_child(ui)
	ui.open("main")
	if forest_test: begin(1,not saves.get(1,{}).get("flags",{}).has("done"))
	elif nest_test: begin(0,not saves.get(0,{}).get("flags",{}).has("done"))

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
	for v in voices: v.volume_linear = cfg.sound*0.1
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
	saves[id] = {"revision":NEST_REVISION if id==0 else 3 if id==1 else 2,"breath":player.breath,"hp":hp,"flags":flags.duplicate(),"at":spawn,"time":elapsed,"falls":retries}
	last = id
	save_game()

func begin(index,resume=false):
	for n in world.get_children():
		if n!=player and n!=decor:
			world.remove_child(n)
			n.queue_free()
	for collection in [spikes,gems,props,hints,pools,winds,movers,hazards,blooms,stones]: collection.clear()
	id = index
	var slot = saves.get(id,{}) if resume else {}
	story.scene = ""
	story.block_use = false
	if id==0 and slot.get("revision",0)!=NEST_REVISION:
		# Older Nest slots had the same ridge and mill. Preserve earned progress.
		if slot.get("revision",0)==2:
			slot = slot.duplicate(true)
			if slot.flags.has("twig1"): slot.flags.cone = true
			if slot.flags.has("water"):
				slot.flags.filled = true
				slot.flags.blocked = true
			if slot.flags.has("twig3"):
				slot.flags.guardian = true
				slot.flags.calm_15585 = true
		else: slot = {}
	player.breath = clampi(slot.get("breath",0),0,3)
	birds.clear()
	mill = preload("nest_mechanisms.gd").new() if id==0 else null
	if id==1 and slot.get("revision",0)!=3: slot = {}
	hp = clampi(slot.get("hp",MAX_HP),1,MAX_HP)
	hurt_time = 0.0
	flags = slot.get("flags",{}).duplicate()
	spawn = slot.get("at",START[id])
	elapsed = slot.get("time",0.0)
	retries = slot.get("falls",0)
	wait = 0
	near = ""
	tip = ""
	Routes.build(self,id)
	if id==0:
		add_bird("mother",Vector2(314,540))
		add_bird("nest",Vector2(522,540))
		for k in story.STOPS: add_bird(k,story.STOPS[k])
	elif id==1: add_bird("nest",Vector2(385,530))
	world.show()
	restore()
	record()
	danger_left = 0.0
	ui.open("game")
	sky.queue_redraw()
	decor.queue_redraw()
	if id==2 and not flags.has("read_summit"):
		story.start("summit")
	elif id==1 and not flags.has("read_canopy"):
		story.start("canopy")
	elif id==0 and not flags.has("read_intro"):
		story.start("intro")
		music.play_track("cutscene")
	_chime(523)

func add_bird(key,at):
	var mother = key=="mother"
	var bird = preload("res://character_showcase/simorgh.tscn").instantiate() if mother else preload("res://character_showcase/sepidak.tscn").instantiate()
	bird.position = at
	bird.scale = Vector2(-0.4,0.4) if mother else Vector2(-0.31,0.31)
	bird.z_index = 4
	world.add_child(bird)
	birds.append([key,bird])

func heal():
	if hp==MAX_HP:
		announce("جان کامل است")
		return
	hp+=1
	player.breath = 0
	announce("نفس تازه کردی",1046)
	record()

func unlock(key):
	flags[key] = true
	for item in blooms+stones:
		if item[1]==key:
			if item.size()>2: item[3] = elapsed
			item[0].show()
			item[0].collision_layer = 1

func beast(x,y,w,kind):
	var h = preload("creature.gd").new()
	h.setup(self,x,y,w,kind)
	if kind==h.IBEX: mill.trials.ibex = h
	world.add_child(h)
	hazards.append(h)

func restore(at=spawn):
	if mill:
		mill.restore(self)
		for h in hazards: h.reset_encounter()
	help_time = 0.0
	still = 0.0
	player.reset(at)
	for gem in gems: gem[1] = 0.0
	spring_cooldown = 0.0
	channel = 0
	lead = 84.0
	focus_y = player.position.y-76
	camera.position = target()
	camera.force_update_scroll()
	near = ""

func target():
	return Vector2(player.position.x+lead,focus_y).clamp(bounds.position+Vector2(640,360),bounds.end-Vector2(640,360))

func follow(dt):
	# A short jump can stay inside the frame. A sustained climb moves it.
	var p = player.position
	var direction = Input.get_axis("west","east")
	var intent = direction * (75 if cfg.reduced else 152)
	lead = move_toward(lead,intent,dt*(330 if absf(direction)>0.25 else 94))
	var look = 0.0
	if player.is_on_floor():
		look = Input.get_axis("north","south")*116
		focus_y = p.y-76+look
	else:
		var dropping = clampf((player.velocity.y-120)/580.0,0,1)
		focus_y = clampf(focus_y,p.y-112+dropping*138,p.y+26)
	if id==0 and p.x>7430 and p.x<8050 and p.y>200:
		focus_y = 292.0
		lead = maxf(lead,140.0)
	var desired = target()
	camera.position.x = lerpf(camera.position.x,desired.x,1-exp(-11*dt))
	camera.position.y = lerpf(camera.position.y,desired.y,1-exp(-7*dt))
	camera.position.y = clampf(camera.position.y,p.y-190,p.y+165)
	camera.position = camera.position.clamp(bounds.position+Vector2(640,360),bounds.end-Vector2(640,360))

func destination():
	var p = player.position
	var key = goal()
	# In switchbacks the next visible ledge is more useful than the final switch.
	if key=="spring" and p.y>20 and p.x>1850:
		return Vector2(2790,170) if p.x<2710 and p.y>225 else Vector2(3070,-25)
	if key=="rain" and p.x>10600 and p.y>-885:
		return Vector2(11584,-770) if p.y>-720 else Vector2(11880,-965)
	if key=="twig2" and p.x>4200 and p.x<4940 and p.y>-410:
		if p.y>50: return Vector2(4780,-42)
		return Vector2(4630,-235) if p.y>-195 else Vector2(4860,-420)
	if id==2 and key=="exit" and p.x>6550 and p.x<7380 and p.y>-1770:
		return Vector2(7400,-1575) if p.y>-1500 else Vector2(7060,-1770)
	if id==2 and key=="seal3" and p.x<2940 and p.y>-740:
		return Vector2(2750,-519) if p.y>-490 else Vector2(2840,-770)
	return props[key]-Vector2(0,55)

func land(x,y,w,h=900,moving=false):
	if h==900: h = maxf(h,bounds.end.y-y+32)
	var b = AnimatableBody2D.new() if moving else StaticBody2D.new()
	b.position = Vector2(x,y)
	var shape = CollisionShape2D.new()
	shape.shape = RectangleShape2D.new()
	shape.shape.size = Vector2(w,h)
	shape.position = Vector2(w,h)*0.5
	shape.one_way_collision = h<=30
	b.add_child(shape)
	var art = preload("terrain.gd").new()
	b.add_child(art)
	art.build(Rect2(x,y,w,h),id)
	world.add_child(b)
	return b

func prop(key,x,y):
	props[key] = Vector2(x,y)

func hint(x,y,fa):
	hints.append([Vector2(x,y),fa])

func landmark(kind,x,y,width):
	var art = Sprite2D.new()
	art.region_enabled = true
	art.centered = false
	art.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	art.texture = decor.WAY
	match kind:
		"juniper": art.region_rect = Rect2(4,651,675,547)
		"flag": art.region_rect = Rect2(688,602,566,642)
		"ruin":
			art.texture = preload("foothills.png")
			art.region_rect = Rect2(628,606,622,589)
		"root":
			art.texture = decor.RELICS
			art.region_rect = Rect2(45,605,531,638)
	art.scale = Vector2.ONE*width/art.region_rect.size.x
	var sink = width*0.095 if kind=="ruin" else width*0.05
	art.position = Vector2(x-width/2,y+sink-art.region_rect.size.y*art.scale.y)
	art.z_index = -1
	if kind!="flag": art.modulate = Color("a6b0bd")
	world.add_child(art)

func arcade(x,y,w):
	var roof = land(x+7,y-256,w-14,22)
	roof.get_child(1).hide()
	var art = Sprite2D.new()
	art.texture = preload("ruins.png")
	art.region_enabled = true
	art.region_rect = Rect2(4,606,1528,409)
	art.centered = false
	art.position = Vector2(x,y-274)
	art.scale = Vector2(w/1528.0,0.68)
	art.modulate = Color("a5bfd4")
	art.z_index = -1
	world.add_child(art)

func thorns(x,y,w):
	spikes.append(Rect2(x,y-42,w,42))

func refill(x,y):
	gems.append([Vector2(x,y),0.0])

func pool(x,y,w):
	pools.append(Rect2(x,y,w,600))
	var water = Sprite2D.new()
	water.texture = preload("spring.png")
	water.centered = false
	water.position = Vector2(x,y)
	water.scale = Vector2(w,600)/water.texture.get_size()
	water.material = surface
	water.z_index = -1
	world.add_child(water)
	if mill and pools.size()==1: mill.basin = water

func mover(x,y,w,dx,dy,period,key=""):
	var b = land(x,y,w,25,true)
	movers.append([b,b.position,Vector2(dx,dy),period,key,-1.15 if key=="water" and id==0 else 0.0])

func flower(x,y,key):
	var b = land(x-70,y,140,21)
	b.get_child(1).hide()
	blooms.append([b,key,-1.0,-1.0,y])
	b.visible = flags.has(key)
	b.collision_layer = int(b.visible)

func bridge(x,y,w,key):
	var b = land(x,y,w,24)
	stones.append([b,key])
	b.visible = flags.has(key)
	b.collision_layer = int(b.visible)

func wind(x,y,w,h,key):
	winds.append([Rect2(x,y,w,h),key])

func hazard(x,y,length,kind):
	var h = preload("hazard.gd").new()
	h.start = Vector2(x,y)
	h.kind = kind
	h.travel = length
	h.z_index = 4
	h.step(elapsed)
	world.add_child(h)
	hazards.append(h)

func count_of(prefix):
	var n = 0
	for key in flags:
		if key.begins_with(prefix): n+=1
	return n

func goal():
	if id==0:
		if not flags.has("cone"): return "cone"
		for i in range(1,4):
			if i==3:
				if not flags.has("water"): return "water"
				if not flags.has("leaf"): return "leaf"
				if not flags.has("guardian"): return "guardian"
			if not flags.has("twig"+str(i)): return "twig"+str(i)
		if not flags.has("home"): return "return" if player.position.x>1500 else "home"
	if id==1:
		if not flags.has("spring"): return "spring"
		if not flags.has("rain"): return "rain"
		if not flags.has("leaf"): return "leaf"
		if not flags.has("noushin"): return "noushin"
	if id==2:
		for i in range(1,4):
			if not flags.has("seal"+str(i)): return "seal"+str(i)
	return "exit"

func objective():
	var key = goal()
	if id==0:
		if key=="cone": return "میوه‌ی کاج رو بنداز توی سبد"
		if key=="guardian": return "سه تا گره رو از شاخ بز کوهی باز کن"
		if key=="water" and flags.has("blocked"): return "آب را به سوی چرخ برگردان"
		if key=="water" and flags.has("filled"): return "کنده رو هل بده سمت راست   •   J"
		if key=="leaf" and player.position.x<10490: return "از روی گل‌ها بپر اون‌طرف آب"
		if key=="leaf" and player.position.x<12350: return "از لای چرخ‌های خاردار رد شو"
		if key=="twig3" and player.position.x<14880: return "با باد از گردنه بگذر"
		if key.begins_with("twig"):
			return ["شاخه‌ی اول رو بالای صخره پیدا کن","از دیوار برو بالا و شاخه‌ی دوم رو بردار","شاخه‌ی آخر رو از بین خارها بردار"][count_of("twig")]
	if id==2 and key=="exit" and player.position.x<8020: return "پرچم‌های گردنه را دنبال کن"
	if key.begins_with("seal"): return "سنگ‌ها را آزاد کن   "+str(count_of("seal"))+" از ۳"
	match key:
		"water": return "مسیر آب را عوض کن"
		"leaf": return "برگ را رو به باد بچرخان"
		"return": return "با باد به خانه برگرد"
		"home": return "لونه‌ی سپیدک رو درست کن"
		"spring": return "چرخ بالای حیاط را بچرخان"
		"noushin": return "با نوشین گفت‌وگو کن"
		"rain": return "چشمهٔ دوم را باز کن"
	return "از طاق بگذر"

func announce(words,hz=784):
	toast = words
	wait = 1.65
	_chime(hz)

func interact(key):
	player.motion.gesture = 0.42
	if key=="water" and id==0 and goal()==key:
		mill.use_wheel(self)
		return
	# A second spring echoes the first. Match two revolving petals before releasing it.
	if key=="rain" and goal()=="rain" and channel!=2:
		_chime(294)
		return
	if key=="talk":
		for k in story.STOPS:
			if player.position.distance_to(story.STOPS[k])<90:
				story.start(k)
				return
	if key=="noushin" and goal()=="noushin":
		story.start("meeting")
		return
	if key=="home" and goal()=="home":
		story.start("home")
		return
	if key=="exit" and goal()=="exit":
		flags.done = true
		record()
		_chime(1046)
		ui.open("complete")
		return
	if key=="return":
		if goal()!="return":
			announce(objective(),245)
			return
		spawn = START[0]
		restore()
		announce("بازگشت به خانه")
	elif key!=goal() and key!="page":
		announce(objective(),245)
		return
	else:
		unlock(key)
		if id==1 and key in ["spring","rain","leaf"]: spawn = props[key]
		if key.begins_with("twig"): announce("شاخه‌ها   "+str(count_of("twig"))+" از ۳")
		elif key!="water": announce(objective())
		if key=="page": announce("برگ تازه را در دفتر سفر بخوان")
		if key=="seal1" or key=="seal3": announce("سکوی سنگی به حرکت درآمد")
		if key=="seal2": announce("راه صعود باز شد")
	record()

func damage(reset_position=false):
	if not reset_position and player.immune>0: return
	hp -= 1
	player.motion.hurt = 0.19
	player.healing = 0
	hurt_time = 0.45
	if hp<=0:
		hp = MAX_HP
		recover()
		announce("جان تازه گرفتی",196)
	elif reset_position:
		recover()
	else:
		player.immune = 1.4
		player.velocity.y = -310
		_chime(165)

func recover():
	retries+=1
	if mill and mill.trials.retry_point!=Vector2.ZERO:
		var point = mill.trials.retry_point
		restore(point)
		mill.trials.retry_point = point
		wait = 0
		_chime(247)
		return
	restore()
	announce("بازگشت به فانوس",196)

func _process(dt):
	if ui.mode=="game":
		for item in birds:
			var bird = item[1]
			var visible_now = absf(bird.position.x-camera.position.x)<820
			bird.visible = visible_now
			bird.player.speed_scale = 1 if visible_now and not cfg.reduced else 0
			if visible_now:
				var talking = story.scene!="" and story.LINES[story.scene][story.line][0]==("سیمرغ" if item[0]=="mother" else "سپیدک")
				bird.play_cue("speak" if talking else "breathing" if item[0]=="mother" else "idle")
		if story.scene!="":
			var who = story.LINES[story.scene][story.line][0]
			if last_speaker!=who and (story.scene!="intro" or story.line>=8):
				if who=="سپیدک": sound("chirp",0.48)
				if who=="سیمرغ": sound("wing",0.65)
			last_speaker = who
			player.material = null
			player.motion.act(who,"happy" if story.scene in ["end","hands","flight"] else "wonder" if story.scene=="intro" else "",2.0 if cfg.reduced else story.presentation.line_time)
			player.queue_redraw()
			return
		last_speaker = ""
	elif not birds.is_empty():
		for item in birds: item[1].player.speed_scale = 0
	if ui.mode in ["game","main","select"]:
		clock+=dt
		sky.queue_redraw()
	if ui.mode=="game":
		if not pools.is_empty():
			surface.set_shader_parameter("phase",0.0 if cfg.reduced else clock)
		decor.queue_redraw()

func _physics_process(dt):
	if ui.mode!="game" or story.scene!="": return
	if story.block_use:
		story.block_use = false
		decor.queue_redraw()
		return
	hurt_time = maxf(0,hurt_time-dt)
	elapsed+=dt
	wait-=dt
	if Input.is_action_just_pressed("retry"):
		recover()
		return
	for m in movers:
		if id==0 and m[4]=="water" and not flags.has("water"):
			m[0].position.y = mill.height-29
		elif m[4]=="" or flags.has(m[4]):
			m[5] += dt
			m[0].position=m[1]+m[2]*(0.5-0.5*cos(TAU*maxf(0,m[5])/m[3]))
	spring_cooldown -= dt
	if player.is_on_floor() and spring_cooldown<=0:
		for item in blooms:
			var offset = player.position-item[0].position
			if item[0].visible and offset.x>=-10 and offset.x<=150 and absf(offset.y+16)<4:
				item[2] = elapsed
				player.velocity.y = -915
				player.air = true
				player.charged = true
				player.wall = 0
				spring_cooldown = 0.24
				_chime(988)
	var breeze = Vector2.ZERO
	for w in winds:
		if w[0].has_point(player.position) and (w[1]=="" or flags.has(w[1])):
			breeze = Vector2(198,0)
	player.move(dt,breeze)
	player.position.x = clampf(player.position.x,18,bounds.size.x-18)
	var p = player.position
	if mill:
		mill.tick(self,dt)
		if mill.trials.missed_secret(player):
			recover()
			return
		if mill.trials.collides(player):
			damage(true)
			return
	if p.distance_to(last_point)>95:
		last_point = p
		still = 0
	still+=dt
	help_time-=dt
	if Input.is_action_just_pressed("hint"): help_time = 4
	follow(dt)
	var fall_limit = minf(bounds.end.y-30,spawn.y+720)
	if mill and p.x>10500 and p.x<12350: fall_limit = 118
	if p.y>fall_limit:
		damage(true)
		return
	for thorn in spikes:
		if thorn.grow(-6).intersects(Rect2(p-Vector2(15,15),Vector2(30,30))) and player.roll<=0 and player.immune<=0:
			damage()
			return
	for gem in gems:
		gem[1] = maxf(0,gem[1]-dt)
		if gem[1]<=0 and gem[0].distance_to(p)<58:
			player.charged = true
			player.grip = player.GRIP_TIME
			player.air = true
			gem[1] = 1.5
			_chime(1174)
	for area in pools:
		if area.has_point(p+Vector2(0,16)):
			damage(true)
			return
	danger_left = maxf(0,danger_left-dt)
	for h in hazards:
		if absf(h.start.x-p.x)>1100+h.travel: continue
		if id==0:
			h.step(self,dt)
			if story.scene!="": return
			continue
		h.step(elapsed)
		if h.position.distance_to(p)<240: danger_left = 4.0
		if player.hits(h.position,24):
			h.active = false
		if h.active and h.position.distance_to(p)<38 and player.immune<=0 and not player.guard:
			damage()
			return
	music.play_track("fight" if danger_left>0 else "pack1")
	near = ""
	tip = ""
	for hint_data in hints:
		if hint_data[0].distance_to(p)<320 and cfg.hints:
			tip=hint_data[1]
	var objective_key = goal()
	for key in props:
		if id==0 and key=="page" and not flags.has("echo"): continue
		if key in ["tree","cone","guardian"] or flags.has(key): continue
		var point = props[key]
		if point.distance_to(p)>78: continue
		if key.begins_with("lamp"):
			if int(key.right(1))>count_of("lamp") and (objective_key=="exit" or point.x<props[objective_key].x):
				spawn = point
				hp = MAX_HP
				for n in range(1,int(key.right(1))+1): flags["lamp"+str(n)]=true
				record()
				announce("فانوس روشن شد  •  جان کامل",880)
		elif key.begins_with("berry"):
			flags[key] = true
			if hp<MAX_HP:
				hp+=1
				announce("یک جان برگشت",990)
			else:
				announce("انارهای پیدا شده   "+str(count_of("berry")),990)
			record()
		elif key=="page" or key.begins_with("twig"):
			if key==objective_key or key=="page": interact(key)
		elif key==objective_key or key=="return":
			near=key
	if id==0 and player.is_on_floor():
		if goal()=="guardian" and p.x>15515 and not flags.has("read_ibex"):
			story.start("ibex")
			return
		for key in story.STOPS:
			if story.STOPS[key].distance_to(p)<85 and near=="" and props[goal()].x>=story.STOPS[key].x:
				near = "talk"
				if not flags.has("read_"+key):
					story.start(key)
					decor.queue_redraw()
					return
	if mill: mill.trials.hint(self)
	if near=="rain":
		if Input.is_action_just_pressed("north"): channel=posmod(channel+1,4)
		if Input.is_action_just_pressed("south"): channel=posmod(channel-1,4)
	if near!="" and Input.is_action_just_pressed("use"): interact(near)
	if id==0 and goal() in ["twig1","twig2","water","leaf"] and p.x>props[goal()].x+130:
		help_time = 3.0
		if p.x>props[goal()].x+515:
			# Recover a missed pickup at the same ridge, without taking a life.
			var ledges = {"twig1":Vector2(2310,235),"twig2":Vector2(5730,-227),"water":props.lamp4,"leaf":Vector2(13230,-66)}
			player.reset(ledges[goal()])
			announce(objective(),294)
	if id==0 and goal()=="guardian" and player.position.x>16300:
		player.position.x = 16300
		if wait<=0: announce("اول خارها رو از شاخ بز کوهی باز کن")
	if id==0 and goal()=="cone" and player.position.x>2045:
		player.position.x = 2045
		if wait<=0: announce("با شالت میوه‌ی کاج رو بنداز توی سبد")

func sound(key,gain=1.0,pitch=1.0):
	if cfg.sound==0: return
	var v = effects[next_effect]
	next_effect = (next_effect+1)%effects.size()
	v.stream = clips[key]
	v.set_meta("gain",gain)
	v.volume_linear = cfg.sound*0.1*gain
	v.pitch_scale = pitch
	v.play()

func _exit_tree():
	for effect in effects: effect.stop()
	for voice in voices: voice.stop()

func _notification(what):
	if what==NOTIFICATION_WM_CLOSE_REQUEST and ui.mode=="game": record()
	if what==NOTIFICATION_APPLICATION_FOCUS_OUT and ui.mode=="game":
		ui.open("pause")

func _chime(hz: int):
	if AudioServer.get_driver_name()=="Dummy":
		return
	if not sounds.has(hz):
		var sound := AudioStreamWAV.new()
		sound.mix_rate = 22050
		sound.format = AudioStreamWAV.FORMAT_16_BITS
		var bytes := PackedByteArray()
		bytes.resize(15436)
		for i in 7718:
			var t := i/22050.0
			var a := TAU*hz*t
			bytes.encode_s16(i*2,int(2550*minf(1,t*120)*exp(-14*t)*(sin(a)+0.25*sin(a*2.01))))
		sound.data = bytes
		sounds[hz] = sound
	var voice = voices[voice_index]
	voice_index = (voice_index+1)%voices.size()
	voice.stream = sounds[hz]
	voice.play()
