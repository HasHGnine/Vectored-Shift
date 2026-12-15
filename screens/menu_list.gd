class_name MenuList
extends Control


var font: Font = null
var ink := Color("ffb000")
var ink_bright := Color("ffd27a")
var ink_dim := Color("7a5400")
var title := "SYSTEM"
var rows: Array = []
var sel := 0
var note := ""
var centered := false
var _t := 0.0
var _first := 0
var _free := false
var _last_sel := -1


func _process(delta: float) -> void:
	_t += delta
	queue_redraw()


func _f() -> Font:
	return font if font != null else ThemeDB.fallback_font


func _fs() -> int:
	var fs := clampi(int(size.y / 18.0), 11, 22)
	var avail := size.x * 0.68
	var widest := 1.0
	for r in rows:
		widest = maxf(widest, _f().get_string_size(str(r[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x)
	if widest > avail:
		fs = maxi(10, int(float(fs) * avail / widest))
	return fs


func _lx() -> float:
	return size.x * 0.17


func _stack(fs: int) -> bool:
	var f := _f()
	var avail := size.x - _lx() * 2.0 - float(fs)
	for r in rows:
		var v := str(r[1])
		if v == "":
			continue
		var need := f.get_string_size(str(r[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x + float(fs) * 1.5 \
			+ f.get_string_size(v, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		if need > avail:
			return true
	return false


func _row_h(r: Array, fs: int, stack: bool) -> float:
	return float(fs) * (2.9 if stack and str(r[1]) != "" else 2.0)


func _top(fs: int) -> float:
	return size.y * 0.05 + float(fs) * 3.7


func _bottom(fs: int) -> float:
	return size.y - size.y * 0.08 - (float(fs) * 1.8 if note != "" else 0.0)


func _view() -> Array:
	var fs := _fs()
	var stack := _stack(fs)
	if rows.is_empty():
		return [fs, stack, PackedFloat32Array()]
	sel = clampi(sel, 0, rows.size() - 1)
	if sel != _last_sel:
		_last_sel = sel
		_free = false
	_first = clampi(_first, 0, rows.size() - 1)
	if _free:
		_first = clampi(_first, 0, _max_first(fs, stack))
		return [fs, stack, _ys_from(_first, fs, stack)]
	if sel < _first:
		_first = sel
	while true:
		var ys := _ys_from(_first, fs, stack)
		if sel < _first + ys.size() or _first >= sel:
			break
		_first += 1
	return [fs, stack, _ys_from(_first, fs, stack)]


func _max_first(fs: int, stack: bool) -> int:
	var f := 0
	while f < rows.size() - 1 and f + _ys_from(f, fs, stack).size() < rows.size():
		f += 1
	return f


func overflows() -> bool:
	if rows.is_empty():
		return false
	var v := _view()
	var ys: PackedFloat32Array = v[2]
	return _first > 0 or _first + ys.size() < rows.size()


func scroll_by(d: int) -> void:
	if rows.is_empty():
		return
	var fs := _fs()
	_view()
	_free = true
	_first = clampi(_first + d, 0, _max_first(fs, _stack(fs)))
	queue_redraw()


func _bar_geom() -> Array:
	var fs := _fs()
	var top := _top(fs) - float(fs) * 1.0
	return [size.x - _lx() + float(fs) * 1.1, top, maxf(10.0, _bottom(fs) - top)]


func bar_hit(p: Vector2) -> bool:
	if not overflows():
		return false
	var g := _bar_geom()
	return absf(p.x - float(g[0])) <= 16.0 and p.y >= float(g[1]) - 8.0 and p.y <= float(g[1]) + float(g[2]) + 8.0


func bar_set(y: float) -> void:
	var fs := _fs()
	var stack := _stack(fs)
	var g := _bar_geom()
	var frac := clampf((y - float(g[1])) / float(g[2]), 0.0, 1.0)
	_free = true
	_first = clampi(roundi(frac * float(_max_first(fs, stack))), 0, _max_first(fs, stack))
	queue_redraw()


func _ys_from(first: int, fs: int, stack: bool) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	var y := _top(fs)
	var limit := _bottom(fs)
	for i in range(first, rows.size()):
		var h := _row_h(rows[i], fs, stack)
		if y + h - float(fs) * 0.9 > limit and not out.is_empty():
			break
		out.append(y)
		y += h
	return out


func row_at(p: Vector2) -> int:
	var v := _view()
	var fs: int = v[0]
	var stack: bool = v[1]
	var ys: PackedFloat32Array = v[2]
	for k in ys.size():
		var i := _first + k
		var top := ys[k] - float(fs) * 1.1
		if p.y >= top and p.y < top + _row_h(rows[i], fs, stack) - float(fs) * 0.1:
			return i
	return -1


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.03, 0.02, 0.0))
	var v := _view()
	var fs: int = v[0]
	var stack: bool = v[1]
	var ys: PackedFloat32Array = v[2]
	var f := _f()
	var lx := _lx()
	var ty := size.y * 0.05 + float(fs) * 2.0
	draw_string(f, Vector2(lx, ty), title, HORIZONTAL_ALIGNMENT_LEFT, -1, fs + 4, ink_bright)
	draw_line(Vector2(lx, ty + float(fs) * 0.6), Vector2(size.x - lx, ty + float(fs) * 0.6), ink_dim, 2.0)
	for k in ys.size():
		var i := _first + k
		var r: Array = rows[i]
		var y := ys[k]
		var on := i == sel
		var selectable: bool = r[2]
		var col := ink_bright if on else (ink if selectable else ink_dim)
		if on:
			draw_rect(Rect2(lx - 8.0, y - float(fs) * 1.1, size.x - lx * 2.0 + 16.0, float(fs) * 1.6 + (float(fs) * 0.9 if stack and str(r[1]) != "" else 0.0)), Color(ink, 0.14))
			if not centered:
				var blink := 0.6 + 0.4 * sin(_t * 6.0)
				draw_string(f, Vector2(lx - 8.0, y), ">", HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(ink_bright, blink))
		if centered:
			var label := str(r[0])
			var lw := f.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
			draw_string(f, Vector2(lx, y), label, HORIZONTAL_ALIGNMENT_CENTER, size.x - lx * 2.0, fs, col)
			if on:
				var blink_c := 0.6 + 0.4 * sin(_t * 6.0)
				draw_string(f, Vector2(size.x * 0.5 - lw * 0.5 - float(fs) * 1.3, y), ">", HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(ink_bright, blink_c))
				draw_string(f, Vector2(size.x * 0.5 + lw * 0.5 + float(fs) * 0.5, y), "<", HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(ink_bright, blink_c))
		else:
			draw_string(f, Vector2(lx + float(fs) * 0.8, y), str(r[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)
		var val := str(r[1])
		if val != "":
			if stack:
				draw_string(f, Vector2(lx + float(fs) * 1.6, y + float(fs) * 1.0), val, HORIZONTAL_ALIGNMENT_LEFT, -1, maxi(fs - 1, 9), Color(col, 0.8))
			else:
				draw_string(f, Vector2(lx, y), val, HORIZONTAL_ALIGNMENT_RIGHT, size.x - lx * 2.0, fs, col)
	var ax := size.x - lx
	var s := float(fs) * 0.35
	if _first > 0:
		var ay := ty - float(fs) * 0.2
		draw_colored_polygon(PackedVector2Array([Vector2(ax - s, ay), Vector2(ax + s, ay), Vector2(ax, ay - s * 1.4)]), ink)
	if _first + ys.size() < rows.size():
		var by := _bottom(fs) + float(fs) * 0.2
		draw_colored_polygon(PackedVector2Array([Vector2(ax - s, by), Vector2(ax + s, by), Vector2(ax, by + s * 1.4)]), ink)
	if _first > 0 or _first + ys.size() < rows.size():
		var bx := size.x - lx + float(fs) * 1.1
		var track_top := _top(fs) - float(fs) * 1.0
		var track_h := maxf(10.0, _bottom(fs) - track_top)
		draw_line(Vector2(bx, track_top), Vector2(bx, track_top + track_h), Color(ink_dim, 0.7), 2.0)
		var hidden := rows.size() - ys.size()
		var thumb_h := maxf(float(fs) * 1.2, track_h * float(ys.size()) / float(rows.size()))
		var thumb_y := track_top + (track_h - thumb_h) * (float(_first) / float(maxi(1, hidden)))
		draw_rect(Rect2(bx - 3.0, thumb_y, 6.0, thumb_h), Color(ink, 0.9))
	if note != "":
		draw_string(f, Vector2(lx, size.y - size.y * 0.08 - float(fs) * 0.3), note, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, ink)
