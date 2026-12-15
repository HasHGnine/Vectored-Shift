class_name MenuIcons
extends Control


var font: Font = null
var colors: Array = [Color("ffb000"), Color("ffb000"), Color("3a86ff"), Color("52b788"), Color("e63946"), Color("ffb000"), Color("ffb000"),
	Color("3a86ff"), Color("ffb000"), Color("e63946"), Color("52b788"), Color("ffb000"), Color("e63946"), Color("ffb000")]
var labels: Array = ["RESUME", "SAVE", "BINDINGS", "AUDIO", "QUIT", "PHOSPHOR", "CREDITS", "ON THE CLOCK", "OFF THE MANIFEST", "TERMINATED", "CLEAN EXIT", "ENDINGS", "RESET DATA", "TRAINING"]
var locked := false
var flash := 0.0
var level := 1.0
var kind := 0:
	set(v):
		if v != kind:
			_since = 0.0
		kind = v
var _t := 0.0
var _since := 1.0


func _process(delta: float) -> void:
	_t += delta
	_since += delta
	flash = maxf(0.0, flash - delta * 1.5)
	queue_redraw()


func _f() -> Font:
	return font if font != null else ThemeDB.fallback_font


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.03, 0.02, 0.0))
	var i := clampi(kind, 0, 13)
	var base: Color = colors[i]
	var c := Vector2(size.x * 0.5, size.y * 0.42)
	var cell := minf(size.x, size.y)
	var u := cell * 0.11
	var a := 0.82 + 0.18 * sin(_t * 4.0)
	if _since < 0.18:
		a *= 0.35 + 0.65 * fposmod(_since * 37.0, 1.0)
	var col := Color(base, a)
	var half := Vector2(u * 3.2, u * 2.6)
	draw_rect(Rect2(c - half, half * 2.0), Color(base, 0.07))
	draw_rect(Rect2(c - half, half * 2.0), Color(base, 0.55 * a), false, 2.0)
	var tk := u * 0.5
	for sx in [-1.0, 1.0]:
		for sy in [-1.0, 1.0]:
			var p := c + Vector2(half.x * sx, half.y * sy)
			draw_line(p, p - Vector2(tk * sx, 0.0), col, 3.0)
			draw_line(p, p - Vector2(0.0, tk * sy), col, 3.0)
	var is_ending := i >= 7 and i <= 10
	if is_ending and locked:
		_noise(c, half, base, a)
	else:
		match i:
			0: _resume(c, u, col)
			1: _floppy(c, u, col, flash)
			2: _keys(c, u, col)
			3: _speaker(c, u, col)
			4: _power(c, u, col)
			5: _screen(c, u, col)
			6: _credits(c, u, col)
			7: _clock(c, u, col)
			8: _manifest(c, u, col)
			9: _cuffs(c, u, col)
			10: _money_bag(c, u, col)
			11: _ending_list(c, u, col)
			12: _erase_data(c, u, col)
			13: _training(c, u, col)
	var fs := clampi(int(cell / 14.0), 14, 30)
	var text := str(labels[i])
	if is_ending and locked:
		text = _garble(text)
	draw_string(_f(), Vector2(c.x - size.x * 0.5, c.y + half.y + float(fs) * 1.6), text,
		HORIZONTAL_ALIGNMENT_CENTER, size.x, fs, Color(base, a))


func _resume(c: Vector2, u: float, col: Color) -> void:
	var tri := PackedVector2Array([c + Vector2(-u * 1.0, -u * 1.7), c + Vector2(u * 1.9, 0.0), c + Vector2(-u * 1.0, u * 1.7)])
	draw_colored_polygon(tri, Color(col, col.a * 0.35))
	draw_polyline(PackedVector2Array([tri[0], tri[1], tri[2], tri[0]]), col, 4.0)


