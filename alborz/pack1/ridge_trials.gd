extends RefCounted

const ART = preload("painted/ridge.png")
const POST = Rect2(480,801,313,412)
const WHEEL = Rect2(433,393,394,394)
const PLANK = Rect2(844,527,421,152)
const BELLS = [Vector2(4291,-555),Vector2(4460,-555),Vector2(15566,-24),Vector2(16231,-24)]
const PATTERN = [0,1,0]
const TRACKS = [
	[Vector2(11146,-175),Vector2(0,77),2.65],
	[Vector2(11414,-289),Vector2(0,96),3.1],
	[Vector2(11803,-306),Vector2(48,76),2.9],
	[Vector2(12216,-354),Vector2(0,108),3.2]]
var ibex
var wheels = []
var planks = []
var ages = [5.0,5.0,5.0,5.0]
var swings = [-1,-1,-1,-1]
var progress = 0
var cue = -1
var delay = 0.0
var nearby = false
var dropping = false
var fruit_speed = 0.0
var phase = 0.0
var retry_point = Vector2.ZERO
var secret_run = false

func build(g):
	g.land(3385,-674,181,24)
	g.landmark("juniper",3460,-674,186)
	g.prop("page",3495,-674)
	crumble(g,3950,-553,122,0.52)
	crumble(g,3664,-620,108,0.42)
	for track in TRACKS: wheels.append(track[0])

func crumble(g,x,y,w,grace):
	var body = g.land(x,y,w,24,true)
	body.get_child(1).hide()
	planks.append({"body":body,"origin":Vector2(x,y),"width":w,"grace":grace,"age":-1.0})

func restore(g):
	retry_point = Vector2.ZERO
	secret_run = false
	for plank in planks: reset_plank(plank)
	ages.fill(5.0)
	progress = 0
	cue = -1
	nearby = false
	dropping = g.flags.has("berry2")
	fruit_speed = 0.0
	g.props.berry2.y = 12 if dropping else -102
	g.props.page.y = -674
	phase = 0.0

func reset_plank(plank):
	plank.age = -1.0
	plank.body.position = plank.origin
	plank.body.collision_layer = 1
	plank.body.show()

func step_planks(g,dt):
	var z = g.player
	for plank in planks:
		var b = plank.body
		var feet = z.position+Vector2(0,16)-plank.origin
		if plank.age<0:
			if not z.is_on_floor() or absf(feet.y)>3 or feet.x < -12 or feet.x>plank.width+12: continue
			plank.age = 0.0
			g.sound("crack",0.76)
		plank.age += dt
		var t = plank.age-plank.grace
		if t<=0: continue
		if t<0.44:
			b.position.y = plank.origin.y+900*t*t
		elif t<1.6:
			b.collision_layer = 0
			b.hide()
		elif absf(feet.y)>38 or feet.x < -16 or feet.x>plank.width+16:
			reset_plank(plank)

func ring(g,i):
	ages[i] = 0.0
	g.sound("bell_low" if i%2==0 else "bell_high")
	if i>=2 and not g.flags.has("guardian") and g.flags.has("read_ibex") and g.goal()=="guardian":
		ibex.listen(BELLS[i].x)

func tick(g,dt):
	var z = g.player
	# These room starts last for a single visit. Only lanterns write a save.
	var p = z.position
	if z.is_on_floor():
		if p.x>4260 and p.x<4500 and absf(p.y+506)<4 and g.flags.has("echo") and not g.flags.has("page"):
			secret_run = true
			retry_point = Vector2(4375,-490)
		if p.x>10810 and p.x<11050 and absf(p.y+78)<4:
			retry_point = Vector2(10900,-62)
		if p.x>11498 and p.x<11676 and absf(p.y+204)<4:
			retry_point = Vector2(11583,-188)
		if p.x>15515 and p.x<16231 and absf(p.y-42)<4 and g.goal()=="guardian":
			retry_point = Vector2(15646,58)
	if secret_run and (p.x>4570 or g.flags.has("page")):
		secret_run = false
		retry_point = Vector2.ZERO
	if retry_point.x>10500 and retry_point.x<12000 and (p.x<10600 or p.x>12380): retry_point = Vector2.ZERO
	if retry_point.x>15000 and (p.x<15430 or g.flags.has("guardian")): retry_point = Vector2.ZERO
	step_planks(g,dt)
	if not g.flags.has("berry2") and z.position.distance_to(Vector2(4135,-44))<228: dropping = true
	if dropping and g.props.berry2.y<12:
		fruit_speed += dt*890
		g.props.berry2.y = minf(12,g.props.berry2.y+fruit_speed*dt)
	if g.flags.has("echo") and g.props.page.y < -674: g.props.page.y = minf(-674,g.props.page.y+dt*150)
	var close = z.position.distance_to(Vector2(4375,-510))<161 and not g.flags.has("echo") and not g.flags.has("page")
	if close and (not nearby or Input.is_action_just_pressed("use")):
		cue = 0
		progress = 0
		delay = 0.24
	nearby = close
	if not nearby: cue = -1
	if cue>=0:
		delay -= dt
		if delay<=0:
			ring(g,PATTERN[cue])
			cue += 1
			delay = 0.57
			if cue==PATTERN.size(): cue = -1
	for i in BELLS.size():
		ages[i] += dt
		if swings[i]==z.swing or not z.hits(BELLS[i],26): continue
		swings[i] = z.swing
		ring(g,i)
		if i>=2 or not nearby: continue
		cue = -1
		if i==PATTERN[progress]:
			progress += 1
			if progress==PATTERN.size():
				g.flags.echo = true
				g.props.page.y = -829
				g.announce("برگ افتاد روی شاخه‌ی سمت چپ!")
				g.record()
				nearby = false
		else:
			progress = 0
			cue = 0
			delay = 0.65
			g.announce("یه بار دیگه گوش کن",247)
	# Reset phase on each retry so the same inputs always give the same crossing.
	if z.position.x>10480 and z.position.x<12430:
		phase += dt
		for i in TRACKS.size():
			var track = TRACKS[i]
			wheels[i] = track[0]+track[1]*sin(phase*TAU/track[2]+i*1.6)

