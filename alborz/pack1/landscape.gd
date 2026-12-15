extends Node2D
const GORGE = preload("gorge.png")
const scenes = [preload("nest.png"),preload("forest.png"),preload("cliffs.png")]
const cloud = preload("res://art/world/cloud.png")
var g
func _draw():
	var i = g.id
	var pan = g.camera.position if g.world.visible else Vector2(640,360)
	var offset = Vector2(-clampf((pan.x-640)*0.043,0,222),-100+clampf((360-pan.y)*0.06,0,99))
	if not g.world.visible: offset = Vector2.ZERO
	if i!=0 or pan.x<4900:
		draw_texture_rect(scenes[i],Rect2(offset,Vector2(1504,846) if g.world.visible else Vector2(1280,720)),false)
	if g.world.visible and i==0:
		var blend = smoothstep(2200,4900,pan.x)
		if blend>0:
			var drift = Vector2(-clampf((pan.x-2200)*0.024,0,350),-80-clampf(pan.y*0.16,-78,85))
			draw_texture_rect(GORGE,Rect2(drift,Vector2(1632,918)),false,Color(1,1,1,blend))
	if i==0 and g.world.visible:
		var forest = smoothstep(3180,4540,pan.x)*(1-smoothstep(5430,6830,pan.x))
		if forest>0: draw_texture_rect(scenes[1],Rect2(offset,Vector2(1504,846)),false,Color(1,1,1,forest))
		var ridge = smoothstep(10700,13500,pan.x)
		if ridge>0: draw_texture_rect(scenes[2],Rect2(offset,Vector2(1504,846)),false,Color(1,1,1,ridge))
		if absf(pan.x-8250)<1300:
			var axle = Vector2(8250,345)-pan+Vector2(640,360)
			draw_set_transform(axle,g.mill.wheel)
			preload("nest_mechanisms.gd").art(self,0,Rect2(-201,-199,402,398))
			draw_set_transform(Vector2.ZERO)
	if i==1 and g.world.visible:
		var shade = 0.18+0.28*(0.5+0.5*cos(pan.x*0.00121-1.6))
		draw_rect(Rect2(0,0,1280,720),Color("051a32",shade))
		for j in 4:
			var crown = Vector2(fposmod(j*1007-pan.x*0.21,3880)-465,575+j%2*78-pan.y*0.04)
			draw_texture_rect_region(g.decor.WAY,Rect2(crown,Vector2(510,400)),Rect2(4,651,675,547),Color("203f50ab"))
	if g.world.visible: draw_rect(Rect2(0,0,1280,720),Color("0c23423c"))
	var t = 0 if g.cfg.reduced else g.clock
	if i!=1:
		for j in 4:
			draw_texture_rect(cloud,Rect2(fposmod(j*593-t*7,1920)-530,180+j*127,610,108),false,Color("fff1d451"))
	for j in 48:
		var at = Vector2(fposmod(j*217+t*(8+j%8)-pan.x*0.25,1280),fposmod(j*149-t*(3+j%3)+sin(t+j)*8-pan.y*0.16,720))
		draw_circle(at,1+j%3*0.6,Color("ffeaad98"))
