extends Node2D
# A dream duel between each pair of mountain passages.
const GOLD := Color("ffdd92")
const PALE := Color("fff3bf")
const MINT := Color("88ffea")
const ICE := Color("92ffed")
const RED := Color("ff627f")
const DARK := Color("110f29")
const Creatures = preload("res://scripts/creatures.gd")
const NAMES = ["گرگ‌های سایه","بازِ شب","اکوان دیو","اژدهای آتش"]
const PICKS = [
	[["پرِ رهگیر","با کلید I یک پر به سوی نزدیک‌ترین دشمن بفرست"],["موج خورشید","با کلید I همهٔ دشمنان نزدیک را پس بزن"]],
	[["ردّ اخگر","غلت از میان دشمن به او آسیب می‌زند"],["جان تازه","دفع به‌موقع یک خانه از جانت را برمی‌گرداند"]],
	[["شعلهٔ سوم","ضربهٔ سوم یک موج آتش نیز رها می‌کند"],["باران پر","هر بار استفاده از توان ویژه، دو پر دیگر رها می‌کند"]]
]
var game
var p
var level := 0
var enemies := []
var shots := []
var fx := []
var hp := 6
var maximum := 6
var won := false
var time := 0.0
var enraged := false
var burst_marks := []
var chain := 0
var combo := 0.0
var swing := 0.0
var swing_dir := 1.0
var cooldown := 0.0
var roll_cd := 0.0
var guard := 0.0
var guard_cd := 0.0
var magic := 0.0
var invul := 0.0
var queued := 0.0
var freeze := 0.0
var roll_hits := []
var intro := true
var down := 0.0
var plume := Vector2.ZERO
var flight := 0.0
var outbound := Vector2.ZERO
var plume_hits := []
var charge := 0.0
var shake := 0.0
var angle := 0.0
var slam := false
var heavy := false
var pending := false
var attack_kind := 1
var score := 0
var redraw_frame := 0

func begin(host):
	game = host
	p = host.player
	level = host.room
	z_index = p.z_index-1
	maximum = 6+game.collected.count(true)
	hp = maximum
	p.reset_at(Vector2(190,551))
	p.set_physics_process(false)
	match level:
		0:
			_spawn("wolf",630,6)
			_spawn("wolf",1060,7)
		1:
			_spawn("eye",760,9)
			_spawn("wolf",1010,10)
		2:
			_spawn("div",900,26)
			_spawn("eye",540,8)
		3:
			_spawn("dragon",990,48)
	queue_redraw()

func _spawn(kind,x,life):
	enemies.append({"kind":kind,"pos":Vector2(x,515),"hp":life,"max":life,"dir":-1.0,
		"state":"hunt","timer":0.0,"flash":0.0,"turn":0,"target":Vector2.ZERO,"hit":false,"id":enemies.size()})

func option(index,value):
	return game.gifts.size()>index and game.gifts[index]==value

func _fx(at,color,radius):
	fx.append([at,color,radius,0.25])

func _hit(e,damage,force):
	if e.hp<=0: return
	e.hp -= damage
	e.flash = 0.13
	e.pos.x = clampf(e.pos.x+force*(0.2 if e.max>15 else 1.0),48,1232)
	_fx(e.pos,GOLD,38)
	game._effect("step",e.pos)
	game._chime(205+damage*42)
	freeze = 0.072 if damage>=4 else 0.036
	shake = 7 if damage>=4 else 3
	game._chime(92 if damage>=4 else 143)
	score += damage
	if e.kind=="dragon" and not enraged and e.hp<=e.max*0.5 and e.hp>0:
		enraged=true
		e.state="rest"
		e.timer=0.96
		shake=10
		_fx(e.pos,RED,222)
		game._chime(80)
		_mark(e)
	if e.hp<=0:
		game._effect("gem",e.pos)
		_fx(e.pos,MINT,100)
	elif force!=0 and e.max<15 and e.state=="hunt":
		e.state="rest"
		e.timer=0.16

