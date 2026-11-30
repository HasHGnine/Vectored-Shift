class_name BootRoll
extends Control


signal finished
signal tick

var lines: PackedStringArray = []
var font: Font
var ink := Color("ffb000")
var delay := 0.0
var speed := 1.0
var seed_off := 0.0

var _ev: Array = []
var _total := 0.0
var _t := 0.0
var _last_count := 0
var _done := false


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_build()


func _rnd(i: int) -> float:
	return fposmod(sin(float(i) * 12.9898 + seed_off) * 43758.5453, 1.0)


func _build() -> void:
	_ev.clear()
	var t := delay + 0.15
	for i in lines.size():
		var raw := lines[i]
		var extra := 0.0
		var bar := raw.rfind("|")
		if bar >= 0:
			extra = raw.substr(bar + 1).to_float()
			raw = raw.substr(0, bar)
		var e := {"t": t, "kind": "text", "text": raw, "a": 0.0, "b": 0.0}
		if raw.begins_with("mem:"):
			e["kind"] = "mem"
			e["a"] = raw.substr(4).to_float()
			e["b"] = 1.0 / speed
			t += 1.0 / speed
		elif raw.begins_with("dots:"):
			var parts := raw.substr(5).split(":")
			e["kind"] = "dots"
			e["text"] = parts[0]
			e["a"] = float(parts[1].to_int()) if parts.size() > 1 else 10.0
			e["b"] = 0.1 / speed
			t += float(e["a"]) * float(e["b"]) + 0.2 / speed
		else:
			t += (0.05 + 0.17 * _rnd(i)) / speed
		t += extra / speed
		_ev.append(e)
	_total = t + 0.7 / speed


func skip() -> void:
	_t = _total + 1.0


func _process(delta: float) -> void:
	_t += delta
	var now := _t
	var count := 0
	for e: Dictionary in _ev:
		if float(e["t"]) <= now:
			count += 1
	if count != _last_count:
		_last_count = count
		tick.emit()
	queue_redraw()
	if not _done and _t >= _total:
		_done = true
		finished.emit()


func _line_text(e: Dictionary) -> String:
	var dt := _t - float(e["t"])
	match String(e["kind"]):
		"mem":
			var f := clampf(dt / float(e["b"]), 0.0, 1.0)
			var s := "MEMORY TEST  %05dK" % int(f * float(e["a"]))
			return s + ("  OK" if f >= 1.0 else "")
		"dots":
			var n := int(float(e["a"]))
			var k := mini(n, int(dt / float(e["b"])))
			return String(e["text"]) + " " + ".".repeat(k) + ("  OK" if k >= n else "")
	return String(e["text"])


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("050403"))
	if font == null:
		return
	var shown: Array = []
	for e: Dictionary in _ev:
		if float(e["t"]) <= _t:
			shown.append(_line_text(e))
	var fs := 18
	var widest := 1.0
	for e: Dictionary in _ev:
		var probe := String(e["text"])
		if String(e["kind"]) == "mem":
			probe = "MEMORY TEST  00000K  OK"
		elif String(e["kind"]) == "dots":
			probe = String(e["text"]) + " " + ".".repeat(int(float(e["a"]))) + "  OK"
		widest = maxf(widest, font.get_string_size(probe, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x)
	var avail := size.x - 40.0
	if widest > avail:
		fs = maxi(8, int(float(fs) * avail / widest))
		widest *= float(fs) / 18.0
	var lh := float(fs) * 1.3
	var rows := maxi(1, int((size.y - 36.0) / lh))
	var first := maxi(0, shown.size() - rows)
	var block_h := float(mini(rows, _ev.size())) * lh
	var left := maxf(20.0, (size.x - widest) * 0.5)
	var y := (size.y - block_h) * 0.5 + float(fs)
	var ink_dim := Color(ink, 0.9)
	for i in range(first, shown.size()):
		draw_string(font, Vector2(left, y), String(shown[i]), HORIZONTAL_ALIGNMENT_LEFT, -1, fs, ink_dim)
		y += lh
	if not shown.is_empty() and fposmod(_t, 0.8) < 0.45:
		var last_w := font.get_string_size(String(shown[shown.size() - 1]), HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		var cy := y - lh
		draw_rect(Rect2(Vector2(left + 2.0 + last_w, cy - float(fs) * 0.8), Vector2(float(fs) * 0.55, float(fs) * 0.9)), ink)
