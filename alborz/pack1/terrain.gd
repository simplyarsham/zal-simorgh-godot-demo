extends Node2D
const RIDGE = preload("painted/ridgefaces.png")
const LOWER = Rect2(21,27,581,554)
const UPPER = Rect2(648,51,580,531)
const BASE = Rect2(18,659,583,546)
const LIFT = Rect2(631,809,619,261)
var snow = false
var causeway = false
const ART = preload("painted/highland.png")
const STONE = Rect2(42,24,348,349)
const CRACK = Rect2(446,24,358,350)
var width = 0.0
var height = 0.0
var kind = ""

# The flower ledge hangs from the forest canopy. Only the stone is solid.
func vines():
	for side in [-1,1]:
		var root = Vector2(width/2+side*(width/2-4),height*0.4)
		var prev = root
		for i in range(1,38):
			var p = root+Vector2(side*(sin(i*0.58)*3+i*0.24),-8*i)
			draw_line(prev,p,Color("263a29"),4.0,true)
			draw_line(prev+Vector2.RIGHT,p+Vector2.RIGHT,Color("ab9754"),1.2,true)
			if i%3==0:
				var tip = p+Vector2(side*(13 if i%2 else -12),10)
				draw_colored_polygon([p,tip-Vector2(0,7),tip,p+Vector2(0,6)],Color("637733") if i%2 else Color("96a448"))
				draw_line(p,tip,Color("c49f50"),1.0,true)
			prev = p

func _draw():
	if kind=="track":
		# The diagonal rails continue into the rock beneath the carriage.
		var wood = preload("painted/heirloom.png")
		draw_texture_rect_region(wood,Rect2(-21,-height-16,42,height+215),Rect2(599,990,48,158),Color("837475"))
		for side in [-1,1]:
			var x = 17*side
			draw_line(Vector2(x,-height),Vector2(x,180),Color("382531"),6,true)
			draw_line(Vector2(x+1,-height),Vector2(x+1,180),Color("c49b58"),1.5,true)
			for j in 9: draw_circle(Vector2(x,111-j*39),2.6,Color("d8b27f"))
		draw_texture_rect_region(wood,Rect2(-34,-height-25,68,31),Rect2(0,972,438,153))
		return
	if kind in ["slab","alcove"]:
		var art = preload("details.gd")
		draw_texture_rect_region(art.RELICS,Rect2(-3,-8,width+6,height+12),art.CUTS[6])
		return
	if kind=="lift":
		draw_texture_rect_region(RIDGE,Rect2(-3,-5,width+6,64),LIFT)
		return
	if kind=="shelf":
		vines()
		draw_texture_rect_region(ART,Rect2(-3,-height*0.18,width+6,height*1.18),STONE)
		return
	if kind=="ceiling": draw_set_transform(Vector2(0,height),0,Vector2(1,-1))
	var lip = clampf(width*1.08,125,298)
	if width>400:
		for i in 3:
			draw_texture_rect_region(RIDGE,Rect2(i*width/3.0-3,-26,width/3.0+6,282),UPPER if snow else LOWER,Color("777f90") if kind=="pit" else Color.WHITE)
		return
	var edge = 0.045 if snow else 0.10
	if kind=="fragile":
		lip = height*1.23
		edge = 0.18
	var y = lip*(1-edge)
	var shade = Color("7c7b8b") if kind=="pit" else Color.WHITE
	var inset = minf(6,width*0.03)
	# A dark core joins the painted edge strips at steep elevation changes.
	draw_rect(Rect2(4,lip*0.32,width-8,800),Color("0c1530"))
	var h = clampf(width*1.7,218,360)
	var tile = Rect2(-inset,y-lip*0.32,width+inset*2,h)
	var tint = shade*Color("aab3c1")
	var index = 0
	while tile.position.y<760:
		var next = tint*Color("a9acc5")
		var points = [tile.position,Vector2(tile.end.x,tile.position.y),tile.end,Vector2(tile.position.x,tile.end.y)]
		var uv = PackedVector2Array()
		for q in [Vector2.ZERO,Vector2.RIGHT,Vector2.ONE,Vector2.DOWN]:
			if index%2: q.y = 1-q.y
			uv.append((BASE.position+BASE.size*q)/RIDGE.get_size())
		draw_polygon(points,[tint,tint,next,next],uv,RIDGE)
		tile.position.y += h
		index += 1
		tint = next
	var rect = Rect2(-inset,-lip*edge,width+2*inset,lip)
	var tex = ART if kind=="fragile" else RIDGE
	var src = CRACK if kind=="fragile" else UPPER if snow else LOWER
	# Blend across the join so each column reads as one continuous cliff.
	var split = 0.79 if kind=="fragile" else 0.68
	for i in 2:
		var a = 0.0 if i==0 else split
		var b = split if i==0 else 1.0
		var points = PackedVector2Array()
		var uv = PackedVector2Array()
		for q in [Vector2(0,a),Vector2(1,a),Vector2(1,b),Vector2(0,b)]:
			points.append(rect.position+rect.size*q)
			uv.append((src.position+src.size*q)/tex.get_size())
		var end = shade if i==0 else Color(shade,0)
		draw_polygon(points,[shade,shade,end,end],uv,tex)
	if causeway:
		var mosaic = preload("painted/heirloom.png")
		draw_texture_rect_region(mosaic,Rect2(-4,-6,width+8,54),Rect2(0,972,438,153))
		for i in 2:
			var x = (0.25+0.5*i)*width
			draw_texture_rect_region(mosaic,Rect2(x-32,39,64,80),Rect2(468,835,318,174),Color("c2ab92"))
