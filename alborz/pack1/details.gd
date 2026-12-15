extends Node2D
const RELICS = preload("painted/heirloom.png")
const CUTS = [Rect2(16,87,381,258),Rect2(410,110,429,232),Rect2(844,86,410,228),
	Rect2(64,416,326,411),Rect2(409,430,433,350),Rect2(855,408,364,428),
	Rect2(0,972,438,153),Rect2(468,835,318,400),Rect2(861,889,356,309)]
const ART = preload("painted/highland.png")
const PARTS = [Rect2(),Rect2(),Rect2(846,127,392,214),Rect2(4,391,394,397),
	Rect2(480,404,284,352),Rect2(823,490,438,217),Rect2(0,829,424,321),
	Rect2(450,785,377,415),Rect2(883,780,328,427)]
const PROPS = preload("props.png")
const WAY = preload("wayfinding.png")
const GOLD = Color("ffce6b")
const JADE = Color("98fff1")
var g
var bursts = []

func _ready():
	texture_filter = TEXTURE_FILTER_LINEAR_WITH_MIPMAPS

static func paint(c,index,p,h,tint=Color.WHITE):
	var src = PARTS[index]
	var w = h*src.size.x/src.size.y
	c.draw_texture_rect_region(ART,Rect2(p.x-w/2,p.y-h+3,w,h),src,tint)

static func icon(c,i,p,h,tint=Color.WHITE):
	var src = CUTS[i]
	var w = h*src.size.x/src.size.y
	c.draw_texture_rect_region(RELICS,Rect2(p.x-w/2,p.y-h+3,w,h),src,tint)

func burst(at,color,n=9):
	if not g.cfg.reduced: bursts.append([at,g.clock,color,n])

func glow(at,color,r):
	for i in 5: draw_circle(at,r*(1-i*0.17),Color(color,0.055))

func _draw():
	var view = Rect2(g.camera.position-Vector2(744,460),Vector2(1488,920))
	var time = 0 if g.cfg.reduced else g.clock
	for trap in g.spikes:
		if not view.intersects(trap): continue
		var inverted = g.ceilings.has(trap)
		var count = maxi(1,roundi(trap.size.x/96))
		var w = trap.size.x/count
		for i in count:
			var rect = Rect2(trap.position+Vector2(w*i-2,-5),Vector2(w+4,50))
			if not inverted:
				rect.size.y += 3.5*sin(2*time+i*1.7+trap.position.x)
				rect.position.y = trap.end.y+4-rect.size.y
			draw_texture_rect_region(RELICS,rect,CUTS[2 if inverted else 1])
	if g.settled and not g.flags.has("folio"):
		glow(g.Routes.PAGE-Vector2(0,33),GOLD,55)
		icon(self,5,g.Routes.PAGE,65)
	icon(self,0,g.origins[2]+g.Routes.NARCISSUS,50)
	var flame = g.origins.back()+Vector2(1162,185)
	glow(flame-Vector2(0,28),GOLD,80+sin(time*7)*4)
	icon(self,8,flame,68)
	for pair in g.plumes:
		var p = g.plumes[pair]
		if not view.has_point(p) or g.flags.has("plume"+str(pair)): continue
		glow(p-Vector2(0,35),GOLD,45)
		icon(self,3,p,70)
	for f in g.feathers:
		if not view.has_point(f.at): continue
		var alpha = 1.0-smoothstep(0,0.24,f.cool)
		var center = f.at+Vector2(0,5*sin(time*3+f.at.x))
		glow(center,JADE,49*alpha)
		icon(self,4,center+Vector2(0,32),64,Color(1,1,1,0.18+0.82*alpha))
	if view.has_point(g.spring):
		var h = 50 if g.cfg.reduced else 50-16*sin(g.spring_timer*TAU/0.29)
		paint(self,5,g.spring,h)
	for k in range(bursts.size()-1,-1,-1):
		var b = bursts[k]
		var t = (g.clock-b[1])/0.44
		if t>=1:
			bursts.remove_at(k)
			continue
		for j in b[3]:
			var v = Vector2.from_angle(j*TAU/b[3]+0.4)
			var p = b[0]+v*(18+sin(j*51)*5+88*t)*(1-0.4*t)+Vector2(0,75*t*t-32*t)
			draw_set_transform(p,j*4+t*4)
			draw_texture_rect_region(ART,Rect2(-9,-9,18,18),Rect2(122,477,205,221),Color(b[2],1-t))
			draw_set_transform(Vector2.ZERO)