func _floppy(c: Vector2, u: float, col: Color, fl: float) -> void:
	var r := Rect2(c - Vector2(u * 1.6, u * 1.6), Vector2(u * 3.2, u * 3.2))
	var pts := PackedVector2Array([r.position, r.position + Vector2(r.size.x * 0.82, 0.0), r.position + Vector2(r.size.x, r.size.y * 0.18),
		r.end, r.position + Vector2(0.0, r.size.y), r.position])
	draw_polyline(pts, col, 4.0)
	if fl > 0.0:
		draw_colored_polygon(PackedVector2Array(pts), Color(col, 0.3 * fl))
	draw_rect(Rect2(r.position + Vector2(r.size.x * 0.24, 0.0), Vector2(r.size.x * 0.46, r.size.y * 0.3)), Color(col, 0.55))
	draw_rect(Rect2(r.position + Vector2(r.size.x * 0.56, r.size.y * 0.04), Vector2(r.size.x * 0.08, r.size.y * 0.2)), Color(0.03, 0.02, 0.0))
	draw_rect(Rect2(r.position + Vector2(r.size.x * 0.16, r.size.y * 0.52), Vector2(r.size.x * 0.68, r.size.y * 0.4)), col, false, 3.0)
	draw_line(r.position + Vector2(r.size.x * 0.26, r.size.y * 0.66), r.position + Vector2(r.size.x * 0.74, r.size.y * 0.66), Color(col, col.a * 0.6), 2.0)
	draw_line(r.position + Vector2(r.size.x * 0.26, r.size.y * 0.78), r.position + Vector2(r.size.x * 0.6, r.size.y * 0.78), Color(col, col.a * 0.6), 2.0)


func _keys(c: Vector2, u: float, col: Color) -> void:
	var r := Rect2(c - Vector2(u * 2.0, u * 1.2), Vector2(u * 4.0, u * 2.4))
	draw_rect(r, col, false, 4.0)
	for row in 3:
		var n := 5 if row < 2 else 1
		var kw := u * 0.5
		var gap := u * 0.2
		var total := float(n) * kw + float(n - 1) * gap
		if row == 2:
			kw = u * 2.2
			total = kw
		for k in n:
			var x := c.x - total * 0.5 + float(k) * (kw + gap)
			draw_rect(Rect2(x, r.position.y + u * 0.25 + float(row) * u * 0.7, kw, u * 0.45), Color(col, col.a * 0.8))


func _speaker(c: Vector2, u: float, col: Color) -> void:
	var cone := PackedVector2Array([c + Vector2(-u * 1.8, -u * 0.6), c + Vector2(-u * 0.9, -u * 0.6), c + Vector2(u * 0.1, -u * 1.4),
		c + Vector2(u * 0.1, u * 1.4), c + Vector2(-u * 0.9, u * 0.6), c + Vector2(-u * 1.8, u * 0.6)])
	draw_colored_polygon(cone, Color(col, col.a * 0.75))
	draw_polyline(PackedVector2Array(cone), col, 3.0)
	var arcs := clampi(int(ceil(level * 3.0)), 0, 3)
	for k in 3:
		var rad := u * (0.9 + 0.8 * float(k))
		draw_arc(c + Vector2(u * 0.2, 0.0), rad, -0.8, 0.8, 14, Color(col, col.a if k < arcs else col.a * 0.25), 4.0)


func _power(c: Vector2, u: float, col: Color) -> void:
	draw_arc(c, u * 1.5, -PI * 0.5 + 0.6, PI * 1.5 - 0.6, 28, col, 5.0)
	draw_line(c + Vector2(0.0, -u * 1.9), c + Vector2(0.0, -u * 0.2), col, 5.0)


func _screen(c: Vector2, u: float, col: Color) -> void:
	var r := Rect2(c - Vector2(u * 1.8, u * 1.5), Vector2(u * 3.6, u * 2.7))
	draw_rect(r, Color(col, col.a * 0.12))
	draw_rect(r, col, false, 4.0)
	for k in 4:
		var y := r.position.y + u * 0.5 + float(k) * u * 0.55
		draw_line(Vector2(r.position.x + u * 0.4, y), Vector2(r.end.x - u * 0.4, y), Color(col, col.a * 0.55), 2.0)
	draw_line(c + Vector2(-u * 1.0, u * 1.95), c + Vector2(u * 1.0, u * 1.95), col, 4.0)
	draw_line(c + Vector2(0.0, u * 1.2), c + Vector2(0.0, u * 1.95), col, 4.0)


