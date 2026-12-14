extends RefCounted
## Miniature creatures drawn in local space, with the ground at y=36.
const INK := Color("110f25")
const GOLD := Color("edb853")
const PALE := Color("fff3bf")
const MINT := Color("81fbde")
const JADE := Color("25858a")
const LAPIS := Color("253c66")
const BERRY := Color("972f50")
const RUBY := Color("f25a54")
const SNOW := Color("eefbfb")
const NIGHT := Color("192140")
const VIOLET := Color("695185")
const SAND := Color("ca8651")
const LEAF := Color("62bbac")

var c: Node2D
var phase: float
var t: float
var prepare: float
var striking: float
var flash: float
var chase: bool
var fury: bool

static func paint(canvas: Node2D, e: Dictionary, seconds: float):
	var brush := new()
	brush.c = canvas
	brush._paint(e, seconds)

func _paint(e: Dictionary, seconds: float):
	t = seconds+float(e.get("id",0))*0.49
	var pos: Vector2 = e.pos
	var facing: float = e.dir
	phase = t*5
	chase = e.state == "hunt"
	prepare = clampf(1.0-e.timer/0.75,0.12,1.0) if e.state=="warn" else 0.0
	striking = clampf(e.timer/0.33,0,1) if e.state=="rush" else 0.0
	flash = maxf(0,e.flash/0.13)
	fury = e.hp<=e.max*0.5
	var lean := -flash*0.12
	var scale_y := 1.0-prepare*0.12-flash*0.06
	var center := pos + Vector2(-facing*flash*9,36*(1-scale_y))
	if e.kind=="dragon":
		scale_y=1
		center=pos
		lean=0
	if e.kind!="eye":
		for i in 3:
			c.draw_set_transform(pos+Vector2(0,35),0,Vector2(1,0.13))
			c.draw_circle(Vector2.ZERO,(52 if e.max>15 else 37)+i*9,Color("08092050"))
	c.draw_set_transform(center,lean*facing,Vector2(facing*(1+0.07*flash),scale_y))
	match e.kind:
		"wolf": _wolf()
		"eye": _bird()
		"div": _div()
		"dragon": _dragon()
	c.draw_set_transform(Vector2.ZERO)

func _tint(col: Color)->Color:
	return col.lerp(Color(1.0,0.96,0.8,col.a),flash*0.86)

func _stroke(points, color:Color, width:=1.5):
	c.draw_polyline(points,_tint(color),width,true)

func _poly(coords:Array, color:Color, at:=Vector2.ZERO, edge:=0.0):
	var pts:=PackedVector2Array()
	for i in range(0,coords.size(),2):
		pts.append(Vector2(coords[i],coords[i+1])+at)
	c.draw_colored_polygon(pts,_tint(color))
	if edge>0:
		pts.append(pts[0])
		_stroke(pts,INK,edge)

func _dot(p:Vector2,r:float,col:Color):
	c.draw_circle(p,r,_tint(col),true,-1,true)

func _gem(p:Vector2, r:float, col:Color):
	_poly([0,-r, r*0.73,0, 0,r, -r*0.73,0],GOLD,p)
	_poly([0,-r*0.74, r*0.48,0, 0,r*0.74, -r*0.48,0],col,p)
	_dot(p+Vector2(-1,-1),r*0.18,PALE)

func _curve(a:Vector2,b:Vector2,d:Vector2,z:Vector2,col:Color,w:float):
	var pts:=PackedVector2Array()
	for i in 15:
		pts.append(a.bezier_interpolate(b,d,z,i/14.0))
	_stroke(pts,col,w)

