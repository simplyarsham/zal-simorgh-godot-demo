extends Node2D

const Hero = preload("res://scripts/zal_controller.gd")
const SKY = preload("res://art/world/alborz.webp")
const LEAF = preload("res://art/world/feather.png")
const TREE = preload("res://art/world/juniper.png")
const FLOWER = preload("res://art/world/flowers.png")
const BIRD = preload("res://simorgh.tscn")
const GOLD := Color("ffdf98")
const ICE := Color("92ffed")
const PINK := Color("ff7794")
const INK := Color("101933")
const Skyline = preload("res://scripts/skyline.gd")
const Terrace = preload("res://scripts/terrace.gd")
const Creatures = preload("res://scripts/creatures.gd")
const NEST = preload("res://art/world/nest.png")
const TITLES = ["آشیانهٔ سیمرغ","درس پرواز","خواب وارونه","نَفَس اژدها","پیمانِ یک پَر"]
const NUM = ["یکم","دوم","سوم","چهارم","پنجم"]
const STORY = [
	["سام با دیدن موهای سپید پسرش ترسید و او را در کوه رها کرد.","سیمرغ زال را کنار جوجه‌هایش بزرگ کرد. سال‌ها گذشت.","یک شب، زال در خواب از آشیانه بیرون رفت…","ببردش دمان تا به البرز کوه","که بودش بدانجا کنام و گروه"],
	["در خواب، زال صدای بال‌های سیمرغ را شنید.","جوجه‌ها پیش از رسیدن به زمین، دوباره بال می‌زدند.","زال با خودش گفت «اگر من هم مثل آن‌ها بال بزنم چه؟»","که در زیر پرت بپرورده‌ام","ابا بچّگانت برآورده‌ام"],
	["در این خواب، زال جای رستم، پسر آینده‌اش، بود.","اکوان دیو رستم را به هوا برد و پرسید «کوه یا دریا؟»","رستم می‌دانست دیو همیشه برعکسِ خواسته‌اش رفتار می‌کند.","همه واژگونه بود کار دیو","که فریادرس باد گیهان خدیو"],
	["این بار زال در خواب به خان سوم اسفندیار رسید.","اژدهایی در کمین بود که با هر نَفَس شکار را به سوی خود می‌کشید.","زال پَر را به دست گرفت. باید از باد تندتر می‌رفت.","دو چشمش چو دو چشمه تابان ز خون","همی آتش آمد ز کامش برون"],
	["زال بیدار شد. سام پشیمان بود و به جست‌وجوی پسرش آمده بود.","سیمرغ پیش از خداحافظی پَری به زال داد تا وقت سختی آن را بسوزاند.","سال‌ها گذشت. حالا وقت آن بود که زال سیمرغ را صدا بزند.","نشیم تو رخشنده گاه من است","دو پرّ تو فرّ کلاه من است"]
]
const VOICES = ["فردوسی","سیمرغ به زال","اندیشهٔ رستم","فردوسی","زال به سیمرغ"]
# World space: left edge, walking surface, width, depth. Shelves <= 28 are pass-through.
const MAPS = [
	[[0,820,433,350],[520,745,262,440],[901,665,190,22],[1190,585,370,610],[1690,504,178,22],[1980,425,232,770],[2340,344,385,860],
	[404,915,538,260],[781,820,170,24],[1255,395,164,22],[1490,487,120,22],[1910,840,223,22],[1710,734,168,22],[1555,643,121,22]],
	[[0,852,683,340],[420,668,257,22],[886,482,235,730],[1375,322,290,22],[1905,521,232,670],[2355,332,355,870],
	[683,893,203,280],[1118,686,210,22],[1345,508,171,22],[1514,157,126,22],[2170,855,380,360],[2140,671,157,22]],
	[[0,850,395,390],[395,874,207,340],[394,747,134,22],[602,562,325,680],[1110,424,217,22],[1560,346,290,850],[1860,725,391,490],[1901,581,180,22],[2251,407,421,795],[1782,567,153,22],[885,267,140,22]],
	[[0,831,425,362],[427,938,539,272],[935,731,239,475],[1350,620,724,22],[2075,500,262,710],[2630,385,356,815],[1075,456,163,22],[1904,820,193,22],[1752,680,130,22]],
	[[0,863,339,360],[536,672,173,22],[922,502,279,708],[1495,380,189,22],[2030,505,168,22],[2410,316,456,884],[1060,251,152,22],[1710,825,310,380],[1528,619,155,22]]
]
const PRIZES = [Vector2(1330,335),Vector2(1570,115),Vector2(942,189),Vector2(1148,399),Vector2(1130,188)]
const END = [Vector2(2590,344),Vector2(2580,332),Vector2(2542,407),Vector2(2854,385),Vector2(2700,316)]
const MARK = [Vector2(1280,585),Vector2(976,482),Vector2(751,562),Vector2(1020,731),Vector2(1035,502)]
const LESSON = [Vector2(284,820),Vector2(266,852),Vector2(258,850),Vector2(275,831),Vector2(240,863)]
const GEMS = [[],[],[],[Vector2(703,701),Vector2(1884,504),Vector2(2481,366)],[Vector2(1347,344),Vector2(1840,304)]]
const ZOOM := 0.794
var scroll := Vector2.ZERO
var zoom := ZOOM
var sky := Skyline.new()
var portrait: Node2D
var learned := false
var checkpoint := false
var notice := ""
var banner := 0.0
var visual_timer := 0.0
var font := FontFile.new()
var display_font := FontFile.new()
var book := false
var lesson_time := 0.0
var thrown := 0.0
var mentor: Node2D
var ambient := AudioStreamPlayer.new()
static var panel_cache:StyleBoxFlat
const Duel = preload("res://scripts/duel.gd")
var duel
var gifts := []
var player := Hero.new()
var room := 0
var world: Node2D
var clock := 0.0
var collected := [false,false,false,false,false]
var sparks := []
var gems := {}
var reading := true
var caught := false
var demon_used := false
var phase := 0.0

