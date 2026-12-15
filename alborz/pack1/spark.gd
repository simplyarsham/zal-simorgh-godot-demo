extends CharacterBody2D

const RUN = 320.0
const JUMP = 615.0
const GRAVITY = 1800.0
const BURST = 0.15
const GRIP = 1.18
signal cue(key)
var motion = preload("zal_motion.gd").new()
var facing = 1
var reduced = false
var air = true
var capacity = 1
var charges = 1
var gripping = false
var sliding = false
var grip = GRIP
var grace = 0.0
var buffer = 0.0
var wall = 0.0
var normal_x = 0.0
var lock = 0.0
var dash = 0.0
var dash_buffer = 0.0
var direction = Vector2.RIGHT
var spring_time = 0.0
var stride = 0.0
var fresh = true
var landing_boost = 0.0
var after = []
var jump_at = Vector2.ZERO

func _ready():
	texture_filter = TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	var shape = CollisionShape2D.new()
	shape.shape = RectangleShape2D.new()
	shape.shape.size = Vector2(24,50)
	shape.position.y = -9
	add_child(shape)
	floor_snap_length = 4
	platform_on_leave = PLATFORM_ON_LEAVE_ADD_UPWARD_VELOCITY
	z_index = 5

func reset(at):
	position = at-Vector2(0,16)
	velocity = Vector2.ZERO
	motion = preload("zal_motion.gd").new()
	facing = 1
	dash = 0
	dash_buffer = 0
	buffer = 0
	lock = 0
	grace = 0
	wall = 0
	landing_boost = 0
	spring_time = 0
	gripping = false
	sliding = false
	fresh = true
	after.clear()
	refresh()
	show()
	queue_redraw()

func refresh():
	charges = capacity
	air = true
	grip = GRIP

func bounce():
	refresh()
	dash = 0
	grace = 0
	wall = 0
	spring_time = 0.32
	velocity.y = -1020
	cue.emit("spring")

func move(dt):
	var axis = Input.get_axis("west","east")
	var grounded = not fresh and is_on_floor() and velocity.y>=0
	var touching = not fresh and is_on_wall()
	var was_gripping = gripping
	gripping = false
	sliding = false
	if touching:
		normal_x = get_wall_normal().x
		wall = 0.105
	else: wall = maxf(0,wall-dt)
	fresh = false
	spring_time -= dt
	lock -= dt
	landing_boost -= dt
	grace = 0.105 if grounded else maxf(0,grace-dt)
	buffer = 0.115 if Input.is_action_just_pressed("hop") else maxf(0,buffer-dt)
	dash_buffer = maxf(0,dash_buffer-dt)
	if dash>0:
		dash = maxf(0,dash-dt)
		if dash<0.0001:
			dash = 0
			velocity = direction*RUN
			if grounded and direction.y>=0 and absf(direction.x)>0.1: landing_boost = 0.09
	if grounded and dash<=0: refresh()
	if absf(axis)>0.2 and lock<=0 and dash<=0: facing = sign(axis)
	if Input.is_action_just_pressed("surge") and dash<=0:
		dash_buffer = 0.105
		var aim = Input.get_vector("west","east","north","south")
		direction = Vector2(facing,0) if aim.length()<0.3 else Vector2.from_angle(snappedf(aim.angle(),PI/4))
	if dash_buffer>0 and charges>0 and dash<=0:
		dash_buffer = 0
		charges -= 1
		dash = BURST
		lock = 0
		if absf(direction.x)>0.1: facing = sign(direction.x)
		velocity = direction*1140
		motion.flip = 0
		cue.emit("rush")
	if dash<=0:
		if buffer>0 and (grace>0 or wall>0 or air):
			velocity.y = -JUMP
			spring_time = 0
			motion.flip = 0
			var action = "leap"
			if grace>0:
				if landing_boost>0 and absf(axis)>0.1:
					velocity.x = axis*480
					lock = 0.13
					landing_boost = 0
			elif wall>0:
				velocity.x = normal_x*382
				facing = sign(normal_x)
				lock = 0.135
			else:
				air = false
				motion.flip = 0.30
				jump_at = position+Vector2(0,16)
				action = "rise"
			wall = 0
			grace = 0
			buffer = 0
			cue.emit(action)
		if Input.is_action_just_released("hop") and velocity.y < -285 and spring_time<=0:
			velocity.y = -285
		if lock<=0: velocity.x = move_toward(velocity.x,axis*RUN,dt*(4200 if grounded else 3100))
		gripping = touching and wall>0 and not grounded and grip>0 and lock<=0 and Input.is_action_pressed("grab") and axis*normal_x<=0
		sliding = touching and not grounded and axis*normal_x<0 and velocity.y>0 and lock<=0
		if gripping:
			if not was_gripping: cue.emit("grit")
			velocity = Vector2(-normal_x*55,Input.get_axis("north","south")*164)
			facing = sign(-normal_x)
			grip = maxf(0,grip-dt*(1 if velocity.y<0 else 0.47))
			motion.flip = 0
			if grip==0: cue.emit("grit")
		else:
			if was_gripping and not touching and velocity.y<0 and lock<=0 and grip>0:
				# Carry the hands over the lip and place the boots on the shelf.
				velocity = Vector2(facing*205,-325)
				lock = 0.12
			var apex = absf(velocity.y)<86 and Input.is_action_pressed("hop")
			velocity.y = minf(110 if sliding else 865,velocity.y+GRAVITY*dt*(0.6 if apex else 1.0))
	if velocity.y<0 and test_move(global_transform,Vector2(0,velocity.y*dt)):
		for offset in [2,-2,4,-4]:
			var nudge = Vector2(offset,0)
			if not test_move(global_transform,nudge) and not test_move(global_transform.translated(nudge),Vector2(0,velocity.y*dt)):
				position += nudge
				break
	var speed_y = velocity.y
	move_and_slide()
	if is_on_floor() and not grounded and speed_y>180: cue.emit("land")
	if (is_on_floor() and absf(velocity.x)>80) or (gripping and absf(velocity.y)>60):
		stride += dt
		if stride>0.22:
			cue.emit("grit" if gripping else "step")
			stride = 0
	for ghost in after: ghost.life -= dt
	while not after.is_empty() and after.front().life<=0: after.pop_front()
	motion.tick(self,dt)
	if dash>0 and not reduced and (after.is_empty() or position.distance_to(after.back().pos)>43):
		after.append({"pos":position,"dir":facing,"life":0.115,"pose":motion.pose})
	queue_redraw()

func _draw():
	if is_on_floor():
		draw_set_transform(Vector2(0,16),0,Vector2(1,0.2))
		draw_circle(Vector2.ZERO,19,Color("16233185"))
		draw_set_transform(Vector2.ZERO)
	if not reduced:
		for ghost in after:
			motion.special(self,ghost.pose,ghost.pos-position,ghost.dir,Color(0.65,0.98,1,ghost.life*2.7))
		if motion.flip>0:
			var u = 1-motion.flip/0.30
			for i in 6:
				var p = jump_at-position+Vector2((i-2.5)*u*24,15*u+sin(i)*10)
				draw_line(p,p+Vector2(8*(i-2.5),12)*(1-u),Color(Color("ffdf93"),1-u),2,true)
	motion.paint(self)
