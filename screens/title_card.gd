class_name TitleCard
extends Control

signal tick
signal finished

var font: Font = null
var ink := Color("ffd27a")
var line_a := "VECTORED"
var line_b := "SHIFT"
var delay := 0.4
var type_time := 1.6
var hold_time := 1.2
var erase_time := 1.4
var size_frac := 0.075
var big_scale := 1.9
var step := 0.49

var _t := 0.0
var _last := 0
var _done := false


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func total_time() -> float:
	return delay + type_time + hold_time + erase_time


func _count() -> int:
	var total := line_a.length() + line_b.length()
	var t := _t - delay
	if t <= 0.0:
		return 0
	if t < type_time:
		return clampi(int(t / type_time * float(total)) + 1, 0, total)
	t -= type_time
	if t < hold_time:
		return total
	t -= hold_time
	if t < erase_time:
		return clampi(total - int(t / erase_time * float(total)) - 1, 0, total)
	return 0


func _process(delta: float) -> void:
	_t += delta
	var n := _count()
	if n != _last:
		_last = n
		tick.emit()
	queue_redraw()
	if not _done and _t >= total_time():
		_done = true
		finished.emit()


func _draw() -> void:
	var f: Font = font if font != null else ThemeDB.fallback_font
	var fs := maxi(10, int(size.y * size_frac))
	var big := int(float(fs) * big_scale)
	var gap := float(fs) * 0.12
	var rest := line_a.substr(1)
	var w_v := f.get_string_size(line_a.substr(0, 1), HORIZONTAL_ALIGNMENT_LEFT, -1, big).x
	var w_rest := f.get_string_size(rest, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var w_b := f.get_string_size(line_b, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var line1_w := w_v + gap + w_rest
	var off := line1_w * step
	var block_w := maxf(line1_w, off + w_b)
	var limit := size.x * 0.84
	if block_w > limit:
		var k := limit / block_w
		fs = maxi(8, int(float(fs) * k))
		big = int(float(fs) * big_scale)
		gap = float(fs) * 0.12
		w_v = f.get_string_size(line_a.substr(0, 1), HORIZONTAL_ALIGNMENT_LEFT, -1, big).x
		w_rest = f.get_string_size(rest, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		w_b = f.get_string_size(line_b, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		line1_w = w_v + gap + w_rest
		off = line1_w * step
		block_w = maxf(line1_w, off + w_b)
	var cap_big := float(big) * 0.72
	var drop := float(fs) * 1.35
	var block_h := cap_big + drop
	var x0 := (size.x - block_w) * 0.5
	var base1 := (size.y - block_h) * 0.5 + cap_big
	var base2 := base1 + drop
	var glyphs: Array = []
	glyphs.append({"c": line_a.substr(0, 1), "p": Vector2(x0, base1), "s": big, "r": x0 + w_v})
	var rx := x0 + w_v + gap
	for i in rest.length():
		var left := f.get_string_size(rest.substr(0, i), HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		var right := f.get_string_size(rest.substr(0, i + 1), HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		glyphs.append({"c": rest.substr(i, 1), "p": Vector2(rx + left, base1), "s": fs, "r": rx + right})
	var sx := x0 + off
	for i in line_b.length():
		var left := f.get_string_size(line_b.substr(0, i), HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		var right := f.get_string_size(line_b.substr(0, i + 1), HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		glyphs.append({"c": line_b.substr(i, 1), "p": Vector2(sx + left, base2), "s": fs, "r": sx + right})
	var n := _count()
	for i in n:
		var g: Dictionary = glyphs[i]
		var p: Vector2 = g["p"]
		var s: int = g["s"]
		draw_string(f, p + Vector2(0.0, 1.0), String(g["c"]), HORIZONTAL_ALIGNMENT_LEFT, -1, s, Color(ink, 0.22))
		draw_string(f, p, String(g["c"]), HORIZONTAL_ALIGNMENT_LEFT, -1, s, ink)
	if n > 0 and fposmod(_t, 0.7) < 0.4:
		var last: Dictionary = glyphs[n - 1]
		var lp: Vector2 = last["p"]
		var cw := float(fs) * 0.5
		draw_rect(Rect2(Vector2(float(last["r"]) + 3.0, lp.y - float(fs) * 0.78), Vector2(cw, float(fs) * 0.84)), ink)
