extends Control


signal finished(operator_name: String, operator_no: String)
signal sfx(key: String)

const PAPER := Color("e8dfc6")
const INK := Color("2a2418")
const DIM := Color("7a705a")
const FAINT := Color("8a7f66")
const BLUE := Color("1b2f7a")
const RED := Color("b3261e")
const SHEET_W := 800.0
const PAD := 40.0
const FS := 13
const LH := 20.0
const SIG_H := 100.0
const PenOverlayScr := preload("res://controls/light_pen_overlay.gd")
const INK_MIN_STEP := 1.5
const INK_W_SLOW := 2.9
const INK_W_FAST := 1.5
const INK_FAST_PX_S := 1500.0

var font: Font
var date_text := "5 November 1984"
var name_max := 40
var sig_w := 380.0
var pen_lean := 1.0
var stamp_t := 0.0

var _sheet: Control
var _name: LineEdit
var _pad: Control
var _pen: Control
var _stamp_layer: Control
var _clear: Button
var _submit: Button
var _clock_in: Button
var _withdraw: Button
var _cmds: Array = []
var _y := 0.0
var _space := 6.0
var _name_x := 0.0
var _name_y := 0.0
var _msg_y := 0.0
var _btn_y := 0.0
var _pad_rect := Rect2()
var _strokes: Array = []
var _speeds: Array = []
var _drawing := false
var _last_ms := 0
var _grabbed_input := false
var _ink := 0.0
var _msg := ""
var _done := false
var _no := ""


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	if font == null:
		font = ThemeDB.fallback_font
	_space = font.get_string_size(" ", HORIZONTAL_ALIGNMENT_LEFT, -1, FS).x
	_sheet = Control.new()
	_sheet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_sheet)
	_layout()
	_build_controls()
	_pen = PenOverlayScr.new()
	_pen.set("cordless", true)
	_pen.set("look", 1)
	_pen.set("accent", BLUE.lightened(0.35))
	_pen.set("lean_amount", pen_lean)
	_pen.set_anchors_preset(Control.PRESET_FULL_RECT)
	_pen.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_pen)
	_sheet.draw.connect(_draw_sheet)
	resized.connect(_fit)
	get_viewport().size_changed.connect(_fit)
	_fit()
	_fit.call_deferred()
	_check()
	modulate.a = 0.0
	var tw := create_tween()
	tw.tween_interval(0.5)
	tw.tween_property(self, "modulate:a", 1.0, 0.9)
	tw.tween_callback(func() -> void: _name.grab_focus())


func _process(_delta: float) -> void:
	if _pen == null or _pad == null:
		return
	var inside := false
	if not _done and modulate.a > 0.5:
		inside = Rect2(Vector2.ZERO, _pad.size).has_point(_pad.get_local_mouse_position())
	if inside:
		_pen.set("tip_pos", get_local_mouse_position())
		_pen.set("writing", _drawing)
	if inside != bool(_pen.get("active")):
		_pen.set("active", inside)
		_pen.queue_redraw()
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN if inside else Input.MOUSE_MODE_VISIBLE
	_set_dense_input(inside)


func _set_dense_input(on: bool) -> void:
	if on == _grabbed_input:
		return
	_grabbed_input = on
	Input.use_accumulated_input = not on


func _exit_tree() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	Input.use_accumulated_input = true


func _fit() -> void:
	if _sheet == null:
		return
	var vs := get_viewport_rect().size
	position = Vector2.ZERO
	size = vs
	var avail := vs - Vector2(24.0, 24.0)
	var s := 1.0
	if avail.x > 0.0 and avail.y > 0.0:
		s = clampf(minf(avail.x / _sheet.size.x, avail.y / _sheet.size.y), 0.3, 1.0)
	_sheet.scale = Vector2(s, s)
	_sheet.position = ((vs - _sheet.size * s) * 0.5).floor()


func _text(p: Vector2, t: String, fs: int, col: Color, bold := false) -> void:
	_cmds.append({"k": "t", "p": p, "t": t, "fs": fs, "c": col, "b": bold})


func _line(a: Vector2, b: Vector2, col: Color, w := 1.0) -> void:
	_cmds.append({"k": "r", "a": a, "b": b, "c": col, "w": w})


func _quad(pts: PackedVector2Array, a: Vector2, c: Vector2, b: Vector2) -> void:
	for i in range(1, 9):
		var t := float(i) / 8.0
		var u := 1.0 - t
		pts.append(a * (u * u) + c * (2.0 * u * t) + b * (t * t))