func _wolf():
	var pace:=sin(t*16.0) if chase else 0.0
	var gait:=4.0*absf(pace)+4.0*striking
	var h:=Vector2(-6*prepare+8*striking,-gait+sin(phase)+5*prepare)
	var tail:=Vector2(-73,-34+sin(phase*1.1)*12+prepare*33)
	_curve(Vector2(-20,-2),Vector2(-55,-5),tail+Vector2(17,12),tail,INK,15)
	_curve(Vector2(-20,-3),Vector2(-57,0),tail+Vector2(17,10),tail,VIOLET,11)
	_poly([1,4, -15,-17, 8,-4, 18,9],PALE,tail)
	_curve(Vector2(-20,-7),Vector2(-56,-7),tail+Vector2(21,8),tail,SAND,2)
	for side in [-1,1]:
		for joint in [-1,1]:
			var hip:=Vector2(joint*21,-1-gait)
			var knee:=Vector2(joint*20+side*pace*10-5,16-gait)
			var paw:=Vector2(joint*23+side*pace*18+side*6+joint*striking*14,34-5*maxf(0,side*joint*pace)-striking*9)
			_stroke([hip,knee,paw],INK,10)
			_stroke([hip,knee,paw],LAPIS if side==1 else NIGHT,6)
			_dot(paw,3.8,INK)
			_stroke([paw+Vector2(-2,0),paw+Vector2(6,0)],SAND if side==1 else VIOLET,3)
	_poly([-38,-11,-18,-21, 12,-26, 32,-15, 30,5, 23,14, 7,5,-11,5,-29,13,-37,4],INK,h,2)
	_poly([-34,-10,-14,-19, 16,-23,10,-10,-1,-5,-11,-9,-18,-3,-23,-10,-32,-3],LAPIS,h)
	_poly([-36,-9,-23,-18,3,-23,-2,-18,-19,-14,-18,-9,-25,-14],LEAF,h)
	for i in 4:
		var y:=i*8
		_poly([7,y-28,22,y-33,13,y-17,-14,y-14,-3,y-18,-18,y-19],BERRY if i%2 else RUBY,h)
	_poly([6,-14,22,-18,33,-7,24,17,18,8,15,12],SAND,h)
	_poly([11,-15,15,-42,27,-29,37,-40,35,-22,41,-17,58,-11,54,-3,36,-1,26,6,13,-3,0,-1],INK,h,1.5)
	_poly([15,-17,17,-34,24,-24,31,-22,36,-16,28,-7,13,-4,21,-12],LAPIS,h)
	_poly([24,-6,39,-12,56,-8,50,-4,39,-4,25,2],PALE,h)
	_poly([12,-24,21,-24,35,-17,29,-15],GOLD,h)
	_dot(h+Vector2(32,-15),2.6,_eye_color())
	_dot(h+Vector2(54,-10),3.7,INK)
	_poly([34,-2,49,-2,54,1+prepare*7,39,2+prepare*5],BERRY,h)
	_poly([43,-5,48,-5,45,2],PALE,h)
	_curve(h+Vector2(7,-14),h+Vector2(8,3),h+Vector2(12,5),h+Vector2(22,9),GOLD,3)
	_gem(h+Vector2(19,5),6,JADE)

func _eye_color()->Color:
	return RUBY if prepare>0 or striking>0 else MINT

func _bird():
	var sweep:=sin(t*9.2)*0.84-prepare*0.8
	for i in 5:
		var tail:=Vector2(-30-7*i,31+i*5+10*sin(t*4+i*0.5))
		_curve(Vector2(-3,6),Vector2(-14,38),tail+Vector2(16,6),tail,BERRY if i%2 else GOLD,6-i*0.65)
	for s in [-1,1]:
		var root:=Vector2(0,-6)
		var elbow:=Vector2(s*30,-29+23*sweep)
		for j in 8:
			var start:=root.lerp(elbow,1-j*0.108)
			var end:=elbow+Vector2(s*(42-j*4.7),-22+7*j+sweep*(32-j*2.7))
			var diff:=end-start
			var across:Vector2=Vector2(-diff.y,diff.x).normalized()*s
			c.draw_colored_polygon([start-across*5,start+diff*0.66-across*4,end,start+diff*0.52+across*6,start+across*5],_tint(LAPIS if j%2 else VIOLET))
			_stroke([start+diff*0.2,end],MINT if j<3 else SAND,1.3)
			_dot(start+diff*0.62,2.4,GOLD)
		_stroke([root,elbow,elbow+Vector2(s*18,-6+10*sweep)],GOLD,3)
		for k in 6:
			var spot:=root.lerp(elbow,k/6.0)
			_dot(spot,8,JADE)
			_dot(spot+Vector2(s*3,2),4,LEAF)
			_dot(spot,2,PALE)
	_poly([-19,-10,-13,-23,0,-18,17,-22,20,-7,14,10,-5,26,-18,10],INK,Vector2.ZERO,2)
	_poly([-12,-7,4,-12,14,2,-1,22,-15,8],BERRY)
	_poly([1,-7,-13,-30,4,-19,10,-37,13,-21,26,-32,18,-13],GOLD)
	_dot(Vector2(9,-9),12,NIGHT)
	_poly([16,-9,30,-4,25,3,23,-2,17,-3],GOLD)
	_dot(Vector2(11,-10),4,_eye_color())
	_stroke([Vector2(-2,-18),Vector2(15,-13)],PALE,2)
	_gem(Vector2(0,7),8,JADE)

