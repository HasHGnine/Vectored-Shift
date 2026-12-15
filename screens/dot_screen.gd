class_name DotScreen
extends Control


signal view_changed


var level := 0
var view_level := 0
var view_off := Vector2.ZERO
var levels := 5
var crane_vis := Vector2.ZERO
var start := Vector3i.ZERO
var pack := Vector3i.ZERO
var drop := Vector3i.ZERO
var carrying := false
var obstacles := {}
var debug_view := false
var debug_opt: Array = []
var debug_tree: Array = []
var trails := {}
var marks := {}
var colors := {}
var flash := 0.0
var hoist_time := -1.0
var ink := Color("ffb000")
var cell := 46.0
var cell_x := 46.0
var x_stretch := 1.0
var box_size := 16.0
var pip_radius := 4.6
var mark_radius := 6.4
var ring_radius := 10.0
var chargers := {}
var gates := {}
var gate_t := 0.0
var gate_tick := 0
var gate_closed_frac := 0.4
var show_grid := false
var show_pips := true
var show_updown := false
var planning := false
var num_base := 0
var world_x := 10
var world_z := 10
var edge := 20.0
var show_edge := true
var fit := true
var label_gap := 24.0
var crane_color := Color("2ec4b6")
var fade_reach := 0.95
var fade_hold := 0.5
var font: Font = null
var pen_strokes := {}
var tut_mode := ""
var tut_x := Vector3i.ZERO
var tut_o := Vector3i.ZERO
var tut_legs: Array = []
var tut_cols: Array = []
var tut_col := Color("7ff0ff")
const COVER_STEP := 0.16
var _cover := {}
var _cover_live := {}
var _cover_sig := ""
var _active_pen_level := -1
var _active_pen_pts := PackedVector2Array()
var _active_pen_col := Color("7cf7b8")
var _active_pen_w := 2.4

func screen_to_grid(p: Vector2) -> Vector2:
	_refit()
	var c := _center()
	var rel := p - size * 0.5
	return Vector2(c.x + rel.x / maxf(cell_x, 1.0), c.y - rel.y / maxf(cell, 1.0))

func set_active_stroke(lv: int, pts: PackedVector2Array, col: Color, w := 2.4) -> void:
	_active_pen_level = lv
	_active_pen_pts = pts.duplicate()
	_active_pen_col = col
	_active_pen_w = w
	queue_redraw()

func commit_active_stroke(lv: int) -> void:
	if _active_pen_pts.size() >= 2:
		if not pen_strokes.has(lv):
			pen_strokes[lv] = []
		pen_strokes[lv].append({"pts": _smooth(_active_pen_pts), "col": _active_pen_col, "w": _active_pen_w})
	clear_active_stroke()

func clear_active_stroke() -> void:
	_active_pen_level = -1
	_active_pen_pts = PackedVector2Array()
	queue_redraw()

func erase_last_stroke(lv: int) -> void:
	if pen_strokes.has(lv) and not pen_strokes[lv].is_empty():
		pen_strokes[lv].pop_back()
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

func _draw_pen_strokes(g: Rect2) -> void:
	var list: Array = pen_strokes.get(view_level, [])
	for item in list:
		_draw_single_stroke(g, item["pts"], item["col"], item["w"])
	if _active_pen_level == view_level and _active_pen_pts.size() >= 2:
		_draw_single_stroke(g, _smooth(_active_pen_pts), _active_pen_col, _active_pen_w)

func _draw_single_stroke(g: Rect2, pts: PackedVector2Array, col: Color, w: float) -> void:
	if pts.size() < 2:
		return
	var scr := PackedVector2Array()
	for gp in pts:
		var sp := _to_screen(gp)
		sp.x = clampf(sp.x, g.position.x, g.end.x)
		sp.y = clampf(sp.y, g.position.y, g.end.y)
		scr.append(sp)
	if scr.size() == 2 and scr[0].distance_to(scr[1]) < 0.5:
		draw_circle(scr[0], w * 0.5 + 1.8, Color(col, 0.22))
		draw_circle(scr[0], w * 0.5 + 0.4, col)
		return
	draw_polyline(scr, Color(col, 0.22), w + 3.5, true)
	draw_polyline(scr, col, w, true)

