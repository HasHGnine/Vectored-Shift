extends Control


var kind := "plate"
var font: Font = null
var lines := PackedStringArray()
var plate_size := Vector2(210, 52)
var vent_size := Vector2(112, 58)
signal flipped

var text := "":
	set(v):
		text = v
		queue_redraw()
		if kind == "data" and powered:
			_retarget(0.0)
var powered := false

var _shown: Array[int] = [0, 0, 0, 0, 0, 0]
var _wait: Array[float] = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
var _age: Array[float] = [9.0, 9.0, 9.0, 9.0, 9.0, 9.0]
var _dir := 1

const STEEL := Color("3a3830")
const STEEL_DARK := Color("12110e")
const ENGRAVE := Color("8f8a7c")


func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _ready() -> void:
	var sizes := {"plate": plate_size, "vents": vent_size, "hazard": Vector2(210, 9), "data": Vector2(112, 32),
		"tag": Vector2(74, 40)}
	if sizes.has(kind):
		custom_minimum_size = sizes[kind]
	if kind == "data":
		custom_minimum_size = Vector2(150, 46)
	if kind == "hazard":
		clip_contents = true
	set_process(false)


func set_power(on: bool, instant: bool) -> void:
	powered = on
	if kind != "data":
		return
	if instant:
		var tg := _target()
		for k in 6:
			_shown[k] = tg[k]
			_age[k] = 9.0
		queue_redraw()
		set_process(false)
		return
	_dir = 1 if on else -1
	_retarget(0.55 if on else 0.0)


func _target() -> Array[int]:
	var out: Array[int] = [0, 0, 0, 0, 0, 0]
	if powered and text.length() == 6:
		for k in 6:
			out[k] = text.unicode_at(k) - 48
	return out


func _retarget(first: float) -> void:
	if powered:
		_dir = 1
	for k in 6:
		_wait[k] = first + float(k) * 0.12 + randf() * 0.05
	set_process(true)


func _process(delta: float) -> void:
	var tg := _target()
	var busy := false
	var stepped := false
	for k in 6:
		_age[k] += delta
		if _shown[k] == tg[k]:
			continue
		busy = true
		_wait[k] -= delta
		if _wait[k] <= 0.0:
			_shown[k] = posmod(_shown[k] + _dir, 10)
			_wait[k] = 0.05 + randf() * 0.04
			_age[k] = 0.0
			stepped = true
	if stepped:
		flipped.emit()
	queue_redraw()
	if not busy and _age.max() > 0.1:
		set_process(false)


const SCREW_INSET := 2.5
const SCREW_RADIUS := 3.5


func _screw(c: Vector2, r: float, angle: float) -> void:
	draw_circle(c, r, Color("5a574d"))
	draw_arc(c, r, 0.0, TAU, 14, STEEL_DARK, 1.2)
	draw_circle(c + Vector2(-r * 0.25, -r * 0.25), r * 0.55, Color("6c695d"))
	var d := Vector2(cos(angle), sin(angle)) * (r * 0.8)
	draw_line(c - d, c + d, STEEL_DARK, 1.6)