var paused := false
var done := false
var epilogue := false
var fade := 1.0
var retries := 0

var sounds := {}
var voices: Array[AudioStreamPlayer] = []
var voice_index := 0
var hud := Node2D.new()


func _ready():
	font.data=FileAccess.get_file_as_bytes("res://art/Vazirmatn-Medium.ttf")
	display_font.data=FileAccess.get_file_as_bytes("res://art/Vazirmatn-ExtraBold.ttf")
	var far := CanvasLayer.new()
	far.layer=-4
	add_child(far)
	far.add_child(sky)
	sky.game=self
	var gui:=CanvasLayer.new()
	gui.layer=5
	add_child(gui)
	portrait=BIRD.instantiate()
	gui.add_child(portrait)
	portrait.position=Vector2(364,527)
	portrait.scale=Vector2(-0.88,0.88)
	portrait.get_node("AnimationPlayer").play("idle")
	for i in 4:
		var speaker := AudioStreamPlayer.new()
		add_child(speaker)
		voices.append(speaker)
	player.z_index = 20
	add_child(player)
	player.effect.connect(_effect)
	hud.z_index = 60
	gui.add_child(hud)
	_melody()
	hud.draw.connect(_hud)
	_enter_room(0)

func _arena(retry=false):
	position=Vector2.ZERO
	if duel:
		duel.queue_free()
	world.queue_free()
	remove_child(world)
	world=Node2D.new()
	add_child(world)
	_block([0,551,1280,200])
	player.show()
	player.in_combat=true
	player.max_x=1268
	portrait.hide()
	_camera(true)
	_build_art([0,551,1280,250],1)
	player.wind=0
	paused=false
	sparks.clear()
	duel=Duel.new()
	add_child(duel)
	duel.begin(self)
	_camera(true)
	if retry:
		duel.intro=false
		player.set_physics_process(true)
	queue_redraw()
	hud.queue_redraw()

func _duel_input(event):
	var click=event is InputEventMouseButton and event.pressed
	if paused and click:
		if Rect2(470,420,340,58).has_point(event.position):
			paused=false
			player.set_physics_process(duel.down<=0)
		elif Rect2(470,487,340,58).has_point(event.position):
			_arena(true)
		hud.queue_redraw()
		return
	if duel.won:
		if room<3:
			var pick=-1
			if event is InputEventKey and event.pressed and not event.echo:
				if event.physical_keycode==KEY_1: pick=0
				if event.physical_keycode==KEY_2: pick=1
			if click and event.position.x>210 and event.position.x<1070 and event.position.y>290 and event.position.y<495:
				pick=0 if event.position.y<395 else 1
			if pick<0: return
			gifts.append(pick)
		elif not (click or event.is_action_pressed("advance")): return
		duel.queue_free()
		duel=null
		_enter_room(room+1)
	elif duel.intro:
		if click or event.is_action_pressed("advance") or event.is_action_pressed("leap"):
			duel.intro=false
			player.set_physics_process(true)
	elif event.is_action_pressed("pause_game"):
		paused=not paused
		player.set_physics_process(not paused and duel.down<=0)
	elif event.is_action_pressed("retry"):
		_arena(true)
	hud.queue_redraw()


