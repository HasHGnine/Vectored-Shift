class_name ManualPage
extends Control


signal close_requested

const SystemSwitchScr := preload("res://controls/system_switch.gd")

var font: Font = null
var paper_ink := Color("1b1a17")
var page_w := 760.0
var page_h := 560.0
var page := 0
const PADDING := 30.0
const HEADER_H := 58.0
const FOOTER_H := 44.0
const BODY_FS := 12
const HEAD_FS := 15
const TITLE_FS := 20
const STEP_FS := 16
const COL_GAP := 26.0
const KEY_COL := 126.0

const AMBER := Color("ffb000")
const AMBER_BRIGHT := Color("ffd27a")
const PEN_INK := Color("2a9d6f")
const MARK_RED := Color("8a1d14")

const DOC_TITLE := "OPERATOR'S MANUAL"
const DOC_REF := "DOC OPS-3   REV D"

const PAGES := [
	{
		"title": "HOW TO DO YOUR JOB",
		"cols": [
			[
				{"n": "1.", "p": "Power on.", "fs": 16, "art": "power"},
				{"n": "2.", "p": "Note package location and drop coordinates.", "fs": 16},
				{"n": "3.", "p": "Plan your route with light pen.", "fs": 16, "art": "pen"},
				{"n": "4.", "p": "Disable the safety.", "fs": 16},
			],
			[
				{"n": "5.", "p": "Use lever to move crane.", "fs": 16},
				{"n": "6.", "p": "Use clamp lever to grab and release package.", "fs": 16},
				{"n": "7.", "p": "Power off.", "fs": 16},
				{"n": "8.", "p": "Progress to next shift.", "fs": 16, "art": "next"},
				{"n": "9.", "p": "Repeat.", "fs": 16},
			],
		],
	},
	{
		"title": "THE LIGHT PEN",
		"cols": [
			[
				{"icon": "holder", "p": "Click the holder to take the pen."},
				{"icon": "mouse_l", "p": "Hold left button to write."},
				{"icon": "mouse_m", "p": "Middle button erases the last stroke."},
				{"icon": "mouse_r", "p": "Right button changes the ink."},
				{"icon": "holder", "p": "Click the holder to put the pen back."},
			],
			[
				{"art": "pen_big"},
			],
		],
	},
	{
		"title": "KEY BINDINGS",
		"cols": [
			[
				{"sub": "KEYBOARD"},
				{"keys": [
					["M", "Open / close manual"],
					["ESC / TAB", "Open / close menu"],
					["P", "Planning on / off"],
					["U", "Up / down marks on / off"],
					["PAGE UP", "Map level up"],
					["PAGE DOWN", "Map level down"],
					["HOME", "Map back to the hook"],
					["N", "Hook counter on / off"],
					["SPACE", "Skip start-up text"],
				]},
				{"gap": 8},
				{"sub": "MENU"},
				{"keys": [
					["UP / DOWN", "Select (also W / S)"],
					["LEFT / RIGHT", "Change value (A / D)"],
					["ENTER / SPACE", "Choose"],
					["ESC", "Back"],
					["TAB", "Close menu"],
				]},
			],
			[
				{"sub": "MOUSE"},
				{"keys": [
					["LEFT", "Press and drag the controls"],
					["LEFT DRAG", "Move the map *"],
					["WHEEL", "Map level *"],
					["DOUBLE CLICK", "Map back to the hook *"],
					["MIDDLE CLICK", "Planning on / off *"],
					["WHEEL / DRAG", "Scroll the terminal paper"],
				]},
				{"note": "* on the map, while planning"},
				{"gap": 4},
				{"sub": "LIGHT PEN"},
				{"keys": [
					["LEFT CLICK", "Holder: take / put back"],
					["LEFT HOLD", "Write"],
					["MIDDLE", "Erase last stroke"],
					["RIGHT", "Change ink"],
				]},
			],
		],
	},
]


func setup() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	custom_minimum_size = Vector2(page_w, page_h)


func reset() -> void:
	page = 0
	queue_redraw()


func _gui_input(event: InputEvent) -> void:
	var mb := event as InputEventMouseButton
	if mb == null or not mb.pressed or mb.button_index != MOUSE_BUTTON_LEFT:
		return
	var p := mb.position
	if p.x > page_w - 96.0 and p.y < HEADER_H:
		close_requested.emit()
	elif p.y > page_h - FOOTER_H:
		if p.x < page_w * 0.35:
			_turn(-1)
		elif p.x > page_w * 0.65:
			_turn(1)
	elif p.x > page_w * 0.5:
		_turn(1)
	else:
		_turn(-1)
	accept_event()


func _turn(d: int) -> void:
	var n := clampi(page + d, 0, PAGES.size() - 1)
	if n != page:
		page = n
		queue_redraw()


