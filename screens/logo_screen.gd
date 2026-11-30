extends Control


signal finished

var font: Font = null
var ink := Color("ffb000")
var ink_bright := Color("ffd27a")
var ink_dim := Color("7a5400")
var header := ""
var sections: Array = []
var footer_left := ""
var footer_right := ""
var duration := 4.0

const LOGO := [
	"                          cOOOOOOc",
	"                         cOOOOOOOOc",
	"                        :OOOOOOOOOO:",
	"                       :OOOOOOOOOOOO:",
	"                      .OOOOOOOOOOOOOO.",
	"                      oOOOOOOooOOOOOOo",
	"                     oOOOOOOO..OOOOOOOo",
	"                    cOOOOOOO.  .OOOOOOOc",
	"                   cOOOOOOO:    :OOOOOOOc",
	"                  :OOOOOOO:      :OOOOOOO:",
	"                 .OOOOOOOc        cOOOOOOO.",
	"                 .ccoOOOo          oOOOOOOO.",
	"     .:xXMMMMMMMMXx:. :c            oOOOOOOo .MMMMMXx:.",
	"   :XMMMMMMMMMMMMMMMMMx:            .OOOOOOOo :MMMMMMMMX:",
	" .XMMMMMxx::::::xxXMMMMMMx:      :xX .OOOOOOOc .::xxMMMMMX.",
	".MMMMM:      :ooc:..:XMMMMMX:  :XMMMx :OOOOOOO:      :MMMMM.",
	"XMMMX       :OOOOOOo: .xMMMMMXXMMMMMx  cOOOOOOO:       XMMMX",
	"MMMM:      .OOOOOOOc     :XMMMMMMX:     cOOOOOOO.      :MMMM",
	"MMMM:      OOOOOOOo      :XMMMMMMX:      oOOOOOOO      :MMMM",
	"XMMMX     oOOOOOOO    .xMMMMMXXMMMMMx.    OOOOOOOo     XMMMX",
	".MMMMM:  .ooOOooc. .:XMMMMMX:  :XMMMMMX:. .OOOOOOOc  :MMMMM.",
	" .XMMMMMxx::::::xxXMMMMMMx:      :xMMMMMMX :OOOOOOOc xMMMX.",
	"   :XMMMMMMMMMMMMMMMMMx:            :xMMMMx :OOOOOOO: xX:",
	"     .:xXMMMMMMMMXx:.                  .:xX: cOOOOOOO:",
	"     .cc::                                    oOOOOOOO.",
	"     oOOOOOOo                                  oOOOOOOo",
	"    oOOOOOOO.                                  .OOOOOOOo",
	"   cOOOOOOO.                                    .OOOOOOOc",
	"  :OOOOOOO:                                      :OOOOOOO:",
	"  :OOOOOOc                                        cOOOOOO:"
]

var _t := 0.0
var _done := false


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func skip() -> void:
	_finish()


func _finish() -> void:
	if _done:
		return
	_done = true
	finished.emit()


func _process(delta: float) -> void:
	_t += delta
	modulate.a = clampf((duration - _t) / 0.3, 0.0, 1.0)
	queue_redraw()
	if _t >= duration:
		_finish()