func _init() -> void:
	custom_minimum_size = Vector2(380, 300)

func _process(delta: float) -> void:
	if flash > 0.0:
		flash = maxf(0.0, flash - delta * 3.0)
		queue_redraw()
	if view_level == level or tut_mode != "":
		queue_redraw()

func follow() -> void:
	var changed := view_level != level
	view_level = level
	view_off = Vector2.ZERO
	queue_redraw()
	if changed:
		view_changed.emit()

func step_view(d: int) -> void:
	var nl := clampi(view_level + d, 0, levels - 1)
	var changed := nl != view_level
	view_level = nl
	queue_redraw()
	if changed:
		view_changed.emit()

func pan(rel: Vector2) -> void:
	if fit:
		return
	view_off += Vector2(-rel.x, rel.y) / Vector2(cell_x, cell)
	var c := crane_vis + view_off
	c = Vector2(clampf(c.x, 0.0, float(world_x - 1)), clampf(c.y, 0.0, float(world_z - 1)))
	view_off = c - crane_vis
	queue_redraw()

func _center() -> Vector2:
	if fit:
		return Vector2(float(world_x - 1) * 0.5, float(world_z - 1) * 0.5)
	return crane_vis + view_off

func _refit() -> void:
	if not fit:
		cell_x = cell
		return
	var g := _gr()
	var gap := label_gap if show_edge else 0.0
	var c := minf((g.size.x - gap * 2.0) / float(maxi(world_x - 1, 1)), (g.size.y - gap * 2.0) / float(maxi(world_z - 1, 1)))
	cell = maxf(c, 8.0)
	var cx_max := (g.size.x - gap * 2.0) / float(maxi(world_x - 1, 1))
	cell_x = maxf(minf(cell * x_stretch, cx_max), cell)

func _to_screen(p: Vector2) -> Vector2:
	var c := _center()
	return size * 0.5 + Vector2((p.x - c.x) * cell_x, (c.y - p.y) * cell)

func _gr() -> Rect2:
	var m := edge if show_edge else 0.0
	return Rect2(Vector2(m, m), size - Vector2(m, m) * 2.0)

func _in_g(g: Rect2, q: Vector2, r: float) -> bool:
	return q.x >= g.position.x + r and q.x <= g.end.x - r and q.y >= g.position.y + r and q.y <= g.end.y - r

func _seg(a: Vector2, b: Vector2, g: Rect2, col: Color, w: float) -> void:
	var lo := Vector2(maxf(minf(a.x, b.x), g.position.x), maxf(minf(a.y, b.y), g.position.y))
	var hi := Vector2(minf(maxf(a.x, b.x), g.end.x), minf(maxf(a.y, b.y), g.end.y))
	if lo.x > hi.x or lo.y > hi.y:
		return
	draw_line(lo, hi, col, w)

func _lift_marker(c: Vector2, up: bool, col: Color) -> void:
	var k := -1.0 if up else 1.0
	var tip := Vector2(0.0, 5.5 * k)
	var l := Vector2(-5.0, -3.5 * k)
	var r := Vector2(5.0, -3.5 * k)
	var under := PackedVector2Array([c + tip * 1.5, c + l * 1.5, c + r * 1.5])
	draw_colored_polygon(under, Color(0.03, 0.02, 0.0, 0.9))
	draw_colored_polygon(PackedVector2Array([c + tip, c + l, c + r]), Color(col, 0.97))

func _half_disc(c: Vector2, r: float, top: bool, col: Color) -> void:
	var pts := PackedVector2Array()
	for i in 9:
		var a := PI + PI * float(i) / 8.0 if top else PI * float(i) / 8.0
		pts.append(c + Vector2(cos(a), sin(a)) * r)
	draw_colored_polygon(pts, col)

