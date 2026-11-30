class_name Fx
extends RefCounted


static func ball(ci: CanvasItem, p: Vector2, r: float, base: Color, rim: Color) -> void:
	ci.draw_circle(p + Vector2(3.0, 4.0), r, Color(0, 0, 0, 0.35))
	ci.draw_circle(p, r, base.darkened(0.35))
	ci.draw_circle(p - Vector2(r * 0.1, r * 0.12), r * 0.84, base)
	ci.draw_circle(p - Vector2(r * 0.24, r * 0.28), r * 0.52, base.lightened(0.22))
	ci.draw_circle(p - Vector2(r * 0.34, r * 0.4), r * 0.2, Color(1, 1, 1, 0.5))
	ci.draw_arc(p, r, 0.0, TAU, 40, rim, 2.5)

static func boot(ci: CanvasItem, p: Vector2, r: float) -> void:
	ci.draw_circle(p + Vector2(2.0, 3.0), r, Color(0, 0, 0, 0.3))
	ci.draw_circle(p, r, Color("141413"))
	for i in 3:
		ci.draw_arc(p, r * (0.4 + 0.2 * float(i)), 0.0, TAU, 28, Color("2c2b28"), 2.0)
	ci.draw_arc(p, r, deg_to_rad(190.0), deg_to_rad(280.0), 14, Color(1, 1, 1, 0.12), 2.5)
	ci.draw_arc(p, r, 0.0, TAU, 32, Color("3a3935"), 2.0)