func _hurt(e):
	if invul>0 or p.roll>0 or p.dash>0 or down>0: return
	if guard>0:
		guard=0
		guard_cd=0.15
		invul=0.45
		magic=0
		if option(1,1): hp=mini(maximum,hp+1)
		_fx(p.position-Vector2(0,32),MINT,170)
		e.state="rest"
		e.timer=1.15
		_hit(e,5,0)
		game._chime(1047)
		return
	hp-=1
	invul=0.89
	chain=0
	combo=0
	shake=6
	game._chime(111)
	_fx(p.position-Vector2(0,32),RED,70)
	if hp<=0:
		down=0.72
		p.set_physics_process(false)

func _bolt(origin:Vector2, aim:Vector2, friendly:bool, owner, power:int):
	var v := origin.direction_to(aim)
	shots.append({"pos":origin,"v":v*(820 if friendly else 335),"good":friendly,"owner":owner,"damage":power,"life":3.8})

func _cast(core):
	var closest = null
	for e in enemies:
		if e.hp>0 and (closest==null or core.distance_to(e.pos)<core.distance_to(closest.pos)):
			closest=e
	if closest==null: return
	magic=2.3
	game._chime(880)
	if option(0,0):
		_bolt(core,closest.pos,true,null,4)
	else:
		_fx(core,MINT,235)
		for e in enemies:
			if core.distance_to(e.pos)<235:
				_hit(e,6,signf(e.pos.x-core.x)*95)
	if option(2,1):
		for dy in [-28,28]:
			_bolt(core+Vector2(0,dy),closest.pos,true,null,2)

func _strike(_core):
	chain = chain%3+1 if combo>0 else 1
	combo=0.68
	cooldown=0.39 if chain==3 else 0.205
	swing=0.23
	queued=0
	swing_dir=p.face
	pending=true
	attack_kind=chain
	angle=-1.24 if Input.is_action_pressed("north") else (-0.43 if chain==2 else 0.0)
	if Input.is_action_pressed("south") and not p.grounded_now:
		pending=false
		slam=true
		attack_kind=6
		p.velocity.y=950
		angle=1.56
		return
	if angle< -1:
		attack_kind=5
		p.velocity.y=-470
		p.cuttable=false
	game._chime(310+chain*51)

func _contact(core):
	pending=false
	var reach := 155 if chain==3 else 116
	for e in enemies:
		var offset:Vector2=e.pos-core
		var extra := 59 if e.max>15 else 12
		if offset.x*swing_dir>=-32-extra and offset.x*swing_dir<=reach+extra and absf(offset.y)<(164 if angle< -1 else 82)+extra:
			_hit(e,4 if chain==3 else 2,swing_dir*(48 if chain==3 else 7))
	if chain==3 and option(2,0):
		_bolt(core,core+Vector2(swing_dir,0),true,null,4)

