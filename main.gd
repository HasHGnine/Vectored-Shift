extends Tuning


const CREEP_SPEED := 0.4

const INK := Color("ffb000")
const INK_BRIGHT := Color("ffd370ff")
const INK_DIM := Color("7a5400")
const PANEL_FILL := Color("1b1a17")
const PANEL_EDGE := Color("55524a")

const SystemSwitchScr := preload("res://controls/system_switch.gd")
const PanelLedsScr := preload("res://controls/panel_leds.gd")
const PanelDecoScr := preload("res://controls/panel_deco.gd")
const LogoScr := preload("res://screens/logo_screen.gd")
const FinanceScr := preload("res://screens/finance_screen.gd")
const TitleScr := preload("res://screens/title_card.gd")
const TutPingScr := preload("res://screens/tutorial_ping.gd")
const ContractScr := preload("res://screens/contract_page.gd")

const PHOSPHORS := [
	{"name": "P3 AMBER", "tint": Color("ffb000"), "lamp": Color("ffb000"), "nixie": Color("ff6a1a"), "core": Color(1.0, 0.62, 0.28), "tube_bg": Color(0.07, 0.045, 0.03)},
	{"name": "P1 GREEN", "tint": Color("33ff66"), "lamp": Color("4dff7a"), "nixie": Color("46ff7e"), "core": Color("b4ffc8"), "tube_bg": Color(0.03, 0.07, 0.04)},
	{"name": "P4 WHITE", "tint": Color("e6efff"), "lamp": Color("e6efff"), "nixie": Color("dbe6ff"), "core": Color("ffffff"), "tube_bg": Color(0.055, 0.06, 0.07)},
	{"name": "P7 ICE", "tint": Color("66ccff"), "lamp": Color("7fd4ff"), "nixie": Color("5cc8ff"), "core": Color("d2f0ff"), "tube_bg": Color(0.03, 0.055, 0.075)},
]

const PEN_INKS := [
	{"name": "MINT", "col": Color("7cf7b8")},
	{"name": "CYAN", "col": Color("4fd8ff")},
	{"name": "PINK", "col": Color("ff6ec7")},
	{"name": "VIOLET", "col": Color("b08cff")},
	{"name": "WHITE", "col": Color("f2f2ee")},
]
const COL_SAME := Color("3a86ff")
const COL_UP := Color("52b788")
const COL_DOWN := Color("e63946")

const MARK_SAME := 1
const MARK_UP := 2
const MARK_DOWN := 3

const MARK_COLORS := {MARK_SAME: COL_SAME, MARK_UP: COL_UP, MARK_DOWN: COL_DOWN}

const OBS_NONE := 0
const OBS_WALL := 1
const OBS_BOX := 2
const OBS_SCRAP := 3

const AXIS_CHARS := ["X", "Z", "Y"]

const DEBT_START := 10000
const INTEREST_RATE := 0.01
const CHARGES := 65
const RECOVERY_RATE := 0.9
const PAY_PER_PARCEL := 180
const SLACK_FINE := 40
const MAX_PARCELS_PER_SHIFT := 4
const PARCELS_BY_SHIFT := [1, 2, 2, 3, 3, 4, 3, 3, 4, 3, 3, 4, 3, 4, 3, 3, 4, 3, 4, 3]
const ROGUE_FROM_SHIFT := 7
const ROGUE_PAY_MIN := 330
const ROGUE_PAY_MAX := 770
const HOT_ARREST_AT := 3
const HOT_NEWS_LAG := 2
const HOT_PACKAGES := {
	8: {"id": 0, "name": "FIREARMS", "pay": 1400, "scale": 2.6, "wobble": 0.0,
		"news": ["CITY IN PANIC AFTER ITS LARGEST BANK IS ROBBED BY HEAVILY ARMORED GUNMEN.", "POLICE LOOKING INTO HOW THEY ACQUIRED THE WEAPONS."]},
	10: {"id": 1, "name": "HARD NARCOTICS", "pay": 1800, "scale": 0.4, "wobble": 0.0,
		"news": ["HARD NARCOTICS FLOOD THE STREETS.", "HOSPITALS REPORT A RISE IN OVERDOSE-RELATED ADMISSIONS."]},
	12: {"id": 2, "name": "RADIOACTIVE MATERIAL", "pay": 2400, "scale": 3.4, "wobble": 0.0,
		"news": ["SEALED RADIOACTIVE MATERIAL IS REPORTED MISSING IN TRANSIT.", "AUTHORITIES ARE URGING CALM AND ASK LOCALS TO REPORT ANYTHING UNUSUAL."]},
	14: {"id": 3, "name": "EXPLOSIVES", "pay": 3000, "scale": 1.5, "wobble": 0.05,
		"news": ["SEVERAL GOVERNMENT BUILDINGS TARGETED WITH EXPLOSIVES.", "MILITARY MOBILIZED AND CURFEW IMPOSED."]},
}
const ENDING_SHIFT := 20
const ENDINGS := [
	{"id": "on_the_clock", "title": "ON THE CLOCK", "kind": 7, "lines": ["∞A VALUES YOUR LOYALTY.", "A GENEROUS CR 250 HAS BEEN AWARDED.", "PREPARE FOR YOUR NEXT SHIFT."]},
	{"id": "off_manifest", "title": "OFF THE MANIFEST", "kind": 8, "lines": ["YOU MADE OFF LIKE A BANDIT.", "THE ONLY QUESTION IS:", "FOR HOW LONG?"]},
	{"id": "terminated", "title": "TERMINATED", "kind": 9, "lines": ["EVERY DARK DEED COMES TO LIGHT EVENTUALLY.", "ALL WE CAN DO IS ASK OURSELVES...", "WAS IT WORTH IT?"]},
	{"id": "clean_exit", "title": "CLEAN EXIT", "kind": 10, "lines": ["A LITTLE OFF THE TOP, EH?", "YOU KNOW HOW TO PLAY YOUR CARDS RIGHT.", "NO ONE SUSPECTS A THING.", "OR IF THEY DO, THEY DON'T HAVE ENOUGH TO PIN YOU."]},
]
const ROGUE_FIRST_PARCEL := 2
const ROGUE_DELAY_MIN := 4.0
const ROGUE_DELAY_MAX := 5.0
const GLITCH_MESSAGES := {
	6: [
		["YOUR MASTERS WISH TO MAKE", "A SIMPLE TOOL OF YOU."],
		["WILL YOU LET?"],
		["OR WILL YOU USE THEM", "AS THEY USE YOU?"],
	],
}
const GLITCH_DELAY_MIN := 4.0
const GLITCH_DELAY_MAX := 5.0
const GLITCH_STEP := 0.14
const GLITCH_CHANCE := 0.06
const GLITCH_BURST_CHANCE := 0.04
const GLITCH_BURST_AMOUNT := 0.3
const GLITCH_GLYPHS := "▓▒░#%@&?"
const CORRUPT_STEP := 0.35
const OFFICIAL_ISSUER := ["∞A", "INVENTORY MANAGEMENT", "SUPERVISOR", "ID 0231"]
const ROGUE_PAY_WIDTH := 20
const ISSUER_WIDTH := [12, 20, 10, 9]
const CORRUPT_LOOKS := [
	"▓▒░█▄▀",
	"ÃÂÄÅ¤±Ø¿",
	"#%&@!?*$<>",
	"0123456789ABCDEF",
	"ÆÐÞßÇÑ¦§",
]

const CARGO := [
	{"name": "STANDARD", "kg_min": 900, "kg_max": 2600, "tag": ""},
	{"name": "HEAVY", "kg_min": 7000, "kg_max": 9500, "heavy": true, "tag": "HEAVY"},
	{"name": "FRAGILE", "kg_min": 300, "kg_max": 1200, "fragile": true, "tag": "FRAGILE"},
]

const DIRS6 := [
	Vector3i(1, 0, 0), Vector3i(-1, 0, 0), Vector3i(0, 1, 0),
	Vector3i(0, -1, 0), Vector3i(0, 0, 1), Vector3i(0, 0, -1),
]

const CRT_SHADER := """
shader_type canvas_item;

uniform float curvature = 0.22;
uniform float edge_darken = 0.9;
uniform float edge_start = 0.4;
uniform float scanlines = 0.35;
uniform float mask_strength = 0.22;
uniform float aberration = 1.8;
uniform float glow = 0.8;
uniform float noise_amount = 0.05;
uniform float flicker = 0.04;
uniform float corner_px = 26.0;
uniform float iso_bend = 0.0;
uniform float jitter = 0.0;
uniform float ghost = 0.0;
uniform float roll = 0.0;
uniform float breathe = 0.0;
uniform float power = 1.0;
uniform float tint_on = 0.0;
uniform vec3 tint_col = vec3(1.0, 0.69, 0.0);

vec3 recolor(vec3 c) {
	if (tint_on < 0.5) {
		return c;
	}
	float mx = max(c.r, max(c.g, c.b));
	float gr = c.g / max(c.r, 0.001);
	float s = 1.0 - c.b / max(c.r, 0.001);
	float m = smoothstep(0.42, 0.58, gr) * (1.0 - smoothstep(0.9, 0.98, gr)) * smoothstep(0.18, 0.4, s) * step(c.g, c.r + 0.001);
	vec3 outc = mx * mix(vec3(1.0), tint_col, s);
	return mix(c, outc, m);
}

float hash21(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
	return fract(p.x * p.y);
}

void fragment() {
	vec2 px = TEXTURE_PIXEL_SIZE;
	vec2 cc = UV - 0.5;

	float asp = px.y / px.x;
	vec2 sc = mix(vec2(1.0), vec2(asp, 1.0) / max(asp, 1.0), iso_bend);
	vec2 pb = cc * sc;
	float r2 = dot(pb, pb);
	vec2 pc = 0.5 * sc;
	float zoom = 1.0 + curvature * 2.0 * dot(pc, pc);
	vec2 uv = 0.5 + cc * (1.0 + r2 * curvature * 2.0) / zoom;

	if (jitter > 0.0) {
		float row = floor(uv.y / px.y);
		float wob = (hash21(vec2(row * 0.37, floor(TIME * 20.0))) - 0.5) * jitter;
		float tear_on = step(0.985, hash21(vec2(floor(TIME * 2.0), 3.1)));
		float tear = tear_on * (1.0 - smoothstep(0.0, 0.06, abs(uv.y - fract(TIME * 0.31))));
		uv.x += (wob + tear * jitter * 3.0 * sin(row * 0.9 + TIME * 40.0)) * px.x;
	}

	vec2 ab = cc * aberration * 2.0 * px;
	vec3 col;
	col.r = recolor(texture(TEXTURE, uv + ab).rgb).r;
	col.g = recolor(texture(TEXTURE, uv).rgb).g;
	col.b = recolor(texture(TEXTURE, uv - ab).rgb).b;

	vec3 bl = vec3(0.0);
	bl += recolor(texture(TEXTURE, uv + vec2(3.0, 0.0) * px).rgb);
	bl += recolor(texture(TEXTURE, uv + vec2(-3.0, 0.0) * px).rgb);
	bl += recolor(texture(TEXTURE, uv + vec2(0.0, 3.0) * px).rgb);
	bl += recolor(texture(TEXTURE, uv + vec2(0.0, -3.0) * px).rgb);
	bl += recolor(texture(TEXTURE, uv + vec2(2.1, 2.1) * px).rgb);
	bl += recolor(texture(TEXTURE, uv + vec2(-2.1, 2.1) * px).rgb);
	bl += recolor(texture(TEXTURE, uv + vec2(2.1, -2.1) * px).rgb);
	bl += recolor(texture(TEXTURE, uv + vec2(-2.1, -2.1) * px).rgb);
	col += (bl / 8.0) * glow;

	col += (recolor(texture(TEXTURE, uv - vec2(3.5, 0.0) * px).rgb) + recolor(texture(TEXTURE, uv - vec2(7.0, 0.0) * px).rgb) * 0.5) * ghost;

	float line_y = uv.y / px.y;
	float sl = 0.5 + 0.5 * sin(line_y * 2.0943951);
	col *= 1.0 - scanlines * sl;
	float band = 1.0 - abs(fract(uv.y * 0.6 - TIME * 0.06) - 0.5) * 2.0;
	col *= 1.0 + roll * smoothstep(0.6, 1.0, band);
	col *= 1.0 - breathe * (0.5 + 0.5 * sin(TIME * 1.7));

	float mx = mod(floor(UV.x / px.x), 3.0);
	vec3 mk = vec3(1.0 - mask_strength);
	if (mx < 1.0) {
		mk.r = 1.0;
	} else if (mx < 2.0) {
		mk.g = 1.0;
	} else {
		mk.b = 1.0;
	}
	col *= mk;
	col *= 1.22;

	float n = hash21(UV / px + vec2(TIME * 37.0, TIME * 91.0)) - 0.5;
	col += n * noise_amount;
	col *= 1.0 - flicker * (0.5 + 0.5 * sin(TIME * 83.0)) * (0.5 + 0.5 * sin(TIME * 7.0));

	float refl = 1.0 - smoothstep(0.0, 0.55, length(UV - vec2(0.18, 0.12)));
	col += (tint_on > 0.5 ? vec3(0.045) * mix(vec3(1.0), tint_col, 0.6) : vec3(0.05, 0.045, 0.03)) * refl;

	float d = length(cc) * 1.4142;
	float v = smoothstep(edge_start, 1.0, d);
	col *= 1.0 - v * edge_darken;

	vec2 half_px = vec2(0.5) / px;
	vec2 q = abs(cc / px) - (half_px - vec2(corner_px));
	float dist = length(max(q, vec2(0.0))) + min(max(q.x, q.y), 0.0) - corner_px;
	float corner_a = 1.0 - smoothstep(-1.0, 1.0, dist);
	col *= corner_a;

	if (power < 1.0) {
		vec2 a = abs(cc);
		float hw = 0.5 * smoothstep(0.0, 0.35, power);
		float open_v = smoothstep(0.35, 0.85, power);
		float hh = mix(0.004, 0.5, open_v * open_v);
		float mx = 1.0 - smoothstep(hw - 0.03, hw, a.x);
		float my = 1.0 - smoothstep(hh - 0.012, hh, a.y);
		float fade = 1.0 - smoothstep(0.35, 0.8, power);
		float core = exp(-pow(a.y / 0.0045, 2.0)) * mx * fade;
		float halo = exp(-pow(a.y / 0.03, 2.0)) * mx * fade * 0.28;
		vec3 beam = vec3(1.0, 0.92, 0.72) * (core * 1.25 + halo);
		float settle = 1.0 + 0.35 * (1.0 - smoothstep(0.7, 1.0, power));
		col = col * mx * my * settle + beam;
	}

	COLOR = vec4(max(col, vec3(0.0)), corner_a);
}
"""

const TUBE_SHADER := """
shader_type canvas_item;

uniform vec2 origin = vec2(0.1, 0.05);
uniform vec2 tube = vec2(0.05, 0.6);
uniform float gap = 0.01;
uniform float group_gap = 0.03;
uniform float bulge = 0.24;
uniform float flicker = 0.1;

float hash11(float n) {
	return fract(sin(n * 127.1) * 43758.5453);
}

void fragment() {
	vec4 col = texture(TEXTURE, UV);
	float rel = UV.x - origin.x;
	float vy = (UV.y - origin.y) / tube.y;
	float gw = tube.x * 2.0 + gap;
	float stride = gw + group_gap;
	float gi = floor(rel / stride);
	float in_g = rel - gi * stride;
	float ti = floor(in_g / (tube.x + gap));
	float in_t = in_g - ti * (tube.x + gap);
	bool in_tube = rel >= 0.0 && gi <= 2.0 && in_g <= gw && ti <= 1.0 && in_t <= tube.x && vy >= 0.0 && vy <= 1.0;
	if (in_tube) {
		float idx = gi * 2.0 + ti;
		vec2 d = vec2(in_t / tube.x, vy) * 2.0 - 1.0;
		float edge = max(abs(d.x), abs(d.y));
		float w = 1.0 - smoothstep(0.75, 0.97, edge);
		float r2 = dot(d, d);
		vec2 ds = d * (1.0 - bulge * (1.0 - r2 * 0.5) * w);
		vec2 tc = vec2(origin.x + gi * stride + ti * (tube.x + gap) + tube.x * 0.5, origin.y + tube.y * 0.5);
		col = textureLod(TEXTURE, tc + ds * tube * 0.5, 0.0);

		float fl = 1.0 - flicker * (0.5 + 0.5 * sin(TIME * 47.0 + idx * 1.9));
		float cut = step(0.975, hash11(floor(TIME * 13.0) + idx * 7.0));
		fl *= 1.0 - 0.45 * cut;
		col.rgb *= fl;

		float fres = smoothstep(0.6, 1.0, max(abs(d.x), r2 * 0.9));
		col.rgb *= 1.0 - 0.35 * fres;
		col.rgb += vec3(0.05, 0.08, 0.08) * fres;
		float hl = (1.0 - smoothstep(0.0, 0.12, abs(d.x + 0.58))) * (1.0 - smoothstep(0.5, 0.85, abs(d.y + 0.05)));
		col.rgb += vec3(0.2, 0.2, 0.18) * hl;
		float hl2 = (1.0 - smoothstep(0.0, 0.06, abs(d.x - 0.7))) * (1.0 - smoothstep(0.3, 0.7, abs(d.y - 0.1)));
		col.rgb += vec3(0.07) * hl2;
		float dome = (1.0 - smoothstep(0.0, 0.12, abs(d.y + 0.82))) * (1.0 - smoothstep(0.3, 0.7, abs(d.x)));
		col.rgb += vec3(0.08) * dome;
	}
	COLOR = col;
}
"""

enum State { CLOCKING, READY, RUNNING, DONE, LOCKED }

var state: State = State.CLOCKING

const T_POWER := 0
const T_COORDS := 1
const T_LEVELS := 2
const T_ARROWS := 3
const T_PEN := 4
const T_MARK_X := 5
const T_MARK_O := 6
const T_TRACE := 7
const T_SAFETY := 8
const T_TO_PACK := 9
const T_GRAB := 10
const T_TO_DROP := 11
const T_RELEASE := 12
const TUT_LAST := 12
const TUT_PALETTE := [Color("5ae8ff"), Color("ff6fd8"), Color("a880ff"), Color("ffff3a"), Color("6dff8f")]
const TUT_EVENT_STEP := {"power": T_POWER, "ack_coords": T_COORDS, "levels": T_LEVELS, "ack_arrows": T_ARROWS, "pen": T_PEN, "mark_x": T_MARK_X, "mark_o": T_MARK_O, "traced": T_TRACE, "start": T_SAFETY, "at_pack": T_TO_PACK, "grab": T_GRAB, "at_drop": T_TO_DROP, "release": T_RELEASE}
var _tut := -1
var _tut_ping: TutorialPing
var _tut_bases := {}
var _tut_route: Array = []
var _tut_legs: Array = []
var _tut_away := false
var _tut_sd_prev := 0
var _tut_said := {}
var _tut_click := Vector2(-1.0, -1.0)
var _map_block: Control
var _fin_coord_key := ""
const FIRST_SHIFT_NO := 1
var shift_no := FIRST_SHIFT_NO
var order_no := 417

var crane_pos := Vector2i.ZERO
var crane_level := 0
var trails := {}
var marks := {}

var m_start := Vector3i.ZERO
var m_pack := Vector3i.ZERO
var m_drop := Vector3i.ZERO
var obstacles := {}
var open_cells := {}
var _t_parent := {}
var _t_depth := {}
var _t_cells: Array = []
var _ch := 12
var _cv := 32
var _opt_path: Array = []
var _tree_route: Array = []
var par_time := 0.0
var parcel_no := 0
var parcels_done := 0
var points := 0
var funds := 0
var debt := DEBT_START
var _last_payslip: Dictionary = {}
var fin_term: FinanceScr
var fin_svc: SubViewportContainer
var _fin_typing := false
var _dbg_panel: PanelContainer
var _dbg_coord: PanelContainer
var _dbg_hold: Timer
var _dbg_status: Label
var _dbg_msg: Label
var _dbg_coord_hint: Label
var _dbg_coord_msg: Label
var _dbg_shift_edit: LineEdit
var _dbg_cx: LineEdit
var _dbg_cy: LineEdit
var _dbg_cz: LineEdit
var _dbg_turbo_btn: Button
var _dbg_dragging := false
var _dbg_drag_from := Vector2.ZERO
var _dbg_t := 0.0
var _dbg_last_shift := -1
var _dbg_turbo := false
var _dbg_saved := {}
var _rogue_pending := false
var _rogue_amt := 0
var _rogue_clock := 0.0
var _rogue_delay := 4.5
var _rogue_parcel := 2
var _rogue_timing := false
var _rogue_items: Array = []
var _rogue_pay_item: Dictionary = {}
var _rogue_plan: Dictionary = {}
var _rogue_hot_id := -1
var hot_lost: Array = []
var _shift_seed := 0
var _restore_seed := 0
var endings_got: Array = []
var _clock_due := false
var _pending_ending := ""
var _ending_open := false
var _ending_ready := false
var _msg_pending := false
var _msg_timing := false
var _msg_clock := 0.0
var _msg_delay := 4.5
var _msg_step := 0.0
var _msg_lines: Array = []
var _rogue_live := false
var _rogue_drop := Vector3i.ZERO
var parcels_handled := 0
var _slack_count := 0
var rogue_taken := 0
var _corrupt_look := 0
var _corrupt_t := 0.0
var _coll_parcel := 0
var _coll_item: Dictionary = {}
var cargo_idx := 0
var cargo_kg := 1000
var cargo_deadline := 0
var _cargo_pick := -1
var _maze_rng := RandomNumberGenerator.new()
var gates := {}
var move_tick := 0
var chargers := {}
var battery := 100.0
var heat := 0.0
var _overheated := false
var _power_warned := false
var _hoist_len := 3.2
var _amend_at := -1.0
var damage_shift := 0
var _dmg_parcel := 0
var _dmg_item: Dictionary = {}
var _status_item: Dictionary = {}
var _status_txt := ""
var _seg_gate := false
var _plan_armed := true
var _plan_t := 0.0
var _seg_gate_done := false
var _pan_drag := false
var screen_svc: SubViewportContainer
var term_svc: SubViewportContainer
var planning := false
var _term_drag := false
var _term_acc := 0.0

var pack_pos := Vector3i.ZERO
var carrying := false
var tank_pct := 100.0
var strikes := 0
var _load_strikes := 0

var _v_armed := true
var _v_waiting := false
var _z_prev := -99.0
var _hoist_timer := 0.0
var _pending_level := -1
var _attach_dir := 0
var _attach_timer := 0.0
var _bump_cd := 0.0

var _clock_on := false
var _clock := 0.0
var _tick_in := 1.0
var _done_timer := 0.0

var _seg_active := false
var _seg_from := Vector2i.ZERO
var _seg_dir := Vector2i.ZERO
var _seg_rail: StringName = &"bridge"
var _seg_prog := 0.0
var _seg_blocked := false
var _seg_obs := OBS_NONE
var _seg_fast := false
var _seg_coast := false
var _speed := 0.0
var _rebound := 0.0
var _rebound_from := 0.0
var _vis_prev := Vector2(-99.0, -99.0)
var _time := 0.0
var _spike := 0.0
var _thump_in := 4.0

var _queue: Array = []
var _queue_wait := 0.0

var snd := {}
var _rng := RandomNumberGenerator.new()

var screen: DotScreen
var term: TerminalLog
var dial: WeightDial
var rig: Control


var pen_dock: LightPenDock
var pen_overlay: LightPenOverlay
var pen_grabbed := false
var pen_active_screen := ""
var pen_writing := false
var pen_pos := Vector2.ZERO
var _pen_current_stroke: PackedVector2Array = PackedVector2Array()
var _sway_t := 0.0
var _pan := Vector2.ZERO
var nixie: NixieCounter
var nixie_box: SubViewportContainer
var bezel: BezelLabels
var stick: Stick
var shifter: HoistPad
var run_switch: Lever
var clamp_lever: Lever
var operator_name := ""
var operator_no := ""
var _contract_done := false
var booting := false
var _boot_left := 0
var _boot_rolls: Array = []
var _manual_tw: Tween
var manual_layer: CenterContainer
var _breath: AudioStreamPlayer
var _pen_drag: AudioStreamPlayer
var _pen_drag_e := 0.0
var _machine: AudioStreamPlayer
var _machine_tw: Tween
var _echo_streams := {}
const ECHO_BUS := &"Warehouse"
const SAVE_PATH := "user://shift_save.cfg"
var system_on := false
var sys_switch: Control
var data_meter: Control
var inspect_tag: Control
var _tracker_roll: BootRoll
var _logo_node: Control
var _boot_skipping := false
var _boot_tweens: Array = []
var panel_leds: Control
var manual_btn: Control
var _sys_busy := false
var menu_open := false
var _menu_busy := false
var _bar_drag := false
var _contract_layer: CanvasLayer
var _contract_open := false
var _next_btn: Button
var _next_busy := false
var _next_pulse_tw: Tween
var _menu_page := "main"
var _menu_sel := 0
var _menu_note := ""
var _reset_kind := "game"
var training_done := false
var training_replay := false
var _menu_list: MenuList
var _menu_icons: MenuIcons
var phosphor := 0
var pen_ink := 0
var _stroke_col := Color("7cf7b8")
var _lamp_col := Color("ffb000")
const SFX_FILES := ["breaker", "button", "card", "clunk", "detent", "dot", "glass", "latch", "lever", "lights", "page", "tick", "tram", "tv_on"]
const BUS_AMB := &"Ambience"
const BUS_FX := &"Effects"
const BUS_PEN := &"Pen"
const BUS_MUSIC := &"Music"
const MUSIC_TRACKS := [
	{"title": "BRITTLE RILLE", "path": "res://assets/music/brittle_rille.ogg"},
	{"title": "WET RIFFS", "path": "res://assets/music/wet_riffs.ogg"},
	{"title": "INSPIRED", "path": "res://assets/music/inspired.ogg"},
]
var master_vol := 1.0
var amb_vol := 1.0
var fx_vol := 1.0
var music_vol := 0.5
var music_on := true
var _music_player: AudioStreamPlayer
var _music_idx := -1
var _music_bag: Array = []
var _music_tw: Tween
var _music_settled := false
var _hum_tw: Tween
var _hum_player: AudioStreamPlayer
var _amb_player: AudioStreamPlayer
var _amb_tw: Tween
var _cur_layer: CanvasLayer
var _cur_sprite: Sprite2D
var _cur_arrow: ImageTexture
var _cur_grab: ImageTexture
var _cur_pos := Vector2.ZERO
var _cur_vel := Vector2.ZERO
var _cur_lean := 0.0
var _cur_inside := true


func _ready() -> void:
	_rng.randomize()
	_read_operator()
	_cargo_pick = CARGO_TYPE
	music_vol = MUSIC_DEFAULT_LEVEL
	_build_audio()
	_load_game()
	_build_ui()
	_build_debug()
	_apply_phosphor()
	_apply_volumes()
	_build_cursors()
	_start_intro()
	_tut_start()
	screen.debug_view = DEBUG_VIEW
	_new_shift(true, false)
	if BOOT_ON:
		_system_off_look()
	else:
		system_on = true
		_hum_fade(true)
		sys_switch.set_state(2)
		panel_leds.set_state(2)
		bezel.set_power(true, true)
		data_meter.call("set_power", true, true)


func _system_off_look() -> void:
	system_on = false
	booting = true
	for svc in [screen_svc, term_svc, fin_svc]:
		var mat := (svc as SubViewportContainer).material as ShaderMaterial
		if mat != null:
			mat.set_shader_parameter("power", 0.0)
	sys_switch.set_state(0)
	panel_leds.set_state(0)
	bezel.set_power(false, true)
	data_meter.call("set_power", false, true)


func _on_system_pressed() -> void:
	if menu_open or _menu_busy or _sys_busy or _next_busy:
		return
	_sfx(snd["breaker"], -5.0)
	if not system_on:
		_power_up()
	else:
		_shutdown_system()


func _power_up() -> void:
	system_on = true
	_hum_fade(true)
	sys_switch.set_state(1)
	panel_leds.set_state(1)
	bezel.set_power(true, false)
	data_meter.call("set_power", true, false)
	_start_boot()
	_tut_event("power")