func _enter_room(index:int):
	if world:
		remove_child(world)
		world.queue_free()
	world=Node2D.new()
	add_child(world)
	world.hide()
	player.hide()
	room=index
	checkpoint=false
	lesson_time=0
	mentor=BIRD.instantiate()
	world.add_child(mentor)
	mentor.scale=Vector2(0.31,0.31)
	mentor.z_index=8
	mentor.position=LESSON[room]-Vector2(45,133)
	mentor.get_node('AnimationPlayer').play('idle')
	learned=index==0
	player.in_combat=false
	player.max_x=END[room].x+110
	gems.clear()
	for gem in GEMS[room]: gems[gem]=0.0
	for i in MAPS[room].size():
		var r=MAPS[room][i]
		_block(r)
		_build_art(r,i+index*2)
	player.chapter=maxi(0,index-1)
	reading=true
	portrait.show()
	player.set_physics_process(false)
	_reset()
	queue_redraw()
	hud.queue_redraw()

func _build_art(r,v):
	var piece:=Terrace.new()
	world.add_child(piece)
	piece.build(Rect2(r[0],r[1],r[2],r[3]),room,v)

func _camera(snap:bool=false):
	zoom=1.0 if duel else ZOOM
	var target:=Vector2.ZERO
	if not duel:
		target=Vector2(clampf(player.position.x-612,0,END[room].x+132-1280/zoom),clampf(player.position.y-562,0,231))
	scroll=target if snap else scroll.lerp(target,0.115)
	get_viewport().canvas_transform=Transform2D(0.0,Vector2.ONE*zoom,0.0,-scroll*zoom)

func _block(r) -> StaticBody2D:
	var body := StaticBody2D.new()
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(r[2],r[3])
	col.shape = shape
	col.one_way_collision = r[3] < 30
	body.position = Vector2(r[0],r[1])+shape.size/2
	body.add_child(col)
	world.add_child(body)
	return body

func _reset():
	phase = 0
	caught = false
	demon_used = false
	thrown=0
	banner=0.0
	player.wind = 0
	sparks.clear()
	for p in gems:
		gems[p] = 0
	player.reset_at(MARK[room] if checkpoint else Vector2(102,MAPS[room][0][1]))
	_camera(true)
	fade = 1

func _fullscreen():
	var full:=DisplayServer.window_get_mode()==DisplayServer.WINDOW_MODE_FULLSCREEN
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED if full else DisplayServer.WINDOW_MODE_FULLSCREEN)

func _unhandled_input(event):
	if duel:
		if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode==KEY_F11:
			_fullscreen()
			return
		_duel_input(event)
		return
	var click:bool=event is InputEventMouseButton and event.pressed and event.button_index==MOUSE_BUTTON_LEFT
	if book and click and Rect2(423,548,434,62).has_point(event.position):
		book=false
		player.set_physics_process(not (paused or reading or done or caught))
		hud.queue_redraw()
		return
	var click_book:bool=click and (reading or epilogue) and Rect2(300 if room==0 else 70,600,270 if room==0 else 500,60).has_point(event.position)
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode==KEY_F11:
		_fullscreen()
		return
	if click_book or (event is InputEventKey and event.pressed and not event.echo and event.physical_keycode==KEY_TAB):
		book=not book
		player.set_physics_process(not (paused or reading or book or done or caught))
		hud.queue_redraw()
		return
	if book:
		if event.is_action_pressed("pause_game") or event.is_action_pressed("advance") or (click and Rect2(423,548,434,62).has_point(event.position)):
			book=false
			player.set_physics_process(not (paused or reading or done or caught))
			hud.queue_redraw()
		return
	if reading:
		if room==0 and ((event is InputEventKey and event.pressed and event.physical_keycode==KEY_F) or (click and Rect2(70,600,230,60).has_point(event.position))):
			reading=false
			_arena()
			return
		if event.is_action_pressed("advance") or event.is_action_pressed("leap") or (event is InputEventMouseButton and event.pressed):
			reading = false
			portrait.hide()
			world.show()
			player.show()
			player.set_physics_process(true)
			_chime(659)
		return
	if paused and click:
		if Rect2(470,434,340,62).has_point(event.position):
			paused=false
			player.set_physics_process(not caught)
		elif Rect2(470,510,340,62).has_point(event.position):
			book=true
		elif Rect2(470,554,340,58).has_point(event.position):
			paused=false
			_reset()
		hud.queue_redraw()
		return
	if event.is_action_pressed("pause_game") and not done:
		paused = not paused
		player.set_physics_process(not paused and not caught)
		hud.queue_redraw()
	if event.is_action_pressed("retry") or (epilogue and click):
		if done:
			get_tree().reload_current_scene()
			return
		paused = false
		player.set_physics_process(true)
		_reset()
	if paused or done:
		return
	if caught and (event.is_action_pressed("leftward") or event.is_action_pressed("rightward")):
		caught = false
		demon_used = event.is_action_pressed("leftward")
		thrown=0.98
		if not demon_used: _notice("دیو تو را به چپ انداخت. این بار برعکس بگو!")
		player.set_physics_process(true)
		player.fling(1 if event.is_action_pressed("leftward") else -1)
	if room==4 and (event.is_action_pressed("call_bird") or click) and player.position.distance_to(END[room])<105:
		done = true
		player.set_physics_process(false)
		var bird := BIRD.instantiate()
		world.add_child(bird)
		bird.position = Vector2(2630,-130)
		bird.scale = Vector2.ONE*0.42
		bird.get_node("AnimationPlayer").play("greeting")
		var flight := create_tween()
		flight.tween_property(bird,"position",Vector2(2520,316),1.2).set_trans(Tween.TRANS_SINE)
		flight.tween_interval(0.65)
		flight.tween_callback(func():
			epilogue = true
			world.hide()
			player.hide()
			queue_redraw()
			portrait.show()
			hud.queue_redraw())
		_chime(1047)
		hud.queue_redraw()


