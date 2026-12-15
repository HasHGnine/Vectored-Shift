class_name TutorialPing
extends Control

const GLOW := Color(0.82, 0.85, 0.88)
const SHADE := Color(0.02, 0.015, 0.01, 0.72)
const RADIUS := 16.0

var targets: Array = []
var lit: Array = []
var _t := 0.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	z_index = 2000


func _process(delta: float) -> void:
	_t += delta
	if visible:
		queue_redraw()


func _rects(list: Array) -> Array:
	var out: Array = []
	for t in list:
		if is_instance_valid(t) and (t as Control).is_visible_in_tree():
			out.append((t as Control).get_global_rect().grow(7.0))
	return out


func _draw() -> void:
	var marked := _rects(targets)
	var holes := marked + _rects(lit)
	var ys: Array = [0.0, size.y]
	for h in holes:
		var r: Rect2 = h
		ys.append(clampf(r.position.y, 0.0, size.y))
		ys.append(clampf(r.end.y, 0.0, size.y))
	ys.sort()
	for i in range(ys.size() - 1):
		var y0: float = ys[i]
		var y1: float = ys[i + 1]
		if y1 - y0 < 0.5:
			continue
		var mid := (y0 + y1) * 0.5
		var spans: Array = []
		for h in holes:
			var r: Rect2 = h
			if mid > r.position.y and mid < r.end.y:
				spans.append([r.position.x, r.end.x])
		spans.sort_custom(func(a: Array, b: Array) -> bool: return float(a[0]) < float(b[0]))
		var x := 0.0
		for s in spans:
			var sp: Array = s
			if float(sp[0]) > x:
				draw_rect(Rect2(x, y0, float(sp[0]) - x, y1 - y0), SHADE)
			x = maxf(x, float(sp[1]))
		if x < size.x:
			draw_rect(Rect2(x, y0, size.x - x, y1 - y0), SHADE)
	var breathe := 0.88 + 0.12 * sin(_t * 2.4)
	for h in marked:
		_glow_outline(h, breathe)


func _outline(r: Rect2) -> PackedVector2Array:
	var rad := minf(RADIUS, minf(r.size.x, r.size.y) * 0.5)
	var pts := PackedVector2Array()
	var corners := [
		[Vector2(r.end.x - rad, r.position.y + rad), -PI * 0.5],
		[Vector2(r.end.x - rad, r.end.y - rad), 0.0],
		[Vector2(r.position.x + rad, r.end.y - rad), PI * 0.5],
		[Vector2(r.position.x + rad, r.position.y + rad), PI],
	]
	for c in corners:
		var cc: Array = c
		var centre: Vector2 = cc[0]
		var a0: float = cc[1]
		for k in range(7):
			var a := a0 + (PI * 0.5) * float(k) / 6.0
			pts.append(centre + Vector2(cos(a), sin(a)) * rad)
	pts.append(pts[0])
	return pts

func _glow_outline(r: Rect2, k: float) -> void:
	var pts := _outline(r)
	draw_polyline(pts, Color(GLOW, 0.035 * k), 26.0, true)
	draw_polyline(pts, Color(GLOW, 0.06 * k), 17.0, true)
	draw_polyline(pts, Color(GLOW, 0.11 * k), 10.0, true)
	draw_polyline(pts, Color(GLOW, 0.22 * k), 5.5, true)
	draw_polyline(pts, Color(0.93, 0.95, 0.97, 0.92 * k), 2.2, true)
