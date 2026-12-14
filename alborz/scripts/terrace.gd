extends Node2D
## Static painted terrain. Geometry is generated once per ledge from its physics rect.
const ROCK := preload("res://art/world/rock_platform.png")
const GRASS := preload("res://art/world/grass.png")
const FLOWERS := preload("res://art/world/flowers.png")
const INK := Color("0d1428")
const GILT := Color("cc9c58")
const TEAL := Color("377c7e")
const BONE := Color("ffedbc")
const STONE := Color("1e3249")
const LEAVES := [Color("245454"), Color("357966"), Color("508e68"), Color("90ad71")]
const BLOSSOMS := [Color("a53957"),Color("e66064"),Color("ffc3a0")]
const ACCENT := [Color("326672"), Color("784058"), Color("404975"), Color("7b4446"), Color("34787a")]

static var paper: Texture2D
var rng := RandomNumberGenerator.new()
var w := 0.0
var h := 0.0
var dye := TEAL
var seed_value := 0
var is_shrine := false
var is_shelf := false

class Lamp extends Node2D:
	var delay:float
	func _draw():
		for i in 5:
			draw_circle(Vector2.ZERO,3+i*4.2,Color(1.0,0.54,0.17,0.075-i*0.012))
		draw_circle(Vector2.ZERO,4,Color("ffb560"))
		draw_circle(Vector2.ZERO,2.4,Color("fff0b3"))

# A shared seamless speckle texture gives the stone a paper grain.
func build(rect:Rect2, chapter:int, variant:int):
	position = rect.position
	w = rect.size.x
	h = rect.size.y
	is_shrine = w > 600 or variant % 3 != 0
	is_shelf = h <= 30
	dye = ACCENT[posmod(chapter, ACCENT.size())]
	seed_value = hash([rect, chapter, variant])
	if paper == null:
		var fiber:=Image.create(192,192,false,Image.FORMAT_RGBA8)
		rng.seed=707
		for px in 192:
			for py in 192:
				var ink:=Color.WHITE if rng.randf()>0.75 else Color.BLACK
				ink.a=rng.randf()*0.054
				fiber.set_pixel(px,py,ink)
		paper=ImageTexture.create_from_image(fiber)
	queue_redraw()

func _draw():
	if w<=0 or h<=0: return
	rng.seed = seed_value
	if is_shelf:
		_shelf()
	else:
		_cliffs()
		if is_shrine and h>=94 and w>=88: _arcade()
		_coping()
	_garden()
	if not is_shelf: draw_texture_rect(paper,Rect2(0,0,w,h),true)

func _band(y:float, depth:float, color:Color, inset:=0.0):
	draw_rect(Rect2(inset,y,w-2*inset,depth),color)