func _notice(words:String):
	notice=words
	banner=2.7
	_chime(784)

func _physics_process(dt):
	if paused or book: return
	clock+=dt
	visual_timer+=dt
	var draw_ui:=visual_timer>=1.0/30.0
	if draw_ui: visual_timer=fmod(visual_timer,1.0/30.0)
	if reading or done:
		if draw_ui: hud.queue_redraw()
		return
	banner=maxf(0,banner-dt)
	for i in range(sparks.size()-1,-1,-1):
		var s=sparks[i]
		s[0]+=s[1]*dt
		s[1].y+=dt*300
		s[2]-=dt
		if s[2]<=0: sparks.remove_at(i)
	if duel:
		duel.step(dt)
		if draw_ui:
			duel.queue_redraw()
			hud.queue_redraw()
			queue_redraw()
		return
	_camera()
	phase=fmod(phase+dt,4.6)
	fade=maxf(0,fade-dt*3)
	var p:=player.position
	var core:=p-Vector2(0,31)
	player.wind=0
	if room==3 and phase<1.6 and p.x>1250 and p.x<2130 and p.y>435: player.wind=85
	if p.y>1095 or (room==3 and phase>=2.3 and phase<3.42 and player.dash<=0 and Rect2(1400,562,644,58).intersects(Rect2(p-Vector2(10,58),Vector2(20,56)))):
		retries+=1
		_reset()
		_chime(220)
		return
	if (not learned or (room==0 and lesson_time==0.0)) and p.x>=LESSON[room].x-24:
		learned=true
		player.chapter=room
		lesson_time=0.001
		mentor.get_node('AnimationPlayer').play('greeting')
		player.air_jump=room>=1
		player.ready_dash=room>=3
		_effect("gem",core)
		_notice(["سیمرغ راه دروازه را نشانت می‌دهد.","با سیمرغ یاد گرفتی در هوا دوباره بپری","با نیروی پَر از دیوار بپر","بادِ بال سیمرغ تو را پیش می‌برد","پرِ سیمرغ را تا آتشدان ببر"][room])
	if lesson_time>0 and mentor.visible:
		lesson_time+=dt
		mentor.position=LESSON[room]+Vector2(-45+95*lesson_time*lesson_time,-133-56*lesson_time*lesson_time+sin(lesson_time*7)*8)
		mentor.modulate.a=clampf(2.4-lesson_time,0,1)
		if lesson_time>2.4: mentor.hide()
	elif mentor.visible:
		mentor.position.y=LESSON[room].y-146+sin(clock*2)*8
	if not checkpoint and p.x>=MARK[room].x-65 and player.grounded_now and absf(p.y-MARK[room].y)<4:
		checkpoint=true
		_notice("فانوس روشن شد. از اینجا ادامه می‌دهی.")
	thrown=maxf(0,thrown-dt)
	if room==2 and not caught and not demon_used and thrown<=0 and p.x>1050 and p.x<1410:
		caught=true
		player.set_physics_process(false)
		player.velocity=Vector2.ZERO
	if caught:
		player.position=player.position.lerp(Vector2(1240,314),minf(1,dt*9))
	for gem in gems:
		gems[gem]=maxf(0,gems[gem]-dt)
		if gems[gem]==0 and not player.ready_dash and core.distance_to(gem)<55:
			gems[gem]=1.45
			player.ready_dash=true
			_effect("gem",gem)
	if not collected[room] and core.distance_to(PRIZES[room])<53:
		collected[room]=true
		_effect("gem",PRIZES[room])
		_notice("پر طلایی   •   یک جان بیشتر در نبرد" if room<4 else "پر طلایی آشیانه را پیدا کردی")
	if room<4 and p.x>END[room].x-26 and absf(p.y-END[room].y)<5 and player.grounded_now:
		_chime(784)
		_arena()
		return
	if draw_ui:
		queue_redraw()
		hud.queue_redraw()

