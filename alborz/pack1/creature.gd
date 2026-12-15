extends Node2D

const KIN = preload("painted/kin.png")
const IBEX_RUN = preload("painted/ibex.png")
const CALLS = ["boar","moth","frog","spider","roller","snort"]
var heard = 0.0
const PASS = preload("painted/pass.png")
const MILL = preload("painted/mill.png")
const BOAR = 0
const MOTH = 1
const FROG = 2
const SPIDER = 3
const ROLLER = 4
const IBEX = 5
const WIDTH = [110,95,89,76,98,174]
const HEIGHT = [35,120,31,177,30,70]
var kind: int
var start: Vector2
var travel: float
var key: String
var life: int
var state = "rest"
var timer = 0.0
var frame = 0
var facing = -1
var target: Vector2
var origin: Vector2
var shot = Vector2.ZERO
var speed = 0.0
var hit_id = -1
var flash = 0.0
var active = false
var beat = 0.0

func setup(g, x, y, w, species):
	kind = species
	if kind==ROLLER:
		material = ShaderMaterial.new()
		material.shader = preload("paper_key.gdshader")
	start = Vector2(x,y)
	travel = w
	key = "calm_"+str(int(x))
	life = [2,1,2,1,2,3][kind]
	position = start+Vector2(w*0.7,-HEIGHT[kind])
	z_index = 4
	texture_filter = TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	if g.flags.has(key):
		state = "free"
		visible = kind==IBEX
		frame = 6
		if kind==IBEX: free_material()

func free_material():
	material = ShaderMaterial.new()
	material.shader = preload("paper_key.gdshader")

func reset_encounter():
	heard = 0.0
	if state=="free": return
	position = start+Vector2(travel*0.7,-HEIGHT[kind])
	speed = 0.0
	change("rest")
	frame = 0
	queue_redraw()

func change(next):
	state = next
	timer = 0.0
	origin = position
	active = false

func stagger(g, amount):
	g.player.gain()
	flash = 0.14
	life = maxi(0,life-amount)
	if life<=0:
		change("free")
		speed = 0
		g.flags[key] = true
		if kind==IBEX:
			free_material()
			frame = 4
			g.sound("ibex",0.6,1.15)
			g.flags.guardian = true
			g.story.start("free")
			g.music.play_track("cutscene")
		elif kind==SPIDER:
			g.unlock("silk")
		elif kind==MOTH:
			g.unlock("pollen")
		g.record()
	else:
		change("recover")

func listen(x):
	heard = x
	if state=="warn": aim_at_bell()

func aim_at_bell():
	facing = 1 if heard>position.x else -1
	target = Vector2(heard-facing*26,position.y)
	heard = 0.0
	# Preserve a readable windup even if the player changes the target late.
	timer = minf(timer,0.44)

func charge(g):
	var p = g.player.position
	facing = 1 if p.x>position.x else -1
	target = Vector2(clampf(p.x,start.x,start.x+travel),start.y-20)
	if kind in [BOAR,IBEX,ROLLER]:
		target = Vector2(start.x+(travel if facing==1 else 0),position.y)
	if kind==SPIDER: target = Vector2(position.x,start.y-20)
	change("warn")
	if kind==IBEX and heard!=0: aim_at_bell()
	g.sound(CALLS[kind],0.84)

