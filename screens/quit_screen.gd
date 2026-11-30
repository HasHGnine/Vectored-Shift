class_name QuitScreen
extends Control


signal done
signal leaving
signal tick

var font: Font = null
var ink := Color("ffb000")
var engine_text := "MADE WITH GODOT"
var web_build := false
var credits_only := false

const MOUTH := [[0.4388, 0.2644, 0.4365, 0.2556, 0.268, 0.2726, 0.2578, 0.2791, 0.2516, 0.2895, 0.2459, 0.3596, 0.1204, 0.3686, 0.1101, 0.3045, 0.1071, 0.2991, 0.1005, 0.2926, 0.0889, 0.2883, -0.0856, 0.2881, -0.095, 0.2898, -0.1051, 0.2967, -0.1112, 0.3075, -0.1204, 0.3686, -0.2459, 0.3596, -0.2516, 0.2895, -0.26, 0.277, -0.2711, 0.2717, -0.4366, 0.2556, -0.4389, 0.2644, -0.4391, 0.2996, -0.3016, 0.3217, -0.2959, 0.3925, -0.2932, 0.3982, -0.2871, 0.4051, -0.2789, 0.4095, -0.2726, 0.4108, -0.0995, 0.4231, -0.0914, 0.4224, -0.0805, 0.4167, -0.0733, 0.4067, -0.0628, 0.341, 0.0628, 0.341, 0.0733, 0.4067, 0.083, 0.4186, 0.0914, 0.4224, 0.0989, 0.4231, 0.2726, 0.4108, 0.2818, 0.4084, 0.2915, 0.4007, 0.2967, 0.3894, 0.3016, 0.3217, 0.4391, 0.2995]]
const HEAD := [[-0.4389, -0.0004, -0.4389, 0.2644, -0.2751, 0.2801, -0.2674, 0.2828, -0.2618, 0.2885, -0.2596, 0.2942, -0.2543, 0.368, -0.1127, 0.3781, -0.1025, 0.3099, -0.0998, 0.3043, -0.0955, 0.3, -0.0856, 0.297, 0.0856, 0.297, 0.0918, 0.2982, 0.0985, 0.3027, 0.1025, 0.3099, 0.1127, 0.3781, 0.2543, 0.368, 0.2596, 0.2942, 0.2618, 0.2885, 0.2674, 0.2828, 0.2751, 0.2801, 0.4388, 0.2644, 0.4389, -0.0004, 0.4718, -0.0448, 0.5, -0.0876, 0.48, -0.1192, 0.4581, -0.1492, 0.4104, -0.2051, 0.365, -0.1804, 0.3215, -0.1534, 0.303, -0.1698, 0.2679, -0.1968, 0.2267, -0.2228, 0.2323, -0.2773, 0.2349, -0.3325, 0.1807, -0.3556, 0.1471, -0.3665, 0.1017, -0.3781, 0.0756, -0.3306, 0.0522, -0.2818, 0.0003, -0.2859, -0.0522, -0.2818, -0.0756, -0.3306, -0.1017, -0.3781, -0.1696, -0.3595, -0.2027, -0.3472, -0.2349, -0.3325, -0.2323, -0.2773, -0.2267, -0.2228, -0.2679, -0.1968, -0.303, -0.1698, -0.3215, -0.1534, -0.365, -0.1804, -0.4104, -0.2051, -0.4581, -0.1492, -0.4935, -0.0983, -0.5, -0.0876, -0.4694, -0.0415]]
const JAW := [[0.2932, 0.3135, 0.2879, 0.3877, 0.2831, 0.3967, 0.2741, 0.4015, 0.0988, 0.4142, 0.0916, 0.4131, 0.0849, 0.4085, 0.0809, 0.4014, 0.0706, 0.332, -0.0706, 0.332, -0.0809, 0.4015, -0.0852, 0.4089, -0.0946, 0.4139, -0.272, 0.4018, -0.2816, 0.3981, -0.2856, 0.3935, -0.2879, 0.3877, -0.2932, 0.3135, -0.4392, 0.2995, -0.4389, 0.3358, -0.4349, 0.3726, -0.4233, 0.4062, -0.4045, 0.4365, -0.3792, 0.4635, -0.3477, 0.4873, -0.3107, 0.5078, -0.2686, 0.5252, -0.222, 0.5394, -0.1713, 0.5504, -0.1172, 0.5583, -0.06, 0.5632, -0.0003, 0.5649, 0.06, 0.5632, 0.1172, 0.5583, 0.1713, 0.5504, 0.222, 0.5394, 0.2686, 0.5252, 0.3107, 0.5078, 0.3477, 0.4873, 0.3791, 0.4635, 0.4045, 0.4365, 0.4232, 0.4062, 0.4348, 0.3726, 0.4388, 0.3358, 0.4391, 0.2995]]
const EYE_L := [[-0.1323, 0.1071, -0.1332, 0.1204, -0.1358, 0.1331, -0.14, 0.1452, -0.1457, 0.1565, -0.1527, 0.1669, -0.161, 0.1763, -0.1704, 0.1846, -0.1808, 0.1916, -0.1921, 0.1973, -0.2041, 0.2015, -0.2169, 0.2041, -0.2302, 0.205, -0.2434, 0.2041, -0.2562, 0.2015, -0.2682, 0.1973, -0.2795, 0.1916, -0.2899, 0.1846, -0.2993, 0.1763, -0.3076, 0.1669, -0.3146, 0.1565, -0.3203, 0.1452, -0.3245, 0.1331, -0.3271, 0.1204, -0.328, 0.1071, -0.3271, 0.0938, -0.3245, 0.0811, -0.3203, 0.069, -0.3146, 0.0577, -0.3076, 0.0473, -0.2993, 0.0379, -0.2899, 0.0297, -0.2795, 0.0227, -0.2682, 0.017, -0.2562, 0.0128, -0.2434, 0.0102, -0.2302, 0.0093, -0.2169, 0.0102, -0.2041, 0.0128, -0.1921, 0.017, -0.1808, 0.0227, -0.1704, 0.0297, -0.161, 0.0379, -0.1527, 0.0473, -0.1457, 0.0577, -0.14, 0.069, -0.1358, 0.0811, -0.1332, 0.0938]]
const PUPIL_L := [[-0.1559, 0.1129, -0.1564, 0.1217, -0.1582, 0.1302, -0.161, 0.1382, -0.1647, 0.1457, -0.1749, 0.1588, -0.188, 0.169, -0.1955, 0.1727, -0.2035, 0.1755, -0.212, 0.1772, -0.2208, 0.1778, -0.2296, 0.1772, -0.2381, 0.1755, -0.2461, 0.1727, -0.2536, 0.169, -0.2667, 0.1588, -0.2769, 0.1457, -0.2806, 0.1382, -0.2834, 0.1302, -0.2852, 0.1217, -0.2857, 0.1129, -0.2852, 0.1041, -0.2834, 0.0956, -0.2806, 0.0876, -0.2769, 0.0801, -0.2667, 0.067, -0.2536, 0.0568, -0.2461, 0.0531, -0.2381, 0.0503, -0.2296, 0.0485, -0.2208, 0.048, -0.212, 0.0485, -0.2035, 0.0503, -0.1955, 0.0531, -0.188, 0.0568, -0.1749, 0.067, -0.1647, 0.0801, -0.161, 0.0876, -0.1582, 0.0956, -0.1564, 0.1041]]
const NOSE := [[-0.0, 0.2139, -0.0123, 0.2116, -0.0223, 0.2055, -0.029, 0.1964, -0.0312, 0.1891, -0.0315, 0.1852, -0.0315, 0.0952, -0.0304, 0.0876, -0.0272, 0.0807, -0.0193, 0.0725, -0.0084, 0.0676, -0.0, 0.0665, 0.0123, 0.0688, 0.0223, 0.0749, 0.029, 0.084, 0.0312, 0.0913, 0.0315, 0.0952, 0.0315, 0.1852, 0.0304, 0.1928, 0.0272, 0.1997, 0.0192, 0.2079, 0.0084, 0.2128]]
const EYE_R := [[0.1323, 0.1071, 0.1332, 0.1204, 0.1358, 0.1331, 0.14, 0.1452, 0.1457, 0.1565, 0.1527, 0.1669, 0.161, 0.1763, 0.1704, 0.1846, 0.1808, 0.1916, 0.1921, 0.1973, 0.2042, 0.2015, 0.2169, 0.2041, 0.2302, 0.205, 0.2434, 0.2041, 0.2562, 0.2015, 0.2682, 0.1973, 0.2795, 0.1916, 0.2899, 0.1846, 0.2993, 0.1763, 0.3076, 0.1669, 0.3146, 0.1565, 0.3203, 0.1452, 0.3245, 0.1331, 0.3271, 0.1204, 0.328, 0.1071, 0.3271, 0.0938, 0.3245, 0.0811, 0.3203, 0.069, 0.3146, 0.0577, 0.3076, 0.0473, 0.2993, 0.0379, 0.2899, 0.0297, 0.2795, 0.0227, 0.2682, 0.017, 0.2562, 0.0128, 0.2434, 0.0102, 0.2302, 0.0093, 0.2169, 0.0102, 0.2042, 0.0128, 0.1921, 0.017, 0.1808, 0.0227, 0.1704, 0.0297, 0.161, 0.0379, 0.1527, 0.0473, 0.1457, 0.0577, 0.14, 0.069, 0.1358, 0.0811, 0.1332, 0.0938]]
const PUPIL_R := [[0.1559, 0.1129, 0.1565, 0.1217, 0.1582, 0.1302, 0.161, 0.1382, 0.1647, 0.1457, 0.1749, 0.1588, 0.188, 0.169, 0.1955, 0.1727, 0.2035, 0.1755, 0.212, 0.1772, 0.2208, 0.1778, 0.2296, 0.1772, 0.238, 0.1755, 0.2461, 0.1727, 0.2536, 0.169, 0.2667, 0.1588, 0.2769, 0.1457, 0.2806, 0.1382, 0.2834, 0.1302, 0.2851, 0.1217, 0.2857, 0.1129, 0.2851, 0.1041, 0.2834, 0.0956, 0.2806, 0.0876, 0.2769, 0.0801, 0.2667, 0.067, 0.2536, 0.0568, 0.2461, 0.0531, 0.238, 0.0503, 0.2296, 0.0485, 0.2208, 0.048, 0.212, 0.0485, 0.2035, 0.0503, 0.1955, 0.0531, 0.188, 0.0568, 0.1749, 0.067, 0.1647, 0.0801, 0.161, 0.0876, 0.1582, 0.0956, 0.1565, 0.1041]]

