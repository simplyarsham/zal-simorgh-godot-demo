extends CharacterBody2D

signal effect(kind: String, at: Vector2)
const ART = preload("res://zal.tscn")
const SIZE := 0.225
const SPEED := 350.0
var art := ART.instantiate() as Node2D
var anim: AnimationPlayer
var max_x := 1268.0
var in_combat := false
var attack_kind := 1
var roll := 0.0
var roll_dir := 1.0
var attack_pose := 0.0
var blocking := false
var winding := 0.0
var face := 1.0
var grace := 0.0
var buffer := 0.0
var wall_grace := 0.0
var wall_side := 0.0
var grounded_now := false
var touching_wall := false
var kick := 0.0
var dash := 0.0
var chapter := 0
var air_jump := false
var wind := 0.0
var ready_dash := false
var impact := 0.0
var stride := 0.0
var age := 0.0
var cuttable := false
var drifting := false
var sliding := false
var ghosts: Array[Node2D] = []
var ghost_index := 0

const PAINT := preload("res://scripts/zal_paint.gdshader")
const Feather := preload("res://scripts/zal_feather.gd")
var feather := Feather.new()
var blade_rotation := 0.0
var strike_side := 1.0
var last_strike := 0.0
var display_floor := true
var wing_clock := 0.0
var paints: Array[ShaderMaterial] = []
static var source: Dictionary = {}

func _prepare_paint(rig: Node2D):
	var parts: Dictionary = {"hair":1,"scarf":2,"robe":3,"head":4}
	for node in rig.find_children("*","Sprite2D",true,false):
		var paint := node as Sprite2D
		var key := paint.texture.resource_path
		if not source.has(key):
			var image := paint.texture.get_image()
			if image.is_compressed(): image.decompress()
			image.fix_alpha_edges()
			image.generate_mipmaps()
			source[key] = ImageTexture.create_from_image(image)
		paint.texture = source[key]
		paint.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		paint.material = paints[parts.get(String(paint.get_parent().name),0)]

func _ready():
	for i in 5:
		var mat:=ShaderMaterial.new()
		mat.shader=PAINT
		mat.set_shader_parameter("part",i)
		paints.append(mat)
	_prepare_paint(art)
	add_child(feather)
	feather.z_index=14
	var keys = {"strike":[KEY_J],"evade":[KEY_K],"counter":[KEY_L],"spell":[KEY_I],"leftward":[KEY_A,KEY_LEFT], "rightward":[KEY_D,KEY_RIGHT], "north":[KEY_W,KEY_UP], "south":[KEY_S,KEY_DOWN], "leap":[KEY_SPACE,KEY_C], "burst":[KEY_X,KEY_SHIFT], "retry":[KEY_R], "pause_game":[KEY_ESCAPE], "call_bird":[KEY_E], "advance":[KEY_ENTER,KEY_KP_ENTER]}
	for action in keys:
		if InputMap.has_action(action):
			continue
		InputMap.add_action(action)
		for code in keys[action]:
			var event := InputEventKey.new()
			event.physical_keycode = code as Key
			InputMap.action_add_event(action,event)
	var shape := RectangleShape2D.new()
	shape.size = Vector2(24,62)
	var collider := CollisionShape2D.new()
	collider.shape = shape
	collider.position.y = -31
	add_child(collider)
	motion_mode = MOTION_MODE_FLOATING
	wall_min_slide_angle = 0
	add_child(art)
	art.position.y = -1
	anim = art.get_node("AnimationPlayer")
	anim.callback_mode_process = AnimationMixer.ANIMATION_CALLBACK_MODE_PROCESS_MANUAL
	for i in 4:
		var ghost := ART.instantiate() as Node2D
		ghost.get_node("AnimationPlayer").active = false
		_prepare_paint(ghost)
		ghost.top_level = true
		ghost.z_index = -1
		ghost.hide()
		add_child(ghost)
		ghosts.append(ghost)

func reset_at(at: Vector2):
	grounded_now = false
	roll=0
	attack_pose=0
	blocking=false
	winding=0
	modulate=Color.WHITE
	touching_wall = false
	position = at
	velocity = Vector2.ZERO
	grace = 0.1
	buffer = 0
	wall_grace = 0
	kick = 0
	dash = 0
	ready_dash = chapter >= 3
	air_jump = chapter >= 1
	face = 1
	impact = 0
	wing_clock=0
	last_strike=0
	drifting=false
	sliding=false
	cuttable = false
	for ghost in ghosts:
		ghost.hide()
	_pose(0.016,true)

