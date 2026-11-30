class_name HoistPad
extends Control


signal detent(level: int)

var width := 84.0
var height := 190.0
var rest := 0
var lamp_up := Color("52b788")
var lamp_down := Color("e63946")

var _held := 0
var _sink := [0.0, 0.0]
var _t := 0.0

func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP

func setup() -> void:
	custom_minimum_size = Vector2(width, height)
	reset()

func reset() -> void:
	_held = 0
	rest = 0
	_sink = [0.0, 0.0]
	queue_redraw()

func _margin() -> float:
	return clampf(size.y * 0.07, 5.0, 12.0)

func _bar_w() -> float:
	return clampf(size.x * 0.08, 4.0, 7.0)

func _key_rect(up: bool) -> Rect2:
	var m := _margin()
	var gap := m * 0.8
	var kh := (size.y - m * 2.0 - gap) * 0.5
	var x0 := 9.0 + _bar_w() + 5.0
	var rm := clampf(size.x * 0.12, 7.0, 13.0)
	var r := Rect2(x0, m, maxf(size.x - x0 - rm, 12.0), kh)
	if not up:
		r.position.y = m + kh + gap
	return r

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			if _held != 0:
				return
			if _key_rect(true).grow(4.0).has_point(event.position):
				_press(1)
			elif _key_rect(false).grow(4.0).has_point(event.position):
				_press(-1)
		else:
			_release()

func _press(dir: int) -> void:
	_held = dir
	rest = dir
	detent.emit(2)
	queue_redraw()

func _release() -> void:
	if _held == 0:
		return
	_held = 0
	rest = 0
	detent.emit(0)
	queue_redraw()

func _process(delta: float) -> void:
	if _held != 0 and not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		_release()
	var moving := false
	for i in 2:
		var want := 1.0 if _held == (1 if i == 0 else -1) else 0.0
		var v: float = _sink[i]
		if v != want:
			_sink[i] = move_toward(v, want, delta * 14.0)
			moving = true
	if _held != 0:
		_t += delta
		moving = true
	if moving:
		queue_redraw()

func _draw_key(r: Rect2, dir: int, sink: float, lit: Color, locked: bool) -> void:
	var well := StyleBoxFlat.new()
	well.bg_color = Color("050504")
	well.border_color = Color("6b685d")
	well.set_border_width_all(2)
	well.set_corner_radius_all(14)
	draw_style_box(well, r.grow(4.0))
	var cap := Rect2(r.position + Vector2(0.0, sink * 4.0), r.size - Vector2(0.0, 3.0))
	var cs := StyleBoxFlat.new()
	cs.bg_color = Color("3a3935").lerp(Color("1d1c1a"), maxf(sink, 0.6 if locked else 0.0))
	cs.border_color = Color("8a8577") if not locked else Color("55524a")
	cs.set_border_width_all(2)
	cs.set_corner_radius_all(11)
	cs.shadow_color = Color(0, 0, 0, 0.55)
	cs.shadow_size = int(6.0 * (1.0 - sink))
	cs.shadow_offset = Vector2(0.0, 3.0 * (1.0 - sink))
	draw_style_box(cs, cap)
	if sink < 0.5 and not locked:
		var hi := clampf(cap.size.x * 0.18, 4.0, 8.0)
		draw_line(cap.position + Vector2(hi, 4.0), Vector2(cap.end.x - hi, cap.position.y + 4.0),
			Color(1, 1, 1, 0.2), 2.0)
	if sink > 0.5:
		draw_rect(cap.grow(-2.0), Color(lit, 0.1))
	var c := cap.get_center()
	var phase := fposmod(_t * 1.8, 1.0)
	var count := 3 if cap.size.y >= 44.0 else 2
	var sp := clampf(cap.size.y * 0.21, 6.0, 14.0)
	var hw := clampf(cap.size.x * 0.27, 5.0, 12.0)
	var ch := hw * 0.45
	var lw := clampf(hw * 0.27, 2.0, 3.0)
	for k in count:
		var y := c.y - float(dir) * (float(k) - float(count - 1) * 0.5) * sp
		var col := Color("8a8577", 0.5)
		if locked:
			col = Color("55524a", 0.35)
		elif sink > 0.5:
			var pos := float(k) / float(count)
			var dist := absf(fposmod(phase - pos + 0.5, 1.0) - 0.5)
			col = Color(lit, 0.2 + 0.8 * (1.0 - clampf(dist * 3.0, 0.0, 1.0))).lightened(0.15)
		var tip := Vector2(c.x, y - float(dir) * ch)
		draw_polyline(PackedVector2Array([Vector2(c.x - hw, y + float(dir) * ch), tip,
			Vector2(c.x + hw, y + float(dir) * ch)]), col, lw)

func _draw() -> void:
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("161614")
	sb.border_color = Color("55524a")
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(16)
	draw_style_box(sb, Rect2(4.0, 0.0, size.x - 8.0, size.y))
	var bw := _bar_w()
	var seg := clampf(size.y * 0.07, 6.0, 10.0)
	var hn := int((size.y - 12.0) / seg)
	for i in hn:
		var hc := Color("d9a521") if i % 2 == 0 else Color("141413")
		draw_rect(Rect2(9.0, 6.0 + float(i) * seg, bw, seg), hc)
	for rv: Vector2 in [Vector2(size.x - 10.0, 7.0), Vector2(size.x - 10.0, size.y - 7.0)]:
		draw_circle(rv, 2.6, Color("55524a"))
		draw_circle(rv, 1.6, Color("bbb7aa"))
	_draw_key(_key_rect(true), 1, _sink[0], lamp_up, _held == -1)
	_draw_key(_key_rect(false), -1, _sink[1], lamp_down, _held == 1)
