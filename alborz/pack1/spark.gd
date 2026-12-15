extends CharacterBody2D

const SPEED = 355.0
const UP = 690.0
var grace = 0.0
var buffer = 0.0
var dash_buffer = 0.0
var dash_axis = Vector2.ZERO
var takeoff = Vector2.ZERO
var trail = []
var ghost_age = 0.0
var air = true
var charged = true
var dash = 0.0
var roll = 0.0
var guard = false
var immune = 0.0
const GRIP_TIME = 1.35
var grip = GRIP_TIME
var gripping = false
var wall = 0.0
var normal_x = 0.0
var lock = 0.0
var facing = 1
var motion = preload("zal_motion.gd").new()
var breath = 0
var healing = 0.0
var parry = 0.0
var strike = 0.0
var combo = 0
var combo_left = 0.0
var powerful = false
var swing = 0
var aim = Vector2.RIGHT
var reduced = false
var matte = ShaderMaterial.new()
signal restored
var gliding = false
var fresh = true
signal note(pitch)

func _ready():
	matte.shader = preload("paper_key.gdshader")
	texture_filter = TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	var c = CollisionShape2D.new()
	c.shape = RectangleShape2D.new()
	c.shape.size = Vector2(28,52)
	c.position.y = -10
	add_child(c)
	floor_snap_length = 5
	platform_on_leave = PLATFORM_ON_LEAVE_DO_NOTHING
	z_index = 5

func reset(at):
	motion = preload("zal_motion.gd").new()
	healing = 0
	parry = 0
	strike = 0
	combo_left = 0
	facing = 1
	queue_redraw()
	position = at - Vector2(0,18)
	velocity = Vector2.ZERO
	gliding = false
	dash = 0
	roll = -1
	lock = 0
	grace = 0
	buffer = 0
	dash_buffer = 0
	trail.clear()
	grip = GRIP_TIME
	gripping = false
	wall = 0
	guard = false
	air = true
	charged = true
	fresh = true
	immune = 1.0

func move(dt,wind):
	var axis = Input.get_axis("west","east")
	var grounded = is_on_floor() and not fresh and velocity.y >= 0
	var held = Input.is_action_pressed("hop")
	if abs(axis) > 0.2 and strike<=0 and roll<=0 and dash<=0: facing = sign(axis)
	grace = 0.115 if grounded else maxf(0,grace-dt)
	buffer = 0.14 if Input.is_action_just_pressed("hop") else maxf(0,buffer-dt)
	wall = maxf(0,wall-dt)
	if is_on_wall() and not fresh:
		normal_x = get_wall_normal().x
		wall = 0.12
	fresh = false
	immune -= dt
	lock -= dt
	dash -= dt
	roll -= dt
	gripping = false
	if grounded and dash <= 0:
		grip = GRIP_TIME
		air = true
		charged = true
	strike -= dt
	combo_left -= dt
	parry -= dt
	guard = Input.is_action_pressed("shield") and grounded and roll<=0 and strike<=0 and dash<=0
	if guard and Input.is_action_just_pressed("shield"): parry = 0.18
	if strike<=0 and roll<=0 and dash<=0 and Input.is_action_just_pressed("gust"):
		powerful = guard and breath==3
		if powerful: breath = 0
		guard = false
		combo = 1 if combo_left>0 and combo==0 else 0
		combo_left = 0.63
		strike = 0.29
		swing += 1
		aim = Vector2(facing,0)
		if Input.is_action_pressed("north"): aim = Vector2.UP
		elif not grounded and Input.is_action_pressed("south"): aim = Vector2.DOWN
		note.emit(698 if powerful else 349+combo*91)
	if grounded and breath==3 and Input.is_action_pressed("heal") and absf(axis)<0.1 and strike<=0 and not held and roll<=0 and dash<=0 and motion.hurt<=0:
		healing += dt
		if healing>=0.68:
			restored.emit()
			healing = 0
	else: healing = 0
	if grounded and Input.is_action_just_pressed("dodge") and roll < -0.3 and strike<=0:
		guard = false
		roll = 0.24
		immune = 0.32
		velocity.x = facing*580
		note.emit(330)
	# Remember a press just before touchdown or a refill, including its direction.
	dash_buffer = maxf(0,dash_buffer-dt)
	if Input.is_action_just_pressed("surge"):
		dash_buffer = 0.105
		var axis2 = Input.get_vector("west","east","north","south")
		dash_axis = Vector2(facing,0) if axis2.length()<0.3 else Vector2.from_angle(snappedf(axis2.angle(),PI/4))
	if dash_buffer>0 and charged and dash<=0 and strike<=0:
		dash_buffer = 0
		guard = false
		lock = 0
		if absf(dash_axis.x)>0.1: facing = sign(dash_axis.x)
		motion.flip = 0
		ghost_age = 0.0
		dash = 0.15
		roll = 0
		charged = false
		velocity = dash_axis*1100
		note.emit(824)
	if dash<=0:
		if buffer>0 and (grace>0 or wall>0 or air):
			guard = false
			if grace<=0 and wall>0:
				velocity.x = normal_x*430
				facing = sign(normal_x)
				lock = 0.12
				motion.flip = 0
			elif grace<=0:
				air = false
				motion.flip = 0.32
				takeoff = position+Vector2(0,16)
			velocity.y = -UP
			wall = 0
			grace = 0
			buffer = 0
			roll = 0
			note.emit(440 if air else 660)
		if Input.is_action_just_released("hop") and velocity.y < -300 and velocity.y > -750:
			velocity.y = -300
		if lock<=0 and roll<=0:
			velocity.x = move_toward(velocity.x,axis*(95 if guard else SPEED),dt*3600)
		gliding = held and velocity.y>0 and not grounded
		var falling = 210 if gliding else 910
		if wall>0 and axis*normal_x<0: falling = 105
		velocity.y = minf(falling,velocity.y+dt*1700)
		# Shield doubles as a voluntary handhold. Kicking off never spends the air jump.
		if not grounded and wall>0 and is_on_wall() and grip>0 and lock<=0 and strike<=0 and Input.is_action_pressed("shield") and axis*normal_x<=0:
			gripping = true
			gliding = false
			velocity.x = -normal_x*45
			facing = sign(-normal_x)
			velocity.y = Input.get_axis("north","south")*132
			grip = maxf(0,grip-dt*(1.0 if velocity.y<0 else 0.55))
		elif not grounded and wind.x>0 and axis>=0:
			velocity.x = maxf(velocity.x,wind.x + maxf(axis,0)*SPEED)
	else:
		gliding = false
	# Clear a shallow overhang when only a few pixels of the head would clip.
	if velocity.y<0 and test_move(global_transform,Vector2(0,velocity.y*dt)):
		for offset in [2,-2,4,-4]:
			var nudge = Vector2(offset,0)
			if not test_move(global_transform,nudge) and not test_move(global_transform.translated(nudge),Vector2(0,velocity.y*dt)):
				position += nudge
				break
	move_and_slide()
	if not is_on_wall(): gripping = false
	if dash>0 and dash<=dt: velocity = velocity.limit_length(355)
	for ghost in trail: ghost.life -= dt
	while not trail.is_empty() and trail.front().life<=0: trail.pop_front()
	if dash>0 and not reduced:
		ghost_age -= dt
		if ghost_age<=0:
			ghost_age += 0.048
			trail.append({"pos":position,"dir":facing,"life":0.16})
	motion.tick(self,dt)
	material = matte if motion.sheet==4 else null
	queue_redraw()