func _draw() -> void:
	var f: Font = font if font != null else ThemeDB.fallback_font
	draw_rect(Rect2(Vector2.ZERO, size), Color("050403"))
	var m := Vector2(size.x * 0.06, size.y * 0.07)
	var area := Rect2(m, size - m * 2.0)

	var cols := 0
	for l in LOGO:
		cols = maxi(cols, l.length())
	var rows := LOGO.size()
	var art_w := area.size.x * 0.38
	var cw := minf(art_w / float(cols), (area.size.y - 34.0) / (float(rows) * 2.0))
	var ch := cw * 2.0
	var fs := maxi(int(ch * 0.95), 6)
	var art_pos := Vector2(area.position.x, area.position.y + (area.size.y - 30.0 - ch * float(rows)) * 0.5)
	var shown_rows := int(_t * 40.0)
	for r in mini(rows, shown_rows):
		var line: String = LOGO[r]
		for c in line.length():
			var g := line[c]
			if g == " ":
				continue
			var bright := g == "M" or g == "X" or g == "x"
			var col := ink_bright if bright else ink
			if g == "." or g == ":":
				col = Color(col, 0.65)
			draw_string(f, Vector2(art_pos.x + float(c) * cw, art_pos.y + float(r) * ch + ch * 0.82), g, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)

	var px := area.position.x + art_w + size.x * 0.04
	var pw := area.end.x - px
	var units := 1.1 + 1.2 + 1.6
	for s in sections:
		units += float((s["lines"] as Array).size()) + 1.1
	var ifs := clampi(int(area.size.y / (units * 1.3)), 9, 18)
	var widest := 1.0
	for s in sections:
		for ln in (s["lines"] as Array):
			widest = maxf(widest, f.get_string_size(String(ln).replace(">", "> "), HORIZONTAL_ALIGNMENT_LEFT, -1, ifs).x)
	if widest > pw - 20.0:
		ifs = maxi(8, int(float(ifs) * (pw - 20.0) / widest))
	var lh := float(ifs) * 1.3
	var y := area.position.y + float(ifs)
	var reveal := int(maxf(0.0, _t - 0.2) * 22.0)
	var n := 0
	if reveal > n:
		draw_string(f, Vector2(px, y), header, HORIZONTAL_ALIGNMENT_LEFT, pw, ifs + 1, ink_bright)
	n += 1
	y += lh * 1.1
	for s in sections:
		var lines: Array = s["lines"]
		var box_h := lh * (float(lines.size()) + 0.7)
		var title := String(s["title"])
		var tw := f.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, ifs).x
		var top := y
		if reveal > n:
			var mid := px + pw * 0.5
			draw_line(Vector2(px, top), Vector2(mid - tw * 0.5 - 8.0, top), ink, 1.0)
			draw_line(Vector2(mid + tw * 0.5 + 8.0, top), Vector2(px + pw, top), ink, 1.0)
			draw_string(f, Vector2(mid - tw * 0.5, top + float(ifs) * 0.35), title, HORIZONTAL_ALIGNMENT_LEFT, -1, ifs, ink_bright)
			draw_line(Vector2(px, top), Vector2(px, top + box_h), ink, 1.0)
			draw_line(Vector2(px + pw, top), Vector2(px + pw, top + box_h), ink, 1.0)
			draw_line(Vector2(px, top + box_h), Vector2(px + pw, top + box_h), ink, 1.0)
		n += 1
		var ly := top + lh * 1.0
		for ln in lines:
			if reveal > n:
				var txt := String(ln)
				var gt := txt.find(">")
				if gt > 0:
					var key := txt.substr(0, gt + 1)
					var kw := f.get_string_size(key + " ", HORIZONTAL_ALIGNMENT_LEFT, -1, ifs).x
					draw_string(f, Vector2(px + 8.0, ly), key, HORIZONTAL_ALIGNMENT_LEFT, -1, ifs, ink_bright)
					draw_string(f, Vector2(px + 8.0 + kw, ly), txt.substr(gt + 1).strip_edges(), HORIZONTAL_ALIGNMENT_LEFT, pw - kw - 12.0, ifs, ink)
				else:
					draw_string(f, Vector2(px + 8.0, ly), txt, HORIZONTAL_ALIGNMENT_LEFT, pw - 12.0, ifs, ink)
			n += 1
			ly += lh
		y = top + box_h + lh * 0.4

	if reveal > n:
		var bs := lh * 0.7
		var nb := int(minf(9.0, pw / bs))
		for k in nb:
			var v := fposmod(sin(float(k * 7 + 13) * 12.9898) * 43758.5453, 1.0)
			var cc := Color.from_hsv(0.085 + 0.045 * v, 0.92, 0.30 + 0.70 * v)
			draw_rect(Rect2(Vector2(px + float(k) * bs, y), Vector2(bs, bs)), cc)

	var fy := area.end.y - float(ifs) * 0.4
	_chip(f, Vector2(area.position.x, fy), footer_left, ifs, false)
	_chip(f, Vector2(area.end.x, fy), footer_right, ifs, true)


func _chip(f: Font, at: Vector2, txt: String, fs: int, right: bool) -> void:
	if txt == "":
		return
	var w := f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x + float(fs) * 2.0
	var h := float(fs) * 1.5
	var x0 := at.x - (w if right else 0.0)
	var sl := h * 0.5
	var pts: PackedVector2Array
	if right:
		pts = PackedVector2Array([Vector2(x0 + sl, at.y - h), Vector2(x0 + w, at.y - h), Vector2(x0 + w, at.y), Vector2(x0, at.y)])
	else:
		pts = PackedVector2Array([Vector2(x0, at.y - h), Vector2(x0 + w, at.y - h), Vector2(x0 + w - sl, at.y), Vector2(x0, at.y)])
	draw_colored_polygon(pts, ink)
	draw_string(f, Vector2(x0 + float(fs) * (1.3 if right else 0.8), at.y - h * 0.27), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color("1b1200"))
