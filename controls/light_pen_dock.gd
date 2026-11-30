class_name LightPenDock
extends Control


var pen_docked := true
var accent := Color("7cf7b8")

func _init() -> void:
	custom_minimum_size = Vector2(176, 46)
	mouse_filter = Control.MOUSE_FILTER_STOP

func get_cord_anchor() -> Vector2:
	var r := get_global_rect()
	return Vector2(r.position.x + 22.0, r.position.y + r.size.y * 0.5)

func _draw() -> void:
	paint(self, size, pen_docked, accent)


static func paint(ci: CanvasItem, sz: Vector2, pen_docked: bool, accent: Color) -> void:
	var w := sz.x
	var h := sz.y
	var cy := h * 0.5
	var bay := Rect2(Vector2(4.0, 4.0), Vector2(w - 8.0, h - 8.0))
	var bs := StyleBoxFlat.new()
	bs.bg_color = Color("090908")
	bs.border_color = Color("24231f")
	bs.set_border_width_all(2)
	bs.set_corner_radius_all(12)
	ci.draw_style_box(bs, bay)

	var grommet := Vector2(22.0, cy)
	ci.draw_circle(grommet, 8.0, Color("141412"))
	ci.draw_circle(grommet, 5.0, Color("2d2b26"))
	ci.draw_circle(grommet, 2.5, Color("070605"))

	var clip_x1 := clampf(w * 0.34, 46.0, w - 54.0)
	var clip_x2 := clampf(w * 0.72, clip_x1 + 24.0, w - 24.0)
	for cx in [clip_x1, clip_x2]:
		ci.draw_rect(Rect2(Vector2(cx - 4.0, cy - 11.0), Vector2(8.0, 22.0)), Color("1d1c19"))
		ci.draw_rect(Rect2(Vector2(cx - 3.0, cy - 9.0), Vector2(6.0, 18.0)), Color("36342e"), false, 1.0)

	var led_pos := Vector2(w - 14.0, 12.0)
	var led_col := Color(accent, 0.35) if pen_docked else accent
	ci.draw_circle(led_pos, 3.0, led_col)

	if pen_docked:
		var tail := Vector2(clip_x1 - 12.0, cy)
		var pts := PackedVector2Array()
		for i in 13:
			var t := float(i) / 12.0
			var px := lerpf(grommet.x, tail.x, t)
			var py := cy + sin(t * PI * 3.0) * 4.5
			pts.append(Vector2(px, py))
		ci.draw_polyline(pts, Color("1e1d1a"), 3.0, true)

		var tip := Vector2(clip_x2 + 16.0, cy)
		ci.draw_line(tail, tip - Vector2(10.0, 0.0), Color("161614"), 9.0)
		ci.draw_line(tail, tip - Vector2(10.0, 0.0), Color("8d8b84"), 6.5)
		ci.draw_line(tail + Vector2(2.0, -1.5), tip - Vector2(12.0, 1.5), Color("c8c6be"), 1.5)
		ci.draw_line(tip - Vector2(10.0, 0.0), tip - Vector2(4.0, 0.0), Color("45433e"), 5.5)
		var nib := PackedVector2Array([
			tip - Vector2(4.0, 2.5),
			tip + Vector2(3.0, 0.0),
			tip - Vector2(4.0, -2.5)
		])
		ci.draw_colored_polygon(nib, Color(accent, 0.7))