func _div():
	var sway:=sin(t*4)*2
	var stride:=sin(t*11) if chase else 0.0
	for s in [-1,1]:
		var heel:=Vector2(s*(23+10*stride),31-5*maxf(0,s*stride))
		_stroke([Vector2(s*15,-8),heel],INK,22)
		_stroke([heel-Vector2(0,8),heel+Vector2(9,0)],GOLD,8)
		_dot(heel,6,INK)
	_poly([-43,-71,-14,-89,20,-89,48,-68,34,-35,26,-18,42,11,0,21,-43,12,-29,-24],INK,Vector2.ZERO,2)
	_poly([-38,-73,-17,-84,16,-85,42,-68,29,-37,0,-20,-31,-41],JADE)
	_poly([-27,-49,-8,-57,0,-44,7,-59,29,-54,16,-32,0,-24,-20,-34],LEAF)
	_poly([-24,-20,26,-20,36,9,0,18,-37,9],BERRY)
	for i in 5:
		_poly([-5,-16,7,-17,2,8],SAND,Vector2(i*13-26,1))
	_stroke([Vector2(-29,-25),Vector2(0,-19),Vector2(29,-25)],GOLD,7)
	_gem(Vector2(0,-22),11,BERRY)
	for s in [-1,1]:
		var shoulder:=Vector2(s*40,-67)
		var elbow:=Vector2(s*(57+7*prepare),-40-26*prepare)
		var fist:=Vector2(s*(55+13*prepare),-13-86*prepare+striking*28+s*sway)
		_stroke([shoulder,elbow,fist],INK,29)
		_stroke([shoulder,elbow,fist],JADE,23)
		_dot(shoulder,18,VIOLET)
		c.draw_arc(shoulder,17,0,TAU,24,GOLD,2,true)
		_gem(shoulder,10,BERRY)
		_dot(fist,16,NIGHT)
		for k in 4:
			_dot(fist+Vector2(k*7-10,2),5.4,LEAF)
		var wrist:=elbow.lerp(fist,0.4)
		_stroke([wrist+Vector2(-12,0),wrist+Vector2(12,0)],GOLD,10)
		_stroke([wrist+Vector2(-12,0),wrist+Vector2(12,0)],BERRY,4)
	var h:=Vector2(sway,-79+sway-11*prepare)
	for s in [-1,1]:
		var tip:=h+Vector2(s*26,-58)
		_curve(h+Vector2(s*19,-8),h+Vector2(s*48,-17),h+Vector2(s*42,-43),tip,INK,9)
		_curve(h+Vector2(s*19,-8),h+Vector2(s*48,-17),h+Vector2(s*42,-43),tip,GOLD,5)
		_poly([-4*s,0,6*s,5,-9*s,-13],PALE,tip)
	_poly([-33,-12,-25,-29,0,-37,26,-31,34,-9,24,23,10,20,0,36,-23,17],INK,h,1.5)
	_poly([-24,-20,-3,-24,22,-18,27,6,11,22,-7,23,-25,4],LAPIS,h)
	for s in [-1,1]:
		_poly([s*4,-8,s*27,-17,s*20,-8,s*8,-3],_eye_color(),h)
		_stroke([h+Vector2(s*5,-13),h+Vector2(s*23,-21)],GOLD,3)
		_poly([s*13,14,s*22,2,s*19,-3,s*26,1,s*22,18],PALE,h)
		_dot(h+Vector2(s*31,7),5,GOLD)
	_gem(h+Vector2(0,-22),10,RUBY)
	_poly([-12,7,0,10,13,7,7,17,-6,17],RUBY,h)
	_poly([-5,5,0,-10,5,5],LEAF,h)