func _cubic(pts: PackedVector2Array, a: Vector2, c1: Vector2, c2: Vector2, b: Vector2) -> void:
	for i in range(1, 11):
		var t := float(i) / 10.0
		var u := 1.0 - t
		pts.append(a * (u * u * u) + c1 * (3.0 * u * u * t) + c2 * (3.0 * u * t * t) + b * (t * t * t))


func _scribble(r: RandomNumberGenerator, fs: int) -> Array:
	var n := 2 + int(r.randf() * 7.0)
	var u := 4.8 + r.randf() * 0.8
	var base := 9.0
	var xh := 5.2 * (0.9 + r.randf() * 0.2)
	var pts := PackedVector2Array([Vector2(0.0, base)])
	var x := 0.0
	for i in n:
		var q := r.randf()
		var e := x + u * (0.8 + r.randf() * 0.4)
		var a := Vector2(x, base)
		var b := Vector2(e, base)
		if q < 0.4:
			_quad(pts, a, Vector2((x + e) * 0.5, base - xh * 1.7), b)
		elif q < 0.65:
			_quad(pts, a, Vector2((x + e) * 0.5, base + xh * 0.7), b)
		elif q < 0.8:
			_cubic(pts, a, Vector2(x + u * 1.5, base - xh * 2.2), Vector2(x - u * 0.5, base - xh * 2.2), b)
		elif q < 0.92:
			var top := Vector2(x + u * 0.35, base - xh * (1.9 + r.randf() * 0.5))
			pts.append(top)
			_quad(pts, top, Vector2(x + u * 0.7, base - xh * 0.3), b)
		else:
			var mid := Vector2(x + u * 0.6, base + xh * 0.6)
			_quad(pts, a, Vector2(x + u * 0.3, base + xh * 1.1), mid)
			_quad(pts, mid, Vector2(x + u * 0.9, base + xh * 0.1), b)
		x = e
	var s := float(fs) / 12.0
	for i in pts.size():
		pts[i] = pts[i] * s
	return [pts, x * s]


