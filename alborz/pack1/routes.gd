extends RefCounted

# One continuous mountain. Each view shares 160 pixels of safe ground with the next.
const STEP = 1120
const TITLES = ["راه کاروان‌ها","دیوار باغ","جوی فراموش‌شده","باغ پلکانی","سایه‌سار","گردنه‌ی باد","بالابر سنگی","میان دو باد","جای آتش"]
const HINTS = [
	"بیا از زیر سقف رد شیم. برای پرش بلند، {jump} رو نگه دار.",
	"روی سنگ دوم دو بار بپر. با {grab} دیوار رو بگیر و برو بالا.",
	"نرگس سفید رو ببین! حواست به گل‌های سرخ باشه، سمّی‌ان.",
	"دو بار بپر، بعد دیوار رو بگیر. از لبه بیا پایین و زیر پیچک‌ها دش بزن.",
	"سنگ‌های ترک‌خورده می‌ریزن. اون بالایی رو ریشه‌ها نگه داشتن.",
	"پرهای روی زمین پرتت می‌کنن بالا. توی پیچِ باد دوباره دش بزن.",
	"وقتی بالابر می‌ره بالا، بپر. زیر شاخه‌های خاردار بمون.",
	"سمت پیچ باد دش بزن. وسط راه می‌تونی روی سنگ نفس بگیری.",
	"کنار آتیش منتظرته. هر وقت آماده‌ای برو پیشش."
]
const PAGE = Vector2(254,283)
const NARCISSUS = Vector2(215,548)
# Each pillar is [left, surface, width]. The final surface sets the next view's height.
const RIDGE = [
	[[0,562,835],[925,512,275]],
	[[80,568,192],[332,490,168],[500,228,124],[905,217,96],[1001,548,199]],
	[[80,548,275],[456,509,183],[772,469,165],[1044,427,156]],
	[[80,587,231],[476,235,184],[858,401,107],[1047,269,153]],
	[[80,559,205],[1004,278,196]],
	[[80,600,280],[823,316,119],[1088,224,112]],
	[[80,558,177],[704,267,95],[1050,390,150]],
	[[80,525,163],[583,411,118],[986,275,214]],
	[[80,600,181],[666,327,105],[1033,185,247]]
]
const THORNS = [
	[],
	[],
	[[355,574,101],[639,550,133],[937,506,107]],
	[[311,642,165],[660,610,198],[965,582,82]],
	[[285,652,719]],
	[[360,673,84],[444,460,102],[546,541,94],[640,421,111],[751,621,72],[942,614,146]],
	[[257,648,447],[799,656,251]],
	[[243,649,106],[349,572,117],[466,616,117],[701,476,109],[810,546,91],[901,403,85]],
	[[261,676,94],[355,614,141],[496,522,94],[590,452,76],[771,633,74],[845,328,80],[925,633,108]]
]
const PLUMES = {2:Vector2(1124,427),4:Vector2(563,217),6:Vector2(749,267)}
const FEATHERS = {5:[Vector2(596,292)],7:[Vector2(487,395),Vector2(771,303)],8:[Vector2(853,210)]}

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
		if PLUMES.has(i): g.plumes[i] = base+PLUMES[i]
		for f in FEATHERS.get(i,[]): g.feathers.append({"at":base+f,"cool":0.0})
		match i:
			0:
				g.tree(base+Vector2(58,562),139)
				g.bird(false,base+Vector2(297,562))
				g.stone(base+Vector2(154,283),203,45,"alcove")
				g.stone(base+Vector2(357,283),343,83,"slab")
				g.tree(base+Vector2(1025,512),208)
			1:
				g.prop(8,base+Vector2(540,228),119)
				g.stone(base+Vector2(1090,-90),110,495,"ceiling")
				g.tree(base+Vector2(960,217),116)
			2:
				g.tree(base+Vector2(303,548),132)
				g.roof(base+Vector2(626,222),173)
				g.bird(false,base+Vector2(267,548))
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
				g.roof(base+Vector2(406,215),108)
				g.roof(base+Vector2(514,134),103)
				g.roof(base+Vector2(711,157),115)
				g.prop(8,base+Vector2(181,525),146)
				g.tree(base+Vector2(1085,275),205)
			8:
				g.roof(base+Vector2(314,268),91)
				g.roof(base+Vector2(405,201),108)
				g.stone(base+Vector2(414,459),98,94,"fragile")
				g.bird(true,base+Vector2(219,600))
				g.finish = base+Vector2(1080,185)