func _effect(kind: String, at: Vector2):
	var pitch = {"jump":523,"burst":659,"gem":1047,"spring":880}
	if pitch.has(kind):
		_chime(pitch[kind])
	for i in (2 if kind=="step" else 14):
		var v := Vector2(randf_range(-120,120),randf_range(-175,-30))
		if kind=="step":
			v *= 0.36
		sparks.append([at,v,randf_range(0.18,0.54),ICE if kind=="burst" or kind=="gem" else GOLD])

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
			bytes.encode_s16(i*2,int(4900*minf(1,t*120)*exp(-14*t)*(sin(a)+0.25*sin(a*2.01))))
		sound.data = bytes
		sounds[hz] = sound
	var voice := voices[voice_index]
	voice_index = (voice_index+1)%voices.size()
	voice.stream = sounds[hz]
	voice.play()


func _melody():
	add_child(ambient)
	if AudioServer.get_driver_name()=="Dummy": return
	var song:=AudioStreamWAV.new()
	song.format=AudioStreamWAV.FORMAT_16_BITS
	song.mix_rate=16000
	var pcm:=PackedByteArray()
	var beat:=7200
	var notes:=[0,7,12,14,15,14,12,7,5,7,10,7,3,5,2,-99,0,7,12,19,17,15,14,12,10,7,5,3,2,0,-99,-99]
	pcm.resize(beat*notes.size()*2)
	for j in notes.size():
		if notes[j]==-99: continue
		var hz:=146.83*pow(2.0,notes[j]/12.0)
		for n in beat*3:
			var idx:=(n+j*beat)%(beat*notes.size())*2
			var t:=n/16000.0
			var a:=hz*TAU*t
			var amp:float=minf(1,t*48)*exp(-4.3*t)*(1.0 if j%4==0 else 0.65)
			pcm.encode_s16(idx,pcm.decode_s16(idx)+int(amp*1180*(sin(a)+0.29*sin(2.005*a)+0.14*sin(3.012*a))))
	song.data=pcm
	song.loop_mode=AudioStreamWAV.LOOP_FORWARD
	song.loop_end=beat*notes.size()
	ambient.stream=song
	ambient.play()
func _fire(base: Vector2, height: float):
	var phase := clock*8.0+base.x*0.017
	var tip := base+Vector2(5*sin(phase),-height*(0.76+0.2*sin(phase*1.41)))
	draw_colored_polygon([base+Vector2(-16,0),tip,base+Vector2(17,0)],Color("ff5935"))
	draw_colored_polygon([base+Vector2(-8,0),base.lerp(tip,0.65),base+Vector2(8,0)],GOLD)

func _diamond(p: Vector2,r: float,c: Color,fill: bool):
	var pts := PackedVector2Array([p+Vector2.UP*r,p+Vector2.RIGHT*r*0.76,p+Vector2.DOWN*r,p+Vector2.LEFT*r*0.76,p+Vector2.UP*r])
	if fill:
		draw_colored_polygon(pts,c)
	else:
		draw_polyline(pts,c,2,true)

func _chevron(p: Vector2,a: float,c: Color):
	draw_polyline([p+Vector2(-9,-10).rotated(a),p+Vector2(2,0).rotated(a),p+Vector2(-9,10).rotated(a)],c,4,true)


