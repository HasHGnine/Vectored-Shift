extends Control


const PAD_X := 26.0
const PAD_Y := 12.0
const MAX_DIGITS := 7

var font: Font = null
var ink := Color("ffb000")
var ink_bright := Color("ffd27a")
var ink_dim := Color("7a5400")
var bad_col := Color("e63946")
var font_size := 13
var currency := "CR"
var interest_pct := 1

var debt := 0
var funds := 0
var slip: Dictionary = {}
var amount := ""
var focused := false
var hover := ""
var note := ""
var note_bad := false
var paused := false
var tutorial := false
var tut_col := Color("7ff0ff")
var can_pay := false
var coords_on := false
var coord_rows: Array = []

var pen_strokes: Array = []
var _active_pen_pts := PackedVector2Array()
var _active_pen_col := Color("7cf7b8")
var _active_pen_w := 2.4

var _note_t := 0.0
var _press_t := 0.0
var _blink := -1
var _fs := 14
var _lh := 20.0
var _field := Rect2()
var _button := Rect2()
var _rule_y := 0.0


func _init() -> void:
	custom_minimum_size = Vector2(240, 160)
	clip_contents = true
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	resized.connect(queue_redraw)


func set_data(new_debt: int, new_funds: int, new_slip: Dictionary, payable := false) -> void:
	debt = new_debt
	funds = new_funds
	slip = new_slip
	can_pay = payable
	if not can_pay:
		focused = false
		amount = ""
	queue_redraw()


func say(text: String, bad := false) -> void:
	note = text
	note_bad = bad
	_note_t = 3.5
	queue_redraw()


func set_active_stroke(pts: PackedVector2Array, col: Color, w := 2.4) -> void:
	_active_pen_pts = pts.duplicate()
	_active_pen_col = col
	_active_pen_w = w
	queue_redraw()


func commit_active_stroke() -> void:
	if _active_pen_pts.size() >= 2:
		pen_strokes.append({"pts": _smooth(_active_pen_pts), "col": _active_pen_col, "w": _active_pen_w})
	clear_active_stroke()


func clear_active_stroke() -> void:
	_active_pen_pts = PackedVector2Array()
	queue_redraw()


func erase_last_stroke() -> void:
	if not pen_strokes.is_empty():
		pen_strokes.pop_back()
		queue_redraw()


func clear_all_strokes() -> void:
	pen_strokes.clear()
	clear_active_stroke()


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


func _draw_stroke(pts: PackedVector2Array, col: Color, w: float) -> void:
	if pts.size() < 2:
		return
	if pts.size() == 2 and pts[0].distance_to(pts[1]) < 0.5:
		draw_circle(pts[0], w * 0.5 + 1.8, Color(col, 0.22))
		draw_circle(pts[0], w * 0.5 + 0.4, col)
		return
	draw_polyline(pts, Color(col, 0.22), w + 3.5, true)
	draw_polyline(pts, col, w, true)


func set_coords(on: bool, rows: Array) -> void:
	if on == coords_on and rows == coord_rows:
		return
	coords_on = on
	coord_rows = rows.duplicate()
	queue_redraw()


func set_tut_col(c: Color) -> void:
	if c == tut_col:
		return
	tut_col = c
	if tutorial:
		queue_redraw()


func set_tutorial(on: bool) -> void:
	tutorial = on
	if on:
		focused = false
	queue_redraw()


func set_paused(on: bool) -> void:
	paused = on
	if on:
		focused = false
	queue_redraw()


func set_typing(on: bool) -> void:
	if focused == on:
		return
	focused = on
	_blink = -1
	queue_redraw()


func press_button() -> void:
	_press_t = 0.14
	queue_redraw()


func clear_amount() -> void:
	amount = ""
	queue_redraw()


func hit(p: Vector2) -> String:
	if paused:
		return ""
	if not can_pay:
		return ""
	_calc()
	if _button.has_point(p):
		return "pay"
	if _field.has_point(p):
		return "field"
	return ""


func set_hot(h: String) -> void:
	if h == hover:
		return
	hover = h
	queue_redraw()


