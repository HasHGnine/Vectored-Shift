class_name LightPenOverlay
extends Control


var active := false
var writing := false
var tip_pos := Vector2.ZERO
var anchor_pos := Vector2.ZERO
var accent := Color("7cf7b8")
var cord_color := Color("050505")
var cordless := false
var look := 0

const SEGS := 28
var cord_len := 560.0
var belly := 0.32
var belly_max := 200.0
var follow := 9.0
var exit_dir := Vector2(0.0, 1.0)

const BASE_DIR := Vector2(0.62, 0.78)
var lean_amount := 1.0
var _dir := BASE_DIR.normalized()
var _vel := Vector2.ZERO
var _last_tip := Vector2.ZERO
var _lean := 0.0
var _lean_v := 0.0
var _p := PackedVector2Array()
var _belly_s := 0.0
var _was_active := false

func _process(delta: float) -> void:
	if not active:
		_was_active = false
		return
	var dt := clampf(delta, 0.001, 0.033)
	if not _was_active:
		_last_tip = tip_pos
		_vel = Vector2.ZERO
		_lean = 0.0
		_lean_v = 0.0
	_vel = _vel.lerp((tip_pos - _last_tip) / dt, 1.0 - exp(-dt * 25.0))
	_last_tip = tip_pos
	var target := clampf((_vel.x * 0.00035 - _vel.y * 0.00018) * lean_amount, -0.5, 0.5)
	if writing:
		target *= 0.5
	_lean_v += ((target - _lean) * 220.0 - _lean_v * 16.0) * dt
	_lean += _lean_v * dt
	_dir = BASE_DIR.normalized().rotated(_lean)
	if cordless:
		_was_active = true
		queue_redraw()
		return
	var tail := tip_pos + _dir * 30.0 * 1.3
	var d := anchor_pos.distance_to(tail)
	var want_belly := clampf((cord_len - d) * belly, 0.0, belly_max)
	if not _was_active:
		_was_active = true
		_belly_s = want_belly
	_belly_s = lerpf(_belly_s, want_belly, 1.0 - exp(-minf(delta, 0.05) * follow * 0.6))
	var p0 := anchor_pos
	var p1 := anchor_pos + exit_dir * clampf(d * 0.3, 24.0, 90.0) + Vector2(0.0, _belly_s * 0.75)
	var p2 := tail + _dir * clampf(d * 0.2, 16.0, 60.0) + Vector2(0.0, _belly_s * 0.75)
	var p3 := tail
	_p.resize(SEGS + 1)
	for i in SEGS + 1:
		var t := float(i) / float(SEGS)
		var u := 1.0 - t
		_p[i] = p0 * (u * u * u) + p1 * (3.0 * u * u * t) + p2 * (3.0 * u * t * t) + p3 * (t * t * t)
	queue_redraw()

func _draw() -> void:
	if not active:
		return
	if not cordless and _p.size() == SEGS + 1:
		var sh := PackedVector2Array()
		for q in _p:
			sh.append(q + Vector2(2.0, 4.0))
		draw_polyline(sh, Color(0.0, 0.0, 0.0, 0.35), 4.6, true)
		draw_polyline(_p, cord_color, 3.4, true)
		draw_polyline(_p, Color(0.22, 0.22, 0.2, 0.5), 0.9, true)
		draw_circle(anchor_pos, 6.0, Color("070605"))
		draw_arc(anchor_pos, 6.5, 0.0, TAU, 20, Color("2d2b26"), 2.0)
	if look == 1:
		paint_ballpoint(self, tip_pos, _dir, accent, writing)
	else:
		paint_stylus(self, tip_pos, _dir, accent, writing)