const CREDITS := [
	["title", "A GAME BY HASH"],
	["gap", ""],
	["head", "MUSIC"],
	["line", "\"Brittle Rille\" Kevin MacLeod (incompetech.com)"],
	["small", "Licensed under Creative Commons: By Attribution 4.0 License"],
	["small", "http://creativecommons.org/licenses/by/4.0/"],
	["gap", ""],
	["line", "\"Wet Riffs\" Kevin MacLeod (incompetech.com)"],
	["small", "Licensed under Creative Commons: By Attribution 4.0 License"],
	["small", "http://creativecommons.org/licenses/by/4.0/"],
	["gap", ""],
	["line", "\"Inspired\" Kevin MacLeod (incompetech.com)"],
	["small", "Licensed under Creative Commons: By Attribution 4.0 License"],
	["small", "http://creativecommons.org/licenses/by/4.0/"],
	["gap", ""],
	["head", "SOURCED SOUNDS"],
	["small", "ALL SOUNDS FROM FREESOUND.ORG"],
	["gap", ""],
	["line", "ID 262958   Glass Tap   by unicornaphobist"],
	["line", "ID 191626   jhd_clp_66   by dwsd"],
	["line", "ID 869998   Click   by chuckchuckgoof"],
	["line", "ID 742938   Low Machine Hum   by freekit"],
	["line", "ID 362506   Clonk1   by jetrod"],
	["line", "ID 151271   Metal Lever 1   by timgormly"],
	["line", "ID 815493   Mechanical Switch Latch 02   by xkeril"],
	["line", "ID 637521   Factory Ambience Industrial Pump Room Hum"],
	["small", "with PA Announcement, Heavy Echo and Pump Turn On Start   by kyles"],
	["line", "ID 407466   Buzzer   by loyalty_freak_music"],
	["line", "ID 497116   Xbox 360 Analogue Stick Click   by danlucaz"],
	["line", "ID 59523   Tram Accelerator Lever   by nikohfb"],
	["line", "ID 260815   Industrial Machine Cycle   by iccleste"],
	["line", "ID 131599   Kill Switch Large Breaker Switch   by echocinematics"],
	["line", "ID 878199   Turned On The TV   by pixel_stick"],
	["line", "ID 486536   Light Heavy Lights Turned On   by tiliadesign"],
	["line", "ID 351569   Blip   by ethraiel"],
	["line", "ID 151778   Clip In   by slappy13"],
	["line", "ID 727131   Page Flippage Turn   by ferretbyte"],
]

