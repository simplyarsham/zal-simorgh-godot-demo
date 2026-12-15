extends RefCounted

# Registered at the soles, independent of the physics body and jumps.
const REBOUND = preload("painted/rebound.png")
var flip = 0.0
const AIR = preload("painted/air.png")
const GAIT = preload("painted/gait.png")
const REST = preload("painted/rest.png")
const STORY = preload("painted/story.png")
const GUST = preload("painted/gust.png")
const FEET = [
	[157,172,150,149,155,171,150,148,160,157,158,153,157,155,156,155],
	[171,161,162,146,144,157,166,166,165,158,159,172,168,152,164,167],
	[173,174,176,174,175,175,175,175,177,172,174,175,173,173,170,171],
	[169,164,170,166,168,163,160,161,170,153,164,152,165,163,166,162],
	[159,151,154,158,171,157,150,151,172,158,160,154,164,147,155,157]
]
const TOP = [[0,311,619,934,1254],[0,307,617,934,1254],[0,312,625,939,1254],[0,311,624,938,1254],[0,313,627,941,1254]]
const BASE = [[282,287,287,291,281,288,286,292,291,291,291,291,290,290,290,290],
	[294,294,294,292,303,302,278,286,299,302,310,308,302,302,302,302],
	[300,300,300,300,301,301,301,301,301,301,301,301,300,300,300,300],
	[305,305,305,305,306,306,306,306,305,305,305,305,305,305,305,305],
	[291,291,291,291,294,294,293,293,291,291,296,296,260,259,260,262]]
var sheet = 2
var pose = 0
var stride = 0.0
var idle = 0.0
var grounded = true
var land = 0.0
var rise = 0.0
var gesture = 0.0
var hurt = 0.0

func set_pose(s, i):
	sheet = s
	pose = i

func act(who, emotion, t):
	if who!="زال" or t>1.45:
		set_pose(2,0)
	elif emotion=="happy":
		set_pose(2,[8,9,10,11,10,9][mini(int(t*5),5)])
	elif emotion=="wonder":
		set_pose(3,8+mini(int(t*3),2))
	else:
		set_pose(3,[0,1,2,3,2,1,0][mini(int(t*6),6)])

func tick(p, dt):
	hurt -= dt
	gesture -= dt
	land -= dt
	var floor_now = p.is_on_floor()
	flip = 0.0 if floor_now else maxf(0,flip-dt)
	if floor_now and not grounded: land = 0.16
	if p.velocity.y < -550: rise = 0
	else: rise += dt
	grounded = floor_now
	idle += dt
	if hurt>0: set_pose(4,10)
	elif p.roll>0: set_pose(4,12+clampi(int((0.24-p.roll)*17),0,3))
	elif p.healing>0: set_pose(4,11)
	elif p.strike>0:
		var step = clampi(int((0.29-p.strike)*15),0,3)
		if p.aim.y<0: set_pose(4,4+int(step>0))
		elif p.aim.y>0: set_pose(4,6+int(step>0))
		else: set_pose(4,step)
	elif p.guard: set_pose(4,9 if p.parry>0 else 8)
	elif p.dash>0: set_pose(0,4)
	elif p.gripping: set_pose(1,3 if absf(p.velocity.y)<5 or p.reduced else [3,4,5,4][int(idle*8)%4])
	elif flip>0 and not p.reduced: set_pose(5,clampi(int((0.32-flip)*12.5),0,3))
	elif not floor_now:
		if p.velocity.y<0: set_pose(1,clampi(3+int(rise*14),3,7))
		elif p.gliding: set_pose(1,8+int(idle*5)%2)
		else: set_pose(1,10+int(p.velocity.y>450))
	elif gesture>0: set_pose(2,[12,13,14,15,14,13][clampi(int((0.42-gesture)*14),0,5)])
	elif land>0 and absf(p.velocity.x)<80: set_pose(1,clampi(12+int((0.16-land)*24),12,15))
	elif absf(p.velocity.x)>20:
		var walk = absf(p.velocity.x)<180
		stride = fmod(stride+dt/(0.74 if walk else 0.57),1.0)
		set_pose(0,(8 if walk else 0)+int(stride*8))
	else:
		set_pose(2,[0,1,2,3,4,5,6,7][int(fmod(idle,3.3)/3.3*8)] if fmod(idle,3.3)<2.16 else 7)

func paint(p):
	if sheet==5:
		# Register at the torso through the inversion, not the soles.
		var pivots = [Vector2(346,291),Vector2(369,304),Vector2(328,277),Vector2(379,300)]
		var src = Rect2(639*(pose%2),610*(pose/2),639 if pose%2==0 else 615,610)
		p.draw_set_transform(Vector2(0,-14),0,Vector2(p.facing,1))
		p.draw_texture_rect_region(REBOUND,Rect2(-pivots[pose]*0.128,src.size*0.128),src)
		p.draw_set_transform(Vector2.ZERO)
		return
	var row = pose/4
	var src = Rect2(floorf((pose%4)*313.5),TOP[sheet][row],313,TOP[sheet][row+1]-TOP[sheet][row])
	var size = 0.245
	var box = Rect2(-FEET[sheet][pose]*size,16-BASE[sheet][pose]*size,src.size.x*size,src.size.y*size)
	p.draw_set_transform(Vector2.ZERO,0,Vector2(p.facing,1))
	var tex = [GAIT,AIR,REST,STORY,GUST][sheet]
	p.draw_texture_rect_region(tex,box,src,Color("ffb098") if hurt>0 else Color(1.09,1.05,1.03))
	p.draw_set_transform(Vector2.ZERO)
