class_name Tuning
extends Control


@export_group("World")
@export_range(3, 40) var WORLD_X := 5
@export_range(3, 40) var WORLD_Z := 5
@export_range(2, 12) var LEVELS := 3
@export_range(0, 1) var NUMBER_FROM := 0
@export var MISSION_SEED := 0

@export_group("Maze")
@export_range(0.0, 1.0, 0.01) var MAZE_BRANCHING := 0.35
@export_range(0.1, 1.0, 0.05) var MAZE_VERTICAL := 0.55
@export_range(0, 8) var MAZE_SHORTCUTS := 1
@export_range(0, 20) var MAZE_LOOPS := 2
@export_range(2.0, 30.0, 0.5) var SHORTCUT_GAIN := 4.0
@export_range(1.0, 15.0, 0.5) var LOOP_GAIN := 2.0
@export_range(4.0, 60.0, 1.0) var MIN_DELIVERY := 8.0
@export_range(0.0, 60.0, 1.0) var MIN_SHORTCUT_SAVING := 2.0

@export_group("Shift and pay")
@export_range(1, 12) var PARCELS_PER_SHIFT := 4
@export_range(10, 1000) var POINTS_MAX := 100
@export_range(0, 100) var POINTS_MIN := 10
@export_range(1.0, 4.0, 0.05) var PAR_SLACK := 1.6
@export_range(1.2, 6.0, 0.1) var LATE_MULT := 2.5
@export_range(0.1, 10.0, 0.1) var FUNDS_PER_POINT := 1.0
@export_range(0, 500) var COLLISION_FINE := 15
@export var CURRENCY := "CR"

@export_group("Cutting room floor")
@export var EXTRA_MECHANICS := false

@export_group("Friction")
@export_range(0.0, 1.0, 0.05) var HEAVY_CHANCE := 0.25
@export_range(0.0, 1.0, 0.05) var FRAGILE_CHANCE := 0.25
@export_range(1.0, 3.0, 0.05) var HEAVY_HOIST_MULT := 1.5
@export_range(0, 100) var DAMAGE_FINE := 5
@export_range(0.0, 5.0, 0.05) var BATTERY_CLICK := 0.7
@export_range(0.0, 5.0, 0.05) var BATTERY_FAST_EXTRA := 0.4
@export_range(0.0, 10.0, 0.1) var BATTERY_HOIST := 2.5
@export_range(0.0, 50.0, 0.5) var CHARGE_RATE := 10.0
@export_range(0, 10) var CHARGER_COUNT := 3
@export_range(0.2, 1.0, 0.05) var DEAD_BATTERY_SPEED := 0.5
@export_range(0, 10) var GATE_COUNT := 4
@export_range(2, 8) var GATE_PERIOD_MIN := 2
@export_range(2, 12) var GATE_PERIOD_MAX := 4
@export_range(0.1, 0.9, 0.05) var GATE_CLOSED_FRAC := 0.5
@export_range(0.0, 1.0, 0.05) var AMEND_CHANCE := 0.35
@export_range(1.0, 40.0, 0.5) var HEAT_RATE := 9.0
@export_range(1.0, 40.0, 0.5) var COOL_RATE := 7.0
@export_range(5.0, 90.0, 1.0) var HEAT_RESUME := 40.0

@export_group("Cargo")
@export_range(-1, 2) var CARGO_TYPE := -1
@export_range(0, 5) var VOLATILE_CONTACTS := 1
@export_range(50.0, 99.0, 1.0) var LIVE_MIN_PERCENT := 90.0
@export_range(0.0, 20.0, 0.5) var SPILL_CONTACT := 6.0
@export_range(0.0, 5.0, 0.1) var SPILL_FAST_CLICK := 0.6
@export_range(0.0, 5.0, 0.1) var SPILL_HOIST := 1.0
@export_range(1000.0, 20000.0, 100.0) var CAPACITY_KG := 10000.0
@export var WEIGHT_UNITS := "KG"