func step(g,dt):
	var z = g.player
	timer += dt
	beat += dt
	flash -= dt
	if state=="free":
		if kind==IBEX:
			if timer>0.68 and frame==6: return
			frame = 4 if timer<0.35 else 5 if timer<0.68 else 6
			facing = 1
		else:
			if not visible: return
			position.y -= dt*48
			modulate.a = maxf(0,1-timer*2)
			visible = timer<0.5
		queue_redraw()
		return
	var diff = z.position-position
	var dist = diff.length()
	if dist<340 or state=="rush": g.danger_left = 3.2
	match state:
		"rest":
			frame = 0
			if kind==MOTH:
				frame = [0,1,2,3,2,1][int(beat*12)%6]
				position.y = start.y-HEIGHT[kind]+sin(beat*4)*17
			if kind==IBEX and (not g.flags.has("read_ibex") or g.goal()!="guardian"): return
			if kind==BOAR and absf(diff.y)>203: return
			if (dist<(490 if kind==IBEX else 385) or heard!=0) and timer>0.38:
				if kind!=SPIDER or absf(diff.x)<112: charge(g)
		"warn":
			var delay = 0.96 if kind==IBEX else 0.77
			frame = 2 if kind==MOTH or (kind==FROG and timer>0.38) else 1
			if timer>=delay:
				change("rush")
				if kind==FROG:
					shot = position
					speed = facing*295
				if kind==IBEX: g.sound("ibex",0.73)
				elif kind==MOTH: g.sound("wing",0.55)
		"rush":
			frame = 3 if kind==FROG else 0 if kind==MOTH else 2
			active = kind!=FROG
			var length = [0.72,0.42,0.45,0.29,0.7,0.95][kind]
			if kind==IBEX: length -= (3-life)*0.09
			position = origin.lerp(target,minf(timer/length,1.0)) if kind!=FROG else origin
			if timer>=length:
				if kind==BOAR and start.x>7600:
					g.flags.brace = true
					if g.flags.has("filled"): g.mill.stop_drain(g)
				if kind==IBEX: g.sound("hoof",1.0,0.76)
				change("recover")
		"recover":
			frame = 3 if kind!=FROG else 0
			if kind in [MOTH,SPIDER]:
				position.y = lerpf(origin.y,start.y-HEIGHT[kind],smoothstep(0.35,1,timer))
			if timer>1.16: change("rest")
	if speed!=0:
		shot.x += speed*dt
		if absf(shot.x-start.x)>800: speed = 0
		elif shot.distance_to(z.position)<39:
			if z.parry>0 and z.guard and z.facing*speed<0:
				speed *= -1.6
				z.gain()
				if g.id==0 and g.flags.has("filled"): g.mill.stop_drain(g)
			elif not (z.guard and z.facing*speed<0):
				speed = 0
				g.damage()
			else: speed = 0
		elif absf(speed)>320 and shot.distance_to(position)<46:
			speed = 0
			stagger(g,1)
	if state=="free": return
	if kind==IBEX:
		match state:
			"rest": frame = 1 if fmod(beat,3.0)<0.6 or heard!=0 else 0
			"warn": frame = [1,2,1,2,3][mini(4,int(timer*5.7))]
			"rush": frame = 4+int(timer*17)%8
			"recover": frame = 12 if timer<0.09 else 13 if timer<0.19 else 14 if timer<0.95 else 15
	if kind in [BOAR,IBEX] and state=="rush" and int(timer*5)!=int((timer-dt)*5):
		g.sound("hoof",0.56,1.2 if kind==BOAR else 1.0)
	if z.swing!=hit_id and z.hits(position,40 if kind==IBEX else 23):
		hit_id = z.swing
		if z.aim.y>0:
			z.velocity.y = -785
			z.air = true
			z.charged = true
		if kind==IBEX:
			if state=="recover" and timer>0.12:
				stagger(g,1)
				if life>0: change("rest")
			else: g.announce("وقتی زانو زد، با J گره رو باز کن")
		elif kind==ROLLER and state!="recover" and not z.powerful:
			z.gain()
		else: stagger(g,2 if z.powerful or z.combo else 1)
	if active and position.distance_to(z.position-Vector2(0,10))<(71 if kind==IBEX else 44):
		if z.guard and z.facing*(position.x-z.position.x)>=-4:
			if z.parry>0:
				if kind==IBEX:
					change("recover")
					z.gain()
				else: stagger(g,1)
			elif kind!=IBEX: change("recover")
			else: g.damage()
		else: g.damage()
	queue_redraw()

func _draw():
	if kind==SPIDER:
		draw_line(Vector2(4483,-476)-position,Vector2(0,-27),Color("e9debb"),1.8,true)
	if speed!=0:
		var orb = shot-position
		draw_circle(orb,14,Color("ffd589"))
		draw_arc(orb,20,0,TAU,24,Color("fff3bc"),2,true)
	if state=="warn":
		var delta = target-position
		if kind==FROG: delta = Vector2(facing*335,0)
		var pulse = 0.53+sin(timer*19)*0.28
		for i in 12:
			draw_circle(delta*i/12.0,2.4,Color(Color("ffb454"),pulse))
		draw_arc(delta,18,0,TAU,24,Color("ffd89b"),2,true)
	var bound = kind==IBEX and state!="free"
	var atlas = IBEX_RUN if bound else PASS if kind>=ROLLER else KIN
	var cell = atlas.get_width()/4.0
	var row = kind if kind<4 else 2 if kind==ROLLER else frame/4
	var src = Rect2(floorf((frame%4)*cell),floorf(row*cell),floorf(cell),floorf(cell))
	var w = WIDTH[kind]
	draw_set_transform(Vector2.ZERO,beat*9 if kind==ROLLER and active else 0,Vector2(-facing,1))
	var box = Rect2(-w*0.5,-w*0.5,w,w)
	if bound:
		var hoof = [302,302,302,302,274,279,279,279,264,264,264,264,276,276,276,276][frame]
		box.position.y = HEIGHT[kind]-hoof*w/cell
	draw_texture_rect_region(atlas,box,src,Color(1.7,1.7,1.3) if flash>0 else Color.WHITE)
	draw_set_transform(Vector2.ZERO)
	if kind==IBEX and state!="free":
		for i in life:
			draw_texture_rect_region(MILL,Rect2((i-life*0.5)*29,-111,29,30),Rect2(856,432,386,384))
		if state=="recover":
			draw_arc(Vector2(0,-35),36,0,TAU,32,Color("ffde89"),2,true)