func _dragon():
	var wave := sin(t*3.1)
	var pulse := cos(t*2.7)
	var h := Vector2(-24*prepare+14*striking-flash*13, -20+wave*6-23*prepare+striking*14)
	var jaw := 7+prepare*14+striking*18
	var hide := BERRY if fury else JADE
	var blaze := RUBY if fury else GOLD
	var arch:=Vector2(-164+wave*23,-161+pulse*10-24*prepare)
	var loops := [
		[Vector2(-335,-68+wave*19),Vector2(-303,-118),Vector2(-284,29),Vector2(-172,9)],
		[Vector2(-172,9),Vector2(-104,-3),Vector2(-114,-74),Vector2(-204,-76)],
		[Vector2(-204,-76),Vector2(-302,-79),Vector2(-265,-199+pulse*16),arch],
		[arch,arch+Vector2(75,41),h-Vector2(124,0),h-Vector2(27,0)]
	]
	var body:=PackedVector2Array()
	for ring in loops:
		for j in 9:
			body.append(ring[0].bezier_interpolate(ring[1],ring[2],ring[3],j/9.0))
	_curve(body[2],body[0]+Vector2(-21,-37),body[0]+Vector2(-42,10),body[0]+Vector2(-14,12),blaze,3)
	for i in range(1,body.size()-1):
		var spot:=body[i]
		var along:=spot.direction_to(body[i+1])
		var across:=Vector2(-along.y,along.x)
		var r:=lerpf(7,32,sin(minf(1,i/25.0)*PI/2))
		if i%4==0:
			var tip:=spot-across*(r+15+6*sin(phase+i))-along*15
			c.draw_colored_polygon([spot-along*12,tip,spot+along*8-across*r*0.68],_tint(blaze))
		_dot(spot,r+2.5,INK)
		_dot(spot,r,hide)
		_dot(spot+across*r*0.25,r*0.78,BERRY if fury else LAPIS)
		_dot(spot+across*r*0.59,r*0.42,SAND)
		if i%4==1:
			c.draw_line(spot-across*r*0.65,spot+across*r*0.55,PALE,1.2,true)
			_dot(spot-across*r*0.65,r*0.19,blaze)
			_dot(spot-across*r*0.6,r*0.1,INK)
	# Flowing neck mane and forked gilded antlers.
	for i in 8:
		var root:=h+Vector2(-26,-55+10*i)
		var tip:=root+Vector2(-85-26*sin(phase*0.8+i*1.3),-32+7*i+sin(i+phase)*13)
		var control:=root+Vector2(-30,-30+8*i)
		_curve(root,control,tip+Vector2(14,17),tip,RUBY if i%2==0 else BERRY,13)
		_curve(root,control,tip+Vector2(14,13),tip,blaze,2)
	for s in [-1,1]:
		var root:=h+Vector2(-3+s*20,-42)
		var tip:=root+Vector2(-53,-68+s*13)
		_curve(root,root+Vector2(16,-40),tip+Vector2(3,44),tip,GOLD,8)
		_curve(root,root+Vector2(16,-40),tip+Vector2(3,44),tip,PALE,2)
		_stroke([root+Vector2(-13,-29),root+Vector2(-27,-50),root+Vector2(-21,-67)],GOLD,4)
		_stroke([tip+Vector2(5,18),tip+Vector2(-20,1)],PALE,3)
	_poly([-37,0,-9,4,50,5,72,16+jaw,45,20+jaw,-7,26,-32,23],INK,h,2)
	_poly([-29,4,19,6,66,15+jaw,33,12+jaw,-15,21],RUBY,h)
	_poly([-21,24,24,14+jaw,71,12+jaw,53,24+jaw,19,25+jaw,-6,32],GOLD,h)
	_poly([-23,13,-1,17,5,42,-5,35,-14,48,-17,31,-31,39],hide,h)
	for i in 6:
		_poly([-4,0,4,0,0,-9-i%2*4],PALE,h+Vector2(11+i*9,13+jaw*0.8))
	_poly([-58,-57,-12,-45,10,-54,28,-19,52,-21,68,-31,83,-21,75,5,25,5,8,2,-13,15,-42,5,-27,-13],INK,h,2.4)
	_poly([-48,-48,-15,-38,9,-46,24,-14,59,-16,74,-24,71,-2,25,0,-10,5,-35,1,-17,-14],hide,h)
	_poly([-9,-6,13,-16,47,-14,63,-21,69,-4,40,0,8,1],blaze,h)
	_poly([-42,-43,-4,-34,19,-28,8,-11,-4,-4,-29,-9,-18,-19],LAPIS,h)
	_poly([-27,-20,17,-24,8,-12,-7,-13],INK,h)
	_dot(h+Vector2(2,-18),7,PALE)
	_dot(h+Vector2(5,-18),4,RUBY)
	_stroke([h+Vector2(6,-22),h+Vector2(6,-15)],INK,2)
	_poly([-38,-43,-14,-32,3,-32,25,-20,-9,-25,-30,-24,-17,-29],GOLD,h)
	_gem(h+Vector2(-26,-9),10,JADE)
	_dot(h+Vector2(64,-15),4,INK)
	for i in 5:
		_poly([-5,-1,5,0,-3,8+i%2*5],PALE,h+Vector2(15+i*11,4))
	_poly([55,0,65,0,63,12,53,22,57,9],PALE,h)
	_curve(h+Vector2(48,-6),h+Vector2(126,-74),h+Vector2(95,-8+wave*11),h+Vector2(126,-38+pulse*6),GOLD,2.5)
	_curve(h+Vector2(28,1),h+Vector2(69,13),h+Vector2(66,-40),h+Vector2(101,-32+wave*16),PALE,1.5)
	if prepare>0:
		var fire:=h+Vector2(70,13)
		_dot(fire,32*prepare,Color("ff73243c"))
		_dot(fire,14*prepare,RUBY)
		_dot(fire,9*prepare,PALE)