const FADE_IN := 0.7
const HOLD := 3.5
const FADE_OUT := 0.9

var _t := 0.0
var _out := false
var _out_t := 0.0
var _finished := false
var _items: Array = []
var _laid_for := Vector2.ZERO
var _fs := 14
var _lh := 21.0
var _top_pad := 0.0
var _logo_y := 0.0
var _logo_h := 0.0
var _logo_t0 := 0.0
var _end_t := 0.0
var _cam := 0.0
var _last_count := 0
var _has_lower := true


func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	z_index = 4000


func _f() -> Font:
	return font if font != null else ThemeDB.fallback_font


func _txt(t: String) -> String:
	return t if _has_lower else t.to_upper()


func _layout() -> void:
	_laid_for = size
	_has_lower = _f().has_char(0x61)
	var cell := minf(size.x, size.y)
	_fs = clampi(int(cell / 38.0), 11, 18)
	_lh = float(_fs) * 1.5
	_top_pad = size.y * 0.18
	_items.clear()
	var y := 0.0
	var t := 0.8
	for e in CREDITS:
		var kind: String = e[0]
		var txt := _txt(String(e[1]))
		var h := _lh
		var fsz := _fs
		match kind:
			"title":
				h = _lh * 2.6
				fsz = int(float(_fs) * 1.7)
			"head":
				h = _lh * 2.0
				fsz = int(float(_fs) * 1.25)
			"small":
				h = _lh * 1.15
				fsz = maxi(10, _fs - 2)
			"gap":
				h = _lh * 1.1
		var dur := 0.0
		var step := 0.15
		if txt != "":
			dur = 0.12 + float(txt.length()) * 0.009
			step = dur * 0.55 + 0.1
		_items.append({"kind": kind, "text": txt, "y": y, "h": h, "fs": fsz, "t0": t, "dur": dur})
		y += h
		t += step
	var u := cell * 0.065
	_logo_y = y + _lh * 1.5
	_logo_h = u * 5.4 + float(_fs) * 3.6
	_logo_t0 = t + 0.6
	_end_t = _logo_t0 + 1.4 + HOLD
	if credits_only:
		_end_t = t + 2.5