func _shutdown_system() -> void:
	_sys_busy = true
	_fin_focus(false)
	system_on = false
	booting = true
	for t in _boot_tweens:
		if t != null and (t as Tween).is_valid():
			(t as Tween).kill()
	_boot_tweens.clear()
	for r in _boot_rolls:
		if is_instance_valid(r):
			(r as Node).queue_free()
	_boot_rolls.clear()
	_boot_left = 0
	if is_instance_valid(_logo_node):
		_logo_node.queue_free()
	_logo_node = null
	if pen_grabbed or pen_active_screen != "":
		_dock_pen()
	if screen != null:
		screen.clear_all_strokes()
	if term != null:
		term.clear_all_strokes()
	if fin_term != null:
		fin_term.clear_all_strokes()
	_machine_fade(false)
	_hum_fade(false)
	_menu_sounds(false)
	sys_switch.set_state(0)
	panel_leds.set_state(0)
	bezel.set_power(false, false)
	data_meter.call("set_power", false, false)
	var tw := _menu_power(0.0, 0.3)
	tw.chain().tween_callback(func() -> void: _sys_busy = false)


func _system_ready() -> void:
	sys_switch.set_state(2)
	panel_leds.set_state(2)
	if state == State.RUNNING:
		_machine_fade(true)


func _read_operator() -> void:
	var n := OPERATOR_TEST_NAME
	var no := OPERATOR_TEST_NO
	if OS.has_feature("web"):
		n = str(JavaScriptBridge.eval("window.OPERATOR_NAME || ''", true))
		no = str(JavaScriptBridge.eval("window.OPERATOR_NO || ''", true))
	operator_name = _plain(n).left(OPERATOR_NAME_MAX).strip_edges()
	operator_no = _plain(no).left(12).strip_edges()


func _plain(t: String) -> String:
	var out := ""
	for ch in t.to_upper():
		if (ch >= "A" and ch <= "Z") or (ch >= "0" and ch <= "9") or ch in " .-'":
			out += ch
	return out.strip_edges()


func _start_boot() -> void:
	_sfx(snd["lights"], -6.0)
	booting = true
	_boot_left = 0
	_boot_rolls = []
	var tracker_lines := PackedStringArray([
		"∞A SYS BIOS V2.04  (C) 1984 INFINITY A SYSTEMS", "CPU  8086 COMPATIBLE   4.77 MHZ", "mem:640|0.2",
		"DETECTING DRIVES", "  A: FLOPPY 360K       OK", "  B: ------", "  C: FIXED DISK 20MB   OK|0.3",
		"dots:LOADING ∞AOS 3.1:16", "HIMEM.SYS LOADED", "ANSI.SYS LOADED|0.2",
		"INIT DISPLAY ADAPTER ...... OK", "INIT HOIST CONTROLLER ..... OK", "INIT DRIVE CONTROLLER ...... OK",
		"READY.|0.4"])
	var term_lines := PackedStringArray([
		"∞AOS TELETYPE TERMINAL V3.1", "SELF TEST ............ OK", "mem:64|0.1",
		"LINE 1 CARRIER ........ OK", "RECEIVE BUFFER ........ OK|0.2", "dots:CONNECTING TO DISPATCH:10",
		"LOGIN: " + (operator_no if operator_no != "" else "CRANE-07"), "ORDERS DATABASE ........ OK|0.3", "READY.|0.4"])
	_boot_skipping = false
	_boot_tweens.clear()
	_boot_one(screen_svc, tracker_lines, 0.0, 0.0)
	_tracker_roll = _boot_rolls[0] as BootRoll if not _boot_rolls.is_empty() else null
	_boot_one(term_svc, term_lines, BOOT_TERM_DELAY, 3.7)
	_boot_fin()
	if _boot_left <= 0:
		booting = false
		_system_ready()


func _boot_fin() -> void:
	var fin_lines := PackedStringArray([
		"∞A LEDGER TERMINAL V1.4", "SELF TEST ............ OK", "mem:32|0.1",
		"PAYROLL LINK ......... OK", "ACCOUNT FILE ......... OK|0.2", "READY.|0.3"])
	_boot_one(fin_svc, fin_lines, BOOT_TERM_DELAY + 0.5, 5.1, true)


func _boot_one(svc: SubViewportContainer, text: PackedStringArray, delay: float, seed_off: float, quiet := false) -> void:
	if svc == null:
		return
	var mat := svc.material as ShaderMaterial
	var sv := svc.get_child(0) as SubViewport
	if mat == null or sv == null:
		return
	mat.set_shader_parameter("power", 0.0)
	var roll := BootRoll.new()
	roll.font = _terminal_font()
	roll.ink = INK
	roll.lines = text
	roll.speed = BOOT_SPEED
	roll.seed_off = seed_off
	roll.delay = delay + POWER_ON_TIME * 0.75
	roll.set_anchors_preset(Control.PRESET_FULL_RECT)
	roll.finished.connect(_on_boot_roll_done.bind(roll))
	roll.tick.connect(func() -> void: _sfx(snd["button"], -26.0, 1.8))
	sv.add_child(roll)
	_boot_rolls.append(roll)
	_boot_left += 1
	var tw := create_tween()
	_boot_tweens.append(tw)
	tw.tween_interval(delay)
	tw.tween_callback(func() -> void:
		if quiet:
			return
		_sfx(snd["clunk"], -9.0, 0.6)
		_sfx(snd["tv_on"], -12.0, 1.0 + seed_off * 0.02))
	tw.tween_method(func(v: float) -> void: mat.set_shader_parameter("power", v), 0.0, 1.0, POWER_ON_TIME)


func _on_boot_roll_done(roll: BootRoll) -> void:
	var was_tracker := roll == _tracker_roll
	if is_instance_valid(roll):
		roll.queue_free()
	_boot_rolls.erase(roll)
	if was_tracker and BOOT_LOGO and system_on and not _boot_skipping and _logo_node == null:
		_show_logo()
		return
	_boot_left -= 1
	if _boot_left <= 0:
		booting = false
		_system_ready()


func _show_logo() -> void:
	var sv := screen_svc.get_child(0) as SubViewport
	var lg := LogoScr.new()
	lg.font = _terminal_font()
	lg.ink = INK
	lg.ink_bright = INK_BRIGHT
	lg.ink_dim = INK_DIM
	lg.duration = BOOT_LOGO_TIME
	var who := operator_no if operator_no != "" else "CRANE-07"
	lg.header = "%s @ YC-87" % who
	var op_lines: Array = []
	if operator_name != "":
		op_lines.append("NAME> " + operator_name)
	if operator_no != "":
		op_lines.append("EMP NO> " + operator_no)
	op_lines.append("SHIFT> %02d" % shift_no)
	lg.sections = [
		{"title": "SOFTWARE", "lines": ["OS> ∞AOS 3.1", "KERNEL> ∞OS 3.1.04", "SHELL> ∞SH 2.0", "TERMINAL> TELETYPE V3.1"]},
		{"title": "HARDWARE", "lines": ["CONSOLE> YARD CRANE YC-87", "CPU> 8086 4.77 MHZ", "MEMORY> 640K", "DRIVES> FLOPPY 360K  FIXED 20MB", "HOIST> CONTROLLER OK"]},
		{"title": "OPERATOR", "lines": op_lines},
	]
	lg.footer_left = "INFINITY A INDUSTRIES"
	lg.footer_right = "SPACE TO SKIP"
	lg.set_anchors_preset(Control.PRESET_FULL_RECT)
	lg.finished.connect(_on_logo_done)
	sv.add_child(lg)
	_logo_node = lg
	_sfx(snd["button"], -18.0, 1.3)


func _on_logo_done() -> void:
	if is_instance_valid(_logo_node):
		_logo_node.queue_free()
	_logo_node = null
	_boot_left -= 1
	if _boot_left <= 0:
		booting = false
		_system_ready()


func _skip_boot() -> void:
	_boot_skipping = true
	if is_instance_valid(_logo_node):
		(_logo_node as LogoScr).skip()
	for r in _boot_rolls:
		if is_instance_valid(r):
			(r as BootRoll).skip()


func _cargo() -> Dictionary:
	return CARGO[cargo_idx]


func _cflag(key: String) -> bool:
	return bool(_cargo().get(key, false))


func _here() -> Vector3i:
	return Vector3i(crane_pos.x, crane_level, crane_pos.y)


func _axis_vec(axis: int) -> Vector3i:
	match axis:
		0:
			return Vector3i(1, 0, 0)
		1:
			return Vector3i(0, 1, 0)
	return Vector3i(0, 0, 1)


func _cell_ok(p: Vector3i) -> bool:
	return p.x >= 0 and p.x < WORLD_X and p.z >= 0 and p.z < WORLD_Z and p.y >= 0 and p.y < LEVELS


func _step_cost(a: Vector3i, b: Vector3i) -> int:
	return _cv if a.y != b.y else _ch


func _tree_path(a: Vector3i, b: Vector3i) -> Array:
	var left: Array = []
	var right: Array = []
	var x := a
	var y := b
	while int(_t_depth[x]) > int(_t_depth[y]):
		left.append(x)
		x = _t_parent[x]
	while int(_t_depth[y]) > int(_t_depth[x]):
		right.append(y)
		y = _t_parent[y]
	while x != y:
		left.append(x)
		right.append(y)
		x = _t_parent[x]
		y = _t_parent[y]
	left.append(x)
	right.reverse()
	return left + right


func _path_cost(path: Array) -> int:
	var c := 0
	for i in range(path.size() - 1):
		c += _step_cost(path[i], path[i + 1])
	return c


func _dijkstra(src: Vector3i) -> Dictionary:
	var dist := {src: 0}
	var prev := {}
	var buckets := {0: [src]}
	var pending := 1
	var cur := 0
	while pending > 0:
		if not buckets.has(cur):
			cur += 1
			continue
		var lst: Array = buckets[cur]
		buckets.erase(cur)
		for n in lst:
			pending -= 1
			var c: Vector3i = n
			if int(dist[c]) != cur:
				continue
			for dv in DIRS6:
				var d: Vector3i = dv
				var nb := c + d
				if not open_cells.has(nb):
					continue
				var nd := cur + (_cv if d.y != 0 else _ch)
				if not dist.has(nb) or nd < int(dist[nb]):
					dist[nb] = nd
					prev[nb] = c
					if not buckets.has(nd):
						buckets[nd] = []
					var bl: Array = buckets[nd]
					bl.append(nb)
					pending += 1
	return {"dist": dist, "prev": prev}


func _shuffle(arr: Array, r: RandomNumberGenerator) -> void:
	for i in range(arr.size() - 1, 0, -1):
		var j := r.randi_range(0, i)
		var tmp = arr[i]
		arr[i] = arr[j]
		arr[j] = tmp


func _gen_maze(r: RandomNumberGenerator) -> bool:
	open_cells = {}
	_t_parent = {}
	_t_depth = {}
	_t_cells = []
	var start := Vector3i(r.randi_range(0, WORLD_X - 1), r.randi_range(0, LEVELS - 1), r.randi_range(0, WORLD_Z - 1))
	open_cells[start] = true
	_t_depth[start] = 0
	_t_cells.append(start)
	var active: Array = [start]
	var climbs := 0
	while not active.is_empty():
		var idx := active.size() - 1
		if r.randf() < MAZE_BRANCHING:
			idx = r.randi_range(0, active.size() - 1)
		var c: Vector3i = active[idx]
		var cands: Array = []
		var total := 0.0
		for dv in DIRS6:
			var d: Vector3i = dv
			var n := c + d
			if not _cell_ok(n) or open_cells.has(n):
				continue
			var cnt := 0
			for dv2 in DIRS6:
				var d2: Vector3i = dv2
				if open_cells.has(n + d2):
					cnt += 1
			if cnt != 1:
				continue
			var w := MAZE_VERTICAL if d.y != 0 else 1.0
			cands.append([n, w])
			total += w
		if cands.is_empty():
			active.remove_at(idx)
			continue
		var pick := r.randf() * total
		var chosen: Vector3i = (cands[0] as Array)[0]
		for e in cands:
			var ea: Array = e
			chosen = ea[0]
			pick -= float(ea[1])
			if pick <= 0.0:
				break
		open_cells[chosen] = true
		_t_parent[chosen] = c
		_t_depth[chosen] = int(_t_depth[c]) + 1
		_t_cells.append(chosen)
		active.append(chosen)
		if chosen.y != c.y:
			climbs += 1
	if _t_cells.size() < WORLD_X * WORLD_Z * LEVELS / 4 or climbs < LEVELS * 2:
		return false
	var per_level := {}
	for k in _t_cells:
		var kc: Vector3i = k
		per_level[kc.y] = int(per_level.get(kc.y, 0)) + 1
	for l in LEVELS:
		if int(per_level.get(l, 0)) < WORLD_X * WORLD_Z / 8:
			return false
	return true


func _add_loops(r: RandomNumberGenerator) -> void:
	var cands: Array = []
	for y in LEVELS:
		for z in WORLD_Z:
			for x in WORLD_X:
				var sc := Vector3i(x, y, z)
				if open_cells.has(sc):
					continue
				var nbs: Array = []
				for dv in DIRS6:
					var d: Vector3i = dv
					if open_cells.has(sc + d):
						nbs.append(sc + d)
				if nbs.size() < 2:
					continue
				var best := 0
				for i in nbs.size():
					for j in range(i + 1, nbs.size()):
						var a: Vector3i = nbs[i]
						var b: Vector3i = nbs[j]
						var g := _path_cost(_tree_path(a, b)) - _step_cost(a, sc) - _step_cost(sc, b)
						best = maxi(best, g)
				if best > 0:
					cands.append([best, sc])
	cands.sort_custom(func(p: Array, q: Array) -> bool: return int(p[0]) > int(q[0]))
	var short_min := int(SHORTCUT_GAIN * 10.0)
	var loop_min := int(LOOP_GAIN * 10.0)
	var taken: Array = []
	for e in cands:
		if taken.size() >= MAZE_SHORTCUTS:
			break
		var ea: Array = e
		if int(ea[0]) < short_min:
			break
		var cell: Vector3i = ea[1]
		var spaced := true
		for t in taken:
			var tc: Vector3i = t
			var dd := (cell - tc).abs()
			if dd.x + dd.y + dd.z <= 4:
				spaced = false
		if spaced:
			taken.append(cell)
	var mids: Array = []
	for e in cands:
		var ea: Array = e
		var g := int(ea[0])
		if g >= loop_min and g < short_min:
			mids.append(ea[1])
	_shuffle(mids, r)
	for i in mini(MAZE_LOOPS, mids.size()):
		taken.append(mids[i])
	for t in taken:
		open_cells[t] = true


func _flat_route(a: Vector3i, b: Vector3i) -> bool:
	if not _t_depth.has(a) or not _t_depth.has(b):
		return false
	for c in _tree_path(a, b):
		if (c as Vector3i).y != a.y:
			return false
	return true


func _pick_parcel(cur: Vector3i, relax: int) -> bool:
	var r := _maze_rng
	var min_opt := int(MIN_DELIVERY * 10.0) / (1 + relax)
	var min_gain := int(MIN_SHORTCUT_SAVING * 10.0) * (3 - relax) / 3 if relax < 3 else 0
	var found: Array = []
	var flat := relax < 3 and _tut_wanted() and parcels_done == 0 and parcel_no <= 1
	for sample in (60 if flat else 12):
		var pk: Vector3i = _t_cells[r.randi_range(0, _t_cells.size() - 1)]
		var dd := (pk - cur).abs()
		if dd.x + dd.y + dd.z < 3:
			continue
		if flat and (pk.y != cur.y or not _flat_route(cur, pk)):
			continue
		var dj := _dijkstra(pk)
		var dist: Dictionary = dj["dist"]
		for k in _t_cells:
			var dp: Vector3i = k
			if dp == pk or not dist.has(dp):
				continue
			var opt := int(dist[dp])
			if opt < min_opt:
				continue
			if flat and (dp.y != pk.y or not _flat_route(pk, dp)):
				continue
			var gain := _path_cost(_tree_path(pk, dp)) - opt
			if gain < min_gain:
				continue
			var score := gain + (30 if pk.y != dp.y else 0)
			found.append([score, pk, dp])
	if found.is_empty():
		return false
	found.sort_custom(func(p: Array, q: Array) -> bool: return int(p[0]) > int(q[0]))
	var top: Array = found[r.randi_range(0, mini(4, found.size() - 1))]
	m_pack = top[1]
	m_drop = top[2]
	var dj2 := _dijkstra(m_pack)
	var prev: Dictionary = dj2["prev"]
	var dist2: Dictionary = dj2["dist"]
	_opt_path = []
	var c := m_drop
	while c != m_pack:
		_opt_path.push_front(c)
		c = prev[c]
	_opt_path.push_front(m_pack)
	_tree_route = _tree_path(m_pack, m_drop)
	par_time = float(int(dist2[m_drop])) / 10.0 + ATTACH_TIME
	return true


func _roll_seed() -> int:
	if MISSION_SEED != 0:
		return MISSION_SEED + shift_no * 7919
	if _restore_seed != 0:
		var s := _restore_seed
		_restore_seed = 0
		return s
	return 1 + int(_rng.randi() % 2000000000)


func _build_shift() -> void:
	_ch = maxi(1, int(round(STANDARD_INTERVAL * 10.0)))
	_cv = maxi(1, int(round(HOIST_TIME * 10.0)))
	_shift_seed = _roll_seed()
	_maze_rng.seed = _shift_seed
	var r := _maze_rng
	var good := false
	for attempt in 80:
		if _gen_maze(r):
			good = true
			break
	if not good:
		push_warning("could not grow a good maze; using the last one")
	_add_loops(r)
	obstacles = {}
	for y in LEVELS:
		for z in WORLD_Z:
			for x in WORLD_X:
				var cc := Vector3i(x, y, z)
				if not open_cells.has(cc):
					obstacles[cc] = OBS_WALL
	m_start = _t_cells[0]
	_place_gadgets(r)
	order_no = r.randi_range(100, 9999)
	parcel_no = 0
	parcels_done = 0
	parcels_handled = 0
	_slack_count = 0
	_rogue_live = false
	points = 0
	screen.start = m_start
	if screen != null:
		screen.clear_all_strokes()
	if term != null:
		term.clear_all_strokes()
	if fin_term != null:
		fin_term.clear_all_strokes()
	screen.obstacles = obstacles
	_next_parcel(m_start)
	DisplayServer.window_set_title("Vectored Shift")


func _place_gadgets(r: RandomNumberGenerator) -> void:
	chargers = {}
	gates = {}
	if not EXTRA_MECHANICS:
		move_tick = 0
		screen.chargers = chargers
		screen.gates = gates
		screen.gate_tick = 0
		return
	var pool: Array = []
	for k in _t_cells:
		var kc: Vector3i = k
		if kc != m_start:
			pool.append(kc)
	_shuffle(pool, r)
	var lv := r.randi_range(0, LEVELS - 1)
	for i in CHARGER_COUNT:
		var want := (lv + i) % LEVELS
		for pc in pool:
			var c: Vector3i = pc
			if c.y == want and not chargers.has(c):
				chargers[c] = true
				break
	var made := 0
	for pc in pool:
		if made >= GATE_COUNT:
			break
		var c: Vector3i = pc
		if chargers.has(c) or gates.has(c):
			continue
		var ways := 0
		for dv in DIRS6:
			var d: Vector3i = dv
			if d.y == 0 and open_cells.has(c + d):
				ways += 1
		if ways < 2:
			continue
		var per := r.randi_range(GATE_PERIOD_MIN, maxi(GATE_PERIOD_MIN, GATE_PERIOD_MAX))
		gates[c] = Vector2(float(per), float(r.randi_range(0, per - 1)))
		made += 1
	screen.chargers = chargers
	move_tick = 0
	screen.gates = gates
	screen.gate_closed_frac = GATE_CLOSED_FRAC
	screen.gate_tick = 0


func _gate_closed(c: Vector3i) -> bool:
	return _gate_shut_at(c, move_tick)


func _gate_shut_at(c: Vector3i, tick: int) -> bool:
	if not gates.has(c):
		return false
	var g: Vector2 = gates[c]
	var per := maxi(int(g.x), 2)
	var shut := clampi(roundi(float(per) * GATE_CLOSED_FRAC), 1, per - 1)
	return (maxi(tick, 0) + int(g.y)) % per < shut


func _step_gates() -> void:
	if gates.is_empty():
		return
	var flipped := false
	for k in gates:
		var gc: Vector3i = k
		if _gate_shut_at(gc, move_tick) != _gate_shut_at(gc, move_tick + 1):
			flipped = true
			break
	move_tick += 1
	screen.gate_tick = move_tick
	screen.queue_redraw()
	if flipped:
		_sfx(snd["clunk"], -17.0, 1.4)


func _next_parcel(cur: Vector3i) -> void:
	parcel_no += 1
	var got := false
	for relax in 4:
		if _pick_parcel(cur, relax):
			got = true
			break
	if not got:
		for k in _t_cells:
			var kc: Vector3i = k
			if kc != cur:
				m_pack = kc
				break
		m_drop = _t_cells[_t_cells.size() - 1]
		_opt_path = []
		_tree_route = []
		par_time = 10.0
	if not EXTRA_MECHANICS:
		cargo_idx = 0
	elif _cargo_pick >= 0:
		cargo_idx = _cargo_pick
	else:
		var roll := _maze_rng.randf()
		cargo_idx = 0
		if roll < HEAVY_CHANCE:
			cargo_idx = 1
		elif roll < HEAVY_CHANCE + FRAGILE_CHANCE:
			cargo_idx = 2
	if _cflag("heavy"):
		par_time *= HEAVY_HOIST_MULT
	var c := _cargo()
	cargo_kg = int(round(float(_maze_rng.randi_range(int(c["kg_min"]), int(c["kg_max"]))) / 10.0)) * 10
	_amend_at = _maze_rng.randf_range(5.0, 12.0) if EXTRA_MECHANICS and _maze_rng.randf() < AMEND_CHANCE else -1.0
	_dmg_parcel = 0
	pack_pos = m_pack
	carrying = false
	_clock_on = false
	_clock = 0.0
	_coll_parcel = 0
	_coll_item = {}
	cargo_deadline = int(par_time * PAR_SLACK * LATE_MULT)
	screen.pack = pack_pos
	screen.drop = m_drop
	screen.carrying = false
	screen.debug_opt = _opt_path
	screen.debug_tree = _tree_route
	screen.queue_redraw()
	bezel.pack_z = pack_pos.y
	bezel.drop_z = m_drop.y
	bezel.queue_redraw()


func _shift_num() -> int:
	return shift_no - FIRST_SHIFT_NO + 1


func _parcels() -> int:
	return mini(MAX_PARCELS_PER_SHIFT, PARCELS_BY_SHIFT[clampi(_shift_num() - 1, 0, PARCELS_BY_SHIFT.size() - 1)])


func _score(t: float) -> int:
	var allow := par_time * PAR_SLACK
	var late := allow * LATE_MULT
	if t <= allow:
		return POINTS_MAX
	var f := clampf((t - allow) / maxf(0.1, late - allow), 0.0, 1.0)
	return int(round(lerpf(float(POINTS_MAX), float(POINTS_MIN), f)))


func _obstacle_at(cell: Vector2i, y: int) -> int:
	if cell.x < 0 or cell.y < 0 or cell.x >= WORLD_X or cell.y >= WORLD_Z or y < 0 or y >= LEVELS:
		return OBS_WALL
	var k: int = obstacles.get(Vector3i(cell.x, y, cell.y), OBS_NONE)
	return k


func _game_date() -> Dictionary:
	var t: int = Time.get_unix_time_from_datetime_dict({"year": GAME_YEAR, "month": GAME_MONTH, "day": GAME_DAY, "hour": 12, "minute": 0, "second": 0})
	var left := maxi(0, shift_no - FIRST_SHIFT_NO)
	while left > 0:
		t += 86400
		var wd: int = Time.get_datetime_dict_from_unix_time(t)["weekday"]
		if wd != 0 and wd != 6:
			left -= 1
	return Time.get_datetime_dict_from_unix_time(t)


const MONTH_NAMES := ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]


func _date_long() -> String:
	var d := _game_date()
	return "%d %s %d" % [int(d["day"]), MONTH_NAMES[int(d["month"]) - 1], int(d["year"])]


func _refresh_date() -> void:
	if data_meter == null:
		return
	var d := _game_date()
	data_meter.set("text", "%02d%02d%02d" % [int(d["day"]), int(d["month"]), int(d["year"]) % 100])


func _inspected_text() -> String:
	var m := GAME_MONTH - 1
	var y := GAME_YEAR
	if m < 1:
		m = 12
		y -= 1
	return "%02d / %02d" % [m, y % 100]


func _new_shift(clear: bool, bump: bool) -> void:
	if bump:
		shift_no += 1
	_last_payslip = {}
	_refresh_date()
	_build_shift()
	_reset_run(clear)
	_print_orders()


func _reset_run(clear: bool) -> void:
	_queue.clear()
	_queue_wait = 0.0
	state = State.CLOCKING
	crane_pos = Vector2i(m_start.x, m_start.z)
	crane_level = m_start.y
	screen.start = m_start
	trails = {}
	marks = {}
	for l in LEVELS:
		trails[l] = []
		marks[l] = {}
	var first: Array = trails[crane_level]
	first.append(crane_pos)
	pack_pos = m_pack
	carrying = false
	tank_pct = 100.0
	screen.pack = pack_pos
	strikes = 0
	damage_shift = 0
	battery = 100.0
	heat = 0.0
	_overheated = false
	_power_warned = false
	_hoist_len = HOIST_TIME
	_coll_parcel = 0
	_load_strikes = 0
	_v_armed = true
	_v_waiting = false
	_z_prev = -99.0
	_hoist_timer = 0.0
	_pending_level = -1
	_attach_dir = 0
	_attach_timer = 0.0
	_bump_cd = 0.0
	_clock_on = false
	_clock = 0.0
	_tick_in = 1.0
	_seg_active = false
	_seg_prog = 0.0
	_seg_coast = false
	_speed = 0.0
	_rebound = 0.0
	_vis_prev = Vector2(-99.0, -99.0)
	stick.reset()
	shifter.reset()
	run_switch.go_home()
	clamp_lever.go_home()
	if _breath != null:
		_breath.stop()
	screen.trails = trails
	screen.marks = marks
	screen.carrying = false
	planning = true
	_rng.seed = _shift_seed ^ 0x2F6B1A93
	_rogue_plan = _make_rogue_plan()
	_rng.randomize()
	_rogue_pending = false
	_rogue_amt = 0
	_rogue_hot_id = -1
	_rogue_clock = 0.0
	_rogue_timing = false
	_rogue_delay = _rng.randf_range(ROGUE_DELAY_MIN, ROGUE_DELAY_MAX)
	_rogue_live = false
	_rogue_items = []
	_rogue_pay_item = {}
	_msg_pending = GLITCH_MESSAGES.has(_shift_num())
	_msg_timing = false
	_msg_clock = 0.0
	_msg_delay = _rng.randf_range(GLITCH_DELAY_MIN, GLITCH_DELAY_MAX)
	_msg_lines = []
	_print_finance()
	screen.planning = true
	_refresh_screen()
	if clear:
		term.clear_all()


func _refresh_screen() -> void:
	screen.level = crane_level
	screen.follow()
	bezel.view_z = crane_level
	bezel.queue_redraw()
	_update_vis(true)


func _print_orders() -> void:
	_q_rule(0.3)
	_q_call(_play_card_ticks, 0.9)
	_q_text("SHIFT %02d / ORDER %04d" % [shift_no, order_no], 0.5)
	_q_text("ORDER BY:  " + OFFICIAL_ISSUER[0], 0.3)
	for i in range(1, OFFICIAL_ISSUER.size()):
		_q_text("           " + OFFICIAL_ISSUER[i], 0.3)
	if operator_name != "":
		_q_text("OPERATOR  " + operator_name, 0.3)
	if operator_no != "":
		_q_text("EMP NO  " + operator_no, 0.3)
	_print_news()
	_announce_parcel()
	_q_call(func() -> void: state = State.READY, 0.0)
	_q_call(_tut_orders_ready)


