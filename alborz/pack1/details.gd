extends Node2D
const WAY = preload("wayfinding.png")
const RELICS = preload("relics.png")
const PAGE = Rect2(723,14,435,560)
const NEEDLE = Rect2(18,132,588,335)
const KIT = preload("kit.png")
const LOTUS = preload("lotus.png")
const PROPS = preload("props.png")
const TREE = preload("res://art/world/juniper.png")
const RIDGE = preload("painted/ridge.png")
const GOLD = Color("ffc264")
const WHITE = Color("fff3bf")
const INK = Color("102038")
const JADE = Color("76f2d6")
var g
var t

func _ready():
	texture_filter = TEXTURE_FILTER_LINEAR_WITH_MIPMAPS

func glow(at,c,rad):
	for i in 6: draw_circle(at,rad*(1.0-i*0.14),Color(c,0.055+i*0.017))

func rhomb(at,r,c):
	draw_colored_polygon([at+Vector2(0,-r),at+Vector2(r*0.7,0),at+Vector2(0,r),at-Vector2(r*0.7,0)],c)

func petal(p,angle,r,c):
	var e = Vector2.from_angle(angle)*r
	var s = e.orthogonal()*0.32
	draw_colored_polygon([p,p+e*0.38+s,p+e*0.8+s*0.55,p+e,p+e*0.73-s*0.7,p+e*0.31-s],c)
	draw_line(p,p+e*0.87,Color(Color("fff5be"),0.66*c.a),1.4,true)