func _draw():
	if reading or epilogue: return
	if not duel:
		for v in [Vector2(26,MAPS[room][0][1]),END[room]+Vector2(118,0)]:
			draw_texture_rect(TREE,Rect2(v-Vector2(218,337),Vector2(398,370)),false,Color("a9c5ca"))
		var start:=Vector2(0,MAPS[room][0][1])
		draw_texture_rect(NEST,Rect2(start+Vector2(0,-42),Vector2(213,70)),false)
		_encounter()
		_lamp(MARK[room],checkpoint)
		if lesson_time>0 and lesson_time<0.92:
			var u:=lesson_time/0.92
			for i in 5:
				var pos:=player.position-Vector2(0,38)+Vector2.from_angle(i*TAU/12+u*1.6)*sqrt(u)*104
				draw_texture_rect(LEAF,Rect2(pos-Vector2(20,14),Vector2(40,28)),false,Color(1.0,1.3,1.1,1-u))
		if not learned:
			var at:Vector2=LESSON[room]+Vector2(0,-58+sin(clock*3)*6)
			draw_texture_rect(sky.aura,Rect2(at-Vector2.ONE*94,Vector2.ONE*188),false,Color("64ffe4"))
			draw_texture_rect(LEAF,Rect2(at-Vector2(55,39),Vector2(110,78)),false,Color(0.7,1.8,1.5))
			draw_arc(at,51,clock,clock+4.4,64,ICE,2,true)
		if room<4: _gate(END[room])
		for gem in gems:
			var at:Vector2=gem+Vector2(0,4*sin(clock*3))
			_diamond(at,24,ICE,gems[gem]==0)
			if gems[gem]==0:
				_diamond(at,14,INK,true)
				_diamond(at,8,Color.WHITE,true)
				draw_circle(at,38,Color("8effee33"))
		if not collected[room]:
			var at:Vector2=PRIZES[room]+Vector2(0,6*sin(clock*3))
			draw_circle(at,34,Color("18244caa"))
			draw_arc(at,34,clock,clock+5.4,48,GOLD,2,true)
			draw_texture_rect(LEAF,Rect2(at-Vector2(33,23),Vector2(66,46)),false)
		for j in 3:
			var r=MAPS[room][j+1]
			var x:float=r[0]+r[2]*0.55
			if r[3]>28: continue
			for i in 8:
				var pos:=Vector2(x+i*10, r[1]+13)
				draw_line(pos,pos+Vector2(0,925),Color("8debee25"),8)
				for k in 4:
					var f:=pos+Vector2(0,fmod(clock*292+157*k+i*31,628))
					draw_line(f,f+Vector2(0,31),Color("a5eaf149"),2,true)
	for j in 24:
		var v:=Vector2(fposmod(j*83-clock*15,3100),fposmod(j*187-clock*11,1050))
		draw_circle(v,2+sin(clock*3+j),Color("ffe994aa"))
	for s in sparks:
		draw_circle(s[0],s[2]*9,s[3])

func _lamp(base:Vector2,lit:bool):
	var center:=base-Vector2(0,83)
	draw_line(base,center,INK,7)
	draw_line(base,center,GOLD,2)
	draw_circle(center,23,INK)
	_diamond(center,25,GOLD,false)
	_diamond(center,15,GOLD if lit else ICE,true)
	if lit: draw_texture_rect(sky.aura,Rect2(center-Vector2.ONE*72,Vector2.ONE*144),false)

func _gate(base:Vector2):
	var c:=base-Vector2(0,116)
	for k in [74,66,54]:
		var color:Color=Color("113450") if k==74 else (GOLD if k==66 else INK)
		draw_circle(c,k,color,true,-1,true)
		draw_rect(Rect2(c-Vector2(k,0),Vector2(2*k,116)),color)
	for i in range(-2,3):
		_diamond(c+Vector2(30*i,-82+abs(i)*10),12,GOLD,true)
	for side in [-1,1]:
		var p:=base+Vector2(side*70,0)
		draw_line(p,p-Vector2(0,128),Color("218483"),18)
		for j in [8,17,99,110,121]:
			draw_line(p+Vector2(-16,-j),p+Vector2(16,-j),GOLD,4)
	draw_texture_rect(sky.aura,Rect2(c-Vector2(73,24),Vector2(146,146)),false,Color("82ffec"))
	_chevron(c+Vector2(sin(clock*4)*6,43),0,GOLD)

func _encounter():
	if room==2 and not demon_used:
		Creatures.paint(self,{"kind":"div","pos":Vector2(1284,382),"dir":-1.0,"state":"warn" if caught else "hunt","flash":0.0,"timer":0.1,"hp":26,"max":26},clock)
		for j in 7:
			draw_arc(Vector2(1240,390-j*14),29+5*j,clock*5+j,clock*5+j+4,30,Color("dfbdffb3"),2,true)
	elif room==3:
		var state:="hunt" if phase<1.6 or phase>3.42 else ("warn" if phase<2.3 else "rush")
		Creatures.paint(self,{"kind":"dragon","pos":Vector2(2138,449),"dir":-1.0,"state":state,"flash":0.0,"timer":0.1,"hp":48,"max":48},clock)
		if phase<1.6:
			for i in 13:
				_chevron(Vector2(1350+fmod(clock*315+i*67,674),542+i%3*17),0,ICE)
		elif phase<2.3:
			draw_dashed_line(Vector2(1400,580),Vector2(2044,580),PINK,5)
			draw_dashed_line(Vector2(2044,580),Vector2(2070,469),PINK,4)
		elif phase<3.42:
			for k in 8:
				_fire(Vector2(2070-k*28,468+k*13),28)
			for i in 15:
				_fire(Vector2(1420+i*43,620),58)
	elif room==4:
		var c:Vector2=END[room]-Vector2(0,47)
		draw_texture_rect(sky.aura,Rect2(c-Vector2.ONE*127,Vector2.ONE*254),false)
		_fire(c+Vector2(0,47),72)
		draw_colored_polygon([c+Vector2(-47,47),c+Vector2(47,47),c+Vector2(41,68),c+Vector2(-41,68)],Color("80533a"))
		draw_colored_polygon([c+Vector2(-51,47),c+Vector2(51,47),c+Vector2(42,57),c+Vector2(-42,57)],GOLD)
		draw_line(c+Vector2(-35,62),c+Vector2(-42,81),Color("73513d"),7,true)
		draw_line(c+Vector2(35,62),c+Vector2(42,81),Color("73513d"),7,true)
		draw_circle(c+Vector2(0,50),13,Color("ffc36e"))
		_diamond(c+Vector2(0,50),8,INK,true)

