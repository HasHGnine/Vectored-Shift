class_name Lever
extends Control


signal detent(level: int)
signal rested(notch: int)

const TRANSIT := 9
const NO_LATCH := 9
const REST_DIST := 0.05
const REST_SPEED := 0.5
const LEAVE_DIST := 0.12

var width := 96.0
var height := 300.0
var pad := 40.0
var knob_r := 24.0
var stiffness := 40.0
var damping := 9.0
var pull := 0.15
var two_pos := false
var rest := 0
var value := 0.0
var title := ""
var up_text := ""
var down_text := ""
var hazard := false
var lamp_up := Color("52b788")
var lamp_down := Color("e63946")

var _home := 0
var _last_rest := 0
var _target := 0.0
var _vel := 0.0
var _dragging := false
var _latch := NO_LATCH

func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP

func setup() -> void:
	custom_minimum_size = Vector2(width, height)
	_home = -1 if two_pos else 0
	reset()

func reset() -> void:
	value = float(_home)
	_target = float(_home)
	_vel = 0.0
	rest = _home
	_last_rest = _home
	_latch = NO_LATCH
	_dragging = false
	queue_redraw()

func push(dir: int) -> void:
	_target = float(_nearest(float(dir)))
	_latch = NO_LATCH

func go_home() -> void:
	push(_home)

func _nearest(v: float) -> int:
	if two_pos:
		return 1 if v >= 0.0 else -1
	return clampi(int(roundf(v)), -1, 1)

func _travel() -> float:
	return (size.y - pad * 2.0) * 0.5

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_dragging = event.pressed
		if _dragging:
			_follow(event.position.y)
		else:
			_target = float(_latch) if _latch != NO_LATCH else float(_last_rest)
			_latch = NO_LATCH
	elif event is InputEventMouseMotion and _dragging:
		_follow(event.position.y)

func _follow(y: float) -> void:
	var raw := clampf((size.y * 0.5 - y) / _travel(), -1.0, 1.0)
	if _latch != NO_LATCH and absf(raw - float(_latch)) < pull * 2.0:
		_target = float(_latch)
		return
	_latch = NO_LATCH
	var n := _nearest(raw)
	if absf(raw - float(n)) < pull:
		_latch = n
		_target = float(n)
	else:
		_target = raw

func _process(delta: float) -> void:
	delta = minf(delta, 0.05)
	if absf(_vel) > 0.001 or absf(_target - value) > 0.001:
		var acc := (_target - value) * stiffness - _vel * damping
		_vel += acc * delta
		value += _vel * delta
		queue_redraw()

	var n := _nearest(value)
	var d := absf(value - float(n))
	var aimed := absf(_target - float(n))
	if d < REST_DIST and absf(_vel) < REST_SPEED and aimed < 0.02:
		_last_rest = n
		if rest != n:
			rest = n
			queue_redraw()
			detent.emit(0 if n == 0 else 2)
			rested.emit(n)
	elif d > LEAVE_DIST or aimed > 0.2:
		if rest != TRANSIT:
			rest = TRANSIT
			queue_redraw()

func _lamp(p: Vector2, col: Color, on: bool) -> void:
	draw_circle(p, 6.5, Color("0c0c0b"))
	if on:
		draw_circle(p, 13.0, Color(col, 0.12))
		draw_circle(p, 9.0, Color(col, 0.22))
		draw_circle(p, 4.6, col.lightened(0.25))
	else:
		draw_circle(p, 4.6, Color(col, 0.2))
	draw_arc(p, 6.5, 0.0, TAU, 14, Color("55524a"), 1.5)

func _draw() -> void:
	var cx := size.x * 0.5
	var cy := size.y * 0.5
	var trav := _travel()
	var steel := Color("bbb7aa")
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("161614")
	sb.border_color = Color("55524a")
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(16)
	draw_style_box(sb, Rect2(4.0, cy - trav - 14.0, size.x - 8.0, trav * 2.0 + 28.0))
	if hazard:
		var hy := cy - trav - 6.0
		var hn := int((trav * 2.0 + 12.0) / 10.0)
		for i in hn:
			var hc := Color("d9a521") if i % 2 == 0 else Color("141413")
			draw_rect(Rect2(9.0, hy + float(i) * 10.0, 6.0, 10.0), hc)
	var slot := Rect2(cx - 8.0, cy - trav - 10.0, 16.0, trav * 2.0 + 20.0)
	var ss := StyleBoxFlat.new()
	ss.bg_color = Color("050504")
	ss.border_color = Color("6b685d")
	ss.set_border_width_all(2)
	ss.set_corner_radius_all(8)
	draw_style_box(ss, slot)
	var lx := size.x - 14.0
	_lamp(Vector2(lx, cy - trav), lamp_up, rest == 1)
	if not two_pos:
		_lamp(Vector2(lx, cy), Color("e0a030"), rest == 0)
	_lamp(Vector2(lx, cy + trav), lamp_down, rest == -1)
	var base := Vector2(cx, cy)
	var kp := Vector2(cx, cy - value * trav)
	draw_line(base, kp, Color("2a2926"), 12.0)
	draw_line(base + Vector2(-2.5, 0.0), kp + Vector2(-2.5, 0.0), Color("8a877b"), 3.0)
	Fx.boot(self, base, knob_r * 0.8)
	Fx.ball(self, kp, knob_r, Color("3a3935"), steel)
	draw_arc(kp, knob_r * 0.6, 0.0, TAU, 24, Color(0, 0, 0, 0.35), 2.0)
	var f := ThemeDB.fallback_font
	var col := Color("bbb7aa")
	draw_string(f, Vector2(0.0, 20.0), up_text, HORIZONTAL_ALIGNMENT_CENTER, size.x, 15, col)
	draw_string(f, Vector2(0.0, size.y - 20.0), down_text, HORIZONTAL_ALIGNMENT_CENTER, size.x, 15, col)
	draw_string(f, Vector2(0.0, size.y - 4.0), title, HORIZONTAL_ALIGNMENT_CENTER, size.x, 14, Color("bbb7aa"))