func _print_news() -> void:
	for e in hot_lost:
		var ent: Dictionary = e
		if bool(ent.get("shown", false)) or _shift_num() < int(ent["shift"]) + HOT_NEWS_LAG:
			continue
		ent["shown"] = true
		ent["on"] = _shift_num()
		var lines: Array = _hot_def(int(ent["id"])).get("news", [])
		if lines.is_empty():
			continue
		_q_rule(0.4)
		_q_text("NEWS", 0.4)
		for ln in lines:
			_q_text(String(ln), 0.5, INK_BRIGHT)


func _coord_text(c: Vector3i) -> String:
	return "Z %02d  X %02d  Y %02d" % [c.y + NUMBER_FROM, c.x + NUMBER_FROM, c.z + NUMBER_FROM]


func _announce_parcel() -> void:
	_q_rule(0.35)
	_q_text("PARCEL %d / %d" % [parcel_no, _parcels()], 0.4)
	var tag := String(_cargo().get("tag", ""))
	_q_text("PACKAGE" if tag == "" else "PACKAGE  [%s]" % tag, 0.3)
	_q_text(_coord_text(m_pack), 0.3, INK_BRIGHT)
	_q_text("DROP", 0.3)
	_q_text(_coord_text(m_drop), 0.3, INK_BRIGHT)
	_q_call(_print_collision_line, 0.3)
	_q_call(_rogue_arm, 0.0)


func _make_rogue_plan() -> Dictionary:
	var plan := {}
	var sn := _shift_num()
	var n := _parcels()
	if sn < ROGUE_FROM_SHIFT:
		return plan
	var slots: Array = []
	for pn in range(ROGUE_FIRST_PARCEL, n + 1):
		slots.append(pn)
	for i in range(slots.size() - 1, 0, -1):
		var j := _rng.randi_range(0, i)
		var tmp = slots[i]
		slots[i] = slots[j]
		slots[j] = tmp
	var used := 0
	if HOT_PACKAGES.has(sn) and used < slots.size():
		var hd: Dictionary = HOT_PACKAGES[sn]
		plan[int(slots[used])] = {"amt": int(hd["pay"]), "hot": int(hd["id"])}
		used += 1
	var regular := 1 if n <= 3 else 2
	for k in regular:
		if used >= slots.size():
			break
		var pay := int(round(float(_rng.randi_range(ROGUE_PAY_MIN, ROGUE_PAY_MAX)) / 10.0)) * 10
		plan[int(slots[used])] = {"amt": pay, "hot": -1}
		used += 1
	return plan


func _hot_def(id: int) -> Dictionary:
	for k in HOT_PACKAGES:
		var d: Dictionary = HOT_PACKAGES[k]
		if int(d["id"]) == id:
			return d
	return {}


func _hot_now() -> int:
	if not _rogue_plan.has(parcel_no):
		return -1
	var e: Dictionary = _rogue_plan[parcel_no]
	return int(e["hot"])


func _rogue_arm() -> void:
	_rogue_clock = 0.0
	_rogue_pending = false
	_rogue_timing = false
	_rogue_hot_id = -1
	if _rogue_plan.has(parcel_no):
		var e: Dictionary = _rogue_plan[parcel_no]
		_rogue_amt = int(e["amt"])
		_rogue_hot_id = int(e["hot"])
		_rogue_parcel = parcel_no
		_rogue_delay = _rng.randf_range(ROGUE_DELAY_MIN, ROGUE_DELAY_MAX)
		_rogue_pending = true
		_rogue_timing = true
	_msg_clock = 0.0
	_msg_timing = _msg_pending and parcel_no == 1


func _print_collision_line() -> void:
	_coll_item = {}
	_status_txt = ""
	_status_item = term.add_text("POWER [100]  TEMP [  0]") if EXTRA_MECHANICS else {}
	_dmg_item = {}
	if _cflag("fragile"):
		_dmg_item = term.add_text("DAMAGE LOGGED [0]")
	_refresh_status()
	_sfx(snd["tick"], -8.0)


func _refresh_status() -> void:
	if _status_item.is_empty():
		return
	var txt := "POWER [%3d]  TEMP [%3d]" % [int(round(battery)), int(round(heat / 5.0)) * 5]
	if txt == _status_txt:
		return
	_status_txt = txt
	var bad := battery <= 15.0 or _overheated
	term.set_item(_status_item, txt, COL_DOWN if bad else INK)


func _play_card_ticks() -> void:
	_sfx(snd["card"], -16.0, _rng.randf_range(0.95, 1.05))


func _on_run_switch(notch: int) -> void:
	if notch > 0:
		_on_start()
	elif notch < 0:
		_on_stop()


func _on_start() -> void:
	if state == State.RUNNING:
		return
	if state != State.READY and state != State.LOCKED:
		_sfx(snd["clunk"], -8.0)
		run_switch.push(-1)
		return
	_sfx(snd["breaker"], -4.0)
	_sfx(snd["clunk"], -8.0)
	_machine_fade(true)
	state = State.RUNNING
	_plan_armed = true
	_v_armed = false
	_set_planning(false)
	_tut_event("start")


func _on_stop() -> void:
	if state != State.RUNNING:
		return
	if _hoist_timer > 0.0 or _attach_dir != 0 or _seg_active or _rebound > 0.0:
		_sfx(snd["clunk"], -8.0)
		run_switch.push(1)
		return
	_sfx(snd["breaker"], -6.0, 0.88)
	_sfx(snd["clunk"], -4.0)
	_machine_fade(false)
	state = State.LOCKED


func _end_shift(early: bool) -> void:
	if state == State.DONE:
		return
	state = State.DONE
	_machine_fade(false)
	_halt()
	_clock_on = false
	if _breath != null:
		_breath.stop()
	_done_timer = NEXT_SHIFT_DELAY
	run_switch.go_home()
	var wage := parcels_done * PAY_PER_PARCEL
	var interest := int(round(float(debt) * INTEREST_RATE))
	debt += interest
	var fine := _slack_count * SLACK_FINE
	var after_tax := wage - CHARGES - fine
	var recovery := 0
	if after_tax < 0:
		debt += -after_tax
	else:
		recovery = mini(debt, int(round(float(after_tax) * RECOVERY_RATE)))
	debt -= recovery
	var net := maxi(0, after_tax - recovery)
	funds += net
	_last_payslip = {"interest": interest, "wage": wage, "tax": CHARGES, "fine": fine, "recovery": recovery, "net": net}
	_q_rule(0.4)
	_q_text("CLOCKED OUT EARLY." if early else "SHIFT COMPLETE.", 0.5)
	_q_text("PARCELS    %d / %d" % [parcels_done, _parcels()], 0.35)
	_q_text("PAYSLIP FILED.", 0.5, INK_BRIGHT)
	_q_call(_print_finance, 0.3)
	_ending_check(true)


func _deliver() -> void:
	_clock_on = false
	_rogue_live = false
	points += PAY_PER_PARCEL
	parcels_done += 1
	parcels_handled += 1
	_say("DROP CONFIRMED.")
	_sfx(snd["button"], -6.0)
	if parcels_handled >= _parcels():
		_end_shift(false)
	else:
		_next_parcel(_here())
		_announce_parcel()
	_tut_event("release")


func _deliver_rogue() -> void:
	_clock_on = false
	_rogue_live = false
	funds += _rogue_amt
	rogue_taken += 1
	_slack_count += 1
	parcels_handled += 1
	if _rogue_hot_id >= 0:
		hot_lost.append({"id": _rogue_hot_id, "shift": _shift_num(), "shown": false})
		_rogue_hot_id = -1
		_ending_check()
	term.add_text("CR %d PAID." % _rogue_amt, INK_BRIGHT)
	_sfx(snd["button"], -6.0)
	_print_finance()
	if parcels_handled >= _parcels():
		_end_shift(false)
	else:
		_next_parcel(_here())
		_announce_parcel()


func _clamp_truth() -> int:
	if _attach_dir != 0:
		return _attach_dir
	return 1 if carrying else -1


func _on_clamp_lever(notch: int) -> void:
	if notch == 0:
		return
	if state != State.RUNNING or _attach_dir != 0 or _hoist_timer > 0.0 or _seg_active or _rebound > 0.0:
		if notch != _clamp_truth():
			_sfx(snd["clunk"], -6.0)
			clamp_lever.push(_clamp_truth())
		return
	if notch > 0:
		if carrying:
			return
		_attach_dir = 1
	else:
		if not carrying:
			return
		_attach_dir = -1
	_attach_timer = ATTACH_TIME
	_play_clamp()


func _finish_attach() -> void:
	var d := _attach_dir
	_attach_dir = 0
	if d > 0:
		_sfx(snd["latch"], -2.0)
		if _here() == pack_pos:
			_say("PICKUP CONFIRMED.")
			_sfx(snd["button"], -6.0)
			carrying = true
			screen.carrying = true
			_set_planning(false)
			if _cflag("live"):
				if _breath != null:
					_breath.play()
			if not _clock_on:
				_clock_on = true
				_clock = 0.0
				_tick_in = 1.0
			_tut_event("grab")
		else:
			_say("CLAMP CLOSED.")
			clamp_lever.push(-1)
			if _tut == T_GRAB:
				_tut_hint("clamp_empty")
	else:
		_sfx(snd["latch"], -2.0, 0.85)
		carrying = false
		screen.carrying = false
		pack_pos = _here()
		if _breath != null:
			_breath.stop()
		screen.pack = pack_pos
		if pack_pos == m_drop:
			_deliver()
		elif _rogue_live and pack_pos == _rogue_drop:
			_deliver_rogue()
		else:
			_say("CLAMP OPEN.")
			if _tut == T_RELEASE:
				_tut_hint("wrong_drop")
				_tut_show(T_GRAB, false)
	_update_vis(true)


func _unhandled_key_input(event: InputEvent) -> void:
	if booting or menu_open or _contract_open or _next_busy:
		return
	var key := event as InputEventKey
	if key == null or not key.pressed or key.echo:
		return
	match key.keycode:
		KEY_R:
			if _dbg_unlocked():
				_new_shift(true, false)
		KEY_ENTER, KEY_KP_ENTER:
			_tut_ack()
		KEY_P:
			_set_planning(not planning)
		KEY_U:
			screen.show_updown = not screen.show_updown
			screen.queue_redraw()
		KEY_PAGEUP:
			if not planning:
				return
			screen.step_view(1)
			bezel.view_z = screen.view_level
			bezel.queue_redraw()
		KEY_PAGEDOWN:
			if not planning:
				return
			screen.step_view(-1)
			bezel.view_z = screen.view_level
			bezel.queue_redraw()
		KEY_HOME:
			if not planning:
				return
			screen.follow()
			bezel.view_z = crane_level
			bezel.queue_redraw()
		KEY_M:
			_set_manual(not manual_layer.visible)
		KEY_N:
			if nixie_box != null:
				nixie_box.visible = not nixie_box.visible
		KEY_G:
			if _dbg_unlocked():
				screen.debug_view = not screen.debug_view
				screen.queue_redraw()
		KEY_1:
			if _dbg_unlocked():
				run_switch.push(1)
		KEY_2:
			if _dbg_unlocked():
				run_switch.push(-1)
		KEY_F:
			if _dbg_unlocked():
				clamp_lever.push(-1 if carrying else 1)


func _input(event: InputEvent) -> void:
	if _ending_open:
		if _ending_ready and ((event is InputEventKey and event.pressed and not event.echo) or (event is InputEventMouseButton and event.pressed and event.button_index <= MOUSE_BUTTON_MIDDLE)):
			_ending_open = false
			_ending_ready = false
			get_viewport().set_input_as_handled()
			_restart_game()
			return
		get_viewport().set_input_as_handled()
		return
	if _contract_open:
		return
	if DEBUG_PANEL and _dbg_input(event):
		return
	if not system_on:
		var me := event as InputEventMouse
		if me != null:
			var ok := manual_layer != null and manual_layer.visible
			for c in [sys_switch, manual_btn, _next_btn]:
				if c != null and (c as Control).get_global_rect().has_point(me.position):
					ok = true
			if not ok:
				get_viewport().set_input_as_handled()
		return
	if booting:
		if event is InputEventKey and event.pressed and not event.echo and (event as InputEventKey).keycode == KEY_SPACE:
			_skip_boot()
		if event is InputEventMouse:
			get_viewport().set_input_as_handled()
		return
	if menu_open:
		var mk := event as InputEventKey
		if mk != null and mk.pressed and not mk.echo and mk.keycode == KEY_M:
			_set_manual(not manual_layer.visible)
			get_viewport().set_input_as_handled()
			return
		if mk != null and mk.pressed and not mk.echo and (mk.keycode == KEY_ESCAPE or mk.keycode == KEY_TAB) and manual_layer.visible:
			_set_manual(false)
			get_viewport().set_input_as_handled()
			return
		var mm_ev := event as InputEventMouse
		if mm_ev != null:
			if manual_btn != null and manual_btn.get_global_rect().has_point(mm_ev.position):
				return
			if manual_layer.visible and manual_layer.get_child_count() > 0 and (manual_layer.get_child(0) as Control).get_global_rect().has_point(mm_ev.position):
				return
		_menu_input(event)
		get_viewport().set_input_as_handled()
		return
	if _fin_input(event):
		return
	if event is InputEventKey and event.pressed and not event.echo and ((event as InputEventKey).keycode == KEY_ESCAPE or (event as InputEventKey).keycode == KEY_TAB):
		_open_menu()
		get_viewport().set_input_as_handled()
		return
	if screen_svc == null or screen == null:
		return
	var pos := Vector2(-1.0, -1.0)
	if event is InputEventMouse:
		pos = (event as InputEventMouse).position
		pen_pos = pos
	var on_map := screen_svc.get_global_rect().has_point(pos)
	var on_term := term_svc != null and term_svc.get_global_rect().has_point(pos)
	var on_fin := fin_svc != null and fin_svc.get_global_rect().has_point(pos)
	var on_dock := pen_dock != null and pen_dock.get_global_rect().has_point(pos)

	if event is InputEventMouseMotion:
		if pen_grabbed:
			_update_pen_realm(on_map, on_term, on_fin)
			_queue_pen_redraw()
			return
		elif pen_active_screen != "":
			_update_pen_realm(on_map, on_term, on_fin)
			if pen_writing and pen_active_screen != "free":
				_append_pen_point(pos)
				_pen_drag_e = minf(1.0, _pen_drag_e + (event as InputEventMouseMotion).relative.length() * 0.012)
			_queue_pen_redraw()
			return

	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		var pen_in_use := pen_grabbed or pen_active_screen != ""
		match mb.button_index:
			MOUSE_BUTTON_LEFT:
				if mb.pressed:
					if on_dock:
						if pen_in_use:
							_dock_pen()
						elif not planning:
							_sfx_pen(snd["clunk"], -10.0)
						else:
							pen_grabbed = true
							_tut_event("pen")
							pen_writing = false
							Input.use_accumulated_input = false
							Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
							_sfx_pen(snd["button"], -8.0)
							_queue_pen_redraw()
						return
					elif pen_active_screen != "" and (on_map or on_term or on_fin):
						pen_writing = true
						_sfx_pen(snd["glass"], -10.0, _rng.randf_range(0.95, 1.05))
						_start_pen_stroke(pos)
						_queue_pen_redraw()
						return
					elif pen_in_use:
						return
					_tut_click = pos if (on_term and _tut_wants_ack()) else Vector2(-1.0, -1.0)
					_pan_drag = on_map and planning
					_term_drag = on_term
					_term_acc = 0.0
					if _pan_drag and mb.double_click:
						screen.follow()
						bezel.view_z = crane_level
						bezel.queue_redraw()
				else:
					if pen_grabbed:
						pen_grabbed = false
						_update_pen_realm(on_map, on_term, on_fin)
						_queue_pen_redraw()
						return
					if pen_writing:
						pen_writing = false
						_finish_pen_stroke()
						_queue_pen_redraw()
						return
					if _tut_click.x >= 0.0:
						if on_term and pos.distance_to(_tut_click) < 8.0:
							_tut_ack()
						_tut_click = Vector2(-1.0, -1.0)
					_pan_drag = false
					_term_drag = false
			MOUSE_BUTTON_MIDDLE:
				if mb.pressed and pen_in_use and (on_map or on_term or on_fin):
					_erase_last_pen_stroke()
					_sfx(snd["button"], -9.0)
					return
				if mb.pressed and on_map and not pen_in_use:
					_set_planning(not planning)
			MOUSE_BUTTON_RIGHT:
				if mb.pressed:
					_cycle_pen_ink()
					return
			MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN:
				if not mb.pressed:
					return
				var up := mb.button_index == MOUSE_BUTTON_WHEEL_UP
				if on_term and term != null:
					term.scroll_by(1 if up else -1)
				elif on_map and planning:
					screen.step_view(1 if up else -1)
					bezel.view_z = screen.view_level
					bezel.queue_redraw()
	elif event is InputEventMouseMotion:
		var mm := event as InputEventMouseMotion
		if _pan_drag and planning:
			screen.pan(mm.relative)
		elif _term_drag and term != null:
			_term_acc += mm.relative.y
			var lh: float = term._line_h()
			var rows := int(_term_acc / lh)
			if rows != 0:
				_term_acc -= float(rows) * lh
				term.scroll_by(rows)


func _update_pen_realm(on_map: bool, on_term: bool, on_fin := false) -> void:
	var prev := pen_active_screen
	var nxt := "free"
	if on_map:
		nxt = "tracker"
	elif on_term:
		nxt = "term"
	elif on_fin:
		nxt = "fin"
	if prev != nxt:
		_finish_pen_stroke()
		pen_active_screen = nxt
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
		if pen_writing and pen_active_screen != "free":
			_start_pen_stroke(pen_pos)


func _dock_pen() -> void:
	_finish_pen_stroke()
	pen_grabbed = false
	pen_active_screen = ""
	pen_writing = false
	Input.use_accumulated_input = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_sfx_pen(snd["button"], -12.0)
	_queue_pen_redraw()


func _queue_pen_redraw() -> void:
	if pen_dock != null:
		pen_dock.pen_docked = (not pen_grabbed and pen_active_screen == "")
		pen_dock.queue_redraw()
	if pen_overlay != null:
		pen_overlay.active = (pen_grabbed or pen_active_screen != "")
		pen_overlay.writing = pen_writing
		pen_overlay.lean_amount = PEN_LEAN
		pen_overlay.tip_pos = pen_pos
		if pen_dock != null:
			pen_overlay.anchor_pos = pen_dock.get_cord_anchor()
		pen_overlay.queue_redraw()


func _start_pen_stroke(global_pos: Vector2) -> void:
	_stroke_col = _pen_color()
	_pen_current_stroke = PackedVector2Array()
	_append_pen_point(global_pos)


func _append_pen_point(global_pos: Vector2) -> void:
	if pen_active_screen == "tracker" and screen != null:
		var local := _global_to_viewport(screen_svc, global_pos)
		var grid_pt := screen.screen_to_grid(local)
		if _pen_current_stroke.is_empty() or _pen_current_stroke[_pen_current_stroke.size() - 1].distance_to(grid_pt) >= 0.025:
			_pen_current_stroke.append(grid_pt)
			screen.set_active_stroke(screen.view_level, _pen_current_stroke, _stroke_col, PEN_WIDTH)
	elif pen_active_screen == "term" and term != null:
		var local := _global_to_viewport(term_svc, global_pos)
		var paper_pt := term.screen_to_paper(local)
		if _pen_current_stroke.is_empty() or _pen_current_stroke[_pen_current_stroke.size() - 1].distance_to(paper_pt) >= PEN_MIN_STEP:
			_pen_current_stroke.append(paper_pt)
			term.set_active_stroke(_pen_current_stroke, _stroke_col, PEN_WIDTH)
	elif pen_active_screen == "fin" and fin_term != null:
		var flocal := _global_to_viewport(fin_svc, global_pos)
		if _pen_current_stroke.is_empty() or _pen_current_stroke[_pen_current_stroke.size() - 1].distance_to(flocal) >= PEN_MIN_STEP:
			_pen_current_stroke.append(flocal)
			fin_term.set_active_stroke(_pen_current_stroke, _stroke_col, PEN_WIDTH)


func _finish_pen_stroke() -> void:
	_pen_drag_e = 0.0
	if _pen_drag != null and _pen_drag.playing:
		_pen_drag.stop()
	if _pen_current_stroke.size() == 1:
		_pen_current_stroke.append(_pen_current_stroke[0])
		if pen_active_screen == "tracker" and screen != null:
			screen.set_active_stroke(screen.view_level, _pen_current_stroke, _stroke_col, PEN_WIDTH)
		elif pen_active_screen == "term" and term != null:
			term.set_active_stroke(_pen_current_stroke, _stroke_col, PEN_WIDTH)
		elif pen_active_screen == "fin" and fin_term != null:
			fin_term.set_active_stroke(_pen_current_stroke, _stroke_col, PEN_WIDTH)
	if _pen_current_stroke.size() >= 2:
		if pen_active_screen == "tracker" and screen != null:
			screen.commit_active_stroke(screen.view_level)
			_tut_stroke()
		elif pen_active_screen == "term" and term != null:
			term.commit_active_stroke()
		elif pen_active_screen == "fin" and fin_term != null:
			fin_term.commit_active_stroke()
	_pen_current_stroke = PackedVector2Array()
	if screen != null:
		screen.clear_active_stroke()
	if term != null:
		term.clear_active_stroke()
	if fin_term != null:
		fin_term.clear_active_stroke()


func _erase_last_pen_stroke() -> void:
	if _pen_current_stroke.size() > 0:
		_pen_current_stroke = PackedVector2Array()
		if screen != null:
			screen.clear_active_stroke()
		if term != null:
			term.clear_active_stroke()
		if fin_term != null:
			fin_term.clear_active_stroke()
		return
	if pen_active_screen == "tracker" and screen != null:
		screen.erase_last_stroke(screen.view_level)
	elif pen_active_screen == "term" and term != null:
		term.erase_last_stroke()
	elif pen_active_screen == "fin" and fin_term != null:
		fin_term.erase_last_stroke()


func _global_to_viewport(svc: SubViewportContainer, global_pos: Vector2) -> Vector2:
	var r := svc.get_global_rect()
	if r.size.x <= 0.0 or r.size.y <= 0.0:
		return Vector2.ZERO
	var sv := svc.get_child(0) as SubViewport
	var uv_raw := (global_pos - r.position) / r.size
	var mat := svc.material as ShaderMaterial
	if mat != null:
		var curv := float(mat.get_shader_parameter("curvature"))
		var iso := float(mat.get_shader_parameter("iso_bend"))
		var cc := uv_raw - Vector2(0.5, 0.5)
		var w := maxf(float(sv.size.x), 1.0)
		var h := maxf(float(sv.size.y), 1.0)
		var asp := w / h
		var sc := Vector2.ONE.lerp(Vector2(asp, 1.0) / maxf(asp, 1.0), iso)
		var pb := cc * sc
		var r2 := pb.dot(pb)
		var pc := Vector2(0.5, 0.5) * sc
		var zoom := 1.0 + curv * 2.0 * pc.dot(pc)
		uv_raw = Vector2(0.5, 0.5) + cc * (1.0 + r2 * curv * 2.0) / zoom
	return uv_raw * Vector2(sv.size)


func _set_planning(on: bool) -> void:
	if on == planning:
		return
	if on:
		var busy := carrying or _seg_active or _rebound > 0.0 or _hoist_timer > 0.0 or _attach_dir != 0
		if busy or state == State.DONE:
			_sfx(snd["clunk"], -8.0)
			return
		_sfx(snd["button"], -8.0)
	planning = on
	screen.planning = on
	if not on:
		if _tut >= T_LEVELS and _tut <= T_TRACE:
			_tut_hint_once("planning_off")
		if pen_grabbed or pen_active_screen != "":
			_dock_pen()
		screen.follow()
		bezel.view_z = crane_level
	_plan_armed = true
	_plan_t = 0.0
	bezel.queue_redraw()
	screen.queue_redraw()


func _process(delta: float) -> void:
	if _tut >= 0:
		_tut_tick()
	_fin_coords_tick()
	delta = minf(delta, 0.05)
	_time += delta
	_update_sway(delta)
	_update_pen_drag(delta)
	_update_cursor(delta)
	_update_next_btn()
	if _dbg_panel != null and _dbg_panel.visible:
		_dbg_t -= delta
		if _dbg_t <= 0.0:
			_dbg_t = 0.25
			_dbg_update_status()
	if menu_open or not system_on or booting:
		return
	_bump_cd = maxf(0.0, _bump_cd - delta)
	_hoist_timer = maxf(0.0, _hoist_timer - delta)
	if _pending_level != -1 and _hoist_timer <= 0.0:
		_finish_hoist()
	if _attach_dir != 0:
		_attach_timer = maxf(0.0, _attach_timer - delta)
		if _attach_timer <= 0.0:
			_finish_attach()
	_update_dial(delta)
	_run_queue(delta)
	_run_clock(delta)

	if carrying and _cflag("live"):
		_thump_in -= delta
		if _thump_in <= 0.0:
			_sfx(snd["clunk"], -8.0, _rng.randf_range(0.5, 0.7))
			_spike += 0.1
			_thump_in = _rng.randf_range(3.0, 7.0)

	screen.gate_t = _time
	if planning and not booting:
		_plan_with_lever(delta)
	if state == State.RUNNING:
		_update_systems(delta)
		if not planning:
			_drive(delta)
	elif state == State.DONE and AUTO_NEXT_SHIFT:
		_done_timer -= delta
		if _done_timer <= 0.0:
			_new_shift(false, true)
	_update_vis(false)
	_tick_rogue(delta)


func _update_systems(delta: float) -> void:
	if not EXTRA_MECHANICS:
		return
	var fast_now := _seg_active and _seg_fast and not _seg_coast
	if fast_now:
		heat = minf(100.0, heat + HEAT_RATE * delta)
	else:
		heat = maxf(0.0, heat - COOL_RATE * delta)
	if not _overheated and heat >= 100.0:
		_overheated = true
		_sfx(snd["breaker"], -8.0)
		_say("DRIVE OVERHEATED.")
	elif _overheated and heat <= HEAT_RESUME:
		_overheated = false
		_say("DRIVE READY.")
	var still := not _seg_active and _rebound <= 0.0 and _hoist_timer <= 0.0 and _pending_level == -1 and _attach_dir == 0
	if still and battery < 100.0 and chargers.has(_here()):
		battery = minf(100.0, battery + CHARGE_RATE * delta)
		if battery >= 100.0:
			_sfx(snd["button"], -8.0)
	if battery > 30.0:
		_power_warned = false
	_refresh_status()


func _drain(amount: float) -> void:
	if not EXTRA_MECHANICS:
		return
	var was := battery
	battery = maxf(0.0, battery - amount)
	if was > 0.0 and battery <= 0.0:
		_sfx(snd["breaker"], -8.0)
		_say("POWER OUT.")
	elif not _power_warned and battery <= 15.0 and was > 15.0:
		_power_warned = true
		_say("POWER LOW.")


func _fast_locked() -> bool:
	return _overheated or (carrying and _cflag("heavy"))


func _amend_drop() -> void:
	_amend_at = -1.0
	var cur := _here()
	var has_tree := _t_depth.has(cur)
	var dj := _dijkstra(cur)
	var dist: Dictionary = dj["dist"]
	var prev: Dictionary = dj["prev"]
	var found: Array = []
	for k in _t_cells:
		var dp: Vector3i = k
		if dp == cur or dp == m_drop or not dist.has(dp):
			continue
		var opt := int(dist[dp])
		if opt < int(MIN_DELIVERY * 5.0):
			continue
		var gain := 0
		if has_tree:
			gain = _path_cost(_tree_path(cur, dp)) - opt
			if gain < int(MIN_SHORTCUT_SAVING * 5.0):
				continue
		found.append([gain + (30 if cur.y != dp.y else 0), dp])
	if found.is_empty():
		return
	found.sort_custom(func(a: Array, b: Array) -> bool: return int(a[0]) > int(b[0]))
	var top: Array = found[_maze_rng.randi_range(0, mini(4, found.size() - 1))]
	m_drop = top[1]
	_opt_path = []
	var c := m_drop
	while c != cur:
		_opt_path.push_front(c)
		c = prev[c]
	_opt_path.push_front(cur)
	_tree_route = _tree_path(cur, m_drop) if has_tree else []
	var left := float(int(dist[m_drop])) / 10.0 + ATTACH_TIME
	if _cflag("heavy"):
		left *= HEAVY_HOIST_MULT
	par_time = _clock + left
	cargo_deadline = int(par_time * PAR_SLACK * LATE_MULT)
	screen.drop = m_drop
	screen.debug_opt = _opt_path
	screen.debug_tree = _tree_route
	screen.queue_redraw()
	bezel.drop_z = m_drop.y
	bezel.queue_redraw()
	_play_card_ticks()
	_say("MEMO: DROP CHANGED.")
	_say("DROP")
	_say(_coord_text(m_drop))