@export_group("Crane pace")
@export_range(0.2, 4.0, 0.05) var STANDARD_INTERVAL := 1.9
@export_range(0.2, 4.0, 0.05) var FAST_INTERVAL := 1.2
@export_range(0.05, 2.0, 0.05) var FALLBACK_SPEED := 0.35
@export_range(0.1, 4.0, 0.05) var CRANE_ACCEL := 0.6
@export_range(0.2, 6.0, 0.05) var HOIST_TIME := 3.2
@export_range(0.2, 5.0, 0.05) var ATTACH_TIME := 1.4
@export_range(0.1, 3.0, 0.05) var BUMP_COOLDOWN := 0.8
@export_range(0.1, 0.9, 0.05) var HIT_POINT := 0.45
@export_range(0.1, 3.0, 0.05) var REBOUND_TIME := 0.7

@export_group("Knobs")
@export_range(5.0, 300.0, 1.0) var KNOB_STIFFNESS := 120.0
@export_range(1.0, 60.0, 0.5) var KNOB_DAMPING := 16.0
@export_range(50.0, 200.0, 1.0) var DRIVE_ARM := 80.0
@export_range(120.0, 420.0, 1.0) var LEVER_HEIGHT := 232.0
@export_range(80.0, 260.0, 1.0) var SMALL_LEVER_HEIGHT := 120.0
@export_range(100.0, 320.0, 1.0) var RUN_SWITCH_HEIGHT := 232.0
@export_range(0.05, 0.9, 0.01) var SNAP_STANDARD := 0.4
@export_range(0.3, 1.0, 0.01) var SNAP_FAST := 0.96
@export_range(0.3, 1.0, 0.01) var SNAP_FAST_RELEASE := 0.8
@export_range(0.05, 0.45, 0.01) var LEVER_PULL := 0.34
@export_range(0.0, 0.5, 0.01) var DEADZONE := 0.18
@export_range(0.5, 1.0, 0.01) var FAST_THRESHOLD := 0.78

@export_group("Tracker screen")
@export var MAP_FIT := true
@export_range(0.0, 80.0, 1.0) var MAP_LABEL_GAP := 56.0
@export_range(1.0, 2.0, 0.05) var MAP_X_STRETCH := 1.25
@export_range(20.0, 120.0, 1.0) var TRACKER_CELL := 46.0
@export_range(4.0, 60.0, 1.0) var BOX_SIZE := 18.0
@export var CRANE_COLOR := Color("2ec4b6")
@export_range(1.0, 20.0, 0.5) var PIP_RADIUS := 4.6
@export_range(1.0, 20.0, 0.5) var MARK_RADIUS := 6.4
@export_range(1.0, 30.0, 0.5) var RING_RADIUS := 10.0
@export_range(0.0, 0.6, 0.01) var CRT_CURVATURE := 0.22
@export_range(0.0, 1.0, 0.01) var CRT_EDGE_DARKEN := 0.9
@export_range(0.0, 0.95, 0.01) var CRT_EDGE_START := 0.4
@export_range(0.0, 1.0, 0.01) var CRT_SCANLINES := 0.04
@export_range(0.0, 1.0, 0.01) var CRT_MASK := 0.03
@export_range(0.0, 6.0, 0.1) var CRT_ABERRATION := 1.8
@export_range(0.0, 2.0, 0.05) var CRT_GLOW := 0.8
@export_range(0.0, 0.3, 0.005) var CRT_NOISE := 0.015
@export_range(0.0, 0.2, 0.005) var CRT_FLICKER := 0.04
@export_range(0.0, 80.0, 1.0) var CRT_CORNER := 46.0
@export_range(0.0, 0.4, 0.01) var CRT_TERM_CURVATURE := 0.04
@export_range(0.0, 4.0, 0.05) var CRT_TERM_JITTER := 0.1
@export_range(0.0, 0.6, 0.01) var CRT_TERM_GHOST := 0.03
@export_range(0.0, 0.4, 0.01) var CRT_TERM_ROLL := 0.0
@export_range(0.0, 0.3, 0.01) var CRT_TERM_BREATHE := 0.02
@export_range(0.0, 6.0, 0.1) var CRT_TERM_ABERRATION := 0.5
@export_range(0.0, 1.0, 0.01) var CRT_TERM_EDGE_DARKEN := 0.5
@export_range(0.0, 2.0, 0.05) var CRT_TERM_GLOW := 0.45
@export_range(0.3, 1.0, 0.01) var MAP_FADE_REACH := 0.95
@export_range(0.0, 0.95, 0.01) var MAP_FADE_HOLD := 0.5
@export var SHOW_EDGE_NUMBERS := true
@export var SHOW_GRID_LINES := false
@export var SHOW_UPDOWN_AT_START := true
@export var SHOW_CELL_PIPS := true
@export_range(0.0, 60.0, 1.0) var EDGE_MARGIN := 26.0
@export var SHOW_NIXIE := false
@export var SHOW_Z_LADDER := true
@export_range(0.0, 0.5, 0.01) var NIXIE_BULGE := 0.24
@export_range(0.0, 0.4, 0.01) var NIXIE_FLICKER := 0.1

