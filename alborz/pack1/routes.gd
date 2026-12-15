extends RefCounted

# One continuous mountain. Each view shares 160 pixels of safe ground with the next.
const STEP = 1120
const TITLES = ["زیر بال سیمرغ","دو قدم تا ابر","رد باد","سنگ‌چین","لاله‌های کوه","پر طلایی","گذرگاه مه","نفس باد","بالاتر از ابرها"]
const HINTS = [
	"برای پرش بلند، {jump} رو نگه دار. برای پرش کوتاه، زود رهاش کن.",
	"نزدیک اوج پرش، دوباره {jump} رو بزن.",
	"توی هوا یه جهت بگیر و با {dash} دش بزن. روی زمین دوباره آماده می‌شی.",
	"با {grab} دیوار رو بگیر و برو بالا. قبل از خستگی با {jump} ازش بپر.",
	"روی سنگ ترک‌خورده معطل نشو. لاله‌ها رو هم اگه خواستی، بچین.",
	"پرهای طلایی پرتت می‌کنن بالا. پر فیروزه‌ای دش رو برمی‌گردونه.",
	"وقتی سکو بالا می‌ره، از روش بپر تا بالاتر بری.",
	"دش بزن، پر رو بگیر و توی هوا دوباره دش بزن.",
	"لونه بالای صخره‌ست. از روی سنگ‌ها بپر و خودت رو به سیمرغ برسون."
]
# Each pillar is [left, surface, width]. The final surface sets the next view's height.
const RIDGE = [
	[[0,566,334],[444,510,165],[754,464,154],[1035,407,165]],
	[[80,580,207],[515,441,147],[863,316,110],[1060,259,140]],
	[[80,530,188],[701,450,125],[1028,287,172]],
	[[80,587,231],[476,235,184],[858,401,107],[1047,269,153]],
	[[80,559,205],[1004,278,196]],
	[[80,600,280],[823,316,119],[1088,224,112]],
	[[80,558,177],[704,267,95],[1050,390,150]],
	[[80,525,163],[986,275,214]],
	[[80,600,181],[666,327,105],[1033,185,247]]
]
const THORNS = [
	[[334,650,110],[609,630,145],[908,618,127]],
	[[287,664,228],[662,657,201]],
	[[268,624,132],[400,508,133],[533,609,168],[826,626,202]],
	[[311,642,165],[660,610,198],[965,582,82]],
	[[285,652,719]],
	[[360,673,84],[444,460,102],[546,541,94],[640,421,111],[751,621,72],[942,614,146]],
	[[257,648,447],[799,656,251]],
	[[243,649,106],[349,548,117],[466,616,99],[565,471,118],[683,429,127],[810,546,91],[901,403,85]],
	[[261,676,94],[355,614,141],[496,522,94],[590,452,76],[771,633,74],[845,328,80],[925,633,108]]
]
const BLOOMS = {0:Vector2(821,464),2:Vector2(1096,287),4:Vector2(563,217),6:Vector2(749,267),8:Vector2(716,327)}
const FEATHERS = {5:[Vector2(596,292)],7:[Vector2(502,365),Vector2(753,292)],8:[Vector2(853,210)]}

static func build(g):
	var base = Vector2.ZERO
	for i in RIDGE.size():
		var tiles = RIDGE[i]
		var y = tiles[0][1]
		if i>0: base += Vector2(STEP,RIDGE[i-1].back()[1]-y)
		g.origins.append(base)
		g.starts.append(base+Vector2(142,y))
		for a in tiles: g.stone(base+Vector2(a[0],a[1]),a[2])
		for a in THORNS[i]:
			var foot = base+Vector2(a[0],a[1])
			g.stone(foot,a[2],0,"pit")
			g.spikes.append(Rect2(foot-Vector2(0,39),Vector2(a[2],39)))
		g.prop(7,base+Vector2(108,y),65)
		if BLOOMS.has(i): g.flowers[i] = base+BLOOMS[i]
		for f in FEATHERS.get(i,[]): g.feathers.append({"at":base+f,"cool":0.0})
		match i:
			0:
				g.tree(base+Vector2(243,y),191)
				g.tree(base+Vector2(505,510),159)
				g.bird(false,base+Vector2(304,y))
			1:
				g.tree(base+Vector2(606,441),152)
				g.prop(8,base+Vector2(900,316),113)
			2:
				g.roof(base+Vector2(495,162),157)
				g.prop(8,base+Vector2(745,450),141)
			3:
				g.roof(base+Vector2(771,164),144)
				g.tree(base+Vector2(575,235),211)
				g.prop(8,base+Vector2(895,401),122)
			4:
				g.stone(base+Vector2(428,451),109,97,"fragile")
				g.stone(base+Vector2(728,365),91,86,"fragile")
				g.stone(base+Vector2(529,217),68,60,"shelf")
				g.tree(base+Vector2(1094,278),172)
			5:
				g.roof(base+Vector2(631,142),165)
				g.spring = base+Vector2(302,600)
				g.prop(8,base+Vector2(895,316),141)
			6:
				g.roof(base+Vector2(846,194),151)
				g.stone(base+Vector2(401,527),127,44,"lift",Vector2(81,-214))
				g.stone(base+Vector2(875,434),79,74,"fragile")
			7:
				g.roof(base+Vector2(322,197),84)
				g.roof(base+Vector2(406,259),108)
				g.roof(base+Vector2(514,134),103)
				g.roof(base+Vector2(711,157),115)
				g.prop(8,base+Vector2(181,525),146)
				g.tree(base+Vector2(1085,275),205)
			8:
				g.roof(base+Vector2(314,268),91)
				g.roof(base+Vector2(405,201),108)
				g.stone(base+Vector2(414,459),98,94,"fragile")
				g.bird(false,base+Vector2(1072,185))
				g.prop(6,base+Vector2(1157,185),124)
				g.bird(true,base+Vector2(1146,152))
				g.finish = base+Vector2(1055,185)
