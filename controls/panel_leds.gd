extends Control


var font: Font = null
var labels := PackedStringArray(["PWR", "MEM", "I/O", "LINK", "SYNC", "ERR"])
var colors: Array = [Color("62ff8a"), Color("ffb000"), Color("ffb000"), Color("62ff8a"), Color("62ff8a"), Color("ff4a3a")]
var state := 0
var flash_time := 0.9
var flash_rate := 4.0

var _t := 0.0
var _boot_t := 0.0
var _settle: Array = []
var _lit: Array = []
var _next_wink := 2.0
var _flash_left := 0.0


func _init() -> void:
	custom_minimum_size = Vector2(216, 42)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	for i in 6:
		_settle.append(0.5 + 0.35 * i + randf() * 0.4)
		_lit.append(0.0)


func set_state(s: int) -> void:
	if s == 1 and state != 1:
		_boot_t = 0.0
		for i in 6:
			_settle[i] = 0.5 + 0.35 * i + randf() * 0.4
	if s != 2:
		_flash_left = 0.0
	state = s
	queue_redraw()


func flash_err() -> void:
	if state != 2:
		return
	_flash_left = flash_time


func _err_level() -> float:
	if _flash_left <= 0.0 or flash_time <= 0.0:
		return 0.0
	var since := flash_time - _flash_left
	var blink := clampf(cos(since * TAU * flash_rate) * 2.5 + 0.35, 0.0, 1.0)
	var fade := clampf(_flash_left / (flash_time * 0.25), 0.0, 1.0)
	return blink * fade


func _process(delta: float) -> void:
	_t += delta
	if state == 1:
		_boot_t += delta
	if _flash_left > 0.0:
		_flash_left = maxf(0.0, _flash_left - delta)
	var n := mini(labels.size(), _lit.size())
	for i in n:
		var v := 0.0
		if state == 1:
			if _boot_t > float(_settle[i]) + 0.6:
				v = 1.0
			elif _boot_t > float(_settle[i]) - 0.5:
				v = 1.0 if randf() < 0.5 else (randf() * 0.25)
		elif state == 2:
			v = 1.0
			if i == 5:
				v = _err_level()
		_lit[i] = v
	if state == 2:
		if _t >= _next_wink:
			_lit[2] = 0.15
			if _t >= _next_wink + 0.12:
				_next_wink = _t + randf_range(1.5, 6.0)
	queue_redraw()


func _draw() -> void:
	var f: Font = font if font != null else ThemeDB.fallback_font
	var n := mini(labels.size(), _lit.size())
	var step := size.x / float(n)
	for i in n:
		var cx := step * (float(i) + 0.5)
		var col: Color = colors[i % colors.size()]
		var v := float(_lit[i])
		draw_circle(Vector2(cx, 11.0), 7.0, Color("0b0a08"))
		draw_circle(Vector2(cx, 11.0), 5.0, col.darkened(0.82).lerp(col, v))
		if v > 0.05:
			draw_circle(Vector2(cx, 11.0), 9.0 + 3.0 * v, Color(col, 0.10 * v))
			draw_circle(Vector2(cx - 1.2, 9.5), 1.4, Color(1, 1, 1, 0.45 * v))
		var lw := f.get_string_size(labels[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		draw_string(f, Vector2(cx - lw * 0.5, 35.0), labels[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("b4af9c"))