func handle_key(ev: InputEventKey) -> String:
	var k: int = ev.keycode
	if ev.ctrl_pressed or ev.alt_pressed or ev.meta_pressed:
		return ""
	if k >= KEY_0 and k <= KEY_9 and not ev.shift_pressed:
		if not ev.echo and amount.length() < MAX_DIGITS:
			amount += str(k - KEY_0)
			queue_redraw()
		return ""
	if k >= KEY_KP_0 and k <= KEY_KP_9:
		if not ev.echo and amount.length() < MAX_DIGITS:
			amount += str(k - KEY_KP_0)
			queue_redraw()
		return ""
	match k:
		KEY_BACKSPACE:
			if amount.length() > 0:
				amount = amount.substr(0, amount.length() - 1)
				queue_redraw()
		KEY_DELETE:
			amount = ""
			queue_redraw()
		KEY_ENTER, KEY_KP_ENTER:
			if not ev.echo:
				return "pay"
		KEY_ESCAPE:
			return "blur"
	return ""


func _process(delta: float) -> void:
	if _note_t > 0.0:
		_note_t -= delta
		if _note_t <= 0.0:
			note = ""
			queue_redraw()
	if tutorial:
		queue_redraw()
	if _press_t > 0.0:
		_press_t -= delta
		if _press_t <= 0.0:
			queue_redraw()
	if focused:
		var b := int(float(Time.get_ticks_msec()) / 450.0) % 2
		if b != _blink:
			_blink = b
			queue_redraw()


func _font() -> Font:
	return font if font != null else ThemeDB.fallback_font


func _money(v: int) -> String:
	return "%s %d" % [currency, v]


func _slip_rows() -> int:
	if coords_on and not coord_rows.is_empty():
		return coord_rows.size()
	if slip.is_empty():
		return 1
	return 6 if int(slip.get("fine", 0)) > 0 else 5


func _need(fs: int) -> float:
	var lh := float(fs) * 1.3
	return PAD_Y * 2.0 + lh * (2.0 + 0.7 + float(_slip_rows())) + lh * 0.9 + lh * 1.7