func step(dt):
	if intro or won: return
	if down>0:
		down-=dt
		if down<=0:
			game.retries+=1
			game._arena(true)
		return
	game.position = Vector2(sin(time*173),cos(time*211))*shake
	shake=move_toward(shake,0,dt*62)
	if Input.is_action_pressed("strike") and p.roll<=0 and flight<=0:
		charge=minf(0.65,charge+dt)
	if Input.is_action_just_released("strike") and flight<=0 and p.roll<=0:
		heavy=charge>=0.32
		queued=0.19
		charge=0
	p.winding=charge
	if freeze>0:
		freeze-=dt
		p.set_physics_process(false)
		return
	p.set_physics_process(true)
	time+=dt
	var core:Vector2=p.position-Vector2(0,32)
	guard=maxf(0,guard-dt)
	invul=maxf(0,invul-dt)
	swing=maxf(0,swing-dt)
	cooldown-=dt
	roll_cd-=dt
	guard_cd-=dt
	magic-=dt
	combo-=dt
	queued-=dt
	p.modulate.a=0.48 if invul>0 and sin(time*42)>0 else 1.0
	if Input.is_action_just_pressed("evade") and roll_cd<=0:
		roll_cd=0.71
		p.roll=0.265
		p.roll_dir=Input.get_axis("leftward","rightward")
		if p.roll_dir==0: p.roll_dir=p.face
		p.dash=0
		swing=0
		pending=false
		charge=0
		guard=0
		roll_hits.clear()
		game._chime(370)
	if p.roll>0:
		if option(1,0):
			for e in enemies:
				if core.distance_to(e.pos)<76 and not e.id in roll_hits:
					roll_hits.append(e.id)
					_hit(e,3,0)
	elif Input.is_action_just_pressed("counter") and guard_cd<=0:
		guard=0.22
		guard_cd=0.83
	elif guard<=0:
		if queued>0 and cooldown<=0 and flight<=0:
			if heavy:
				queued=0
				flight=0.57
				attack_kind=4
				plume=core
				plume_hits.clear()
				outbound=Vector2(p.face,Input.get_axis("north","south")*0.65).normalized()
				swing_dir=p.face
				angle=outbound.angle() if p.face>0 else Vector2(-outbound.x,outbound.y).angle()
				swing=0.23
				game._chime(450)
			else:
				_strike(core)
		if Input.is_action_just_pressed("spell") and magic<=0 and level>0: _cast(core)
	if pending and swing<=0.163:
		_contact(core)
	if slam and p.grounded_now:
		slam=false
		_fx(core,GOLD,182)
		for e in enemies:
			if core.distance_to(e.pos)<182: _hit(e,5,signf(e.pos.x-core.x)*40)
	if flight>0:
		flight-=dt
		if flight>0.29:
			plume+=outbound*1330*dt
		else:
			plume=plume.move_toward(core,1800*dt)
			if plume.distance_to(core)<12: flight=0
		for e in enemies:
			var token:int=e.id+(10 if flight<=0.29 else 0)
			if plume.distance_to(e.pos)<(87 if e.max>15 else 61) and not token in plume_hits:
				plume_hits.append(token)
				_hit(e,5 if flight>0.29 else 2,0)
	p.attack_kind=attack_kind
	p.attack_pose=swing
	p.blocking=guard>0
	for i in range(fx.size()-1,-1,-1):
		fx[i][3]-=dt
		if fx[i][3]<=0: fx.remove_at(i)
	for e in enemies:
		if e.hp>0: _enemy(e,core,dt)
	for i in range(burst_marks.size()-1,-1,-1):
		var mark=burst_marks[i]
		mark.age+=dt
		if mark.age>1.16 or mark.source.hp<=0:
			burst_marks.remove_at(i)
		elif mark.age>0.88 and not mark.hit and absf(core.x-mark.x)<51 and core.y>415:
			_hurt(mark.source)
			mark.hit=true
	for i in range(shots.size()-1,-1,-1):
		var b=shots[i]
		b.pos+=b.v*dt
		b.life-=dt
		if b.good:
			for e in enemies:
				if e.hp>0 and b.pos.distance_to(e.pos)<44:
					_hit(e,b.damage,0)
					b.life=0
					break
		elif absf(b.pos.x-core.x)<22 and absf(b.pos.y-core.y)<38:
			_hurt(b.owner)
			b.life=0
		if b.life<=0: shots.remove_at(i)
	if down<=0 and enemies.all(func(e): return e.hp<=0):
		won=true
		game.position=Vector2.ZERO
		shots.clear()
		p.modulate=Color.WHITE
		p.set_physics_process(false)
		game._chime(1047)
	redraw_frame+=1
	if redraw_frame%2==0: queue_redraw()

func _mark(e):
	var x:float=clampf(p.position.x,45,1235)
	for shift in [-305,0,305]:
		if x+shift>0 and x+shift<1280:
			burst_marks.append({"x":x+shift,"age":0.0,"source":e,"hit":false})