func _label(words:String,center:Vector2,size:int,color:Color):
	var face:=display_font if size>=27 else font
	var w:=face.get_string_size(words,HORIZONTAL_ALIGNMENT_LEFT,-1,size).x
	hud.draw_string(face,(center+Vector2(-w/2,(face.get_ascent(size)-face.get_descent(size))*0.5)).round(),words,HORIZONTAL_ALIGNMENT_LEFT,-1,size,color)

func _panel(rect:Rect2):
	if panel_cache==null:
		panel_cache=StyleBoxFlat.new()
		panel_cache.bg_color=Color("0b1c34f5")
		panel_cache.set_corner_radius_all(10)
		panel_cache.set_border_width_all(1)
		panel_cache.border_color=Color("dbae71b0")
	hud.draw_style_box(panel_cache,rect)
	if rect.size.y>110:
		hud.draw_rect(rect.grow(-8),Color("70b9ae66"),false,1)
		for x in [rect.position.x+9,rect.end.x-9]:
			for y in [rect.position.y+9,rect.end.y-9]:
				_star(Vector2(x,y),9)

func _star(at:Vector2,r:float):
	var points:=PackedVector2Array()
	for i in 16:
		points.append(at+Vector2.from_angle(i*PI/8)*r*(0.62 if i%2 else 1.0))
	hud.draw_colored_polygon(points,GOLD)
	hud.draw_circle(at,r*0.36,INK)

func _rule(at:Vector2,r:float):
	for side in [-1,1]:
		hud.draw_line(at+Vector2(side*21,0),at+Vector2(side*r,0),Color("d3b075aa"),1)
	_star(at,12)

