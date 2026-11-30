class_name BezelLabels
extends Control


const LAMP_LEVELS := 7
const WARM := 0.25

var ink := Color("ffb000")
var font: Font = null
var levels := 8
var z_vis := 0.0
var view_z := 0
var num_base := 0
var pack_z := -1
var drop_z := -1
var show_z := true
var m_left := 34.0
var m_top := 4.0
var m_right := 46.0
var m_bottom := 30.0
var lamp_delay := 0.6
var lamp_step := 0.12

var powered := false
var _clock := 0.0
var _on_at := 0.0
var _lamps: Array = []


func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _ready() -> void:
	set_process(false)


func set_power(on: bool, instant: bool) -> void:
	powered = on
	_clock = 0.0
	_on_at = -1000.0 if (on and instant) else 0.0
	if instant:
		var n := LAMP_LEVELS + levels + 1
		_lamps.clear()
		for i in n:
			_lamps.append(1.0 if on else 0.0)
		queue_redraw()
		set_process(false)
		return
	set_process(true)


func _process(delta: float) -> void:
	_clock += delta
	var n := LAMP_LEVELS + levels + 1
	while _lamps.size() < n:
		_lamps.append(0.0)
	var settled := true
	for i in n:
		var v := float(_lamps[i])
		if powered:
			var dt := _clock - _on_at - lamp_delay - float(i) * lamp_step
			if dt <= 0.0:
				v = 0.0
				settled = false
			elif dt < WARM:
				v = clampf(dt / WARM, 0.0, 1.0)
				v *= 1.0 if randf() < 0.55 else 0.3
				settled = false
			else:
				v = 1.0
		else:
			v = move_toward(v, 0.0, delta * 6.0)
			if v > 0.0:
				settled = false
		_lamps[i] = v
	queue_redraw()
	if settled:
		set_process(false)


func _lamp(i: int) -> float:
	return float(_lamps[i]) if i >= 0 and i < _lamps.size() else 0.0


func _lens(v: float) -> Color:
	return ink.darkened(0.88).lerp(ink, v)


func _glow(r: Rect2, v: float) -> void:
	if v > 0.05:
		draw_rect(r.grow(4.0), Color(ink, 0.05 * v))
		draw_rect(r.grow(2.0), Color(ink, 0.07 * v))


func _arrow(tip: Vector2, dir: Vector2, v: float) -> void:
	var perp := Vector2(-dir.y, dir.x)
	var centre := tip - dir * 4.5
	var hw := absf(dir.x) * 9.0 + absf(dir.y) * 8.0
	var hh := absf(dir.x) * 8.0 + absf(dir.y) * 9.0
	_glow(Rect2(centre - Vector2(hw, hh) * 0.5, Vector2(hw, hh)), v)
	draw_colored_polygon(PackedVector2Array([tip, tip - dir * 9.0 + perp * 4.5, tip - dir * 9.0 - perp * 4.5]), _lens(v))


func _letter(f: Font, r: Rect2, txt: String, v: float) -> void:
	_glow(r.grow(-4.0), v)
	draw_string(f, Vector2(r.position.x, r.position.y + r.size.y * 0.5 + 5.5), txt, HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 16, _lens(v))


func _draw() -> void:
	var f: Font = font if font != null else ThemeDB.fallback_font
	var glass := Rect2(m_left, m_top, size.x - m_left - m_right, size.y - m_top - m_bottom)

	var yb := glass.end.y + 16.0
	var xa := glass.position.x + 34.0
	var xb := glass.end.x - 34.0
	var mid := (xa + xb) * 0.5
	var vxw := _lamp(0)
	var vxl := _lamp(1)
	var vxe := _lamp(2)
	draw_line(Vector2(xa, yb), Vector2(mid - 16.0, yb), _lens(vxw * 0.55), 2.0)
	draw_line(Vector2(mid + 16.0, yb), Vector2(xb, yb), _lens(vxe * 0.55), 2.0)
	_arrow(Vector2(xa - 6.0, yb), Vector2(-1.0, 0.0), vxw)
	_arrow(Vector2(xb + 6.0, yb), Vector2(1.0, 0.0), vxe)
	_letter(f, Rect2(mid - 16.0, yb - 10.0, 32.0, 20.0), "X", vxl)

	var xl := glass.position.x - 16.0
	var ya := glass.position.y + 30.0
	var yz := glass.end.y - 30.0
	var my := (ya + yz) * 0.5
	var vyn := _lamp(3)
	var vyl := _lamp(4)
	var vys := _lamp(5)
	draw_line(Vector2(xl, ya), Vector2(xl, my - 14.0), _lens(vyn * 0.55), 2.0)
	draw_line(Vector2(xl, my + 14.0), Vector2(xl, yz), _lens(vys * 0.55), 2.0)
	_arrow(Vector2(xl, ya - 6.0), Vector2(0.0, -1.0), vyn)
	_arrow(Vector2(xl, yz + 6.0), Vector2(0.0, 1.0), vys)
	_letter(f, Rect2(xl - 10.0, my - 14.0, 20.0, 28.0), "Y", vyl)

	if show_z:
		var xr := glass.end.x + 30.0
		var top := glass.position.y + 38.0
		var bot := glass.end.y - 6.0
		var vzl := _lamp(6)
		draw_line(Vector2(xr, top), Vector2(xr, bot), _lens(vzl * 0.55), 2.0)
		var span := float(maxi(1, levels - 1))
		for i in levels:
			var v := _lamp(LAMP_LEVELS + i)
			var ty := lerpf(bot, top, float(i) / span)
			draw_line(Vector2(xr - 5.0, ty), Vector2(xr + 5.0, ty), _lens(v * 0.55), 1.5)
			var box := Rect2(xr - 21.0, ty - 6.5, 15.0, 13.0)
			var ncol := _lens(v * 0.55)
			if i == view_z:
				draw_rect(box, Color(ink, 0.25 * v))
				draw_rect(box, Color(ink, 0.6 * v), false, 1.0)
				ncol = _lens(v)
			draw_string(f, Vector2(xr - 26.0, ty + 4.0), str(i + num_base), HORIZONTAL_ALIGNMENT_RIGHT, 18.0, 11, ncol)
		var vp := _lamp(LAMP_LEVELS + levels)
		var py := lerpf(bot, top, clampf(z_vis / span, 0.0, 1.0))
		var tip := Vector2(xr + 7.0, py)
		if vp > 0.05:
			draw_circle(tip + Vector2(4.5, 0.0), 9.0, Color(ink, 0.08 * vp))
		draw_colored_polygon(PackedVector2Array([tip, tip + Vector2(9.0, 4.5), tip + Vector2(9.0, -4.5)]), _lens(vp))
		var zr := Rect2(xr - 11.0, 4.0, 22.0, 18.0)
		_letter(f, zr, "Z", vzl)
