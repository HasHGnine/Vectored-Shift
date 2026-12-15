class_name TerminalLog
extends Control


const PAD := 22.0

var font: Font = null
var ink := Color("ffb000")
var font_size := 18
var items: Array = []
var scroll := 0
var _rows: Array = []
var _dirty := true
var _dragging := false
var _drag_accum := 0.0
var pen_strokes: Array = []
var _active_pen_pts := PackedVector2Array()
var _active_pen_col := Color("7cf7b8")
var _active_pen_w := 2.4

func _paper_top_row() -> int:
	_ensure_rows()
	var vis := _rows_visible()
	var end_i := _rows.size() - scroll
	return maxi(0, end_i - vis)

func screen_to_paper(p: Vector2) -> Vector2:
	var top_row := _paper_top_row()
	return Vector2(p.x, p.y + float(top_row) * _line_h())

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

func _draw_pen_strokes(top_row: int, lh: float) -> void:
	var y_off := float(top_row) * lh
	for item in pen_strokes:
		_draw_single_term_stroke(item["pts"], item["col"], item["w"], y_off)
	if _active_pen_pts.size() >= 2:
		_draw_single_term_stroke(_smooth(_active_pen_pts), _active_pen_col, _active_pen_w, y_off)

func _draw_single_term_stroke(pts: PackedVector2Array, col: Color, w: float, y_off: float) -> void:
	if pts.size() < 2:
		return
	var scr := PackedVector2Array()
	for pp in pts:
		scr.append(Vector2(pp.x, pp.y - y_off))
	if scr.size() == 2 and scr[0].distance_to(scr[1]) < 0.5:
		draw_circle(scr[0], w * 0.5 + 1.8, Color(col, 0.22))
		draw_circle(scr[0], w * 0.5 + 0.4, col)
		return
	draw_polyline(scr, Color(col, 0.22), w + 3.5, true)
	draw_polyline(scr, col, w, true)

func _init() -> void:
	custom_minimum_size = Vector2(180, 220)
	clip_contents = true
	mouse_filter = Control.MOUSE_FILTER_STOP
	resized.connect(_on_resized)

func _on_resized() -> void:
	_dirty = true
	queue_redraw()

func clear_all() -> void:
	items.clear()
	_rows.clear()
	_dirty = true
	scroll = 0
	queue_redraw()

func add_text(txt: String, col := Color(0, 0, 0, 0)) -> Dictionary:
	var c := col if col.a > 0.0 else ink
	var item := {"k": "t", "text": txt, "col": c}
	_push(item)
	return item

func set_item(item: Dictionary, txt: String, col := Color(0, 0, 0, 0)) -> void:
	item["text"] = txt
	if col.a > 0.0:
		item["col"] = col
	_dirty = true
	queue_redraw()

func add_rule() -> void:
	_push({"k": "u"})

func _push(item: Dictionary) -> void:
	_ensure_rows()
	var before := _rows.size()
	items.append(item)
	_dirty = true
	_ensure_rows()
	if scroll > 0:
		scroll += _rows.size() - before
	_clamp_scroll()
	queue_redraw()

func _font() -> Font:
	return font if font != null else ThemeDB.fallback_font

func _line_h() -> float:
	return float(font_size) * 1.4

func _rows_visible() -> int:
	return maxi(1, int((size.y - PAD * 2.0) / _line_h()))

func _clamp_scroll() -> void:
	scroll = clampi(scroll, 0, maxi(0, _rows.size() - _rows_visible()))

func _ensure_rows() -> void:
	if not _dirty or size.x < 60.0:
		return
	_dirty = false
	_rows.clear()
	var f := _font()
	var avail := size.x - PAD * 2.0
	for it in items:
		var d: Dictionary = it
		if d["k"] == "u":
			_rows.append({"k": "u"})
			continue
		var line := ""
		for w in String(d["text"]).split(" "):
			var word: String = w
			var trial := word if line == "" else line + " " + word
			if line != "" and f.get_string_size(trial, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > avail:
				_rows.append({"k": "t", "text": line, "col": d["col"]})
				line = word
			else:
				line = trial
		_rows.append({"k": "t", "text": line, "col": d["col"]})
	_clamp_scroll()

func row_count(txt: String) -> int:
	var f := _font()
	var avail := size.x - PAD * 2.0
	var n := 1
	var line := ""
	for w in txt.split(" "):
		var word: String = w
		var trial := word if line == "" else line + " " + word
		if line != "" and f.get_string_size(trial, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > avail:
			n += 1
			line = word
		else:
			line = trial
	return n

func scroll_by(rows: int) -> void:
	scroll += rows
	_clamp_scroll()
	queue_redraw()

func _draw() -> void:
	_ensure_rows()
	draw_rect(Rect2(Vector2.ZERO, size), Color("070605"))
	var f := _font()
	var lh := _line_h()
	var vis := _rows_visible()
	var end_i := _rows.size() - scroll
	var start_i := maxi(0, end_i - vis)
	var y := PAD
	for i in range(start_i, end_i):
		var ln: Dictionary = _rows[i]
		if ln["k"] == "u":
			var yy := y + lh * 0.5
			var xx := PAD
			while xx < size.x - PAD:
				draw_line(Vector2(xx, yy), Vector2(minf(xx + 6.0, size.x - PAD), yy),
					Color(ink, 0.45), 1.5)
				xx += 11.0
		else:
			var col: Color = ln["col"]
			draw_string(f, Vector2(PAD, y + float(font_size) * 1.05), String(ln["text"]),
				HORIZONTAL_ALIGNMENT_CENTER, size.x - PAD * 2.0, font_size, col)
		y += lh
	_draw_pen_strokes(start_i, lh)
