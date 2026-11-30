class_name Stick
extends Control


signal detent(level: int)

var arm := 100.0
var stiffness := 40.0
var damping := 9.0
var snap_std := 0.28
var snap_fast := 0.96
var snap_fast_off := 0.8
var axis := 0
var partner: Stick
var value := Vector2.ZERO
var title := ""
var dead := 0.18
var fast := 0.78

var _held := Vector2.ZERO
var _target := Vector2.ZERO
var _vel := Vector2.ZERO
var _dragging := false
var _level := 0
var _gear := 0
var _gear_h := true
var _gear_sign := 1.0

const NOTCH_AT := 0.8

func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP

func in_gear() -> bool:
	return _gear != 0 or value.length() > 0.15

func setup() -> void:
	var reach := arm + 14.0
	var kn := arm * 0.36 * 2.0 + 14.0
	match axis:
		1: custom_minimum_size = Vector2(reach * 2.0 + 30.0, kn)
		2: custom_minimum_size = Vector2(maxf(kn, 44.0), reach * 2.0 + 30.0)
		_: custom_minimum_size = Vector2(reach * 2.0 + 30.0, reach * 2.0 + 30.0)

func reset() -> void:
	value = Vector2.ZERO
	_gear = 0
	_held = Vector2.ZERO
	_target = Vector2.ZERO
	_vel = Vector2.ZERO
	_level = 0
	queue_redraw()

func _center() -> Vector2:
	if axis == 1:
		return size * 0.5
	return size * 0.5

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_dragging = event.pressed
		if _dragging:
			_set_from(event.position)
	elif event is InputEventMouseMotion and _dragging:
		_set_from(event.position)

func _set_from(p: Vector2) -> void:
	if _gear == 0 and partner != null and partner.in_gear():
		return
	var o := (p - _center()) / arm
	var v := Vector2(clampf(o.x, -1.0, 1.0), clampf(-o.y, -1.0, 1.0))
	var horizontal := _gear_h
	var sgn := _gear_sign
	if _gear == 0:
		horizontal = absf(v.x) > absf(v.y)
		if axis == 1:
			horizontal = true
		elif axis == 2:
			horizontal = false
		sgn = signf(v.x if horizontal else v.y)
	var along: float = v.x if horizontal else v.y
	var m := maxf(0.0, along * sgn)
	var g := _gear
	if g == 0:
		if m >= snap_std:
			g = 1
	elif m < snap_std * 0.5:
		g = 0
	_gear = g
	if g != 0:
		_gear_h = horizontal
		_gear_sign = sgn
	var q := 0.0 if g == 0 else NOTCH_AT
	_target = Vector2(sgn * q, 0.0) if horizontal else Vector2(0.0, sgn * q)

func settled() -> bool:
	return _level != -1 and value.distance_to(_target) < 0.12

func _as_drive(v: Vector2) -> Vector2:
	return v.normalized() * 0.5 if v != Vector2.ZERO else Vector2.ZERO

func drive_value(rolling: bool) -> Vector2:
	if settled():
		_held = _target
		return _as_drive(_target)
	return Vector2.ZERO

func _level_of(v: Vector2) -> int:
	var a := maxf(absf(v.x), absf(v.y))
	if a > dead:
		return 1
	return 0

func _process(delta: float) -> void:
	delta = minf(delta, 0.05)
	var goal := _target
	if value.length() > 0.12 and goal != Vector2.ZERO:
		var cur_h := absf(value.x) > absf(value.y)
		var goal_h := absf(goal.x) > absf(goal.y)
		if cur_h != goal_h:
			goal = Vector2.ZERO

	var moving := _vel.length() > 0.001 or value.distance_to(goal) > 0.001
	if moving:
		var acc := (goal - value) * stiffness - _vel * damping
		_vel += acc * delta
		value += _vel * delta
		queue_redraw()

	var dist := value.distance_to(_target)
	if dist > 0.12:
		_level = -1
	elif dist < 0.06 and _vel.length() < 0.6:
		var lvl := _level_of(_target)
		if lvl != _level:
			_level = lvl
			detent.emit(lvl)

func _draw() -> void:
	var c := _center()
	var edge := Color("55524a")
	var fill := Color("0c0c0b")
	var reach := arm + 14.0
	var th := maxf(9.0, arm * 0.14)
	var h := Rect2(c.x - reach, c.y - th, reach * 2.0, th * 2.0)
	var v := Rect2(c.x - th, c.y - reach, th * 2.0, reach * 2.0)
	var sb := StyleBoxFlat.new()
	sb.bg_color = fill
	sb.border_color = edge
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(int(th))
	if axis != 2:
		draw_style_box(sb, h)
	if axis != 1:
		draw_style_box(sb, v)
	if axis == 0:
		draw_rect(Rect2(c.x - th + 2.0, c.y - th - 1.0, th * 2.0 - 4.0, th * 2.0 + 2.0), fill)
		draw_rect(Rect2(c.x - th - 1.0, c.y - th + 2.0, th * 2.0 + 2.0, th * 2.0 - 4.0), fill)
	var k := c + Vector2(value.x, -value.y) * arm
	draw_line(c, k, Color("2a2926"), arm * 0.16)
	draw_line(c + Vector2(-3.0, -3.0), k + Vector2(-3.0, -3.0), Color("8a877b"), 3.0)
	Fx.boot(self, c, arm * 0.26)
	Fx.ball(self, k, arm * 0.29, Color("3a3935"), Color("bbb7aa"))
	draw_arc(k, arm * 0.17, 0.0, TAU, 24, Color(0, 0, 0, 0.35), 2.0)
	var f := ThemeDB.fallback_font
	draw_string(f, Vector2(0.0, size.y - 1.0), title, HORIZONTAL_ALIGNMENT_CENTER, size.x, 12, Color("8a8577"))
