extends Node2D
# Painted regions measured from the walkable lip. The collision origin is y=0.
const HILLS = preload("foothills.png")
const RUINS = preload("ruins.png")
const ROCK = preload("ledge.png")
const PILLAR = preload("crag.png")
const LOG = preload("log.png")
const FLOWERS = preload("res://art/world/flowers.png")
const GRASS = preload("res://art/world/grass.png")
var w: float
var h: float
var region: int
var variant: int
var moving: bool

func build(rect:Rect2, chapter:int):
	w = rect.size.x
	h = rect.size.y
	region = chapter
	moving = get_parent() is AnimatableBody2D
	variant = int(rect.position.x/21)
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	queue_redraw()

func _draw():
	if h<=30 and not moving and region!=1:
		var branch = region==0
		if branch:
			if w>330:
				draw_texture_rect_region(RUINS,Rect2(-2,-6,w+4,65),Rect2(18,418,1490,180))
				return
		draw_texture_rect_region(HILLS,Rect2(-3,-16 if branch else -9,w+6,84 if branch else 74),Rect2(2,180,621,309) if branch else Rect2(633,200,621,273))
		return
	if region==1 and h<=30:
		var crop = clampf(w*3,400,1490)
		draw_texture_rect_region(RUINS,Rect2(-2,-6,w+4,65),Rect2(768-crop/2,418,crop,180))
		for x in [12,w-12]:
			draw_texture_rect_region(RUINS,Rect2(x-6,-6,12,25),Rect2(226,421,31,76))
		return
	if h<=30:
		draw_texture_rect_region(LOG,Rect2(-3,-4,w+6,44),Rect2(34,228,2112,310))
		return
	if region==1:
		# Course the masonry from a common baseline, keeping the cap flush with the collider.
		var parts = ceili(w/465.0)
		var span = w/parts
		for j in parts:
			var crop = minf(1460,span*3.1)
			for row in ceili((h-80)/88.0):
				var tint = Color.WHITE.lerp(Color("23334a"),minf(0.9,0.27+row*0.19))
				draw_texture_rect_region(RUINS,Rect2(j*span,80+row*88,span,89),Rect2(43,171,crop,166),tint)
			draw_texture_rect_region(RUINS,Rect2(j*span,-18,span,112),Rect2(35,0,crop,346))
	elif h<90:
		draw_texture_rect_region(preload("painted/ridge.png"),Rect2(-7,-16,w+14,h+24),Rect2(9,482,412,249))
	elif h<800:
		draw_texture_rect_region(PILLAR,Rect2(-2,-2,w+4,h+5),Rect2(141,101,546,minf(1726,546*h/w)))
	else:
		var depth = clampf(w*0.41,107,225)
		# Overlap the cap and the recessed stone foundation.
		var count = ceili(w/205)
		for j in count:
			var width = w/count
			var start = depth*0.24
			var color = Color("77798b")
			for row in ceili((h-start)/510.0):
				var top = start+row*510
				var height = minf(512,h-top)
				var sample_h = 1380*height/512
				var sample_y = 280+(j%3)*137
				if row%2: sample_y += 1380-sample_h
				draw_texture_rect_region(PILLAR,Rect2(width*j-2,top,width+4,-height if row%2 else height),Rect2(145,sample_y,535,sample_h),color)
		draw_polygon([Vector2(0,depth*0.25),Vector2(w,depth*0.25),Vector2(w,h),Vector2(0,h)],[Color("06162d00"),Color("06162d00"),Color("06162dbb"),Color("06162dbb")])
		draw_texture_rect_region(ROCK,Rect2(-5,-depth*0.126,w+10,depth*1.13),Rect2(30,155,1864,513))
	if w>=220:
		var clump = 54 + variant%27
		var place = 7 if variant%2 else w-clump-7
		draw_texture_rect_region(HILLS,Rect2(place,6-clump*0.7,clump,clump*0.74),Rect2(10,697,598,502))
	for i in int(w/145):
		var x = 20+fposmod((i+1)*337+variant*83,w-40)
		var d = 32+(i*31+variant)%30
		draw_texture_rect(GRASS if (i+variant)%3 else FLOWERS,Rect2(x-d/2,-d*0.68,d,d*0.74),false)