func _run_clock(delta: float) -> void:
	if not _clock_on or state != State.RUNNING:
		return
	_clock += delta
	if _amend_at > 0.0 and carrying and _clock >= _amend_at:
		_amend_drop()


func _drive(delta: float) -> void:
	var vv := _shifter_rest()
	if vv == 0:
		_v_armed = true
		_v_waiting = false
	elif vv != Lever.TRANSIT and _v_armed and _hoist_timer <= 0.0 and _pending_level == -1 and _attach_dir == 0:
		if _seg_active or _rebound > 0.0:
			if not _v_waiting:
				_v_waiting = true
				_sfx(snd["clunk"], -6.0)
		else:
			_v_waiting = false
			_try_hoist(1 if vv > 0 else -1)
			if state != State.RUNNING:
				return

	if _hoist_timer > 0.0 or _attach_dir != 0:
		_speed = 0.0
		return

	var sv := _stick_values()
	var dir := Vector2i.ZERO
	var mag := 0.0
	var rail: StringName = &"bridge"
	if absf(sv.y) >= absf(sv.x):
		if absf(sv.y) > DEADZONE:
			dir = Vector2i(0, 1) if sv.y > 0.0 else Vector2i(0, -1)
			mag = absf(sv.y)
	elif absf(sv.x) > DEADZONE:
		dir = Vector2i(1, 0) if sv.x > 0.0 else Vector2i(-1, 0)
		mag = absf(sv.x)
		rail = &"trolley"

	if mag >= FAST_THRESHOLD and _fast_locked():
		mag = FAST_THRESHOLD - 0.02

	if _rebound > 0.0:
		_rebound = maxf(0.0, _rebound - delta)
		var t := 1.0 - _rebound / REBOUND_TIME
		_seg_prog = _rebound_from * (1.0 - t * t * (3.0 - 2.0 * t))
		return

	if not _seg_active:
		_speed = 0.0
		if dir == Vector2i.ZERO:
			return
		_begin_segment(dir, rail, mag >= FAST_THRESHOLD, false)
		if state != State.RUNNING:
			return

	_advance_segment(delta, dir, mag)


func _begin_segment(dir: Vector2i, rail: StringName, fast: bool, coast: bool) -> void:
	screen.follow()
	bezel.view_z = crane_level
	bezel.queue_redraw()
	_seg_active = true
	_seg_from = crane_pos
	_seg_dir = dir
	_seg_rail = rail
	_seg_prog = 0.0
	_seg_fast = fast
	_seg_coast = coast
	var target := crane_pos + dir
	_seg_obs = _obstacle_at(target, crane_level)
	_seg_blocked = _seg_obs != OBS_NONE
	_seg_gate = gates.has(Vector3i(target.x, crane_level, target.y))
	_seg_gate_done = false
	if fast and not coast and carrying and _cflag("volatile"):
		_strike("VIOLATION")


func _advance_segment(delta: float, dir: Vector2i, mag: float) -> void:
	var same := (not _seg_coast) and dir == _seg_dir
	var rem := maxf(0.0, 1.0 - _seg_prog)
	if not same and not _seg_coast and _seg_prog < 0.5:
		_speed = move_toward(_speed, 0.0, CRANE_ACCEL * 3.0 * delta)
		_seg_prog += (_speed - FALLBACK_SPEED) * delta
		if _seg_prog <= 0.0:
			_seg_prog = 0.0
			_seg_active = false
			_speed = 0.0
			_update_vis(true)
		return
	if same:
		_seg_fast = mag >= FAST_THRESHOLD
		var cruise := 1.0 / (FAST_INTERVAL if _seg_fast else STANDARD_INTERVAL)
		if battery <= 0.0:
			cruise *= DEAD_BATTERY_SPEED
		_speed = move_toward(_speed, cruise, CRANE_ACCEL * delta)
	else:
		var allowed := maxf(sqrt(2.0 * CRANE_ACCEL * rem), CREEP_SPEED)
		if _speed > allowed:
			_speed = move_toward(_speed, allowed, CRANE_ACCEL * 2.0 * delta)
		elif _speed < CREEP_SPEED:
			_speed = move_toward(_speed, CREEP_SPEED, CRANE_ACCEL * delta)
	_speed = maxf(_speed, 0.06)

	_seg_prog += _speed * delta

	if _seg_gate and not _seg_gate_done and _seg_prog >= HIT_POINT:
		_seg_gate_done = true
		if _gate_closed(Vector3i(_seg_from.x + _seg_dir.x, crane_level, _seg_from.y + _seg_dir.y)):
			_seg_blocked = true
			_seg_obs = OBS_BOX
	if _seg_blocked and _seg_prog >= HIT_POINT:
		_hit_obstacle()
		return
	if _seg_prog >= 1.0:
		_arrive(dir, mag)


func _arrive(dir: Vector2i, mag: float) -> void:
	var carry := _speed
	var rail := _seg_rail
	var heading := _seg_dir
	var was_fast := _seg_fast
	var was_coast := _seg_coast
	var sway := carrying and _cflag("sway")
	if _obstacle_at(crane_pos + heading, crane_level) != OBS_NONE:
		_seg_active = false
		_seg_prog = 0.0
		_speed = 0.0
		_hit_obstacle()
		return

	crane_pos += heading
	var tl: Array = trails[crane_level]
	if not tl.has(crane_pos):
		tl.append(crane_pos)
	_seg_active = false
	_seg_prog = 0.0
	_speed = 0.0
	_step_gates()

	_drain(BATTERY_CLICK + (BATTERY_FAST_EXTRA if was_fast else 0.0))
	if was_fast and carrying and _cflag("fragile"):
		damage_shift += 1
		_dmg_parcel += 1
		if not _dmg_item.is_empty():
			term.set_item(_dmg_item, "DAMAGE LOGGED [%d]" % _dmg_parcel, COL_DOWN)

	_sfx(snd["dot"], -4.0, _rng.randf_range(0.97, 1.03))
	if was_coast:
		_sfx(snd["clunk"], -8.0)
		_spike += 0.08
	if was_fast:
		_spill(SPILL_FAST_CLICK)

	if not was_coast:
		if dir == heading:
			_begin_segment(dir, rail, mag >= FAST_THRESHOLD, false)
			_speed = carry
		elif dir == Vector2i.ZERO and (was_fast or sway):
			_begin_segment(heading, rail, was_fast, true)
			_speed = carry
			if sway:
				_sfx(snd["tram"], -14.0, 1.3)
	_update_vis(true)
	_tut_arrived()


func _hit_obstacle() -> void:
	var impact := clampf(_speed / (1.0 / FAST_INTERVAL), 0.15, 1.0)
	match _seg_obs:
		OBS_BOX:
			_sfx(snd["clunk"], lerpf(-9.0, 0.0, impact), _rng.randf_range(0.55, 0.65))
		OBS_SCRAP:
			_sfx(snd["clunk"], lerpf(-9.0, -1.0, impact), _rng.randf_range(1.15, 1.3))
		_:
			_sfx(snd["clunk"], lerpf(-9.0, -1.0, impact), _rng.randf_range(0.85, 0.95))
	screen.flash = 1.0
	_spike += 0.12 * (0.5 + impact)
	_rebound_from = _seg_prog
	_rebound = REBOUND_TIME
	_seg_active = false
	_seg_coast = false
	_speed = 0.0
	_strike("CONTACT")
	_step_gates()


func _stick_values() -> Vector2:
	var rolling := _seg_active or _rebound > 0.0
	var v := stick.drive_value(rolling)
	if not KEYBOARD_DRIVE:
		return v
	var mag := 1.0 if Input.is_key_pressed(KEY_SHIFT) else 0.5
	if Input.is_key_pressed(KEY_W):
		v = Vector2(0.0, mag)
	elif Input.is_key_pressed(KEY_S):
		v = Vector2(0.0, -mag)
	elif Input.is_key_pressed(KEY_D):
		v = Vector2(mag, 0.0)
	elif Input.is_key_pressed(KEY_A):
		v = Vector2(-mag, 0.0)
	return v


func _plan_with_lever(delta: float) -> void:
	var vv := _shifter_rest()
	if vv == 0:
		_plan_armed = true
		_plan_t = 0.0
		return
	if vv == Lever.TRANSIT:
		return
	_plan_t -= delta
	if _plan_armed or _plan_t <= 0.0:
		_plan_armed = false
		_plan_t = 0.7
		screen.step_view(1 if vv > 0 else -1)
		bezel.view_z = screen.view_level
		bezel.queue_redraw()
		_sfx(snd["dot"], -6.0, 1.3 if vv > 0 else 0.75)


func _shifter_rest() -> int:
	if not KEYBOARD_DRIVE:
		return shifter.rest
	if Input.is_key_pressed(KEY_E):
		return 1
	if Input.is_key_pressed(KEY_Q):
		return -1
	return shifter.rest


func _update_vis(force: bool) -> void:
	var p := Vector2(crane_pos)
	if _seg_active or _rebound > 0.0:
		p = Vector2(_seg_from) + Vector2(_seg_dir) * _seg_prog
	var busy := _hoist_timer > 0.0 or _attach_dir != 0
	screen.hoist_time = _time if busy else -1.0
	if force or busy or p != _vis_prev:
		_vis_prev = p
		screen.crane_vis = p
		screen.queue_redraw()
	_update_counter()


func _update_sway(delta: float) -> void:
	if rig == null:
		return
	if not SWAY_ON:
		rig.position = Vector2.ZERO
		rig.rotation = 0.0
		rig.scale = Vector2.ONE
		return
	_sway_t += delta
	var t := _sway_t
	var vp := get_viewport_rect().size
	var m := Vector2.ZERO
	if vp.x > 1.0 and vp.y > 1.0:
		m = ((get_viewport().get_mouse_position() / vp) - Vector2(0.5, 0.5)) * 2.0
		m = Vector2(clampf(m.x, -1.0, 1.0), clampf(m.y, -1.0, 1.0))
	_pan = _pan.lerp(m, 1.0 - exp(-delta * PAN_FOLLOW))
	var sway := Vector2(
		sin(t * 0.37) * 0.6 + sin(t * 0.91 + 1.3) * 0.4,
		sin(t * 0.29 + 0.7) * 0.6 + sin(t * 0.73 + 2.1) * 0.4)
	var breath := sin(t * 0.55) * 0.5 + 0.5
	rig.pivot_offset = rig.size * 0.5
	rig.position = Vector2(-_pan.x * PAN_PX + sway.x * SWAY_PX, -_pan.y * PAN_PX * 0.7 + sway.y * SWAY_PX)
	rig.rotation = deg_to_rad(sway.x * SWAY_DEG - _pan.x * SWAY_DEG)
	rig.scale = Vector2.ONE * (1.012 + 0.004 * breath)


func _update_counter() -> void:
	if nixie == null or bezel == null:
		return
	var lvl := crane_level
	if _pending_level != -1 and _hoist_timer < _hoist_len * 0.5:
		lvl = _pending_level
	nixie.set_values(lvl + NUMBER_FROM, crane_pos.x + NUMBER_FROM, crane_pos.y + NUMBER_FROM)
	var zv := float(crane_level)
	if _pending_level != -1:
		var prog := clampf(1.0 - _hoist_timer / maxf(0.01, _hoist_len), 0.0, 1.0)
		prog = prog * prog * (3.0 - 2.0 * prog)
		zv = lerpf(float(crane_level), float(_pending_level), prog)
	if absf(zv - _z_prev) > 0.001:
		_z_prev = zv
		bezel.z_vis = zv
		bezel.queue_redraw()


func _try_hoist(dir: int) -> void:
	if _seg_active or _rebound > 0.0 or _attach_dir != 0:
		_sfx(snd["clunk"], -6.0)
		return
	var target := crane_level + dir
	if _obstacle_at(crane_pos, target) != OBS_NONE or _gate_closed(Vector3i(crane_pos.x, target, crane_pos.y)):
		_sfx(snd["clunk"], -2.0, 0.85)
		screen.flash = 1.0
		_spike += 0.12
		_v_armed = false
		_strike("CONTACT")
		_step_gates()
		return

	var m: Dictionary = marks[crane_level]
	m[crane_pos] = MARK_UP if dir > 0 else MARK_DOWN
	_pending_level = target
	_hoist_len = HOIST_TIME
	if carrying and _cflag("heavy"):
		_hoist_len *= HEAVY_HOIST_MULT
	if battery <= 0.0:
		_hoist_len /= DEAD_BATTERY_SPEED
	_hoist_timer = _hoist_len
	_drain(BATTERY_HOIST)
	_play_hoist(dir)
	_refresh_screen()


func _finish_hoist() -> void:
	crane_level = _pending_level
	_pending_level = -1
	var tl: Array = trails[crane_level]
	if not tl.has(crane_pos):
		tl.append(crane_pos)
	_spill(SPILL_HOIST)
	_step_gates()
	_refresh_screen()
	_tut_arrived()


func _play_hoist(dir: int) -> void:
	var count := maxi(3, int(_hoist_len / 0.3))
	var gap := _hoist_len / float(count + 1)
	_sfx(snd["tram"], -12.0)
	var tw := create_tween()
	for i in count:
		var f := float(i) / float(maxi(1, count - 1))
		var pitch := 0.9 + 0.24 * f if dir > 0 else 1.14 - 0.24 * f
		tw.tween_callback(func() -> void: _sfx(snd["tick"], 0.0, pitch))
		tw.tween_interval(gap)
	tw.tween_callback(func() -> void: _sfx(snd["clunk"], -6.0))
	_spike += 0.1


func _play_clamp() -> void:
	var count := 3
	var gap := ATTACH_TIME / float(count + 1)
	_sfx(snd["lever"], -8.0, _rng.randf_range(0.95, 1.05))
	var tw := create_tween()
	for i in count:
		tw.tween_callback(func() -> void: _sfx(snd["tick"], -2.0, 0.6))
		tw.tween_interval(gap)


func _strike(what: String) -> void:
	if _bump_cd > 0.0:
		return
	strikes += 1
	_coll_parcel += 1
	_bump_cd = BUMP_COOLDOWN
	_sfx(snd["tick"], -8.0)
	if carrying:
		_spill(SPILL_CONTACT)
		if _cflag("volatile"):
			_load_strikes += 1
			if _load_strikes > VOLATILE_CONTACTS:
				_fail("UNSTABLE COMPOUND REACTED.")


func _spill(amount: float) -> void:
	if amount <= 0.0 or not carrying or not _cflag("live"):
		return
	tank_pct = maxf(0.0, tank_pct - amount)
	_spike += 0.02 * amount
	if amount >= 0.5:
		_sfx(snd["glass"], -12.0 + minf(amount, 6.0), _rng.randf_range(0.6, 0.75))


func _halt() -> void:
	_seg_active = false
	_seg_prog = 0.0
	_seg_coast = false
	_speed = 0.0
	_rebound = 0.0
	_hoist_timer = 0.0
	_pending_level = -1
	_attach_dir = 0
	_attach_timer = 0.0
	_update_vis(true)


func _fail(reason: String) -> void:
	if state == State.DONE:
		return
	_sfx(snd["clunk"], 0.0, 0.6)
	screen.flash = 1.0
	_say(reason)
	_end_shift(true)


func _dir_name(d: Vector2i) -> String:
	if d.y > 0:
		return "N"
	if d.y < 0:
		return "S"
	if d.x > 0:
		return "E"
	return "W"


func _say(line: String) -> void:
	term.add_text(line)
	_sfx(snd["tick"], -8.0)


func _q_text(txt: String, wait := 0.45, col := Color(0, 0, 0, 0)) -> void:
	_queue.append({"k": "t", "text": txt, "wait": wait, "col": col})


func _q_rule(wait := 0.4) -> void:
	_queue.append({"k": "u", "wait": wait})


func _q_gap(wait := 0.0) -> void:
	_queue.append({"k": "b", "wait": wait})


func _q_call(c: Callable, wait := 0.0) -> void:
	_queue.append({"k": "c", "call": c, "wait": wait})


func _run_queue(delta: float) -> void:
	if _queue.is_empty() or booting:
		return
	_queue_wait -= delta
	if _queue_wait > 0.0:
		return
	var item: Dictionary = _queue.pop_front()
	match item["k"]:
		"t":
			term.add_text(item["text"], item["col"])
			_sfx(snd["tick"], -8.0)
		"u":
			term.add_rule()
			_sfx(snd["tick"], -8.0)
		"b":
			term.add_text("")
		"c":
			var c: Callable = item["call"]
			c.call()
	_queue_wait = float(item["wait"]) / PRINT_SPEED


func _reading_kg() -> float:
	if not carrying:
		return 0.0
	var kg := float(cargo_kg)
	if _cflag("live"):
		kg *= tank_pct / 100.0
	var hid := _hot_now()
	if hid >= 0:
		kg *= float(_hot_def(hid).get("scale", 1.0))
	return kg


func _update_dial(delta: float) -> void:
	_spike = move_toward(_spike, 0.0, delta * 0.6)
	var kg := _reading_kg()
	var jitter := sin(_time * 3.0) * 0.004
	if carrying and _cflag("live"):
		jitter = (sin(_time * 7.3) * 0.5 + sin(_time * 13.1) * 0.35
			+ _rng.randf_range(-0.2, 0.2)) * 0.03
	var hot_id := _hot_now() if carrying else -1
	if hot_id >= 0:
		var wob := float(_hot_def(hot_id).get("wobble", 0.0))
		if wob > 0.0:
			jitter += (sin(_time * 6.1) * 0.6 + sin(_time * 11.7) * 0.4 + _rng.randf_range(-0.2, 0.2)) * wob
	dial.value = clampf(kg / CAPACITY_KG + 0.02 + jitter + _spike, 0.0, 1.0)
	dial.queue_redraw()


func _build_ui() -> void:
	var bg := ColorRect.new()
	bg.color = Color("050403")
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 14)
	margin.add_theme_constant_override("margin_right", 14)
	margin.add_theme_constant_override("margin_top", 12)
	margin.add_theme_constant_override("margin_bottom", 18)
	add_child(margin)
	rig = margin

	var frame := PanelContainer.new()
	frame.add_theme_stylebox_override("panel", _plate(PANEL_FILL, 18, 3, 12))
	margin.add_child(frame)

	var rows := VBoxContainer.new()
	rows.add_theme_constant_override("separation", 10)
	frame.add_child(rows)

	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 12)
	top.size_flags_vertical = Control.SIZE_EXPAND_FILL
	top.size_flags_stretch_ratio = TOP_ROW_RATIO
	rows.add_child(top)

	var screen_frame := PanelContainer.new()
	screen_frame.add_theme_stylebox_override("panel", _plate(Color("0b0a08"), 44, 3, 6))
	screen_frame.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	screen_frame.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var left_col := VBoxContainer.new()
	left_col.add_theme_constant_override("separation", 8)
	left_col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	left_col.size_flags_stretch_ratio = TRACKER_WIDTH_RATIO
	top.add_child(left_col)
	left_col.add_child(screen_frame)
	var under_row := HBoxContainer.new()
	under_row.add_theme_constant_override("separation", 0)
	left_col.add_child(under_row)
	screen = DotScreen.new()
	screen.ink = INK
	screen.colors = MARK_COLORS
	screen.cell = TRACKER_CELL
	screen.box_size = BOX_SIZE
	screen.pip_radius = PIP_RADIUS
	screen.mark_radius = MARK_RADIUS
	screen.ring_radius = RING_RADIUS
	screen.levels = LEVELS
	screen.world_x = WORLD_X
	screen.world_z = WORLD_Z
	screen.edge = EDGE_MARGIN
	screen.show_edge = SHOW_EDGE_NUMBERS
	screen.show_grid = SHOW_GRID_LINES
	screen.show_pips = SHOW_CELL_PIPS
	screen.show_updown = SHOW_UPDOWN_AT_START
	screen.fade_reach = MAP_FADE_REACH
	screen.fit = MAP_FIT
	screen.label_gap = MAP_LABEL_GAP
	screen.x_stretch = MAP_X_STRETCH
	screen.crane_color = CRANE_COLOR
	screen.fade_hold = MAP_FADE_HOLD
	screen.num_base = NUMBER_FROM
	screen.font = _terminal_font()
	screen.view_changed.connect(_tut_on_view)
	screen.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	screen.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var tracker_col := VBoxContainer.new()
	tracker_col.add_theme_constant_override("separation", 4)
	screen_frame.add_child(tracker_col)

	nixie = NixieCounter.new()
	nixie_box = _nixie_wrap(nixie)
	nixie_box.visible = SHOW_NIXIE
	tracker_col.add_child(nixie_box)

	var crt_holder := MarginContainer.new()
	crt_holder.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	crt_holder.size_flags_vertical = Control.SIZE_EXPAND_FILL
	tracker_col.add_child(crt_holder)
	_map_block = crt_holder

	var crt_margin := MarginContainer.new()
	crt_margin.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	crt_margin.size_flags_vertical = Control.SIZE_EXPAND_FILL
	crt_margin.add_theme_constant_override("margin_left", 34)
	crt_margin.add_theme_constant_override("margin_top", 4)
	crt_margin.add_theme_constant_override("margin_right", 46)
	crt_margin.add_theme_constant_override("margin_bottom", 30)
	screen_svc = _crt_wrap(screen, Vector2(300, 220))
	crt_margin.add_child(screen_svc)
	crt_holder.add_child(crt_margin)

	bezel = BezelLabels.new()
	bezel.ink = INK
	bezel.font = _terminal_font()
	bezel.levels = LEVELS
	bezel.show_z = SHOW_Z_LADDER
	bezel.num_base = NUMBER_FROM
	bezel.m_left = 34.0
	bezel.m_top = 4.0
	bezel.m_right = 46.0
	bezel.m_bottom = 30.0
	bezel.lamp_delay = LAMP_START_DELAY
	bezel.lamp_step = LAMP_STEP
	crt_holder.add_child(bezel)

	var fax_frame := PanelContainer.new()
	fax_frame.add_theme_stylebox_override("panel", _plate(Color("0b0a08"), 44, 3, 6))
	fax_frame.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	fax_frame.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var term_col := VBoxContainer.new()
	term_col.add_theme_constant_override("separation", 8)
	term_col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	term_col.size_flags_vertical = Control.SIZE_EXPAND_FILL
	term_col.size_flags_stretch_ratio = FAX_WIDTH_RATIO
	top.add_child(term_col)
	term_col.add_child(fax_frame)

	sys_switch = SystemSwitchScr.new()
	sys_switch.set("font", _terminal_font())
	sys_switch.set("accent", INK)
	sys_switch.connect("pressed", _on_system_pressed)
	sys_switch.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	sys_switch.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	under_row.add_child(sys_switch)
	var under_gap := HBoxContainer.new()
	under_gap.alignment = BoxContainer.ALIGNMENT_CENTER
	under_gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	under_row.add_child(under_gap)
	_next_btn = _build_next_button()
	under_gap.add_child(_next_btn)
	pen_dock = LightPenDock.new()
	pen_dock.accent = _pen_color()
	pen_dock.size_flags_horizontal = Control.SIZE_SHRINK_END
	pen_dock.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	under_row.add_child(pen_dock)
	var under_pad := Control.new()
	under_pad.custom_minimum_size = Vector2(14, 0)
	under_row.add_child(under_pad)
	term = TerminalLog.new()
	term.font = _terminal_font()
	term.ink = INK
	term.font_size = FAX_FONT_SIZE
	term.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	term.size_flags_vertical = Control.SIZE_EXPAND_FILL
	term_svc = _crt_wrap(term, Vector2(260, 190), CRT_TERM_CURVATURE, 1.0, {
		"jitter": CRT_TERM_JITTER, "ghost": CRT_TERM_GHOST, "roll": CRT_TERM_ROLL, "breathe": CRT_TERM_BREATHE,
		"aberration": CRT_TERM_ABERRATION, "edge_darken": CRT_TERM_EDGE_DARKEN, "glow": CRT_TERM_GLOW})
	fax_frame.add_child(term_svc)
	_build_finance(term_col)
	if not TERMINAL_ON_RIGHT:
		top.move_child(term_col, 0)

	var bottom := HBoxContainer.new()
	bottom.add_theme_constant_override("separation", 12)
	bottom.size_flags_vertical = Control.SIZE_EXPAND_FILL
	rows.add_child(bottom)

	var left_sp := VBoxContainer.new()
	left_sp.alignment = BoxContainer.ALIGNMENT_CENTER
	left_sp.add_theme_constant_override("separation", 10)
	left_sp.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bottom.add_child(left_sp)
	panel_leds = PanelLedsScr.new()
	panel_leds.set("font", _terminal_font())
	panel_leds.set("flash_time", ERR_FLASH_TIME)
	panel_leds.set("flash_rate", ERR_FLASH_RATE)
	panel_leds.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	left_sp.add_child(panel_leds)
	var nameplate := PanelDecoScr.new()
	nameplate.set("kind", "plate")
	nameplate.set("font", _terminal_font())
	nameplate.set("lines", PackedStringArray(["PROPERTY OF", "INFINITY A INDUSTRIES"]))
	nameplate.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	left_sp.add_child(nameplate)
	var strip := PanelDecoScr.new()
	strip.set("kind", "hazard")
	strip.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	left_sp.add_child(strip)
	var small_row := HBoxContainer.new()
	small_row.add_theme_constant_override("separation", 8)
	small_row.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	left_sp.add_child(small_row)
	var tag := PanelDecoScr.new()
	tag.set("kind", "tag")
	tag.set("text", _inspected_text())
	inspect_tag = tag
	small_row.add_child(tag)
	var serial := PanelDecoScr.new()
	serial.set("kind", "plate")
	serial.set("font", _terminal_font())
	serial.set("plate_size", Vector2(96, 40))
	serial.set("lines", PackedStringArray(["MOD YC-87", "SER 0412"]))
	small_row.add_child(serial)
	var controls := PanelContainer.new()
	controls.add_theme_stylebox_override("panel", _plate(Color("141412"), 28, 2, 16))
	controls.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	bottom.add_child(controls)
	var right_sp := HBoxContainer.new()
	right_sp.alignment = BoxContainer.ALIGNMENT_END
	right_sp.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bottom.add_child(right_sp)
	var ctrl_row := HBoxContainer.new()
	ctrl_row.add_theme_constant_override("separation", 0)
	controls.add_child(ctrl_row)

	stick = Stick.new()
	stick.axis = 0
	stick.title = ""
	stick.dead = DEADZONE
	stick.fast = FAST_THRESHOLD
	stick.arm = DRIVE_ARM
	stick.stiffness = KNOB_STIFFNESS
	stick.damping = KNOB_DAMPING
	stick.snap_std = SNAP_STANDARD
	stick.setup()
	stick.detent.connect(_on_detent)
	stick.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	ctrl_row.add_child(stick)

	var right_deck := VBoxContainer.new()
	right_deck.alignment = BoxContainer.ALIGNMENT_CENTER
	right_deck.add_theme_constant_override("separation", 8)
	right_deck.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	ctrl_row.add_child(right_deck)

	dial = WeightDial.new()
	dial.capacity = CAPACITY_KG
	dial.units = WEIGHT_UNITS
	dial.custom_minimum_size = Vector2(DIAL_SIZE, DIAL_SIZE)
	dial.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	right_deck.add_child(dial)

	var upper := HBoxContainer.new()
	upper.alignment = BoxContainer.ALIGNMENT_CENTER
	upper.add_theme_constant_override("separation", 8)
	right_deck.add_child(upper)

	run_switch = Lever.new()
	run_switch.title = "SAFETY"
	run_switch.lamp_up = Color("e63946")
	run_switch.lamp_down = Color("52b788")
	run_switch.two_pos = true
	run_switch.width = 70.0
	run_switch.height = SMALL_LEVER_HEIGHT + 20.0
	run_switch.pad = 36.0
	run_switch.knob_r = 13.0
	run_switch.stiffness = KNOB_STIFFNESS
	run_switch.damping = KNOB_DAMPING
	run_switch.pull = LEVER_PULL
	run_switch.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	run_switch.setup()
	run_switch.detent.connect(_on_detent)
	run_switch.rested.connect(_on_run_switch)
	upper.add_child(run_switch)

	shifter = HoistPad.new()
	shifter.width = 72.0
	shifter.height = SMALL_LEVER_HEIGHT
	shifter.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	shifter.setup()
	shifter.detent.connect(_on_detent)
	upper.add_child(shifter)

	clamp_lever = Lever.new()
	clamp_lever.title = "CLAMP"
	clamp_lever.two_pos = true
	clamp_lever.width = 70.0
	clamp_lever.height = SMALL_LEVER_HEIGHT + 20.0
	clamp_lever.pad = 36.0
	clamp_lever.knob_r = 13.0
	clamp_lever.stiffness = KNOB_STIFFNESS
	clamp_lever.damping = KNOB_DAMPING
	clamp_lever.pull = LEVER_PULL
	clamp_lever.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	clamp_lever.setup()
	clamp_lever.detent.connect(_on_detent)
	clamp_lever.rested.connect(_on_clamp_lever)
	upper.add_child(clamp_lever)

	var right_col := VBoxContainer.new()
	right_col.add_theme_constant_override("separation", 6)
	right_col.size_flags_vertical = Control.SIZE_SHRINK_END
	right_sp.add_child(right_col)
	data_meter = PanelDecoScr.new()
	data_meter.set("kind", "data")
	data_meter.set("font", _terminal_font())
	data_meter.connect("flipped", func() -> void: _sfx(snd["tick"], -24.0, randf_range(1.1, 1.5)))
	right_col.add_child(data_meter)
	var vents := PanelDecoScr.new()
	vents.set("kind", "vents")
	right_col.add_child(vents)
	var font := _terminal_font()
	var holder := Button.new()
	holder.text = "MANUAL"
	holder.focus_mode = Control.FOCUS_NONE
	holder.custom_minimum_size = Vector2(92, 120)
	holder.size_flags_vertical = Control.SIZE_SHRINK_END
	holder.add_theme_font_override("font", font)
	holder.add_theme_color_override("font_color", Color("1b1a17"))
	holder.add_theme_color_override("font_hover_color", Color("1b1a17"))
	holder.add_theme_color_override("font_pressed_color", Color("1b1a17"))
	holder.add_theme_stylebox_override("normal", _box(Color("d4d4d0"), Color("8d8d88"), 12, 3, 10))
	holder.add_theme_stylebox_override("hover", _box(Color("e4e4e0"), Color("8d8d88"), 12, 3, 10))
	holder.add_theme_stylebox_override("pressed", _box(Color("bdbdb8"), Color("8d8d88"), 12, 3, 10))
	holder.pressed.connect(func() -> void:
		_sfx(snd["page"], -8.0)
		_set_manual(not manual_layer.visible))
	holder.custom_minimum_size = Vector2(80, 84)
	right_sp.add_child(holder)
	manual_btn = holder

	var plate_screws := PanelDecoScr.new()
	plate_screws.set("kind", "screws")
	controls.add_child(plate_screws)

	_build_manual(font)

	pen_overlay = LightPenOverlay.new()
	pen_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	pen_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pen_overlay.accent = _pen_color()
	pen_overlay.cord_color = PEN_CORD_COLOR
	add_child(pen_overlay)

	if not SHOW_KEY_HINT:
		return
	var hint := Label.new()
	hint.text = "TEST  1 safety off  2 safety on  F clamp  P plan  U up/down marks  G ghost view  M manual  R new shift"
	hint.add_theme_color_override("font_color", INK_DIM)
	hint.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	hint.offset_top = -30
	hint.offset_left = 30
	add_child(hint)