func _bold(f: Font, pos: Vector2, text: String, fs: int, col: Color) -> void:
	draw_string(f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)
	draw_string(f, pos + Vector2(0.7, 0.0), text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)


func _draw() -> void:
	var f: Font = font if font != null else ThemeDB.fallback_font
	var faint := Color(paper_ink, 0.35)
	draw_rect(Rect2(Vector2.ZERO, Vector2(page_w, HEADER_H)), Color("b9b5a3"))
	draw_line(Vector2(0, HEADER_H), Vector2(page_w, HEADER_H), paper_ink, 2.0)
	draw_line(Vector2(0, HEADER_H + 4.0), Vector2(page_w, HEADER_H + 4.0), faint, 1.0)
	draw_string(f, Vector2(PADDING, 26.0), "INFINITY INDUSTRIAL", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(paper_ink, 0.7))
	draw_string(f, Vector2(PADDING, 47.0), DOC_TITLE, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, paper_ink)
	var rw := f.get_string_size(DOC_REF, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
	draw_string(f, Vector2(page_w - PADDING - 40.0 - rw, 26.0), DOC_REF, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(paper_ink, 0.7))
	var cx := Vector2(page_w - PADDING - 8.0, 22.0)
	draw_line(cx + Vector2(-6, -6), cx + Vector2(6, 6), paper_ink, 2.0)
	draw_line(cx + Vector2(-6, 6), cx + Vector2(6, -6), paper_ink, 2.0)

	var pg: Dictionary = PAGES[page]
	var top := HEADER_H + 22.0
	if pg.has("title"):
		_bold(f, Vector2(PADDING, top + 18.0), String(pg["title"]), TITLE_FS, paper_ink)
		draw_line(Vector2(PADDING, top + 28.0), Vector2(page_w - PADDING, top + 28.0), paper_ink, 2.0)
		draw_line(Vector2(PADDING, top + 32.0), Vector2(page_w - PADDING, top + 32.0), faint, 1.0)
		top += 46.0

	var col_w := (page_w - PADDING * 2.0 - COL_GAP) * 0.5
	var cols: Array = pg["cols"]
	for ci in cols.size():
		var x := PADDING + float(ci) * (col_w + COL_GAP)
		_draw_col(f, cols[ci], x, col_w, top)
	draw_line(Vector2(page_w * 0.5, top - 4.0), Vector2(page_w * 0.5, page_h - FOOTER_H - 8.0), faint, 1.0)

	var fy := page_h - FOOTER_H
	draw_line(Vector2(PADDING, fy), Vector2(page_w - PADDING, fy), faint, 1.0)
	var pn := "PAGE %d OF %d" % [page + 1, PAGES.size()]
	var pw := f.get_string_size(pn, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
	draw_string(f, Vector2(page_w * 0.5 - pw * 0.5, fy + 27.0), pn, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, paper_ink)
	if page > 0:
		draw_string(f, Vector2(PADDING, fy + 27.0), "<  PREV", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, paper_ink)
	if page < PAGES.size() - 1:
		var nw := f.get_string_size("NEXT  >", HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		draw_string(f, Vector2(page_w - PADDING - nw, fy + 27.0), "NEXT  >", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, paper_ink)


func _draw_col(f: Font, blocks: Array, x: float, w: float, y0: float) -> void:
	var y := y0
	var faint := Color(paper_ink, 0.35)
	for b in blocks:
		var blk: Dictionary = b
		if blk.has("h"):
			y += 4.0
			draw_string(f, Vector2(x, y + 13.0), String(blk["h"]), HORIZONTAL_ALIGNMENT_LEFT, w, HEAD_FS, paper_ink)
			draw_line(Vector2(x, y + 20.0), Vector2(x + w, y + 20.0), paper_ink, 1.5)
			y += 32.0
		elif blk.has("sub"):
			y += 4.0
			_bold(f, Vector2(x, y + 11.0), String(blk["sub"]), 12, paper_ink)
			draw_line(Vector2(x, y + 17.0), Vector2(x + w, y + 17.0), faint, 1.0)
			y += 26.0
		elif blk.has("gap"):
			y += float(blk["gap"])
		elif blk.has("note"):
			draw_string(f, Vector2(x, y + 10.0), String(blk["note"]), HORIZONTAL_ALIGNMENT_LEFT, w, 11, Color(paper_ink, 0.6))
			y += 18.0
		elif blk.has("keys"):
			for kv in blk["keys"]:
				var pair: Array = kv
				y = _draw_key_row(f, String(pair[0]), String(pair[1]), x, w, y)
		elif blk.has("icon"):
			_draw_icon(String(blk["icon"]), Vector2(x, y))
			var fs_i := BODY_FS + 1
			var tw := w - 58.0
			var txt_i := String(blk.get("p", ""))
			var sz_i := f.get_multiline_string_size(txt_i, HORIZONTAL_ALIGNMENT_LEFT, tw, fs_i)
			var top_i := y + (34.0 - sz_i.y) * 0.5
			draw_multiline_string(f, Vector2(x + 58.0, top_i + f.get_ascent(fs_i)), txt_i, HORIZONTAL_ALIGNMENT_LEFT, tw, fs_i, -1, paper_ink)
			y += maxf(34.0, sz_i.y) + 14.0
		elif blk.has("warn"):
			var txt := String(blk["warn"])
			var sz := f.get_multiline_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, w - 20.0, BODY_FS)
			var box := Rect2(Vector2(x, y + 4.0), Vector2(w, sz.y + 34.0))
			draw_rect(box, Color(paper_ink, 0.06))
			draw_rect(box, paper_ink, false, 2.0)
			draw_string(f, Vector2(x + 10.0, box.position.y + 17.0), "WARNING", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("8a1d14"))
			draw_multiline_string(f, Vector2(x + 10.0, box.position.y + 20.0 + f.get_ascent(BODY_FS)), txt, HORIZONTAL_ALIGNMENT_LEFT, w - 20.0, BODY_FS, -1, paper_ink)
			y += box.size.y + 14.0
		elif blk.has("p"):
			var fs := int(blk.get("fs", BODY_FS))
			var num := String(blk.get("n", ""))
			var ind := (34.0 if fs <= BODY_FS else 30.0) if num != "" else 0.0
			var txt2 := String(blk["p"])
			var sz2 := f.get_multiline_string_size(txt2, HORIZONTAL_ALIGNMENT_LEFT, w - ind, fs)
			if num != "":
				_bold(f, Vector2(x, y + f.get_ascent(fs)), num, fs, Color(paper_ink, 0.85))
			draw_multiline_string(f, Vector2(x + ind, y + f.get_ascent(fs)), txt2, HORIZONTAL_ALIGNMENT_LEFT, w - ind, fs, -1, paper_ink)
			y += sz2.y + 8.0
			if blk.has("art"):
				y += _draw_art(f, String(blk["art"]), x + ind, y, w - ind) + 14.0
			else:
				y += 6.0
		elif blk.has("art"):
			y += _draw_art(f, String(blk["art"]), x, y, w) + 10.0
	if y > page_h - FOOTER_H:
		draw_line(Vector2(x, page_h - FOOTER_H - 3.0), Vector2(x + w, page_h - FOOTER_H - 3.0), faint, 1.0)


func _draw_key_row(f: Font, key: String, what: String, x: float, w: float, y: float) -> float:
	var kfs := 11
	var rh := 16.0
	var kw := minf(f.get_string_size(key, HORIZONTAL_ALIGNMENT_LEFT, -1, kfs).x + 12.0, KEY_COL - 8.0)
	var cap := Rect2(Vector2(x, y), Vector2(kw, rh))
	draw_rect(cap, Color(paper_ink, 0.07))
	draw_rect(cap, paper_ink, false, 1.2)
	draw_string(f, Vector2(x + 6.0, y + 12.0), key, HORIZONTAL_ALIGNMENT_LEFT, kw - 6.0, kfs, paper_ink)
	var tw := w - KEY_COL
	var sz := f.get_multiline_string_size(what, HORIZONTAL_ALIGNMENT_LEFT, tw, BODY_FS)
	draw_multiline_string(f, Vector2(x + KEY_COL, y + 12.0), what, HORIZONTAL_ALIGNMENT_LEFT, tw, BODY_FS, -1, paper_ink)
	return y + maxf(rh, sz.y) + 3.0


func _draw_art(f: Font, kind: String, x: float, y: float, _w: float) -> float:
	var cap_col := Color(paper_ink, 0.7)
	match kind:
		"power":
			var sc := 1.2
			draw_set_transform(Vector2(x, y), 0.0, Vector2(sc, sc))
			SystemSwitchScr.paint(self, Vector2(72, 62), 0, 0.0, 1.0, false)
			draw_set_transform(Vector2(x + 136.0, y), 0.0, Vector2(sc, sc))
			SystemSwitchScr.paint(self, Vector2(72, 62), 2, 1.0, 1.0, false)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
			var ay := y + 37.0
			draw_line(Vector2(x + 96.0, ay), Vector2(x + 120.0, ay), paper_ink, 2.0)
			draw_colored_polygon(PackedVector2Array([Vector2(x + 118.0, ay - 6.0), Vector2(x + 128.0, ay), Vector2(x + 118.0, ay + 6.0)]), paper_ink)
			draw_string(f, Vector2(x, y + 90.0), "OFF", HORIZONTAL_ALIGNMENT_CENTER, 86.0, 11, cap_col)
			draw_string(f, Vector2(x + 136.0, y + 90.0), "ON", HORIZONTAL_ALIGNMENT_CENTER, 86.0, 11, cap_col)
			return 94.0
		"pen":
			var tip := Vector2(x + 10.0, y + 66.0)
			var dir := Vector2(0.94, -0.34).normalized()
			var k := 3.2
			var tail := tip + dir * 30.0 * k
			var cord := PackedVector2Array()
			for i in 21:
				var t := float(i) / 20.0
				var u := 1.0 - t
				var p0 := tail
				var p1 := tail + Vector2(26.0, -22.0)
				var p2 := tail + Vector2(36.0, 30.0)
				var p3 := tail + Vector2(84.0, 6.0)
				cord.append(p0 * (u * u * u) + p1 * (3.0 * u * u * t) + p2 * (3.0 * u * t * t) + p3 * (t * t * t))
			draw_polyline(cord, Color(0.0, 0.0, 0.0, 0.25), 6.5, true)
			draw_polyline(cord, Color("141412"), 4.0, true)
			LightPenOverlay.paint_stylus(self, tip, dir, PEN_INK, false, k, false)
			return 84.0
		"pen_big":
			var tip2 := Vector2(x + 18.0, y + 110.0)
			var dir2 := Vector2(0.9, -0.43).normalized()
			LightPenOverlay.paint_stylus(self, tip2, dir2, PEN_INK, false, 4.2, false)
			return 130.0
		"next":
			var sb := StyleBoxFlat.new()
			sb.bg_color = Color("141412")
			sb.border_color = AMBER
			sb.set_border_width_all(2)
			sb.set_corner_radius_all(10)
			draw_style_box(sb, Rect2(Vector2(x, y), Vector2(168.0, 50.0)))
			draw_string(f, Vector2(x, y + 32.0), "NEXT SHIFT", HORIZONTAL_ALIGNMENT_CENTER, 168.0, 16, AMBER_BRIGHT)
			return 52.0
	return 0.0


func _draw_icon(kind: String, o: Vector2) -> void:
	match kind:
		"holder":
			var bay := StyleBoxFlat.new()
			bay.bg_color = Color("1b1a17")
			bay.border_color = Color("55524a")
			bay.set_border_width_all(1)
			bay.set_corner_radius_all(7)
			draw_style_box(bay, Rect2(o + Vector2(0.0, 6.0), Vector2(46.0, 22.0)))
			draw_circle(o + Vector2(8.0, 17.0), 3.5, Color("55524a"))
			draw_circle(o + Vector2(8.0, 17.0), 1.5, Color("0b0a08"))
			draw_line(o + Vector2(15.0, 17.0), o + Vector2(36.0, 17.0), Color("8d8b84"), 4.0)
			draw_line(o + Vector2(15.0, 15.5), o + Vector2(34.0, 15.5), Color("c8c6be"), 1.0)
			draw_colored_polygon(PackedVector2Array([o + Vector2(36.0, 14.5), o + Vector2(41.0, 17.0), o + Vector2(36.0, 19.5)]), PEN_INK)
		"mouse_l", "mouse_m", "mouse_r":
			var mx := o.x + 11.0
			var mark := StyleBoxFlat.new()
			mark.bg_color = MARK_RED
			if kind == "mouse_l":
				mark.corner_radius_top_left = 11
				draw_style_box(mark, Rect2(Vector2(mx + 1.0, o.y + 1.0), Vector2(11.0, 14.0)))
			elif kind == "mouse_r":
				mark.corner_radius_top_right = 11
				draw_style_box(mark, Rect2(Vector2(mx + 12.0, o.y + 1.0), Vector2(11.0, 14.0)))
			var body := StyleBoxFlat.new()
			body.bg_color = Color(paper_ink, 0.0)
			body.border_color = paper_ink
			body.set_border_width_all(2)
			body.set_corner_radius_all(11)
			draw_style_box(body, Rect2(Vector2(mx, o.y), Vector2(24.0, 34.0)))
			draw_line(Vector2(mx + 1.0, o.y + 15.0), Vector2(mx + 23.0, o.y + 15.0), paper_ink, 1.5)
			draw_line(Vector2(mx + 12.0, o.y + 2.0), Vector2(mx + 12.0, o.y + 15.0), paper_ink, 1.5)
			var wheel := StyleBoxFlat.new()
			wheel.bg_color = MARK_RED if kind == "mouse_m" else paper_ink
			wheel.set_corner_radius_all(2)
			draw_style_box(wheel, Rect2(Vector2(mx + 9.5, o.y + 4.0), Vector2(5.0, 9.0)))
