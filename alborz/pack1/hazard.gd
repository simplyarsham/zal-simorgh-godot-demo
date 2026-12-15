extends Node2D

const ATLAS = preload("wild.png")
const SEQUENCE = [0,0,0,0,0,1,1,1,1,2,3,2,3,2,3,2,3,2,3,2,0,0,0,0]
var start: Vector2
var travel: float
var kind: int
var frame = 0
var active = false
var direction = 1

func step(t):
	var beat = fmod(t+start.x/500,4.8)
	direction = 1 if beat<2.4 else -1
	var tick = int(fmod(beat,2.4)*10)
	var phase = clampf((fmod(beat,2.4)-0.9)/1.1,0,1)
	position = start + Vector2(travel*(phase if direction==1 else 1-phase),-21-115*sin(PI*phase)*kind)
	active = tick>=9 and tick<20
	var next = SEQUENCE[tick]
	if next!=frame:
		frame = next
		queue_redraw()

func _ready():
	texture_filter = TEXTURE_FILTER_LINEAR_WITH_MIPMAPS

func _draw():
	if frame==1:
		draw_line(Vector2(0,-39),Vector2(0,-55),Color("251733"),9)
		draw_line(Vector2(0,-39),Vector2(0,-55),Color("ffcc60"),5)
		draw_circle(Vector2(0,-32),4,Color("ffcc60"))
	var cell = ATLAS.get_size()/Vector2(4,2)
	draw_texture_rect_region(ATLAS,Rect2(-34,-35,68,68),Rect2(Vector2(frame,kind)*cell,cell))