func _draw() -> void:
	var f: Font = font if font != null else ThemeDB.fallback_font
	match kind:
		"screws":
			var o := SCREW_INSET
			var r := SCREW_RADIUS
			_screw(Vector2(-o, -o), r, 0.5)
			_screw(Vector2(size.x + o, -o), r, 2.1)
			_screw(Vector2(-o, size.y + o), r, 1.3)
			_screw(Vector2(size.x + o, size.y + o), r, 0.2)
		"vents":
			var plate := StyleBoxFlat.new()
			plate.bg_color = Color("0c0b09")
			plate.border_color = Color("24231f")
			plate.set_border_width_all(2)
			plate.set_corner_radius_all(8)
			draw_style_box(plate, Rect2(Vector2.ZERO, size))
			var rows := int((size.y - 14.0) / 8.0)
			for i in rows:
				var y := 9.0 + float(i) * 8.0
				draw_rect(Rect2(Vector2(10.0, y), Vector2(size.x - 20.0, 3.5)), Color("030302"))
				draw_line(Vector2(10.0, y + 4.5), Vector2(size.x - 10.0, y + 4.5), Color("2b2924"), 1.0)
		"plate":
			var plate2 := StyleBoxFlat.new()
			plate2.bg_color = Color("24221d")
			plate2.border_color = Color("4a463d")
			plate2.set_border_width_all(2)
			plate2.set_corner_radius_all(4)
			draw_style_box(plate2, Rect2(Vector2.ZERO, size))
			draw_rect(Rect2(Vector2(3, 3), size - Vector2(6, 6)), Color("0b0a08"), false, 1.0)
			_screw(Vector2(9.0, size.y * 0.5), 3.0, 0.9)
			_screw(Vector2(size.x - 9.0, size.y * 0.5), 3.0, 2.4)
			var few := lines.size() <= 2
			var block := float(lines.size()) * (16.0 if few else 13.0)
			var y := size.y * 0.5 - block * 0.5 + 12.0
			for i in lines.size():
				var fs := 12 if (i == 0 or few) else 9
				var tw := f.get_string_size(lines[i], HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
				draw_string(f, Vector2(size.x * 0.5 - tw * 0.5, y), lines[i], HORIZONTAL_ALIGNMENT_LEFT, -1, fs, ENGRAVE)
				y += 16.0 if few else 13.0
		"hazard":
			draw_rect(Rect2(Vector2.ZERO, size), Color("12110e"))
			var x := -size.y
			while x < size.x + size.y:
				draw_colored_polygon(PackedVector2Array([Vector2(x, size.y), Vector2(x + 7.0, size.y), Vector2(x + 7.0 + size.y, 0.0), Vector2(x + size.y, 0.0)]), Color("8a7415"))
				x += 14.0
			draw_rect(Rect2(Vector2.ZERO, size), Color("24231f"), false, 1.0)
		"data":
			var bay := StyleBoxFlat.new()
			bay.bg_color = Color("0c0b09")
			bay.border_color = Color("24231f")
			bay.set_border_width_all(2)
			bay.set_corner_radius_all(4)
			draw_style_box(bay, Rect2(Vector2.ZERO, size))
			draw_string(f, Vector2(8.0, 13.0), "DATE", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, ENGRAVE.darkened(0.2))
			for k in 6:
				var gx := 8.0 + float(k) * 21.0 + float(k >> 1) * 6.0
				var r := Rect2(Vector2(gx, 17.0), Vector2(18.0, 24.0))
				draw_rect(r, Color("d5d1be"))
				var dgt := str(_shown[k])
				var dw := f.get_string_size(dgt, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
				var dp := Vector2(r.position.x + (r.size.x - dw) * 0.5, r.position.y + 18.0)
				draw_string(f, dp, dgt, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("000000"))
				draw_string(f, dp + Vector2(0.4, 0.0), dgt, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("000000"))
				if _age[k] < 0.05:
					draw_rect(Rect2(r.position, Vector2(r.size.x, r.size.y * 0.5)), Color(0, 0, 0, 0.38))
				draw_line(Vector2(r.position.x, r.position.y + 12.0), Vector2(r.position.x + 2.5, r.position.y + 12.0), Color(0, 0, 0, 0.6), 1.0)
				draw_line(Vector2(r.end.x - 2.5, r.position.y + 12.0), Vector2(r.end.x, r.position.y + 12.0), Color(0, 0, 0, 0.6), 1.0)
				draw_rect(r, Color("050403"), false, 1.0)
		"tag":
			draw_rect(Rect2(Vector2.ZERO, size), Color("a9a592"))
			draw_rect(Rect2(Vector2.ZERO, size), Color("4a463d"), false, 2.0)
			var tw2 := f.get_string_size("INSPECTED", HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x
			draw_string(f, Vector2(size.x * 0.5 - tw2 * 0.5, 13.0), "INSPECTED", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("2a2823"))
			var tw3 := f.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
			draw_string(f, Vector2(size.x * 0.5 - tw3 * 0.5, 28.0), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("2a2823"))
			draw_line(Vector2(8.0, 33.0), Vector2(size.x - 8.0, 33.0), Color("2a2823", 0.6), 1.0)