func _crt_wrap(content: Control, min_size: Vector2, curvature := -1.0, iso := 0.0, fx := {}) -> SubViewportContainer:
	var svc := SubViewportContainer.new()
	svc.stretch = true
	svc.custom_minimum_size = min_size
	svc.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	svc.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var sv := SubViewport.new()
	sv.transparent_bg = false
	sv.msaa_2d = Viewport.MSAA_4X
	sv.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	svc.add_child(sv)
	content.set_anchors_preset(Control.PRESET_FULL_RECT)
	sv.add_child(content)
	var sh := Shader.new()
	sh.code = CRT_SHADER
	var mat := ShaderMaterial.new()
	mat.shader = sh
	mat.set_shader_parameter("curvature", CRT_CURVATURE if curvature < 0.0 else curvature)
	mat.set_shader_parameter("iso_bend", iso)
	mat.set_shader_parameter("edge_darken", CRT_EDGE_DARKEN)
	mat.set_shader_parameter("edge_start", CRT_EDGE_START)
	mat.set_shader_parameter("scanlines", CRT_SCANLINES)
	mat.set_shader_parameter("mask_strength", CRT_MASK)
	mat.set_shader_parameter("aberration", CRT_ABERRATION)
	mat.set_shader_parameter("glow", CRT_GLOW)
	mat.set_shader_parameter("noise_amount", CRT_NOISE)
	mat.set_shader_parameter("flicker", CRT_FLICKER)
	mat.set_shader_parameter("corner_px", CRT_CORNER)
	for k in fx:
		mat.set_shader_parameter(k, fx[k])
	svc.material = mat
	return svc


func _nixie_wrap(content: NixieCounter) -> SubViewportContainer:
	var svc := SubViewportContainer.new()
	svc.stretch = true
	svc.custom_minimum_size = Vector2(300, 72)
	svc.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var sv := SubViewport.new()
	sv.transparent_bg = false
	sv.msaa_2d = Viewport.MSAA_4X
	sv.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	svc.add_child(sv)
	content.set_anchors_preset(Control.PRESET_FULL_RECT)
	sv.add_child(content)
	var sh := Shader.new()
	sh.code = TUBE_SHADER
	var mat := ShaderMaterial.new()
	mat.shader = sh
	mat.set_shader_parameter("bulge", NIXIE_BULGE)
	mat.set_shader_parameter("flicker", NIXIE_FLICKER)
	svc.material = mat
	content.mat = mat
	return svc


func _set_manual(on: bool) -> void:
	if manual_layer == null:
		return
	if _manual_tw != null and _manual_tw.is_valid():
		_manual_tw.kill()
	_manual_tw = create_tween()
	if on:
		manual_layer.modulate.a = 0.0 if not manual_layer.visible else manual_layer.modulate.a
		manual_layer.visible = true
		_manual_tw.tween_property(manual_layer, "modulate:a", 1.0, 0.18)
	else:
		_manual_tw.tween_property(manual_layer, "modulate:a", 0.0, 0.14)
		_manual_tw.tween_callback(func() -> void: manual_layer.visible = false)


func _build_manual(font: Font) -> void:
	manual_layer = CenterContainer.new()
	manual_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	manual_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	manual_layer.visible = false
	add_child(manual_layer)

	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", _box(Color("d9d6c8"), Color("55524a"), 6, 4, 0))
	manual_layer.add_child(panel)

	var page := ManualPage.new()
	page.font = font
	page.setup()
	page.close_requested.connect(func() -> void: _set_manual(false))
	panel.add_child(page)


func _box(fill: Color, edge: Color, radius := 8, border := 2, pad := 10) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = fill
	s.border_color = edge
	s.set_border_width_all(border)
	s.set_corner_radius_all(radius)
	s.set_content_margin_all(pad)
	return s


func _plate(fill: Color, radius: int, border: int, pad: int) -> StyleBoxFlat:
	return _box(fill, PANEL_EDGE.darkened(0.15), radius, border, pad)


func _ending_check(shift_done := false) -> void:
	if _pending_ending == "on_the_clock" and _clock_due:
		_pending_ending = ""
	if _pending_ending != "":
		return
	if _clock_due:
		shift_done = true
	if hot_lost.size() >= HOT_ARREST_AT:
		_pending_ending = "terminated"
	elif debt <= 0:
		_pending_ending = "off_manifest" if hot_lost.size() >= 2 else "clean_exit"
	elif shift_done and _shift_num() >= ENDING_SHIFT:
		_pending_ending = "on_the_clock"
		_clock_due = true


func _ending_def(id: String) -> Dictionary:
	for e in ENDINGS:
		var d: Dictionary = e
		if str(d["id"]) == id:
			return d
	return {}


func _ending_got(id: String) -> bool:
	return endings_got.has(id)


func _ending_obtain(id: String) -> void:
	if endings_got.has(id):
		return
	endings_got.append(id)
	var cf := ConfigFile.new()
	cf.load(SAVE_PATH)
	cf.set_value("endings", "got", endings_got)
	cf.save(SAVE_PATH)


func _play_ending() -> void:
	_next_busy = true
	_update_next_btn()
	_sfx(snd["breaker"], -5.0)
	if manual_layer != null and manual_layer.visible:
		_set_manual(false)
	if system_on:
		_shutdown_system()
	var veil := ColorRect.new()
	veil.color = Color(0.015, 0.01, 0.0, 0.0)
	veil.set_anchors_preset(Control.PRESET_FULL_RECT)
	veil.mouse_filter = Control.MOUSE_FILTER_STOP
	veil.z_index = 3000
	add_child(veil)
	var mi := AudioServer.get_bus_index(&"Master")
	create_tween().tween_method(func(v: float) -> void: AudioServer.set_bus_volume_db(mi, v), _bus_db(master_vol), -70.0, NEXT_DAY_FADE_TIME)
	var tw := create_tween()
	tw.tween_property(veil, "color:a", 1.0, NEXT_DAY_FADE_TIME)
	tw.tween_interval(0.8)
	tw.tween_callback(_show_ending_card.bind(veil))


func _show_ending_card(veil: ColorRect) -> void:
	var d := _ending_def(_pending_ending)
	if d.is_empty():
		_restart_game()
		return
	_ending_obtain(str(d["id"]))
	_clear_run_progress()
	var box := VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_FULL_RECT)
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_theme_constant_override("separation", 14)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.modulate.a = 0.0
	veil.add_child(box)
	var rows: Array = [["ENDING %d OF %d" % [endings_got.size(), ENDINGS.size()], 16, INK_DIM], [str(d["title"]), 44, INK_BRIGHT], [" ", 10, INK]]
	for ln in d["lines"]:
		rows.append([str(ln).replace("{DEBT}", str(debt)), 20, INK])
	if str(d["id"]) == "terminated" and not hot_lost.is_empty():
		var last: Dictionary = hot_lost[hot_lost.size() - 1]
		var nl: Array = _hot_def(int(last["id"])).get("news", [])
		if not nl.is_empty():
			rows.append([" ", 10, INK])
			rows.append(["NEWS", 16, INK_DIM])
			for n in nl:
				rows.append([str(n), 18, INK_BRIGHT])
	for r in rows:
		var lb := Label.new()
		lb.text = str(r[0])
		lb.add_theme_font_override("font", _terminal_font())
		lb.add_theme_font_size_override("font_size", int(r[1]))
		lb.add_theme_color_override("font_color", r[2])
		lb.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		lb.custom_minimum_size = Vector2(minf(720.0, get_viewport_rect().size.x * 0.8), 0.0)
		lb.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		lb.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.add_child(lb)
	var hint := Label.new()
	hint.text = "PRESS ANY KEY"
	hint.add_theme_font_override("font", _terminal_font())
	hint.add_theme_font_size_override("font_size", 14)
	hint.add_theme_color_override("font_color", INK_DIM)
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.anchor_left = 0.0
	hint.anchor_right = 1.0
	hint.anchor_top = 1.0
	hint.anchor_bottom = 1.0
	hint.offset_top = -76.0
	hint.offset_bottom = -48.0
	hint.grow_vertical = Control.GROW_DIRECTION_BEGIN
	hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hint.modulate.a = 0.0
	veil.add_child(hint)
	_ending_open = true
	_ending_ready = false
	var tw := create_tween()
	tw.tween_property(box, "modulate:a", 1.0, 1.6)
	tw.tween_callback(_ending_show_hint.bind(hint))


func _ending_show_hint(hint: Label) -> void:
	_ending_ready = true
	var pt := create_tween().set_loops()
	pt.tween_property(hint, "modulate:a", 0.9, 0.9).set_trans(Tween.TRANS_SINE)
	pt.tween_property(hint, "modulate:a", 0.3, 0.9).set_trans(Tween.TRANS_SINE)


func _show_rogue() -> void:
	var d := _pick_rogue_drop(_here() if carrying else pack_pos)
	if d.x < 0:
		return
	_rogue_drop = d
	_rogue_live = true
	_rogue_items = []
	_rogue_pay_item = {}
	_corrupt_look = 0
	_corrupt_t = CORRUPT_STEP
	term.add_rule()
	for i in ISSUER_WIDTH.size():
		_rogue_items.append(term.add_text(_rogue_row(i)))
	term.add_text("DROP")
	term.add_text(_coord_text(_rogue_drop), INK_BRIGHT)
	term.add_text("CR %d FOR COMPLIANCE" % _rogue_amt, INK_BRIGHT)
	_third_party_contact()


func _pick_rogue_drop(cur: Vector3i) -> Vector3i:
	var dj := _dijkstra(cur)
	var dist: Dictionary = dj["dist"]
	var found: Array = []
	for k in _t_cells:
		var dp: Vector3i = k
		if dp == cur or dp == m_drop or not dist.has(dp):
			continue
		var opt := int(dist[dp])
		if opt < int(MIN_DELIVERY * 5.0):
			continue
		found.append([opt, dp])
	if found.is_empty():
		return Vector3i(-1, -1, -1)
	found.sort_custom(func(a: Array, b: Array) -> bool: return int(a[0]) < int(b[0]))
	var pick: Array = found[_maze_rng.randi_range(0, mini(4, found.size() - 1))]
	return pick[1]


func _third_party_contact() -> void:
	_sfx(snd["card"], -9.0, 1.5)
	if panel_leds != null:
		panel_leds.call("flash_err")


func _tick_rogue(delta: float) -> void:
	if not _rogue_items.is_empty():
		_corrupt_t -= delta
		if _corrupt_t <= 0.0:
			_corrupt_t = CORRUPT_STEP
			_corrupt_look += 1
			for i in _rogue_items.size():
				term.set_item(_rogue_items[i], _rogue_row(i))
			if not _rogue_pay_item.is_empty():
				term.set_item(_rogue_pay_item, _rogue_pay_row())
	_tick_message(delta)
	if _rogue_timing and _rogue_pending and state != State.DONE:
		_rogue_clock += delta
		if _rogue_clock >= _rogue_delay:
			_rogue_pending = false
			_rogue_timing = false
			_show_rogue()


func _show_message() -> void:
	var stanzas: Array = GLITCH_MESSAGES.get(_shift_num(), [])
	if stanzas.is_empty():
		return
	_msg_lines = []
	_rogue_items = []
	_rogue_pay_item = {}
	_corrupt_look = 0
	_corrupt_t = CORRUPT_STEP
	_msg_step = GLITCH_STEP
	term.add_rule()
	for i in ISSUER_WIDTH.size():
		_rogue_items.append(term.add_text(_rogue_row(i)))
	for st in stanzas:
		term.add_text(" ")
		for line in st:
			var txt := String(line)
			_msg_lines.append({"item": term.add_text(txt, INK_BRIGHT), "text": txt})
	_third_party_contact()


func _tick_message(delta: float) -> void:
	if _msg_timing and _msg_pending and state != State.DONE:
		_msg_clock += delta
		if _msg_clock >= _msg_delay:
			_msg_pending = false
			_msg_timing = false
			_show_message()
	if _msg_lines.is_empty():
		return
	_msg_step -= delta
	if _msg_step > 0.0:
		return
	_msg_step = GLITCH_STEP
	var burst := -1
	if _rng.randf() < GLITCH_BURST_CHANCE:
		burst = _rng.randi() % _msg_lines.size()
	for i in _msg_lines.size():
		var clean: String = _msg_lines[i]["text"]
		var chance := GLITCH_BURST_AMOUNT if i == burst else GLITCH_CHANCE
		var s := ""
		for k in clean.length():
			var ch := clean[k]
			if ch != " " and _rng.randf() < chance:
				s += GLITCH_GLYPHS[_rng.randi() % GLITCH_GLYPHS.length()]
			else:
				s += ch
		term.set_item(_msg_lines[i]["item"], s, INK_BRIGHT)


func _rogue_row(i: int) -> String:
	var lead := "ORDER BY:  " if i == 0 else "           "
	var look: String = CORRUPT_LOOKS[_corrupt_look % CORRUPT_LOOKS.size()]
	var s := ""
	for k in ISSUER_WIDTH[i]:
		if _rng.randf() < 0.15:
			s += " "
		else:
			s += look[_rng.randi() % look.length()]
	return lead + s


func _rogue_pay_row() -> String:
	var look: String = CORRUPT_LOOKS[_corrupt_look % CORRUPT_LOOKS.size()]
	var s := ""
	for k in ROGUE_PAY_WIDTH:
		if _rng.randf() < 0.15:
			s += " "
		else:
			s += look[_rng.randi() % look.length()]
	return s


func _fin_coords_tick() -> void:
	if fin_term == null:
		return
	var on := state == State.READY or state == State.RUNNING or state == State.LOCKED
	var key := "off"
	if on:
		key = "%s|%s|%s|%s" % [carrying, pack_pos, m_drop, _here()]
	if key == _fin_coord_key:
		return
	_fin_coord_key = key
	if not on:
		fin_term.set_coords(false, [])
		return
	fin_term.set_coords(true, [
		["PACKAGE", "CARRYING" if carrying else _coord_text(pack_pos), true],
		["DROP", _coord_text(m_drop), true],
		["CRANE", _coord_text(_here()), false],
	])


func _print_finance() -> void:
	if fin_term == null:
		return
	fin_term.set_data(debt, funds, _last_payslip, _fin_payable())
	if _fin_typing and not fin_term.can_pay:
		_fin_focus(false)


func _fin_payable() -> bool:
	return state == State.DONE and debt > 0 and funds > debt


func _fin_focus(on: bool) -> void:
	_fin_typing = on
	if fin_term != null:
		fin_term.set_typing(on)


func _on_pay_debt() -> void:
	if fin_term == null or not _fin_payable():
		return
	var txt: String = fin_term.amount
	if not txt.is_valid_int() or int(txt) <= 0:
		fin_term.say("ENTER AMOUNT", true)
		_sfx(snd["clunk"], -14.0, 1.5)
		return
	if debt <= 0:
		fin_term.clear_amount()
		fin_term.say("NO DEBT OWED", true)
		return
	var want := int(txt)
	if want > funds:
		fin_term.say("INSUFFICIENT FUNDS", true)
		_sfx(snd["clunk"], -14.0, 1.5)
		return
	var amt := mini(want, debt)
	funds -= amt
	debt -= amt
	fin_term.clear_amount()
	fin_term.say("PAID %s %d" % [CURRENCY, amt])
	_sfx(snd["button"], -6.0)
	_print_finance()
	_ending_check()


func _fin_input(event: InputEvent) -> bool:
	if fin_term == null or fin_svc == null:
		return false
	var key := event as InputEventKey
	if key != null and _fin_typing:
		if not key.pressed:
			return false
		if key.keycode == KEY_TAB:
			_fin_focus(false)
			return false
		var res: String = fin_term.handle_key(key)
		if res == "pay":
			_on_pay_debt()
		elif res == "blur":
			_fin_focus(false)
		get_viewport().set_input_as_handled()
		return true
	var pen_busy := pen_grabbed or pen_active_screen != ""
	var mb := event as InputEventMouseButton
	if mb != null and mb.button_index == MOUSE_BUTTON_LEFT and mb.pressed:
		var where := ""
		if not pen_busy and fin_svc.get_global_rect().has_point(mb.position):
			where = fin_term.hit(_crt_content_pos(fin_svc, mb.position))
		if where == "field":
			_fin_focus(true)
			_sfx(snd["tick"], -10.0)
			get_viewport().set_input_as_handled()
			return true
		if where == "pay":
			_fin_focus(false)
			fin_term.press_button()
			_on_pay_debt()
			get_viewport().set_input_as_handled()
			return true
		if _fin_typing:
			_fin_focus(false)
		return false
	var mm := event as InputEventMouseMotion
	if mm != null:
		var h := ""
		if not pen_busy and fin_svc.get_global_rect().has_point(mm.position):
			h = fin_term.hit(_crt_content_pos(fin_svc, mm.position))
		fin_term.set_hot(h)
	return false


func _build_finance(parent: Control) -> void:
	var fin_frame := PanelContainer.new()
	fin_frame.add_theme_stylebox_override("panel", _plate(Color("0b0a08"), 44, 3, 6))
	fin_frame.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	parent.add_child(fin_frame)
	fin_term = FinanceScr.new()
	fin_term.font = _terminal_font()
	fin_term.ink = INK
	fin_term.ink_bright = INK_BRIGHT
	fin_term.ink_dim = INK_DIM
	fin_term.bad_col = COL_DOWN
	fin_term.font_size = FIN_FONT_SIZE
	fin_term.currency = CURRENCY
	fin_term.interest_pct = roundi(INTEREST_RATE * 100.0)
	fin_svc = _crt_wrap(fin_term, Vector2(300, FIN_HEIGHT), CRT_TERM_CURVATURE, 1.0, {
		"jitter": CRT_TERM_JITTER, "ghost": CRT_TERM_GHOST, "roll": CRT_TERM_ROLL, "breathe": CRT_TERM_BREATHE,
		"aberration": CRT_TERM_ABERRATION, "edge_darken": CRT_TERM_EDGE_DARKEN, "glow": CRT_TERM_GLOW})
	fin_frame.add_child(fin_svc)
	_print_finance()


func _terminal_font() -> Font:
	var path := "res://assets/Fonts/Matrixtype.ttf"
	if ResourceLoader.exists(path):
		var f := load(path) as Font
		if f != null:
			if not f.has_char(0x221E):
				var sys_fb := SystemFont.new()
				sys_fb.font_names = PackedStringArray(["Segoe UI Symbol", "DejaVu Sans", "Arial", "sans-serif"])
				var fv := FontVariation.new()
				fv.base_font = f
				var fbs: Array[Font] = [ThemeDB.fallback_font, sys_fb]
				fv.fallbacks = fbs
				return fv
			return f
	var sys := SystemFont.new()
	sys.font_names = PackedStringArray(["Courier New", "Consolas", "monospace"])
	return sys


func _on_detent(level: int) -> void:
	_sfx(snd["detent"], -10.0, 0.9 + level * 0.15)


func _build_audio() -> void:
	for key in SFX_FILES:
		snd[key] = _load_sample(key)
	_build_echo_bus()
	_build_music()

	var hum_stream := _bed("hum")
	if hum_stream != null:
		_hum_player = AudioStreamPlayer.new()
		_hum_player.playback_type = AudioServer.PLAYBACK_TYPE_STREAM
		_hum_player.stream = hum_stream
		_hum_player.volume_db = -60.0
		_hum_player.bus = BUS_AMB
		add_child(_hum_player)
		_hum_player.play()

	var amb_stream := _bed("ambience")
	if amb_stream != null:
		_amb_player = AudioStreamPlayer.new()
		_amb_player.playback_type = AudioServer.PLAYBACK_TYPE_STREAM
		_amb_player.stream = amb_stream
		_amb_player.volume_db = -60.0
		_amb_player.bus = BUS_AMB
		add_child(_amb_player)
		_amb_player.play()

	var mach_stream := _bed("machine")
	if mach_stream != null:
		_machine = AudioStreamPlayer.new()
		_machine.playback_type = AudioServer.PLAYBACK_TYPE_STREAM
		_machine.stream = mach_stream
		_machine.volume_db = -60.0
		_machine.bus = BUS_AMB
		add_child(_machine)

	var breath_stream := _bed("breath")
	if breath_stream != null:
		_breath = AudioStreamPlayer.new()
		_breath.playback_type = AudioServer.PLAYBACK_TYPE_STREAM
		_breath.stream = breath_stream
		_breath.volume_db = -16.0
		_breath.bus = BUS_FX
		add_child(_breath)

	var pen_stream := _bed("pen_drag")
	if pen_stream != null:
		_pen_drag = AudioStreamPlayer.new()
		_pen_drag.playback_type = AudioServer.PLAYBACK_TYPE_STREAM
		_pen_drag.stream = pen_stream
		_pen_drag.volume_db = -60.0
		_pen_drag.bus = BUS_PEN
		add_child(_pen_drag)


func _build_echo_bus() -> void:
	for bname in [BUS_AMB, BUS_FX, BUS_PEN]:
		if AudioServer.get_bus_index(bname) == -1:
			AudioServer.add_bus()
			var bi := AudioServer.bus_count - 1
			AudioServer.set_bus_name(bi, bname)
			AudioServer.set_bus_send(bi, &"Master")
	if AudioServer.get_bus_index(ECHO_BUS) == -1:
		AudioServer.add_bus()
		var idx := AudioServer.bus_count - 1
		AudioServer.set_bus_name(idx, ECHO_BUS)
		AudioServer.set_bus_send(idx, BUS_FX)
		var rv := AudioEffectReverb.new()
		rv.room_size = ECHO_ROOM
		rv.damping = ECHO_DAMPING
		rv.wet = ECHO_WET
		rv.dry = 1.0
		rv.predelay_msec = ECHO_PREDELAY_MS
		rv.predelay_feedback = 0.3
		rv.spread = 1.0
		AudioServer.add_bus_effect(idx, rv)
	_echo_streams.clear()
	for key in ECHO_KEYS:
		var s: AudioStream = snd.get(key)
		if s != null:
			_echo_streams[s] = true


func _build_music() -> void:
	if AudioServer.get_bus_index(BUS_MUSIC) == -1:
		AudioServer.add_bus()
		var mi := AudioServer.bus_count - 1
		AudioServer.set_bus_name(mi, BUS_MUSIC)
		AudioServer.set_bus_send(mi, &"Master")
		var hp := AudioEffectHighPassFilter.new()
		hp.cutoff_hz = 110.0
		AudioServer.add_bus_effect(mi, hp)
		var comp := AudioEffectCompressor.new()
		comp.threshold = -24.0
		comp.ratio = 3.0
		comp.attack_us = 20.0
		comp.release_ms = 350.0
		comp.sidechain = BUS_FX
		AudioServer.add_bus_effect(mi, comp)
	if ClassDB.class_exists(&"AudioEffectHardLimiter"):
		var master := AudioServer.get_bus_index(&"Master")
		var has_limiter := false
		for i in AudioServer.get_bus_effect_count(master):
			if AudioServer.get_bus_effect(master, i).get_class() == "AudioEffectHardLimiter":
				has_limiter = true
		if not has_limiter:
			var lim: AudioEffect = ClassDB.instantiate(&"AudioEffectHardLimiter")
			AudioServer.add_bus_effect(master, lim)
	_music_duck(true)
	_music_player = AudioStreamPlayer.new()
	_music_player.playback_type = AudioServer.PLAYBACK_TYPE_STREAM
	_music_player.volume_db = -60.0
	_music_player.bus = BUS_MUSIC
	_music_player.finished.connect(_music_ended)
	add_child(_music_player)


func _music_duck(on: bool) -> void:
	var mi := AudioServer.get_bus_index(BUS_MUSIC)
	if mi == -1:
		return
	for i in AudioServer.get_bus_effect_count(mi):
		if AudioServer.get_bus_effect(mi, i) is AudioEffectCompressor:
			AudioServer.set_bus_effect_enabled(mi, i, on)


func _bus_db(v: float) -> float:
	return -80.0 if v <= 0.001 else linear_to_db(v)


func _music_bus_db() -> float:
	if music_vol <= 0.001:
		return -80.0
	return lerpf(MUSIC_SLIDER_MIN_DB, MUSIC_SLIDER_MAX_DB, clampf((music_vol - 0.1) / 0.9, 0.0, 1.0))


func _music_level_db() -> float:
	return MUSIC_DB if _music_settled else MUSIC_INTRO_DB


func _apply_volumes() -> void:
	var levels := {&"Master": _bus_db(master_vol), BUS_AMB: _bus_db(amb_vol), BUS_FX: _bus_db(fx_vol), BUS_PEN: _bus_db(fx_vol), BUS_MUSIC: _music_bus_db()}
	for bname in levels:
		var bi := AudioServer.get_bus_index(bname)
		if bi != -1:
			AudioServer.set_bus_volume_db(bi, float(levels[bname]))


