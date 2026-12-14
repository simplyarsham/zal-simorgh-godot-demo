extends Node2D
## A luminous Simorgh feather that follows the pose of Zal's hand.

const INK := Color("38243f")
const SUN := Color("ffe28e")
const LIGHT := Color("fff9d9")
const JADE := Color("50e2cd")
const BLUE := Color("1f617f")
const RUBY := Color("c73951")

var grip := Vector2.ZERO
var direction := 1.0
var angle := 0.0
var extension := 1.0
var power := 0.0
var glint := 0.0
var sweep: Array[Vector2] = []
var last_tip := Vector2.ZERO
var fade := 0.0
var flourish := false

func pose(dt:float, hand:Vector2, side:float, radians:float, size_factor:float,
		energy:float, striking:bool, finisher:bool):
	grip=hand
	angle=radians
	extension=size_factor
	power=energy
	glint=fmod(glint+dt*1.14,1.0)
	var axis:=Vector2(cos(angle)*side,sin(angle))
	var tip:=grip+axis*(67*extension)+Vector2(axis.y,-axis.x)*side*13*extension
	if striking and side==direction:
		flourish=finisher
		if fade<=0.0 and last_tip!=Vector2.ZERO:
			sweep.append(last_tip)
		sweep.append(tip)
		if sweep.size()>6: sweep.pop_front()
		fade=1.0
	else:
		fade=maxf(0,fade-dt*13)
	if direction!=side or fade<=0:
		sweep.clear()
		fade=0
	direction=side
	last_tip=tip
	queue_redraw()

func _draw():
	if sweep.size()>=2 and fade>0.0:
		# Each taper records the actual tip path. A light fringe outlives the arc.
		for i in range(1,sweep.size()):
			var f:float=float(i)/sweep.size()
			var a:=sweep[i-1]
			var b:=sweep[i]
			if a.distance_squared_to(b)<0.1: continue
			var span:=wrapf((b-grip).angle()-(a-grip).angle(),-PI,PI)
			if absf(span)<0.02: continue
			for j in 5:
				var k:=1.0-j*0.11
				var tint:=SUN if flourish else JADE
				tint.a=fade*f*(1.0-j*0.21)
				var arc:=PackedVector2Array()
				for seg in 8:
					var progress:=seg/7.0
					var direction_at:=Vector2.from_angle((a-grip).angle()+span*progress)
					var r:=lerpf(grip.distance_to(a),grip.distance_to(b),progress)
					arc.append(grip+direction_at*k*r)
				draw_polyline(arc,tint,7+j*0.24,true)
				if j==0:
					draw_polyline(arc,Color(LIGHT,fade*f),1.5,true)
	var size_factor:=Vector2(direction*extension,0.93+power*0.3)
	draw_set_transform(grip,angle*direction,size_factor)
	# Flowing bands evoke the eye and barbs of a flight feather.
	var outer:=PackedVector2Array([Vector2(7,-3),Vector2(22,-6),Vector2(47,-5),Vector2(69,-14),Vector2(56,-1),Vector2(40,5),Vector2(8,4)])
	if power>0:
		draw_line(Vector2(8,0),Vector2(55,-4),Color(JADE,0.28*power),13+power*5,true)
	draw_colored_polygon(outer,INK)
	draw_colored_polygon([Vector2(9,-2),Vector2(23,-5),Vector2(47,-4),Vector2(66,-12),Vector2(55,-2),Vector2(39,4),Vector2(9,3)],SUN)
	draw_colored_polygon([Vector2(9,-1),Vector2(24,-4),Vector2(46,-3),Vector2(61,-9),Vector2(41,2),Vector2(9,2)],BLUE)
	draw_colored_polygon([Vector2(9,-1),Vector2(46,-3),Vector2(61,-9),Vector2(40,2),Vector2(9,2)],JADE)
	draw_polyline([Vector2(13,1),Vector2(43,0),Vector2(64,-10)],LIGHT,1.35,true)
	for j in 4:
		draw_line(Vector2(15+j*6,1),Vector2(21+j*6,-3),SUN,1,true)
	draw_line(Vector2(-9,0),Vector2(8,0),INK,4.0,true)
	draw_line(Vector2(-9,0),Vector2(8,0),SUN,1.7,true)
	draw_circle(Vector2(-9,0),2.6,SUN)
	draw_circle(Vector2(-9,0),1.5,RUBY)
	var petals:=PackedVector2Array([Vector2(12,-10),Vector2(5,-4),Vector2(5,4),Vector2(12,9)])
	draw_polyline(petals,INK,4.0,true)
	draw_polyline(petals,SUN,2.4,true)
	draw_circle(Vector2(7,0),3.7,SUN)
	draw_circle(Vector2(7,0),2.4,RUBY)
	var light_pos:=Vector2(14+glint*47, -maxf(0,glint-0.60)*19)
	var sparkle:=sin(glint*PI)
	draw_line(light_pos-Vector2(0,6*sparkle),light_pos+Vector2(0,6*sparkle),Color(LIGHT,sparkle),1,true)
	draw_circle(light_pos,1.6*sparkle,LIGHT)
	draw_set_transform(Vector2.ZERO)

