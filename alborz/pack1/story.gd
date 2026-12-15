extends RefCounted

const LINES = {
	"intro":[
		["دایه","سام، بیا ببین! پسرت به دنیا اومد."],
		["سام","چرا موهاش سفیده؟ مردم چی می‌گن؟"],
		["دایه","بذار هر چی می‌خوان بگن. بیا یه بار بغلش کن."],
		["سام","نه... ببریدش بالای کوه. همون‌جا بذاریدش."],
		["راوی","اون شب، سیمرغ از لای سنگ‌های البرز صدای گریه شنید."],
		["سیمرغ","آخ، چه دستای کوچیکی! چه محکم پرم رو گرفتی."],
		["سیمرغ","نترس، کوچولو. بیا بریم خونه."],
		["راوی","سال‌ها گذشت و زال توی لونه‌ی سیمرغ بزرگ شد."],
		["زال","سیمرغ، چرا موهام مثل پرای تو رنگی نیست؟"],
		["سیمرغ","تا حالا دیدی روی دو تا پرم، نقش‌ها عین هم باشن؟"],
		["سپیدک","زال! بیا از اون بالا طلوع رو ببینیم!"],
		["زال","شما پر بکشین. منم راه خودمو پیدا می‌کنم!"]],
	"home":[["سپیدک","رسیدی! از اون دور، اول موهات رو دیدم."],
		["زال","راستش یه وقتایی دلم می‌خواست زیر شالم قایمشون کنم."],
		["سیمرغ","حالا چی؟"],
		["زال","حالا؟ می‌خوام ببینم توی آفتاب چه رنگی می‌شن!"]]
}
var scene = ""
var line = 0
var block_use = false
var presentation = preload("story_canvas.gd").new()
const EXPRESSIONS = preload("feelings.png")
const ALTERNATE = {"intro":[0,3,5,6,10],"home":[0,1,3]}
const PORTRAITS = preload("faces.png")
const SPEAKERS = ["زال","سیمرغ","سپیدک","سام","دایه","نوشین"]

func start(key):
	scene = key
	line = 0

func advance(g,skip=false):
	block_use = true
	line += 1
	if not skip and line<LINES[scene].size(): return
	var finished = scene=="home"
	g.flags["done" if finished else "intro"] = true
	scene = ""
	g.record()
	g.music.play_track("pack1")
	g.help_time = 5.2
	if finished: g.ui.open("complete")

func previous():
	if line>0: line -= 1

func bubble(ui):
	presentation.draw(ui,self)