func _cliffs():
	_band(0,h,INK)
	# Sedimentary bands bend around the joints instead of repeating a tile.
	var x := 0.0
	while x < w-0.1:
		var block := minf(w-x,rng.randf_range(38,96))
		if w-x-block<23: block=w-x
		var distance := 0.0
		var light := rng.randf_range(0.06,0.42)
		var base := STONE.lerp(dye,light).darkened(0.23)
		while distance < h-1:
			var depth := minf(rng.randf_range(52,176),h-distance)
			if h-distance-depth < 30: depth=h-distance
			var bottom := distance+depth
			var x2:=x+block
			var edge:=rng.randf_range(2,8)
			var shading:=clampf(0.03+distance*0.0007+rng.randf_range(-0.02,0.13),0,0.56)
			var c := base.darkened(shading)
			draw_colored_polygon([Vector2(x,distance),Vector2(x2-1,distance),Vector2(x2-1,bottom-4),Vector2(x2-edge,bottom),Vector2(x+2,bottom-2)],c)
			draw_colored_polygon([Vector2(x,distance),Vector2(x+edge*1.5,distance),Vector2(x+edge,bottom-12),Vector2(x+2,bottom-2)], Color("8ba3ae25"))
			draw_colored_polygon([Vector2(x2-edge,distance),Vector2(x2-1,distance),Vector2(x2-1,bottom-4),Vector2(x2-edge,bottom),Vector2(x2-edge*2,bottom-depth*0.24)],Color("1018297a"))
			for seam in range(3):
				var s:=rng.randf_range(x+6,x2-5)
				var start:=rng.randf_range(distance,bottom)
				var end:=minf(bottom,start+rng.randf_range(16,54))
				draw_polyline([Vector2(s,start),Vector2(s-3,lerpf(start,end,0.35)),Vector2(s+1,end)],Color("8599ae36"),0.85,true)
			distance=bottom
		x+=block
	for side in [0.0,w-2]:
		draw_line(Vector2(side,1),Vector2(side,h),Color("8daaba55"),2)
	draw_texture_rect(ROCK,Rect2(0,3,w,minf(84,h*0.75)),false,Color("677791"))
	draw_texture_rect(ROCK,Rect2(0,2,w,minf(59,h*0.55)),false,Color("7e999e"))
	if not is_shrine:
		# Wind-scoured seams and silver lichen on the darker stone.
		for j in maxi(1,int(w/53)):
			var anchor:=rng.randf_range(0.13*w,0.87*w)
			var start_y:=rng.randf_range(0.18*h,0.64*h)
			var last:=Vector2(anchor,start_y)
			var dir:=1 if rng.randf()<0.5 else -1
			for i in rng.randi_range(5,12):
				var to:=last+Vector2(dir*rng.randf_range(-6,13),rng.randf_range(5,20))
				if to.y>=h-4 or to.x<12 or to.x>=w-12: break
				draw_line(last,to,Color("0c122387"),2.6,true)
				draw_line(last+Vector2(1,0),to+Vector2(1,0),Color("5683887a"),0.9,true)
				if rng.randf()<0.42:
					_leaf(last,last+Vector2(-dir*9,8),2.3,Color("47726f64"))
				last=to
		# Watercolour rims following the contours of smaller shelf stones.
		var a:=0.0
		while a<w-1:
			var breadth:=minf(rng.randf_range(68,143),w-a)
			if w-a-breadth < 36: breadth=w-a
			var worn:=rng.randf_range(0.46,0.83)
			draw_texture_rect(ROCK,Rect2(a,1,breadth,rng.randf_range(20,43)),false,Color(worn,worn+0.12,worn+0.1))
			a+=breadth
	for y in range(60,int(h),34):
		_band(y,minf(34,h-y),Color(0.015,0.027,0.08,minf(0.55,y/900.0)))

func _arch_curve(cx:float, top:float, half:float) -> PackedVector2Array:
	var pts:=PackedVector2Array()
	for i in range(-14,15):
		var t:=absf(i/14.0)
		var x:=half*(1.0-pow(1-t,2.1))
		pts.append(Vector2(cx+signi(i)*x,top+half*(1.3*t-0.14*sin(PI*t))))
	return pts

func _arcade():
	var bays := maxi(1,roundi(w/158.0))
	var span := w/bays
	var half := minf((span-29)*0.5,(h-45)*0.63)
	for i in bays:
		var cx:=span*(i+0.5)
		var outer:=_arch_curve(cx,37,half)
		outer.append(Vector2(cx+half,h))
		outer.append(Vector2(cx-half,h))
		draw_colored_polygon(outer,dye.darkened(0.43))
		draw_polyline(outer.slice(0,29),Color("f1c1799a"),1.4,true)
		var inner:=_arch_curve(cx,46,half-8)
		inner.append(Vector2(cx+half-8,h))
		inner.append(Vector2(cx-half+8,h))
		draw_colored_polygon(inner,Color("0c1429f0"))
		draw_polyline(inner.slice(0,29),Color("92b6a098"),1.2,true)
		var inlay:=_arch_curve(cx,41.5,half-4)
		for j in range(2,27,2):
			draw_line(inlay[j],inlay[j+1],GILT if j%6==0 else TEAL.lightened(0.2),4,true)
		var knot:=Vector2(cx,minf(h-18,64+half*0.41))
		draw_line(Vector2(cx,47),knot,Color("b8a0738a"),1,true)
		_rosette(knot,minf(half*0.33,15),Color("ae8c5c"),0.68)
		if (i%2==0 and bays>2) or (bays==1 and seed_value%2==0):
			var path:="Lamp%d"%i
			if not has_node(path):
				var lamp:=Lamp.new()
				lamp.name=path
				lamp.position=knot
				lamp.delay=i+cx
				add_child(lamp)
		if h-knot.y>130 and (i+seed_value)%3 != 1:
			_standard(knot, minf(h-knot.y-47,half*3.1),half)
		elif h-knot.y>44:
			draw_line(knot+Vector2(0,18),knot+Vector2(0,34),Color("bc9c6588"),1,true)
			draw_circle(knot+Vector2(0,37),2.2,GILT)
		for side in [-1,1]:
			var x:float=cx+half*side
			var y:=outer[0].y
			draw_rect(Rect2(x-5,y,10,h-y),Color("102439"))
			draw_rect(Rect2(x-4,y,2,h-y),Color("588188"))
			draw_rect(Rect2(x-9,y,18,5),Color("5c8c89"))
			draw_rect(Rect2(x-7,y+6,14,2),GILT)
			draw_rect(Rect2(x-6,y+11,12,4),dye)
			for k in range(int(y+47),int(h-8),80):
				draw_rect(Rect2(x-6,k,12,4),dye)
				draw_rect(Rect2(x-6,k+6,12,1),Color("638f8b"))
	# Cool shadow fades into the lower caves.
	for j in 22:
		_band(h*(0.39+j*0.0275),h*0.028,Color(0.02,0.04,0.11,0.029*j))