func _leave() -> void:
	if not _out:
		_out = true
		_out_t = 0.0
		leaving.emit()


func _process(delta: float) -> void:
	if size.x > 10.0 and size != _laid_for:
		_layout()
	_t += delta
	if _out:
		_out_t += delta
	elif _t >= _end_t and _end_t > 0.0:
		_leave()
	if _out and _out_t >= FADE_OUT and not _finished:
		_finished = true
		done.emit()
	var count := 0
	var latest_end := 0.0
	for it: Dictionary in _items:
		if float(it["t0"]) <= _t and String(it["text"]) != "":
			count += 1
		if float(it["t0"]) <= _t:
			latest_end = float(it["y"]) + float(it["h"])
	if count != _last_count:
		_last_count = count
		tick.emit()
	var target := maxf(0.0, _top_pad + latest_end - size.y * 0.7)
	if _t >= _logo_t0 and _logo_t0 > 0.0 and not credits_only:
		target = maxf(0.0, _top_pad + _logo_y + _logo_h * 0.5 - size.y * 0.5)
	_cam = lerpf(_cam, target, 1.0 - exp(-delta * 3.0))
	queue_redraw()


func _input(event: InputEvent) -> void:
	var skip := false
	if event is InputEventKey:
		skip = event.pressed and not event.echo
	elif event is InputEventMouseButton:
		skip = event.pressed
	if skip:
		get_viewport().set_input_as_handled()
		_leave()


func _pts(flat: Array, c: Vector2, w: float) -> PackedVector2Array:
	var p := PackedVector2Array()
	for i in range(0, flat.size(), 2):
		p.append(c + Vector2(float(flat[i]), float(flat[i + 1])) * w)
	return p