func fling(direction: float):
	velocity = Vector2(direction*550,-750)
	kick = 0.44
	grace = 0
	wall_grace = 0
	grounded_now = false
	cuttable = false
	air_jump = true
	effect.emit("burst",position)

func _physics_process(dt: float):
	age += dt
	var axis := Input.get_axis("leftward","rightward")
	var held := Input.is_action_pressed("leap")
	var floor_now := grounded_now
	grace = 0.105 if floor_now else maxf(0,grace-dt)
	buffer = 0.125 if Input.is_action_just_pressed("leap") else maxf(0,buffer-dt)
	wall_grace = maxf(0,wall_grace-dt)
	kick = maxf(0,kick-dt)
	if chapter>=2 and touching_wall and not floor_now:
		wall_grace = 0.115
	if axis and kick <= 0 and dash <= 0:
		face = signf(axis)
	if dash <= 0 and buffer > 0 and (grace > 0 or wall_grace > 0 or air_jump):
		if grace <= 0 and wall_grace <= 0:
			air_jump = false
			wing_clock=0.42
			effect.emit("burst",position)
		elif grace <= 0:
			velocity.x = wall_side * 405
			kick = 0.135
			face = wall_side
		buffer = 0
		grace = 0
		wall_grace = 0
		cuttable = true
		velocity.y = -680
		effect.emit("jump",position)
	if ready_dash and Input.is_action_just_pressed("burst"):
		var aim := Vector2(axis,Input.get_axis("north","south"))
		if aim == Vector2.ZERO:
			aim.x = face
		velocity = aim.normalized()*1120
		dash = 0.145
		kick = 0
		grace = 0
		ready_dash = false
		cuttable = false
		effect.emit("burst",position-Vector2(0,32))
	sliding = chapter>=2 and touching_wall and axis*wall_side < 0 and velocity.y > 0
	drifting = held and velocity.y > 0 and not sliding and not floor_now
	if dash <= 0:
		if kick <= 0:
			velocity.x = move_toward(velocity.x,axis*SPEED,dt*(4200 if floor_now else 2900))
		if cuttable and not held and velocity.y < -285:
			velocity.y = -285
		velocity.y = minf(velocity.y+dt*1700, 105 if sliding else (215 if drifting else 880))
	grounded_now = false
	touching_wall = false
	if roll>0:
		velocity.x=roll_dir*715
		roll=maxf(0,roll-dt)
	var remaining := (velocity+Vector2(wind if dash<=0 else 0.0,0))*dt
	for i in 3:
		var hit := move_and_collide(remaining)
		if not hit:
			break
		var normal := hit.get_normal()
		if normal.y < -0.7:
			grounded_now = true
		elif absf(normal.x)>0.7:
			touching_wall = true
			wall_side = signf(normal.x)
		velocity = velocity.slide(normal)
		remaining = hit.get_remainder().slide(normal)
		if remaining.is_zero_approx():
			break
	position.x = clampf(position.x,12,max_x)
	if position.y < 65:
		position.y = 65
		velocity.y = maxf(0,velocity.y)
	if dash > 0:
		dash = maxf(0,dash-dt)
		if dash <= 0:
			velocity = velocity.limit_length(355)
	if grounded_now and dash <= 0:
		ready_dash = chapter >= 3
		air_jump = chapter >= 1
		if not floor_now:
			impact = 1
			effect.emit("land",position)
		if absf(velocity.x)>100:
			stride -= dt
			if stride <= 0:
				effect.emit("step",position)
				stride = 0.17
	_pose(dt,grounded_now)