func _enemy(e,core,dt):
	e.timer-=dt
	e.flash-=dt
	var gap:float=core.x-e.pos.x
	var eye:bool=e.kind=="eye"
	var boss:bool=e.kind=="dragon"
	var div:bool=e.kind=="div"
	if eye:
		e.pos.y=435+sin(time*2.7)*47
		if e.state=="rest":
			e.pos.x=clampf(e.pos.x+cos(time*3.0)*dt*84,80,1200)
	if boss and e.state=="rest":
		e.pos.y=515-sin(e.timer*PI)*18
	elif boss:
		e.pos.y=515
	if e.state=="hunt":
		e.dir=signf(gap) if absf(gap)>1 else e.dir
		var reach := 580 if eye else (480 if boss else (180 if div else 198))
		if absf(gap)>reach:
			e.pos.x+=e.dir*dt*(155 if boss or div else 185)
		else:
			e.state="warn"
			e.timer=0.72 if not boss or not enraged else 0.53
			if boss and enraged and e.turn%2==0: _mark(e)
			e.target=core
			e.turn+=1
			e.hit=false
	elif e.state=="warn" and e.timer<=0:
		e.state="rush"
		e.timer=0.33
		if eye or (boss and e.turn%2==1):
			for j in ([-2,-1,0,1,2] if enraged else ([-1,0,1] if boss else [0])):
				_bolt(e.pos,e.target+Vector2(0,j*105),false,e,1)
			e.state="rest"
			e.timer=1.14 if eye else 0.7
	elif e.state=="rush":
		if not div and not boss:
			e.pos.x=clampf(e.pos.x+e.dir*dt*765,44,1236)
		var contact:bool=absf(core.x-e.pos.x)<49 and absf(core.y-e.pos.y)<53
		if div: contact=absf(core.x-e.target.x)<126 and core.y>455
		if boss: contact=(core.x-e.pos.x)*e.dir>=-60 and absf(core.x-e.pos.x)<530 and core.y>454
		if contact and not e.hit:
			e.hit=true
			_hurt(e)
		if e.timer<=0:
			e.state="rest"
			e.timer=0.87
	elif e.state=="rest" and e.timer<=0:
		e.state="hunt"

func _draw():
	if won: return
	for mark in burst_marks:
		var v:=Vector2(mark.x,551)
		draw_set_transform(v,0,Vector2(1,0.22))
		draw_circle(Vector2.ZERO,52,Color("ff143965"))
		draw_arc(Vector2.ZERO,50,0,TAU,40,GOLD,4,true)
		draw_arc(Vector2.ZERO,50*maxf(0.05,1-mark.age/0.88),0,TAU,40,RED,6,true)
		draw_set_transform(Vector2.ZERO)
		if mark.age>0.88:
			for i in 3: game_fire(v+Vector2((i-1)*21,0),2.1)
		else:
			for j in 6:
				draw_circle(v-Vector2(39*cos(j*2.7),fmod(mark.age*97+j*21,60)),2,GOLD)
	for e in enemies:
		if e.hp<=0: continue
		var c:Vector2=e.pos
		var d:float=e.dir
		var warn:bool=e.state=="warn"
		var active:bool=e.state=="rush"
		var accent:Color={"wolf":Color("fc9677"),"eye":Color("bd94ff"),"div":Color("e880ff"),"dragon":Color("ff6438")}[e.kind]
		if e.flash>0: accent=Color.WHITE
		if warn or active:
			var zone := Color(1,0.2,0.28,0.6 if active else 0.22)
			if e.kind=="div":
				draw_rect(Rect2(e.target.x-126,483,252,68),zone)
				for i in 9:
					var v:=Vector2(e.target.x-112+i*28,551)
					draw_line(v,v-Vector2(0,68 if active else 9),RED,5)
			elif e.kind=="dragon" and e.turn%2==0:
				draw_rect(Rect2(c.x-530 if d<0 else c.x-60,482,590,69),zone)
				if active:
					for j in 12: game_fire(Vector2(c.x+d*j*46,551))
			elif e.kind=="wolf":
				draw_dashed_line(c,c+Vector2(d*247,0),RED,4)
			else:
				if e.kind=="dragon":
					for offset in ([-2,-1,0,1,2] if enraged else [-1,0,1]):
						draw_dashed_line(c,e.target+Vector2(0,offset*105),Color("ff8567af"),2)
				else:
					draw_dashed_line(c,e.target,RED,2)
		Creatures.paint(self,e,time)
		var bar:=c-Vector2(35,176 if e.kind=="div" else (196 if e.kind=="dragon" else (109 if e.kind=="eye" else 71)))
		draw_rect(Rect2(bar,Vector2(70,6)),DARK)
		draw_rect(Rect2(bar,Vector2(70.0*e.hp/e.max,5)),accent)
		if warn:
			draw_circle(bar+Vector2(35,-21),17,DARK,true,-1,true)
			draw_arc(bar+Vector2(35,-21),16,0,TAU,32,RED,2,true)
			draw_line(bar+Vector2(35,-32),bar+Vector2(35,-17),GOLD,6)
			draw_circle(bar+Vector2(35,-10),3,GOLD)
	for b in shots:
		if b.good:
			draw_set_transform(b.pos,b.v.angle(),Vector2.ONE)
			_feather(Vector2.ZERO,0.82,MINT)
			draw_set_transform(Vector2.ZERO)
		else:
			var dir:Vector2=b.v.normalized()
			for i in 8:
				draw_circle(b.pos-dir*4*i+dir.orthogonal()*sin(time*19+i)*1.5,12-i,Color(1.0,0.3,0.2,0.77-0.09*i))
			draw_circle(b.pos,7,GOLD)
			draw_circle(b.pos,4,Color.WHITE)
	var at:Vector2=p.position-Vector2(0,32)
	if guard>0: draw_arc(at,52,0,TAU,48,MINT,6,true)
	if charge>0:
		var spark:=at-Vector2(p.face*30,3)
		var power:=minf(1,charge/0.32)
		draw_arc(spark,26,-PI/2,-PI/2+TAU*power,38,GOLD,2,true)
		draw_circle(spark,15*power,Color("ffdc6360"))
		for i in 6:
			var ray:=Vector2.from_angle(time*8+i*PI/3)
			draw_line(spark+ray*(40-power*15),spark+ray*(32-power*15),GOLD,2,true)
	if flight>0:
		var v:=outbound if flight>0.29 else plume.direction_to(at)
		for j in 8:
			draw_circle(plume-v*(j*11.0),23-j*2,Color(1,0.69,0.21,0.25-j*0.03))
		draw_set_transform(plume,v.angle(),Vector2.ONE)
		_crescent(39,1.42,GOLD)
		_feather(Vector2(15,0),1.0,PALE)
		draw_set_transform(Vector2.ZERO)
	elif swing>0:
		var progress:=clampf(1-swing/0.23,0,1)
		var radius:=sin(progress*PI)*(135 if chain==3 else 103)
		var sweep:=lerpf(-1.0,0.8,progress)
		var tint:=GOLD if chain==3 else MINT
		draw_set_transform(at,angle*swing_dir,Vector2(swing_dir,-1 if chain==2 else 1))
		if radius>15:
			_crescent(radius,1.16,tint)
			for j in 3:
				var ray:=Vector2.from_angle(sweep-0.4*j)
				_feather(ray*radius*0.76,0.55-j*0.09,tint)
		draw_set_transform(Vector2.ZERO)
	for f in fx:
		var age:float=1-f[3]*4
		for i in 10:
			var ray:=Vector2.from_angle(i*TAU/10+0.38)
			var radius:float=f[2]*sqrt(age)
			draw_line(f[0]+ray*radius,f[0]+ray*(radius+f[3]*(124 if i%2 else 64)),f[1],f[3]*16,true)
		draw_arc(f[0],maxf(2,f[2]*(1-f[3]*4)),0,TAU,48,f[1],1+f[3]*19,true)