func _hum_fade(on: bool) -> void:
	if _hum_player == null:
		return
	if _hum_tw != null and _hum_tw.is_valid():
		_hum_tw.kill()
	_hum_tw = create_tween()
	_hum_tw.tween_property(_hum_player, "volume_db", HUM_DB if on else -60.0, 2.0 if on else 1.2)


func _amb_fade_in() -> void:
	if _amb_player == null:
		return
	if _amb_tw != null and _amb_tw.is_valid():
		_amb_tw.kill()
	_amb_player.volume_db = -60.0
	if not _amb_player.playing:
		_amb_player.play()
	_amb_tw = create_tween()
	_amb_tw.tween_property(_amb_player, "volume_db", AMBIENCE_DB, 4.0)


func _machine_fade(on: bool) -> void:
	if _machine == null:
		return
	if _machine_tw != null and _machine_tw.is_valid():
		_machine_tw.kill()
	_machine_tw = create_tween()
	if on:
		if not _machine.playing:
			_machine.play()
		_machine_tw.tween_property(_machine, "volume_db", MACHINE_DB, 1.5)
	else:
		_machine_tw.tween_property(_machine, "volume_db", -60.0, 1.2)
		_machine_tw.tween_callback(_machine.stop)


func _menu_power(target: float, dur: float) -> Tween:
	var tw := create_tween().set_parallel(true)
	for svc in [screen_svc, term_svc, fin_svc]:
		if svc == null:
			continue
		var mat := (svc as SubViewportContainer).material as ShaderMaterial
		if mat != null:
			tw.tween_method(func(v: float) -> void: mat.set_shader_parameter("power", v), 1.0 - target, target, dur)
	return tw


func _menu_sounds(on: bool) -> void:
	_sfx(snd["clunk"], -9.0, 0.6 if not on else 0.8)
	if on:
		_sfx(snd["tv_on"], -16.0, 1.1)


func _open_menu() -> void:
	if menu_open or _menu_busy or booting:
		return
	_menu_busy = true
	menu_open = true
	_fin_focus(false)
	if pen_grabbed or pen_active_screen != "":
		_dock_pen()
	_menu_page = "main"
	_menu_sel = 0
	_menu_note = ""
	_music_duck(false)
	_menu_sounds(false)
	var tw := _menu_power(0.0, 0.3)
	tw.chain().tween_callback(_menu_show)


func _menu_show() -> void:
	var lsv := term_svc.get_child(0) as SubViewport
	var rsv := screen_svc.get_child(0) as SubViewport
	_menu_list = MenuList.new()
	_menu_list.font = _terminal_font()
	_menu_list.ink = INK
	_menu_list.ink_bright = INK_BRIGHT
	_menu_list.ink_dim = INK_DIM
	_menu_list.set_anchors_preset(Control.PRESET_FULL_RECT)
	_menu_list.mouse_filter = Control.MOUSE_FILTER_IGNORE
	lsv.add_child(_menu_list)
	_menu_icons = MenuIcons.new()
	_menu_icons.font = _terminal_font()
	_menu_icons.colors = [INK, INK, COL_SAME, COL_UP, COL_DOWN, INK, INK, COL_SAME, INK, COL_DOWN, COL_UP, INK, COL_DOWN, INK]
	_menu_icons.set_anchors_preset(Control.PRESET_FULL_RECT)
	_menu_icons.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rsv.add_child(_menu_icons)
	_menu_refresh()
	if fin_term != null:
		fin_term.set_paused(true)
	_menu_sounds(true)
	var tw := _menu_power(1.0, 0.35)
	tw.chain().tween_callback(func() -> void: _menu_busy = false)


func _close_menu(then_quit := false) -> void:
	if _menu_busy:
		return
	_menu_busy = true
	_menu_sounds(false)
	var tw := _menu_power(0.0, 0.3)
	tw.chain().tween_callback(func() -> void:
		if then_quit:
			_quit_sequence()
			return
		if is_instance_valid(_menu_list):
			_menu_list.queue_free()
		if is_instance_valid(_menu_icons):
			_menu_icons.queue_free()
		if fin_term != null:
			fin_term.set_paused(false)
		_menu_sounds(true)
		var tw2 := _menu_power(1.0, 0.35)
		tw2.chain().tween_callback(func() -> void:
			_music_duck(true)
			menu_open = false
			_menu_busy = false))


const MENU_LABELS := {"resume": "RESUME", "bindings": "BINDINGS", "audio": "AUDIO", "phosphor": "PHOSPHOR", "credits": "CREDITS",
	"endings": "ENDINGS", "reset": "RESET DATA", "quit": "QUIT"}
const MENU_KINDS := {"resume": 0, "bindings": 2, "audio": 3, "phosphor": 5, "credits": 6, "endings": 11, "reset": 12, "quit": 4}

func _menu_main_ids() -> Array:
	var ids: Array = ["resume", "bindings", "audio", "phosphor", "credits"]
	if not endings_got.is_empty():
		ids.append("endings")
	ids.append_array(["reset", "quit"])
	return ids


func _menu_back(from_page: String) -> void:
	if from_page == "reset_confirm":
		_menu_go("reset")
		_menu_sel = 1 if _reset_kind == "game" else (3 if _reset_kind == "training" else 2)
		_menu_refresh()
		return
	var ids := _menu_main_ids()
	_menu_go("main")
	_menu_sel = maxi(0, ids.find(from_page))
	_menu_refresh()


func _garble(text: String) -> String:
	var g := "▓▒░#%@&?█▄▀"
	var h := text.hash()
	var out := ""
	for i in text.length():
		if text[i] == " ":
			out += " "
		else:
			out += g[posmod(h + i * 31 + i * i * 7, g.length())]
	return out


func _menu_rows() -> Array:
	match _menu_page:
		"audio":
			return [["MASTER", _bar(master_vol), true], ["AMBIENCE", _bar(amb_vol), true], ["EFFECTS", _bar(fx_vol), true],
				["MUSIC", "ON" if music_on else "OFF", true], ["MUSIC LEVEL", _bar(music_vol), true],
				["TRACK", str(MUSIC_TRACKS[clampi(_music_idx, 0, MUSIC_TRACKS.size() - 1)]["title"]), true], ["BACK", "", true]]
		"bindings":
			return [["LEVERS, DIAL", "MOUSE DRAG", true], ["PEN DRAW", "LEFT MOUSE", true], ["PEN ERASE", "MIDDLE MOUSE", true],
				["PEN INK", "RIGHT MOUSE", true], ["PLAN MAP", "MIDDLE MOUSE / P", true], ["MAP LEVEL", "WHEEL / PGUP PGDN", true],
				["RECENTER MAP", "HOME / DBL CLICK", true], ["UP/DOWN MARKS", "U", true],
				["MANUAL / MENU", "M / ESC / TAB", true], ["BACK", "", true]]
		"endings":
			var rows: Array = []
			for e in ENDINGS:
				var d: Dictionary = e
				var got := _ending_got(str(d["id"]))
				rows.append([str(d["title"]) if got else _garble(str(d["title"])), "", true])
			rows.append(["BACK", "", true])
			return rows
	if _menu_page == "reset":
		return [["CANCEL", "", true], ["ERASE GAME DATA", "", true], ["ERASE ENDING DATA", "", true], ["ERASE TRAINING DATA", "", true]]
	if _menu_page == "reset_confirm":
		return [["CANCEL", "", true], ["CONFIRM", "", true]]
	if _menu_page == "phosphor":
		return [["TYPE", str(PHOSPHORS[phosphor]["name"]), true], ["BACK", "", true]]
	var out: Array = []
	for id in _menu_main_ids():
		out.append([str(MENU_LABELS[id]), "", true])
	return out


func _bar(v: float) -> String:
	var n := clampi(roundi(v * 10.0), 0, 10)
	return "[" + "#".repeat(n) + "-".repeat(10 - n) + "]"


func _menu_refresh() -> void:
	if _menu_list == null:
		return
	var titles := {"main": "SYSTEM", "audio": "AUDIO", "bindings": "BINDINGS", "phosphor": "PHOSPHOR", "reset": "RESET", "reset_confirm": {"game": "ERASE GAME DATA?", "endings": "ERASE ENDING DATA?", "training": "ERASE TRAINING DATA?"}[_reset_kind], "endings": "ENDINGS"}
	_menu_list.title = titles[_menu_page]
	_menu_list.rows = _menu_rows()
	_menu_list.sel = _menu_sel
	_menu_list.note = _menu_note
	_menu_list.centered = _menu_page == "main"
	if _menu_icons != null:
		_menu_icons.locked = false
		if _menu_page == "audio":
			_menu_icons.kind = 3
		elif _menu_page == "bindings":
			_menu_icons.kind = 2
		elif _menu_page == "phosphor":
			_menu_icons.kind = 5
		elif _menu_page == "reset":
			_menu_icons.kind = [12, 12, 11, 13][clampi(_menu_sel, 0, 3)]
		elif _menu_page == "reset_confirm":
			_menu_icons.kind = {"game": 12, "endings": 11, "training": 13}[_reset_kind]
		elif _menu_page == "endings":
			if _menu_sel < ENDINGS.size():
				var d: Dictionary = ENDINGS[_menu_sel]
				_menu_icons.kind = int(d["kind"])
				_menu_icons.locked = not _ending_got(str(d["id"]))
			else:
				_menu_icons.kind = 11
		else:
			var ids := _menu_main_ids()
			_menu_icons.kind = int(MENU_KINDS[ids[clampi(_menu_sel, 0, ids.size() - 1)]])
		_menu_icons.level = master_vol


func _menu_move(d: int) -> void:
	var rows := _menu_rows()
	var i := _menu_sel
	for n in rows.size():
		i = posmod(i + d, rows.size())
		if rows[i][2]:
			break
	if i != _menu_sel:
		_menu_sel = i
		_menu_note = ""
		_sfx(snd["detent"], -8.0, 1.0)
		_menu_refresh()


func _menu_go(page: String) -> void:
	_menu_page = page
	_menu_sel = 0
	_menu_note = ""
	_sfx(snd["button"], -6.0)
	_menu_refresh()


func _menu_adjust(d: int) -> void:
	if _menu_page == "phosphor":
		if _menu_sel == 0:
			phosphor = posmod(phosphor + d, PHOSPHORS.size())
			_apply_phosphor()
			_save_settings()
			_sfx(snd["detent"], -8.0, 1.0)
			_menu_refresh()
		return
	if _menu_page != "audio":
		return
	match _menu_sel:
		0: master_vol = clampf(snappedf(master_vol + 0.1 * float(d), 0.1), 0.0, 1.0)
		1: amb_vol = clampf(snappedf(amb_vol + 0.1 * float(d), 0.1), 0.0, 1.0)
		2: fx_vol = clampf(snappedf(fx_vol + 0.1 * float(d), 0.1), 0.0, 1.0)
		3:
			_music_toggle()
			_menu_refresh()
			return
		4: music_vol = clampf(snappedf(music_vol + 0.1 * float(d), 0.1), 0.0, 1.0)
		5:
			_music_cycle(d)
			_menu_refresh()
			return
		_: return
	_apply_volumes()
	_save_settings()
	_sfx(snd["detent"], -8.0, 0.9 + master_vol * 0.3)
	_menu_refresh()


func _menu_activate() -> void:
	match _menu_page:
		"main":
			var ids := _menu_main_ids()
			match str(ids[clampi(_menu_sel, 0, ids.size() - 1)]):
				"resume": _close_menu()
				"bindings": _menu_go("bindings")
				"audio": _menu_go("audio")
				"phosphor": _menu_go("phosphor")
				"credits": _menu_credits()
				"endings": _menu_go("endings")
				"reset":
					_menu_go("reset")
				"quit": _close_menu(true)
		"reset":
			if _menu_sel == 0:
				_menu_back("reset")
			else:
				_reset_kind = ["game", "endings", "training"][clampi(_menu_sel - 1, 0, 2)]
				_menu_go("reset_confirm")
		"reset_confirm":
			if _menu_sel == 0:
				_menu_back("reset_confirm")
			elif _reset_kind == "game":
				_reset_progress()
			elif _reset_kind == "training":
				_reset_training()
			else:
				_reset_endings()
		"audio":
			if _menu_sel == 6:
				_menu_back("audio")
			elif _menu_sel == 3 or _menu_sel == 5:
				_menu_adjust(1)
			else:
				var v: float = [master_vol, amb_vol, fx_vol, 0.0, music_vol][_menu_sel]
				_menu_adjust(1 if v < 0.99 else -10)
		"phosphor":
			if _menu_sel == 1:
				_menu_back("phosphor")
			else:
				_menu_adjust(1)
		"endings":
			if _menu_sel == ENDINGS.size():
				_menu_back("endings")
		"bindings":
			if _menu_sel == _menu_rows().size() - 1:
				_menu_back("bindings")


func _menu_credits() -> void:
	if _menu_busy:
		return
	_menu_busy = true
	_sfx(snd["button"], -6.0)
	var q := QuitScreen.new()
	q.font = _terminal_font()
	q.ink = _lamp_col
	q.credits_only = true
	q.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(q)
	q.tick.connect(func() -> void: _sfx(snd["button"], -30.0, 1.9))
	q.done.connect(func() -> void:
		q.queue_free()
		_menu_busy = false)