func missed_secret(z):
	return secret_run and z.position.y > -338 and z.position.x<4200

func collides(z):
	if z.dash>0 or z.roll>0 or z.immune>0: return false
	var body = Rect2(z.position-Vector2(11,33),Vector2(22,45))
	for center in wheels:
		if center.distance_squared_to(center.clamp(body.position,body.end))<36*36: return true
	return false

func hint(g):
	if nearby and g.cfg.hints:
		g.tip = "ترتیب زنگ‌ها رو با J تکرار کن   •   پخش دوباره با E"
	elif g.flags.has("echo") and not g.flags.has("page") and g.player.position.y < -455 and g.player.position.x<4500 and g.cfg.hints:
		g.tip = "بپر سمت چپ! چوب‌های ترک‌خورده می‌افتن"

func draw(c,g):
	var x = g.camera.position.x
	if absf(x-4135)<840 and not g.flags.has("berry2"):
		c.draw_texture_rect_region(ART,Rect2(4037,-185,122,201),POST)
	for plank in planks:
		if not plank.body.visible or absf(x-plank.origin.x)>950: continue
		var top = plank.body.position-Vector2(4,4)
		var stress = maxf(0,plank.age/plank.grace)
		if not g.cfg.reduced: top.x += sin(stress*35)*minf(stress,1)*3
		var tint = Color.WHITE.lerp(Color("ff9164"),minf(stress,1))
		tint.a = 1.0-smoothstep(0.18,0.44,plank.age-plank.grace)
		c.draw_texture_rect_region(ART,Rect2(top,Vector2(plank.width+8,48)),PLANK,tint)
	for i in BELLS.size():
		var p = BELLS[i]
		if absf(x-p.x)>800: continue
		var d = 1 if i%2==0 else -1
		var pivot = p-Vector2(0,49)
		var color = c.GOLD if d==1 else c.JADE
		c.draw_set_transform(pivot,0,Vector2(d,1))
		c.draw_texture_rect_region(ART,Rect2(-71,-16,83,139 if i<2 else 157),POST)
		var angle = 0.0 if g.cfg.reduced else d*0.68*sin(ages[i]*16)*exp(-3.1*ages[i])
		c.draw_set_transform(pivot,angle)
		g.mill.art(c,3,Rect2(-23,0,46,80),Color.WHITE.lerp(color,0.32))
		c.draw_set_transform(Vector2.ZERO)
		if ages[i]<0.82:
			var u = ages[i]/0.82
			c.glow(p,color,64*(1-u))
			c.draw_arc(p,30+45*u,0,TAU,36,Color(color,1-u),3,true)
	if nearby:
		for i in PATTERN.size():
			var p = Vector2(4348+i*26,-626)
			c.rhomb(p,9,c.INK)
			c.rhomb(p,6,c.WHITE if i<progress else c.GOLD if PATTERN[i]==0 else c.JADE)
	for i in wheels.size():
		var p = wheels[i]
		if absf(x-p.x)>805: continue
		var track = TRACKS[i]
		for j in 13:
			c.draw_circle(track[0]+track[1]*(j/6.0-1),2.2,Color("ffe5b5bc"))
		c.draw_set_transform(p,(1 if i%2==0 else -1)*phase*(1.3 if g.cfg.reduced else 3.3))
		c.draw_texture_rect_region(ART,Rect2(-45,-45,90,90),WHEEL)
		c.draw_set_transform(Vector2.ZERO)