func _draw() -> void:
	var f := _f()
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.015, 0.01, 0.0))
	if _items.is_empty():
		return
	var fade := clampf(_t / FADE_IN, 0.0, 1.0)
	if _out:
		fade *= 1.0 - clampf(_out_t / FADE_OUT, 0.0, 1.0)
	var bright := ink.lerp(Color(1.0, 0.86, 0.5), 0.45)
	var newest := -1
	for i in _items.size():
		if float(_items[i]["t0"]) <= _t and String(_items[i]["text"]) != "":
			newest = i
	for i in _items.size():
		var it: Dictionary = _items[i]
		var t0 := float(it["t0"])
		var txt := String(it["text"])
		if _t < t0 or txt == "":
			continue
		var sy := _top_pad + float(it["y"]) - _cam
		var h := float(it["h"])
		if sy < -h or sy > size.y:
			continue
		var fsz := int(it["fs"])
		var dur := float(it["dur"])
		var n := txt.length() if dur <= 0.0 else int(clampf((_t - t0) / dur, 0.0, 1.0) * float(txt.length()))
		var shown := txt.substr(0, n)
		var edge := clampf((sy + h * 0.5) / (size.y * 0.16), 0.0, 1.0)
		var col := ink
		match String(it["kind"]):
			"title", "head":
				col = bright
			"small":
				col = Color(ink, 0.7)
		col.a *= fade * edge
		var base := sy + float(fsz) * 1.05
		draw_string(f, Vector2(0.0, base), shown, HORIZONTAL_ALIGNMENT_CENTER, size.x, fsz, col)
		if i == newest and not _out and fposmod(_t, 0.8) < 0.45:
			var w := f.get_string_size(shown, HORIZONTAL_ALIGNMENT_LEFT, -1, fsz).x
			draw_rect(Rect2(Vector2((size.x + w) * 0.5 + 3.0, base - float(fsz) * 0.8), Vector2(float(fsz) * 0.55, float(fsz) * 0.9)), Color(ink, fade * edge))
	if _t >= _logo_t0 and not credits_only:
		_draw_logo(f, fade * clampf((_t - _logo_t0) / 1.0, 0.0, 1.0))


func _draw_logo(f: Font, fade: float) -> void:
	var cell := minf(size.x, size.y)
	var u := cell * 0.065
	var half := Vector2(u * 3.0, u * 2.7)
	var c := Vector2(size.x * 0.5, _top_pad + _logo_y - _cam + half.y)
	var a := (0.82 + 0.18 * sin(_t * 4.0)) * fade
	var col := Color(ink, a)
	draw_rect(Rect2(c - half, half * 2.0), Color(ink, 0.07 * fade))
	draw_rect(Rect2(c - half, half * 2.0), Color(ink, 0.55 * a), false, 2.0)
	var tk := u * 0.5
	for sx in [-1.0, 1.0]:
		for sy in [-1.0, 1.0]:
			var p := c + Vector2(half.x * sx, half.y * sy)
			draw_line(p, p - Vector2(tk * sx, 0.0), col, 2.5)
			draw_line(p, p - Vector2(0.0, tk * sy), col, 2.5)
	var w := u * 4.4
	var head := _pts(HEAD[0], c, w)
	draw_colored_polygon(head, Color(ink, 0.10 * fade))
	head.append(head[0])
	draw_polyline(head, col, 3.0)
	for s in [JAW, MOUTH]:
		var pts := _pts(s[0], c, w)
		pts.append(pts[0])
		draw_polyline(pts, col if s == JAW else Color(ink, 0.7 * a), 2.0 if s == JAW else 1.5)
	for s in [EYE_L, EYE_R]:
		var pts := _pts(s[0], c, w)
		pts.append(pts[0])
		draw_polyline(pts, col, 2.5)
	for s in [PUPIL_L, PUPIL_R, NOSE]:
		draw_colored_polygon(_pts(s[0], c, w), col)
	var ly := c.y + half.y + float(_fs) * 2.2
	draw_string(f, Vector2(0.0, ly), _txt(engine_text), HORIZONTAL_ALIGNMENT_CENTER, size.x, _fs, col)
	if web_build:
		draw_string(f, Vector2(0.0, ly + float(_fs) * 2.4), "RELOAD THE PAGE TO CLOCK IN AGAIN", HORIZONTAL_ALIGNMENT_CENTER, size.x, maxi(11, _fs - 2), Color(ink, 0.45 * fade))
