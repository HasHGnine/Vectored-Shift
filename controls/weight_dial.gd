class_name WeightDial
extends Control


var value := 0.02
var peak := 0.02
var capacity := 10000.0
var units := "KG"

func _init() -> void:
	custom_minimum_size = Vector2(96, 96)

func _process(delta: float) -> void:
	if value > peak:
		peak = value
	else:
		peak = move_toward(peak, value, delta * 0.04)

func _pt(c: Vector2, frac: float, rad: float) -> Vector2:
	return c + Vector2.from_angle(deg_to_rad(135.0 + frac * 270.0)) * rad

func _draw() -> void:
	var c := size * 0.5
	var r := minf(size.x, size.y) * 0.5 - 3.0
	var small := r < 70.0
	var f := ThemeDB.fallback_font
	var face_r := r * (0.84 if small else 0.8)
	var ink := Color("1b1a17")

	draw_circle(c + Vector2(2.0, 3.0), r, Color(0, 0, 0, 0.4))
	draw_circle(c, r, Color("2a2926"))
	draw_circle(c, r - 2.0, Color("9a9a95"))
	draw_circle(c, face_r + 4.0, Color("6b685d"))
	draw_circle(c, face_r + 2.0, Color("1b1a17"))
	draw_arc(c, r - 2.0, deg_to_rad(195.0), deg_to_rad(285.0), 24, Color(1, 1, 1, 0.4), 2.0)
	if not small:
		var br := (r + face_r) * 0.5 + 1.0
		for i in 4:
			var a := deg_to_rad(45.0 + float(i) * 90.0)
			var bp := c + Vector2.from_angle(a) * br
			draw_circle(bp, 4.6, Color("55524a"))
			draw_circle(bp, 3.5, Color("d0ccbf"))

	draw_circle(c, face_r, Color("d9d6c8"))
	draw_arc(c, face_r - 2.0, 0.0, TAU, 64, Color(0, 0, 0, 0.22), 4.0)

	var bw := 6.0 if small else 5.0
	draw_arc(c, face_r * 0.92, deg_to_rad(135.0 + 0.62 * 270.0), deg_to_rad(135.0 + 0.82 * 270.0), 16, Color("e0a030"), bw)
	draw_arc(c, face_r * 0.92, deg_to_rad(135.0 + 0.82 * 270.0), deg_to_rad(135.0 + 270.0), 16, Color("c0303d"), bw)

	var fs := 11 if small else 12
	for i in 21:
		var frac := float(i) / 20.0
		var major := i % 2 == 0
		if small and not major:
			continue
		var a0 := _pt(c, frac, face_r * (0.74 if major else 0.8))
		var a1 := _pt(c, frac, face_r * 0.85)
		draw_line(a0, a1, ink, 2.8 if major else 1.2)
		if major and (not small or i % 4 == 0):
			var lv := capacity * frac / 1000.0
			var txt := str(int(round(lv)))
			if absf(lv - round(lv)) > 0.05:
				txt = String.num(lv, 1)
			var lp := _pt(c, frac, face_r * (0.54 if small else 0.62))
			draw_string(f, Vector2(lp.x - 15.0, lp.y + float(fs) * 0.35), txt, HORIZONTAL_ALIGNMENT_CENTER, 30.0, fs, ink)

	var pk := _pt(c, clampf(peak, 0.0, 1.0), face_r * 0.97)
	draw_circle(pk, 3.5 if small else 4.0, Color("c0303d"))
	draw_arc(pk, 3.5 if small else 4.0, 0.0, TAU, 12, Color("f3f0e6"), 1.2)

	var ang := deg_to_rad(135.0 + clampf(value, 0.0, 1.0) * 270.0)
	var dir := Vector2.from_angle(ang)
	var perp := Vector2(-dir.y, dir.x)
	var hub := 4.0 if small else 4.5
	var tip := c + dir * face_r * 0.84
	var tail := c - dir * face_r * 0.22
	var off := Vector2(1.5, 2.5)
	draw_colored_polygon(PackedVector2Array([tip + off, c + perp * hub + off, tail + perp * 2.5 + off,
		tail - perp * 2.5 + off, c - perp * hub + off]), Color(0, 0, 0, 0.25))
	draw_colored_polygon(PackedVector2Array([tip, c + perp * hub, tail + perp * 2.5,
		tail - perp * 2.5, c - perp * hub]), ink)
	draw_line(c + dir * face_r * 0.5, tip, Color("c0303d"), 2.5 if small else 2.0)
	draw_circle(c, 6.5 if small else 9.5, Color("55524a"))
	draw_circle(c, 4.8 if small else 7.5, Color("bbb7aa"))
	draw_circle(c, 2.2 if small else 3.0, Color("2a2926"))

	draw_circle(c, face_r, Color(1, 1, 1, 0.035))
	draw_arc(c, face_r * 0.9, deg_to_rad(205.0), deg_to_rad(262.0), 16, Color(1, 1, 1, 0.2), 4.0)