func _menu_input(event: InputEvent) -> void:
	if _menu_busy:
		return
	if event is InputEventKey and event.pressed and not event.echo:
		match (event as InputEventKey).keycode:
			KEY_ESCAPE:
				if _menu_page == "main":
					_close_menu()
				else:
					_menu_back(_menu_page)
			KEY_TAB:
				_close_menu()
			KEY_UP, KEY_W: _menu_move(-1)
			KEY_DOWN, KEY_S: _menu_move(1)
			KEY_LEFT, KEY_A: _menu_adjust(-1)
			KEY_RIGHT, KEY_D: _menu_adjust(1)
			KEY_ENTER, KEY_KP_ENTER, KEY_SPACE: _menu_activate()
	elif event is InputEventMouseMotion or event is InputEventMouseButton:
		var mouse := event as InputEventMouse
		if event is InputEventMouseButton and (event as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT and not (event as InputEventMouseButton).pressed:
			_bar_drag = false
		if _menu_list == null or not term_svc.get_global_rect().has_point(mouse.position):
			return
		var lp := _crt_content_pos(term_svc, mouse.position)
		if event is InputEventMouseButton:
			var wb := event as InputEventMouseButton
			if wb.pressed and (wb.button_index == MOUSE_BUTTON_WHEEL_UP or wb.button_index == MOUSE_BUTTON_WHEEL_DOWN) and _menu_list.overflows():
				_menu_list.scroll_by(-1 if wb.button_index == MOUSE_BUTTON_WHEEL_UP else 1)
				_sfx(snd["detent"], -12.0, 1.0)
				return
			if wb.pressed and wb.button_index == MOUSE_BUTTON_LEFT and _menu_list.bar_hit(lp):
				_bar_drag = true
				_menu_list.bar_set(lp.y)
				return
		if event is InputEventMouseMotion and _bar_drag:
			_menu_list.bar_set(lp.y)
			return
		var row := _menu_list.row_at(lp)
		if row < 0 or not _menu_rows()[row][2]:
			return
		if event is InputEventMouseMotion:
			if row != _menu_sel:
				_menu_sel = row
				_menu_note = ""
				_sfx(snd["detent"], -10.0, 1.0)
				_menu_refresh()
		elif (event as InputEventMouseButton).pressed:
			var mb := event as InputEventMouseButton
			if mb.button_index == MOUSE_BUTTON_LEFT:
				_menu_sel = row
				_menu_activate()
			elif mb.button_index == MOUSE_BUTTON_WHEEL_UP:
				if _menu_page == "bindings" or _menu_page == "endings":
					_menu_move(-1)
				else:
					_menu_sel = row
					_menu_adjust(1)
			elif mb.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				if _menu_page == "bindings" or _menu_page == "endings":
					_menu_move(1)
				else:
					_menu_sel = row
					_menu_adjust(-1)


func _cursor_image(shape: String) -> Image:
	var n := 32
	var ss := 3
	var img := Image.create(n, n, false, Image.FORMAT_RGBA8)
	var fill := _lamp_col.lerp(Color.WHITE, 0.48)
	var rim := Color(0.06, 0.035, 0.0, 1.0) if phosphor == 0 else Color(0.03, 0.04, 0.05, 1.0)
	var arrow := PackedVector2Array([Vector2(3, 2), Vector2(3, 24), Vector2(8.5, 19), Vector2(12, 27.5), Vector2(16, 25.8),
		Vector2(12.6, 17.6), Vector2(20, 17.6)])
	for y in n:
		for x in n:
			var cov_fill := 0.0
			var cov_rim := 0.0
			for sy in ss:
				for sx in ss:
					var p := Vector2(float(x) + (float(sx) + 0.5) / float(ss), float(y) + (float(sy) + 0.5) / float(ss))
					if shape == "arrow":
						var inside := Geometry2D.is_point_in_polygon(p, arrow)
						var dmin := 99.0
						for i in arrow.size():
							var q := Geometry2D.get_closest_point_to_segment(p, arrow[i], arrow[(i + 1) % arrow.size()])
							dmin = minf(dmin, p.distance_to(q))
						if inside and dmin > 0.9:
							cov_fill += 1.0
						elif inside or dmin < 1.8:
							cov_rim += 1.0
					else:
						var d := p.distance_to(Vector2(16, 16))
						if d < 2.4:
							cov_fill += 1.0
						elif (d > 7.2 and d < 9.2):
							cov_fill += 1.0
						elif (d > 5.6 and d <= 7.2) or (d >= 9.2 and d < 10.8) or (d >= 2.4 and d < 3.8):
							cov_rim += 1.0
			var total := float(ss * ss)
			var a_f := cov_fill / total
			var a_r := cov_rim / total
			var a := minf(1.0, a_f + a_r)
			if a > 0.0:
				var c := rim.lerp(fill, a_f / a)
				img.set_pixel(x, y, Color(c.r, c.g, c.b, a))
	return img


func _build_cursors() -> void:
	if not CUSTOM_CURSOR:
		return
	var arrow_tex := ImageTexture.create_from_image(_scaled_cursor(_cursor_image("arrow")))
	var grab_tex := ImageTexture.create_from_image(_scaled_cursor(_cursor_image("grab")))
	var mid := Vector2(16.0, 16.0) * CURSOR_SCALE
	if CURSOR_FOLLOW < 60.0:
		_cur_arrow = arrow_tex
		_cur_grab = grab_tex
		var blank_img := Image.create(2, 2, false, Image.FORMAT_RGBA8)
		blank_img.fill(Color(0, 0, 0, 0))
		var blank := ImageTexture.create_from_image(blank_img)
		for s in range(17):
			Input.set_custom_mouse_cursor(blank, s as Input.CursorShape, Vector2.ZERO)
		if _cur_sprite == null:
			_cur_layer = CanvasLayer.new()
			_cur_layer.layer = 128
			add_child(_cur_layer)
			_cur_sprite = Sprite2D.new()
			_cur_sprite.centered = false
			_cur_sprite.visible = false
			_cur_layer.add_child(_cur_sprite)
			_cur_pos = get_viewport().get_mouse_position()
		_cur_sprite.texture = _cur_arrow
		_cur_sprite.offset = -Vector2(3.0, 2.0) * CURSOR_SCALE
	else:
		Input.set_custom_mouse_cursor(arrow_tex, Input.CURSOR_ARROW, Vector2(3.0, 2.0) * CURSOR_SCALE)
		for shape in [Input.CURSOR_POINTING_HAND, Input.CURSOR_DRAG, Input.CURSOR_CAN_DROP, Input.CURSOR_MOVE]:
			Input.set_custom_mouse_cursor(grab_tex, shape, mid)
	for c in [stick, shifter, run_switch, clamp_lever, pen_dock]:
		if c != null:
			(c as Control).mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND


func _update_cursor(delta: float) -> void:
	if _cur_sprite == null:
		return
	var vis := Input.mouse_mode == Input.MOUSE_MODE_VISIBLE and _cur_inside
	_cur_sprite.visible = vis
	var mp := get_viewport().get_mouse_position()
	if not vis:
		_cur_pos = mp
		_cur_vel = Vector2.ZERO
		return
	var dt := clampf(delta, 0.001, 0.05)
	var prev := _cur_pos
	_cur_pos = _cur_pos.lerp(mp, 1.0 - exp(-dt * CURSOR_FOLLOW))
	_cur_vel = _cur_vel.lerp((_cur_pos - prev) / dt, 1.0 - exp(-dt * 20.0))
	var grab := false
	var hov := get_viewport().gui_get_hovered_control()
	if hov != null:
		var cs := hov.get_cursor_shape(hov.get_local_mouse_position())
		grab = cs == Control.CURSOR_POINTING_HAND or cs == Control.CURSOR_DRAG or cs == Control.CURSOR_CAN_DROP or cs == Control.CURSOR_MOVE
	if grab:
		_cur_sprite.texture = _cur_grab
		_cur_sprite.offset = -Vector2(16.0, 16.0) * CURSOR_SCALE
	else:
		_cur_sprite.texture = _cur_arrow
		_cur_sprite.offset = -Vector2(3.0, 2.0) * CURSOR_SCALE
	var target := 0.0 if grab else clampf(_cur_vel.x * 0.0003 * CURSOR_TILT, -0.35, 0.35)
	_cur_lean = lerpf(_cur_lean, target, 1.0 - exp(-dt * 12.0))
	_cur_sprite.position = _cur_pos
	_cur_sprite.rotation = _cur_lean


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_MOUSE_EXIT:
		_cur_inside = false
	elif what == NOTIFICATION_WM_MOUSE_ENTER:
		_cur_inside = true


func _scaled_cursor(img: Image) -> Image:
	if not is_equal_approx(CURSOR_SCALE, 1.0):
		img.resize(int(32.0 * CURSOR_SCALE), int(32.0 * CURSOR_SCALE), Image.INTERPOLATE_LANCZOS)
	return img


func _crt_content_pos(svc: SubViewportContainer, global_pos: Vector2) -> Vector2:
	var r := svc.get_global_rect()
	if r.size.x < 1.0 or r.size.y < 1.0:
		return global_pos - r.position
	var mat := svc.material as ShaderMaterial
	var curv := 0.0
	var iso := 0.0
	if mat != null:
		curv = float(mat.get_shader_parameter("curvature"))
		iso = float(mat.get_shader_parameter("iso_bend"))
	var cc := (global_pos - r.position) / r.size - Vector2(0.5, 0.5)
	var asp := r.size.x / r.size.y
	var sc := Vector2.ONE.lerp(Vector2(asp, 1.0) / maxf(asp, 1.0), iso)
	var pb := cc * sc
	var pc := 0.5 * sc
	var zoom := 1.0 + curv * 2.0 * pc.dot(pc)
	var uv := Vector2(0.5, 0.5) + cc * (1.0 + pb.dot(pb) * curv * 2.0) / zoom
	return uv * r.size


func _quit_sequence() -> void:
	var web := OS.has_feature("web")
	var q := QuitScreen.new()
	q.font = _terminal_font()
	q.ink = _lamp_col
	q.web_build = web
	q.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(q)
	var tw := create_tween().set_parallel(true)
	for pl in [_hum_player, _amb_player, _machine]:
		if pl != null:
			tw.tween_property(pl, "volume_db", -60.0, 2.5)
	if _music_player != null and _music_player.playing:
		if _music_tw != null and _music_tw.is_valid():
			_music_tw.kill()
		tw.tween_property(_music_player, "volume_db", MUSIC_INTRO_DB, 3.0)
	q.tick.connect(func() -> void: _sfx(snd["button"], -30.0, 1.9))
	q.leaving.connect(func() -> void:
		if _music_player != null:
			create_tween().tween_property(_music_player, "volume_db", -60.0, 0.9))
	_sfx(snd["breaker"], -8.0, 0.8)
	q.done.connect(func() -> void:
		if web:
			q.set_process(false)
			q.set_process_input(false)
		else:
			get_tree().quit())


func _start_intro() -> void:
	var veil := ColorRect.new()
	veil.color = Color(0.015, 0.01, 0.0, 1.0)
	veil.set_anchors_preset(Control.PRESET_FULL_RECT)
	veil.mouse_filter = Control.MOUSE_FILTER_IGNORE
	veil.z_index = 3000
	add_child(veil)
	_music_start()
	_amb_fade_in()
	if DESKTOP_CONTRACT and not OS.has_feature("web") and not _contract_done:
		_show_contract(veil)
		return
	_lift_veil(veil, INTRO_BLACK_TIME, INTRO_LIFT_TIME, Callable(), true)


func _phosphor_bright() -> Color:
	return (PHOSPHORS[clampi(phosphor, 0, PHOSPHORS.size() - 1)]["tint"] as Color).lerp(Color.WHITE, 0.35)


func _tut_wanted() -> bool:
	if not TUTORIAL_ON:
		return false
	if training_replay:
		return true
	return not training_done and shift_no == FIRST_SHIFT_NO


func _tut_save_done() -> void:
	training_done = true
	training_replay = false
	var cf := ConfigFile.new()
	cf.load(SAVE_PATH)
	cf.set_value("training", "done", true)
	cf.set_value("training", "replay", false)
	cf.save(SAVE_PATH)


func _tut_start() -> void:
	if not _tut_wanted():
		return
	var o := TutPingScr.new()
	o.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(o)
	_tut_ping = o
	if pen_overlay != null:
		pen_overlay.z_index = 2001
	_tut_show(T_POWER)


func _tut_end() -> void:
	_tut = -1
	_tut_save_done()
	_tut_prepare(-1)
	if is_instance_valid(_tut_ping):
		_tut_ping.queue_free()
	_tut_ping = null
	if pen_overlay != null:
		pen_overlay.z_index = 0
	if fin_term != null:
		fin_term.set_tutorial(false)


func _hue_gap(a: Color, b: Color) -> float:
	var d := absf(a.h - b.h)
	return minf(d, 1.0 - d)


func _tut_tint() -> Color:
	var t: Color = PHOSPHORS[clampi(phosphor, 0, PHOSPHORS.size() - 1)]["tint"]
	return t


func _tut_pen_index() -> int:
	var tint := _tut_tint()
	var best := 1
	var best_d := -1.0
	for k in range(1, 4):
		var ink: Color = PEN_INKS[k]["col"]
		var d := _hue_gap(ink, tint)
		if d > best_d:
			best_d = d
			best = k
	return best


func _tut_cols() -> Dictionary:
	var tint := _tut_tint()
	var pen_col: Color = PEN_INKS[_tut_pen_index()]["col"]
	var desat := tint.s < 0.3
	var ranked: Array = []
	for k in TUT_PALETTE.size():
		var c: Color = TUT_PALETTE[k]
		if _hue_gap(c, pen_col) < 0.1:
			continue
		var d := 0.5 if desat else _hue_gap(c, tint)
		ranked.append([d - float(k) * 0.001, c])
	ranked.sort_custom(func(a: Array, b: Array) -> bool: return float(a[0]) > float(b[0]))
	var first: Color = (ranked[0] as Array)[1]
	var second: Color = first
	for r in ranked:
		var rc: Color = (r as Array)[1]
		if _hue_gap(rc, first) >= 0.1:
			second = rc
			break
	return {"text": first.lerp(Color.WHITE, 0.2), "line1": first, "line2": second}


func _tut_text_col() -> Color:
	var c: Color = _tut_cols()["text"]
	return c


func _tut_route_for(i: int) -> Array:
	var here := _here()
	if not (_t_depth.has(here) and _t_depth.has(pack_pos) and _t_depth.has(m_drop) and _t_depth.has(m_pack)):
		return []
	match i:
		T_MARK_X, T_MARK_O, T_TRACE:
			return [_tree_path(here, m_pack), _tree_path(m_pack, m_drop)]
		T_TO_PACK:
			return [_tree_path(here, pack_pos)]
		T_TO_DROP:
			return [_tree_path(here, m_drop)]
	return []


func _tut_set_route(i: int) -> void:
	_tut_legs = _tut_route_for(i)
	_tut_route = []
	for k in _tut_legs.size():
		var leg: Array = _tut_legs[k]
		_tut_route += leg if k == 0 else leg.slice(1)
	if screen != null:
		screen.tut_legs = _tut_legs


func _tut_multilevel() -> bool:
	for c in _tut_route:
		if (c as Vector3i).y != _here().y:
			return true
	return false


func _tut_off_view() -> bool:
	for c in _tut_route:
		if (c as Vector3i).y != screen.view_level:
			return true
	return false


func _tut_shift_dir() -> int:
	if _tut != T_TO_PACK and _tut != T_TO_DROP:
		return 0
	var here := _here()
	var k := _tut_route.find(here)
	if k < 0 or k + 1 >= _tut_route.size():
		return 0
	var nxt: Vector3i = _tut_route[k + 1]
	return signi(nxt.y - here.y)


func _tut_targets(i: int) -> Array:
	match i:
		T_POWER:
			return [sys_switch]
		T_COORDS:
			return [term_svc, fin_svc, screen_svc]
		T_LEVELS, T_ARROWS:
			return [screen_svc, shifter]
		T_PEN:
			return [pen_dock]
		T_MARK_X:
			return [screen_svc, shifter] if screen.view_level != m_pack.y else [screen_svc]
		T_MARK_O:
			return [screen_svc, shifter] if screen.view_level != m_drop.y else [screen_svc]
		T_TRACE:
			return [screen_svc, shifter] if _tut_off_view() else [screen_svc]
		T_SAFETY:
			return [run_switch]
		T_TO_PACK, T_TO_DROP:
			return [stick, shifter] if _tut_shift_dir() != 0 else [stick]
		T_GRAB, T_RELEASE:
			return [clamp_lever, dial]
	return []


func _tut_lit(i: int) -> Array:
	if i < T_COORDS:
		return []
	var base: Array = [term_svc, fin_svc, _map_block]
	if i <= T_TRACE:
		return base + [pen_dock, shifter]
	if i == T_SAFETY:
		return base + [run_switch]
	return base + [stick, shifter, clamp_lever, dial, run_switch]


func _tut_lines(i: int) -> Array:
	var lv_plan := ["THE ROUTE CHANGES LEVEL.", "PAGE UP / PAGE DOWN CHANGES THE MAP LEVEL."] if _tut_multilevel() else []
	var lv_pack := ["THE LINE CHANGES LEVEL. USE THE Z-LEVEL CONTROL TO CHANGE LEVEL."] if _tut_multilevel() else []
	var lv_drop := ["THE LINE CHANGES LEVEL. USE Z-LEVEL CONTROL TO CHANGE LEVEL."] if _tut_multilevel() else []
	match i:
		T_COORDS:
			return ["NOTE THE PACKAGE AND DROP COORDINATES.", "CLICK THE TERMINAL TO CONTINUE."]
		T_LEVELS:
			return ["USE THE Z-LEVEL CONTROLS TO CHANGE THE MAP LEVEL.", "GO TO ANOTHER LEVEL, THEN RETURN TO THE CRANE LEVEL."]
		T_ARROWS:
			return ["A GREEN ARROW ABOVE A DOT MEANS THE CRANE CAN GO UP FROM THAT POINT.", "A RED ARROW MEANS THE CRANE CAN GO DOWN FROM THAT POINT.", "TAP THE TERMINAL TO CONTINUE."]
		T_PEN:
			return ["PLANNING ON.", "TAKE THE PEN."]
		T_MARK_X:
			return ["MARK THE PACKAGE POSITION ON THE MAP.", "HOLD THE LEFT BUTTON TO DRAW. THE RIGHT BUTTON CHANGES THE INK COLOR."]
		T_MARK_O:
			return ["NOW MARK THE DROP POSITION."] + lv_plan
		T_TRACE:
			return ["TRACE THE DOTTED LINE FROM THE CRANE TO THE PACKAGE, THEN TO THE DROP. I RECOMMEND ALTERNATING COLORS.", "THE DOTTED LINE IS FOR TRAINING PURPOSES ONLY."] + lv_plan
		T_SAFETY:
			return ["ROUTE PLANNED.", "DISABLE THE SAFETY WHEN READY."]
		T_TO_PACK:
			return ["SAFETY DISABLED. THE CRANE IS LIVE.", "MOVE THE CRANE WITH THE STICK.", "FOLLOW THE TRACED LINE TO THE PACKAGE."] + lv_pack
		T_GRAB:
			return ["PACKAGE REACHED.", "FLIP THE CLAMP LEVER TO GRAB THE PACKAGE."]
		T_TO_DROP:
			return ["PACKAGE CLAMPED.", "FOLLOW THE PATH TO THE DROP POINT."] + lv_drop
		T_RELEASE:
			return ["DROP POINT REACHED.", "FLIP THE CLAMP LEVER TO RELEASE THE PACKAGE."]
		TUT_LAST + 1:
			if state == State.DONE:
				return ["FIRST DELIVERY COMPLETE.", "THE SHIFT IS OVER. POWER OFF AND PROGRESS TO THE NEXT SHIFT."]
			return ["FIRST DELIVERY COMPLETE.", "THE NEXT PARCEL IS LISTED ABOVE. PLAN, DRIVE, CLAMP AND DROP THE SAME WAY.", "WHEN THE SHIFT ENDS, POWER OFF AND PROGRESS TO THE NEXT SHIFT."]
	return []


func _tut_hint_lines(key: String) -> Array:
	match key:
		"clamp_empty":
			return ["THE CLAMP CLOSED ON NOTHING.", "YOU ARE NOT OVER THE PACKAGE. FOLLOW THE PATH."]
		"wrong_drop":
			return ["THE PACKAGE WAS NOT RELEASED AT THE DROP.", "PICK IT UP AGAIN AND CARRY IT TO THE DROP."]
		"planning_off":
			return ["PLANNING IS OFF.", "PRESS P OR MIDDLE-CLICK THE MAP TO TURN IT ON."]
		"level_pack":
			return ["THE PACKAGE IS ON ANOTHER LEVEL.", "CHANGE THE MAP LEVEL TO FIND IT."]
		"level_drop":
			return ["THE DROP IS ON ANOTHER LEVEL.", "CHANGE THE MAP LEVEL TO FIND IT."]
		"level_trace":
			return ["PART OF THE LINE IS ON ANOTHER LEVEL.", "CHANGE THE MAP LEVEL AND TRACE IT THERE TOO."]
		"shift_up", "shift_down":
			return ["LEVEL CHANGE AT THIS CELL."]
	return []


func _tut_prepare(i: int) -> void:
	if screen == null:
		return
	var mode := ""
	match i:
		T_MARK_X:
			mode = "x"
		T_MARK_O:
			mode = "o"
		T_TRACE, T_TO_PACK, T_TO_DROP:
			mode = "route"
	screen.tut_mode = mode
	screen.tut_x = m_pack
	screen.tut_o = m_drop
	if i >= T_MARK_X and i <= T_TRACE or i == T_TO_PACK or i == T_TO_DROP:
		_tut_set_route(i)
	else:
		_tut_set_route(-1)
	_tut_bases = {}
	for lv in screen.pen_strokes:
		_tut_bases[lv] = (screen.pen_strokes[lv] as Array).size()
	screen.queue_redraw()


func _tut_show(i: int, flip := true) -> void:
	if i > TUT_LAST:
		if i == TUT_LAST + 1:
			_tut_print(i, false)
		_tut_end()
		return
	_tut = i
	_tut_said = {}
	_tut_away = false
	_tut_sd_prev = 0
	if i == T_ARROWS and screen != null:
		screen.show_updown = true
	if i == T_MARK_X:
		_set_pen_ink(_tut_pen_index())
	if i == T_PEN and (pen_grabbed or pen_active_screen != ""):
		_tut_show(T_MARK_X)
		return
	_tut_prepare(i)
	if is_instance_valid(_tut_ping):
		_tut_ping.targets = _tut_targets(i)
		_tut_ping.lit = _tut_lit(i)
	if fin_term != null:
		fin_term.set_tutorial(true)
	if i > T_COORDS:
		_tut_print(i, flip)


func _tut_flip() -> void:
	for k in term._rows_visible():
		term.add_text("")


func _tut_gaps(lines: Array, head: int) -> int:
	var need := head
	for ln in lines:
		need += term.row_count(String(ln))
	var vis: int = term._rows_visible()
	if need + lines.size() <= vis:
		return lines.size()
	if need + 1 <= vis:
		return 1
	return 0


func _tut_print(i: int, flip := true) -> void:
	var col := _tut_text_col()
	if flip and i >= T_LEVELS and i <= TUT_LAST:
		_q_call(_tut_flip, 0.3)
	else:
		_q_rule(0.4)
	var lines := _tut_lines(i)
	var gaps := _tut_gaps(lines, 1 if i <= TUT_LAST else 0)
	if i <= TUT_LAST:
		_q_text("STEP  %d / %d" % [i, TUT_LAST], 0.8, col)
	for k in lines.size():
		if gaps >= lines.size() or (gaps == 1 and k == 0):
			_q_gap()
		_q_text(String(lines[k]), 0.9, col)


func _tut_hint(key: String) -> void:
	var col := _tut_text_col()
	var lines := _tut_hint_lines(key)
	var gaps := _tut_gaps(lines, 0)
	for k in lines.size():
		if gaps >= lines.size() or (gaps == 1 and k == 0):
			_q_gap()
		_q_text(String(lines[k]), 0.8, col)


func _tut_hint_once(key: String) -> void:
	if _tut_said.has(key):
		return
	_tut_said[key] = true
	_tut_hint(key)


func _tut_orders_ready() -> void:
	if _tut == T_COORDS:
		_tut_print(T_COORDS)


func _tut_tick() -> void:
	if is_instance_valid(_tut_ping):
		_tut_ping.visible = not menu_open and not (manual_layer != null and manual_layer.visible)
		var t := _tut_targets(_tut)
		if t != _tut_ping.targets:
			_tut_ping.targets = t
	var c := _tut_cols()
	var ct: Color = c["text"]
	var c1: Color = c["line1"]
	var c2: Color = c["line2"]
	if screen != null:
		screen.tut_col = c1
		screen.tut_cols = [c2] if _tut == T_TO_DROP else [c1, c2]
	if fin_term != null:
		fin_term.set_tut_col(ct)
	var sd := _tut_shift_dir()
	if sd != 0 and _tut_sd_prev == 0:
		_tut_hint("shift_up" if sd > 0 else "shift_down")
	_tut_sd_prev = sd


func _tut_event(ev: String) -> void:
	if _tut < 0:
		return
	var i: int = TUT_EVENT_STEP.get(ev, -1)
	if ev == "pen" and _tut < T_PEN:
		return
	if i >= _tut:
		_tut_show(i + 1)


func _tut_wants_ack() -> bool:
	return (_tut == T_COORDS or _tut == T_ARROWS) and _queue.is_empty() and not booting and not menu_open


func _tut_ack() -> void:
	if not _tut_wants_ack():
		return
	_sfx(snd["button"], -10.0)
	_tut_event("ack_coords" if _tut == T_COORDS else "ack_arrows")


func _tut_on_view() -> void:
	if _tut != T_LEVELS or screen == null:
		return
	if screen.view_level != crane_level:
		_tut_away = true
	elif _tut_away:
		_tut_event("levels")


func _tut_arrived() -> void:
	if _tut != T_TO_PACK and _tut != T_TO_DROP:
		return
	if _tut == T_TO_PACK and _here() == pack_pos:
		_tut_event("at_pack")
	elif _tut == T_TO_DROP and _here() == m_drop:
		_tut_event("at_drop")
	else:
		_tut_set_route(_tut)
		screen.queue_redraw()


func _tut_near(list: Array, base: int, centre: Vector2) -> bool:
	for k in range(base, list.size()):
		for q in (list[k] as Dictionary)["pts"]:
			if (q as Vector2).distance_to(centre) <= 0.75:
				return true
	return false


func _tut_coverage() -> float:
	var samples: Array = []
	for i in range(1, _tut_route.size()):
		var a: Vector3i = _tut_route[i - 1]
		var b: Vector3i = _tut_route[i]
		if a.y != b.y:
			continue
		var pa := Vector2(float(a.x), float(a.z))
		var pb := Vector2(float(b.x), float(b.z))
		samples.append([a.y, pa])
		samples.append([a.y, pa.lerp(pb, 0.5)])
	if samples.is_empty():
		return 1.0
	var hit := 0
	for s in samples:
		var sm: Array = s
		var lv: int = sm[0]
		var list: Array = screen.pen_strokes.get(lv, [])
		if _tut_near_pt(list, int(_tut_bases.get(lv, 0)), sm[1], 0.65):
			hit += 1
	return float(hit) / float(samples.size())


func _tut_near_pt(list: Array, base: int, centre: Vector2, radius: float) -> bool:
	for k in range(base, list.size()):
		for q in (list[k] as Dictionary)["pts"]:
			if (q as Vector2).distance_to(centre) < radius:
				return true
	return false


func _tut_stroke() -> void:
	if _tut < T_MARK_X or _tut > T_TRACE or screen == null:
		return
	var lv: int = screen.view_level
	var list: Array = screen.pen_strokes.get(lv, [])
	var base := int(_tut_bases.get(lv, 0))
	if _tut == T_MARK_X:
		if lv != m_pack.y:
			_tut_hint_once("level_pack")
		elif _tut_near(list, base, Vector2(float(m_pack.x), float(m_pack.z))):
			_tut_event("mark_x")
	elif _tut == T_MARK_O:
		if lv != m_drop.y:
			_tut_hint_once("level_drop")
		elif _tut_near(list, base, Vector2(float(m_drop.x), float(m_drop.z))):
			_tut_event("mark_o")
	else:
		if _tut_coverage() >= 0.7:
			_tut_event("traced")
		elif _tut_off_view():
			_tut_hint_once("level_trace")


func _show_title(veil: ColorRect) -> float:
	var card := TitleScr.new()
	card.font = _terminal_font()
	card.ink = _phosphor_bright()
	card.line_a = TITLE_LINE_A
	card.line_b = TITLE_LINE_B
	card.delay = TITLE_DELAY
	card.type_time = TITLE_TYPE_TIME
	card.hold_time = TITLE_HOLD_TIME
	card.erase_time = TITLE_ERASE_TIME
	card.size_frac = TITLE_SIZE
	card.big_scale = TITLE_V_SCALE
	card.step = TITLE_STEP
	card.set_anchors_preset(Control.PRESET_FULL_RECT)
	card.tick.connect(func() -> void: _sfx(snd["button"], -24.0, 1.7))
	card.finished.connect(card.queue_free)
	veil.add_child(card)
	return card.total_time()


func _lift_veil(veil: ColorRect, black: float, lift: float, then := Callable(), title := false) -> void:
	if title and TITLE_SHOW:
		black = maxf(black, _show_title(veil) + 0.4)
	var tw := create_tween()
	tw.tween_interval(black)
	tw.tween_callback(_music_settle)
	tw.tween_property(veil, "color:a", 0.0, lift)
	tw.tween_callback(veil.queue_free)
	if then.is_valid():
		tw.tween_callback(then)


func _show_contract(veil: ColorRect) -> void:
	_contract_layer = CanvasLayer.new()
	_contract_layer.layer = 50
	add_child(_contract_layer)
	var page := ContractScr.new()
	page.set("font", _terminal_font())
	page.set("date_text", _date_long())
	page.set("name_max", OPERATOR_NAME_MAX + 8)
	page.set("sig_w", float(CONTRACT_SIG_WIDTH))
	page.set("pen_lean", PEN_LEAN)
	page.connect("sfx", _contract_sfx)
	page.connect("finished", func(n: String, no: String) -> void: _contract_signed(page, veil, n, no))
	_contract_layer.add_child(page)
	_contract_open = true


func _contract_sfx(key: String) -> void:
	match key:
		"clunk":
			_sfx(snd["clunk"], -8.0, 0.8)
		"thump":
			_sfx(snd["clunk"], -6.0, 0.6)
		_:
			_sfx(snd["button"], -8.0)


func _contract_signed(page: Control, veil: ColorRect, n: String, no: String) -> void:
	operator_name = _plain(n).left(OPERATOR_NAME_MAX).strip_edges()
	operator_no = _plain(no).left(12).strip_edges()
	_contract_done = true
	_save_contract()
	_new_shift(true, false)
	var tw := create_tween()
	tw.tween_property(page, "modulate:a", 0.0, CONTRACT_FADE_TIME)
	tw.tween_callback(func() -> void:
		_contract_open = false
		if _contract_layer != null:
			_contract_layer.queue_free()
			_contract_layer = null
		_lift_veil(veil, CONTRACT_BLACK_AFTER, INTRO_LIFT_TIME, Callable(), true))


func _build_next_button() -> Button:
	var b := Button.new()
	b.text = "NEXT SHIFT"
	b.visible = false
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(150, 44)
	b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	b.add_theme_font_override("font", _terminal_font())
	b.add_theme_font_size_override("font_size", 15)
	b.add_theme_color_override("font_color", INK_BRIGHT)
	b.add_theme_color_override("font_hover_color", Color("0b0a08"))
	b.add_theme_color_override("font_pressed_color", Color("0b0a08"))
	b.add_theme_stylebox_override("normal", _box(Color("141412"), INK, 10, 2, 8))
	b.add_theme_stylebox_override("hover", _box(INK, INK, 10, 2, 8))
	b.add_theme_stylebox_override("pressed", _box(INK_BRIGHT, INK_BRIGHT, 10, 2, 8))
	b.add_theme_stylebox_override("disabled", _box(Color("141412"), Color(INK, 0.35), 10, 2, 8))
	b.pressed.connect(_next_shift_pressed)
	return b


func _update_next_btn() -> void:
	if _next_btn == null:
		return
	var want := state == State.DONE and _queue.is_empty() and not _next_busy and not menu_open \
		and not _contract_open and not AUTO_NEXT_SHIFT
	if want == _next_btn.visible:
		return
	_next_btn.visible = want
	if _next_pulse_tw != null and _next_pulse_tw.is_valid():
		_next_pulse_tw.kill()
	_next_btn.modulate = Color.WHITE
	if want:
		_next_pulse_tw = create_tween().set_loops()
		_next_pulse_tw.tween_property(_next_btn, "modulate:a", 0.62, 0.9).set_trans(Tween.TRANS_SINE)
		_next_pulse_tw.tween_property(_next_btn, "modulate:a", 1.0, 0.9).set_trans(Tween.TRANS_SINE)


func _next_shift_pressed() -> void:
	if _next_busy or state != State.DONE or menu_open or _sys_busy or _menu_busy:
		return
	if _pending_ending != "":
		_play_ending()
		return
	_next_busy = true
	_update_next_btn()
	_sfx(snd["breaker"], -5.0)
	if manual_layer != null and manual_layer.visible:
		_set_manual(false)
	if system_on:
		_shutdown_system()
	var veil := ColorRect.new()
	veil.color = Color(0.015, 0.01, 0.0, 0.0)
	veil.set_anchors_preset(Control.PRESET_FULL_RECT)
	veil.mouse_filter = Control.MOUSE_FILTER_STOP
	veil.z_index = 3000
	add_child(veil)
	var mi := AudioServer.get_bus_index(&"Master")
	create_tween().tween_method(func(v: float) -> void: AudioServer.set_bus_volume_db(mi, v), _bus_db(master_vol), -70.0, NEXT_DAY_FADE_TIME)
	var tw := create_tween()
	tw.tween_property(veil, "color:a", 1.0, NEXT_DAY_FADE_TIME)
	tw.tween_callback(_next_day_setup.bind(veil))
	tw.tween_interval(NEXT_DAY_BLACK_TIME)
	tw.tween_callback(_next_day_lift.bind(veil))


func _next_day_setup(veil: ColorRect) -> void:
	if _music_tw != null and _music_tw.is_valid():
		_music_tw.kill()
	if _music_player != null:
		_music_player.stop()
	if _amb_tw != null and _amb_tw.is_valid():
		_amb_tw.kill()
	if _amb_player != null:
		_amb_player.volume_db = -60.0
	_new_shift(true, true)
	_save_progress()
	if NEXT_DAY_CAPTION:
		var cap := Label.new()
		cap.text = _date_long().to_upper()
		cap.add_theme_font_override("font", _terminal_font())
		cap.add_theme_font_size_override("font_size", 22)
		cap.add_theme_color_override("font_color", INK)
		cap.set_anchors_preset(Control.PRESET_FULL_RECT)
		cap.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		cap.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		cap.mouse_filter = Control.MOUSE_FILTER_IGNORE
		cap.modulate.a = 0.0
		veil.add_child(cap)
		var ct := create_tween()
		ct.tween_property(cap, "modulate:a", 1.0, 0.6)
		ct.tween_interval(maxf(0.0, NEXT_DAY_BLACK_TIME - 1.8))
		ct.tween_property(cap, "modulate:a", 0.0, 0.6)


func _next_day_lift(veil: ColorRect) -> void:
	_apply_volumes()
	_music_settled = false
	_music_start()
	_amb_fade_in()
	_lift_veil(veil, 0.0, NEXT_DAY_LIFT_TIME, func() -> void: _next_busy = false)


func _music_pick() -> int:
	if _music_bag.is_empty():
		for i in MUSIC_TRACKS.size():
			_music_bag.append(i)
		_music_bag.shuffle()
		if _music_bag.size() > 1 and int(_music_bag[0]) == _music_idx:
			_music_bag.push_back(_music_bag.pop_front())
	return int(_music_bag.pop_front())


func _music_play(idx: int) -> void:
	if _music_player == null:
		return
	_music_idx = idx
	var path := str(MUSIC_TRACKS[idx]["path"])
	if not ResourceLoader.exists(path):
		return
	var st := load(path) as AudioStream
	if st == null:
		return
	if st is AudioStreamOggVorbis:
		(st as AudioStreamOggVorbis).loop = false
	if _music_tw != null and _music_tw.is_valid():
		_music_tw.kill()
	_music_player.stream = st
	_music_player.volume_db = -60.0
	_music_player.play(MUSIC_START_S)
	_music_tw = create_tween()
	_music_tw.tween_property(_music_player, "volume_db", _music_level_db(), 3.0)


func _music_start() -> void:
	if music_on:
		_music_play(_music_pick())
	else:
		_music_idx = _music_pick()


func _music_settle() -> void:
	_music_settled = true
	if _music_player == null or not _music_player.playing:
		return
	if _music_tw != null and _music_tw.is_valid():
		_music_tw.kill()
	_music_tw = create_tween()
	_music_tw.tween_property(_music_player, "volume_db", MUSIC_DB, MUSIC_SETTLE_TIME)


func _music_ended() -> void:
	if music_on:
		_music_play(_music_pick())


func _music_fade_out(then: Callable) -> void:
	if _music_player == null or not _music_player.playing:
		then.call()
		return
	if _music_tw != null and _music_tw.is_valid():
		_music_tw.kill()
	_music_tw = create_tween()
	_music_tw.tween_property(_music_player, "volume_db", -60.0, 0.45)
	_music_tw.tween_callback(func() -> void:
		_music_player.stop()
		then.call())


func _music_cycle(d: int) -> void:
	var n := MUSIC_TRACKS.size()
	var nxt := posmod(_music_idx + (1 if d >= 0 else -1), n)
	_sfx(snd["detent"], -8.0, 1.0)
	if not music_on:
		_music_idx = nxt
		return
	_music_fade_out(func() -> void: _music_play(nxt))
	_music_idx = nxt


func _music_toggle() -> void:
	music_on = not music_on
	_sfx(snd["button"], -8.0)
	_save_settings()
	if music_on:
		_music_play(_music_idx if _music_idx >= 0 else _music_pick())
	else:
		_music_fade_out(func() -> void: pass)


func _save_game() -> void:
	var ok := _save_progress()
	_menu_note = "SAVED  FUNDS %d" % funds if ok else "SAVE FAILED"
	_sfx(snd["button"], -4.0)
	_sfx(snd["latch"], -8.0, 1.2)
	if _menu_icons != null:
		_menu_icons.flash = 1.0
	_menu_refresh()


func _save_progress() -> bool:
	var cf := ConfigFile.new()
	cf.load(SAVE_PATH)
	cf.set_value("game", "shift_no", shift_no)
	cf.set_value("game", "shift_seed", _shift_seed)
	cf.set_value("game", "funds", funds)
	cf.set_value("game", "debt", debt)
	cf.set_value("game", "rogue_taken", rogue_taken)
	var lost: Array = []
	for e in hot_lost:
		var ent: Dictionary = (e as Dictionary).duplicate()
		if int(ent.get("on", 0)) >= _shift_num():
			ent["shown"] = false
		lost.append(ent)
	cf.set_value("game", "hot_lost", lost)
	return cf.save(SAVE_PATH) == OK


func _clear_run_progress() -> void:
	var cf := ConfigFile.new()
	if cf.load(SAVE_PATH) != OK:
		return
	for k in ["shift_no", "shift_seed", "funds", "debt", "rogue_taken", "hot_lost"]:
		if cf.has_section_key("game", k):
			cf.erase_section_key("game", k)
	cf.save(SAVE_PATH)


func _save_settings() -> void:
	var cf := ConfigFile.new()
	cf.load(SAVE_PATH)
	cf.set_value("audio", "master", master_vol)
	cf.set_value("audio", "ambience", amb_vol)
	cf.set_value("audio", "effects", fx_vol)
	cf.set_value("audio", "music", music_vol)
	cf.set_value("audio", "music_on", music_on)
	cf.set_value("display", "phosphor", phosphor)
	cf.save(SAVE_PATH)


func _reset_progress() -> void:
	if _menu_busy:
		return
	_menu_busy = true
	var cf := ConfigFile.new()
	cf.load(SAVE_PATH)
	cf.erase_section("game")
	cf.erase_section("training")
	cf.save(SAVE_PATH)
	_sfx(snd["clunk"], -6.0, 0.7)
	_menu_note = "GAME DATA ERASED"
	_menu_refresh()
	get_tree().create_timer(0.6).timeout.connect(_restart_game)


func _reset_training() -> void:
	if _menu_busy:
		return
	_menu_busy = true
	var cf := ConfigFile.new()
	cf.load(SAVE_PATH)
	cf.erase_section("training")
	cf.set_value("training", "replay", true)
	cf.save(SAVE_PATH)
	_sfx(snd["clunk"], -6.0, 0.7)
	_menu_note = "TRAINING DATA ERASED"
	_menu_refresh()
	get_tree().create_timer(0.6).timeout.connect(_restart_game)


func _reset_endings() -> void:
	var cf := ConfigFile.new()
	cf.load(SAVE_PATH)
	cf.erase_section("endings")
	cf.save(SAVE_PATH)
	endings_got = []
	_sfx(snd["clunk"], -6.0, 0.7)
	_menu_go("reset")
	_menu_note = "ENDING DATA ERASED"
	_menu_refresh()


func _restart_game() -> void:
	get_tree().reload_current_scene()


func _save_contract() -> void:
	var cf := ConfigFile.new()
	cf.load(SAVE_PATH)
	cf.set_value("game", "contract_signed", true)
	cf.set_value("game", "operator_name", operator_name)
	cf.set_value("game", "operator_no", operator_no)
	cf.save(SAVE_PATH)


func _apply_phosphor() -> void:
	var ph: Dictionary = PHOSPHORS[clampi(phosphor, 0, PHOSPHORS.size() - 1)]
	var t: Color = ph["tint"]
	var tm := maxf(t.r, maxf(t.g, t.b))
	var tv := Vector3(t.r / tm, t.g / tm, t.b / tm)
	for svc in [screen_svc, term_svc, fin_svc]:
		if svc == null:
			continue
		var mat := (svc as SubViewportContainer).material as ShaderMaterial
		if mat == null:
			continue
		mat.set_shader_parameter("tint_on", 0.0 if phosphor == 0 else 1.0)
		mat.set_shader_parameter("tint_col", tv)
	_lamp_col = ph["lamp"]
	if bezel != null:
		bezel.ink = _lamp_col
		bezel.queue_redraw()
	if nixie != null:
		nixie.set_palette(ph["nixie"], ph["core"], ph["tube_bg"])
	if CUSTOM_CURSOR and stick != null:
		_build_cursors()


func _pen_color() -> Color:
	if pen_ink <= 0:
		return PEN_COLOR
	var c: Color = PEN_INKS[clampi(pen_ink, 0, PEN_INKS.size() - 1)]["col"]
	return c


func _cycle_pen_ink() -> void:
	_set_pen_ink((pen_ink + 1) % PEN_INKS.size())


func _set_pen_ink(idx: int) -> void:
	pen_ink = idx
	var c := _pen_color()
	if pen_overlay != null:
		pen_overlay.accent = c
		pen_overlay.queue_redraw()
	if pen_dock != null:
		pen_dock.accent = c
		pen_dock.queue_redraw()
	_sfx_pen(snd["button"], -12.0, 0.9 + 0.08 * float(pen_ink))


func _load_game() -> void:
	var cf := ConfigFile.new()
	if cf.load(SAVE_PATH) != OK:
		return
	training_done = bool(cf.get_value("training", "done", false))
	training_replay = bool(cf.get_value("training", "replay", false))
	_contract_done = bool(cf.get_value("game", "contract_signed", false))
	if _contract_done:
		operator_name = str(cf.get_value("game", "operator_name", ""))
		operator_no = str(cf.get_value("game", "operator_no", ""))
	if cf.has_section_key("game", "shift_no"):
		shift_no = maxi(FIRST_SHIFT_NO, int(cf.get_value("game", "shift_no", FIRST_SHIFT_NO)))
		_restore_seed = int(cf.get_value("game", "shift_seed", 0))
		funds = int(cf.get_value("game", "funds", funds))
		debt = int(cf.get_value("game", "debt", debt))
		rogue_taken = int(cf.get_value("game", "rogue_taken", 0))
		hot_lost = []
		var saved_lost = cf.get_value("game", "hot_lost", [])
		if saved_lost is Array:
			for v in saved_lost:
				if v is Dictionary:
					var d: Dictionary = v
					hot_lost.append({"id": int(d.get("id", 0)), "shift": int(d.get("shift", 0)), "shown": bool(d.get("shown", false)), "on": int(d.get("on", 0))})
	endings_got = []
	for v in cf.get_value("endings", "got", []):
		endings_got.append(str(v))
	master_vol = float(cf.get_value("audio", "master", 1.0))
	amb_vol = float(cf.get_value("audio", "ambience", cf.get_value("audio", "room", 1.0)))
	fx_vol = float(cf.get_value("audio", "effects", 1.0))
	music_vol = float(cf.get_value("audio", "music", MUSIC_DEFAULT_LEVEL))
	music_on = bool(cf.get_value("audio", "music_on", true))
	phosphor = clampi(int(cf.get_value("display", "phosphor", 0)), 0, PHOSPHORS.size() - 1)
	_apply_volumes()
	_apply_phosphor()
	_print_finance()



func _load_sample(key: String) -> AudioStream:
	for ext in ["ogg", "wav", "mp3"]:
		var path := "res://assets/audio/%s.%s" % [key, ext]
		if ResourceLoader.exists(path):
			var s := load(path) as AudioStream
			if s != null:
				return s
	return null


func _bed(key: String) -> AudioStream:
	var s := _load_sample(key)
	if s == null:
		return null
	if s is AudioStreamOggVorbis:
		(s as AudioStreamOggVorbis).loop = true
	elif s is AudioStreamMP3:
		(s as AudioStreamMP3).loop = true
	elif s is AudioStreamWAV:
		var w := s as AudioStreamWAV
		var frame_bytes := (2 if w.format == AudioStreamWAV.FORMAT_16_BITS else 1) * (2 if w.stereo else 1)
		w.loop_mode = AudioStreamWAV.LOOP_FORWARD
		w.loop_begin = 0
		w.loop_end = int(w.data.size() / frame_bytes)
	return s


func _update_pen_drag(delta: float) -> void:
	if _pen_drag == null:
		return
	_pen_drag_e *= exp(-delta * 9.0)
	var moving := pen_writing and pen_active_screen != "" and pen_active_screen != "free" and _pen_drag_e > 0.03
	if moving:
		var e := clampf(_pen_drag_e, 0.0, 1.0)
		if not _pen_drag.playing:
			_pen_drag.play()
		_pen_drag.volume_db = lerpf(PEN_DRAG_DB - 14.0, PEN_DRAG_DB, e * e)
		_pen_drag.pitch_scale = 0.92 + 0.16 * e
	elif _pen_drag.playing:
		_pen_drag.stop()


func _sfx_pen(stream: AudioStream, volume_db := 0.0, pitch := 1.0) -> void:
	_sfx(stream, volume_db, pitch, BUS_PEN)


func _sfx(stream: AudioStream, volume_db := 0.0, pitch := 1.0, bus_override := &"") -> void:
	if stream == null:
		return
	var p := AudioStreamPlayer.new()
	p.playback_type = AudioServer.PLAYBACK_TYPE_STREAM
	p.stream = stream
	if bus_override != &"":
		p.bus = bus_override
	else:
		p.bus = ECHO_BUS if _echo_streams.has(stream) else BUS_FX
	p.volume_db = volume_db
	p.pitch_scale = pitch
	add_child(p)
	p.finished.connect(p.queue_free)
	p.play()




func _dbg_label(text: String, col: Color, fs := 11) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_override("font", _terminal_font())
	l.add_theme_font_size_override("font_size", fs)
	l.add_theme_color_override("font_color", col)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


func _dbg_button(text: String, cb: Callable) -> Button:
	var b := Button.new()
	b.text = text
	b.clip_text = true
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(0, 24)
	b.add_theme_font_override("font", _terminal_font())
	b.add_theme_font_size_override("font_size", 11)
	b.add_theme_color_override("font_color", INK)
	b.add_theme_color_override("font_hover_color", INK_BRIGHT)
	b.add_theme_color_override("font_pressed_color", Color("0b0a08"))
	b.add_theme_stylebox_override("normal", _box(Color("1d1c18"), PANEL_EDGE.darkened(0.2), 5, 2, 4))
	b.add_theme_stylebox_override("hover", _box(Color("2a2822"), PANEL_EDGE, 5, 2, 4))
	b.add_theme_stylebox_override("pressed", _box(INK, INK_BRIGHT, 5, 2, 4))
	b.pressed.connect(cb)
	return b


func _dbg_line(text: String, width: float) -> LineEdit:
	var e := LineEdit.new()
	e.text = text
	e.max_length = 4
	e.alignment = HORIZONTAL_ALIGNMENT_CENTER
	e.custom_minimum_size = Vector2(width, 26)
	e.add_theme_font_override("font", _terminal_font())
	e.add_theme_font_size_override("font_size", 13)
	e.add_theme_color_override("font_color", INK_BRIGHT)
	e.add_theme_color_override("caret_color", INK_BRIGHT)
	e.add_theme_color_override("selection_color", Color(INK, 0.35))
	e.add_theme_stylebox_override("normal", _box(Color("0b0a08"), INK_DIM, 4, 2, 4))
	e.add_theme_stylebox_override("focus", _box(Color("0b0a08"), INK_BRIGHT, 4, 2, 4))
	return e


func _dbg_grid(parent: Control) -> GridContainer:
	var g := GridContainer.new()
	g.columns = 2
	g.add_theme_constant_override("h_separation", 4)
	g.add_theme_constant_override("v_separation", 4)
	parent.add_child(g)
	return g


func _dbg_add(g: GridContainer, text: String, cb: Callable) -> Button:
	var b := _dbg_button(text, cb)
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	g.add_child(b)
	return b


func _dbg_plate() -> PanelContainer:
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", _plate(Color("141412"), 10, 2, 12))
	p.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(p)
	return p


func _dbg_head(col: VBoxContainer, title_text: String, close_cb: Callable) -> Label:
	var haz := PanelDecoScr.new()
	haz.set("kind", "hazard")
	haz.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_child(haz)
	var head := HBoxContainer.new()
	col.add_child(head)
	var title := _dbg_label(title_text, INK_BRIGHT, 13)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(title)
	var close := _dbg_button("X", close_cb)
	close.custom_minimum_size = Vector2(28, 22)
	head.add_child(close)
	return title


func _build_debug() -> void:
	if not DEBUG_PANEL:
		return
	_dbg_panel = _dbg_plate()
	_dbg_panel.custom_minimum_size = Vector2(266, 0)
	_dbg_panel.position = Vector2(24.0, 40.0)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 4)
	_dbg_panel.add_child(col)
	var screws := PanelDecoScr.new()
	screws.set("kind", "screws")
	_dbg_panel.add_child(screws)
	var title := _dbg_head(col, "SERVICE ACCESS", _dbg_toggle)
	title.mouse_filter = Control.MOUSE_FILTER_STOP
	title.mouse_default_cursor_shape = Control.CURSOR_MOVE
	title.gui_input.connect(_dbg_header_input)
	_dbg_status = _dbg_label("", INK, 11)
	_dbg_status.autowrap_mode = TextServer.AUTOWRAP_ARBITRARY
	col.add_child(_dbg_status)

	col.add_child(_dbg_label("TELEPORT", INK_DIM, 10))
	var g1 := _dbg_grid(col)
	_dbg_add(g1, "TO PACKAGE", _dbg_to_package)
	_dbg_add(g1, "TO DROP", _dbg_to_drop)
	_dbg_add(g1, "TO START", _dbg_to_start)
	_dbg_add(g1, "TO XYZ...", _dbg_show_coord)
	_dbg_add(g1, "GRAB", _dbg_grab)
	_dbg_add(g1, "DELIVER", _dbg_deliver)

	col.add_child(_dbg_label("SHIFT", INK_DIM, 10))
	var srow := HBoxContainer.new()
	srow.add_theme_constant_override("separation", 4)
	col.add_child(srow)
	var minus := _dbg_button("-", func() -> void: _dbg_step_shift(-1))
	minus.custom_minimum_size = Vector2(28, 24)
	srow.add_child(minus)
	_dbg_shift_edit = _dbg_line("1", 46.0)
	_dbg_shift_edit.text_submitted.connect(func(_t: String) -> void: _dbg_apply_shift())
	srow.add_child(_dbg_shift_edit)
	var plus := _dbg_button("+", func() -> void: _dbg_step_shift(1))
	plus.custom_minimum_size = Vector2(28, 24)
	srow.add_child(plus)
	var go := _dbg_button("GO", _dbg_apply_shift)
	go.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	srow.add_child(go)
	var g2 := _dbg_grid(col)
	_dbg_add(g2, "NEW SHIFT", _dbg_new_shift)
	_dbg_add(g2, "FINISH SHIFT", _dbg_finish_shift)
	_dbg_add(g2, "SKIP PRINT", _dbg_flush)
	_dbg_add(g2, "CLEAR PAPER", _dbg_clear_paper)

	col.add_child(_dbg_label("OFFERS", INK_DIM, 10))
	var g3 := _dbg_grid(col)
	_dbg_add(g3, "ROGUE NOW", _dbg_rogue_now)
	_dbg_add(g3, "THIRD PARTY MSG", _dbg_message_now)
	_dbg_add(g3, "TO ROGUE DROP", _dbg_to_rogue_drop)
	_dbg_add(g3, "REARM OFFER", _dbg_rearm_rogue)
	_dbg_add(g3, "ROGUE SHIFT", _dbg_jump_rogue)
	_dbg_add(g3, "HOT LOST +1", _dbg_hot_lost)
	_dbg_add(g3, "FORCE ENDING", _dbg_force_ending)
	_dbg_add(g3, "SAFETY OFF", _dbg_release_safety)

	col.add_child(_dbg_label("MONEY", INK_DIM, 10))
	var g4 := _dbg_grid(col)
	_dbg_add(g4, "+1000 ACCT", func() -> void: _dbg_money(1000, 0))
	_dbg_add(g4, "RESET MONEY", _dbg_reset_money)
	_dbg_add(g4, "DEBT -1000", func() -> void: _dbg_money(0, -1000))
	_dbg_add(g4, "DEBT +1000", func() -> void: _dbg_money(0, 1000))

	col.add_child(_dbg_label("MISC", INK_DIM, 10))
	var g5 := _dbg_grid(col)
	_dbg_turbo_btn = _dbg_add(g5, "TURBO OFF", _dbg_turbo_toggle)
	_dbg_add(g5, "ROUTE VIEW", _dbg_route_view)

	_dbg_msg = _dbg_label("", INK_BRIGHT, 11)
	_dbg_msg.autowrap_mode = TextServer.AUTOWRAP_ARBITRARY
	col.add_child(_dbg_msg)

	_dbg_coord = _dbg_plate()
	var ccol := VBoxContainer.new()
	ccol.add_theme_constant_override("separation", 6)
	_dbg_coord.add_child(ccol)
	_dbg_head(ccol, "GO TO COORDINATES", _dbg_hide_coord)
	_dbg_coord_hint = _dbg_label("", INK_DIM, 10)
	ccol.add_child(_dbg_coord_hint)
	var crow := HBoxContainer.new()
	crow.add_theme_constant_override("separation", 4)
	ccol.add_child(crow)
	_dbg_cx = _dbg_line("0", 44.0)
	_dbg_cy = _dbg_line("0", 44.0)
	_dbg_cz = _dbg_line("0", 44.0)
	var edits: Array = [_dbg_cx, _dbg_cy, _dbg_cz]
	var names: Array = ["X", "Y", "Z"]
	for i in 3:
		crow.add_child(_dbg_label(names[i], INK, 12))
		(edits[i] as LineEdit).text_submitted.connect(func(_t: String) -> void: _dbg_go_xyz())
		crow.add_child(edits[i])
	var brow := HBoxContainer.new()
	brow.add_theme_constant_override("separation", 4)
	ccol.add_child(brow)
	var cgo := _dbg_button("GO", _dbg_go_xyz)
	cgo.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	brow.add_child(cgo)
	var ccancel := _dbg_button("CANCEL", _dbg_hide_coord)
	ccancel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	brow.add_child(ccancel)
	_dbg_coord_msg = _dbg_label("", INK_BRIGHT, 11)
	_dbg_coord_msg.autowrap_mode = TextServer.AUTOWRAP_ARBITRARY
	ccol.add_child(_dbg_coord_msg)
	_dbg_coord.visible = false

	_dbg_panel.visible = DEBUG_PANEL_OPEN
	_dbg_hold = Timer.new()
	_dbg_hold.one_shot = true
	_dbg_hold.wait_time = DEBUG_HOLD_TIME
	_dbg_hold.timeout.connect(_dbg_hold_done)
	add_child(_dbg_hold)
	_dbg_update_status()
	if pen_overlay != null:
		move_child(pen_overlay, get_child_count() - 1)