func _calc() -> void:
	var fs := font_size
	while fs > 9 and _need(fs) > size.y:
		fs -= 1
	_fs = fs
	_lh = float(fs) * 1.3
	var bh := _lh * 1.7
	var box_top := size.y - PAD_Y - bh
	_rule_y = box_top - _lh * 0.55
	var f := _font()
	var bw := maxf(f.get_string_size("PAY DEBT", HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x + 26.0, 84.0)
	_button = Rect2(Vector2(size.x - PAD_X - bw, box_top), Vector2(bw, bh))
	_field = Rect2(Vector2(PAD_X, box_top), Vector2(maxf(40.0, _button.position.x - 8.0 - PAD_X), bh))


func _row(y: float, label: String, value: String, col: Color) -> void:
	var f := _font()
	var base := y + float(_fs) * 1.05
	var w := size.x - PAD_X * 2.0
	draw_string(f, Vector2(PAD_X, base), label, HORIZONTAL_ALIGNMENT_LEFT, w, _fs, col)
	if value != "":
		draw_string(f, Vector2(PAD_X, base), value, HORIZONTAL_ALIGNMENT_RIGHT, w, _fs, col)


func _rule(y: float) -> void:
	var x := PAD_X
	while x < size.x - PAD_X:
		draw_line(Vector2(x, y), Vector2(minf(x + 6.0, size.x - PAD_X), y), Color(ink, 0.45), 1.5)
		x += 11.0


func _draw() -> void:
	_calc()
	draw_rect(Rect2(Vector2.ZERO, size), Color("070605"))
	var f := _font()
	if paused:
		var pfs := maxi(_fs, 16)
		var py := size.y * 0.5 + float(pfs) * 0.35
		draw_string(f, Vector2(0.0, py), "GAME PAUSED", HORIZONTAL_ALIGNMENT_CENTER, size.x, pfs, ink_bright)
		return
	if tutorial:
		var tfs := maxi(_fs, 16)
		var showing := coords_on and not coord_rows.is_empty()
		var ty := size.y * 0.5 + float(tfs) * 0.35
		if showing:
			ty = PAD_Y + float(tfs) * 1.0
		if int(float(Time.get_ticks_msec()) / 550.0) % 2 == 0:
			draw_string(f, Vector2(0.0, ty), "TUTORIAL IN PROGRESS", HORIZONTAL_ALIGNMENT_CENTER, size.x, tfs, tut_col)
		if showing:
			var dy := ty + _lh * 0.75
			var dx := PAD_X
			while dx <= size.x - PAD_X:
				draw_circle(Vector2(dx, dy), 1.4, Color(tut_col, 0.8))
				dx += 9.0
			var ry := dy + _lh * 0.45
			for r in coord_rows:
				var row: Array = r
				_row(ry, String(row[0]), String(row[1]), ink_bright if bool(row[2]) else ink)
				ry += _lh
		for item in pen_strokes:
			_draw_stroke(item["pts"], item["col"], item["w"])
		if _active_pen_pts.size() >= 2:
			_draw_stroke(_smooth(_active_pen_pts), _active_pen_col, _active_pen_w)
		return
	var y := PAD_Y
	_row(y, "DEBT OWED", _money(debt), ink_bright)
	y += _lh
	_row(y, "PERSONAL ACCOUNT", _money(funds), ink)
	y += _lh
	_rule(y + _lh * 0.35)
	y += _lh * 0.7
	if coords_on and not coord_rows.is_empty():
		for r in coord_rows:
			var row: Array = r
			_row(y, String(row[0]), String(row[1]), ink_bright if bool(row[2]) else ink)
			y += _lh
	elif slip.is_empty():
		_row(y, "NO PAYSLIP FILED", "", ink_dim)
	else:
		_row(y, "INTEREST (%d%%)" % interest_pct, "+" + _money(int(slip["interest"])), ink)
		y += _lh
		_row(y, "WAGE PAY", _money(int(slip["wage"])), ink)
		y += _lh
		_row(y, "  TAX", "-" + _money(int(slip["tax"])), ink)
		y += _lh
		if int(slip.get("fine", 0)) > 0:
			_row(y, "  QUOTA FINE", "-" + _money(int(slip["fine"])), ink)
			y += _lh
		_row(y, "  DEBT PAYMENT", "-" + _money(int(slip["recovery"])), ink)
		y += _lh
		_row(y, "NET PAY", _money(int(slip["net"])), ink_bright)

	if note != "":
		var fade := clampf(_note_t / 0.6, 0.0, 1.0)
		var nc := (bad_col if note_bad else ink_bright)
		draw_string(f, Vector2(PAD_X, _rule_y + float(_fs) * 0.4), note, HORIZONTAL_ALIGNMENT_LEFT, size.x - PAD_X * 2.0, _fs, Color(nc, fade))
	else:
		_rule(_rule_y)

	if can_pay:
		_draw_pay_row(f)
	for item in pen_strokes:
		_draw_stroke(item["pts"], item["col"], item["w"])
	if _active_pen_pts.size() >= 2:
		_draw_stroke(_smooth(_active_pen_pts), _active_pen_col, _active_pen_w)


func _draw_pay_row(f: Font) -> void:
	var edge := ink_bright if focused else ink_dim
	draw_rect(_field, Color(0.03, 0.02, 0.0))
	if hover == "field" and not focused:
		draw_rect(_field, Color(ink, 0.08))
	draw_rect(_field, edge, false, 1.5)
	var tx := _field.position.x + 10.0
	var base := _field.position.y + (_field.size.y + float(_fs) * 0.7) * 0.5
	if amount == "" and not focused:
		draw_string(f, Vector2(tx, base), "AMOUNT", HORIZONTAL_ALIGNMENT_LEFT, _field.size.x - 14.0, _fs, ink_dim)
	else:
		var shown := amount
		if focused and _blink == 0:
			shown += "_"
		draw_string(f, Vector2(tx, base), shown, HORIZONTAL_ALIGNMENT_LEFT, _field.size.x - 14.0, _fs, ink_bright)
	var down := _press_t > 0.0
	var fill := Color(ink, 0.9) if down else (Color(ink, 0.2) if hover == "pay" else Color(ink, 0.08))
	draw_rect(_button, fill)
	draw_rect(_button, ink, false, 1.5)
	var label_col := Color("0b0a08") if down else ink_bright
	var bbase := _button.position.y + (_button.size.y + float(_fs) * 0.7) * 0.5
	draw_string(f, Vector2(_button.position.x, bbase), "PAY DEBT", HORIZONTAL_ALIGNMENT_CENTER, _button.size.x, _fs, label_col)