func hits(point, radius=0):
	if strike<=0.045 or strike>0.245: return false
	var offset = point-position+Vector2(0,12)
	var along = aim.dot(offset)
	return along>=-radius and along<reach()+radius and absf(aim.cross(offset))<43+radius

func reach():
	return 181 if powerful else 109 if combo else 89

func gain():
	breath = mini(breath+1,3)
	note.emit(880 if breath==3 else 587)

func _draw():
	if is_on_floor():
		draw_set_transform(Vector2(0,16),0,Vector2(1,0.18))
		draw_circle(Vector2.ZERO,21,Color("16233177"))
	draw_set_transform(Vector2.ZERO)
	if not reduced:
		for ghost in trail:
			draw_set_transform(ghost.pos-position,0,Vector2(ghost.dir,1))
			draw_texture_rect_region(motion.GAIT,Rect2(-38,-53,77,77),Rect2(0,311,313,308),Color(0.35,1.0,0.94,ghost.life*2.35))
		draw_set_transform(Vector2.ZERO)
	if dash>0 and not reduced:
		for i in 4:
			var offset = Vector2(0,-12+i*7)
			draw_line(offset,offset-velocity.normalized()*(65+i*10),Color("a7ffec77"),2,true)
	if motion.flip>0 and not reduced:
		var u = 1.0-motion.flip/0.32
		draw_set_transform(takeoff-position,0,Vector2(1,0.28))
		draw_arc(Vector2.ZERO,14+34*u,0,TAU,32,Color(Color("94fff0"),1-u),4,true)
		draw_set_transform(Vector2.ZERO)
	# A small pair of cyan motes on the scarf marks a ready dash.
	if gripping:
		var base = Vector2(-facing*32,7)
		draw_line(base,base+Vector2(0,-38),Color("0d1d35"),6,true)
		draw_line(base,base+Vector2(0,-38*grip/GRIP_TIME),Color("a4fff2") if grip>0.38 else Color("ff9c6c"),3,true)
	elif charged and not is_on_floor():
		for j in 2:
			draw_circle(Vector2(-facing*(36+j*7),-20+j*3),3-j,Color("98fff5"))
	motion.paint(self)
	if strike>0:
		var t = 1.0-strike/0.29
		var c = Color("ffcf74") if powerful else Color("adfff1")
		var angle = aim.angle()
		for j in 3:
			var radius = maxf(2,reach()*smoothstep(0,0.68,t)-j*13)
			var spread = (0.85-j*0.12)*sin(t*PI)
			draw_arc(Vector2(0,-12),radius,angle-spread,angle+spread,22,Color(c,sin(t*PI)*(1-j*0.21)),5-j,true)
	if guard:
		var a = 0 if facing==1 else PI
		draw_arc(Vector2(0,-14),42,a-1.12,a+1.12,26,Color("fff6c4") if parry>0 else Color("72eacd"),4,true)
	if healing>0: draw_arc(Vector2(0,-14),44,-PI/2,-PI/2+TAU*healing/0.68,44,Color("ffe199"),3,true)
