extends RefCounted

const ART = preload("painted/mill.png")
const LOG = preload("log.png")
const SLICES = [
	Rect2(19,5,422,403),Rect2(484,56,310,336),Rect2(901,6,270,398),
	Rect2(97,420,236,409),Rect2(433,418,391,405),Rect2(857,424,393,403),
	Rect2(31,853,355,381),Rect2(424,859,382,365),Rect2(835,850,415,391)]
var trials = preload("ridge_trials.gd").new()
var cone_x = 1750.0
var roll_to = 1750.0
var swing = -1
var basin
var height = 615.0
var wheel = 0.0
var log_x = 7996.0
var lift = 0.0

func restore(g):
	trials.restore(g)
	roll_to = 1972.0 if g.flags.has("cone") else 1750.0
	cone_x = roll_to
	height = 525.0 if g.flags.has("filled") else 615.0
	log_x = 8072.0 if g.flags.has("blocked") else 7996.0
	lift = 1.0 if g.flags.has("cone") else 0.0
	basin.position.y = height
	g.pools[0].position.y = height

func use_wheel(g):
	if not g.flags.has("filled"):
		g.flags.filled = true
		g.announce("حالا با J کنده رو هل بده سمت دریچه")
		if g.flags.has("brace"): stop_drain(g)
	elif not g.flags.has("blocked"):
		g.flags.erase("filled")
		g.announce("آب خالی شد! دوباره حوض رو پر کن",294)
	else:
		g.unlock("water")
		g.announce("چرخ راه افتاد! از روی کنده بپر روی گل")
	g.record()

func stop_drain(g):
	if not g.flags.has("filled") or g.flags.has("blocked"): return
	g.flags.blocked = true
	g.announce("دریچه بسته شد! حالا دوباره E رو بزن")
	g.record()

func tick(g,dt):
	trials.tick(g,dt)
	var z = g.player
	if g.flags.has("cone"): lift = move_toward(lift,1.0,dt*2)
	if not g.flags.has("cone"):
		if z.swing!=swing and z.hits(Vector2(cone_x,407),22) and z.aim.x!=0:
			swing = z.swing
			roll_to = clampf(roll_to+z.aim.x*117,1665,1972)
			g._chime(392)
		cone_x = move_toward(cone_x,roll_to,dt*320)
		if cone_x>=1972:
			g.unlock("cone")
			g.record()
			g.announce("سبد سنگین شد و شاخه بالا آمد")
	if absf(z.position.x-8050)<1900:
		height = move_toward(height,525 if g.flags.has("filled") else 615,dt*146)
		basin.position.y = height
		g.pools[0].position.y = height
		if g.flags.has("filled") and not g.flags.has("blocked"):
			if height<=545 and z.hits(Vector2(7996,353),22) and z.aim.x>0: stop_drain(g)
		log_x = move_toward(log_x,8072 if g.flags.has("blocked") else 7996,dt*156)
		if g.flags.has("water"): wheel += dt*0.68
	for flower in g.blooms:
		if flower[2]>0 and flower[0].visible:
			var u = clampf((g.elapsed-flower[2])/0.36,0,1)
			flower[0].position.y = flower[4]+sin(u*TAU)*9*(1-u)

static func art(canvas,i,box,tint=Color.WHITE):
	canvas.draw_texture_rect_region(ART,box,SLICES[i],tint)

func draw(canvas,g):
	var x = g.camera.position.x
	trials.draw(canvas,g)
	if absf(x-1810)<1120:
		var b = 23*lift
		canvas.draw_texture_rect_region(trials.ART,Rect2(1990,260,175,177),trials.POST)
		var pin = Vector2(2130,285)
		var suspended = 342+109*(1-lift)
		if not g.flags.has("cone"):
			canvas.draw_texture_rect_region(LOG,Rect2(2068,445,157,31),Rect2(34,228,2112,310))
		canvas.draw_line(Vector2(1972,333+b),pin,Color("6d4325"),3,true)
		canvas.draw_line(pin,Vector2(2150,suspended),Color("6d4325"),3,true)
		canvas.draw_texture_rect_region(trials.ART,Rect2(2111,266,38,38),Rect2(865,834,353,349))
		art(canvas,2,Rect2(1940,326+b,64,92))
		canvas.draw_set_transform(Vector2(cone_x,406+b*0.25),cone_x/24-73)
		art(canvas,1,Rect2(-27,-27,54,54))
		canvas.draw_set_transform(Vector2.ZERO)
	if absf(x-7950)<1270:
		art(canvas,4,Rect2(8008,379,142,146))
		if not g.flags.has("brace"):
			canvas.draw_line(Vector2(8100,24),Vector2(8113,144),Color("74482b"),3,true)
			canvas.draw_line(Vector2(7877,24),Vector2(7894,144),Color("74482b"),3,true)
			canvas.draw_texture_rect_region(LOG,Rect2(7860,126,287,42),Rect2(34,228,2112,310))
		if g.flags.has("filled"):
			var rise = 0 if g.flags.has("blocked") else (height-525)*1.6
			canvas.draw_texture_rect_region(LOG,Rect2(log_x-52,353+rise+(132 if g.flags.has("blocked") else 0),109,23),Rect2(34,228,2112,310))
		if g.flags.has("blocked"): canvas.glow(Vector2(8070,492),g.decor.JADE,38)
	if absf(x-15900)<1100:
		if not g.flags.has("guardian"):
			canvas.draw_set_transform(Vector2(16312,58),-PI/2)
			canvas.draw_texture_rect_region(LOG,Rect2(-3,-8,239,37),Rect2(34,228,2112,310))
			canvas.draw_texture_rect_region(canvas.KIT,Rect2(0,-54,225,65),Rect2(6,854,611,247))
			canvas.draw_set_transform(Vector2.ZERO)
			art(canvas,5,Rect2(16260,-222,105,101))
	if absf(x-17080)<940 and not g.flags.has("twig3"):
		art(canvas,5,Rect2(17032,-335,90,90))