@export_group("Boot")
@export var BOOT_ON := true
@export_range(0.3, 3.0, 0.05) var POWER_ON_TIME := 0.9
@export_range(0.0, 3.0, 0.05) var BOOT_TERM_DELAY := 0.4
@export_range(0.3, 4.0, 0.05) var BOOT_SPEED := 1.0
@export var BOOT_LOGO := true
@export_range(1.0, 10.0, 0.5) var BOOT_LOGO_TIME := 4.0
@export_range(0.0, 3.0, 0.05) var LAMP_START_DELAY := 0.6
@export_range(0.0, 0.5, 0.01) var LAMP_STEP := 0.12

@export_group("World date")
@export_range(1900, 2100) var GAME_YEAR := 1984
@export_range(1, 12) var GAME_MONTH := 11
@export_range(1, 28) var GAME_DAY := 5

@export_group("Head sway")
@export var SWAY_ON := false
@export_range(0.0, 20.0, 0.5) var SWAY_PX := 5.0
@export_range(0.0, 2.0, 0.05) var SWAY_DEG := 0.25
@export_range(0.0, 50.0, 1.0) var PAN_PX := 16.0
@export_range(0.5, 10.0, 0.1) var PAN_FOLLOW := 2.5

@export_group("Layout")
@export_range(0.1, 4.0, 0.05) var TRACKER_WIDTH_RATIO := 1.5
@export_range(0.1, 4.0, 0.05) var FAX_WIDTH_RATIO := 1.0
@export_range(0.5, 6.0, 0.05) var TOP_ROW_RATIO := 3.0
@export var TERMINAL_ON_RIGHT := true
@export_range(0.3, 1.0, 0.01) var TERM_HEIGHT_RATIO := 0.7
@export_range(10, 32) var FAX_FONT_SIZE := 16
@export_range(50, 320) var DIAL_SIZE := 110

@export_group("Finances")
@export_range(10, 24) var FIN_FONT_SIZE := 13
@export_range(160, 400) var FIN_HEIGHT := 196

@export_group("Shift flow")
@export_range(0.5, 5.0, 0.1) var PRINT_SPEED := 1.0
@export var AUTO_NEXT_SHIFT := false
@export_range(2.0, 60.0, 0.5) var NEXT_SHIFT_DELAY := 25.0
@export_range(0.5, 8.0, 0.1) var NEXT_DAY_FADE_TIME := 2.2
@export_range(0.5, 10.0, 0.1) var NEXT_DAY_BLACK_TIME := 2.8
@export_range(0.5, 10.0, 0.1) var NEXT_DAY_LIFT_TIME := 2.5
@export var NEXT_DAY_CAPTION := true

@export_group("Panel lamps")
@export_range(0.2, 3.0, 0.05) var ERR_FLASH_TIME := 0.9
@export_range(1.0, 10.0, 0.5) var ERR_FLASH_RATE := 4.0

@export_group("Debug")
@export var DEBUG_VIEW := false
@export var SHOW_KEY_HINT := false
@export var KEYBOARD_DRIVE := false
@export var DEBUG_PANEL := true
@export var DEBUG_PANEL_OPEN := false
@export_range(1.0, 15.0, 0.5) var DEBUG_HOLD_TIME := 5.0