func _fade_seg(a: Vector2, b: Vector2, g: Rect2, col: Color, w: float) -> void:
	var d := b - a
	var t0 := 0.0
	var t1 := 1.0
	for axis in 2:
		var da: float = d[axis]
		var lo: float = g.position[axis]
		var hi: float = g.end[axis]
		if absf(da) < 0.0001:
			if a[axis] < lo or a[axis] > hi:
				return
		else:
			var ta := (lo - a[axis]) / da
			var tb := (hi - a[axis]) / da
			t0 = maxf(t0, minf(ta, tb))
			t1 = minf(t1, maxf(ta, tb))
	if t0 >= t1:
		return
	var th := clampf(fade_hold, t0, t1)
	draw_polyline_colors(PackedVector2Array([a + d * t0, a + d * th, a + d * t1]),
		PackedColorArray([Color(col, col.a * _fade_a(t0)), Color(col, col.a * _fade_a(th)),
			Color(col, col.a * _fade_a(t1))]), w)

func _fade_a(t: float) -> float:
	if t <= fade_hold:
		return 1.0
	return clampf(1.0 - (t - fade_hold) / maxf(1.0 - fade_hold, 0.001), 0.0, 1.0)

func _is_open(x: int, y: int, z: int) -> bool:
	if x < 0 or z < 0 or y < 0 or x >= world_x or z >= world_z or y >= levels:
		return false
	return not obstacles.has(Vector3i(x, y, z))

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("070605"))
	_refit()
	var g := _gr()
	var cw := _center()
	var half := g.size * 0.5 / Vector2(cell_x, cell)
	var x0 := int(floor(cw.x - half.x)) - 1
	var x1 := int(ceil(cw.x + half.x)) + 1
	var z0 := int(floor(cw.y - half.y)) - 1
	var z1 := int(ceil(cw.y + half.y)) + 1
	var xa := maxi(x0, 0)
	var xb := mini(x1, world_x - 1)
	var za := maxi(z0, 0)
	var zb := mini(z1, world_z - 1)

	var wa := _to_screen(Vector2(0.0, 0.0))
	var wb := _to_screen(Vector2(float(world_x - 1), float(world_z - 1)))
	var fence_pad := 30.0
	var wrect := Rect2(Vector2(wa.x, wb.y) - Vector2.ONE * fence_pad, Vector2(wb.x - wa.x, wa.y - wb.y) + Vector2.ONE * fence_pad * 2.0)
	var vis := g.intersection(wrect)
	var full := Rect2(Vector2.ZERO, size)
	_hatch_outside(full, full.intersection(wrect), wa)

	if show_grid:
		var line_col := Color(ink, 0.1)
		for xi in range(xa, xb + 1):
			var px := _to_screen(Vector2(float(xi), cw.y)).x
			if px >= g.position.x and px <= g.end.x:
				draw_line(Vector2(px, vis.position.y), Vector2(px, vis.end.y), line_col, 1.0)
		for zi in range(za, zb + 1):
			var py := _to_screen(Vector2(cw.x, float(zi))).y
			if py >= g.position.y and py <= g.end.y:
				draw_line(Vector2(vis.position.x, py), Vector2(vis.end.x, py), line_col, 1.0)
	var link := Color(ink, 0.55)
	var up_col: Color = colors.get(2, ink)
	var dn_col: Color = colors.get(3, ink)
	var steps := [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]
	for zi in range(za, zb + 1):
		for xi in range(xa, xb + 1):
			if not _is_open(xi, view_level, zi):
				continue
			var q := _to_screen(Vector2(float(xi), float(zi)))
			for sv in steps:
				var st: Vector2i = sv
				var nx := xi + st.x
				var nz := zi + st.y
				if nx < 0 or nz < 0 or nx >= world_x or nz >= world_z:
					continue
				var step := Vector2(float(st.x) * cell_x, float(-st.y) * cell)
				if _is_open(nx, view_level, nz):
					if st.x > 0 or st.y > 0:
						_seg(q, q + step, g, link, 2.0)
				else:
					_fade_seg(q, q + step * fade_reach, g, link, 2.0)
	for zi in range(za, zb + 1):
		for xi in range(xa, xb + 1):
			if (show_pips or show_updown) and _is_open(xi, view_level, zi):
				var dq := _to_screen(Vector2(float(xi), float(zi)))
				if not _in_g(g, dq, 5.0):
					continue
				var goes_up := show_updown and _is_open(xi, view_level + 1, zi)
				var goes_dn := show_updown and _is_open(xi, view_level - 1, zi)
				if show_pips or goes_up or goes_dn:
					draw_circle(dq, 2.8 if (goes_up or goes_dn) else 3.0, Color(ink, 0.8))
				var off := clampf(cell * 0.3, 7.0, 10.0)
				if goes_up:
					_lift_marker(dq + Vector2(0.0, -off), true, up_col)
				if goes_dn:
					_lift_marker(dq + Vector2(0.0, off), false, dn_col)

	var fence := Color(1.0, 1.0, 1.0, 0.9)
	if wrect.position.x >= g.position.x:
		draw_line(Vector2(wrect.position.x, vis.position.y), Vector2(wrect.position.x, vis.end.y), fence, 2.0)
	if wrect.end.x <= g.end.x:
		draw_line(Vector2(wrect.end.x, vis.position.y), Vector2(wrect.end.x, vis.end.y), fence, 2.0)
	if wrect.position.y >= g.position.y:
		draw_line(Vector2(vis.position.x, wrect.position.y), Vector2(vis.end.x, wrect.position.y), fence, 2.0)
	if wrect.end.y <= g.end.y:
		draw_line(Vector2(vis.position.x, wrect.end.y), Vector2(vis.end.x, wrect.end.y), fence, 2.0)

	if debug_view:
		_draw_ghost(g)

	var blue: Color = colors.get(1, ink)
	var tl: Array = trails.get(view_level, [])
	for c in tl:
		var cv: Vector2i = c
		var tq := _to_screen(Vector2(cv))
		if _in_g(g, tq, pip_radius):
			draw_circle(tq, pip_radius, Color(blue, 0.85))
	var mk: Dictionary = marks.get(view_level, {})
	for c in mk:
		var mc: Vector2i = c
		var mq := _to_screen(Vector2(mc))
		if _in_g(g, mq, mark_radius):
			draw_circle(mq, mark_radius, colors.get(mk[c], ink))

	for k in chargers:
		var ck: Vector3i = k
		if ck.y != view_level:
			continue
		var cq := _to_screen(Vector2(float(ck.x), float(ck.z)))
		if _in_g(g, cq, 10.0):
			var bc := Color(0.45, 0.8, 1.0, 0.95)
			draw_colored_polygon(PackedVector2Array([cq + Vector2(2.0, -10.0), cq + Vector2(-5.0, 1.0), cq + Vector2(0.0, 1.0), cq + Vector2(-2.0, 10.0), cq + Vector2(5.0, -2.0), cq + Vector2(0.0, -2.0)]), bc)
	for k in gates:
		var gk: Vector3i = k
		if gk.y != view_level:
			continue
		var gq := _to_screen(Vector2(float(gk.x), float(gk.z)))
		if _in_g(g, gq, 10.0):
			var gv: Vector2 = gates[k]
			var per := maxi(int(gv.x), 2)
			var shut := (maxi(gate_tick, 0) + int(gv.y)) % per < clampi(roundi(float(per) * gate_closed_frac), 1, per - 1)
			var gr := Rect2(gq - Vector2.ONE * 9.0, Vector2.ONE * 18.0)
			if shut:
				draw_rect(gr, Color(0.9, 0.3, 0.25, 0.85))
			else:
				draw_rect(gr, Color(0.45, 1.0, 0.65, 0.9), false, 2.0)

	var f: Font = font if font != null else ThemeDB.fallback_font
	var pcol := Color(1.0, 0.86, 0.5)

	if view_level == level:
		var p := _to_screen(crane_vis)
		if _in_g(g, p, box_size * 0.5):
			var pulse := 0.5 + 0.5 * sin(gate_t * 3.0)
			var hc := crane_color
			if hoist_time >= 0.0:
				hc = Color(crane_color, 0.35 + 0.65 * (0.5 + 0.5 * sin(hoist_time * 12.0)))
			var rr := ring_radius * 0.8
			draw_circle(p, rr * 2.0, Color(crane_color, 0.06 + 0.05 * pulse))
			draw_arc(p, rr, 0.0, TAU, 28, Color(0.02, 0.0, 0.02, 0.95), 5.0)
			draw_arc(p, rr, 0.0, TAU, 28, hc, 2.5)
			if carrying:
				draw_arc(p, rr + 6.0, 0.0, TAU, 28, pcol, 2.0)
				draw_circle(p, 2.5, pcol)

	_draw_tutorial()
	_draw_pen_strokes(g)

	if show_edge:
		_draw_edges(g, vis, x0, x1, z0, z1)

	if planning:
		var tag := "PLANNING"
		var fs := 26
		var tw := f.get_string_size(tag, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		var pulse := 0.5 + 0.5 * sin(Time.get_ticks_msec() * 0.005)
		var tp := Vector2(size.x * 0.5, g.position.y + 52.0)
		var box := Rect2(tp - Vector2(tw * 0.5 + 26.0, 20.0), Vector2(tw + 52.0, 40.0))
		draw_rect(box, Color(0.02, 0.05, 0.14, 0.92))
		draw_rect(box, Color(0.45, 0.7, 1.0, 0.55 + 0.4 * pulse), false, 3.0)
		draw_rect(box.grow(-6.0), Color(0.45, 0.7, 1.0, 0.25), false, 1.0)
		draw_circle(Vector2(box.position.x + 15.0, tp.y), 5.0, Color(0.5, 0.78, 1.0, 0.35 + 0.65 * pulse))
		draw_circle(Vector2(box.end.x - 15.0, tp.y), 5.0, Color(0.5, 0.78, 1.0, 0.35 + 0.65 * pulse))
		draw_string(f, Vector2(tp.x - tw * 0.5, tp.y + 9.0), tag, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(0.82, 0.92, 1.0))

	if flash > 0.0:
		draw_rect(Rect2(Vector2.ZERO, size), Color(0.9, 0.1, 0.1, flash * 0.35))

func _hatch_outside(g: Rect2, vis: Rect2, origin: Vector2) -> void:
	var parts: Array = []
	if vis.position.x > g.position.x:
		parts.append(Rect2(g.position, Vector2(vis.position.x - g.position.x, g.size.y)))
	if vis.end.x < g.end.x:
		parts.append(Rect2(Vector2(vis.end.x, g.position.y), Vector2(g.end.x - vis.end.x, g.size.y)))
	if vis.position.y > g.position.y:
		parts.append(Rect2(Vector2(vis.position.x, g.position.y), Vector2(vis.size.x, vis.position.y - g.position.y)))
	if vis.end.y < g.end.y:
		parts.append(Rect2(Vector2(vis.position.x, vis.end.y), Vector2(vis.size.x, g.end.y - vis.end.y)))
	var gap := 14.0
	var shift := fposmod(origin.x + origin.y, gap)
	for pr in parts:
		var r: Rect2 = pr
		if r.size.x <= 0.0 or r.size.y <= 0.0:
			continue
		draw_rect(r, Color(0.02, 0.06, 0.18, 0.6) if planning else Color(0.16, 0.03, 0.01, 0.5))
		var c := floorf((r.position.x + r.position.y - shift) / gap) * gap + shift
		while c <= r.end.x + r.end.y:
			var xa := maxf(r.position.x, c - r.end.y)
			var xb := minf(r.end.x, c - r.position.y)
			if xb > xa:
				draw_line(Vector2(xa, c - xa), Vector2(xb, c - xb), Color(0.2, 0.45, 0.95, 0.2) if planning else Color(0.8, 0.25, 0.1, 0.16), 1.0)
			c += gap

func _draw_edges(g: Rect2, vis: Rect2, x0: int, x1: int, z0: int, z1: int) -> void:
	var f: Font = font if font != null else ThemeDB.fallback_font
	var c := size * 0.5
	var lim_x := 26.0
	var lim_y := 22.0
	var top_y := vis.position.y + 11.0
	var bot_y := vis.end.y - 11.0
	var left_x := vis.position.x + 14.0
	var right_x := vis.end.x - 14.0
	if fit:
		lim_x = -1.0
		lim_y = -1.0
		top_y = vis.position.y - 15.0
		bot_y = vis.end.y + 15.0
		left_x = vis.position.x - 17.0
		right_x = vis.end.x + 17.0
	for xi in range(maxi(x0, 0), mini(x1, world_x - 1) + 1):
		var px := _to_screen(Vector2(float(xi), 0.0)).x
		if px < vis.position.x + lim_x or px > vis.end.x - lim_x:
			continue
		var t := 0.0 if fit else ((px - c.x) / (g.size.x * 0.5))
		var near := clampf(1.0 - absf(float(xi) - crane_vis.x), 0.0, 1.0)
		_edge_label(f, Vector2(px, top_y), str(xi + num_base), t, near)
		_edge_label(f, Vector2(px, bot_y), str(xi + num_base), t, near)
	for zi in range(maxi(z0, 0), mini(z1, world_z - 1) + 1):
		var py := _to_screen(Vector2(0.0, float(zi))).y
		if py < vis.position.y + lim_y or py > vis.end.y - lim_y:
			continue
		var t2 := 0.0 if fit else ((py - c.y) / (g.size.y * 0.5))
		var near2 := clampf(1.0 - absf(float(zi) - crane_vis.y), 0.0, 1.0)
		_edge_label(f, Vector2(left_x, py), str(zi + num_base), t2, near2)
		_edge_label(f, Vector2(right_x, py), str(zi + num_base), t2, near2)

func _edge_label(f: Font, at: Vector2, txt: String, t: float, near: float) -> void:
	var k := cos(clampf(absf(t), 0.0, 1.0) * 1.1)
	var fs := int(round(lerpf(11.0, 15.0, k) + near * 2.0))
	var w := f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var pill := Rect2(at - Vector2(w * 0.5 + 3.0, float(fs) * 0.62), Vector2(w + 6.0, float(fs) * 1.24))
	draw_rect(pill, Color(0.03, 0.02, 0.0, 0.82))
	if near > 0.0:
		draw_rect(pill, Color(ink, 0.35 * near), false, 1.0)
	var col := Color(ink, lerpf(0.65, 1.0, k)).lerp(Color(1.0, 0.86, 0.5), near)
	draw_string(f, Vector2(at.x - w * 0.5, at.y + float(fs) * 0.35), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)

func _draw_ghost(g: Rect2) -> void:
	for k in debug_tree:
		var c3: Vector3i = k
		if c3.y != view_level:
			continue
		var q := _to_screen(Vector2(float(c3.x), float(c3.z)))
		if _in_g(g, q, 3.0):
			draw_circle(q + Vector2(4.0, 4.0), 2.5, Color(0.9, 0.25, 0.25, 0.8))
	for k in debug_opt:
		var c4: Vector3i = k
		if c4.y != view_level:
			continue
		var q2 := _to_screen(Vector2(float(c4.x), float(c4.z)))
		if _in_g(g, q2, 3.0):
			draw_circle(q2, 3.5, Color(0.4, 1.0, 0.6, 0.9))

func _halo_col() -> Color:
	return Color(0.02, 0.015, 0.0, 0.92)

func _leg_col(i: int) -> Color:
	if i < tut_cols.size():
		return tut_cols[i]
	return tut_col

func _cover_key(p: Vector2) -> Vector2i:
	return Vector2i(floori(p.x / COVER_STEP), floori(p.y / COVER_STEP))

func _cover_add(d: Dictionary, pts: PackedVector2Array) -> void:
	for i in pts.size():
		var p := pts[i]
		d[_cover_key(p)] = true
		if i > 0:
			var q := pts[i - 1]
			var n := int(ceil(p.distance_to(q) / 0.08))
			for k in range(1, n):
				d[_cover_key(q.lerp(p, float(k) / float(n)))] = true

func _cover_refresh() -> void:
	var list: Array = pen_strokes.get(view_level, [])
	var sig := "%d|%d" % [view_level, list.size()]
	if sig != _cover_sig:
		_cover_sig = sig
		_cover = {}
		for item in list:
			_cover_add(_cover, item["pts"])
	_cover_live = {}
	if _active_pen_level == view_level and _active_pen_pts.size() >= 2:
		_cover_add(_cover_live, _active_pen_pts)

func _covered_at(p: Vector2, cc: Vector2) -> bool:
	var gp := Vector2(cc.x + (p.x - size.x * 0.5) / maxf(cell_x, 1.0), cc.y - (p.y - size.y * 0.5) / maxf(cell, 1.0))
	var k := _cover_key(gp)
	for dx in range(-1, 2):
		for dz in range(-1, 2):
			var kk := Vector2i(k.x + dx, k.y + dz)
			if _cover.has(kk) or _cover_live.has(kk):
				return true
	return false

func _draw_tutorial() -> void:
	if tut_mode == "":
		return
	var pulse := 0.5 + 0.5 * sin(float(Time.get_ticks_msec()) * 0.007)
	var col := Color(tut_col, 0.55 + 0.45 * pulse)
	if (tut_mode == "x" or tut_mode == "o") and (tut_x if tut_mode == "x" else tut_o).y == view_level:
		var mark := tut_x if tut_mode == "x" else tut_o
		var c2 := _to_screen(Vector2(float(mark.x), float(mark.z)))
		var rad := cell * 0.42
		draw_arc(c2, rad, 0.0, TAU, 32, _halo_col(), 8.0)
		for i in range(0, 16, 2):
			var a0 := TAU * float(i) / 16.0
			draw_arc(c2, rad, a0, a0 + TAU / 16.0, 6, col, 3.5)
	elif tut_mode == "route":
		_cover_refresh()
		for li in tut_legs.size():
			_draw_leg(tut_legs[li], _leg_col(li))

func _lane_pts(run: Array, off: float) -> PackedVector2Array:
	var sp := PackedVector2Array()
	for c in run:
		var cv: Vector3i = c
		sp.append(_to_screen(Vector2(float(cv.x), float(cv.z))))
	var out := PackedVector2Array()
	var n := sp.size()
	for i in n:
		var n0 := Vector2.ZERO
		var n1 := Vector2.ZERO
		if i > 0:
			var d0 := (sp[i] - sp[i - 1]).normalized()
			n0 = Vector2(-d0.y, d0.x)
		if i < n - 1:
			var d1 := (sp[i + 1] - sp[i]).normalized()
			n1 = Vector2(-d1.y, d1.x)
		var nn := n0 + n1
		if n0 == Vector2.ZERO or n1 == Vector2.ZERO:
			out.append(sp[i] + nn * off)
		else:
			out.append(sp[i] + nn * off / maxf(1.0 + n0.dot(n1), 0.35))
	return out

func _dash_line(pts: PackedVector2Array, col: Color, w: float, dash: float, gap: float, phase: float, cc: Vector2) -> void:
	var period := dash + gap
	var cum := 0.0
	for i in range(1, pts.size()):
		var a := pts[i - 1]
		var b := pts[i]
		var l := a.distance_to(b)
		if l < 0.001:
			continue
		var dv := (b - a) / l
		var k0 := int(floor((cum - phase) / period)) - 1
		var k1 := int(floor((cum + l - phase) / period)) + 1
		for k in range(k0, k1 + 1):
			var ds := phase + float(k) * period
			var de := ds + dash
			var s0 := maxf(ds, cum)
			var s1 := minf(de, cum + l)
			if s1 - s0 > 0.4 and not _covered_at(a + dv * ((s0 + s1) * 0.5 - cum), cc):
				draw_line(a + dv * (s0 - cum), a + dv * (s1 - cum), col, w)
		if i > 1 and fposmod(cum - phase, period) < dash and not _covered_at(a, cc):
			draw_circle(a, w * 0.5, col)
		cum += l

func _arrow_head(at: Vector2, dir: Vector2, col: Color) -> void:
	var nv := Vector2(-dir.y, dir.x)
	var tip := at + dir * 7.0
	var l := at - dir * 5.0 + nv * 5.5
	var r := at - dir * 5.0 - nv * 5.5
	var grow := 2.2
	draw_colored_polygon(PackedVector2Array([tip + dir * grow, l - dir * grow + nv * grow, r - dir * grow - nv * grow]), _halo_col())
	draw_colored_polygon(PackedVector2Array([tip, l, r]), col)

func _level_marker(c: Vector3i, up: bool, col: Color, pulse: float) -> void:
	var q := _to_screen(Vector2(float(c.x), float(c.z)))
	var rad := cell * (0.36 + 0.06 * pulse)
	draw_arc(q, rad, 0.0, TAU, 32, _halo_col(), 7.0)
	draw_arc(q, rad, 0.0, TAU, 32, col, 3.0)
	var k := -1.0 if up else 1.0
	var tip := q + Vector2(0.0, 6.5 * k)
	var l := q + Vector2(-6.0, -4.0 * k)
	var r := q + Vector2(6.0, -4.0 * k)
	draw_colored_polygon(PackedVector2Array([tip + Vector2(0.0, 2.0 * k), l + Vector2(-2.0, -2.0 * k), r + Vector2(2.0, -2.0 * k)]), _halo_col())
	draw_colored_polygon(PackedVector2Array([tip, l, r]), col)

func _draw_leg(leg: Array, col: Color) -> void:
	if leg.size() < 2:
		return
	var t := float(Time.get_ticks_msec()) * 0.001
	var pulse := 0.5 + 0.5 * sin(t * 5.0)
	var off := clampf(cell * 0.13, 3.0, 6.0)
	var phase := t * 24.0
	var run: Array = []
	for i in leg.size():
		var c: Vector3i = leg[i]
		if c.y == view_level:
			run.append(c)
		else:
			_draw_run(run, col, off, phase)
			run = []
		if i > 0:
			var p: Vector3i = leg[i - 1]
			if p.y != c.y:
				if p.y == view_level:
					_level_marker(p, c.y > p.y, col, pulse)
				elif c.y == view_level:
					_level_marker(c, c.y > p.y, col, pulse)
	_draw_run(run, col, off, phase)

func _draw_run(run: Array, col: Color, off: float, phase: float) -> void:
	if run.size() < 2:
		return
	var pts := _lane_pts(run, off)
	var cc := _center()
	var piece := PackedVector2Array()
	for i in range(1, pts.size()):
		var a := pts[i - 1]
		var b := pts[i]
		var n := maxi(1, int(ceil(a.distance_to(b) / 6.0)))
		for k in n:
			var p0 := a.lerp(b, float(k) / float(n))
			var p1 := a.lerp(b, float(k + 1) / float(n))
			if _covered_at(p0.lerp(p1, 0.5), cc):
				if piece.size() >= 2:
					draw_polyline(piece, _halo_col(), 8.5, true)
				piece = PackedVector2Array()
			else:
				if piece.is_empty():
					piece.append(p0)
				piece.append(p1)
	if piece.size() >= 2:
		draw_polyline(piece, _halo_col(), 8.5, true)
	_dash_line(pts, col, 3.6, 8.0, 6.0, phase, cc)
	for i in range(1, pts.size()):
		if i % 2 == 1 or i == pts.size() - 1:
			var mid := (pts[i] + pts[i - 1]) * 0.5
			if not _covered_at(mid, cc):
				_arrow_head(mid, (pts[i] - pts[i - 1]).normalized(), col)
