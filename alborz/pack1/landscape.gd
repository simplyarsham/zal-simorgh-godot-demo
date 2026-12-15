extends Node2D
const SKIES = [preload("nest.png"),preload("forest.png"),preload("gorge.png"),preload("cliffs.png")]
const CLOUD = preload("res://art/world/cloud.png")
var g

func _draw():
	var pan = g.camera.position-Vector2(640,360)
	var stage = clampf(pan.x/1120.0,0,8)
	var drift = Vector2(-stage*23,-99+stage*11)
	draw_texture_rect(SKIES[0],Rect2(drift,Vector2(1504,846)),false)
	for j in 3:
		var t = smoothstep([0,4,6][j],[1,5,7][j],stage)
		if t>0: draw_texture_rect(SKIES[j+1],Rect2(drift,Vector2(1504,846)),false,Color(1,1,1,t))
	draw_rect(Rect2(0,0,1280,720),Color("0a254646"))
	if stage>7: draw_rect(Rect2(0,0,1280,720),Color("e67142",0.15*(stage-7)))
	var t = 0 if g.cfg.reduced else g.clock
	for j in 4:
		draw_texture_rect(CLOUD,Rect2(fposmod(j*593-t*7-pan.x*0.12,2080)-650,140+j*151,610,108),false,Color("fff1d451"))
	for j in 38:
		var at = Vector2(fposmod(j*217+t*(8+j%8)-pan.x*0.25,1300)-10,fposmod(j*149-t*(3+j%3)+sin(t+j)*8-pan.y*0.16,740)-10)
		draw_circle(at,1+j%3*0.6,Color("ffeaad98"))