static func paint_stylus(ci: CanvasItem, tip: Vector2, dir: Vector2, accent: Color, writing: bool, k := 1.3, shadow := true) -> void:
	var u := k / 1.3
	var perp := Vector2(-dir.y, dir.x)
	var nib_base := tip + dir * 7.0 * k
	var tail := tip + dir * 30.0 * k

	var sh_off := (Vector2(1.5, 2.5) if writing else Vector2(5.0, 9.0)) * u
	var sh_a := 0.5 if writing else 0.28
	if shadow:
		ci.draw_line(nib_base + sh_off, tail + sh_off, Color(0.0, 0.0, 0.0, sh_a), 6.0 * k)
	ci.draw_line(nib_base, tail, Color("141412"), 6.0 * k)
	ci.draw_line(nib_base, tail, Color("9a9890"), 4.2 * k)
	ci.draw_line(nib_base - perp * 1.1 * u, tail - perp * 1.1 * u, Color("d8d6ce"), 1.1 * u)

	var ring_pos := tip + dir * 13.0 * k
	var mode_col := accent if writing else Color(accent, 0.6)
	ci.draw_line(ring_pos - perp * 2.4 * k, ring_pos + perp * 2.4 * k, mode_col, 2.2 * u)

	var nib := PackedVector2Array([
		tip,
		nib_base + perp * 2.1 * k,
		nib_base - perp * 2.1 * k
	])
	ci.draw_colored_polygon(nib, mode_col)
	if writing:
		ci.draw_circle(tip, 6.0 * u, Color(accent, 0.25))
		ci.draw_circle(tip, 2.2 * u, Color(1.0, 1.0, 1.0, 0.95))
	else:
		ci.draw_circle(tip, 1.8 * u, Color(accent, 0.9))


static func paint_ballpoint(ci: CanvasItem, tip: Vector2, dir: Vector2, ink: Color, writing: bool, k := 1.0) -> void:
	var perp := Vector2(-dir.y, dir.x)
	var s_cone := 13.0 * k
	var s_collar := 16.5 * k
	var s_grip := 31.0 * k
	var s_body := 60.0 * k
	var s_end := 64.5 * k

	var sh_off := (Vector2(1.5, 2.5) if writing else Vector2(5.0, 9.0)) * k
	var sh_a := 0.42 if writing else 0.24
	ci.draw_line(tip + dir * s_cone + sh_off, tip + dir * s_end + sh_off, Color(0.0, 0.0, 0.0, sh_a), 7.4 * k)

	var cone := PackedVector2Array([tip, tip + dir * s_cone + perp * 2.8 * k, tip + dir * s_cone - perp * 2.8 * k])
	ci.draw_colored_polygon(cone, Color("b9b7ae"))
	ci.draw_line(tip + dir * 1.5 * k - perp * 0.8 * k, tip + dir * (s_cone - 1.0 * k) - perp * 1.6 * k, Color("f1efe6"), 1.0 * k)
	ci.draw_line(tip + dir * s_cone, tip + dir * s_collar, Color("55534c"), 6.8 * k)
	ci.draw_line(tip + dir * s_collar, tip + dir * s_grip, Color("151513"), 7.2 * k)
	ci.draw_line(tip + dir * s_collar, tip + dir * s_grip, Color("34332e"), 5.4 * k)
	ci.draw_line(tip + dir * s_grip, tip + dir * s_body, Color("0b1235"), 8.0 * k)
	ci.draw_line(tip + dir * s_grip, tip + dir * s_body, Color("1d3590"), 6.6 * k)
	ci.draw_line(tip + dir * s_grip, tip + dir * s_body, Color("5f7fe6"), 1.3 * k)
	ci.draw_line(tip + dir * s_grip + perp * 1.7 * k, tip + dir * s_body + perp * 1.7 * k, Color("0b1235"), 0.9 * k)
	ci.draw_line(tip + dir * s_grip, tip + dir * (s_grip + 2.0 * k), Color("b9b7ae"), 8.2 * k)
	var c0 := tip + dir * (s_body - 22.0 * k) + perp * 4.6 * k
	var c1 := tip + dir * (s_body + 0.5 * k) + perp * 4.6 * k
	ci.draw_line(c0, c1, Color("9d9b92"), 1.9 * k)
	ci.draw_line(c0 + perp * 0.4 * k, c1 + perp * 0.4 * k, Color("e4e2d8"), 0.8 * k)
	ci.draw_circle(c0, 1.5 * k, Color("cfcdc3"))
	ci.draw_line(tip + dir * s_body, tip + dir * s_end, Color("b9b7ae"), 6.6 * k)
	ci.draw_line(tip + dir * (s_end - 1.0 * k), tip + dir * s_end, Color("e4e2d8"), 6.0 * k)

	ci.draw_circle(tip, 1.4 * k, Color("8c8a82"))
	if writing:
		ci.draw_circle(tip, 2.0 * k, Color(ink, 0.35))
		ci.draw_circle(tip, 1.2 * k, ink)