# Hanging brocade with a cypress, a traditional motif in Persian weaving.
func _standard(knot:Vector2, length:float, aperture:float):
	var half:=minf(aperture*0.52,31.0)
	var head:=knot+Vector2(0,27)
	var base:=head+Vector2(0,length)
	var silk:=Color("244658") if seed_value%2 else Color("4a2940")
	for d in [-1,1]:
		var hook:=head+Vector2(d*half,0)
		draw_line(knot+Vector2(0,10),hook,Color("be9560b0"),0.95,true)
		draw_circle(hook,2.4,GILT)
	draw_colored_polygon([head+Vector2(-half,0),head+Vector2(half,0),base+Vector2(half,-15),base,base+Vector2(-half,-15)],silk)
	for i in 3:
		draw_rect(Rect2(head.x-half*0.8+i*half*0.5,head.y,half*0.25,length-18),Color("15213d48"))
	for d in [-1,1]:
		draw_polyline([head+Vector2(d*(half-3),0),base+Vector2(d*(half-3),-17),base-Vector2(0,6)],Color("bf9a63b0"),0.97,true)
	draw_line(head+Vector2(-half,0),head+Vector2(half,0),GILT,1.3,true)
	_rosette(head+Vector2(0,12),6,GILT,0.8)
	var root:=base-Vector2(0,23)
	var stem:=length-46
	draw_line(root,root-Vector2(0,stem),Color("d8b073a5"),1.1,true)
	for j in 9:
		var t:=j/9.0
		var point:=root-Vector2(0,stem*t)
		for d in [-1,1]:
			var end:=point+Vector2(d*half*(0.39-0.31*t),-stem*0.21)
			_leaf(point,end,1.75,Color("90af9299"))

func _rosette(at:Vector2, radius:float, rim:Color, alpha:float):
	var petals:=PackedVector2Array()
	for j in 16:
		petals.append(at+Vector2.from_angle(j*PI/8)*radius*(0.67 if j%2 else 1.0))
	draw_colored_polygon(petals,Color(dye,alpha))
	petals.append(petals[0])
	draw_polyline(petals,Color(rim,alpha),1.25,true)
	draw_circle(at,radius*0.34,Color("b54953"))
	draw_circle(at,radius*0.17,Color(BONE,alpha))

func _coping():
	if is_shrine:
		_band(4,27,Color("121c30"))
		_band(7,17,dye,1.0)
		_band(25,2,GILT)
		_band(28,2,Color("335963"))
		var count:=maxi(1,roundi(w/33))
		var unit:=w/count
		for i in count:
			var x:=unit*i
			var seam:=Color("d6c48f")
			draw_polyline([Vector2(x,9),Vector2(x+unit*0.5,22),Vector2(x+unit,9)],seam,1,true)
			draw_polyline([Vector2(x,22),Vector2(x+unit*0.5,9),Vector2(x+unit,22)],seam,1,true)
			if i%2==0:
				_rosette(Vector2(x+unit*0.5,15),7.4,GILT,1)
			else:
				draw_circle(Vector2(x+unit*0.5,15.5),4,Color("1a4554"))
				draw_circle(Vector2(x+unit*0.5,15.5),2,Color("8dd9ba"))
	else:
		_band(1,6,Color("987852"))
		_band(6,1,GILT)
	_band(0,3.8,BONE)
	_band(3.8,1.6,GILT)
	for i in int(w/28):
		var x:=rng.randf_range(2,w-2)
		draw_line(Vector2(x,2),Vector2(x+1.6,5),Color("4b403f8a"),1.2,true)