@export_group("Contract")
@export var DESKTOP_CONTRACT := true
@export_range(0.2, 4.0, 0.1) var CONTRACT_FADE_TIME := 0.9
@export_range(0.0, 8.0, 0.1) var CONTRACT_BLACK_AFTER := 1.2
@export_range(200, 720, 10) var CONTRACT_SIG_WIDTH := 380


@export_group("Light Pen")
@export var PEN_COLOR := Color("7cf7b8")
@export var PEN_WIDTH := 2.4
@export var PEN_CORD_COLOR := Color("050505")
@export var PEN_MIN_STEP := 1.5
@export_range(-60.0, 0.0, 0.5) var PEN_DRAG_DB := -44.0
@export_range(0.0, 2.0, 0.05) var PEN_LEAN := 1.0


@export_group("Operator")
@export var OPERATOR_TEST_NAME := ""
@export var OPERATOR_TEST_NO := ""
@export_range(8, 40, 1) var OPERATOR_NAME_MAX := 22


@export_group("Cursor")
@export var CUSTOM_CURSOR := true
@export_range(0.5, 2.0, 0.05) var CURSOR_SCALE := 1.0
@export_range(4.0, 60.0, 1.0) var CURSOR_FOLLOW := 22.0
@export_range(0.0, 2.0, 0.05) var CURSOR_TILT := 1.0


@export_group("Title")
@export var TITLE_SHOW := true
@export var TITLE_LINE_A := "VECTORED"
@export var TITLE_LINE_B := "SHIFT"
@export_range(0.0, 3.0, 0.1) var TITLE_DELAY := 0.4
@export_range(0.3, 5.0, 0.1) var TITLE_TYPE_TIME := 1.6
@export_range(0.0, 5.0, 0.1) var TITLE_HOLD_TIME := 1.2
@export_range(0.3, 5.0, 0.1) var TITLE_ERASE_TIME := 1.4
@export_range(0.03, 0.2, 0.005) var TITLE_SIZE := 0.075
@export_range(1.0, 3.0, 0.05) var TITLE_V_SCALE := 1.9
@export_range(0.0, 1.0, 0.01) var TITLE_STEP := 0.49


@export_group("Audio")
@export_range(-60.0, 0.0, 0.5) var HUM_DB := -26.0
@export_range(-60.0, 0.0, 0.5) var AMBIENCE_DB := -12.0
@export_range(-60.0, 0.0, 0.5) var MACHINE_DB := -30.0
@export_range(-60.0, 0.0, 0.5) var MUSIC_INTRO_DB := -3.0
@export_range(-60.0, 0.0, 0.5) var MUSIC_DB := -6.0
@export_range(0.0, 10.0, 0.5) var MUSIC_START_S := 3.5
@export_range(-60.0, 0.0, 0.5) var MUSIC_SLIDER_MIN_DB := -18.0
@export_range(-40.0, 6.0, 0.5) var MUSIC_SLIDER_MAX_DB := 0.0
@export_range(0.1, 1.0, 0.1) var MUSIC_DEFAULT_LEVEL := 0.5
@export_range(0.0, 20.0, 0.5) var INTRO_BLACK_TIME := 5.0
@export_range(0.5, 10.0, 0.5) var INTRO_LIFT_TIME := 3.5
@export_range(1.0, 30.0, 0.5) var MUSIC_SETTLE_TIME := 8.0
@export var ECHO_KEYS := PackedStringArray(["clunk", "thump", "latch", "creak", "box", "scrap", "alarm",
	"breaker", "lever", "tram", "lights", "dot", "scrape_L", "scrape_C", "scrape_R"])
@export_range(0.0, 1.0, 0.01) var ECHO_ROOM := 0.8
@export_range(0.0, 1.0, 0.01) var ECHO_DAMPING := 0.5
@export_range(0.0, 1.0, 0.01) var ECHO_WET := 0.3
@export_range(0.0, 200.0, 1.0) var ECHO_PREDELAY_MS := 30.0