func _credits(c: Vector2, u: float, col: Color) -> void:
	var r := Rect2(c - Vector2(u * 1.5, u * 1.9), Vector2(u * 3.0, u * 3.8))
	draw_rect(r, Color(col, col.a * 0.12))
	draw_rect(r, col, false, 4.0)
	var widths := [0.6, 0.0, 0.8, 0.55, 0.0, 0.7, 0.45]
	var y := r.position.y + u * 0.45
	for k in widths.size():
		var w: float = float(widths[k])
		if w > 0.0:
			var half_w: float = r.size.x * 0.5 * w
			var a: float = 1.0 if k == 0 else 0.7 - float(k) * 0.07
			draw_line(Vector2(c.x - half_w, y), Vector2(c.x + half_w, y), Color(col, col.a * a), 4.0 if k == 0 else 2.5)
		y += u * 0.42


func _garble(text: String) -> String:
	var g := "▓▒░#%@&?█▄▀"
	var step := int(_t * 6.0)
	var out := ""
	for k in text.length():
		if text[k] == " ":
			out += " "
		else:
			out += g[posmod(step * 7 + k * 31 + k * k * 5 + text.hash(), g.length())]
	return out


func _noise(c: Vector2, half: Vector2, base: Color, a: float) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = int(_t * 9.0) * 7919 + kind * 97
	for k in 26:
		var w := rng.randf_range(0.08, 0.4) * half.x
		var h := rng.randf_range(0.04, 0.16) * half.y
		var p := c + Vector2(rng.randf_range(-0.9, 0.9) * half.x, rng.randf_range(-0.9, 0.9) * half.y) - Vector2(w, h) * 0.5
		draw_rect(Rect2(p, Vector2(w, h)), Color(base, rng.randf_range(0.1, 0.5) * a))
	for k in 5:
		var y := c.y + rng.randf_range(-0.9, 0.9) * half.y
		var x0 := c.x - half.x * rng.randf_range(0.3, 0.95)
		draw_line(Vector2(x0, y), Vector2(c.x + half.x * rng.randf_range(0.3, 0.95), y), Color(base, 0.55 * a), 2.0)


func _clock(c: Vector2, u: float, col: Color) -> void:
	var r := u * 1.8
	draw_arc(c, r, 0.0, TAU, 48, col, 4.0)
	for k in 12:
		var ang := TAU * float(k) / 12.0
		var d := Vector2(sin(ang), -cos(ang))
		var len_in := 0.78 if k % 3 == 0 else 0.88
		draw_line(c + d * r * len_in, c + d * r * 0.96, Color(col, col.a * 0.8), 3.0 if k % 3 == 0 else 2.0)
	var sec := floorf(_t) * TAU / 60.0 * 5.0
	draw_line(c, c + Vector2(sin(sec), -cos(sec)) * r * 0.82, Color(col, col.a * 0.7), 2.0)
	draw_line(c, c + Vector2(0.0, -r * 0.7), col, 4.0)
	draw_line(c, c + Vector2(r * 0.42, r * 0.12), col, 5.0)
	draw_circle(c, u * 0.16, col)


func _manifest(c: Vector2, u: float, col: Color) -> void:
	var r := Rect2(c - Vector2(u * 1.4, u * 1.8), Vector2(u * 2.8, u * 3.6))
	draw_rect(r, Color(col, col.a * 0.1))
	draw_rect(r, col, false, 4.0)
	for k in 5:
		var y := r.position.y + u * 0.55 + float(k) * u * 0.6
		draw_line(Vector2(r.position.x + u * 0.35, y), Vector2(r.end.x - u * 0.35 - (u * 0.5 if k % 2 == 1 else 0.0), y), Color(col, col.a * 0.65), 2.5)
	var a0 := c + Vector2(u * 1.9, -u * 1.6)
	var a1 := c + Vector2(-u * 1.9, u * 1.6)
	draw_line(a0, a1, Color(0.03, 0.02, 0.0), 11.0)
	draw_line(a0, a1, col, 5.0)


