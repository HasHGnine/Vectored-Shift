extends Control


signal pressed

const RED_DARK := Color("4a120e")
const RED_LIT := Color("d93a2c")
const GREEN_DARK := Color("0e4020")
const GREEN_LIT := Color("40e070")

var state := 0
var font: Font = null
var accent := Color("ffb000")

var _depress := 0.0
var _hover := false
var _flick := 1.0
var _t := 0.0


func _init() -> void:
	custom_minimum_size = Vector2(72, 62)
	mouse_filter = Control.MOUSE_FILTER_STOP
	mouse_entered.connect(func() -> void: _hover = true)
	mouse_exited.connect(func() -> void: _hover = false)


func set_state(s: int) -> void:
	state = s
	queue_redraw()


func _gui_input(event: InputEvent) -> void:
	var mb := event as InputEventMouseButton
	if mb != null and mb.button_index == MOUSE_BUTTON_LEFT and mb.pressed:
		pressed.emit()
		accept_event()


func _process(delta: float) -> void:
	_t += delta
	var goal := 0.0 if state == 0 else 1.0
	_depress = move_toward(_depress, goal, delta * 9.0)
	if state == 1:
		_flick = 1.0 if randf() < 0.55 else randf_range(0.0, 0.35)
	else:
		_flick = 1.0
	queue_redraw()


func _draw() -> void:
	paint(self, size, state, _depress, _flick, _hover)


static func paint(ci: CanvasItem, sz: Vector2, st: int, depress := 0.0, flick := 1.0, hover := false) -> void:
	var w := sz.x
	var h := sz.y
	var bay := StyleBoxFlat.new()
	bay.bg_color = Color("090908")
	bay.border_color = Color("24231f")
	bay.set_border_width_all(2)
	bay.set_corner_radius_all(12)
	ci.draw_style_box(bay, Rect2(Vector2(4, 4), Vector2(w - 8, h - 8)))

	var c := Vector2(36.0, h * 0.5)
	ci.draw_circle(c, 24.0, Color("3a3830"))
	ci.draw_arc(c, 24.0, 0.0, TAU, 32, Color("12110e"), 2.0)
	ci.draw_circle(c, 20.0, Color("0d0c0a"))
	var sink := depress * 3.0
	var cap_r := 17.0 - depress * 1.5
	var lit := 1.0 if st == 0 else (flick if st == 1 else 1.0)
	var lamp: Color
	var cap_col: Color
	if st == 0:
		lamp = RED_LIT
		cap_col = RED_DARK.lerp(RED_LIT, 0.62 + (0.2 if hover else 0.0))
	else:
		lamp = GREEN_LIT
		cap_col = GREEN_DARK.lerp(GREEN_LIT, lit)
	ci.draw_circle(c + Vector2(0, sink), cap_r, cap_col)
	ci.draw_arc(c + Vector2(0, sink), cap_r, 0.0, TAU, 32, cap_col.darkened(0.45), 2.0)
	ci.draw_arc(c + Vector2(-1.5, sink - 1.5), cap_r - 4.0, PI * 1.05, PI * 1.6, 10, Color(1, 1, 1, 0.22 - depress * 0.12), 2.0)
	ci.draw_circle(c + Vector2(0, sink), 26.0, Color(lamp, 0.10 * lit))
	var sym := cap_col.lightened(0.55)
	ci.draw_arc(c + Vector2(0, sink + 1.0), 6.5, -PI * 0.5 + 0.7, PI * 1.5 - 0.7, 16, sym, 2.0)
	ci.draw_line(c + Vector2(0, sink - 8.0), c + Vector2(0, sink - 1.0), sym, 2.0)
