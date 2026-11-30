class_name NixieCounter
extends Control


const GROUPS := 3
const PER_GROUP := 2
const ROLL_TIME := 0.3
const NAMES := ["Z", "X", "Y"]

var font: Font = null
var glow_col := Color("ff6a1a")
var core_col := Color(1.0, 0.62, 0.28)
var mat: ShaderMaterial = null

var _tubes: Array = []
var _vals: Array = [-1, -1, -1]
var _style := StyleBoxFlat.new()

func _init() -> void:
	custom_minimum_size = Vector2(300, 72)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	for i in GROUPS * PER_GROUP:
		_tubes.append({"shown": 0, "prev": 0, "anim": 1.0, "dir": 1})
	_style.bg_color = Color(0.07, 0.045, 0.03)
	_style.border_color = Color(0.55, 0.62, 0.62, 0.6)
	_style.set_border_width_all(2)
	_style.corner_radius_top_left = 14
	_style.corner_radius_top_right = 14
	_style.corner_radius_bottom_left = 4
	_style.corner_radius_bottom_right = 4

func set_palette(glow: Color, core: Color, tube_bg: Color) -> void:
	glow_col = glow
	core_col = core
	_style.bg_color = tube_bg
	queue_redraw()

func set_values(z: int, x: int, y: int) -> void:
	var v: Array = [z, x, y]
	for g in GROUPS:
		var nv: int = clampi(int(v[g]), 0, 99)
		var ov: int = int(_vals[g])
		if nv == ov:
			continue
		var dir := 1 if nv > ov else -1
		_vals[g] = nv
		var digits: Array = [floori(nv / 10.0), nv % 10]
		for t in PER_GROUP:
			var tube: Dictionary = _tubes[g * PER_GROUP + t]
			var d: int = int(digits[t])
			if ov < 0:
				tube["shown"] = d
				tube["prev"] = d
				tube["anim"] = 1.0
			elif int(tube["shown"]) != d:
				tube["prev"] = tube["shown"]
				tube["shown"] = d
				tube["anim"] = 0.0
				tube["dir"] = dir

func _metrics() -> Dictionary:
	var base_w := 28.0
	var base_h := 46.0
	var gap := 6.0
	var group_gap := 24.0
	var plate_h := 19.0
	var total := (base_w * PER_GROUP + gap * (PER_GROUP - 1)) * GROUPS + group_gap * (GROUPS - 1)
	var k := minf(1.0, minf((size.x - 24.0) / total, (size.y - 6.0) / (base_h + plate_h - 4.0)))
	k = maxf(k, 0.2)
	var span := total * k
	return {
		"k": k, "tw": base_w * k, "th": base_h * k, "gap": gap * k, "gg": group_gap * k,
		"span": span, "x0": (size.x - span) * 0.5, "y0": 4.0, "plate_h": plate_h * k,
	}

func _process(delta: float) -> void:
	for t in _tubes:
		var tube: Dictionary = t
		var a: float = tube["anim"]
		if a < 1.0:
			tube["anim"] = minf(1.0, a + delta / ROLL_TIME)
	if mat != null and size.x > 1.0 and size.y > 1.0:
		var m := _metrics()
		mat.set_shader_parameter("origin", Vector2(float(m["x0"]) / size.x, float(m["y0"]) / size.y))
		mat.set_shader_parameter("tube", Vector2(float(m["tw"]) / size.x, float(m["th"]) / size.y))
		mat.set_shader_parameter("gap", float(m["gap"]) / size.x)
		mat.set_shader_parameter("group_gap", float(m["gg"]) / size.x)
	queue_redraw()

func _draw() -> void:
	var f: Font = font if font != null else ThemeDB.fallback_font
	var m := _metrics()
	var k: float = m["k"]
	var tw: float = m["tw"]
	var th: float = m["th"]
	var g_gap: float = m["gap"]
	var gg: float = m["gg"]
	var span: float = m["span"]
	var x0: float = m["x0"]
	var y0: float = m["y0"]
	var plate_h: float = m["plate_h"]
	var fs := int(th * 0.78)
	draw_rect(Rect2(Vector2.ZERO, size), Color("070605"))

	var plate := Rect2(x0 - 5.0, y0 + th - 6.0, span + 10.0, plate_h + 6.0)
	draw_rect(plate, Color("2b2a27"))
	draw_rect(plate, Color("141311"), false, 2.0)
	var bolt_y := plate.position.y + plate.size.y * 0.5 + 2.0
	draw_circle(Vector2(plate.position.x + 5.0, bolt_y), 2.0, Color("141311"))
	draw_circle(Vector2(plate.end.x - 5.0, bolt_y), 2.0, Color("141311"))

	var lfs := maxi(12, int(17.0 * k))
	var idx := 0
	var gw := tw * PER_GROUP + g_gap * (PER_GROUP - 1)
	for g in GROUPS:
		var gx := x0 + float(g) * (gw + gg)
		for t in PER_GROUP:
			var rect := Rect2(gx + float(t) * (tw + g_gap), y0, tw, th)
			var tube: Dictionary = _tubes[idx]
			_draw_tube(f, rect, fs, tube)
			idx += 1
		var lp := Vector2(gx, plate.end.y - 5.0)
		draw_string(f, lp + Vector2(1.0, 1.0), String(NAMES[g]), HORIZONTAL_ALIGNMENT_CENTER, gw, lfs, Color("0b0a09"))
		draw_string(f, lp, String(NAMES[g]), HORIZONTAL_ALIGNMENT_CENTER, gw, lfs, Color("8d8a7e"))

func _draw_tube(f: Font, rect: Rect2, fs: int, tube: Dictionary) -> void:
	draw_style_box(_style, rect)
	var c := Vector2(rect.position.x + rect.size.x * 0.5, rect.position.y + rect.size.y * 0.52)
	_digit(f, c, 8, fs, 0.09, false)
	var a: float = tube["anim"]
	var e := a * a * (3.0 - 2.0 * a)
	var dir: int = tube["dir"]
	var travel := rect.size.y * 0.42
	if a < 1.0:
		_digit(f, c + Vector2(0.0, -float(dir) * e * travel), int(tube["prev"]), fs, 1.0 - e, true)
		_digit(f, c + Vector2(0.0, float(dir) * (1.0 - e) * travel), int(tube["shown"]), fs, e, true)
	else:
		_digit(f, c, int(tube["shown"]), fs, 1.0, true)

func _digit(f: Font, c: Vector2, d: int, fs: int, alpha: float, lit: bool) -> void:
	if alpha <= 0.01:
		return
	var txt := str(d)
	var w := float(fs)
	var base := c + Vector2(-w * 0.5, (f.get_ascent(fs) - f.get_descent(fs)) * 0.5)
	if not lit:
		draw_string(f, base, txt, HORIZONTAL_ALIGNMENT_CENTER, w, fs, Color(glow_col, alpha))
		return
	draw_circle(c, float(fs) * 0.75, Color(glow_col, 0.05 * alpha))
	draw_circle(c, float(fs) * 0.5, Color(glow_col, 0.07 * alpha))
	for o: Vector2 in [Vector2(-1.6, 0.0), Vector2(1.6, 0.0), Vector2(0.0, -1.6), Vector2(0.0, 1.6)]:
		draw_string(f, base + o, txt, HORIZONTAL_ALIGNMENT_CENTER, w, fs, Color(glow_col, 0.28 * alpha))
	draw_string(f, base, txt, HORIZONTAL_ALIGNMENT_CENTER, w, fs, Color(core_col, alpha))