func _hud():
	if duel:
		duel.overlay()
		return
	if book:
		hud.draw_rect(Rect2(0,0,1280,720),Color("09142dcc"))
		_panel(Rect2(206,83,868,556))
		_panel(Rect2(423,548,434,62))
		_label("از شاهنامه تا بازی",Vector2(640,153),38,GOLD)
		_rule(Vector2(640,206),251)
		var words=[
			"در شاهنامه، سیمرغ زال را در البرز بزرگ می‌کند و پَری به او می‌دهد.",
			"رستم پسر زال است. او با زیرکی از دست اکوان دیو می‌گریزد.",
			"اژدهای آتشین از داستان هفت‌خان اسفندیار است.",
			"خواب‌ها، نبردهای زال و پرش‌های جادویی را برای بازی ساخته‌ایم.",
			["کنام یعنی خانهٔ جانور. کنام سیمرغ کجا بود؟","سیمرغ زال را مانند جوجه‌های خودش پرورش داد.","واژگونه یعنی برعکس. رستم چطور دیو را فریب داد؟","کام یعنی دهان. آتش از کجای اژدها بیرون می‌آمد؟","نشیم یعنی آشیانه. چرا زال دلش نمی‌خواست برود؟"][room]]
		_label("واژه‌های شاهنامه",Vector2(640,461),19,ICE)
		for j in words.size(): _label(words[j],Vector2(640,244+51*j+(54 if j==4 else 0)),23,Color.WHITE)
		_label("بازگشت به بازی   •   Esc",Vector2(640,579),22,ICE)
		return
	if reading or epilogue:
		var lines:Array=STORY[room]
		if epilogue:
			lines=["سیمرغ زال را نزد سام برد. سام از پسرش خواست او را ببخشد.","سال‌ها بعد، هنگام زاده شدن رستم، زال پر را در آتش انداخت.","سیمرغ به وعده‌اش وفا کرد و به یاری زال آمد.","به من ای پسر گفت دل نرم کن","گذشته مکن یاد و دل گرم کن"]
		_panel(Rect2(632,53,602,610))
		_label("شاهنامهٔ فردوسی   /   داستان زال" if room==0 else ("پایان داستان" if epilogue else "بخش "+NUM[room]),Vector2(933,115),20,ICE)
		_label("زال و سیمرغ" if room==0 else ("بازگشت زال" if epilogue else TITLES[room]),Vector2(933,177),48,GOLD)
		_rule(Vector2(933,231),179)
		for i in 3: _label(lines[i],Vector2(933,277+40*i),21,Color("f9f4e3"))
		_label("سام به زال" if epilogue else VOICES[room],Vector2(933,414),18,ICE)
		for i in 2: _label(lines[3+i],Vector2(933,460+i*40),27,GOLD)
		_panel(Rect2(785,554,296,57))
		_label("از نو   •   R" if epilogue else ("شروع ماجرا" if room==0 else "ادامهٔ ماجرا"),Vector2(933,581),23,ICE)
		_label("کلیک کن یا کلید ورود را بزن" if not epilogue else "پرهای پیدا شده   •   "+"۰۱۲۳۴۵"[collected.count(true)]+" از پنج",Vector2(933,634),16,Color("c4d6db"))
		_panel(Rect2(70,605,500,49))
		_label("دفتر شاهنامه   Tab     •     رفتن به نبرد   F" if room==0 else "دفتر شاهنامه   Tab",Vector2(320,629),19,GOLD)
		return
	if done: return
	_panel(Rect2(1011,24,239,49))
	_label(TITLES[room],Vector2(1129,48),21,GOLD)
	_panel(Rect2(28,24,210,49))
	hud.draw_texture_rect(LEAF,Rect2(39,30,51,36),false)
	_label("۰۱۲۳۴۵"[collected.count(true)]+" از ۵    •    Esc",Vector2(158,48),18,Color.WHITE)
	var x:=player.position.x
	var tip:=""
	if not learned: tip="به سوی پَر درخشان برو"
	elif room==0:
		if x<440: tip="با کلیدهای جهت‌نما حرکت کن. برای پریدن، کلید فاصله را بزن."
		elif x<1040: tip="فاصله را نگه دار تا آرام فرود بیایی."
		elif x>2160: tip="از دروازه بگذر تا وارد نبرد شوی."
	elif room==1:
		if x<1080: tip="نزدیک اوج پرش، فاصله را رها کن و دوباره بزن."
	elif room==2:
		if caught: tip="اکوان برعکس عمل می‌کند! برای رفتن به راست، کلید چپ را بزن."
		elif x<670 or x>1880: tip="به دیوار بپر. دوباره فاصله را بزن و در هوا به‌سمت دیوار برگرد و بپر."
		elif not demon_used: tip="اکوان از زال می‌پرسد «به کدام سو پرتابت کنم؟»"
	elif room==3:
		if x<1230: tip="در هوا جهت را نگه دار و X را بزن. لوزی سبز به تو یک جهش دیگر می‌دهد."
		elif x<2040: tip="حواست به دَم اژدها باشد. برای گذشتن از آتش بپر." if phase<3.42 else "حالا بگذر!"
	elif room==4:
		if player.position.distance_to(END[room])<105:
			_panel(Rect2(365,91,550,107))
			_label("بر آتش برافگن یکی پرّ من",Vector2(640,123),26,GOLD)
			_label("ببینی هم اندر زمان فرّ من",Vector2(640,167),26,GOLD)
			tip="کنار آتشدان، E را بزن تا سیمرغ را صدا بزنی."
		else: tip="سال‌ها بعد، هنگام تولد رستم، پَر را به آتشدان برسان."
	if banner>0:
		_panel(Rect2(388,26,504,49))
		_label(notice,Vector2(640,50),20,ICE)
	if tip!="":
		var width:=font.get_string_size(tip,HORIZONTAL_ALIGNMENT_LEFT,-1,20).x+70
		_panel(Rect2(640-width/2,638,width,50))
		_label(tip,Vector2(640,663),20,Color.WHITE)
	if fade>0: hud.draw_rect(Rect2(0,0,1280,720),Color(0.05,0.07,0.18,fade))
	if paused:
		hud.draw_rect(Rect2(0,0,1280,720),Color("0b112db2"))
		_panel(Rect2(290,105,700,555))
		_label("درنگ در البرز",Vector2(640,162),36,GOLD)
		_rule(Vector2(640,204),184)
		for i in range(player.chapter+1):
			_label(["کلیدهای جهت‌نما برای حرکت و فاصله برای پرش","دوباره در هوا فاصله را بزن تا بالاتر بپری.","برای پریدن از دیوار، کنار آن فاصله را بزن.","جهت جهش را بگیر و کلید X را بزن.","کلید E کنار آتشدان برای فراخواندن سیمرغ"][i],Vector2(640,246+i*34),20,Color.WHITE)
		for item in [["بازگشت به بازی",470,420],["دفتر شاهنامه",470,487],["بازگشت به فانوس",470,554]]:
			_panel(Rect2(item[1],item[2],340,58))
			_label(item[0],Vector2(640,item[2]+29),21,ICE)
		_label("Esc برای ادامه",Vector2(640,636),17,Color("c4d6db"))
