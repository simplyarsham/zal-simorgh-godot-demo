extends Node2D
# Layered landscape in viewport space.
const SKY = preload("res://art/world/alborz.webp")
const CLOUD = preload("res://art/world/cloud.png")
const BRANCH = preload("res://art/world/branch.png")
const TONES = [Color("82b9de"),Color("e9b5b2"),Color("7f8bd0"),Color("cc7477"),Color("ffe2aa")]
var game
var aura := GradientTexture2D.new()
var refresh := 0.0
var previous_camera := Vector2(-99999, -99999)
var previous_chapter := -1

func _process(delta: float):
	refresh -= delta
	if game == null: return
	if refresh <= 0.0 or previous_chapter != game.room or previous_camera.distance_to(game.scroll) > 22.0:
		refresh = 0.08
		previous_camera = game.scroll
		previous_chapter = game.room
		queue_redraw()

func _ready():
	var ramp := Gradient.new()
	ramp.colors=PackedColorArray([Color("fff3bc99"),Color("fce8a463"),Color("f9dcc300")])
	ramp.offsets=PackedFloat32Array([0.0,0.45,1.0])
	aura.gradient=ramp
	aura.fill=GradientTexture2D.FILL_RADIAL
	aura.fill_from=Vector2(0.5,0.5)
	aura.fill_to=Vector2(1,0.5)
	aura.width=512
	aura.height=512

func _draw():
	if game==null: return
	var t:float=game.clock
	var i:int=game.room
	var cam:Vector2=game.scroll
	var theme:Color=TONES[i]
	draw_rect(Rect2(0,0,1280,720),Color("10223e"))
	draw_texture_rect(SKY,Rect2(-50-cam.x*0.17-i*68,-28-cam.y*0.13,2050,811),false,theme)
	draw_rect(Rect2(0,0,1280,720),Color("16133938"))
	var sun:=Vector2(831-i*63,189+sin(i*4.0)*41)-cam*0.08
	if game.reading: sun=Vector2(355,272)
	if game.duel: sun=Vector2(640,245)
	var r:=141.0 if game.reading else 94.0
	draw_texture_rect(aura,Rect2(sun-Vector2.ONE*r*2.35,Vector2.ONE*r*4.7),false)
	draw_circle(sun,r,Color("fff0cb"),true,-1,true)
	for j in [8,14,39]:
		draw_arc(sun,r+j,0,TAU,160,Color("fff0be88"),1,true)
	for j in 24:
		var ray:=Vector2.from_angle(j*PI/12)
		draw_line(sun+ray*(r+15),sun+ray*(r+(29 if j%3==0 else 21)),Color("fff0be99"),1.1,true)
	for j in 44:
		var star:=Vector2(fposmod(j*593.0-cam.x*0.035,1280),fposmod(j*217.0,391))
		draw_circle(star,1.1+0.65*sin(t*1.6+j),Color("f9efc8b3"))
	for j in 7:
		var origin:=Vector2(fposmod(422*j-t*(3+j%3)-cam.x*0.12,1920)-462,145+fposmod(j*121,270)-cam.y*0.12)
		draw_texture_rect(CLOUD,Rect2(origin,Vector2(510,88)),false,Color("ffead88a"))
	for j in 10:
		var at:=Vector2(fposmod(t*23+j*20+275-cam.x*0.2,1450)-85,206+sin(j*3.4)*14+abs(j-5)*7+sin(t+j)*4)
		var flap:=sin(t*4.8+j)*5
		draw_polyline([at+Vector2(-7,flap),at+Vector2(0,2),at+Vector2(7,flap)],Color("14274abe"),1.5,true)
	for j in 2:
		var tint:=Color("223357") if j==0 else Color("152643")
		var base:=Vector2(-80-cam.x*(0.23+0.15*j)-i*43,524-cam.y*0.24+125*j)
		for k in range(13):
			var x:=base.x+181*k
			var y:=base.y+sin(k*1.7+j)*31
			if x< -165 or x>1450: continue
			if k%4==j or k%6==2: _tower(Vector2(x,y),0.72+j*0.32,tint, k%2==0)
			draw_rect(Rect2(x-30,y,60,460),Color(tint,0.54))
			draw_arc(Vector2(x+90,y+63),80,PI,TAU,38,Color(tint,0.56),29,true)
			draw_rect(Rect2(x-35,y-11,70,12),Color(tint,0.65))
	for k in range(8):
		var y:=550+k*32+sin(t*0.5+k)*9
		draw_texture_rect(CLOUD,Rect2(fposmod(k*479-t*9-cam.x*0.41,2100)-770,y,800,159),false,Color("afdae94a"))
	if game.duel:
		for side in [0,1]:
			var x:int=55+1170*side
			_tower(Vector2(x,570),1.85,Color("142340"),false)
			for k in 3:
				var a:=Vector2(x+62*(1-2*side),268+k*88)
				draw_line(a-Vector2(0,135),a,Color("dbab69"),1)
				draw_circle(a,9,Color("ffdf94"))
				draw_texture_rect(aura,Rect2(a-Vector2(46,46),Vector2(92,92)),false)

func _tower(at:Vector2,k:float,hue:Color,small:bool):
	draw_set_transform(at,0,Vector2(k,k))
	var h:=144 if small else 224
	var w:=40 if small else 63
	draw_rect(Rect2(-w,-h,w*2,h+6),Color(hue,0.82))
	for j in [0,7,23,h-9]:
		draw_rect(Rect2(-w-7,-h+j,w*2+14,4),hue)
	var dome:=PackedVector2Array()
	for s in [-1,1]:
		var points=[Vector2(w,-h),Vector2(w+4,-h-21),Vector2(w*0.85,-h-42),Vector2(w*0.4,-h-61),Vector2(0,-h-85)]
		if s==1: points.reverse()
		for q in points: dome.append(q*Vector2(s,1))
	draw_colored_polygon(dome,hue)
	draw_line(Vector2(0,-h-75),Vector2(0,-h-109),hue,3)
	draw_circle(Vector2(0,-h-96),4,Color("be9568"))
	for j in [-1,0,1]:
		var pos:=Vector2(j*w*0.56,-h+57)
		draw_circle(pos,9,hue)
		draw_rect(Rect2(pos,Vector2(18,43)).grow_individual(9,0,-9,0),hue)
		draw_line(pos+Vector2(0,5),pos+Vector2(0,21),Color("ffdf9475"),4)
	draw_set_transform(Vector2.ZERO)