func _draw():
	t = 0.0 if g.cfg.reduced else g.clock
	var view = Rect2(g.camera.position-Vector2(740,470),Vector2(1480,940))
	var prop_view = view.grow(240)
	var target = g.goal()
	if g.mill: g.mill.draw(self,g)
	for thorn in g.spikes:
		if view.intersects(thorn):
			draw_texture_rect_region(KIT,thorn.grow(5),Rect2(6,854,611,247))
	for w in g.winds:
		if not view.intersects(w[0]): continue
		if w[1]!="" and not g.flags.has(w[1]): continue
		var area = w[0]
		for i in 12:
			var phase = fposmod(t*0.32+i*0.317,1)
			var pos = area.position+Vector2(phase*area.size.x,area.size.y*(0.39+0.12*(i%4)-0.17*phase)+17*sin(phase*7+i))
			var size = Vector2(220+i%3*44,48+i%3*13)
			draw_texture_rect_region(KIT,Rect2(pos-size/2,size),Rect2(624,837,627,270),Color(WHITE,sin(phase*PI)*0.63))
	for gem in g.gems:
		if not view.has_point(gem[0]): continue
		var point = gem[0]+Vector2(0,5*sin(t*3))
		if gem[1]>0:
			draw_arc(point,15,0,TAU*(1.0-gem[1]/1.5),28,JADE,2,true)
			if gem[1]>1.18 and not g.cfg.reduced:
				var age = (1.5-gem[1])/0.32
				for i in 8:
					var angle = TAU*i/8+age*0.52
					petal(point+Vector2.from_angle(angle)*(18+35*age),angle,5+10*(1.0-age),Color(JADE,1.0-age))
			continue
		glow(point,JADE,49)
		draw_texture_rect_region(RELICS,Rect2(point-Vector2(29,35),Vector2(58,70)),Rect2(672,0,550,606))
	for bloom in g.blooms:
		var p = bloom[0].position+Vector2(70,0)
		if absf(p.x-g.camera.position.x)>820: continue
		var base = (g.mill.height if p.x<9490 else 311) if g.mill else 165 if bloom[1]=="rain" else 590 if bloom[1]=="spring" else 528
		var open = bloom[0].visible
		var hit = g.elapsed-bloom[2]
		var age = g.elapsed-bloom[3]
		var frame = 2 if open else 0
		if not open: p.y = base-76
		elif not g.cfg.reduced:
			if hit<0.44:
				frame = 3 if hit<0.07 else 4 if hit<0.23 else 5
			elif age<0.24: frame = 1 if age<0.12 else 4
		# Keep every frame square. Submerge the stem instead of squeezing the petals.
		var size = 172.0 if open else 119.0
		var top = p.y-[10,30,26,52,30,38][frame]
		var depth = minf(size,base+4-top)
		if top+size<base:
			draw_texture_rect_region(LOTUS,Rect2(p.x-49,top+size-30,98,base-top-size+32),Rect2(1148,255,255,219),Color("7fa996"))
		var box = Rect2(p.x-size/2,top,size,depth)
		draw_texture_rect_region(LOTUS,box,Rect2(frame%3*512,512 if frame>=3 else 0,512,512*depth/size))
		draw_set_transform(Vector2(p.x,base+2),0,Vector2(1,0.12))
		draw_arc(Vector2.ZERO,60,0,PI,32,Color("b8f5e9bb"),3,true)
		if hit<0.44 and not g.cfg.reduced:
			draw_arc(Vector2.ZERO,45+hit*130,0,TAU,32,Color(JADE,1-hit/0.44),3,true)
		draw_set_transform(Vector2.ZERO)
		if open and not g.cfg.reduced:
			for i in 7:
				var age_p = fposmod(t*0.64+i*0.31,1)
				draw_circle(p+Vector2(sin(i*29+age_p)*57,-10-age_p*53),2,Color(WHITE,sin(PI*age_p)))
	for stone in g.stones:
		if not stone[0].visible:
			if stone[1]=="cone": continue
			for i in 7: rhomb(stone[0].position+Vector2(10+i*19,4),3,GOLD)
	for key in g.props:
		var p = g.props[key]
		if not prop_view.has_point(p): continue
		var on = g.flags.has(key)
		var a = p-Vector2(0,38)
		if key in ["cone","guardian"]: continue
		if key=="noushin":
			g.story.actor(self,"نوشین",p-Vector2(0,21))
		elif key=="tree":
			draw_texture_rect(TREE,Rect2(p-Vector2(183,314),Vector2(362,314)),false,Color("ddd5aa"))
		elif key=="home":
			var stage = 2 if on else 1 if g.count_of("twig")>0 else 0
			var nest = [Rect2(25,94,368,223),Rect2(452,94,351,223),Rect2(865,63,389,247)][stage]
			if on: glow(a,GOLD,74)
			draw_texture_rect_region(RIDGE,Rect2(p-Vector2(79,89),Vector2(158,96)),nest)
		elif key.begins_with("twig") and not on:
			a.y+=sin(t*3)*5
			glow(a,GOLD,52)
			draw_texture_rect_region(PROPS,Rect2(a-Vector2(24,30),Vector2(48,60)),Rect2(104,644,440,562))
		elif key.begins_with("lamp"):
			if on: glow(a,GOLD,74)
			draw_texture_rect_region(PROPS,Rect2(p-Vector2(23,70),Vector2(46,74)),Rect2(765,24,344,548),Color.WHITE if on else Color("878aa0"))
		elif key=="exit" or key=="return":
			if key==target:
				glow(a,JADE,85)
				for i in 12:
					var f = fposmod(t*0.55+i*0.316,1)
					draw_circle(p+Vector2(26*sin(i*25+f),-f*90),2,Color(WHITE,sin(PI*f)))
			preload("nest_mechanisms.gd").art(self,8,Rect2(p-Vector2(82,149),Vector2(164,156)),Color.WHITE if key==target else Color("a3acbb"))
		elif key=="page" and not on:
			if g.mill and not g.flags.has("echo"): continue
			a.y += 4*sin(t*2)
			glow(a,GOLD,52)
			draw_texture_rect_region(WAY,Rect2(a-Vector2(23,30),Vector2(46,60)),PAGE)
		elif key.begins_with("berry") and not on:
			a.y += 4*sin(t*2)
			glow(a,Color("ff8566"),34)
			draw_texture_rect_region(RELICS,Rect2(a-Vector2(21,21),Vector2(42,42)),Rect2(48,64,530,506))
		elif key.begins_with("seal"):
			draw_texture_rect_region(RELICS,Rect2(p-Vector2(40,74),Vector2(80,76)),Rect2(660,628,556,580),Color("8da5a5") if on else Color.WHITE)
			if on: glow(a,JADE,44)
		elif key in ["water","spring","rain"]:
			if key=="water":
				draw_line(p,p-Vector2(0,89),Color("5d341b"),8,true)
				a.y -= 55
			if on: glow(a,JADE,60)
			draw_set_transform(a,t if on else 0.0)
			draw_texture_rect_region(PROPS,Rect2(-42,-42,84,84),Rect2(648,634,580,580))
			draw_set_transform(Vector2.ZERO)
		elif key=="leaf":
			if on: glow(a-Vector2(0,45),JADE,66)
			draw_texture_rect_region(KIT,Rect2(p-Vector2(43,130),Vector2(112,134)),Rect2(700,62,534,638))
		if (g.help_time>0 or (g.cfg.hints and g.still>3.7)) and key==target and g.near!=key and g.destination()==p-Vector2(0,55):
			var mark = p-Vector2(0,(206 if key in ["exit","return"] else 154 if key in ["leaf","water"] else 118 if key in ["water","spring","rain","seal1","seal2","seal3"] else 88)+sin(4*t)*4)
			glow(mark,GOLD,22)
			draw_set_transform(mark,PI/2)
			draw_texture_rect_region(WAY,Rect2(-21,-12,42,24),NEEDLE)
			draw_set_transform(Vector2.ZERO)