func _crescent(radius:float, spread:float, col:Color):
	var center:=Vector2(-radius*0.36 if flight>0 else 0.0,0)
	for i in 6:
		var a:=spread*(1.0-i*0.13)
		draw_arc(center,radius*(1.0-i*0.046),-a,a,32,Color(col,0.88-0.14*i),maxf(2,radius*0.06),true)
	draw_arc(center,radius,-spread,spread,36,PALE,1.6,true)

func _feather(at:Vector2,s:float,col:Color):
	draw_colored_polygon([at+Vector2(-27,4)*s,at+Vector2(-10,-8)*s,at+Vector2(10,-6)*s,at+Vector2(28,0)*s,at+Vector2(11,5)*s,at+Vector2(-8,7)*s],col)
	draw_line(at+Vector2(-35,6)*s,at+Vector2(16,-1)*s,Color("237687"),1.7,true)

func game_fire(base:Vector2,scale_y:=1.0):
	var phase:=time*13+base.x
	var tip:=base+Vector2(5*sin(phase),(-54-10*sin(time*19+base.x))*scale_y)
	draw_colored_polygon([base+Vector2(-16,0),tip,base+Vector2(17,0)],RED)
	draw_colored_polygon([base+Vector2(-8,0),base.lerp(tip,0.66),base+Vector2(9,0)],GOLD)