func _oval(p: Vector2, rx: float, ry: float, col: Color, w: float) -> void:
	var pts := PackedVector2Array()
	for k in 25:
		var ang := TAU * float(k) / 24.0
		pts.append(p + Vector2(cos(ang) * rx, sin(ang) * ry))
	draw_polyline(pts, col, w)


func _cuffs(c: Vector2, u: float, col: Color) -> void:
	var dark := Color(0.03, 0.02, 0.0)
	for side in [-1.0, 1.0]:
		var rc := c + Vector2(u * 1.85 * side, u * 0.4)
		var r := u * 0.95
		draw_arc(rc, r, -PI * 0.5 + 0.55, -PI * 0.5 - 0.55 + TAU, 36, col, 5.0)
		for k in 7:
			var ang := PI * (0.2 + 0.6 * float(k) / 6.0)
			var d := Vector2(cos(ang), sin(ang))
			draw_line(rc + d * r * 0.62, rc + d * r * 0.86, Color(col, col.a * 0.7), 2.0)
		var h := Rect2(rc + Vector2(-u * 0.62, -r - u * 0.42), Vector2(u * 1.24, u * 0.72))
		draw_rect(h, Color(col, col.a * 0.3))
		draw_rect(h, col, false, 3.5)
		draw_circle(h.get_center() + Vector2(0.0, -u * 0.06), u * 0.13, col)
		draw_line(h.get_center() + Vector2(0.0, -u * 0.06), h.get_center() + Vector2(0.0, u * 0.2), col, 3.0)
		draw_circle(rc + Vector2(-r * side, 0.0), u * 0.14, col)
	var cy := c.y + u * 0.4
	_oval(Vector2(c.x - u * 0.62, cy), u * 0.36, u * 0.2, col, 3.5)
	_oval(Vector2(c.x, cy), u * 0.26, u * 0.34, col, 3.5)
	_oval(Vector2(c.x + u * 0.62, cy), u * 0.36, u * 0.2, col, 3.5)


func _money_bag(c: Vector2, u: float, col: Color) -> void:
	var bc := c + Vector2(0.0, u * 0.55)
	var r := u * 1.45
	var pts := PackedVector2Array()
	for k in 41:
		var ang := -PI * 0.5 + 0.55 + (TAU - 1.1) * float(k) / 40.0
		pts.append(bc + Vector2(cos(ang), sin(ang)) * r)
	draw_colored_polygon(pts, Color(col, col.a * 0.14))
	draw_polyline(pts, col, 4.5)
	var nl := pts[pts.size() - 1]
	var nr := pts[0]
	var tl := Vector2(c.x - u * 0.45, c.y - u * 1.4)
	var tr := Vector2(c.x + u * 0.45, c.y - u * 1.4)
	draw_line(nl, tl, col, 4.5)
	draw_line(nr, tr, col, 4.5)
	draw_line(tl + Vector2(-u * 0.12, 0.0), tr + Vector2(u * 0.12, 0.0), col, 6.0)
	var ml := Vector2(c.x - u * 0.95, c.y - u * 1.95)
	var mr := Vector2(c.x + u * 0.95, c.y - u * 1.95)
	draw_polyline(PackedVector2Array([tl, ml, Vector2(c.x - u * 0.3, c.y - u * 1.75), Vector2(c.x, c.y - u * 1.95), Vector2(c.x + u * 0.3, c.y - u * 1.75), mr, tr]), Color(col, col.a * 0.9), 3.5)
	var fsz := maxi(int(u * 1.05), 12)
	draw_string(_f(), Vector2(c.x - size.x * 0.5, bc.y + float(fsz) * 0.36), "CR", HORIZONTAL_ALIGNMENT_CENTER, size.x, fsz, col)