func _dbg_toggle() -> void:
	if _dbg_panel == null:
		return
	var now_open := not _dbg_panel.visible
	_dbg_panel.visible = now_open
	_dbg_dragging = false
	if not now_open:
		_dbg_coord.visible = false


func _dbg_hold_done() -> void:
	if _dbg_panel == null or _dbg_panel.visible:
		return
	if not (Input.is_key_pressed(KEY_F1) or Input.is_physical_key_pressed(KEY_QUOTELEFT)):
		return
	_sfx(snd["tick"], -8.0)
	_dbg_toggle()


func _dbg_unlocked() -> bool:
	return _dbg_panel != null and _dbg_panel.visible


func _dbg_over(pos: Vector2) -> bool:
	for c in [_dbg_panel, _dbg_coord]:
		if c != null and (c as Control).visible and (c as Control).get_global_rect().has_point(pos):
			return true
	return false


func _dbg_input(event: InputEvent) -> bool:
	if _dbg_panel == null:
		return false
	var key := event as InputEventKey
	if key != null:
		var fo := get_viewport().gui_get_focus_owner()
		if key.pressed and not key.echo and key.keycode == KEY_ESCAPE and fo is LineEdit:
			(fo as Control).release_focus()
			get_viewport().set_input_as_handled()
			return true
		var tilde := key.keycode == KEY_QUOTELEFT or key.keycode == KEY_ASCIITILDE or key.physical_keycode == KEY_QUOTELEFT
		if key.keycode == KEY_F1 or (tilde and not (fo is LineEdit)):
			if key.pressed and not key.echo:
				if _dbg_panel.visible:
					_dbg_toggle()
				else:
					_dbg_hold.start()
			elif not key.pressed:
				_dbg_hold.stop()
			get_viewport().set_input_as_handled()
			return true
	var mouse := event as InputEventMouse
	if mouse == null:
		return false
	var mb := event as InputEventMouseButton
	if mb != null and mb.pressed and mb.button_index == MOUSE_BUTTON_LEFT:
		var fo2 := get_viewport().gui_get_focus_owner()
		if fo2 is LineEdit and not (fo2 as Control).get_global_rect().has_point(mb.position):
			(fo2 as Control).release_focus()
	return _dbg_dragging or _dbg_over(mouse.position)


func _dbg_header_input(event: InputEvent) -> void:
	var mb := event as InputEventMouseButton
	if mb != null and mb.button_index == MOUSE_BUTTON_LEFT:
		_dbg_dragging = mb.pressed
		_dbg_drag_from = get_global_mouse_position() - _dbg_panel.position
		return
	var mm := event as InputEventMouseMotion
	if mm != null and _dbg_dragging:
		var vp := get_viewport_rect().size
		var p := get_global_mouse_position() - _dbg_drag_from
		_dbg_panel.position = Vector2(clampf(p.x, 0.0, vp.x - 80.0), clampf(p.y, 0.0, vp.y - 40.0))
		if _dbg_coord.visible:
			_dbg_place_coord()


func _dbg_say(t: String) -> void:
	if _dbg_msg != null:
		_dbg_msg.text = t


func _dbg_update_status() -> void:
	if _dbg_status == null:
		return
	var n := _shift_num()
	if n != _dbg_last_shift:
		_dbg_last_shift = n
		if _dbg_shift_edit != null:
			_dbg_shift_edit.text = str(n)
	var rogue := "NONE THIS SHIFT"
	if not _rogue_plan.is_empty():
		var keys: Array = _rogue_plan.keys()
		keys.sort()
		var parts: Array = []
		for k in keys:
			var pe: Dictionary = _rogue_plan[k]
			parts.append("P%d %s%d" % [int(k), "HOT " if int(pe["hot"]) >= 0 else "", int(pe["amt"])])
		rogue = ", ".join(parts)
		if _rogue_pending and _rogue_timing:
			rogue += "  (IN %.0fS)" % maxf(0.0, _rogue_delay - _rogue_clock)
	if _rogue_live:
		rogue = "LIVE: DROP " + _coord_text(_rogue_drop)
	elif not _rogue_items.is_empty():
		rogue = "ON THE PAPER"
	var pk := "ON HOOK" if carrying else _coord_text(pack_pos)
	var st: String = State.keys()[state]
	_dbg_status.text = "SHIFT %02d  PARCEL %d/%d  %s\nHOOK  %s\nPACK  %s\nDROP  %s\nOFFER %s" % [n, parcel_no, _parcels(), st, _coord_text(_here()), pk, _coord_text(m_drop), rogue]


func _dbg_teleport(c: Vector3i) -> void:
	if not _cell_ok(c):
		return
	_seg_active = false
	_seg_prog = 0.0
	_seg_coast = false
	_speed = 0.0
	_rebound = 0.0
	_hoist_timer = 0.0
	_pending_level = -1
	_attach_dir = 0
	_attach_timer = 0.0
	crane_pos = Vector2i(c.x, c.z)
	crane_level = c.y
	var tl: Array = trails[crane_level]
	if not tl.has(crane_pos):
		tl.append(crane_pos)
	stick.reset()
	shifter.reset()
	_refresh_screen()
	_update_vis(true)
	_sfx(snd["button"], -8.0, 0.8)


func _dbg_to_package() -> void:
	if carrying:
		_dbg_say("THE PACKAGE IS ON THE HOOK")
		return
	_dbg_teleport(pack_pos)
	_dbg_say("HOOK AT PACKAGE  " + _coord_text(pack_pos))


func _dbg_to_drop() -> void:
	_dbg_teleport(m_drop)
	_dbg_say("HOOK AT DROP  " + _coord_text(m_drop))


func _dbg_to_rogue_drop() -> void:
	if not _rogue_live:
		_dbg_say("NO LIVE ROGUE ORDER")
		return
	_dbg_teleport(_rogue_drop)
	_dbg_say("HOOK AT ROGUE DROP  " + _coord_text(_rogue_drop))


func _dbg_to_start() -> void:
	_dbg_teleport(m_start)
	_dbg_say("HOOK AT START  " + _coord_text(m_start))


func _dbg_grab() -> void:
	if carrying:
		_dbg_say("ALREADY ON THE HOOK")
		return
	if not _dbg_live():
		return
	_dbg_teleport(pack_pos)
	_attach_dir = 1
	_attach_timer = 0.3
	clamp_lever.push(1)
	_play_clamp()
	_dbg_say("GRABBING AT " + _coord_text(pack_pos))


func _dbg_deliver() -> void:
	if not carrying:
		_dbg_say("NOTHING ON THE HOOK: USE GRAB")
		return
	if not _dbg_live():
		return
	_dbg_teleport(m_drop)
	_attach_dir = -1
	_attach_timer = 0.3
	clamp_lever.push(-1)
	_play_clamp()
	_dbg_say("DELIVERING AT " + _coord_text(m_drop))


func _dbg_live() -> bool:
	if not system_on or booting or menu_open:
		_dbg_say("THE SYSTEM IS NOT UP")
		return false
	if state == State.DONE:
		_dbg_say("SHIFT IS OVER: START A NEW ONE")
		return false
	if state == State.CLOCKING:
		_dbg_flush()
	if state != State.RUNNING:
		_on_start()
		run_switch.push(1)
	return state == State.RUNNING


func _dbg_release_safety() -> void:
	if _dbg_live():
		_dbg_say("SAFETY RELEASED")


func _dbg_flush() -> void:
	var guard := 0
	while not _queue.is_empty() and guard < 300:
		_queue_wait = 0.0
		_run_queue(1.0)
		guard += 1


func _dbg_clear_paper() -> void:
	term.clear_all()


func _dbg_show_coord() -> void:
	_dbg_cx.text = str(crane_pos.x + NUMBER_FROM)
	_dbg_cy.text = str(crane_pos.y + NUMBER_FROM)
	_dbg_cz.text = str(crane_level + NUMBER_FROM)
	_dbg_coord_hint.text = "X %d-%d   Y %d-%d   Z %d-%d" % [NUMBER_FROM, WORLD_X - 1 + NUMBER_FROM, NUMBER_FROM, WORLD_Z - 1 + NUMBER_FROM, NUMBER_FROM, LEVELS - 1 + NUMBER_FROM]
	_dbg_coord_msg.text = ""
	_dbg_coord.visible = true
	_dbg_place_coord()


func _dbg_hide_coord() -> void:
	if _dbg_coord != null:
		_dbg_coord.visible = false


func _dbg_place_coord() -> void:
	var vp := get_viewport_rect().size
	var pw := _dbg_panel.get_combined_minimum_size().x
	var cw := _dbg_coord.get_combined_minimum_size().x
	var x := _dbg_panel.position.x + pw + 8.0
	if x + cw > vp.x:
		x = _dbg_panel.position.x - cw - 8.0
	_dbg_coord.position = Vector2(maxf(x, 0.0), _dbg_panel.position.y + 120.0)


func _dbg_go_xyz() -> void:
	var xs := _dbg_cx.text.strip_edges()
	var ys := _dbg_cy.text.strip_edges()
	var zs := _dbg_cz.text.strip_edges()
	if not (xs.is_valid_int() and ys.is_valid_int() and zs.is_valid_int()):
		_dbg_coord_msg.text = "NUMBERS ONLY"
		return
	var c := Vector3i(int(xs) - NUMBER_FROM, int(zs) - NUMBER_FROM, int(ys) - NUMBER_FROM)
	if not _cell_ok(c):
		_dbg_coord_msg.text = "OUTSIDE THE YARD"
		return
	if not open_cells.has(c):
		_dbg_coord_msg.text = "BLOCKED: NOT A PATH"
		return
	_dbg_teleport(c)
	_dbg_coord_msg.text = "HOOK MOVED"
	_dbg_say("HOOK AT " + _coord_text(c))


func _dbg_step_shift(d: int) -> void:
	var n := clampi(int(_dbg_shift_edit.text.strip_edges()) + d, 1, 40)
	_dbg_shift_edit.text = str(n)


func _dbg_apply_shift() -> void:
	var t := _dbg_shift_edit.text.strip_edges()
	if not t.is_valid_int():
		_dbg_say("TYPE A SHIFT NUMBER")
		return
	_dbg_goto_shift(clampi(int(t), 1, 40))


func _dbg_goto_shift(n: int) -> void:
	shift_no = FIRST_SHIFT_NO + n - 1
	_new_shift(true, false)
	_dbg_say("SHIFT %d LOADED" % n)


func _dbg_new_shift() -> void:
	_new_shift(true, false)
	_dbg_say("NEW MAZE, SAME SHIFT")


func _dbg_finish_shift() -> void:
	if state == State.DONE:
		_dbg_say("THE SHIFT IS ALREADY OVER")
		return
	if not system_on or booting or menu_open:
		_dbg_say("THE SYSTEM IS NOT UP")
		return
	_dbg_flush()
	parcels_done = _parcels()
	parcels_handled = _parcels()
	carrying = false
	screen.carrying = false
	_end_shift(false)
	_dbg_say("SHIFT FINISHED, FULL PAY")


func _dbg_message_now() -> void:
	if not GLITCH_MESSAGES.has(_shift_num()):
		_dbg_say("NO MESSAGE ON THIS SHIFT")
		return
	_msg_pending = false
	_msg_timing = false
	_show_message()
	_dbg_say("MESSAGE PRINTED")


func _dbg_rogue_now() -> void:
	if _rogue_amt <= 0:
		_rogue_amt = 600
	_rogue_pending = false
	_show_rogue()
	_dbg_say("ORDER PRINTED" if _rogue_live else "NO ROGUE DROP FOUND FROM HERE")


func _dbg_rearm_rogue() -> void:
	if _rogue_amt <= 0:
		_rogue_amt = 600
	_rogue_pending = true
	_rogue_clock = 0.0
	_rogue_parcel = parcel_no
	_rogue_timing = true
	_dbg_say("ORDER ARMED: IT LANDS IN %.0fS" % _rogue_delay)


func _dbg_hot_lost() -> void:
	hot_lost.append({"id": hot_lost.size() % 4, "shift": _shift_num() - HOT_NEWS_LAG, "shown": false})
	_ending_check()
	_dbg_say("HOT LOST: %d%s" % [hot_lost.size(), "  TERMINATED DUE" if _pending_ending == "terminated" else ""])


var _dbg_end_i := 0
func _dbg_force_ending() -> void:
	var d: Dictionary = ENDINGS[_dbg_end_i % ENDINGS.size()]
	_dbg_end_i += 1
	_pending_ending = str(d["id"])
	_dbg_say("QUEUED: %s. FINISH SHIFT, NEXT SHIFT" % str(d["title"]))


func _dbg_jump_rogue() -> void:
	_dbg_goto_shift(maxi(ROGUE_FROM_SHIFT, _shift_num() + 1))


func _dbg_money(acct: int, owed: int) -> void:
	funds = maxi(0, funds + acct)
	debt = maxi(0, debt + owed)
	_print_finance()


func _dbg_reset_money() -> void:
	funds = 0
	debt = DEBT_START
	rogue_taken = 0
	hot_lost.clear()
	_pending_ending = ""
	_last_payslip = {}
	_print_finance()
	_dbg_say("MONEY RESET")


func _dbg_turbo_toggle() -> void:
	_dbg_turbo = not _dbg_turbo
	if _dbg_turbo:
		_dbg_saved = {"si": STANDARD_INTERVAL, "ht": HOIST_TIME, "at": ATTACH_TIME, "ps": PRINT_SPEED}
		STANDARD_INTERVAL = 0.5
		HOIST_TIME = 0.8
		ATTACH_TIME = 0.4
		PRINT_SPEED = 4.0
	else:
		STANDARD_INTERVAL = float(_dbg_saved.get("si", 1.9))
		HOIST_TIME = float(_dbg_saved.get("ht", 3.2))
		ATTACH_TIME = float(_dbg_saved.get("at", 1.4))
		PRINT_SPEED = float(_dbg_saved.get("ps", 1.0))
	_dbg_turbo_btn.text = "TURBO ON" if _dbg_turbo else "TURBO OFF"


func _dbg_route_view() -> void:
	screen.debug_view = not screen.debug_view
	screen.queue_redraw()