func overlay():
	if intro or won or game.paused:
		game._panel(Rect2(210,155,860,405))
		game._label("پیروزی" if won else NAMES[level],Vector2(640,214),36,GOLD)
		if won and level<3:
			game._label("یک یادگار برگزین",Vector2(640,268),22,Color.WHITE)
			for i in 2:
				game._label(["۱    ","۲    "][i]+PICKS[level][i][0],Vector2(640,321+i*102),26,MINT)
				game._label(PICKS[level][i][1],Vector2(640,362+i*102),21,Color.WHITE)
			game._label("کلید ۱ یا ۲ را بزن یا روی یادگار کلیک کن",Vector2(640,522),18,GOLD)
		elif won:
			game._label("خواب اژدها به پایان رسید. سیمرغ در انتظار توست.",Vector2(640,346),24,Color.WHITE)
			game._label("ادامه با کلید ورود",Vector2(640,480),22,MINT)
		else:
			game._label(["از میان گرگ‌ها غلت بزن و از پشت ضربه بزن","به سوی بازِ شب بپر یا پرِ نورانی را به سویش بفرست","از نشان روی زمین بیرون برو یا درست به‌موقع دفاع کن","از روی آتش بپر. اژدها با نیمه‌جان تندتر می‌تازد"][level],Vector2(640,290),23,Color.WHITE)
			game._label("ضربه J    •    نگه دار و رها کن تا پر پرتاب شود     •     غلت K     •     دفع و ضدحمله L",Vector2(640,352),22,MINT)
			game._label("هر پر طلایی یک جان بیشتر می‌دهد" if level==0 else "توان ویژه با I    •    "+PICKS[0][game.gifts[0]][0],Vector2(640,411),20,GOLD)
			game._label("ضربه با جهت بالا برای اوج گرفتن   •   با جهت پایین در هوا برای فرود",Vector2(640,457),19,Color.WHITE)
			if game.paused:
				game._panel(Rect2(470,434,340,62))
				game._label("بازگشت به نبرد",Vector2(640,465),21,ICE)
				game._panel(Rect2(470,510,340,62))
				game._label("تلاش دوباره   R",Vector2(640,541),21,ICE)
			else:
				game._label("برای نبرد کلیک کن یا کلید ورود را بزن",Vector2(640,502),21,Color.WHITE)
		return
	game._panel(Rect2(28,26,300,65))
	for j in maximum:
		var v:=Vector2(178+(j-(maximum-1)*0.5)*25,57)
		var fill:=RED if j<hp else Color("423758")
		game.hud.draw_colored_polygon([v+Vector2(0,-15),v+Vector2(10,-2),v+Vector2(0,15),v+Vector2(-10,-2)],fill)
		if j<hp:
			game.hud.draw_colored_polygon([v+Vector2(0,-15),v+Vector2(10,-2),v+Vector2(0,15)],Color("bf345a"))
			game.hud.draw_circle(v-Vector2(2,5),2,PALE)
	game._panel(Rect2(940,26,312,65))
	game._label(NAMES[level],Vector2(1096,56),24,GOLD)
	if level==3 and not enemies.is_empty():
		var boss=enemies[0]
		game.hud.draw_rect(Rect2(424,46,432,10),DARK)
		game.hud.draw_rect(Rect2(426,48,428*maxf(0,boss.hp/float(boss.max)),6),RED if enraged else GOLD)
		game.hud.draw_line(Vector2(640,42),Vector2(640,60),PALE,2)
		if enraged: game._label("خشم اژدها",Vector2(640,83),18,GOLD)
	game._panel(Rect2(215,615,850,73))
	var captions=["J   بالِ زرین","K   غلت","L   دفع","I   "+PICKS[0][game.gifts[0]][0] if level>0 else "فاصله   پرش"]
	for j in 4:
		var x:=330+j*202
		game._label(captions[j],Vector2(x,640),20,Color.WHITE)
		var lock:float=[cooldown/0.39,roll_cd/0.71,guard_cd/0.83,magic/2.3][j]
		game.hud.draw_rect(Rect2(x-75,665,150,4),DARK)
		game.hud.draw_rect(Rect2(x-75,665,150*(1-clampf(lock,0,1)),4),MINT)
	if down>0: game._label("تلاش دوباره",Vector2(640,320),40,GOLD)