func _ending_list(c: Vector2, u: float, col: Color) -> void:
	var r := Rect2(c - Vector2(u * 1.8, u * 1.9), Vector2(u * 3.6, u * 3.8))
	draw_rect(r, Color(col, col.a * 0.1))
	draw_rect(r, col, false, 4.0)
	for k in 4:
		var y := r.position.y + u * 0.7 + float(k) * u * 0.8
		var box := Rect2(r.position.x + u * 0.4, y - u * 0.22, u * 0.44, u * 0.44)
		if k < 2:
			draw_rect(box, col)
		else:
			draw_rect(box, col, false, 2.5)
		draw_line(Vector2(box.end.x + u * 0.35, y), Vector2(r.end.x - u * 0.4 - (u * 0.5 if k == 1 else 0.0), y), Color(col, col.a * (0.9 if k < 2 else 0.4)), 3.0)


func _half_oval(p: Vector2, rx: float, ry: float, col: Color, w: float) -> void:
	var pts := PackedVector2Array()
	for k in 13:
		var ang := PI * float(k) / 12.0
		pts.append(p + Vector2(cos(ang) * rx, sin(ang) * ry))
	draw_polyline(pts, col, w)


func _erase_data(c: Vector2, u: float, col: Color) -> void:
	var rx := u * 1.5
	var ry := u * 0.5
	var top := c.y - u * 1.25
	var bot := c.y + u * 1.25
	var body := Rect2(Vector2(c.x - rx, top), Vector2(rx * 2.0, bot - top))
	draw_rect(body, Color(col, col.a * 0.12))
	draw_line(Vector2(c.x - rx, top), Vector2(c.x - rx, bot), col, 4.0)
	draw_line(Vector2(c.x + rx, top), Vector2(c.x + rx, bot), col, 4.0)
	_half_oval(Vector2(c.x, bot), rx, ry, col, 4.0)
	for k in 2:
		_half_oval(Vector2(c.x, top + (bot - top) * float(k + 1) / 3.0), rx, ry, Color(col, col.a * 0.8), 3.0)
	_oval(Vector2(c.x, top), rx, ry, col, 4.0)
	var a0 := c + Vector2(u * 1.9, -u * 1.6)
	var a1 := c + Vector2(-u * 1.9, u * 1.6)
	draw_line(a0, a1, Color(0.03, 0.02, 0.0), 11.0)
	draw_line(a0, a1, col, 5.0)


func _training(c: Vector2, u: float, col: Color) -> void:
	var diamond := PackedVector2Array([c + Vector2(0.0, -u * 1.45), c + Vector2(u * 2.0, -u * 0.55), c + Vector2(0.0, u * 0.35), c + Vector2(-u * 2.0, -u * 0.55)])
	draw_colored_polygon(diamond, Color(col, col.a * 0.16))
	draw_polyline(PackedVector2Array([diamond[0], diamond[1], diamond[2], diamond[3], diamond[0]]), col, 4.0)
	var base := PackedVector2Array()
	base.append(c + Vector2(-u * 1.1, -u * 0.05))
	base.append(c + Vector2(-u * 1.1, u * 0.55))
	for k in 9:
		var t := float(k) / 8.0
		base.append(c + Vector2(lerpf(-u * 1.1, u * 1.1, t), u * 0.55 + sin(t * PI) * u * 0.5))
	base.append(c + Vector2(u * 1.1, -u * 0.05))
	draw_polyline(base, col, 3.5)
	var tx := c.x + u * 1.65
	draw_line(Vector2(tx, c.y - u * 0.35), Vector2(tx, c.y + u * 0.55), Color(col, col.a * 0.9), 3.0)
	draw_circle(Vector2(tx, c.y + u * 0.7), u * 0.17, col)
	var bc := c + Vector2(u * 2.05, u * 1.7)
	var br := u * 0.55
	draw_circle(bc, br + u * 0.3, Color(0.03, 0.02, 0.0))
	draw_arc(bc, br, -PI * 0.5, PI * 1.05, 24, col, 3.5)
	var tip := bc + Vector2(0.0, -br)
	draw_colored_polygon(PackedVector2Array([tip + Vector2(u * 0.34, 0.0), tip + Vector2(-u * 0.02, -u * 0.26), tip + Vector2(-u * 0.02, u * 0.26)]), col)