func _pose(dt:float, grounded:bool):
	impact=maxf(0,impact-dt*7)
	wing_clock=maxf(0,wing_clock-dt)
	var flying:=dash>0
	var motion:="run" if absf(velocity.x)>30 else "idle"
	if not grounded or flying: motion="jump"
	if anim.current_animation!=motion:
		anim.play(motion,0.06)
	anim.advance(dt*(1.24 if motion=="run" else 1.0))
	var wave:=sin(age*8)
	var pace:=clampf(absf(velocity.x)/SPEED,0,1)
	var stretch:=-0.16*impact if grounded else clampf(-velocity.y/6500,-0.05,0.1)
	var lean:=0.1*pace
	var side:=face
	var blade_target:=0.26+sin(age*3)*0.07
	var blade_length:=0.85
	var power:=clampf(winding/0.32,0,1)
	var sail:=drifting and not flying and not grounded
	var strike:=in_combat and attack_pose>0.0
	var hand:Node2D=art.get_node("robe/near_sleeve/near_forearm/near_hand")
	var arm:Node2D=art.get_node("robe/near_sleeve")
	var elbow:Node2D=arm.get_node("near_forearm")
	var other:Node2D=art.get_node("robe/far_sleeve")
	var scarf:Node2D=art.get_node("robe/scarf")
	var hair:Node2D=art.get_node("robe/head/hair")
	var knee:Node2D=art.get_node("near_thigh/near_shin")
	var thigh:Node2D=art.get_node("near_thigh")
	var far_thigh:Node2D=art.get_node("far_thigh")
	var offset:=Vector2(0,-0.5)
	var twist:=0.0
	if not grounded:
		var ascent:=clampf(-velocity.y/560,-1,1)
		arm.rotation=0.82 if not sail else 1.35+wave*0.15
		elbow.rotation=-0.38 if not sail else -0.07
		other.rotation=-1.38 if sail else -1.08
		thigh.rotation=-0.75-ascent*0.36
		knee.rotation=1.19
		far_thigh.rotation=0.43-ascent*0.17
		scarf.rotation=clampf(-0.2-velocity.y*0.0007,-0.74,0.2)+wave*0.1
		hair.rotation=-0.2-velocity.y*0.00051
		lean=0.16*pace
		if sliding:
			arm.rotation=-1.05
			elbow.rotation=-1.32
			other.rotation=-1.47
			thigh.rotation=-1.04
			knee.rotation=1.42
			lean=-0.09
			hair.rotation=-0.31
	if flying:
		lean=0.49
		stretch=-0.17 if absf(velocity.x)>500 else 0.1
		arm.rotation=1.43
		other.rotation=0.89
		elbow.rotation=-0.16
		thigh.rotation=0.34
		knee.rotation=0.63
		far_thigh.rotation=0.97
		scarf.rotation=0.51
		hair.rotation=0.33
		offset.y-=6
	# Different motion for the first cut, reverse cut, finisher, cast, lift and dive.
	if in_combat:
		if grounded and motion=="idle":
			far_thigh.rotation=-0.33
			thigh.rotation=0.22
			knee.rotation=0.08
			stretch-=0.041
			lean=0.04
			other.rotation=-0.74
		arm.rotation=-0.55-wave*0.07-pace*0.28
		elbow.rotation=-0.72
		blade_target=-0.33 if pace>0.1 else 0.29
		if blocking:
			arm.rotation=-0.97
			elbow.rotation=-1.31
			other.rotation=-1.65
			lean=0.14
			stretch-=0.14
			blade_target=-1.42
		elif strike:
			if last_strike<=0 or attack_pose>last_strike:
				strike_side=face
			side=strike_side
			var t:=clampf(1.0-attack_pose/0.23,0,1)
			var reach:=smoothstep(0.01,0.38,t)
			var settle:=smoothstep(0.50,1.0,t)
			var thrust:=reach*(1-settle)
			var opening:=1.0-reach
			var style:=clampi(attack_kind,1,6)
			var start:float=[-1.82,1.04,-2.36,-1.56,0.86,-1.8][style-1]
			var end:float=[0.6,-1.15,0.95,-0.06,-2.2,1.5][style-1]
			var sweep:=smoothstep(0.025,0.51,t)
			blade_target=lerpf(lerpf(start,end,sweep),0.29,settle)
			var rise:=lerpf(0.52,0.10,reach)
			if style==5: rise=-1.15
			if style==6: rise=1.18
			arm.rotation=lerpf(-1.48+rise,-0.60,settle)-0.25*opening
			elbow.rotation=lerpf(-0.13,-0.72,settle)-1.21*opening
			other.rotation=0.42+thrust
			lean=(0.24 if style!=3 else 0.36)*thrust-0.15*opening
			offset.x=side*thrust*(9 if style==3 else 5)
			stretch-=thrust*0.105
			blade_length=0.89+0.29*thrust
			art.get_node("robe/head").rotation=-lean*0.47
			if grounded:
				far_thigh.rotation=-0.39+thrust*0.17
				thigh.rotation=0.23+thrust*0.15
				knee.rotation=0.08
			scarf.rotation=0.2+thrust*0.35
			hair.rotation=0.18*thrust
		elif power>0:
			arm.rotation=lerpf(-0.5,0.52,power)
			elbow.rotation=-0.94
			lean=-0.11*power
			other.rotation=-1.29
			blade_target=-1.31-power*0.91
			stretch-=power*0.115
			scarf.rotation=0.2+wave*0.1
	last_strike=attack_pose
	var scale_factor:=SIZE*(1.09 if in_combat else 1.0)
	if roll>0:
		twist=roll_dir*TAU*(1-roll/0.265)
		scale_factor*=0.76
		offset=Vector2(0,-27)+Vector2(0,25).rotated(twist)
		thigh.rotation=-1.45
		knee.rotation=1.85
		far_thigh.rotation=-0.88
		arm.rotation=-0.42
		elbow.rotation=-1.77
		lean=0.05
	# Use basis vectors here. Node2D's negative-scale decomposition otherwise
	# flips rotation by PI while turning left, particularly after rolls.
	var bx:=Vector2.from_angle(twist)*side*(1-stretch*0.53)
	var by:=Vector2.from_angle(twist+PI/2+lean*side)*(1+stretch)
	art.transform=Transform2D(bx*scale_factor,by*scale_factor,offset)
	if in_combat and grounded and motion=="idle" and roll<=0:
		_plant(far_thigh)
		_plant(thigh)
	scarf.modulate=Color.WHITE if ready_dash or chapter<3 else Color("98a9de")
	for mat in paints:
		mat.set_shader_parameter("clock",age)
		mat.set_shader_parameter("wind",pace)
		mat.set_shader_parameter("aura",maxf(power,wing_clock*2))
	feather.visible=in_combat and roll<=0 and not sliding
	if feather.visible:
		blade_rotation=blade_target if strike else lerp_angle(blade_rotation,blade_target,1-exp(-27*dt))
		feather.pose(dt,to_local(hand.to_global(Vector2(2,9))),side,blade_rotation,blade_length,power,strike,attack_kind==3)
	display_floor=grounded
	queue_redraw()
	for ghost in ghosts:
		if ghost.visible:
			ghost.modulate.a-=dt*2.7
			if ghost.modulate.a<=0: ghost.hide()
	if (flying or roll>0) and Engine.get_physics_frames()%2==0:
		var echo:=ghosts[ghost_index]
		ghost_index=(ghost_index+1)%4
		echo.global_transform=art.global_transform
		for paint in art.find_children("*","Sprite2D",true,false):
			var part:=paint.get_parent() as Node2D
			echo.get_node(art.get_path_to(part)).transform=part.transform
		echo.modulate=Color(0.60,1.55,1.6,0.40)
		echo.show()