func _shelf():
	# One-way shelves have a pierced underside and two hanging beads.
	draw_texture_rect(ROCK,Rect2(2,0,w-4,h),false,Color("84acb4"))
	_band(0,3.7,BONE)
	_band(4,4,GILT,2.0)
	_band(7,7,dye,5.0)
	_band(14,1.3,GILT,8.0)
	var n:=maxi(2,roundi(w/27))
	for i in n:
		var point:=Vector2((i+0.5)*w/n,10)
		draw_circle(point,2.3,BONE)
	for side in [-1,1]:
		var start:=Vector2(w*0.5+side*w*0.31,13)
		var end:=start+Vector2(0,25)
		draw_line(start,end,GILT,1,true)
		draw_circle(start+Vector2(0,12),2.5,BONE)
		_rosette(end,7,GILT,1)
	_rosette(Vector2(w*0.5,14),12,BONE,1.0)

func _garden():
	# Clumps of thyme creep down one face, leaving most of the landing line clear.
	var count:=maxi(1,roundi(w/158.0))
	for patch in count:
		var s:=w/count
		var center:=s*(patch+rng.randf_range(0.13,0.87))
		var width:=minf(rng.randf_range(24,62),w*0.32)
		if is_shelf: width*=0.52
		var start:=maxf(3,center-width*0.6)
		var end:=minf(w-4,center+width*0.6)
		for j in (1 if is_shelf else rng.randi_range(2,5)):
			var anchor:=rng.randf_range(start,end)
			var length:=rng.randf_range(24, minf(h*0.88,130)) if not is_shelf else rng.randf_range(19,41)
			_vine(anchor,length,rng.randf()<0.45)
		for j in int(width*0.66):
			var x:=rng.randf_range(start,end)
			var y:=rng.randf_range(3,12)
			var tone:=rng.randi_range(0,2)
			draw_circle(Vector2(x,y),rng.randf_range(2,6),LEAVES[tone])
			draw_circle(Vector2(x-1,y-2),rng.randf_range(1,3),LEAVES[tone+1])
		for j in int(width*0.48):
			var foot:=Vector2(rng.randf_range(start,end),1)
			_leaf(foot,foot+Vector2(rng.randf_range(-10,10),rng.randf_range(-13,-3)),rng.randf_range(0.7,2.1),LEAVES[rng.randi_range(1,3)])
		if not is_shelf:
			var size:=rng.randf_range(24,50)
			var flowers:=rng.randf()<0.45
			var x:=clampf(center-size*0.5,0,w-size)
			draw_texture_rect(FLOWERS if flowers else GRASS,Rect2(x,1-size*0.73,size,size*0.75),false,Color("d4d7b6"))
	for i in int(w/12):
		var x:=rng.randf_range(0,w-9)
		var y:=rng.randf_range(-1,1)
		draw_line(Vector2(x,y),Vector2(x+2+rng.randf()*6,y),Color("fff9d8"),1,true)

func _leaf(a:Vector2, b:Vector2, breadth:float, color:Color):
	var mid:=a.lerp(b,0.48)
	var normal:=(b-a).orthogonal().normalized()*breadth
	draw_colored_polygon([a,mid+normal,b,mid-normal],color)
	draw_colored_polygon([a,mid-normal,b],Color("f6dc8040"))

func _vine(x:float, length:float, has_fruit:bool):
	var lag:=rng.randf()*TAU
	var last:=Vector2(x,4.0)
	var count:=maxi(2,int(length/6))
	for i in count:
		var t:float=float(i+1)/count
		var point:=Vector2(x+sin(lag+t*5)*4+sin(t*3)*6,4+length*t)
		draw_line(last,point,LEAVES[1],1.3,true)
		var scale_factor:=1-t*0.54
		var sign_x:=1 if i%2 else -1
		var reach:=Vector2(sign_x*rng.randf_range(7,15),rng.randf_range(4,11))*scale_factor
		_leaf(point-reach*0.25,point+reach,scale_factor*3.1,LEAVES[rng.randi_range(0,3)])
		if has_fruit and rng.randf()<0.46:
			var berry:=point+Vector2(-sign_x*rng.randf_range(2,5),1)
			draw_circle(berry,3.8,BLOSSOMS[0])
			draw_circle(berry+Vector2(-0.4,-1),2.6,BLOSSOMS[1])
			draw_circle(berry+Vector2(-1,-1.7),1,BLOSSOMS[2])
		last=point

