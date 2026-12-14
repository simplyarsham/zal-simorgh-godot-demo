# زال و سیمرغ | یادداشت طراحی

## متن و اقتباس

بیت‌های طلایی از فردوسی است. متن‌های داستانی بازنویسی و بخش‌های بازی خیال‌پردازی‌اند. گرگ‌های سایه، باز شب، رؤیاهای زال، بال زرین و یادگارها در این شکل بخشی از روایت اصلی نیستند. رستم و اسفندیار قهرمانان دو ماجرای جداگانه‌اند.

- [زادن زال، پرورش در البرز و بازگشت سام](https://ganjoor.net/ferdousi/shahname/manoochehr/sh2) برای آغاز، گفت‌وگو با سیمرغ و بخش پایانی
- [داستان اکوان دیو](https://ganjoor.net/ferdousi/shahname/akvan/sh1/) برای رفتار وارونهٔ دیو در برابر رستم
- [خان سوم اسفندیار](https://ganjoor.net/ferdousi/shahname/7esfandyar/sh4/) برای کشش باد و آتش اژدها
- [فراخواندن سیمرغ برای زادن رستم](https://ganjoor.net/ferdousi/shahname/manoochehr/sh25) برای پایان، سال‌ها پس از کودکی زال

## Mission layout

The camera follows Zal through five stepped passages, then frames each duel in full. Gold edges mark standing surfaces, open undersides indicate jump-through shelves, and blue lanterns turn gold at checkpoints. The green feather is a movement lesson. An optional golden feather extends future battle health. Combat gifts are choices within a run. Restarting after the ending clears the run.

1. Nest. Short rising steps introduce the jump. A catch shelf, a waterfall and a higher optional path lead to the gate.
2. Flight. A low basin catches early double jumps before the higher crossing. A side shelf leads to a feather.
3. Reversal. A practice wall sits above a safe floor. The lantern saves progress before Akvan's direction puzzle. A lower route repeats the climb.
4. Breath. Try two linked bursts above a safe basin before the timed fire crossing. The dragon duel reprises the low fire sweep.
5. The promise. A final ascent combines the movement tools and ends with the feather call at the brazier.

## Design references

- [GDC workshop on Designing Celeste](https://gdcvault.com/play/1024307/Level-Design-Workshop-Designing-Celeste) for mountain pacing and telling a story through the route.
- [Ubisoft on The Lost Crown](https://news.ubisoft.com/en-us/article/e1SD5gR3TWqk5GPAjWHSz) for combining traversal, exploration and combat.
- [Level design basics](https://playtested.guide/make-games/guides/level-design-basics/) for introducing, testing and varying a movement lesson.
- [Vazirmatn by Saber Rastikerdar](https://github.com/rastikerdar/vazirmatn), SIL Open Font License included in art/Vazirmatn-LICENSE.txt.

## Reproduce checks

From the project directory with Godot 4.8, run these with your Godot executable.

    godot --headless --fixed-fps 60 --script res://check_route.gd
    godot --headless --fixed-fps 60 --script res://check_route.gd -- --alternate
    godot --headless --fixed-fps 60 --script res://check_recovery.gd

The run scripts simulate actions. They do not measure difficulty for children or verify every optional feather path.