func _plant(root: Node2D):
	# A wider stance shortens the legs' projected length. Place the toes on
	# the surface under the root while keeping each joint inside the robe.
	var side := "far" if root.name=="far_thigh" else "near"
	var shin := root.get_node(side+"_shin") as Node2D
	var shoe := shin.get_node(side+"_shoe") as Node2D
	shoe.rotation=-(root.rotation+shin.rotation)
	var toe := to_local(shoe.to_global(Vector2(17,17)))
	root.position.y+=clampf(-toe.y/art.transform.y.y,-10,21)

func _draw():
	if display_floor:
		draw_set_transform(Vector2(0,-1),0,Vector2(1,0.15))
		draw_circle(Vector2.ZERO,18,Color("14142d78"))
		draw_set_transform(Vector2.ZERO)
	if wing_clock>0.0 or (drifting and not display_floor and not sliding):
		var beat:=1.0-wing_clock/0.42
		var strength:=sin(beat*PI)
		var glide:=0.29 if drifting else 0.0
		var alpha:=maxf(glide,strength*0.9)
		var origin:=Vector2(0,-46)
		for side in [-1,1]:
			for i in 6:
				var spread:=i/5.0
				var angle:=lerpf(-0.65,0.50,spread)+lerpf(-0.52,0.45,smoothstep(0.04,0.78,beat))
				if wing_clock<=0: angle-=0.72+0.095*sin(age*7)
				var axis:=Vector2(cos(angle)*side,sin(angle))
				var wing_span:float=lerpf(65,24,spread)*(0.47+0.53*alpha)
				var span:=axis*wing_span
				var down:Vector2=axis.orthogonal()*side
				var tip:=origin+span
				var width:=4.0+alpha*2.7
				var curve:=PackedVector2Array([origin,origin+span*0.38+down*width,origin+span*0.72+down*(width*0.83),tip+axis*4-down*5,origin+span*0.66-down*(width*0.41)])
				draw_colored_polygon(curve,Color(0.26,0.94,0.88,alpha*0.60))
				draw_polyline([origin,origin+span*0.50+down*3,origin+span*0.78,tip+axis*4-down*5],Color(1.0,0.90,0.54,alpha),1.3,true)
				if wing_clock>0 and i%2==0:
					draw_circle(tip+axis*(5+14*beat)-down*6,1.3,Color(1,0.9,0.63,alpha))
	if dash>0:
		var v:=velocity.normalized()
		for i in 5:
			var tail:=Vector2(0,-30)+v.orthogonal()*(i-2)*9
			draw_line(tail,tail-v*(77-absf(i-2)*17),Color("8affed98"),2,true)