func _flow(tokens: Array, x: float, max_w: float, seed_v: int, fs := FS, col := INK) -> void:
	var r := RandomNumberGenerator.new()
	r.seed = seed_v
	var gap := font.get_string_size(" ", HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var cx := x
	var lh := LH if fs >= FS else LH - 4.0
	for tk in tokens:
		if tk is String:
			for w in (tk as String).split(" ", false):
				var tw := font.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
				if cx + tw > x + max_w and cx > x:
					cx = x
					_y += lh
				_text(Vector2(cx, _y + float(fs) + 1.0), w, fs, col)
				cx += tw + gap
		else:
			for i in int(tk):
				var sw := _scribble(r, fs)
				var w_px: float = sw[1]
				if cx + w_px > x + max_w and cx > x:
					cx = x
					_y += lh
				_cmds.append({"k": "s", "pts": sw[0], "p": Vector2(cx, _y + float(fs) + 1.0 - 9.0 * float(fs) / 12.0)})
				cx += w_px + gap
	_y += lh


func _section(num: String, title: Variant, paras: Array, seed_v: int) -> void:
	_y += 10.0
	var hx := PAD
	_text(Vector2(hx, _y + 13.0), num, 11, INK, true)
	hx += font.get_string_size(num + "  ", HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
	if title is String:
		_text(Vector2(hx, _y + 13.0), title as String, 11, INK, true)
	else:
		var r := RandomNumberGenerator.new()
		r.seed = seed_v * 31 + 7
		for i in int(title):
			var sw := _scribble(r, 11)
			_cmds.append({"k": "s", "pts": sw[0], "p": Vector2(hx, _y + 13.0 - 9.0 * 11.0 / 12.0)})
			hx += float(sw[1]) + 6.0
	_y += 18.0
	_line(Vector2(PAD, _y), Vector2(SHEET_W - PAD, _y), INK, 1.0)
	_y += 5.0
	var k := 0
	for p in paras:
		_flow(p as Array, PAD, SHEET_W - PAD * 2.0, seed_v * 101 + k)
		k += 1


func _layout() -> void:
	_cmds.clear()
	_y = 28.0
	_text(Vector2(PAD, _y + 11.0), "INFINITY A  /  SHIPPING DIVISION", 11, INK, true)
	var r := RandomNumberGenerator.new()
	r.seed = 2 * 7919 + 13
	var w1 := _scribble(r, 11)
	var w2 := _scribble(r, 11)
	var rx := SHEET_W - PAD - float(w1[1]) - float(w2[1]) - 6.0
	_cmds.append({"k": "s", "pts": w1[0], "p": Vector2(rx, _y + 12.0 - 9.0 * 11.0 / 12.0)})
	_cmds.append({"k": "s", "pts": w2[0], "p": Vector2(rx + float(w1[1]) + 6.0, _y + 12.0 - 9.0 * 11.0 / 12.0)})
	_y += 20.0
	_line(Vector2(PAD, _y), Vector2(SHEET_W - PAD, _y), INK, 1.5)
	_line(Vector2(PAD, _y + 3.0), Vector2(SHEET_W - PAD, _y + 3.0), INK, 1.5)
	_y += 14.0
	_text(Vector2(PAD, _y + 20.0), "APPLICATION & CONTRACT OF EMPLOYMENT", 20, INK, true)
	_y += 34.0
	_flow([19], PAD, SHEET_W - PAD * 2.0, 14 * 7919 + 13, 11, DIM)

	_section("1.", "POSITION", [[7, "Infinity seeks one Crane Operator.", 8]], 1)
	_section("2.", "DUTIES", [[5, "Shift packages between designated points.", 11]], 2)
	_section("3.", 2, [[11, "Directives are carried out as given, and are not to be questioned.", 14]], 3)
	_section("4.", 1, [[9, "Any disobedience forfeits wages for the period.", 12]], 4)
	_section("5.", 2, [[27]], 5)
	_section("6.", 2, [[16]], 6)

	_y += 14.0
	_name_y = _y
	var label := "Full name (print):"
	_text(Vector2(PAD, _y + 18.0), label, FS, INK)
	_name_x = PAD + font.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, FS).x + 12.0
	_line(Vector2(_name_x, _y + 27.0), Vector2(SHEET_W - PAD, _y + 27.0), INK, 1.0)
	_y += 40.0
	_pad_rect = Rect2(PAD, _y, clampf(sig_w, 200.0, SHEET_W - PAD * 2.0), SIG_H)
	_y += SIG_H
	_msg_y = _y + 8.0
	_y += 50.0
	_btn_y = _y
	_y += 40.0
	_y += 10.0
	_flow([40], PAD, SHEET_W - PAD * 2.0, 30 * 7919 + 13, 11, DIM)
	_sheet.size = Vector2(SHEET_W, _y + 26.0)


func _mk_button(text: String) -> Button:
	var b := Button.new()
	b.text = text
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_override("font", font)
	b.add_theme_font_size_override("font_size", 12)
	b.add_theme_color_override("font_color", INK)
	b.add_theme_color_override("font_hover_color", PAPER)
	b.add_theme_color_override("font_pressed_color", PAPER)
	b.add_theme_color_override("font_disabled_color", Color(INK, 0.35))
	for st in ["normal", "hover", "pressed", "disabled"]:
		var sb := StyleBoxFlat.new()
		sb.set_corner_radius_all(0)
		sb.set_border_width_all(2)
		sb.content_margin_left = 16.0
		sb.content_margin_right = 16.0
		sb.content_margin_top = 8.0
		sb.content_margin_bottom = 8.0
		match st:
			"normal":
				sb.bg_color = Color(0, 0, 0, 0)
				sb.border_color = INK
			"hover":
				sb.bg_color = INK
				sb.border_color = INK
			"pressed":
				sb.bg_color = INK.lightened(0.15)
				sb.border_color = INK
			"disabled":
				sb.bg_color = Color(0, 0, 0, 0)
				sb.border_color = Color(INK, 0.35)
		b.add_theme_stylebox_override(st, sb)
	_sheet.add_child(b)
	return b


func _build_controls() -> void:
	_name = LineEdit.new()
	_name.position = Vector2(_name_x, _name_y)
	_name.size = Vector2(SHEET_W - PAD - _name_x, 26.0)
	_name.max_length = name_max
	_name.placeholder_text = "Applicant name"
	_name.add_theme_font_override("font", font)
	_name.add_theme_font_size_override("font_size", FS + 1)
	_name.add_theme_color_override("font_color", BLUE)
	_name.add_theme_color_override("font_uneditable_color", BLUE)
	_name.add_theme_color_override("font_placeholder_color", Color(FAINT, 0.8))
	_name.add_theme_color_override("caret_color", BLUE)
	_name.add_theme_color_override("selection_color", Color(BLUE, 0.25))
	for st in ["normal", "focus", "read_only"]:
		_name.add_theme_stylebox_override(st, StyleBoxEmpty.new())
	_name.text_changed.connect(func(_t: String) -> void: _check())
	_name.text_submitted.connect(func(_t: String) -> void: _on_submit())
	_sheet.add_child(_name)

	_pad = Control.new()
	_pad.position = _pad_rect.position
	_pad.size = _pad_rect.size
	_pad.mouse_default_cursor_shape = Control.CURSOR_ARROW
	_pad.draw.connect(_draw_pad)
	_pad.gui_input.connect(_pad_input)
	_sheet.add_child(_pad)

	_clear = _mk_button("CLEAR")
	_clear.pressed.connect(_on_clear)
	_submit = _mk_button("SUBMIT APPLICATION")
	_submit.pressed.connect(_on_submit)
	_clock_in = _mk_button("CLOCK IN  >")
	_clock_in.pressed.connect(_on_clock_in)
	_withdraw = _mk_button("WITHDRAW APPLICATION")
	_withdraw.pressed.connect(_on_withdraw)
	var x := PAD
	for b in [_clear, _submit]:
		(b as Button).position = Vector2(x, _btn_y)
		x += (b as Button).get_combined_minimum_size().x + 10.0
	x = PAD
	for b in [_clock_in, _withdraw]:
		(b as Button).position = Vector2(x, _btn_y)
		x += (b as Button).get_combined_minimum_size().x + 10.0
	_clock_in.visible = false
	_withdraw.visible = false

	_stamp_layer = Control.new()
	_stamp_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_stamp_layer.position = Vector2.ZERO
	_stamp_layer.size = _sheet.size
	_stamp_layer.draw.connect(_draw_stamp)
	_sheet.add_child(_stamp_layer)


func _check() -> void:
	var ok_name := _name.text.strip_edges().length() > 1
	var ok_sig := _ink > 80.0
	_submit.disabled = not (ok_name and ok_sig)
	var m := "NAME MISSING" if not ok_name else ("SIGNATURE MISSING" if not ok_sig else "READY")
	if m != _msg:
		_msg = m
		_sheet.queue_redraw()


func _on_clear() -> void:
	_strokes.clear()
	_speeds.clear()
	_ink = 0.0
	sfx.emit("button")
	_pad.queue_redraw()
	_check()


func _on_submit() -> void:
	if _done or _submit.disabled:
		return
	var nm := _name.text.strip_edges()
	var h := 2166136261
	for ch in nm.to_lower():
		h = h ^ ch.unicode_at(0)
		h = (h * 16777619) & 0xFFFFFFFF
	_no = "IA-%05d" % (h % 100000)
	_done = true
	_name.editable = false
	_name.release_focus()
	_clear.visible = false
	_submit.visible = false
	_clock_in.visible = true
	_withdraw.visible = true
	stamp_t = 0.0
	create_tween().tween_method(_stamp_step, 0.0, 1.0, 0.35)
	_pad.mouse_default_cursor_shape = Control.CURSOR_ARROW
	_drawing = false
	_sheet.queue_redraw()


func _stamp_step(v: float) -> void:
	stamp_t = v
	_stamp_layer.queue_redraw()


func _on_withdraw() -> void:
	sfx.emit("button")
	_done = false
	stamp_t = 0.0
	_stamp_layer.queue_redraw()
	_name.editable = true
	_name.text = ""
	_strokes.clear()
	_speeds.clear()
	_ink = 0.0
	_clear.visible = true
	_submit.visible = true
	_clock_in.visible = false
	_withdraw.visible = false
	_pad.mouse_default_cursor_shape = Control.CURSOR_ARROW
	_pad.queue_redraw()
	_check()
	_name.grab_focus()


func _on_clock_in() -> void:
	if not _done:
		return
	_clock_in.disabled = true
	_withdraw.disabled = true
	sfx.emit("button")
	finished.emit(_name.text.strip_edges(), _no)


func _pad_input(event: InputEvent) -> void:
	if _done:
		return
	var mb := event as InputEventMouseButton
	if mb != null and mb.button_index == MOUSE_BUTTON_LEFT:
		if mb.pressed:
			_drawing = true
			_last_ms = Time.get_ticks_msec()
			_strokes.append(PackedVector2Array([mb.position]))
			_speeds.append(PackedFloat32Array([0.0]))
		else:
			_drawing = false
		_pad.queue_redraw()
		return
	var mm := event as InputEventMouseMotion
	if mm != null and _drawing and not _strokes.is_empty():
		var s: PackedVector2Array = _strokes[_strokes.size() - 1]
		var d: float = s[s.size() - 1].distance_to(mm.position)
		if d < INK_MIN_STEP:
			return
		var sp: PackedFloat32Array = _speeds[_speeds.size() - 1]
		var now := Time.get_ticks_msec()
		var v := d / maxf(0.001, float(now - _last_ms) / 1000.0)
		_last_ms = now
		var prev := float(sp[sp.size() - 1])
		_ink += d
		s.append(mm.position)
		sp.append(lerpf(prev, clampf(v / INK_FAST_PX_S, 0.0, 1.0), 0.3))
		_strokes[_strokes.size() - 1] = s
		_speeds[_speeds.size() - 1] = sp
		_pad.queue_redraw()
		_check()


func _smooth(p: PackedVector2Array) -> PackedVector2Array:
	var n := p.size()
	if n < 3:
		return p
	var out := PackedVector2Array()
	out.append(p[0])
	for i in range(1, n - 1):
		var a := (p[i - 1] + p[i]) * 0.5
		var b := (p[i] + p[i + 1]) * 0.5
		for k in range(1, 5):
			var t := float(k) / 4.0
			var u := 1.0 - t
			out.append(a * (u * u) + p[i] * (2.0 * u * t) + b * (t * t))
	out.append(p[n - 1])
	return out


func _draw_stroke(pts: PackedVector2Array, spd: PackedFloat32Array) -> void:
	if pts.size() == 1:
		_pad.draw_circle(pts[0], 1.5, BLUE)
		return
	var sm := _smooth(pts)
	var n := sm.size()
	var src := pts.size()
	var prev_w := INK_W_SLOW
	for i in range(1, n):
		var idx := mini(i, src - 1) if src < 3 else mini((i + 3) / 4, src - 1)
		var sv := float(spd[idx]) if idx < spd.size() else 0.0
		var w := lerpf(INK_W_SLOW, INK_W_FAST, clampf(sv, 0.0, 1.0))
		w = lerpf(prev_w, w, 0.35)
		prev_w = w
		_pad.draw_line(sm[i - 1], sm[i], BLUE, w, true)
		_pad.draw_circle(sm[i], w * 0.5, BLUE)


func _draw_pad() -> void:
	var sz := _pad.size
	_pad.draw_rect(Rect2(Vector2.ZERO, sz), Color("f3ecd6"))
	_pad.draw_dashed_line(Vector2(0.5, 0.5), Vector2(sz.x - 0.5, 0.5), INK, 1.0, 4.0)
	_pad.draw_dashed_line(Vector2(sz.x - 0.5, 0.5), Vector2(sz.x - 0.5, sz.y - 0.5), INK, 1.0, 4.0)
	_pad.draw_dashed_line(Vector2(sz.x - 0.5, sz.y - 0.5), Vector2(0.5, sz.y - 0.5), INK, 1.0, 4.0)
	_pad.draw_dashed_line(Vector2(0.5, sz.y - 0.5), Vector2(0.5, 0.5), INK, 1.0, 4.0)
	var cx := 20.0
	var cy := sz.y - 36.0
	_pad.draw_line(Vector2(cx - 6.0, cy - 6.0), Vector2(cx + 6.0, cy + 6.0), FAINT, 1.6, true)
	_pad.draw_line(Vector2(cx - 6.0, cy + 6.0), Vector2(cx + 6.0, cy - 6.0), FAINT, 1.6, true)
	_pad.draw_line(Vector2(34.0, sz.y - 30.0), Vector2(sz.x - 12.0, sz.y - 30.0), INK, 1.0)
	for k in _strokes.size():
		var pts: PackedVector2Array = _strokes[k]
		var spd: PackedFloat32Array = _speeds[k] if k < _speeds.size() else PackedFloat32Array()
		_draw_stroke(pts, spd)


func _put(p: Vector2, t: String, fs: int, col: Color, bold: bool) -> void:
	_sheet.draw_string(font, p, t, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)
	if bold:
		_sheet.draw_string(font, p + Vector2(0.6, 0.0), t, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)


func _draw_logo(ci: CanvasItem, o: Vector2, k: float, col: Color) -> void:
	var v := PackedVector2Array([o + Vector2(26, 176) * k, o + Vector2(100, 24) * k, o + Vector2(174, 176) * k])
	ci.draw_polyline(v, col, 15.0 * k, true)
	var p := PackedVector2Array([o + Vector2(100, 128) * k])
	var seg := [
		[Vector2(100, 128), Vector2(122, 92), Vector2(170, 92), Vector2(170, 128)],
		[Vector2(170, 128), Vector2(170, 164), Vector2(122, 164), Vector2(100, 128)],
		[Vector2(100, 128), Vector2(78, 92), Vector2(30, 92), Vector2(30, 128)],
		[Vector2(30, 128), Vector2(30, 164), Vector2(78, 164), Vector2(100, 128)]]
	for sg in seg:
		var a: Vector2 = sg[0]
		var c1: Vector2 = sg[1]
		var c2: Vector2 = sg[2]
		var b: Vector2 = sg[3]
		for i in range(1, 13):
			var t := float(i) / 12.0
			var u := 1.0 - t
			p.append(o + (a * (u * u * u) + c1 * (3.0 * u * u * t) + c2 * (3.0 * u * t * t) + b * (t * t * t)) * k)
	ci.draw_polyline(p, col, 9.0 * k, true)


func _draw_mark(sz: Vector2) -> void:
	var k := minf(sz.x * 0.78, 520.0) / 200.0
	var o := Vector2((sz.x - 200.0 * k) * 0.5, sz.y * 0.46 - 100.0 * k)
	_draw_logo(_sheet, o, k, Color(INK, 0.075))


func _draw_sheet() -> void:
	var sz := _sheet.size
	for i in 6:
		var g := float(i) * 3.0
		_sheet.draw_rect(Rect2(Vector2(-g, -g + 8.0), sz + Vector2(g * 2.0, g * 2.0)), Color(0, 0, 0, 0.09))
	_sheet.draw_rect(Rect2(Vector2.ZERO, sz), PAPER)
	_draw_mark(sz)
	for c in _cmds:
		var d: Dictionary = c
		match String(d["k"]):
			"t":
				_put(d["p"], String(d["t"]), int(d["fs"]), d["c"], bool(d["b"]))
			"r":
				_sheet.draw_line(d["a"], d["b"], d["c"], float(d["w"]))
			"s":
				var pts: PackedVector2Array = d["pts"]
				var off: Vector2 = d["p"]
				var moved := PackedVector2Array()
				moved.resize(pts.size())
				for i in pts.size():
					moved[i] = pts[i] + off
				_sheet.draw_polyline(moved, DIM, 1.1, true)
	if not _done:
		_put(Vector2(PAD, _msg_y + 12.0), _msg, 11, FAINT, false)
	else:
		_put(Vector2(PAD, _msg_y + 12.0), "APPLICATION RECEIVED.", FS, INK, true)
		var rcpt := "Operator: %s.  Employee no. %s.  Effective: %s.  Report for shift." % [_name.text.strip_edges(), _no, date_text]
		_sheet.draw_multiline_string(font, Vector2(PAD, _msg_y + 12.0 + LH), rcpt, HORIZONTAL_ALIGNMENT_LEFT, SHEET_W - PAD * 2.0, FS, 2, INK)


func _draw_stamp() -> void:
	if stamp_t <= 0.0:
		return
	var sc := lerpf(2.2, 1.0, stamp_t)
	var center := Vector2(_pad_rect.end.x + 96.0, _pad_rect.position.y + SIG_H * 0.5 + 4.0)
	var a := clampf(stamp_t * 1.6, 0.0, 1.0) * 0.85
	var col := Color(RED, a)
	_stamp_layer.draw_set_transform(center, -0.21, Vector2(sc, sc))
	var box := Rect2(Vector2(-62.0, -62.0), Vector2(124.0, 124.0))
	_stamp_layer.draw_rect(box, col, false, 4.5)
	_stamp_layer.draw_rect(box.grow(-8.0), col, false, 1.5)
	_draw_logo(_stamp_layer, Vector2(-37.0, -50.0), 0.37, col)
	_stamp_layer.draw_string(font, Vector2(-62.0, 49.0), date_text.to_upper(), HORIZONTAL_ALIGNMENT_CENTER, 124.0, 10, col)
	_stamp_layer.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
