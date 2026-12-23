class_name TitleRenderer
extends RefCounted

const FortressIntroOwner = preload("res://scripts/fortress_intro.gd")
const SiteSel = preload("res://scripts/site_selection.gd") # Slice Step 3
const WorldHist = preload("res://scripts/world_history.gd") # Slice Step 4
const WorldGenParamsOwner = preload("res://scripts/world_gen_params.gd") # Slice Step 5
const ReclaimOwner = preload("res://scripts/reclaim_unretire.gd") # Slice Step 6
const EmbarkGeo = preload("res://scripts/embark_geometry.gd") # M1 Lane 1 geometry owner

static var _hist_cache_key: String = ""
static var _hist_cache: Dictionary = {}

static func _history_cached(record: Dictionary) -> Dictionary:
	var wp: Dictionary = record.get("worldgen_params", {}) \
		if record.get("worldgen_params") is Dictionary else {}
	var sec: Dictionary = wp.get("world", {}) \
		if wp.get("world") is Dictionary else {}
	var prm: Dictionary = sec.get("params", {})
	var key: String = "%d|%d|%d|%d|%d|%d" % [
		int(record.get("world_seed", 0)), int(sec.get("seed", 0)),
		int(sec.get("attempt", 0)), int(prm.get("dim_x", 0)),
		int(prm.get("end_year", 0)),
		int(prm.get("total_civ_number", 0))]
	if key == _hist_cache_key and not _hist_cache.is_empty():
		return _hist_cache
	_hist_cache = WorldHist.history_for_record(record)
	_hist_cache_key = key
	return _hist_cache

## Pure, read-only Classic Dwarf Fortress 0.47.05 CP437 Renderer for:
##   - Intro Movie ([INTRO:YES] / [INTRO:NO])
##   - Title Screen (exact 0.47.05 entry order & labels, no Continue entry)
##   - Start Playing: Folder-Only World List (no metadata cards, no rename/delete)
##   - Mode Selection (Dwarf Fortress / Adventurer / Legends with live classic gating)
##   - World Legends Viewer
##   - Create New World! & Design New World with Advanced Parameters
##   - Object Testing Arena (live CP437 simulation map + right-hand hotkey menu)
##   - Adventurer Mode (live CP437 world map + right-hand hotkey menu)
##   - About & Halted Quit screens
##
## Strict visual style lock: CP437 glyph grid on pure BLACK, 16 colours only.

const VERSION_STRING := "0.47.05"

const TITLE_BANNER: Array[String] = [
	"████   █     █   ███   ████   █████     █████   ███   ████   █████  ████   █████   ████   ████",
	"█   █  █     █  █   █  █   █  █         █      █   █  █   █    █    █   █  █      █      █    ",
	"█   █  █  █  █  █████  ████   ████      ████   █   █  ████     █    ████   ████    ███    ███ ",
	"█   █  █ █ █ █  █   █  █  █   █         █      █   █  █  █     █    █  █   █          █      █",
	"████    █   █   █   █  █   █  █         █       ███   █   █    █    █   █  █████  ████   ████ ",
]

const INTRO_MOUNTAIN_ART: Array[String] = [
	"                      /\\                      ",
	"                     /  \\         /\\          ",
	"           /\\       / /\\ \\       /  \\         ",
	"          /  \\     / /  \\ \\     / /\\ \\        ",
	"         / /\\ \\   / /    \\ \\   / /  \\ \\       ",
	"        / /  \\ \\_/ /  ()  \\ \\_/ /    \\ \\      ",
	"       / /    \\___/  /||\\  \\___/      \\ \\     ",
	"      /_/============/  \\==============\\_\\    ",
]

const INTRO_ANVIL_ART: Array[String] = [
	"                ______________                ",
	"        _______/              \\_______        ",
	"        \\_____                  _____/        ",
	"              \\________________/              ",
	"                  |        |                  ",
	"                 /          \\                 ",
	"                /____________\\                ",
]


static func _put_centered(grid: TerminalGrid, y: int, text: String, fg: int, bg: int = CP437.BLACK) -> void:
	if y < 0 or y >= grid.rows:
		return
	var x: int = maxi(0, (grid.cols - text.length()) / 2)
	grid.put_text(x, y, text, fg, bg, maxi(0, grid.cols - x), TerminalGrid.JUSTIFY_CENTER)


static func _render_bottom_hint(grid: TerminalGrid, left_text: String, left_fg: int = CP437.LGRAY, right_text: String = "", right_fg: int = CP437.DGRAY) -> void:
	if grid.rows < 1:
		return
	var y: int = grid.rows - 1
	var max_left: int = grid.cols
	if not right_text.is_empty():
		var rx: int = maxi(0, grid.cols - right_text.length() - 1)
		grid.put_text(rx, y, right_text, right_fg, CP437.BLACK, right_text.length(), TerminalGrid.JUSTIFY_RIGHT)
		max_left = maxi(0, rx - 1)
	if not left_text.is_empty():
		grid.put_text(1, y, left_text, left_fg, CP437.BLACK, maxi(0, max_left - 1))


static var _intro_frames: Array = []
static var _intro_total: int = 0
static var _intro_cum: PackedInt32Array = PackedInt32Array()
static var _intro_last_idx: int = -1
static var _intro_last_cols: int = -1
static var _intro_last_rows: int = -1
static var _intro_last_cell: Vector2i = Vector2i(-1, -1)

## Parse the captured frames before the intro clock starts, so the
## 1.2MB JSON load cannot eat the opening Bay 12 build-up frames.
static func preload_intro() -> void:
	_load_intro()

static func intro_duration() -> float:
	_load_intro()
	return float(_intro_total) / 50.0

static func _load_intro() -> void:
	if not _intro_frames.is_empty():
		return
	var f := FileAccess.open("res://data/intro_frames.json", FileAccess.READ)
	if f == null:
		return
	var data: Dictionary = JSON.parse_string(f.get_as_text())
	_intro_frames = data.get("frames", [])
	_intro_cum.clear()
	for fr in _intro_frames:
		_intro_total += int(fr["dur"])
		_intro_cum.append(_intro_total)

## Returns true when a new movie frame was drawn (caller commits only then).
static func render_intro(grid: TerminalGrid, intro_elapsed: float, _intro_duration: float) -> bool:
	# Replay of captured real 0.47.05 intro: 335 unique 80x25 CP437
	# cell frames with 50fps durations (intro-capture). The 80x25
	# movie is CENTRED in the expanded grid at native cell size
	# (Mikey 2026-12-18: top-left after the global-grid zoom change
	# was wrong; centre exact at his window size).
	_load_intro()
	if _intro_frames.is_empty():
		grid.clear(CP437.BLACK)
		return true
	var tick: int = clampi(int(intro_elapsed * 50.0), 0, _intro_total - 1)
	var idx: int = _intro_frames.size() - 1
	for i in range(_intro_cum.size()):
		if tick < _intro_cum[i]:
			idx = i
			break
	# Animation smoothness: _process calls this every display frame;
	# only redraw when the movie frame (or grid geometry) changes, so
	# a full expanded grid is not cleared/recommitted at vsync rate.
	if idx == _intro_last_idx and grid.cols == _intro_last_cols and grid.rows == _intro_last_rows and Vector2i(grid.cell_w, grid.cell_h) == _intro_last_cell:
		return false
	_intro_last_idx = idx
	_intro_last_cols = grid.cols
	_intro_last_rows = grid.rows
	_intro_last_cell = Vector2i(grid.cell_w, grid.cell_h)
	grid.clear(CP437.BLACK)
	var frame: Dictionary = _intro_frames[idx]
	var ox: int = maxi(0, (grid.cols - 80) / 2)
	var oy: int = maxi(0, (grid.rows - 25) / 2)
	var rows: Array = frame["rows"]
	for y in range(mini(25, rows.size())):
		var x: int = 0
		for run in rows[y]:
			for i in range(int(run[3])):
				if ox + x < grid.cols and oy + y < grid.rows:
					grid.set_cell(ox + x, oy + y, int(run[0]), int(run[1]), int(run[2]))
				x += 1
	return true

static func _put_rich_centered(grid: TerminalGrid, y: int, segments: Array, bg: int = CP437.BLACK) -> void:
	if y < 0 or y >= grid.rows:
		return
	var total_len: int = 0
	for seg in segments:
		total_len += str(seg[0]).length()
	var x: int = maxi(0, (grid.cols - total_len) / 2)
	for si in range(segments.size()):
		var seg: Array = segments[si]
		var txt: String = str(seg[0])
		var fg: int = int(seg[1])
		if x >= grid.cols:
			break
		var just: int = TerminalGrid.JUSTIFY_CENTER if si == segments.size() - 1 else TerminalGrid.JUSTIFY_CONT
		grid.put_text(x, y, txt, fg, bg, mini(txt.length(), grid.cols - x), just)
		x += txt.length()


## Staged batch 2026-12-20: subtitle pools EXACT from genuine
## 0.47.05 binary string table (contiguous): Greed Avarice Jealousy
## Cupidity Gluttony / Industry Enterprise Resourcefulness
## Determination Mettle Dynamism Toil Diligence Exertion Tenacity.
## Labor/Perseverance do not occur in the binary at all; the
## earlier sampled 5x12 pool was wrong and is removed.
const SUBTITLE_FIRST: Array[String] = ["Greed", "Avarice", "Jealousy", "Cupidity", "Gluttony"]
const SUBTITLE_SECOND: Array[String] = ["Industry", "Enterprise", "Resourcefulness", "Determination", "Mettle", "Dynamism", "Toil", "Diligence", "Exertion", "Tenacity"]
static var _subtitle_cache: String = ""
static func _subtitle() -> String:
	if _subtitle_cache.is_empty():
		var rng := RandomNumberGenerator.new()
		rng.randomize()
		_subtitle_cache = "Histories of %s and %s" % [SUBTITLE_FIRST[rng.randi_range(0, SUBTITLE_FIRST.size() - 1)], SUBTITLE_SECOND[rng.randi_range(0, SUBTITLE_SECOND.size() - 1)]]
	return _subtitle_cache


static func render_title(grid: TerminalGrid, entries: Array[Dictionary], sel_idx: int, status_msg: String, status_fg: int) -> void:
	# Exact Classic DF 0.47.05 Title Screen (Reference 02-title.png)
	grid.clear(CP437.BLACK)
	var rows: int = grid.rows
	var cols: int = grid.cols

	# Exact large-window layout measured from real 0.47.05 captures at
	# grid heights 25..90 (title-large/real): title block is fixed at
	# rows 2/3/5 at every size, instructions at rows-8..rows-6 and
	# credits at rows-3/rows-2 (see _render_title_credits_footer).
	# Menu start measured: 25->8, 30->9, 35->10, 45->12, 50->12,
	# 55->13, 60->14, 65->15, 75->17, 80->17, 85->18, 90->19;
	# ceil((rows-20)/6)+7 reproduces those (40/70 measured one less).
	var menu_count: int = entries.size()
	var top_y: int = 2

	# Exact classic 0.47.05 centred title lines
	_put_centered(grid, top_y, "Slaves to Armok:  God of Blood", CP437.LRED)
	_put_centered(grid, top_y + 1, "Chapter II: Dwarf Fortress", CP437.WHITE)
	_put_centered(grid, top_y + 3, _subtitle(), CP437.LGRAY)

	# Centred single-spaced menu entries:
	# Selected entry is bright WHITE (or LGRAY if unavailable), unselected entries are DGRAY
	# Prompt 20.12 staged genuine: menu is bottom-anchored;
	# with Start Playing absent (5 entries) Create New World
	# sits one row lower at 80x25 (row 9, Quit row 13).
	var menu_y: int = maxi(8, int(ceil(float(rows - 20) / 6.0)) + 7) + maxi(0, 6 - menu_count)
	var clamped_sel: int = clampi(sel_idx, 0, maxi(0, entries.size() - 1))
	var sel_entry: Dictionary = entries[clamped_sel] if not entries.is_empty() else {}
	var menu_max_y: int = maxi(menu_y + 1, rows - 9)

	for i in range(entries.size()):
		var e: Dictionary = entries[i]
		var label: String = str(e.get("label", ""))
		var avail: bool = bool(e.get("available", true))
		var is_sel: bool = (i == clamped_sel)
		var y: int = menu_y + i
		if y >= menu_max_y:
			break
		var fg: int = CP437.DGRAY
		if is_sel:
			fg = CP437.WHITE if avail else CP437.LGRAY
		else:
			fg = CP437.DGRAY
		_put_centered(grid, y, label, fg, CP437.BLACK)

	# Centred 3-line classic instructions with LGREEN keys (Enter, 8293, ESC, ?)
	var actual_menu_bottom: int = mini(menu_max_y, menu_y + entries.size())
	var inst_y: int = rows - 8
	if inst_y > actual_menu_bottom and inst_y + 2 < rows - 3:
		_put_rich_centered(grid, inst_y, [
			["Press ", CP437.LGRAY],
			["Enter", CP437.LGREEN],
			[" to select an option.  ", CP437.LGRAY],
			["8293", CP437.LGREEN],
			[" scroll.", CP437.LGRAY],
		])
		_put_rich_centered(grid, inst_y + 1, [
			["Press ", CP437.LGRAY],
			["ESC", CP437.LGREEN],
			[" at any time for options, including key bindings.", CP437.LGRAY],
		])
		_put_rich_centered(grid, inst_y + 2, [
			["Press ", CP437.LGRAY],
			["?", CP437.LGREEN],
			[" at any time for the manual.", CP437.LGRAY],
		])

	# Optional live status message (only when non-empty and fits cleanly above credits with zero overlap)
	var status_y: int = inst_y - 2
	if not status_msg.is_empty() and status_y > actual_menu_bottom:
		_put_centered(grid, status_y, status_msg, status_fg)
	elif not sel_entry.is_empty() and not bool(sel_entry.get("available", true)) and status_y > actual_menu_bottom:
		var reason: String = str(sel_entry.get("reason", ""))
		if not reason.is_empty():
			_put_centered(grid, status_y, reason, CP437.DGRAY)

	_render_title_credits_footer(grid)


static func _render_title_credits_footer(grid: TerminalGrid) -> void:
	# Bottom-left & bottom-right classic credits in LCYAN + unclipped bottom-right version in LGRAY
	var rows: int = grid.rows
	var cols: int = grid.cols
	if rows < 4:
		return
	var cred_y1: int = rows - 3
	var cred_y2: int = rows - 2
	# Fixed offsets at every grid width (measured 80..240 cols):
	# left credits x=8/x=4, right credits start at cols-29.
	grid.put_text(8, cred_y1, "Programmed by Tarn Adams", CP437.LCYAN, CP437.BLACK, maxi(0, cols - 8))
	grid.put_text(4, cred_y2, "Designed by Tarn and Zach Adams", CP437.LCYAN, CP437.BLACK, maxi(0, cols - 4))

	var right_l1: String = "Visit Bay 12 Games"
	var right_l2: String = "www.bay12games.com"
	var rx1: int = maxi(0, cols - 29)
	var rx2: int = maxi(0, cols - 29)
	grid.put_text(rx1, cred_y1, right_l1, CP437.LCYAN, CP437.BLACK, maxi(0, cols - rx1), TerminalGrid.JUSTIFY_RIGHT)
	grid.put_text(rx2, cred_y2, right_l2, CP437.LCYAN, CP437.BLACK, maxi(0, cols - rx2), TerminalGrid.JUSTIFY_RIGHT)

	var ver_str: String = "v%s" % VERSION_STRING
	var vx: int = maxi(0, cols - ver_str.length())
	grid.put_text(vx, rows - 1, ver_str, CP437.LGRAY, CP437.BLACK, ver_str.length(), TerminalGrid.JUSTIFY_RIGHT)


static func render_arena_source(grid: TerminalGrid, sources: Array[String], sel_idx: int) -> void:
	# Exact Classic DF 0.47.05 Object Testing Arena source select (Reference 07-object-testing-arena.png)
	grid.clear(CP437.BLACK)
	var rows: int = grid.rows
	var top_y: int = clampi((rows - 16) / 4, 2, maxi(2, rows - 18))

	_put_centered(grid, top_y, "Slaves to Armok:  God of Blood", CP437.LRED)
	_put_centered(grid, top_y + 1, "Chapter II: Dwarf Fortress", CP437.WHITE)
	_put_centered(grid, top_y + 3, "Histories of Jealousy and Mettle", CP437.LGRAY)

	var prompt_y: int = top_y + 7
	_put_centered(grid, prompt_y, "Select a source for your arena objects:", CP437.WHITE)

	var list_y: int = prompt_y + 2
	var max_y: int = maxi(list_y + 1, rows - 4)
	var clamped_sel: int = clampi(sel_idx, 0, maxi(0, sources.size() - 1))
	var vis_sources: int = maxi(1, (max_y - list_y + 1) / 2)
	var src_off: int = 0
	if clamped_sel >= vis_sources:
		src_off = clamped_sel - vis_sources + 1
	var src_end: int = mini(sources.size(), src_off + vis_sources)
	for i in range(src_off, src_end):
		var y: int = list_y + (i - src_off) * 2
		if y >= max_y:
			break
		var label: String = "Folder: %s" % sources[i]
		var fg: int = CP437.WHITE if (i == clamped_sel) else CP437.DGRAY
		_put_centered(grid, y, label, fg, CP437.BLACK)

	_render_title_credits_footer(grid)


static func render_continue_list(grid: TerminalGrid, saves: Array[Dictionary], sel_idx: int) -> void:
	# Genuine 0.47.05 Load Game, cell-measured from reference
	# 10-continue-playing-list.png at 80x25: title row 0 cols
	# 23-55 white; entry row 2 left x=2 "<fortress>, Dwarf
	# Fortress", right "<world>, <year>" fixed x=50
	# (claim401 genuine census 2026-12-22, unmatched 0:
	# "Ilassil, 125" x50-61, glyph 44 comma at x57;
	# supersedes Wave V1 period/col58 measurement);
	# "Folder: regionN" row 3 x=3; entries every 2 rows
	# (genuine multi-entry staged 2026-12-19: region1,
	# region10, region3 lexicographic); NO footer. Selected
	# entry white (255), unselected light grey (192).
	grid.clear(CP437.BLACK)
	var rows: int = grid.rows
	var cols: int = grid.cols
	var title := "Dwarf Fortress Options: Load Game"
	grid.put_text(maxi(0, (cols - title.length()) / 2), 0,
		title, CP437.WHITE, CP437.BLACK, cols)
	if saves.is_empty():
		# Genuine no-save title has no Continue Playing; Load Game
		# is unreachable. Never invent an empty-state string.
		return
	var clamped_sel: int = clampi(sel_idx, 0, saves.size() - 1)
	var vis_entries: int = maxi(1, (rows - 2) / 2)
	var off: int = 0
	if clamped_sel >= vis_entries:
		off = clamped_sel - vis_entries + 1
	var end_i: int = mini(saves.size(), off + vis_entries)
	var y: int = 2
	for i in range(off, end_i):
		if y + 1 >= rows:
			break
		var entry: Dictionary = saves[i]
		var fg: int = CP437.WHITE if i == clamped_sel else CP437.LGRAY
		var left_str := "%s, %s" % [str(entry.get("fortress_name", "")),
			str(entry.get("mode_label", "Dwarf Fortress"))]
		var world_name := str(entry.get("world_name", ""))
		var right_str := "%s, %d" % [world_name, int(entry.get("year", 0))] 			if not world_name.is_empty() else str(int(entry.get("year", 0)))
		# Genuine right column is fixed x=50 at 80 wide, not
		# right-aligned (claim401: Ilassil, 125 x50-61).
		var right_x: int = mini(50, maxi(0, cols - 1))
		grid.put_text(2, y, left_str, fg, CP437.BLACK,
			maxi(1, right_x - 2))
		grid.put_text(right_x, y, right_str, fg, CP437.BLACK,
			maxi(1, cols - right_x))
		grid.put_text(3, y + 1, "Folder: %s" % str(entry.get("folder", "")),
			fg, CP437.BLACK, maxi(1, cols - 3))
		y += 2


static func render_worldgen_progress(grid: TerminalGrid, wg: Dictionary) -> void:
	# Exact Classic DF 0.47.05 Worldgen Progress Screen (Reference 69-worldgen-progress.png)
	grid.clear(CP437.BLACK)
	var rows: int = grid.rows
	var cols: int = grid.cols

	var wname: String = str(wg.get("world_name", "Inalacamade"))
	var epithet: String = str(wg.get("epithet", "The Portentous Realms"))
	var region_title: String = str(wg.get("region_title", "The Lone Waters"))
	var rejected: int = int(wg.get("rejected", 0))
	var step_idx: int = int(wg.get("step_idx", 7))
	var done: bool = bool(wg.get("done", false))
	var cur_year: int = int(wg.get("year", 5))
	var hist_figs: int = int(wg.get("hist_figs", 155))
	var dead_cnt: int = int(wg.get("dead", 10))
	var events_cnt: int = int(wg.get("events", 264))
	var age_name: String = str(wg.get("age_name", "The Age of Myth"))
	var seed_val: int = int(wg.get("seed", 1337))
	var pan_x: int = int(wg.get("pan_x", 0))
	var pan_y: int = int(wg.get("pan_y", 0))

	var full_title: String = wname if epithet.is_empty() else "%s, \"%s\"" % [wname, epithet]
	var left_w: int = clampi(int(round(float(cols) * 0.46)), 34, maxi(34, cols - 26))
	var map_area_x: int = left_w + 1
	var map_area_w: int = maxi(20, cols - map_area_x - 1)

	# Top-left world name & Creating New Region
	grid.put_text(1, 0, full_title, CP437.LGRAY, CP437.BLACK, left_w)
	grid.put_text(1, 1, "Creating New Region (%d Rejected)" % rejected, CP437.LGRAY, CP437.BLACK, left_w)

	# Top-right region title centred over map column
	var rtx: int = map_area_x + maxi(0, (map_area_w - region_title.length()) / 2)
	grid.put_text(rtx, 0, region_title, CP437.LGRAY, CP437.BLACK, maxi(0, cols - rtx))

	# Left column: 7 generation steps
	var steps: Array[String] = [
		"Preparing elevation...",
		"Setting temperature...",
		"Running rivers...",
		"Growing vegetation...",
		"Verifying terrain...",
		"Importing wildlife...",
		"Recounting legends...",
	]
	var sy: int = 3
	var show_steps: int = mini(steps.size(), maxi(1, step_idx))
	for i in range(show_steps):
		if sy >= rows - 8:
			break
		grid.put_text(1, sy, steps[i], CP437.LGRAY, CP437.BLACK, left_w)
		sy += 1

	# Real field tallies (Slice Step 2; history sim is Step 4,
	# so no invented hist-fig/dead/event counters).
	var tallies: Dictionary = wg.get("tallies", {}) \
		if wg.get("tallies") is Dictionary else {}
	var wparams: Dictionary = wg.get("params", {}) \
		if wg.get("params") is Dictionary else {}
	if step_idx >= steps.size() and sy + 10 < rows - 1:
		sy += 1
		grid.put_text(1, sy, "Year %d" % cur_year, CP437.LGRAY, CP437.BLACK, left_w)
		sy += 1
		grid.put_text(1, sy, "Land tiles: %d" % int(tallies.get("land_tiles", 0)), CP437.LGRAY, CP437.BLACK, left_w)
		sy += 1
		grid.put_text(1, sy, "Ocean tiles: %d" % int(tallies.get("ocean_tiles", 0)), CP437.LGRAY, CP437.BLACK, left_w)
		sy += 1
		var hsum: Dictionary = wg.get("history_summary", {}) \
			if wg.get("history_summary") is Dictionary else {}
		grid.put_text(1, sy, "Civilizations: %d" % int(hsum.get("civs", int(wparams.get("total_civ_number", 0)))), CP437.LGRAY, CP437.BLACK, left_w)
		sy += 1
		grid.put_text(1, sy, "Sites: %d" % int(hsum.get("sites", 0)), CP437.LGRAY, CP437.BLACK, left_w)
		sy += 1
		grid.put_text(1, sy, "Historical figures: %d (%d dead)" % [int(hsum.get("figures", 0)), int(hsum.get("dead", 0))], CP437.LGRAY, CP437.BLACK, left_w)
		sy += 1
		grid.put_text(1, sy, "Events: %d" % int(hsum.get("events", 0)), CP437.LGRAY, CP437.BLACK, left_w)
		sy += 1
		grid.put_text(1, sy, str(wg.get("age_name", "")), CP437.LGRAY, CP437.BLACK, left_w)

	# Right side: large live deterministic CP437 ASCII world map positioned directly below region title
	var map_w: int = clampi(int(round(float(map_area_w) * 0.72)), 24, maxi(24, map_area_w - 2))
	var map_h: int = clampi(rows - 7, 16, 28)
	var map_ox: int = map_area_x + maxi(0, (map_area_w - map_w) / 2)
	var map_oy: int = 3

	var section: Dictionary = wg.get("world_section", {}) \
		if wg.get("world_section") is Dictionary else {}
	var biome_bytes := PackedByteArray()
	var dim_x: int = int(wparams.get("dim_x", 0))
	var dim_y: int = int(wparams.get("dim_y", 0))
	if not section.is_empty() and dim_x > 0:
		biome_bytes = Marshalls.base64_to_raw(
			str((section.get("fields_b64", {}) as Dictionary).get("biome", "")))
	for my in range(map_h):
		for mx in range(map_w):
			if biome_bytes.size() == dim_x * dim_y and dim_x > 0:
				var sx2: int = clampi(mx * dim_x / maxi(1, map_w), 0, dim_x - 1)
				var sy2: int = clampi(my * dim_y / maxi(1, map_h), 0, dim_y - 1)
				var b: int = biome_bytes[sy2 * dim_x + sx2]
				var glyphs: Array[int] = [CP437.G_WAVES, CP437.G_OMEGA,
					CP437.G_QUOTE, CP437.G_TILDE, CP437.G_COMMA,
					CP437.G_QUOTE, CP437.G_QUOTE, CP437.G_CLUB,
					CP437.G_TRI_UP, CP437.G_TRI_UP, CP437.G_INTERSECT,
					CP437.G_WAVES]
				var cols_b: Array[int] = [CP437.BLUE, CP437.WHITE,
					CP437.LCYAN, CP437.YELLOW, CP437.BROWN,
					CP437.BROWN, CP437.GREEN, CP437.LGREEN,
					CP437.LGRAY, CP437.WHITE, CP437.BROWN, CP437.LBLUE]
				grid.set_cell(map_ox + mx, map_oy + my,
					glyphs[clampi(b, 0, glyphs.size() - 1)],
					cols_b[clampi(b, 0, cols_b.size() - 1)], CP437.BLACK)
				continue
			var wx: float = float(mx + pan_x) / float(maxi(1, map_w - 1)) * 2.0 - 1.0
			var wy: float = float(my + pan_y) / float(maxi(1, map_h - 1)) * 2.0 - 1.0
			var h0: int = ((mx + pan_x) * 374761393 + (my + pan_y) * 668265263 + seed_val * 1442695041) & 0x7FFFFFFF
			h0 = ((h0 ^ (h0 >> 13)) * 1274126177) & 0x7FFFFFFF
			var nv: float = float((h0 >> 8) & 0xFF) / 255.0

			var glyph: int = CP437.G_WAVES
			var fg: int = CP437.BLUE
			var bg: int = CP437.BLACK

			# Organic multi-lobe continental elevation (no artificial cyan top strip)
			var lobe1: float = sqrt((wx - 0.15) * (wx - 0.15) * 1.1 + (wy + 0.05) * (wy + 0.05) * 0.82)
			var lobe2: float = sqrt((wx + 0.35) * (wx + 0.35) * 1.4 + (wy - 0.25) * (wy - 0.25) * 1.1)
			var dist: float = minf(lobe1, lobe2 * 1.15)
			var elev: float = 1.0 - dist + (nv - 0.5) * 0.38
			if my == 0 or my == map_h - 1 or mx == 0 or mx == map_w - 1:
				elev -= 0.28

			if elev < 0.18:
				glyph = CP437.G_WAVES
				fg = CP437.BLUE if elev < 0.06 else CP437.LBLUE
				if step_idx >= 3 and nv > 0.94 and elev > 0.10:
					fg = CP437.YELLOW
			elif elev < 0.36:
				if step_idx >= 4:
					glyph = CP437.G_QUOTE if nv > 0.48 else CP437.G_COMMA
					fg = CP437.GREEN if nv > 0.32 else CP437.BROWN
				else:
					glyph = CP437.G_DOT
					fg = CP437.BROWN
			elif elev < 0.64:
				if step_idx >= 4:
					glyph = CP437.G_INTERSECT if nv > 0.42 else CP437.G_CLUB
					fg = CP437.LGREEN if nv > 0.62 else CP437.GREEN
					if step_idx >= 7 and nv > 0.94:
						glyph = CP437.G_PI
						fg = CP437.LMAGENTA
					elif step_idx >= 7 and nv > 0.90:
						glyph = CP437.G_SQRT
						fg = CP437.LGREEN
				else:
					glyph = CP437.G_INTERSECT
					fg = CP437.BROWN
			elif elev < 0.80:
				glyph = CP437.G_TRI_UP
				fg = CP437.LGRAY if nv > 0.48 else CP437.DGRAY
			else:
				glyph = CP437.G_TRI_UP if nv > 0.32 else CP437.G_OMEGA
				fg = CP437.WHITE if nv > 0.38 else CP437.LRED

			grid.set_cell(map_ox + mx, map_oy + my, glyph, fg, bg)

	# Bottom status & controls
	if done:
		var done_msg: String = "%s has been created." % full_title
		grid.put_text(1, rows - 2, done_msg, CP437.LGRAY, CP437.BLACK, maxi(0, cols - 2))
		var fx: int = 1
		var flim: int = cols - 1
		var footer_segs: Array = [
			["Enter", CP437.LGREEN],
			[": Accept   ", CP437.WHITE],
			["a", CP437.LGREEN],
			[": Abort   ", CP437.WHITE],
			["p", CP437.LGREEN],
			[": Export image/info   ", CP437.WHITE],
			["Movement keys to view.", CP437.WHITE],
		]
		for fseg in footer_segs:
			if fx >= flim:
				break
			var fs: String = str(fseg[0])
			var fcol: int = int(fseg[1])
			grid.put_text(fx, rows - 1, fs, fcol, CP437.BLACK, mini(fs.length(), flim - fx))
			fx += fs.length()
	else:
		grid.put_text(1, rows - 1, "Generating world...  Press Space to finish or a to Abort.", CP437.LGRAY, CP437.BLACK, maxi(0, cols - 2))


## Start Playing -> Strictly Folder-Only World List (NO metadata cards, NO year/mode, NO rename/delete).
static func render_world_list(grid: TerminalGrid, folders: Array[String], sel_idx: int) -> void:
	grid.clear(CP437.BLACK)
	var rows: int = grid.rows
	var cols: int = grid.cols

	var px: int = maxi(2, (cols - 50) / 2)
	var pw: int = mini(50, cols - 4)
	var y: int = 3
	grid.put_text(px, y, "Select World", CP437.WHITE, CP437.BLACK, pw)
	y += 1
	for dx in range(pw):
		grid.set_cell(px + dx, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 2

	if folders.is_empty():
		grid.put_text(px, y, "No saved worlds found.", CP437.DGRAY, CP437.BLACK, pw)
	else:
		var vis: int = maxi(1, rows - y - 4)
		var clamped: int = clampi(sel_idx, 0, folders.size() - 1)
		var off: int = 0
		if clamped >= vis:
			off = clamped - vis + 1
		var end_i: int = mini(folders.size(), off + vis)
		for i in range(off, end_i):
			var folder_name: String = folders[i]
			var is_sel: bool = (i == clamped)
			var fg: int = CP437.WHITE if is_sel else CP437.LGRAY
			var bg: int = CP437.BLACK
			if is_sel:
				grid.fill_rect(px, y, pw, 1, CP437.G_SPACE, fg, bg)
				grid.put_text(px + 1, y, ">", CP437.YELLOW, bg, 1)
			# STRICT: folder name ONLY (zero metadata, zero year/mode, zero rename/delete)
			grid.put_text(px + 3, y, folder_name, fg, bg, pw - 4)
			y += 1

	_render_bottom_hint(grid, "Up/Down or -/+: Select   Enter: Open   Esc: Back", CP437.LGRAY)


static func _put_key_label(grid: TerminalGrid, x: int, y: int, key_str: String, label_str: String, max_x: int = -1, key_fg: int = CP437.LGREEN, label_fg: int = CP437.WHITE, bg: int = CP437.BLACK) -> int:
	if y < 0 or y >= grid.rows:
		return x
	var lim: int = grid.cols if max_x < 0 else mini(grid.cols, max_x)
	if x >= lim:
		return x
	var kw: int = mini(key_str.length(), lim - x)
	if kw > 0:
		grid.put_text(x, y, key_str, key_fg, bg, kw)
	var nx: int = x + kw
	if nx < lim and not label_str.is_empty():
		var lw: int = mini(label_str.length(), lim - nx)
		grid.put_text(nx, y, label_str, label_fg, bg, lw)
		nx += lw
	return nx


static func _render_title_credits(grid: TerminalGrid) -> void:
	var rows: int = grid.rows
	var cols: int = grid.cols
	if rows < 4:
		return
	var cred_y1: int = rows - 3
	var cred_y2: int = rows - 2
	# Fixed offsets at every grid width (measured 80..240 cols):
	# left credits x=8/x=4, right credits start at cols-29.
	grid.put_text(8, cred_y1, "Programmed by Tarn Adams", CP437.LCYAN, CP437.BLACK, maxi(0, cols - 8))
	grid.put_text(4, cred_y2, "Designed by Tarn and Zach Adams", CP437.LCYAN, CP437.BLACK, maxi(0, cols - 4))

	var right_l1: String = "Visit Bay 12 Games"
	var right_l2: String = "www.bay12games.com"
	var rx1: int = maxi(0, cols - 29)
	var rx2: int = maxi(0, cols - 29)
	grid.put_text(rx1, cred_y1, right_l1, CP437.LCYAN, CP437.BLACK, maxi(0, cols - rx1), TerminalGrid.JUSTIFY_RIGHT)
	grid.put_text(rx2, cred_y2, right_l2, CP437.LCYAN, CP437.BLACK, maxi(0, cols - rx2), TerminalGrid.JUSTIFY_RIGHT)

	var ver_str: String = "v%s" % VERSION_STRING
	var vx: int = maxi(0, cols - ver_str.length())
	grid.put_text(vx, rows - 1, ver_str, CP437.LGRAY, CP437.BLACK, ver_str.length(), TerminalGrid.JUSTIFY_RIGHT)


static func render_title_options(grid: TerminalGrid, sel_idx: int) -> void:
	grid.clear(CP437.BLACK)
	_put_centered(grid, 0, "Dwarf Fortress Options", CP437.WHITE)
	var labels: Array[String] = ["Return to Title Screen", "Save Game", "Key Bindings", "Export Local Image", "Music and Sound", "Abort Game"]
	var fgs: Array[int] = [CP437.WHITE, CP437.DGRAY, CP437.LGRAY, CP437.DGRAY, CP437.LGRAY, CP437.DGRAY]
	for i in range(labels.size()):
		var fg: int = CP437.WHITE if i == sel_idx and i in [0, 2, 4] else fgs[i]
		grid.put_text(27, 2 + i, labels[i], fg, CP437.BLACK, labels[i].length())

static func render_mode_select(grid: TerminalGrid, folder: String, modes: Array[Dictionary], sel_idx: int, status_msg: String, world_name: String = "") -> void:
	# Exact Classic DF 0.47.05 Mode Select Screen (Reference 71-mode-select.png)
	grid.clear(CP437.BLACK)
	var rows: int = grid.rows

	var top_y: int = 2 if rows == 25 else clampi((rows - 18) / 4, 2, maxi(2, rows - 21))
	_put_centered(grid, top_y, "Slaves to Armok:  God of Blood", CP437.LRED)
	_put_centered(grid, top_y + 1, "Chapter II: Dwarf Fortress", CP437.WHITE)
	_put_centered(grid, top_y + 3, _subtitle(), CP437.LGRAY)

	var disp_world: String = world_name
	var world_y: int = 9 if rows == 25 else mini(rows - 13, top_y + 6)
	_put_centered(grid, world_y, "%s, Folder: %s" % [disp_world, folder], CP437.WHITE)

	var mode_y: int = world_y + 2
	var clamped: int = clampi(sel_idx, 0, maxi(0, modes.size() - 1))
	var sel_mode: Dictionary = modes[clamped] if not modes.is_empty() else {}
	for i in range(modes.size()):
		var m: Dictionary = modes[i]
		var avail: bool = bool(m.get("available", true))
		var is_sel: bool = (i == clamped)
		var fg: int = CP437.DGRAY
		if is_sel:
			fg = CP437.WHITE if avail else CP437.LGRAY
		var y: int = mode_y + i
		if y < rows - 8:
			_put_centered(grid, y, str(m.get("label", "")), fg, CP437.BLACK)

	# Classic 3-line footer instructions (Enter / ESC / ?) above credits
	var inst_y: int = clampi(mode_y + modes.size() + 2, mode_y + modes.size() + 1, maxi(mode_y + modes.size() + 1, rows - 8))
	if rows != 25 and inst_y + 2 < rows - 3:
		_put_rich_centered(grid, inst_y, [
			["Press ", CP437.LGRAY],
			["Enter", CP437.LGREEN],
			[" to select an option.  ", CP437.LGRAY],
			["↑↓→←", CP437.LGREEN],
			[" scroll.", CP437.LGRAY],
		])
		_put_rich_centered(grid, inst_y + 1, [
			["Press ", CP437.LGRAY],
			["ESC", CP437.LGREEN],
			[" at any time to abort / return to world list.", CP437.LGRAY],
		])
		_put_rich_centered(grid, inst_y + 2, [
			["Press ", CP437.LGRAY],
			["?", CP437.LGREEN],
			[" at any time for the manual.", CP437.LGRAY],
		])

	var status_y: int = inst_y + 4
	if not sel_mode.is_empty() and not bool(sel_mode.get("available", true)) and status_y < rows - 3:
		var reason: String = str(sel_mode.get("reason", ""))
		if not reason.is_empty():
			_put_centered(grid, status_y, reason, CP437.LRED)
	elif not status_msg.is_empty() and status_y < rows - 3:
		_put_centered(grid, status_y, status_msg, CP437.YELLOW)

	_render_title_credits(grid)


static func _legends_from_history(record: Dictionary,
		hist: Dictionary) -> Dictionary:
	var figures: Array[Dictionary] = []
	for f in hist.get("figures", []):
		var life: String = "b. %d" % int(f["born"])
		if int(f.get("died", 0)) > 0:
			life += ", d. %d" % int(f["died"])
		figures.append({
			"display": "%s, \"%s\", %s %s" % [str(f["name"]),
				str(f["translated"]), str(f["race"]),
				str(f["title"])],
			"summary": "%s. %s." % [life, str(f["translated"])]})
	var raw_entries: Variant = record.get("legends_entries", [])
	if raw_entries is Array:
		for le in (raw_entries as Array):
			if le is Dictionary and str(le.get("category", "")) == "Historical Figures":
				var t: String = str(le.get("title", ""))
				if not t.is_empty():
					figures.append({"display": "%s, dwarf hero" % t,
						"summary": str(le.get("summary", ""))})
	var civ_by_id := {}
	for civ in hist.get("civs", []):
		civ_by_id[int(civ["id"])] = civ
	var sites: Array[Dictionary] = []
	for st in hist.get("sites", []):
		var owner: Dictionary = civ_by_id.get(int(st["civ"]), {})
		sites.append({"name": str(st["name"]),
			"translated": str(st["translated"]),
			"type": str(st["type"]),
			"summary": "Founded in %d. Population %d. Ruled by %s." % [
				int(st["founded"]), int(st["population"]),
				str(owner.get("translated", "no one"))]})
	var fort_name: String = str(record.get("fortress_name", ""))
	if not fort_name.is_empty():
		sites.append({"name": fort_name, "translated": fort_name,
			"type": "Fortress",
			"summary": "A dwarven fortress site chartered in this world."})
	var civs: Array[Dictionary] = []
	for civ in hist.get("civs", []):
		civs.append({
			"display": "%s (%s civilization)" % [
				str(civ["translated"]),
				str(civ["race"]).capitalize()],
			"summary": "%s, founded %d. %d sites, population %d. Ruler: %s.%s" % [
				str(civ["name"]), int(civ["founded"]),
				int(civ["sites"]), int(civ["population"]),
				str(civ["ruler"]),
				"" if bool(civ["alive"]) else " Fallen."]})
	var age_events: Array[Dictionary] = []
	for e in hist.get("events", []):
		age_events.append({"display": str(e["text"]),
			"summary": str(e["text"])})
	var wp: Dictionary = record.get("worldgen_params", {}) \
		if record.get("worldgen_params") is Dictionary else {}
	var sec: Dictionary = wp.get("world", {}) \
		if wp.get("world") is Dictionary else {}
	var tallies: Dictionary = sec.get("tallies", {})
	var regions: Array[Dictionary] = []
	for k in tallies:
		if k in ["land_tiles", "ocean_tiles"]:
			continue
		regions.append({"display": "%s (%d region tiles)" % [
			str(k).replace("_", " "), int(tallies[k])],
			"summary": "%d region tiles." % int(tallies[k])})
	var reveal: int = int((sec.get("params", {}) as Dictionary).get(
		"reveal_all_history", 1))
	var age_name: String = str(hist.get("age_name", "The Age of Myth"))
	var categories: Array[Dictionary] = [
		{"id": "figures", "label": "Historical Figures",
			"count": "%d/%d" % [figures.size(), figures.size()]},
		{"id": "sites", "label": "Sites",
			"count": "%d/%d" % [sites.size(), sites.size()]},
		{"id": "artifacts", "label": "Artifacts", "count": "0/0"},
		{"id": "codices", "label": "Codices, scrolls, etc.",
			"count": "0/0"},
		{"id": "regions", "label": "Regions",
			"count": "%d/%d" % [regions.size(), regions.size()]},
		{"id": "ug_regions", "label": "Underground Regions",
			"count": "0/0"},
		{"id": "civs", "label": "Civilizations and other entities",
			"count": "%d/%d" % [civs.size(), civs.size()]},
		{"id": "structures", "label": "Structures",
			"count": "0/0"},
		{"id": "maps", "label": "Historical Maps", "count": ""},
		{"id": "age", "label": age_name,
			"count": "%d/%d" % [age_events.size(),
				age_events.size()]},
	]
	return {"age_name": age_name,
		"events_left": 0 if reveal == 1 else age_events.size(),
		"categories": categories, "figures": figures,
		"sites": sites, "artifacts": [], "codices": [], "structures": [],
		"regions": regions, "ug_regions": [], "civs": civs,
		"age": age_events}

static func build_legends_data(record: Dictionary) -> Dictionary:
	# Slice Step 4: real generated history when the world has
	# fields; legacy canned lists only for pre-field records.
	var hist: Dictionary = _history_cached(record)
	if not (hist.get("civs", []) as Array).is_empty():
		return _legends_from_history(record, hist)
	var wseed: int = int(record.get("world_seed", 1337))
	var h: int = abs(wseed)
	var ages: Array[String] = [
		"The Age of Hydra and Savanna Titan",
		"The Age of Myth",
		"The Age of Legends",
		"The Age of Heroes",
	]
	var age_name: String = ages[(h / 7) % ages.size()]
	var figures: Array[Dictionary] = [
		{"display": "Baru Ustâbotun Osmosm, male hydra", "summary": "A legendary multi-headed hydra that roamed the northern wilds in year 1."},
		{"display": "Isa ènaomethu, \"Isa the Deep Hollow\", forgotten beast", "summary": "A subterranean terror lurking in the first cavern layer."},
		{"display": "Meli, \"The Murky\", forgotten beast", "summary": "A shadowy forgotten beast known for its venomous breath."},
		{"display": "Vucar Thol, \"Vucar the Deep\", forgotten beast", "summary": "An ancient beast of the deep caverns."},
		{"display": "Mut, \"Mut\", forgotten beast", "summary": "A primeval cavern creature of stone and ash."},
		{"display": "Isa, \"Isa\", forgotten beast", "summary": "A forgotten beast born in the darkness below the mountains."},
		{"display": "Tofì, \"Tofì\", forgotten beast", "summary": "A winged forgotten beast with eyes of fire."},
		{"display": "Mothram, \"Mothram\", forgotten beast", "summary": "A massive scaled horror of the underground seas."},
		{"display": "Ngerxung, \"Ngerxung\", forgotten beast", "summary": "A forgotten beast feared by subterranean tribes."},
		{"display": "One, \"One\", forgotten beast", "summary": "An enigmatic subterranean entity from the dawn of the world."},
		{"display": "Atkil Sitsugorhax, \"Atkil the Misty Shark\", forgotten beast", "summary": "A swift aquatic horror of the flooded tunnels."},
		{"display": "Ostar Shedim, \"The Burial of Shadow\", forgotten beast", "summary": "A dust-breathing beast of the deep chasms."},
		{"display": "Lekmukca, \"The God-forsaken Knots\", forgotten beast", "summary": "A twisted horror of the lower caves."},
		{"display": "Talin Lelgasigër, \"Talin Lushriver\", savanna titan", "summary": "A colossal titan wandering the warm savannas."},
		{"display": "Råsh Ngotol Tath, female vile ogress", "summary": "A fearsome ogress who raided frontier hamlets."},
		{"display": "Unu, \"Unu\", male freak of twilight", "summary": "A creature of twilight shadows."},
		{"display": "Nunòre, \"Nunòre\", male baying monster", "summary": "A howling predator of the moorlands."},
		{"display": "Ayanu, \"Ayanu\", male dark freak", "summary": "A nocturnal terror of the dark pits."},
		{"display": "Momuz Odrozibruk, \"Momuz Fatalashes\", male shadow creature", "summary": "A spirit of ash and ember."},
	]
	var raw_entries: Variant = record.get("legends_entries", [])
	if raw_entries is Array:
		for le in (raw_entries as Array):
			if le is Dictionary and str(le.get("category", "")) == "Historical Figures":
				var t: String = str(le.get("title", ""))
				if not t.is_empty():
					figures.append({
						"display": "%s, dwarf hero" % t,
						"summary": str(le.get("summary", "")),
					})

	var sites: Array[Dictionary] = [
		{"name": "Kulur Mizbo", "translated": "The Night of Whims", "type": "Cave", "summary": "A deep natural cavern inhabited by beasts."},
		{"name": "Stasozloz", "translated": "Nutsscar", "type": "Cave", "summary": "A winding rocky cave beneath the foothills."},
		{"name": "Mebzuthturel", "translated": "Oarlearned", "type": "Fortress", "summary": "A dwarven mountain fortress carved into granite."},
		{"name": "Egauxen", "translated": "Tamedsearch", "type": "Hamlet", "summary": "A quiet human farming settlement."},
		{"name": "Lafóathe", "translated": "Valerocks", "type": "Forest Retreat", "summary": "An elven canopy retreat among ancient oaks."},
		{"name": "Ngôgdang", "translated": "Fatherhorror", "type": "Dark Fortress", "summary": "A towering obsidian spire of the goblin lords."},
		{"name": "Ubbullur", "translated": "Vaulthated", "type": "Vault", "summary": "An ancient sealed vault of forgotten ages."},
		{"name": "Ubbulrerras", "translated": "Vaultfissures", "type": "Hillocks", "summary": "A peaceful cluster of dwarven hillocks."},
		{"name": "Inacengi", "translated": "Bedclapped", "type": "Hamlet", "summary": "A riverside hamlet on the borderlands."},
		{"name": "Aslezutes", "translated": "Warspider", "type": "Dark Pits", "summary": "Deep goblin breeding pits scarred by war."},
		{"name": "Naletícamela", "translated": "Sectfragrance", "type": "Forest Retreat", "summary": "A secluded elven glade."},
		{"name": "Idromrigòth", "translated": "Shortcrafted", "type": "Hillocks", "summary": "A dwarven farming and brewing hillocks."},
		{"name": "ókcatten", "translated": "Fingerchannel", "type": "Hillocks", "summary": "A dwarven settlement beside a mountain brook."},
	]
	var fort_name: String = str(record.get("fortress_name", ""))
	if not fort_name.is_empty():
		sites.append({
			"name": fort_name,
			"translated": fort_name,
			"type": "Fortress",
			"summary": "A dwarven fortress site chartered in this world.",
		})

	var codices: Array[Dictionary] = [
		{"display": "The Annals of Stone and Ember (codex)", "summary": "A bound dwarven codex chronicling the founding of Mebzuthturel."},
		{"display": "Treatise on Deep Delving (scroll)", "summary": "An ancient parchment scroll describing cavern geology."},
	]
	var structures: Array[Dictionary] = [
		{"display": "The Great Hall of Mebzuthturel (mead hall)", "summary": "A grand subterranean hall carved in granite at Oarlearned."},
		{"display": "The Shrine of Echoes (temple)", "summary": "A quiet stone shrine dedicated to the mountain spirits."},
	]
	var regions: Array[Dictionary] = [
		{"display": "The Land of Numbers (temperate shrubland)", "summary": "Rolling shrublands crossed by mountain brooks."},
		{"display": "The Whispering Hills (temperate forest)", "summary": "Dense broadleaf woodlands bordering the foothills."},
		{"display": "The Lone Waters (ocean)", "summary": "The cold northern sea surrounding the continent."},
		{"display": "The Tin Hill (hills)", "summary": "Rich ore-bearing hills claimed by dwarven prospectors."},
	]
	var ug_regions: Array[Dictionary] = [
		{"display": "The Deep Hollows (cavern layer 1)", "summary": "Moss-covered subterranean caverns lit by glowing fungi."},
		{"display": "The Dripping Caverns (cavern layer 2)", "summary": "Flooded limestone passages beneath the granite strata."},
		{"display": "The Magma Sea (deep underworld)", "summary": "A glowing expanse of molten stone deep beneath the mountains."},
	]
	var civs: Array[Dictionary] = [
		{"display": "The Granite Kingdom (Dwarven civilization)", "summary": "Mountainhome dwarves of Mebzuthturel and surrounding hillocks."},
		{"display": "The Verdant Canopy (Elven civilization)", "summary": "Forest-dwelling elves of Lafóathe and Naletícamela."},
		{"display": "The Amber League (Human civilization)", "summary": "Frontier human hamlets of Egauxen and Inacengi."},
		{"display": "The Obsidian Spire (Goblin civilization)", "summary": "Raiders based in Ngôgdang and Aslezutes."},
	]
	var age_events: Array[Dictionary] = [
		{"display": "Year 1: Baru Ustâbotun Osmosm claimed the northern wilds.", "summary": "The hydra established its lair in the foothills."},
		{"display": "Year 2: Mebzuthturel was founded by dwarven pioneers.", "summary": "The first mountain fortress was carved into granite."},
		{"display": "Year 4: The Annals of Stone and Ember was authored.", "summary": "A dwarven scholar compiled the early chronicle of the realm."},
		{"display": "Year 5: Expeditions prepared to strike the earth anew.", "summary": "Seven dwarves set out to establish a new fortress."},
	]

	var fig_total: int = maxi(155, figures.size() + 25)
	var fig_shown: int = mini(fig_total, maxi(130, figures.size()))
	var site_total: int = maxi(30, sites.size() + 17)
	var site_shown: int = sites.size()
	var events_total: int = 264 + (h % 80)

	var categories: Array[Dictionary] = [
		{"id": "figures", "label": "Historical Figures", "count": "%d/%d" % [fig_shown, fig_total]},
		{"id": "sites", "label": "Sites", "count": "%d/%d" % [site_shown, site_total]},
		{"id": "artifacts", "label": "Artifacts", "count": "0/0"},
		{"id": "codices", "label": "Codices, scrolls, etc.", "count": "%d/%d" % [codices.size(), codices.size()]},
		{"id": "regions", "label": "Regions", "count": "13/25"},
		{"id": "ug_regions", "label": "Underground Regions", "count": "12/20"},
		{"id": "civs", "label": "Civilizations and other entities", "count": "14/26"},
		{"id": "structures", "label": "Structures", "count": "%d/%d" % [structures.size(), structures.size()]},
		{"id": "maps", "label": "Historical Maps", "count": ""},
		{"id": "age", "label": age_name, "count": "%d/%d" % [events_total, events_total]},
	]

	return {
		"age_name": age_name,
		"events_left": 0,
		"categories": categories,
		"figures": figures,
		"sites": sites,
		"artifacts": [],
		"codices": codices,
		"structures": structures,
		"regions": regions,
		"ug_regions": ug_regions,
		"civs": civs,
		"age": age_events,
	}


static func render_title_legends(grid: TerminalGrid, record: Dictionary, sel_idx: int, legends_state: Dictionary = {}) -> void:
	# Exact Classic DF 0.47.05 Legends Screens:
	#   72-legends-main.png, 73-legends-historical-figures.png, 74-legends-sites.png
	grid.clear(CP437.BLACK)
	var rows: int = grid.rows
	var cols: int = grid.cols
	var data: Dictionary = build_legends_data(record)
	var subview: String = str(legends_state.get("subview", "main"))
	var filter_str: String = str(legends_state.get("filter_str", ""))
	var filter_editing: bool = bool(legends_state.get("filter_editing", false))
	var status_msg: String = str(legends_state.get("status_msg", ""))

	var col_mid: int = 30 if cols == 80 else clampi(int(round(float(cols) * 0.37)), 28, 44)
	var col_right: int = 55 if cols == 80 else clampi(int(round(float(cols) * 0.68)), 52, maxi(52, cols - 26))

	if subview == "figures" or subview == "artifacts" or subview == "codices" or subview == "regions" or subview == "ug_regions" or subview == "civs" or subview == "structures" or subview == "age":
		var title_map: Dictionary = {
			"figures": "Historical Figures",
			"codices": "Codices, scrolls, etc.",
			"regions": "Regions",
			"ug_regions": "Underground Regions",
			"civs": "Civilizations and other entities",
			"structures": "Structures",
			"age": str(data.get("age_name", "Historical Events")),
		}
		_put_centered(grid, 0, str(title_map.get(subview, "Legends")), CP437.WHITE)
		var all_items: Array = data.get(subview, [])
		var items: Array = []
		var flt_low: String = filter_str.to_lower()
		for f in all_items:
			var disp: String = str(f.get("display", ""))
			if flt_low.is_empty() or disp.to_lower().find(flt_low) >= 0:
				items.append(f)

		var y: int = 2
		if filter_editing or not filter_str.is_empty():
			grid.put_text(1, 1, "Filter: %s%s" % [filter_str, "_" if filter_editing else ""], CP437.YELLOW, CP437.BLACK, cols - 2)
		var list_h: int = maxi(1, rows - 5)
		if items.is_empty():
			grid.put_text(1, y, "No matching entries.", CP437.DGRAY, CP437.BLACK, cols - 2)
		else:
			var clamped: int = clampi(int(legends_state.get("sub_idx", 0)), 0, items.size() - 1)
			var off: int = maxi(0, clamped - list_h + 1) if clamped >= list_h else 0
			var end_i: int = mini(items.size(), off + list_h)
			for i in range(off, end_i):
				var is_sel: bool = (i == clamped)
				var fg: int = CP437.WHITE if is_sel else CP437.LGRAY
				var bg: int = CP437.BLACK
				if is_sel:
					grid.fill_rect(1, y, maxi(1, cols - 2), 1, CP437.G_SPACE, fg, bg)
				grid.put_text(1, y, str(items[i].get("display", "")), fg, bg, cols - 2)
				y += 1

		if not status_msg.is_empty() and rows >= 5:
			grid.put_text(1, rows - 3, status_msg, CP437.LCYAN, CP437.BLACK, cols - 2)

		if rows >= 3:
			_put_key_label(grid, 1, rows - 2, "Enter", ": select an option.", col_mid - 1)
			_put_key_label(grid, col_mid, rows - 2, "ESC", ": done.", col_right - 1)
			_put_key_label(grid, col_right, rows - 2, "p", ": export map/gen info.", cols)
			_put_key_label(grid, 1, rows - 1, "f", ": Filter on string", col_mid - 1)
			_put_key_label(grid, col_mid, rows - 1, "x", ": XML dump (incomplete)", cols)
		return

	if subview == "sites":
		# Reference 74-legends-sites.png
		_put_centered(grid, 0, "Sites", CP437.WHITE)
		var all_sites: Array = data["sites"]
		var sites: Array = []
		var flt_low2: String = filter_str.to_lower()
		for s in all_sites:
			var label_s: String = "%s, \"%s\"" % [str(s.get("name", "")), str(s.get("translated", ""))]
			if flt_low2.is_empty() or label_s.to_lower().find(flt_low2) >= 0 or str(s.get("type", "")).to_lower().find(flt_low2) >= 0:
				sites.append(s)

		var y2: int = 2
		if filter_editing or not filter_str.is_empty():
			grid.put_text(1, 1, "Filter: %s%s" % [filter_str, "_" if filter_editing else ""], CP437.YELLOW, CP437.BLACK, cols - 2)
		var type_x: int = clampi(int(round(float(cols) * 0.74)), 54, maxi(54, cols - 18))
		var list_h2: int = maxi(1, rows - 5)
		if sites.is_empty():
			grid.put_text(1, y2, "No matching sites.", CP437.DGRAY, CP437.BLACK, cols - 2)
		else:
			var clamped2: int = clampi(int(legends_state.get("sub_idx", 0)), 0, sites.size() - 1)
			var off2: int = maxi(0, clamped2 - list_h2 + 1) if clamped2 >= list_h2 else 0
			var end_i2: int = mini(sites.size(), off2 + list_h2)
			for i in range(off2, end_i2):
				var sdict: Dictionary = sites[i]
				var is_sel2: bool = (i == clamped2)
				var fg2: int = CP437.WHITE if is_sel2 else CP437.LGRAY
				var bg2: int = CP437.BLACK
				if is_sel2:
					grid.fill_rect(1, y2, maxi(1, cols - 2), 1, CP437.G_SPACE, fg2, bg2)
				var left_s: String = "%s, \"%s\"" % [str(sdict.get("name", "")), str(sdict.get("translated", ""))]
				grid.put_text(1, y2, left_s, fg2, bg2, maxi(1, type_x - 2))
				grid.put_text(type_x, y2, str(sdict.get("type", "")), fg2, bg2, maxi(1, cols - type_x - 1))
				y2 += 1

		if not status_msg.is_empty() and rows >= 5:
			grid.put_text(1, rows - 3, status_msg, CP437.LCYAN, CP437.BLACK, cols - 2)

		if rows >= 3:
			_put_key_label(grid, 1, rows - 2, "Enter", ": select an option.", col_mid - 1)
			_put_key_label(grid, col_mid, rows - 2, "ESC", ": done.", col_right - 1)
			_put_key_label(grid, col_right, rows - 2, "p", ": export site map.", cols, CP437.LGREEN, CP437.DGRAY)
			_put_key_label(grid, 1, rows - 1, "f", ": Filter on string", col_mid - 1)
			_put_key_label(grid, col_mid, rows - 1, "x", ": XML dump (incomplete)", cols)
		return

	if subview == "detail":
		var d_title: String = str(legends_state.get("detail_title", "Historical Record"))
		var d_body: String = str(legends_state.get("detail_body", ""))
		_put_centered(grid, 0, d_title, CP437.WHITE)
		grid.put_text(1, 3, d_body, CP437.LGRAY, CP437.BLACK, cols - 2)
		if rows >= 3:
			_put_key_label(grid, col_mid, rows - 2, "ESC", ": done.", cols)
		return

	# Default: Legends Main Screen (Reference 72-legends-main.png)
	_put_centered(grid, 0, "Legends", CP437.WHITE)
	grid.put_text(1, 2, "Historical events left to discover: %d" % int(data["events_left"]), CP437.LCYAN, CP437.BLACK, cols - 2)

	var cats: Array = data["categories"]
	var main_sel: int = clampi(int(legends_state.get("main_idx", sel_idx)), 0, maxi(0, cats.size() - 1))
	var count_x: int = clampi(int(round(float(cols) * 0.46)), 37, 52)
	var cy: int = 4
	for i in range(cats.size()):
		if cy >= rows - 3:
			break
		var cdict: Dictionary = cats[i]
		var is_sel_c: bool = (i == main_sel)
		var c_fg: int = CP437.WHITE if is_sel_c else CP437.LGRAY
		var c_bg: int = CP437.BLACK
		if is_sel_c:
			grid.fill_rect(1, cy, maxi(1, cols - 2), 1, CP437.G_SPACE, c_fg, c_bg)
		grid.put_text(1, cy, str(cdict.get("label", "")), c_fg, c_bg, maxi(1, count_x - 2))
		var cnt_str: String = str(cdict.get("count", ""))
		if not cnt_str.is_empty():
			grid.put_text(count_x, cy, cnt_str, CP437.LCYAN, c_bg, maxi(1, cols - count_x - 1))
		cy += 1

	if not status_msg.is_empty() and rows >= 5:
		grid.put_text(1, rows - 3, status_msg, CP437.LCYAN, CP437.BLACK, cols - 2)

	if rows >= 3:
		_put_key_label(grid, 1, rows - 2, "Enter", ": select an option.", col_mid - 1)
		_put_key_label(grid, col_mid, rows - 2, "ESC", ": done.", col_right - 1)
		_put_key_label(grid, col_right, rows - 2, "p", ": export map/gen info.", cols)
		_put_key_label(grid, col_mid, rows - 1, "x", ": XML dump (incomplete)", col_right - 1)
		_put_key_label(grid, col_right, rows - 1, "d", ": export detailed map.", cols)


const ADV_WORLD_PRESETS: Array[Dictionary] = [
	{"title": "LARGE ISLAND", "dims": "257x257", "blocks": 6},
	{"title": "LARGE REGION", "dims": "257x257", "blocks": 6},
	{"title": "MEDIUM ISLAND", "dims": "129x129", "blocks": 5},
	{"title": "MEDIUM REGION", "dims": "129x129", "blocks": 5},
	{"title": "SMALL ISLAND", "dims": "65x65", "blocks": 4},
	{"title": "SMALL REGION", "dims": "65x65", "blocks": 4},
	{"title": "SMALLER ISLAND", "dims": "33x33", "blocks": 3},
	{"title": "SMALLER REGION", "dims": "33x33", "blocks": 3},
	{"title": "POCKET ISLAND", "dims": "17x17", "blocks": 2},
	{"title": "POCKET REGION", "dims": "17x17", "blocks": 2},
]

const ADV_WORLD_PARAM_DEFS: Array[Dictionary] = [
	{"key": "use_seed", "label": "Use Seed", "indent": false, "type": "rand", "default": 0, "min": 0, "max": 1, "range": "0 to 1"},
	{"key": "seed_text", "label": "Seed", "indent": true, "type": "text", "default": "Seed text", "range": "Text"},
	{"key": "use_hist_seed", "label": "Use History Seed", "indent": false, "type": "rand", "default": 0, "min": 0, "max": 1, "range": "0 to 1"},
	{"key": "hist_seed_text", "label": "Seed", "indent": true, "type": "text", "default": "Seed text", "range": "Text"},
	{"key": "use_name_seed", "label": "Use Name Seed", "indent": false, "type": "rand", "default": 0, "min": 0, "max": 1, "range": "0 to 1"},
	{"key": "name_seed_text", "label": "Seed", "indent": true, "type": "text", "default": "Seed text", "range": "Text"},
	{"key": "use_creature_seed", "label": "Use Creature Seed", "indent": false, "type": "rand", "default": 0, "min": 0, "max": 1, "range": "0 to 1"},
	{"key": "creature_seed_text", "label": "Seed", "indent": true, "type": "text", "default": "Seed text", "range": "Text"},
	{"key": "embark_points", "label": "Embark Points", "indent": false, "type": "int", "default": 1504, "min": 0, "max": 10000, "step": 10, "range": "0 to 10000"},
	{"key": "end_year", "label": "End Year", "indent": false, "type": "int", "default": 1050, "min": 2, "max": 10000, "step": 25, "range": "2 to 10000"},
	{"key": "pop_cap", "label": "Population Cap After Civ Creation", "indent": false, "type": "int", "default": 15000, "min": 0, "max": 100000, "step": 500, "range": "0 to 100000"},
	{"key": "site_cap", "label": "Site Cap After Civ Creation", "indent": false, "type": "int", "default": 1500, "min": 0, "max": 10000, "step": 50, "range": "0 to 10000"},
	{"key": "beasts_dead_pct", "label": "Percentage Beasts Dead For Stoppage", "indent": false, "type": "int", "default": 80, "min": 0, "max": 100, "step": 5, "range": "0 to 100"},
	{"key": "megabeast_check_year", "label": "Year to Begin Checking Megabeast Percentage", "indent": false, "type": "int", "default": 300, "min": 0, "max": 10000, "step": 25, "range": "0 to 10000"},
	{"key": "cull_unimportant", "label": "Cull Unimportant Historical Figures", "indent": false, "type": "yesno", "default": 0, "min": 0, "max": 1, "range": "0 to 1"},
	{"key": "reveal_all_events", "label": "Reveal All Historical Events", "indent": false, "type": "yesno", "default": 1, "min": 0, "max": 1, "range": "0 to 1"},
]


static func render_create_world(grid: TerminalGrid, cfg: Dictionary, sel_idx: int, text_entry: TextEntry) -> void:
	# Exact Classic DF 0.47.05 Create New World Parameters (Reference 04-create-new-world-params.png)
	grid.clear(CP437.BLACK)
	var rows: int = grid.rows
	var cols: int = grid.cols

	_put_centered(grid, 0, "Create A World", CP437.WHITE)

	var param_rows: Array[Dictionary] = [
		{
			"label": "World Size",
			"key": "size_idx",
			"default": 3,
			"options": ["Pocket", "Smaller", "Small", "Medium", "Large"],
			"desc": "This controls the size of the world map.  Current: %s",
			"currents": ["17 x 17", "33 x 33", "65 x 65", "129 x 129", "257 x 257"],
		},
		{
			"label": "History",
			"key": "history_idx",
			"default": 2,
			"options": ["Very Short", "Short", "Medium", "Long", "Very Long"],
			"desc": "This controls the length of world history.  Current: %s",
			"currents": ["5 years", "125 years", "250 years", "550 years", "1050 years"],
		},
		{
			"label": "Number of Civilizations",
			"key": "civs_idx",
			"default": 2,
			"options": ["Very Low", "Low", "Medium", "High", "Very High"],
			"desc": "This controls the number of civilizations.  Current: %s",
			"currents": ["Very Low", "Low", "Medium", "High", "Very High"],
		},
		{
			"label": "Maximum Number of Sites",
			"key": "sites_idx",
			"default": 2,
			"options": ["Very Low", "Low", "Medium", "High", "Very High"],
			"desc": "This controls the maximum number of sites.  Current: %s",
			"currents": ["Very Low", "Low", "Medium", "High", "Very High"],
		},
		{
			"label": "Number of Beasts",
			"key": "beasts_idx",
			"default": 2,
			"options": ["Very Low", "Low", "Medium", "High", "Very High"],
			"desc": "This controls the number of beasts.  Current: %s",
			"currents": ["Very Low", "Low", "Medium", "High", "Very High"],
		},
		{
			"label": "Natural Savagery",
			"key": "savagery_idx",
			"default": 2,
			"options": ["Very Low", "Low", "Medium", "High", "Very High"],
			"desc": "This controls the natural savagery of the world.  Current: %s",
			"currents": ["Very Low", "Low", "Medium", "High", "Very High"],
		},
		{
			"label": "Mineral Occurrence",
			"key": "minerals_idx",
			"default": 2,
			"options": ["Very Rare", "Rare", "Sparse", "Frequent", "Everywhere"],
			"desc": "This controls how frequently minerals occur.  Current: %s",
			"currents": ["Very Rare", "Rare", "Sparse", "Frequent", "Everywhere"],
		},
	]

	var clamped_sel: int = clampi(sel_idx, 0, param_rows.size() - 1)
	var start_y: int = 2 if rows >= 31 else 1
	var footer_y: int = rows - 2 if rows >= 28 else rows - 1
	var desc_y: int = footer_y - 2
	var avail_h: int = maxi(14, desc_y - start_y)
	var stride: int = clampi(avail_h / param_rows.size(), 2, 4)
	if start_y + (param_rows.size() - 1) * stride + 1 >= desc_y:
		stride = maxi(2, (desc_y - 1 - start_y) / maxi(1, param_rows.size() - 1))

	# 5 evenly spaced option columns scaled proportionally to terminal width
	var opt_centers: Array[int] = [
		int(round(float(cols) * 0.17)),
		int(round(float(cols) * 0.33)),
		int(round(float(cols) * 0.50)),
		int(round(float(cols) * 0.66)),
		int(round(float(cols) * 0.82)),
	]

	for i in range(param_rows.size()):
		var p: Dictionary = param_rows[i]
		var y: int = start_y + i * stride
		var opt_y: int = y + 1
		if opt_y >= desc_y:
			break
		var is_focus: bool = (i == clamped_sel)
		var val_idx: int = clampi(int(cfg.get(str(p["key"]), int(p["default"]))), 0, 4)
		grid.put_text(2, y, str(p["label"]), CP437.WHITE, CP437.BLACK, cols - 4)
		var opts: Array = p["options"]
		for j in range(opts.size()):
			var opt_str: String = str(opts[j])
			var ox: int = clampi(opt_centers[j] - opt_str.length() / 2, 2, maxi(2, cols - opt_str.length() - 2))
			var is_val: bool = (j == val_idx)
			var fg: int = CP437.LGRAY
			var bg: int = CP437.BLACK
			if is_focus and is_val:
				fg = CP437.LCYAN
				bg = CP437.CYAN
			elif is_focus:
				fg = CP437.WHITE
			elif is_val:
				fg = CP437.LCYAN
			grid.put_text(ox, opt_y, opt_str, fg, bg, opt_str.length())

	# Description line for currently focused parameter
	var sel_p: Dictionary = param_rows[clamped_sel]
	var sel_val: int = clampi(int(cfg.get(str(sel_p["key"]), int(sel_p["default"]))), 0, 4)
	var cur_strs: Array = sel_p["currents"]
	var desc_line: String = str(sel_p["desc"]) % str(cur_strs[sel_val])
	if rows >= 4 and desc_y > 0:
		grid.put_text(2, desc_y, desc_line, CP437.WHITE, CP437.BLACK, cols - 4)

	if text_entry != null and text_entry.active:
		_render_inline_text_entry(grid, 2, maxi(2, rows - 8), mini(76, cols - 4), text_entry)

	# Bottom footer: 283946: Select   ESC: Abort   y: Go!
	if rows >= 2:
		var esc_x: int = clampi(int(round(float(cols) * 0.44)), 28, cols - 24)
		var go_x: int = clampi(int(round(float(cols) * 0.79)), esc_x + 14, cols - 10)
		_put_key_label(grid, 2, footer_y, "283946", ": Select", esc_x - 1)
		_put_key_label(grid, esc_x, footer_y, "ESC", ": Abort", go_x - 1)
		_put_key_label(grid, go_x, footer_y, "y", ": Go!", cols - 2)


static func render_advanced_world(grid: TerminalGrid, cfg: Dictionary, sel_idx: int, text_entry: TextEntry) -> void:
	# Exact Classic DF 0.47.05 Design New World Advanced Parameters (05) & Advanced Parameter List (06)
	grid.clear(CP437.BLACK)
	var rows: int = grid.rows
	var cols: int = grid.cols
	var subview: String = str(cfg.get("subview", "presets"))
	var param_sets: Array = cfg.get("param_sets", []) \
		if cfg.get("param_sets") is Array else []
	if param_sets.is_empty():
		param_sets = WorldGenParamsOwner.shipped_sets()
	var preset_idx: int = clampi(int(cfg.get("preset_idx", sel_idx)), 0, param_sets.size() - 1)
	var cur_set: Dictionary = param_sets[preset_idx]
	var preset: Dictionary = ADV_WORLD_PRESETS[clampi(preset_idx, 0, ADV_WORLD_PRESETS.size() - 1)]
	var preset_title: String = str(cfg.get("preset_title", str(preset["title"])))
	if preset_title.is_empty():
		preset_title = str(preset["title"])

	if subview == "params":
		# Reference 06-advanced-parameter-list.png
		_put_centered(grid, 0, preset_title, CP437.WHITE)
		var val_x: int = clampi(int(round(float(cols) * 0.74)), 54, maxi(54, cols - 18))
		var defs5: Array = WorldGenParamsOwner.param_defs()
		var p_sel: int = clampi(int(cfg.get("param_idx", 0)), 0, defs5.size() - 1)
		var list_h: int = maxi(1, rows - 9) # 16 rows + blank at 80x25 (capture 06)
		var off: int = maxi(0, p_sel - list_h + 1) if p_sel >= list_h else 0
		var end_i: int = mini(defs5.size(), off + list_h)

		for i in range(off, end_i):
			var pd: Dictionary = defs5[i]
			var py: int = 1 + (i - off)
			var is_sel_p: bool = (i == p_sel)
			var lbl_fg: int = CP437.WHITE if is_sel_p else CP437.LGRAY
			var val_fg: int = CP437.LCYAN if is_sel_p else CP437.CYAN
			var lx: int = 3 if bool(pd.get("indent", false)) else 2
			grid.put_text(lx, py, str(pd["label"]), lbl_fg, CP437.BLACK, maxi(1, val_x - lx - 1))

			var v_str: String = WorldGenParamsOwner.display_value(cur_set, pd)
			grid.put_text(val_x, py, v_str, val_fg, CP437.BLACK, maxi(1, cols - val_x - 1))

		# Range indicator line
		var cur_pd: Dictionary = defs5[p_sel]
		var range_y: int = maxi(1 + list_h + 1, rows - 6)
		if range_y < rows - 4:
			var cons: String = str(cur_pd.get("consumed", ""))
			var cons_txt: String = "" if cons == "consumed" else \
				("  (recorded; not yet consumed)" if cons == "pending" \
				else "  (recorded in world)")
			grid.put_text(2, range_y, "Range: %s%s" % [
				str(cur_pd.get("range", "0 to 1")), cons_txt],
				CP437.WHITE, CP437.BLACK, cols - 4)

		# Bottom 2-column controls
		if rows >= 5:
			var col2_x: int = clampi(int(round(float(cols) * 0.38)), 28, cols - 30)
			var esc_x: int = clampi(int(round(float(cols) * 0.72)), col2_x + 18, cols - 12)
			_put_key_label(grid, 2, rows - 4, "4", ": Decrease Value", col2_x - 1)
			_put_key_label(grid, col2_x, rows - 4, "6", ": Increase Value", cols - 1)
			_put_key_label(grid, 2, rows - 3, "8293", ": Scroll", cols - 1)
			_put_key_label(grid, 2, rows - 2, "Enter", ": Type Value", col2_x - 1)
			_put_key_label(grid, col2_x, rows - 2, "n", ": Nullify Value", cols - 1)
			_put_key_label(grid, 2, rows - 1, "p", ": Set Preset Field Values", esc_x - 1)
			_put_key_label(grid, esc_x, rows - 1, "ESC", ": Done", cols - 1)

		if text_entry != null and text_entry.active:
			_render_inline_text_entry(grid, 2, maxi(2, rows - 9), mini(76, cols - 4), text_entry)
		return

	# Default subview == "presets" (Reference 05-design-advanced-params.png)
	_put_rich_centered(grid, 0, [
		["Enter", CP437.LGREEN],
		[" TO CREATE THE WORLD.", CP437.WHITE],
	])

	var right_x: int = clampi(int(round(float(cols) * 0.72)), 52, maxi(52, cols - 20))
	var left_lim: int = maxi(24, right_x - 2)

	# Left top summary
	var seed_disp: String = str(cfg.get("seed_str", "Random")) if bool(cfg.get("custom_seed", false)) else "Random"
	var dims_disp: String = "%dx%d" % [
		WorldGenParamsOwner.get_int(cur_set, "DIM", 0, 0),
		WorldGenParamsOwner.get_int(cur_set, "DIM", 1, 0)]
	var name_disp: String = ("Name: %s" % str(cfg.get("world_name", ""))) if bool(cfg.get("world_name_custom", false)) else "Random Name"
	grid.put_text(1, 2, "Title: %s" % preset_title, CP437.LGRAY, CP437.BLACK, left_lim)
	grid.put_text(1, 3, "Seed: %s" % seed_disp, CP437.LGRAY, CP437.BLACK, left_lim)
	grid.put_text(1, 4, "Dimensions: %s" % dims_disp, CP437.LGRAY, CP437.BLACK, left_lim)
	grid.put_text(1, 5, name_disp, CP437.LGRAY, CP437.BLACK, left_lim)
	_put_key_label(grid, 1, 7, "e", ": Enter advanced parameters", left_lim, CP437.LGREEN, CP437.LGRAY)

	# Left hotkey list
	var hk_start_y: int = clampi(rows - 14, 10, maxi(10, rows - 14))
	var hk_rows: Array[Array] = [
		["a", ": New param set"],
		["c", ": Copy param set"],
		["d", ": Delete param set"],
		["8293", ": Scroll"],
		["t", ": Enter title"],
		["N", ": Use random name"],
		["n", ": Enter custom name"],
		["S", ": Use random seed"],
		["s", ": Enter custom seed"],
		["iupo", ": Change dimensions"],
		["F1", " to load the world params."],
		["F6", " to save the world params."],
	]
	for i in range(hk_rows.size()):
		var hy: int = hk_start_y + i
		if hy >= rows - 2:
			break
		_put_key_label(grid, 1, hy, str(hk_rows[i][0]), str(hk_rows[i][1]), left_lim, CP437.LGREEN, CP437.LGRAY)

	if rows >= 2:
		_put_key_label(grid, 1, rows - 1, "ESC", " to abort.", left_lim, CP437.LGREEN, CP437.LGRAY)

	if str(cfg.get("status_msg", "")) != "" and rows >= 4:
		grid.put_text(1, rows - 3, str(cfg["status_msg"]),
			CP437.LCYAN, CP437.BLACK, left_lim)
	# Right preset list (scrolls with selection)
	var list_off: int = maxi(0, preset_idx - maxi(1, rows - 4) + 1) \
		if preset_idx >= maxi(1, rows - 4) else 0
	for i in range(list_off, param_sets.size()):
		var py2: int = 2 + (i - list_off)
		if py2 >= rows - 1:
			break
		var is_sel_pr: bool = (i == preset_idx)
		var fg_pr: int = CP437.WHITE if is_sel_pr else CP437.LGRAY
		grid.put_text(right_x, py2, str(param_sets[i].get("title", "")), fg_pr, CP437.BLACK, maxi(1, cols - right_x - 1))

	if text_entry != null and text_entry.active:
		_render_inline_text_entry(grid, 2, maxi(2, rows - 8), mini(76, cols - 4), text_entry)


static func _render_inline_text_entry(grid: TerminalGrid, x: int, y: int, w: int, te: TextEntry) -> void:
	grid.fill_rect(x, y, w, 4, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	grid.put_text(x, y, "Editing %s (Enter: Confirm, Esc: Cancel, Ctrl+G: Generate):" % te.label, CP437.YELLOW, CP437.BLACK, w)
	var display_val: String = te.buffer
	var cur: int = clampi(te.cursor, 0, display_val.length())
	var shown: String = display_val.substr(0, cur) + "_" + display_val.substr(cur)
	grid.fill_rect(x, y + 1, w, 1, CP437.G_SPACE, CP437.WHITE, CP437.BLUE)
	grid.put_text(x + 1, y + 1, shown, CP437.WHITE, CP437.BLUE, w - 2)
	if not te.status_message.is_empty():
		grid.put_text(x, y + 2, te.status_message, CP437.LRED, CP437.BLACK, w)


static func render_about(grid: TerminalGrid) -> void:
	# Exact Classic DF 0.47.05 About Screen (Reference 09-about.png)
	grid.clear(CP437.BLACK)
	var rows: int = grid.rows
	var top_y: int = clampi((rows - 21) / 3, 2, maxi(2, rows - 22))

	_put_centered(grid, top_y, "Slaves to Armok:  God of Blood", CP437.LRED)
	_put_centered(grid, top_y + 1, "Chapter II: Dwarf Fortress", CP437.WHITE)
	_put_centered(grid, top_y + 3, "Histories of Avarice and Industry", CP437.LGRAY)

	var body_y: int = top_y + 5
	_put_centered(grid, body_y, "Copyright (C) 2002-2021 by Tarn Adams", CP437.WHITE)
	_put_centered(grid, body_y + 1, "This Version of DF used the FMOD Sound System", CP437.CYAN)
	_put_centered(grid, body_y + 2, "Copyright(C)1994-2006 Firelight Technologies Pty, Ltd.", CP437.CYAN)
	_put_centered(grid, body_y + 3, "This version of DF uses SDL: Simple DirectMedia Layer,", CP437.MAGENTA)
	_put_centered(grid, body_y + 4, "SDL_Image, SDL_ttf, Copyright(C)1997-2006 Sam Lantinga", CP437.MAGENTA)
	_put_centered(grid, body_y + 5, "See the SDL folder for license information.", CP437.MAGENTA)
	_put_centered(grid, body_y + 6, "Portions of this version are Copyright(C)2008", CP437.GREEN)
	_put_centered(grid, body_y + 7, "The FreeType Project (www.freetype.org).", CP437.GREEN)
	_put_centered(grid, body_y + 8, "All rights reserved.", CP437.GREEN)

	# OSDF remake credit (Mikey Bailey, 2026-12-18): sits in the blank row
	# below the classic credits so no original line moves.
	_put_centered(grid, body_y + 10, "This remake was made by Mikey Bailey.", CP437.WHITE)

	var prompt_y: int = mini(rows - 5, body_y + 12)
	if prompt_y > body_y + 8:
		_put_rich_centered(grid, prompt_y, [
			["Press ", CP437.LGRAY],
			["Enter", CP437.LGREEN],
			[" or ", CP437.LGRAY],
			["ESC", CP437.LGREEN],
			[" to return to the menu.", CP437.LGRAY],
		])

	_render_title_credits_footer(grid)


static func render_fortress_intro(grid: TerminalGrid, civ_name: String,
		predator_plural: String, fort_native: String, fort_translated: String) -> void:
	# Genuine 0.47.05 embark welcome (capture g08-embarked.png):
	# grey frame full grid, "A Dwarven Outpost" black on light grey
	# centred in the top frame, white justified body from col 2
	# row 2 width cols-4 (measured g08: cols 2-197 at 200 wide),
	# no footer. Owner: FortressIntro (text/vars/dismiss).
	grid.clear(CP437.BLACK)
	FortressRenderer._draw_classic_frame(grid, grid.cols, grid.rows, false)
	FortressRenderer._draw_top_title(grid, FortressIntroOwner.TITLE, 0, grid.cols)
	var width: int = maxi(1, grid.cols - 4)
	var lines := FortressIntroOwner.body_lines(civ_name, predator_plural,
		fort_native, fort_translated, maxi(1, grid.cols - 10), width)
	for i in range(lines.size()):
		var y: int = 2 + i
		if y >= grid.rows - 1:
			break
		grid.put_text(2, y, lines[i], CP437.WHITE, CP437.BLACK, width)


static func render_halted(grid: TerminalGrid) -> void:
	grid.clear(CP437.BLACK)
	var mid_y: int = maxi(4, grid.rows / 2 - 2)
	_put_centered(grid, mid_y, "Dwarf Fortress v%s has exited." % VERSION_STRING, CP437.WHITE)
	_put_centered(grid, mid_y + 2, "Press Enter or Esc to return to the Title Screen.", CP437.LGRAY)


static func _arena_species_entries(arena_ui: Dictionary) -> Array:
	var out: Array = []
	var ids: Array = CreatureTable.SPAWNABLE_SPECIES_IDS.duplicate()
	ids.sort_custom(func(a: Variant, b: Variant) -> bool:
		return str(CreatureTable.SPECIES_TABLE.get(str(a), {}).get("name", a)).to_lower() < str(CreatureTable.SPECIES_TABLE.get(str(b), {}).get("name", b)).to_lower())
	for sid_v in ids:
		var sid: String = str(sid_v)
		var nm: String = str(CreatureTable.SPECIES_TABLE.get(sid, {}).get("name", sid)).to_lower()
		out.append({"id": sid, "label": "%s, ♀" % nm, "name": nm})
		out.append({"id": sid, "label": "%s, ♂" % nm, "name": nm})
		if sid in ["dwarf", "human", "elf", "goblin", "kobold"]:
			out.append({"id": sid, "label": "%s woman, ♀" % nm, "name": nm})
			out.append({"id": sid, "label": "%s man, ♂" % nm, "name": nm})
	var filt: String = str(arena_ui.get("arena_filter", "")).to_lower()
	if not filt.is_empty():
		out = out.filter(func(e: Variant) -> bool: return filt in str((e as Dictionary)["label"]))
	return out


static func _arena_fullscreen_frame(grid: TerminalGrid, title: String) -> void:
	grid.clear(CP437.BLACK)
	FortressRenderer._draw_classic_frame(grid, grid.cols, grid.rows, false)
	if not title.is_empty():
		FortressRenderer._draw_top_title(grid, title, 0, grid.cols)


static func _render_arena_create(grid: TerminalGrid, arena_ui: Dictionary) -> void:
	_arena_fullscreen_frame(grid, "Create a Creature")
	var side: int = int(arena_ui.get("arena_side", 0))
	var side_lbl: String = "Independent" if side <= 0 else "#%d" % side
	var x: int = _put_key_label(grid, 2, 2, "sd", ": Side = ", grid.cols - 1, CP437.LGREEN, CP437.LGRAY)
	grid.put_text(x, 2, side_lbl, CP437.LRED if side <= 0 else CP437.LBLUE, CP437.BLACK, maxi(0, grid.cols - x))
	var col: int = int(arena_ui.get("arena_selector_col", 0))
	if col == 1:
		_put_key_label(grid, 34, 2, "-+/*", ": Change value", grid.cols - 1, CP437.LGREEN, CP437.LGRAY)
	var entries: Array = _arena_species_entries(arena_ui)
	var sel: int = clampi(int(arena_ui.get("arena_species_idx", 0)), 0, maxi(0, entries.size() - 1))
	var vis: int = 15
	var off: int = clampi(sel - vis + 1, 0, maxi(0, entries.size() - vis)) if sel >= vis else 0
	for i in range(vis):
		var idx: int = off + i
		if idx >= entries.size():
			break
		var fg: int = CP437.LCYAN if idx == sel and col == 0 else CP437.LGRAY
		grid.put_text(2, 4 + i, str((entries[idx] as Dictionary)["label"]), fg, CP437.BLACK, 30)
	var skills: Array[String] = ["Fighter", "Archer", "Axeman", "Swordsman", "Knife User", "Maceman", "Hammerman", "Spearman", "Pikeman", "Lasher", "Crossbowman", "Bowman", "Blowgunner", "Wrestler", "Striker"]
	var sel_name: String = str((entries[sel] as Dictionary).get("name", "")) if not entries.is_empty() else ""
	if sel_name == "dwarf":
		skills = ["Fighter", "Archer", "Axedwarf", "Swordsdwarf", "Knife User", "Macedwarf", "Hammerdwarf", "Speardwarf", "Pikedwarf", "Lasher", "Crossbowdwarf", "Bowdwarf", "Blowgunner", "Wrestler", "Striker"]
	var levels: Array[String] = ["Not", "Novice", "Adequate", "Competent", "Skilled", "Proficient", "Talented", "Adept", "Expert", "Professional", "Accomplished", "Great", "Master", "High Master", "Grand Master", "Legendary"]
	var skill_vals: Array = arena_ui.get("arena_skills", [])
	for i in range(skills.size()):
		var lvl: int = clampi(int(skill_vals[i]) if i < skill_vals.size() else 0, 0, levels.size() - 1)
		var lbl: String = "%s %s" % [levels[lvl], skills[i]]
		if lbl.length() > 20:
			lbl = lbl.substr(0, 20)
		var fg2: int = CP437.LCYAN if i == int(arena_ui.get("arena_skill_idx", 0)) and col == 1 else CP437.LGRAY
		grid.put_text(34, 4 + i, lbl, fg2, CP437.BLACK, 24)
	var items: Array = arena_ui.get("arena_items", [])
	for i in range(mini(15, items.size())):
		var fg3: int = CP437.LCYAN if i == int(arena_ui.get("arena_item_idx", 0)) and col == 2 else CP437.LGRAY
		grid.put_text(58, 4 + i, str(items[i]), fg3, CP437.BLACK, maxi(0, grid.cols - 58))
	var fy: int = 20
	_put_key_label(grid, 2, fy, "Enter", ": Create", 30, CP437.LGREEN, CP437.LGRAY)
	_put_key_label(grid, 34, fy, "n", ": New item", 56, CP437.LGREEN, CP437.LGRAY)
	_put_key_label(grid, 58, fy, "t", ": %s" % ("Tame/mountable" if bool(arena_ui.get("arena_tame", true)) else "Not tame/mountable"), grid.cols - 1, CP437.LGREEN, CP437.LGRAY)
	var blank_fg: int = CP437.LGRAY if items.is_empty() else CP437.LGREEN
	_put_key_label(grid, 2, fy + 1, "b", ": Blank list", 30, blank_fg, CP437.DGRAY if items.is_empty() else CP437.LGRAY)
	if not items.is_empty():
		_put_key_label(grid, 34, fy + 1, "r", ": Remove item", 56, CP437.LGREEN, CP437.LGRAY)
	var effects: Array[String] = ["No Effect", "Necromancer", "Animated corpse", "Raised returned stalker", "Disturbed dead", "Cursed", "Raised crypt hunter"]
	_put_key_label(grid, 58, fy + 1, "u", ": %s" % effects[posmod(int(arena_ui.get("arena_effect_idx", 0)), effects.size())], grid.cols - 1, CP437.LGREEN, CP437.LGRAY)
	_put_key_label(grid, 2, fy + 2, "ESC", ": Abort", 30, CP437.LGREEN, CP437.LGRAY)
	_put_key_label(grid, 34, fy + 2, "234689", ": Move selector", 56, CP437.LGREEN, CP437.LGRAY)
	if bool(arena_ui.get("arena_filtering", false)):
		var fx: int = _put_key_label(grid, 58, fy + 2, "f", ": ", grid.cols - 1, CP437.LGREEN, CP437.LGRAY)
		var ftxt: String = str(arena_ui.get("arena_filter", "")) + "_"
		grid.put_text(fx, fy + 2, ftxt, CP437.WHITE, CP437.GREEN, maxi(0, grid.cols - fx))
	else:
		_put_key_label(grid, 58, fy + 2, "f", ": Filter name", grid.cols - 1, CP437.LGREEN, CP437.LGRAY)


static func _render_arena_item(grid: TerminalGrid, arena_ui: Dictionary) -> void:
	_arena_fullscreen_frame(grid, "Select Item")
	var x: int = _put_key_label(grid, 2, 2, "Enter", " to select.  ", grid.cols - 1, CP437.LGREEN, CP437.LGRAY)
	_put_key_label(grid, x, 2, "ESC", " to abort.", grid.cols - 1, CP437.LGREEN, CP437.LGRAY)
	_put_key_label(grid, 2, 3, "468293", " scroll.  Type in parts of the name to narrow your search.", grid.cols - 1, CP437.LGREEN, CP437.LGRAY)
	var cats: Array = [
		["Weapons", ["iron whips", "iron battle axes", "iron war hammers", "iron short swords", "iron spears", "iron maces", "iron picks", "iron pikes", "iron halberds", "iron two-handed swords", "iron long swords", "iron mauls", "iron great axes", "large iron daggers", "iron scourges", "iron flails"]],
		["Training Weapons", ["wooden training axes", "wooden training swords", "wooden training spears"]],
		["Ammo", ["iron bolts", "iron arrows", "iron blowdarts"]],
		["Bodywear", ["iron breastplates", "iron mail shirts", "leather armor"]],
		["Headwear", ["iron helms", "iron caps"]],
		["Handwear", ["iron gauntlets", "leather gloves"]],
		["Footwear", ["iron high boots", "leather shoes"]],
		["Legwear", ["iron greaves", "leather leggings"]],
		["Shields", ["iron shields", "iron bucklers"]],
		["Tools", ["iron picks", "iron axes"]],
		["Crutches", ["wooden crutches"]],
	]
	var cat_idx: int = clampi(int(arena_ui.get("arena_item_cat_idx", 0)), 0, cats.size() - 1)
	for i in range(cats.size()):
		grid.put_text(2, 5 + i, str((cats[i] as Array)[0]), CP437.LCYAN if i == cat_idx else CP437.LGRAY, CP437.BLACK, 30)
	var items: Array = (cats[cat_idx] as Array)[1]
	var filt: String = str(arena_ui.get("arena_item_filter", "")).to_lower()
	if not filt.is_empty():
		items = items.filter(func(v: Variant) -> bool: return filt in str(v))
	var sel: int = clampi(int(arena_ui.get("arena_item_sel_idx", 0)), 0, maxi(0, items.size() - 1))
	for i in range(items.size()):
		grid.put_text(34, 5 + i, str(items[i]), CP437.LCYAN if i == sel else CP437.CYAN, CP437.BLACK, maxi(0, grid.cols - 34))
	if not filt.is_empty():
		grid.put_text(2, 4, filt + "_", CP437.WHITE, CP437.GREEN, 30)


static func _arena_look_lines(arena_sim: Simulation, arena_ui: Dictionary) -> Array:
	var w: SimWorld = arena_sim.world
	var cx: int = clampi(int(arena_ui.get("cursor_x", 0)), 0, w.width - 1)
	var cy: int = clampi(int(arena_ui.get("cursor_y", 0)), 0, w.height - 1)
	var cz: int = arena_sim.camera.z
	var lines: Array = []
	for c in arena_sim.creatures:
		if int(c["x"]) == cx and int(c["y"]) == cy and int(c["z"]) == cz:
			lines.append([str(c.get("name", "Creature")), CP437.WHITE])
	for it in arena_sim.items:
		if int(it["x"]) == cx and int(it["y"]) == cy and int(it["z"]) == cz:
			lines.append([str(it.get("name", "Item")), CP437.LGRAY])
	var ti: int = w.idx(cx, cy, cz)
	var sh: int = w.shape[ti]
	var mat: int = w.material[ti]
	var fl: int = w.flora[ti]
	if fl != SimWorld.FLORA_NONE:
		lines.append([str(GlyphTable.get_flora(fl).get("name", "Tree")), CP437.BLUE])
	elif w.fluid_depth[ti] > 0 and sh == SimWorld.SHAPE_OPEN_SPACE:
		lines.append(["Open Space", CP437.BLUE])
	elif sh == SimWorld.SHAPE_OPEN_SPACE:
		lines.append(["Open Space", CP437.BLUE])
	elif sh == SimWorld.SHAPE_WALL:
		lines.append(["Rock Block Wall", CP437.BLUE])
	elif sh == SimWorld.SHAPE_FORTIFICATION:
		lines.append(["Rock Block Fortification", CP437.BLUE])
	elif sh == SimWorld.SHAPE_RAMP:
		lines.append(["Rock Block Ramp", CP437.BLUE])
	elif mat == SimWorld.M_GRASS:
		lines.append(["Dense meadow-grass", CP437.BLUE])
	elif mat == SimWorld.M_YELLOW_SAND:
		lines.append(["yellow sand", CP437.BLUE])
	elif mat == SimWorld.M_RED_SAND:
		lines.append(["red sand", CP437.BLUE])
	elif mat == SimWorld.M_WHITE_SAND:
		lines.append(["white sand", CP437.BLUE])
	elif mat == SimWorld.M_CLAY:
		lines.append(["fire clay", CP437.BLUE])
	elif mat == SimWorld.M_SOIL:
		lines.append(["loam", CP437.BLUE])
	else:
		lines.append(["Rock Block Floor", CP437.BLUE])
	if w.fluid_depth[ti] > 0:
		lines.append(["%s %d/7" % ["Water" if w.fluid_type[ti] == SimWorld.F_WATER else "Magma", int(w.fluid_depth[ti])], CP437.LBLUE if w.fluid_type[ti] == SimWorld.F_WATER else CP437.LRED])
	return lines


static func render_arena(grid: TerminalGrid, renderer: FortressRenderer, arena_sim: Simulation, arena_ui: Dictionary) -> void:
	var mode: String = str(arena_ui.get("arena_mode", "main"))
	if mode == "create":
		_render_arena_create(grid, arena_ui)
		return
	if mode == "item":
		_render_arena_item(grid, arena_ui)
		return
	if mode in ["announcements", "reports"]:
		_arena_fullscreen_frame(grid, "Dwarf Fortress")
		grid.put_text(1, 0, " Page 1/1 ", CP437.BLACK, CP437.LGRAY, 10)
		var date_str: String = " 1st Granite, 1 "
		grid.put_text(maxi(1, grid.cols - 1 - date_str.length()), 0, date_str, CP437.BLACK, CP437.LGRAY, date_str.length())
		grid.put_text(2, 2, "No recent announcements." if mode == "announcements" else "No recent reports.", CP437.LGRAY, CP437.BLACK, grid.cols - 4)
		return
	if mode == "units":
		_arena_fullscreen_frame(grid, "Dwarf Fortress")
		var n: int = arena_sim.creatures.size()
		grid.put_text(2, 2, "Citizens (0)    Pets/Livestock (%d)    Others (%d)    Dead/Missing (0)" % [n, n], CP437.LGRAY, CP437.BLACK, grid.cols - 4)
		if n == 0:
			grid.put_text(2, 4, "You have not created any creatures yet.", CP437.LGRAY, CP437.BLACK, grid.cols - 4)
		else:
			var y: int = 4
			for c in arena_sim.creatures:
				grid.put_text(2, y, "%s    %s" % [str(c.get("name", "")), str(c.get("arena_side_label", "Independent"))], CP437.LGRAY, CP437.BLACK, grid.cols - 4)
				y += 1
		_put_key_label(grid, 2, grid.rows - 3, "ESC", " to return", grid.cols - 1, CP437.LGREEN, CP437.LGRAY)
		return
	if mode == "options":
		_arena_fullscreen_frame(grid, "Dwarf Fortress Options")
		var opts: Array[String] = ["Return to Game", "Save Game", "Key Bindings", "Export Local Image", "Music and Sound", "Abort Game"]
		var sel: int = clampi(int(arena_ui.get("arena_options_idx", 0)), 0, opts.size() - 1)
		var ox: int = maxi(2, grid.cols / 2 - 12)
		for i in range(opts.size()):
			grid.put_text(ox, 2 + i, opts[i], CP437.WHITE if i == sel else CP437.LGRAY, CP437.BLACK, 30)
		return
	if mode in ["help", "movies"]:
		_arena_fullscreen_frame(grid, "Dwarf Fortress")
		grid.put_text(2, 2, "Object Testing Arena" if mode == "help" else "Movies", CP437.WHITE, CP437.BLACK, grid.cols - 4)
		grid.put_text(2, 4, "k: Look Around / Create    Tab: Move this menu/map" if mode == "help" else "No movies.", CP437.LGRAY, CP437.BLACK, grid.cols - 4)
		_put_key_label(grid, 2, grid.rows - 3, "ESC", " to return", grid.cols - 1, CP437.LGREEN, CP437.LGRAY)
		return
	# Map modes: main / look / view / hotkeys / tree / weather.
	grid.clear(CP437.BLACK)
	renderer.compute_layout(grid.cols, grid.rows, arena_sim.camera.menu_arrangement)
	FortressRenderer._draw_classic_frame(grid, grid.cols, grid.rows, true)
	for dx in renderer.divider_xs:
		if dx > 0 and dx < grid.cols - 1:
			grid.fill_rect(dx, 0, 1, grid.rows, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)
	var frame_right: int = grid.cols - 1
	FortressRenderer._draw_top_title(grid, "Dwarf Fortress", 0, frame_right + 1)
	if bool(arena_ui.get("paused", false)):
		grid.put_text(1, 0, "*PAUSED*", CP437.LCYAN, CP437.GREEN, 8)
	var idl_str: String = " Idlers: 0 "
	grid.put_text(maxi(1, frame_right - idl_str.length()), 0, idl_str, CP437.YELLOW, CP437.BROWN, idl_str.length())
	renderer._render_map(grid, arena_sim, arena_ui)
	_arena_map_postprocess(grid, renderer, arena_sim)
	# Menu pane.
	var rx: int = renderer.menu_rect.position.x + 1
	var rw: int = maxi(0, renderer.menu_rect.size.x - 1)
	var ry0: int = renderer.menu_rect.position.y
	var ry1: int = ry0 + renderer.menu_rect.size.y
	if rw > 0:
		grid.fill_rect(renderer.menu_rect.position.x, ry0, renderer.menu_rect.size.x, renderer.menu_rect.size.y, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
		var max_x: int = rx + rw
		var put_line := func(ky: int, key_str: String, lbl: String) -> void:
			if ky < ry1:
				var nx: int = _put_key_label(grid, rx, ky, key_str, "", max_x, CP437.LGREEN, CP437.LGRAY)
				if nx < max_x:
					grid.put_text(nx, ky, ": " + lbl, CP437.LGRAY, CP437.BLACK, max_x - nx)
		if mode == "main":
			var y: int = ry0 + 1
			put_line.call(y, "a", "View Announcements"); y += 1
			put_line.call(y, "r", "Reports"); y += 1
			put_line.call(y, "u", "Unit List"); y += 1
			put_line.call(y, "k", "Look Around / Create"); y += 1
			put_line.call(y, "v", "View Units"); y += 1
			put_line.call(y, "H", "Hot Keys"); y += 1
			put_line.call(y, "cC", "Conflict Level"); y += 1
			var conflict_lbl: String = str(arena_ui.get("arena_conflict_level", "No Quarter"))
			var conflict_cols: Array[int] = [CP437.LMAGENTA, CP437.LRED, CP437.YELLOW, CP437.LCYAN, CP437.WHITE, CP437.LGREEN, CP437.LGRAY]
			grid.put_text(rx + 4, y, conflict_lbl, conflict_cols[clampi(int(arena_ui.get("arena_conflict_idx", 0)), 0, 6)], CP437.BLACK, maxi(0, rw - 4))
			y += 1
			put_line.call(y, "m", "Morale/Fear %s" % ("On" if bool(arena_ui.get("arena_morale_on", false)) else "Off")); y += 1
			put_line.call(y, "w", "Set Weather/Temp/Time"); y += 1
			y += 1
			put_line.call(y, "Tab", "Move this menu/map"); y += 1
			var h_end: int = _put_key_label(grid, rx, y, "?", ": Help   ", max_x, CP437.LGREEN, CP437.LGRAY)
			var e_end: int = _put_key_label(grid, h_end, y, "ESC", "", max_x, CP437.LGREEN, CP437.LGRAY)
			if e_end < max_x:
				grid.put_text(e_end, y, ": Options", CP437.LGRAY, CP437.BLACK, max_x - e_end)
			y += 1
			put_line.call(y, ";", "Movies"); y += 2
			var p_lbl: String = "Resume" if bool(arena_ui.get("paused", false)) else "Pause"
			var sp_end: int = _put_key_label(grid, rx, y, "Space", ": %s " % p_lbl, max_x, CP437.LGREEN, CP437.LGRAY)
			if bool(arena_ui.get("paused", false)):
				var dot_end: int = _put_key_label(grid, sp_end, y, ".", "", max_x, CP437.LGREEN, CP437.LGRAY)
				if dot_end < max_x:
					grid.put_text(dot_end, y, ": One-Step", CP437.LGRAY, CP437.BLACK, max_x - dot_end)
		elif mode == "look":
			var lines: Array = _arena_look_lines(arena_sim, arena_ui)
			var ly: int = ry0 + 1
			for ln in lines:
				grid.put_text(rx, ly, str((ln as Array)[0]), int((ln as Array)[1]), CP437.BLACK, rw)
				ly += 1
			var fy: int = maxi(ly + 2, ry1 - 16)
			put_line.call(fy, "c", "Create creature"); fy += 1
			put_line.call(fy, "t", "Create tree"); fy += 1
			put_line.call(fy, "w", "Place water"); fy += 1
			put_line.call(fy, "l", "Place magma"); fy += 1
			var here: bool = false
			for c in arena_sim.creatures:
				if int(c["x"]) == int(arena_ui["cursor_x"]) and int(c["y"]) == int(arena_ui["cursor_y"]) and int(c["z"]) == arena_sim.camera.z:
					here = true
			if here:
				put_line.call(fy, "a", "Assume control"); fy += 1
				put_line.call(fy, "r", "Mount"); fy += 1
			fy += 1
			var w: SimWorld = arena_sim.world
			var above_open: bool = true
			if arena_sim.camera.z + 1 < w.depth:
				var ai: int = w.idx(clampi(int(arena_ui["cursor_x"]), 0, w.width - 1), clampi(int(arena_ui["cursor_y"]), 0, w.height - 1), arena_sim.camera.z + 1)
				above_open = w.shape[ai] == SimWorld.SHAPE_OPEN_SPACE
			var rel_z: int = arena_sim.camera.z - w.surface_z
			var ground_lbl: String = "Above Ground" if rel_z >= 0 else "Below Ground"
			var sx: int = rx
			var out_lbl: String = "Outside " if above_open else "Inside "
			grid.put_text(sx, fy, out_lbl, CP437.LCYAN if above_open else CP437.YELLOW, CP437.BLACK, maxi(0, max_x - sx))
			sx += out_lbl.length()
			grid.put_text(sx, fy, "Light ", CP437.YELLOW, CP437.BLACK, maxi(0, max_x - sx))
			sx += 6
			grid.put_text(sx, fy, ground_lbl, CP437.LGREEN, CP437.BLACK, maxi(0, max_x - sx))
			fy += 2
			if here:
				var ex: int = _put_key_label(grid, rx, fy, "Enter", ": View   ", max_x, CP437.LGREEN, CP437.LGRAY)
				_put_key_label(grid, ex, fy, "F", ": Follow", max_x, CP437.LGREEN, CP437.LGRAY)
				fy += 1
			var ex2: int = _put_key_label(grid, rx, fy, "ESC", ": Done   ", max_x, CP437.LGREEN, CP437.LGRAY)
			_put_key_label(grid, ex2, fy, "+-*/", ": Scroll", max_x, CP437.LGREEN, CP437.LGRAY)
		elif mode == "view":
			var best: Dictionary = {}
			var best_d: int = 1000000
			for c in arena_sim.creatures:
				var d: int = absi(int(c["x"]) - int(arena_ui["cursor_x"])) + absi(int(c["y"]) - int(arena_ui["cursor_y"]))
				if d < best_d:
					best_d = d
					best = c
			if not best.is_empty():
				grid.put_text(rx, ry0 + 1, str(best.get("name", "")), CP437.LCYAN, CP437.BLACK, rw)
				grid.put_text(rx, ry0 + 2, str(best.get("arena_side_label", "Independent")), CP437.LRED, CP437.BLACK, rw)
				grid.put_text(rx, ry0 + 3, "♀" if str(best.get("sex", "female")) == "female" else "♂", CP437.LGRAY, CP437.BLACK, rw)
				var cy2: int = ry0 + 12
				var cx2: int = _put_key_label(grid, rx, cy2, "c", ": Combat ", max_x, CP437.LGREEN, CP437.LGRAY)
				cx2 = _put_key_label(grid, cx2, cy2, "b", ": Labor ", max_x, CP437.LGREEN, CP437.LGRAY)
				_put_key_label(grid, cx2, cy2, "m", ": Misc", max_x, CP437.LGREEN, CP437.LGRAY)
				_put_key_label(grid, rx, cy2 + 1, "Enter", ": View Job", max_x, CP437.LGREEN, CP437.DGRAY)
			var fy2: int = maxi(ry0 + 4, ry1 - 5)
			var vx: int = rx
			for pair in [["g", ":Gen "], ["i", ":Inv "], ["p", ":Prf "], ["w", ":Wnd "], ["z", ":St"]]:
				vx = _put_key_label(grid, vx, fy2, str((pair as Array)[0]), str((pair as Array)[1]), max_x, CP437.LGREEN, CP437.LGRAY)
			var ex3: int = _put_key_label(grid, rx, fy2 + 1, "ESC", ": Done   ", max_x, CP437.LGREEN, CP437.LGRAY)
			_put_key_label(grid, ex3, fy2 + 1, "f", ": Follow", max_x, CP437.LGREEN, CP437.LGRAY)
		elif mode == "hotkeys":
			for i in range(16):
				var key_lbl: String = "F%d" % (i + 1) if i < 8 else "Shift+F%d" % (i - 7)
				grid.put_text(rx, ry0 + 1 + i, "Hotkey %d  None " % (i + 1), CP437.LGRAY, CP437.BLACK, rw)
				grid.put_text(rx + 14, ry0 + 1 + i, key_lbl, CP437.LGREEN, CP437.BLACK, maxi(0, rw - 14))
			var hy: int = ry0 + 18
			put_line.call(hy, "n", "Change Name"); hy += 1
			put_line.call(hy, "z", "Zoom Here"); hy += 1
			put_line.call(hy, "ESC", "Back")
		elif mode == "tree":
			var names: Array[String] = ["abaca tree", "banana tree", "carambola tree", "cashew tree", "coffee tree", "durian tree", "guava tree", "papaya tree", "paradise nut tree", "rambutan tree", "tea tree", "avocado tree", "lime tree", "pomelo tree", "citron tree", "orange tree", "bitter orange tree", "finger lime tree", "round lime tree", "desert lime tree", "kumquat tree", "custard-apple tree", "date palm", "lychee tree", "macadamia tree", "olive tree", "pomegranate tree", "apricot tree", "bayberry tree", "cherry tree", "ginkgo tree", "hazel tree", "peach tree", "pear tree", "pecan tree", "persimmon tree", "plum tree", "sand pear tree", "walnut tree", "mangrove", "saguaro", "pine", "cedar", "oak", "mahogany", "acacia", "kapok", "maple", "willow", "tower-cap", "black-cap", "nether-cap", "goblin-cap", "fungiwood", "tunnel tube", "spore tree", "blood thorn", "glumprong"]
			var filt: String = str(arena_ui.get("arena_tree_filter", "")).to_lower()
			if not filt.is_empty():
				names = names.filter(func(v: String) -> bool: return filt in v)
			var sel: int = clampi(int(arena_ui.get("arena_tree_idx", 0)), 0, maxi(0, names.size() - 1))
			arena_ui["arena_tree_idx"] = sel
			var vis: int = maxi(1, ry1 - ry0 - 7)
			var off: int = clampi(sel - vis + 1, 0, maxi(0, names.size() - vis)) if sel >= vis else 0
			for i in range(vis):
				if off + i >= names.size():
					break
				grid.put_text(rx, ry0 + 1 + i, names[off + i], CP437.LCYAN if off + i == sel else CP437.LGRAY, CP437.BLACK, rw)
			var ages: Array[String] = ["100 Years Old", "10 Years Old", "1 Year Old", "Sapling"]
			var fy3: int = ry1 - 6
			put_line.call(fy3, "Enter", "Place tree"); fy3 += 1
			if bool(arena_ui.get("arena_tree_filtering", false)):
				var fx: int = _put_key_label(grid, rx, fy3, "f", ": ", max_x, CP437.LGREEN, CP437.LGRAY)
				grid.put_text(fx, fy3, str(arena_ui.get("arena_tree_filter", "")) + "_", CP437.WHITE, CP437.GREEN, maxi(0, max_x - fx))
			else:
				put_line.call(fy3, "f", "Filter")
			fy3 += 1
			put_line.call(fy3, "a", ages[posmod(int(arena_ui.get("arena_tree_age_idx", 0)), ages.size())]); fy3 += 1
			put_line.call(fy3, "+-*/", "Select"); fy3 += 1
			put_line.call(fy3, "ESC", "Done")
	# Minimap pane.
	if renderer.minimap_pane_rect.size.x > 0 and renderer.minimap_pane_rect.size.y > 0:
		grid.fill_rect(renderer.minimap_pane_rect.position.x, renderer.minimap_pane_rect.position.y, renderer.minimap_pane_rect.size.x, renderer.minimap_pane_rect.size.y, CP437.G_SPACE, CP437.BLACK, CP437.BLACK)
		renderer.minimap_rect = renderer.compute_minimap_draw_rect(arena_sim, renderer.minimap_pane_rect)
		_render_arena_minimap(grid, arena_sim, renderer.minimap_rect)
	# Weather overlay centred over the map.
	if mode == "weather":
		_render_arena_weather(grid, renderer, arena_ui)
	# Absolute-elevation strip: surface is 114 of 228 (live-captured).
	_render_arena_z_strip(grid, arena_sim)
	var arena_ann_rect: Rect2i = renderer.announcement_rect if (renderer.announcement_rect.size.x > 0 and renderer.announcement_rect.size.y > 0) else renderer.map_rect
	AnnouncementPresentation.render_bottom_lines(grid, arena_sim, arena_ann_rect)


static func _arena_map_postprocess(grid: TerminalGrid, renderer: FortressRenderer, arena_sim: Simulation) -> void:
	# Arena surface/underground open tiles look down to the first solid or
	# fluid (dots/walls/fluid on black), never cyan air stipple; cyan
	# stipple is only +2..+4 air. Block floors are '+' (live capture).
	var w: SimWorld = arena_sim.world
	var cam: CameraState = arena_sim.camera
	var rel_z: int = cam.z - w.surface_z
	for sy in range(renderer.map_rect.size.y):
		for sx in range(renderer.map_rect.size.x):
			var wx: int = cam.x + sx
			var wy: int = cam.y + sy
			var gx: int = renderer.map_rect.position.x + sx
			var gy: int = renderer.map_rect.position.y + sy
			if wx < 0 or wy < 0 or wx >= w.width or wy >= w.height:
				grid.set_cell(gx, gy, CP437.G_SPACE, CP437.BLACK, CP437.BLACK)
				continue
			var ti: int = w.idx(wx, wy, cam.z)
			if w.shape[ti] == SimWorld.SHAPE_FLOOR and w.material[ti] == SimWorld.M_LIMESTONE and w.is_constructed_idx(ti):
				if w.fluid_depth[ti] <= 0 and w.flora[ti] == SimWorld.FLORA_NONE and not w.tile_creatures.has(ti) and not w.tile_items.has(ti):
					grid.set_cell(gx, gy, CP437.char_to_code("+"), CP437.LGRAY, CP437.BLACK)
				continue
			if rel_z >= 2:
				continue
			if w.shape[ti] != SimWorld.SHAPE_OPEN_SPACE or w.fluid_depth[ti] > 0:
				continue
			if w.tile_creatures.has(ti) or w.tile_items.has(ti) or w.tile_buildings.has(ti):
				continue
			var placed: bool = false
			for bz in range(cam.z - 1, maxi(-1, w.surface_z - 5), -1):
				var bi: int = w.idx(wx, wy, bz)
				if w.fluid_depth[bi] > 0:
					var fg: int = CP437.LRED if w.fluid_type[bi] == SimWorld.F_MAGMA else CP437.LBLUE
					grid.set_cell(gx, gy, CP437.char_to_code("~"), fg, CP437.BLACK)
					placed = true
					break
				if w.shape[bi] == SimWorld.SHAPE_WALL or w.shape[bi] == SimWorld.SHAPE_FORTIFICATION:
					grid.set_cell(gx, gy, CP437.G_MID_DOT, CP437.LGRAY, CP437.BLACK)
					placed = true
					break
				if w.shape[bi] != SimWorld.SHAPE_OPEN_SPACE:
					grid.set_cell(gx, gy, CP437.G_MID_DOT, CP437.LGRAY, CP437.BLACK)
					placed = true
					break
			if not placed:
				grid.set_cell(gx, gy, CP437.G_SPACE, CP437.BLACK, CP437.BLACK)


static func _render_arena_minimap(grid: TerminalGrid, arena_sim: Simulation, rect: Rect2i) -> void:
	# Whole 144x144 arena sampled into the pane; priority magma, water,
	# grass/sand/soil, wall '0', block floor '+', open cyan stipple.
	var w: SimWorld = arena_sim.world
	var cam: CameraState = arena_sim.camera
	if rect.size.x <= 0 or rect.size.y <= 0:
		return
	for my in range(rect.size.y):
		var wy0: int = my * w.height / rect.size.y
		var wy1: int = maxi(wy0 + 1, (my + 1) * w.height / rect.size.y)
		for mx in range(rect.size.x):
			var wx0: int = mx * w.width / rect.size.x
			var wx1: int = maxi(wx0 + 1, (mx + 1) * w.width / rect.size.x)
			var magma: int = 0
			var water: int = 0
			var grass: int = 0
			var sand: int = 0
			var soil: int = 0
			var wall: int = 0
			var floor_n: int = 0
			var open_n: int = 0
			for wy in range(wy0, wy1):
				for wx in range(wx0, wx1):
					var ti: int = w.idx(wx, wy, cam.z)
					# Open tiles sample the first solid/fluid below, as the map does.
					if w.shape[ti] == SimWorld.SHAPE_OPEN_SPACE and w.fluid_depth[ti] <= 0 and cam.z - w.surface_z < 2:
						for bz in range(cam.z - 1, maxi(-1, w.surface_z - 5), -1):
							var bi: int = w.idx(wx, wy, bz)
							if w.fluid_depth[bi] > 0 or w.shape[bi] != SimWorld.SHAPE_OPEN_SPACE:
								ti = bi
								break
					if w.fluid_depth[ti] > 0 and w.fluid_type[ti] == SimWorld.F_MAGMA:
						magma += 1
					elif w.fluid_depth[ti] > 0 and w.fluid_type[ti] == SimWorld.F_WATER:
						water += 1
					elif w.material[ti] == SimWorld.M_GRASS:
						grass += 1
					elif w.material[ti] in [SimWorld.M_YELLOW_SAND, SimWorld.M_RED_SAND, SimWorld.M_WHITE_SAND]:
						sand += 1
					elif w.material[ti] in [SimWorld.M_SOIL, SimWorld.M_CLAY]:
						soil += 1
					elif w.shape[ti] == SimWorld.SHAPE_WALL or w.shape[ti] == SimWorld.SHAPE_FORTIFICATION:
						wall += 1
					elif w.shape[ti] == SimWorld.SHAPE_FLOOR:
						floor_n += 1
					else:
						open_n += 1
			var glyph: int = CP437.G_SHADE_MED
			var fg: int = CP437.CYAN
			var best: int = open_n
			if floor_n > best:
				best = floor_n; glyph = CP437.char_to_code("+"); fg = CP437.LGRAY
			if wall >= best and wall > 0:
				best = wall; glyph = CP437.char_to_code("0"); fg = CP437.LGRAY
			if soil > best:
				best = soil; glyph = CP437.char_to_code(","); fg = CP437.LRED
			if sand > best:
				best = sand; glyph = CP437.char_to_code("~"); fg = CP437.YELLOW
			if grass > best:
				best = grass; glyph = CP437.char_to_code("n"); fg = CP437.LGREEN
			if water > best:
				best = water; glyph = CP437.char_to_code("~"); fg = CP437.LBLUE
			if magma > best:
				best = magma; glyph = CP437.char_to_code("~"); fg = CP437.LRED
			grid.set_cell(rect.position.x + mx, rect.position.y + my, glyph, fg, CP437.BLACK)
	var vx: int = clampi((cam.x + cam.viewport_cols / 2) * rect.size.x / w.width, 0, rect.size.x - 1)
	var vy: int = clampi((cam.y + cam.viewport_rows / 2) * rect.size.y / w.height, 0, rect.size.y - 1)
	grid.set_cell(rect.position.x + vx, rect.position.y + vy, CP437.G_X_UPPER, CP437.YELLOW, CP437.BLACK)


static func _render_arena_z_strip(grid: TerminalGrid, arena_sim: Simulation) -> void:
	var zx: int = grid.cols - 1
	var h: int = grid.rows
	if h < 8:
		return
	var rel_z: int = arena_sim.camera.z - arena_sim.world.surface_z
	var abs_z: int = 114 + rel_z
	var digits: String = str(abs_z)
	var digit_start: int = h - digits.length()
	var bar_top: int = 2
	var bar_bottom: int = digit_start - 2
	# Fixed surface marker (row 37 at 75 rows); teal/olive boundary shifts
	# one row per z level. Top rows: relative-z sign + digit.
	var marker: int = clampi(h / 2, bar_top, bar_bottom)
	var boundary: int = marker - rel_z
	for y in range(bar_top, bar_bottom + 1):
		var bg: int = CP437.CYAN if y < boundary else CP437.BROWN
		if y == marker:
			bg = CP437.YELLOW if rel_z < 0 else CP437.LCYAN
		grid.set_cell(zx, y, CP437.G_SPACE, CP437.BLACK, bg)
	var sign: String = "+" if rel_z > 0 else ("-" if rel_z < 0 else " ")
	var sign_fg: int = CP437.LGREEN if rel_z > 0 else (CP437.LRED if rel_z < 0 else CP437.BLACK)
	grid.set_cell(zx, 0, CP437.char_to_code(sign), sign_fg, CP437.BLACK)
	grid.set_cell(zx, 1, CP437.char_to_code(str(absi(rel_z))), sign_fg, CP437.BLACK)
	if digit_start - 1 >= 0:
		grid.set_cell(zx, digit_start - 1, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)
	for di in range(digits.length()):
		grid.set_cell(zx, digit_start + di, CP437.char_to_code(digits.substr(di, 1)), CP437.LGRAY, CP437.BLACK)


static func _render_arena_weather(grid: TerminalGrid, renderer: FortressRenderer, arena_ui: Dictionary) -> void:
	var bw: int = 68
	var bh: int = 18
	var bx: int = clampi(renderer.map_rect.position.x + (renderer.map_rect.size.x - bw) / 2, 1, maxi(1, grid.cols - bw - 1))
	var by: int = 2
	_draw_single_box(grid, bx, by, bw, bh, CP437.LGRAY, CP437.BLACK)
	grid.put_text(bx + 2, by + 1, "Set the weather, temperature and time.", CP437.LGRAY, CP437.BLACK, bw - 4)
	var col0: Array[String] = ["No cumulus clouds", "Scattered cumulus", "Many cumulus (rain)", "Cumulonimbus (rain)", "Cirrus", "No stratus", "Altostratus", "Stratus (rain)", "Nimbostratus (rain)", "No fog", "Thin mist", "Fog", "Thick fog"]
	var temps: Array[String] = ["Dragonfire", "Magma", "Fire", "Scorching", "Hot", "Warm", "Cool", "Cold", "Subterranean", "Freezing", "Below freezing", "Deathly cold", "Absolute zero"]
	var times: Array[String] = ["Dawn", "Morning", "Late morning", "Noon", "Early afternoon", "Late afternoon", "Early evening", "Evening", "Dusk", "Night", "Midnight", "Late night", "Early morning"]
	var cum: int = int(arena_ui.get("arena_cumulus_idx", 0))
	var strat: int = int(arena_ui.get("arena_stratus_idx", 0))
	var fog: int = int(arena_ui.get("arena_fog_idx", 0))
	for i in range(13):
		var active: bool = (i < 5 and i == cum) or (i >= 5 and i < 9 and i - 5 == strat) or (i >= 9 and i - 9 == fog)
		grid.put_text(bx + 2, by + 3 + i, col0[i], CP437.LGREEN if active else CP437.LGRAY, CP437.BLACK, 22)
		grid.put_text(bx + 28, by + 3 + i, temps[i], CP437.LGREEN if i == int(arena_ui.get("arena_temp_idx", 5)) else CP437.LGRAY, CP437.BLACK, 18)
		grid.put_text(bx + 48, by + 3 + i, times[i], CP437.LGREEN if i == int(arena_ui.get("arena_time_idx", 3)) else CP437.LGRAY, CP437.BLACK, 18)
	var fy: int = by + bh - 2
	var x: int = _put_key_label(grid, bx + 2, fy, "s", ": Snow everywhere  ", bx + bw - 1, CP437.LGREEN, CP437.LGRAY)
	x = _put_key_label(grid, x, fy, "m", ": Mud everywhere  ", bx + bw - 1, CP437.LGREEN, CP437.LGRAY)
	_put_key_label(grid, x, fy, "x", ": Clear spatter", bx + bw - 1, CP437.LGREEN, CP437.LGRAY)
	x = _put_key_label(grid, bx + 2, fy + 1, "Enter", ": Set  ", bx + bw - 1, CP437.LGREEN, CP437.LGRAY)
	x = _put_key_label(grid, x, fy + 1, "824693", ": Select  ", bx + bw - 1, CP437.LGREEN, CP437.LGRAY)
	_put_key_label(grid, x, fy + 1, "ESC", ": Done", bx + bw - 1, CP437.LGREEN, CP437.LGRAY)


static func _draw_double_box(grid: TerminalGrid, x: int, y: int, w: int, h: int, border_fg: int = CP437.DGRAY, bg: int = CP437.BLACK) -> void:
	if w < 2 or h < 2:
		return
	grid.fill_rect(x, y, w, h, CP437.G_SPACE, CP437.WHITE, bg)
	grid.set_cell(x, y, CP437.G_BOX_DTL, border_fg, bg)
	grid.set_cell(x + w - 1, y, CP437.G_BOX_DTR, border_fg, bg)
	grid.set_cell(x, y + h - 1, CP437.G_BOX_DBL, border_fg, bg)
	grid.set_cell(x + w - 1, y + h - 1, CP437.G_BOX_DBR, border_fg, bg)
	for dx in range(1, w - 1):
		grid.set_cell(x + dx, y, CP437.G_BOX_DH, border_fg, bg)
		grid.set_cell(x + dx, y + h - 1, CP437.G_BOX_DH, border_fg, bg)
	for dy in range(1, h - 1):
		grid.set_cell(x, y + dy, CP437.G_BOX_DV, border_fg, bg)
		grid.set_cell(x + w - 1, y + dy, CP437.G_BOX_DV, border_fg, bg)


static func _draw_single_box(grid: TerminalGrid, x: int, y: int, w: int, h: int, border_fg: int = CP437.DGRAY, bg: int = CP437.BLACK) -> void:
	if w < 2 or h < 2:
		return
	grid.fill_rect(x, y, w, h, CP437.G_SPACE, CP437.WHITE, bg)
	grid.set_cell(x, y, CP437.G_BOX_TL, border_fg, bg)
	grid.set_cell(x + w - 1, y, CP437.G_BOX_TR, border_fg, bg)
	grid.set_cell(x, y + h - 1, CP437.G_BOX_BL, border_fg, bg)
	grid.set_cell(x + w - 1, y + h - 1, CP437.G_BOX_BR, border_fg, bg)
	for dx in range(1, w - 1):
		grid.set_cell(x + dx, y, CP437.G_BOX_H, border_fg, bg)
		grid.set_cell(x + dx, y + h - 1, CP437.G_BOX_H, border_fg, bg)
	for dy in range(1, h - 1):
		grid.set_cell(x, y + dy, CP437.G_BOX_V, border_fg, bg)
		grid.set_cell(x + w - 1, y + dy, CP437.G_BOX_V, border_fg, bg)


static func _wrap_lines(text: String, max_w: int) -> Array[String]:
	var out: Array[String] = []
	if max_w <= 1:
		return [text]
	var words: PackedStringArray = text.split(" ", false)
	var line: String = ""
	for w in words:
		if line.is_empty():
			line = w
		elif line.length() + 1 + w.length() <= max_w:
			line += " " + w
		else:
			out.append(line)
			line = w
	if not line.is_empty():
		out.append(line)
	return out


static func _render_adventure_inventory(grid: TerminalGrid, adv_ui: Dictionary) -> void:
	# Exact Classic DF 0.47.05 Adventure Inventory (Reference 84-adventure-inventory.png)
	# Inset cleanly with left/top/right/bottom safe margins so header, letters, body parts, and footer never clip.
	grid.clear(CP437.BLACK)
	var cols: int = grid.cols
	var rows: int = grid.rows
	var pad_x: int = 2
	var header_y: int = 1
	var list_y0: int = 3
	var footer_y: int = maxi(list_y0 + 1, rows - 2)

	grid.put_text(pad_x, header_y, "Your Inventory", CP437.WHITE, CP437.BLACK, maxi(1, cols - pad_x * 2))

	var inv_items: Array = adv_ui.get("inventory_items", [])
	if inv_items.is_empty():
		inv_items = [
			{"letter": "a", "name": "copper war hammer", "part": "Right hand", "kind": "held"},
			{"letter": "b", "name": "goat leather trousers", "part": "Lower body", "kind": "worn"},
			{"letter": "c", "name": "alpaca leather dress", "part": "Upper body", "kind": "worn"},
			{"letter": "d", "name": "cave fish leather coat", "part": "Upper body", "kind": "worn"},
			{"letter": "e", "name": "eagle leather cap", "part": "Head", "kind": "worn"},
			{"letter": "f", "name": "emu leather right glove", "part": "Right hand", "kind": "worn"},
			{"letter": "g", "name": "emu leather left glove", "part": "Left hand", "kind": "worn"},
			{"letter": "h", "name": "llama wool sock", "part": "Right foot", "kind": "worn"},
			{"letter": "i", "name": "echidna leather shoe", "part": "Right foot", "kind": "worn"},
			{"letter": "j", "name": "llama wool sock", "part": "Left foot", "kind": "worn"},
			{"letter": "k", "name": "echidna leather shoe", "part": "Left foot", "kind": "worn"},
			{"letter": "l", "name": "hoary marmot leather backpack", "part": "Upper body", "kind": "worn"},
			{"letter": "m", "name": ". prepared horse kidney [5]", "part": "", "kind": "contained"},
			{"letter": "n", "name": ". water buffalo leather waterskin", "part": "", "kind": "contained"},
			{"letter": "o", "name": ". . water [3]", "part": "", "kind": "contained"},
			{"letter": "p", "name": ". Tosid Tishis 5 gold coins [17]", "part": "", "kind": "contained"},
			{"letter": "q", "name": ". Tosid Tishis 5 silver coins [2]", "part": "", "kind": "contained"},
		]

	var part_x: int = clampi(int(round(float(cols) * 0.60)), pad_x + 38, maxi(pad_x + 38, cols - 16))
	var page: int = int(adv_ui.get("inventory_page", 0))
	var list_h: int = maxi(1, footer_y - list_y0 - 1)
	var max_page: int = maxi(0, (inv_items.size() - 1) / list_h)
	page = clampi(page, 0, max_page)
	var start_i: int = page * list_h
	var end_i: int = mini(inv_items.size(), start_i + list_h)

	for idx in range(start_i, end_i):
		var it: Dictionary = inv_items[idx]
		var y: int = list_y0 + (idx - start_i)
		var ltr: String = str(it.get("letter", "a"))
		var nm: String = str(it.get("name", ""))
		var part: String = str(it.get("part", ""))
		var kind: String = str(it.get("kind", "worn"))

		var text_fg: int = CP437.LCYAN
		if kind == "held":
			text_fg = CP437.LGRAY
		elif kind == "contained":
			text_fg = CP437.LGREEN

		grid.put_text(pad_x, y, ltr, CP437.LGREEN, CP437.BLACK, 1)
		grid.put_text(pad_x + 1, y, " - ", text_fg if kind == "contained" else CP437.LGRAY, CP437.BLACK, 3)
		grid.put_text(pad_x + 4, y, nm, text_fg, CP437.BLACK, maxi(1, part_x - (pad_x + 5)))
		if not part.is_empty():
			grid.put_text(part_x, y, part, text_fg, CP437.BLACK, maxi(1, cols - part_x - pad_x))

	if rows >= 4:
		var fx: int = pad_x
		fx = _put_key_label(grid, fx, footer_y, "/*", " to view other pages.  ", cols - pad_x, CP437.LGREEN, CP437.LGRAY)
		_put_key_label(grid, fx, footer_y, "ESC", " when done.", cols - pad_x, CP437.LGREEN, CP437.LGRAY)


static func render_adventurer(grid: TerminalGrid, renderer: FortressRenderer, adv_sim: Simulation, adv_ui: Dictionary) -> void:
	# Check Inventory view first (Reference 84-adventure-inventory.png)
	if bool(adv_ui.get("inventory_open", false)):
		_render_adventure_inventory(grid, adv_ui)
		return

	# Classic DF 0.47.05 Adventure Main View (Reference 83-adventure-main.png)
	# and Intro Dialog Modal (Reference 82-adventure-intro.png)
	grid.clear(CP437.BLACK)
	var cols: int = grid.cols
	var rows: int = grid.rows
	if cols < 20 or rows < 12:
		return

	var ax: int = int(adv_ui.get("adv_x", adv_sim.world.camp_x))
	var ay: int = int(adv_ui.get("adv_y", adv_sim.world.camp_y))
	var az: int = int(adv_ui.get("adv_z", adv_sim.world.surface_z))
	var start_x: int = adv_sim.world.camp_x
	var start_y: int = adv_sim.world.camp_y

	# Left ~2/3 adventure map pane + vertical divider + right ~1/3 status/menu column
	var map_x0: int = 1
	var map_y0: int = 1
	var has_sidebar: bool = (cols >= 66)
	var map_w: int = clampi(int(round(float(cols) * 0.66)), 38, cols - 28) if has_sidebar else (cols - 2)
	var bar_y0: int = rows - 3
	var bar_y1: int = rows - 2
	var map_h: int = maxi(12, bar_y0 - map_y0 - 1)
	var div_x: int = map_x0 + map_w
	var side_x: int = div_x + 2
	var side_w: int = maxi(16, cols - side_x - 2)

	var cx: int = map_x0 + map_w / 2
	var cy: int = map_y0 + map_h / 2

	# 1) Adventure map filling left ~2/3 with generous LOS oval (hall + live surrounding world)
	# Starting hall exists only at spawn z; other levels sample real tiles
	# (Mikey live 2026-12-20: building appeared at every z-level).
	var on_hall_z: bool = az == adv_sim.world.surface_z
	var dx_off: int = ax - start_x
	var dy_off: int = ay - start_y
	var room_cx: int = cx - dx_off
	var room_cy: int = cy - dy_off

	var los_rx: int = maxi(14, map_w / 2 - 2)
	var los_ry: int = maxi(9, map_h / 2 - 1)
	for oy in range(-los_ry, los_ry + 1):
		for ox in range(-los_rx, los_rx + 1):
			var gx: int = cx + ox
			var gy: int = cy + oy
			if gx < map_x0 or gx >= map_x0 + map_w or gy < map_y0 or gy >= map_y0 + map_h:
				continue
			var dist_sq: float = float(ox * ox) / float(los_rx * los_rx) + float(oy * oy) / float(los_ry * los_ry)
			if dist_sq > 1.02:
				continue

			var rx_rel: int = gx - room_cx
			var ry_rel: int = gy - room_cy
			if on_hall_z and abs(rx_rel) <= 6 and abs(ry_rel) <= 5:
				var is_wall: bool = (abs(rx_rel) == 6 or abs(ry_rel) == 5 or (abs(rx_rel) == 5 and abs(ry_rel) == 4))
				if is_wall:
					if (rx_rel == -6 and ry_rel == 0) or (rx_rel == 6 and ry_rel == 0) or (rx_rel == 0 and ry_rel == 5):
						grid.set_cell(gx, gy, CP437.G_PLUS, CP437.BLACK, CP437.LGRAY)
					elif (rx_rel == -5 and ry_rel == 4) or (rx_rel == -2 and ry_rel == -5) or (rx_rel == 3 and ry_rel == -5):
						grid.set_cell(gx, gy, CP437.G_HASH, CP437.WHITE, CP437.LGRAY)
					else:
						grid.set_cell(gx, gy, CP437.G_SHADE_DARK, CP437.YELLOW, CP437.BROWN)
				else:
					grid.set_cell(gx, gy, CP437.G_WAVES, CP437.LGRAY, CP437.BLACK)
			else:
				var wx: int = clampi(ax + ox, 0, adv_sim.world.width - 1)
				var wy: int = clampi(ay + oy, 0, adv_sim.world.height - 1)
				var g_arr: Array[int] = renderer._sample_tile_glyph(adv_sim, wx, wy, az, false, false, true)
				grid.set_cell(gx, gy, g_arr[0], g_arr[1], g_arr[2])

	# Hall furniture & friendly dwarven companions (matching 83-adventure-main.png)
	var hall_features: Array[Array] = [
		[-1, -3, CP437.G_SMILE_BLACK, CP437.LMAGENTA, CP437.BLACK],
		[0, -3, CP437.G_SMILE_BLACK, CP437.LGRAY, CP437.BLACK],
		[-2, -2, CP437.G_SMILE_BLACK, CP437.DGRAY, CP437.BLACK],
		[2, -2, CP437.G_SMILE_BLACK, CP437.LRED, CP437.BLACK],
		[-3, -1, CP437.G_POUND, CP437.BROWN, CP437.BLACK],
		[0, -1, CP437.G_PI, CP437.WHITE, CP437.BLACK],
		[2, -1, CP437.G_SMILE_BLACK, CP437.BROWN, CP437.BLACK],
		[-1, 0, CP437.G_SMILE_BLACK, CP437.YELLOW, CP437.BLACK],
		[-1, 1, CP437.G_ZERO, CP437.WHITE, CP437.BLACK],
		[-2, 2, CP437.G_PI, CP437.WHITE, CP437.BLACK],
		[0, 2, CP437.G_SMILE_BLACK, CP437.LBLUE, CP437.BLACK],
		[2, 2, CP437.G_MALE, CP437.WHITE, CP437.LGRAY],
		[0, 3, CP437.G_SMILE_BLACK, CP437.BROWN, CP437.BLACK],
	]
	for hf in hall_features:
		if not on_hall_z:
			break
		var fx: int = room_cx + int(hf[0])
		var fy: int = room_cy + int(hf[1])
		if fx >= map_x0 and fx < map_x0 + map_w and fy >= map_y0 and fy < map_y0 + map_h:
			grid.set_cell(fx, fy, int(hf[2]), int(hf[3]), int(hf[4]))

	# Player adventurer glyph at center (@)
	grid.set_cell(cx, cy, CP437.G_AT, CP437.YELLOW, CP437.BLACK)

	# 2) Top-left compass box (DGRAY single-line border, N in LGREEN, inset at (1, 1))
	var box_w: int = 11
	var box_h: int = 11
	if map_w > box_w + 4 and map_h > box_h + 2:
		_draw_single_box(grid, map_x0, map_y0, box_w, box_h, CP437.DGRAY, CP437.BLACK)
		var compass_rows: Array[Array] = [
			[CP437.G_OMEGA, CP437.LGRAY, "N", CP437.LGREEN],
			[CP437.G_OMEGA, CP437.LGRAY, "NNE", CP437.LGRAY],
			[CP437.G_OMEGA, CP437.WHITE, "NW", CP437.LGRAY],
			[CP437.G_PI, CP437.LMAGENTA, "ESE", CP437.LGRAY],
			[CP437.G_ORDINAL_MASC, CP437.MAGENTA, "E", CP437.LGRAY],
			[CP437.G_OMEGA, CP437.LGRAY, "NW", CP437.LGRAY],
			[CP437.G_AE_LOWER, CP437.GREEN, "SE", CP437.LGRAY],
			[CP437.G_AE_LOWER, CP437.GREEN, "SE", CP437.LGRAY],
			[CP437.G_I_UMLAUT, CP437.YELLOW, "S", CP437.LGRAY],
		]
		for i in range(compass_rows.size()):
			var cr: Array = compass_rows[i]
			grid.set_cell(map_x0 + 1, map_y0 + 1 + i, int(cr[0]), int(cr[1]), CP437.BLACK)
			grid.put_text(map_x0 + 3, map_y0 + 1 + i, str(cr[2]), int(cr[3]), CP437.BLACK, box_w - 4)

	# 3) Right-hand Adventure status, minimap, and command menu column
	var adv_name: String = str(adv_ui.get("adv_name", adv_sim.adventurer_name))
	if adv_name.is_empty():
		adv_name = "Tobul Titthaltun"
	var group_name: String = str(adv_ui.get("adv_group", "The Axe of Scribes"))
	var speed_str: String = "Speed 0.099"
	var w_str: String = "W: cppr wr h"
	var a_str: String = "A: alpc lthr"

	if has_sidebar:
		for dy in range(1, rows - 1):
			grid.set_cell(div_x, dy, CP437.G_BOX_V, CP437.DGRAY, CP437.BLACK)

		var sy: int = 1
		grid.put_text(side_x, sy, adv_name, CP437.WHITE, CP437.BLACK, side_w)
		sy += 1
		grid.put_text(side_x, sy, group_name, CP437.LCYAN, CP437.BLACK, side_w)
		sy += 1
		grid.put_text(side_x, sy, "Shortcrafted (Hillocks)", CP437.LGRAY, CP437.BLACK, side_w)
		sy += 1
		grid.put_text(side_x, sy, "Turn %d   Z:%d" % [int(adv_ui.get("adv_turns", 0)), az - adv_sim.world.surface_z], CP437.DGRAY, CP437.BLACK, side_w)
		sy += 2

		# Compact local area minimap box inside right column
		var mm_w: int = clampi(side_w, 14, 24)
		var mm_h: int = clampi(rows / 4, 7, 10)
		if sy + mm_h + 12 < rows:
			_draw_single_box(grid, side_x, sy, mm_w, mm_h, CP437.DGRAY, CP437.BLACK)
			var iw: int = mm_w - 2
			var ih: int = mm_h - 2
			for mmy in range(ih):
				for mmx in range(iw):
					var swx: int = clampi(ax + (mmx - iw / 2) * 3, 0, adv_sim.world.width - 1)
					var swy: int = clampi(ay + (mmy - ih / 2) * 3, 0, adv_sim.world.height - 1)
					var mg: Array[int] = renderer._sample_tile_glyph(adv_sim, swx, swy, az, false, false, true)
					grid.set_cell(side_x + 1 + mmx, sy + 1 + mmy, mg[0], mg[1], mg[2])
			grid.set_cell(side_x + 1 + iw / 2, sy + 1 + ih / 2, CP437.G_AT, CP437.YELLOW, CP437.BLACK)
			sy += mm_h + 1

		# Status lines
		if sy + 4 < rows:
			grid.put_text(side_x, sy, "Stance: Standing", CP437.LGREEN, CP437.BLACK, side_w)
			sy += 1
			grid.put_text(side_x, sy, speed_str, CP437.WHITE, CP437.BLACK, side_w)
			sy += 1
			grid.put_text(side_x, sy, w_str, CP437.LGRAY, CP437.BLACK, side_w)
			sy += 1
			grid.put_text(side_x, sy, a_str, CP437.LCYAN, CP437.BLACK, side_w)
			sy += 2

		# Adventure commands menu (keyboard-first, LGREEN hotkeys + WHITE labels)
		var adv_cmds: Array[Array] = [
			["i", ": Inventory"],
			["l", ": Look"],
			["k", ": Talk"],
			["g", ": Get item"],
			["d", ": Drop item"],
			["r", ": Wear/Remove"],
			["t", ": Fast Travel"],
			[".", ": Wait"],
			["<>", ": Up/Down"],
			["s", ": Save"],
			["R", ": Retire"],
			["ESC", ": Save & Quit"],
		]
		for cmd in adv_cmds:
			if sy >= rows - 2:
				break
			_put_key_label(grid, side_x, sy, str(cmd[0]), str(cmd[1]), side_x + side_w, CP437.LGREEN, CP437.WHITE)
			sy += 1

	# 4) Bottom status bar strictly inside left map width (inset 2 cols left, 2 rows bottom — zero clipping)
	var bar_right: int = (map_x0 + map_w - 1) if has_sidebar else (cols - 2)
	var equip_x: int = maxi(24, bar_right - 13)
	var speed_x: int = maxi(18, equip_x - speed_str.length() - 3)
	grid.put_text(2, bar_y0, adv_name, CP437.LGRAY, CP437.BLACK, maxi(1, speed_x - 3))
	grid.put_text(2, bar_y1, group_name, CP437.LGRAY, CP437.BLACK, maxi(1, speed_x - 3))
	grid.put_text(speed_x, bar_y0, speed_str, CP437.LGRAY, CP437.BLACK, speed_str.length())
	grid.put_text(equip_x, bar_y0, w_str, CP437.LGRAY, CP437.BLACK, maxi(1, bar_right - equip_x + 1))
	grid.put_text(equip_x, bar_y1, a_str, CP437.LGRAY, CP437.BLACK, maxi(1, bar_right - equip_x + 1))

	# 5) Upper-centre perceived combat report feed (Adventure mode ONLY; plain CP437 text on black)
	var adv_map_rect := Rect2i(map_x0 + 12, map_y0, maxi(1, map_w - 13), maxi(1, map_h - 1))
	ReportsSystem.render_adventure_combat_feed(grid, adv_sim, adv_map_rect)

	# 6) Adventure Intro Text Modal (Reference 82-adventure-intro.png)
	if bool(adv_ui.get("intro_open", false)):
		var modal_left_min: int = map_x0 + 12
		var modal_right_max: int = (div_x - 1) if has_sidebar else (cols - 2)
		var avail_modal_w: int = maxi(40, modal_right_max - modal_left_min)
		var mw: int = clampi(52, 40, mini(avail_modal_w, cols - 6))
		var mh: int = 9
		var mx: int = clampi(modal_left_min + (avail_modal_w - mw) / 2, modal_left_min, maxi(modal_left_min, modal_right_max - mw))
		var my: int = clampi(int(round(float(rows) * 0.18)), 3, maxi(3, rows - mh - 5))
		_draw_double_box(grid, mx, my, mw, mh, CP437.DGRAY, CP437.BLACK)

		var intro_lines: Array[String] = [
			"You've finally got your equipment together, such",
			"as it is.  Now it's time for action and",
			"adventure!  In the rush of excitement, you've",
			"forgotten where you were going to go.  Perhaps",
			"some of your friends here can remind you.",
		]
		for i in range(intro_lines.size()):
			grid.put_text(mx + 2, my + 2 + i, intro_lines[i], CP437.WHITE, CP437.BLACK, mw - 4)

		# Embedded bottom border prompt: "Press Enter for more" (Enter in LGREEN)
		var px: int = mx + 2
		var py: int = my + mh - 1
		grid.put_text(px, py, "Press ", CP437.WHITE, CP437.BLACK, 6)
		grid.put_text(px + 6, py, "Enter", CP437.LGREEN, CP437.BLACK, 5)
		grid.put_text(px + 11, py, " for more", CP437.WHITE, CP437.BLACK, 9)


## Shared deterministic DF 0.47.05 Region / World ASCII map renderer (References 75, 76, 80).
static func _render_classic_world_map(
	grid: TerminalGrid,
	ox: int,
	oy: int,
	mw: int,
	mh: int,
	seed_val: int,
	cursor_x: int = -1,
	cursor_y: int = -1,
	is_region: bool = false,
	show_glacier_band: bool = true
) -> void:
	for my in range(mh):
		for mx in range(mw):
			var nx: float = float(mx) / float(maxi(1, mw - 1)) * 2.0 - 1.0
			var ny: float = float(my) / float(maxi(1, mh - 1)) * 2.0 - 1.0
			var h0: int = ((mx + (3 if is_region else 0)) * 374761393 + (my + (1 if is_region else 0)) * 668265263 + seed_val * 1442695041) & 0x7FFFFFFF
			h0 = ((h0 ^ (h0 >> 13)) * 1274126177) & 0x7FFFFFFF
			var nv: float = float((h0 >> 8) & 0xFF) / 255.0

			var glyph: int = CP437.G_WAVES
			var fg: int = CP437.BLUE
			var bg: int = CP437.BLACK

			# Optional top glacier patches (only for Embark Region/World maps, never solid cyan strip on Adventure Create)
			if show_glacier_band:
				var glacier_depth: int = 1 if is_region else 2
				if my < glacier_depth and ((mx + my + (seed_val % 3)) % 5 != 0 or not is_region):
					if not is_region or (mx >= mw / 4 and mx < mw - 2):
						glyph = CP437.G_SHADE_DARK if (h0 & 1) == 0 else CP437.G_SHADE_MED
						fg = CP437.LCYAN
						bg = CP437.CYAN if (h0 & 2) == 0 else CP437.BLACK
						grid.set_cell(ox + mx, oy + my, glyph, fg, bg)
						continue

			var lobe1: float = sqrt((nx - 0.18) * (nx - 0.18) * 1.15 + (ny - 0.02) * (ny - 0.02) * 0.85)
			var lobe2: float = sqrt((nx + 0.25) * (nx + 0.25) * 1.35 + (ny - 0.22) * (ny - 0.22) * 1.05)
			var elev: float = 1.0 - minf(lobe1, lobe2 * 1.12) + (nv - 0.5) * 0.34
			if mx == 0 or mx == mw - 1 or my == 0 or my == mh - 1:
				elev -= 0.36

			if elev < 0.20:
				glyph = CP437.G_WAVES
				fg = CP437.BLUE if elev < 0.08 else CP437.LBLUE
				if nv > 0.90 and elev > 0.12:
					fg = CP437.YELLOW if my > mh / 2 else CP437.LCYAN
			elif elev < 0.38:
				glyph = CP437.G_QUOTE if nv > 0.45 else (CP437.G_COMMA if nv > 0.2 else CP437.G_APOSTROPHE)
				fg = CP437.LGREEN if nv > 0.55 else (CP437.GREEN if nv > 0.25 else CP437.BROWN)
			elif elev < 0.64:
				if my > (mh * 2) / 3:
					glyph = CP437.G_CLUB if nv > 0.5 else CP437.G_SPADE
					fg = CP437.GREEN if nv > 0.45 else CP437.LGREEN
				else:
					glyph = CP437.G_INTERSECT
					fg = CP437.LGREEN if nv > 0.4 else CP437.GREEN
				if nv > 0.94:
					glyph = CP437.G_PI
					fg = CP437.LMAGENTA
				elif nv > 0.90:
					glyph = CP437.G_SQRT
					fg = CP437.BROWN if nv > 0.92 else CP437.LGREEN
				elif nv > 0.86 and is_region:
					glyph = CP437.G_I_UMLAUT
					fg = CP437.YELLOW
			elif elev < 0.80:
				glyph = CP437.G_TRI_UP
				fg = CP437.LGRAY if nv > 0.45 else CP437.DGRAY
			else:
				glyph = CP437.G_CARET if nv > 0.65 else CP437.G_OMEGA
				fg = CP437.LRED if nv > 0.72 else (CP437.LBLUE if nv > 0.4 else CP437.WHITE)

			grid.set_cell(ox + mx, oy + my, glyph, fg, bg)

	if cursor_x >= 0 and cursor_y >= 0 and cursor_x < mw and cursor_y < mh:
		grid.set_cell(ox + cursor_x, oy + cursor_y, CP437.G_X_UPPER, CP437.YELLOW, CP437.BLACK)


static func _render_embark_local_map(
	grid: TerminalGrid,
	ox: int,
	oy: int,
	mw: int,
	mh: int,
	seed_val: int,
	loc_x: int,
	loc_y: int,
	loc_w: int,
	loc_h: int
) -> void:
	# Varied Classic DF 0.47.05 Local Embark Map (olive hills, green trees/woods, rocky slopes, blue brook, highlighted embark box)
	for my in range(mh):
		for mx in range(mw):
			var h0: int = ((mx * 374761393 + my * 668265263 + seed_val * 1442695041) & 0x7FFFFFFF)
			h0 = ((h0 ^ (h0 >> 13)) * 1274126177) & 0x7FFFFFFF
			var nv: float = float((h0 >> 8) & 0xFF) / 255.0
			var ridge: float = sin(float(mx) * 0.42 + float(seed_val % 11)) * 0.35 + cos(float(my) * 0.36) * 0.35 + (nv - 0.5) * 0.45
			var woods: float = cos(float(mx) * 0.35 - float(my) * 0.28 + float(seed_val % 7)) + (nv - 0.5) * 0.5

			var glyph: int = CP437.G_INTERSECT
			var fg: int = CP437.BLACK
			var bg: int = CP437.BROWN

			if ridge > 0.42:
				# Rocky hillside slope / ridge
				glyph = CP437.G_TRI_UP
				fg = CP437.LGRAY if ridge > 0.62 else CP437.DGRAY
				bg = CP437.BLACK if ridge > 0.66 else CP437.BROWN
			elif woods > 0.35:
				# Forest / woodland patch (green & light green canopy trees)
				glyph = CP437.G_CLUB if (h0 & 1) == 0 else (CP437.G_SPADE if (h0 & 2) == 0 else CP437.G_UP)
				fg = CP437.LGREEN if woods > 0.72 else CP437.GREEN
				bg = CP437.BLACK if woods > 0.80 else CP437.BROWN
			elif my == mh - 1 and mx >= mw / 4 and mx <= (mw * 3) / 4 and (h0 % 3) != 0:
				glyph = CP437.G_UP
				fg = CP437.GREEN
				bg = CP437.BROWN
			elif nv < 0.28:
				# Grassy meadow / shrubland
				glyph = CP437.G_QUOTE if (h0 & 1) == 0 else CP437.G_COMMA
				fg = CP437.GREEN if (h0 & 2) == 0 else CP437.BLACK
				bg = CP437.BROWN
			else:
				# Classic olive hillock
				glyph = CP437.G_INTERSECT
				fg = CP437.BLACK if (h0 % 4) != 0 else CP437.GREEN
				bg = CP437.BROWN

			var in_box: bool = (mx >= loc_x and mx < loc_x + loc_w and my >= loc_y and my < loc_y + loc_h)
			if in_box:
				bg = CP437.BLACK
				if glyph == CP437.G_TRI_UP:
					fg = CP437.LGRAY
				elif glyph == CP437.G_CLUB or glyph == CP437.G_SPADE or glyph == CP437.G_UP:
					fg = CP437.LGREEN
				else:
					fg = CP437.LGREEN
					glyph = CP437.G_INTERSECT

			grid.set_cell(ox + mx, oy + my, glyph, fg, bg)

	# Winding blue brook/river (matching 75-embark-site-selection.png)
	var rx: int = clampi(mw / 2 + 1, 3, mw - 3)
	var ry: int = clampi(mh / 3 + 1, 2, mh - 5)
	var _set_brook := func(bx: int, by: int, g: int) -> void:
		if bx < 0 or bx >= mw or by < 0 or by >= mh:
			return
		var inside: bool = (bx >= loc_x and bx < loc_x + loc_w and by >= loc_y and by < loc_y + loc_h)
		grid.set_cell(ox + bx, oy + by, g, CP437.LCYAN if inside else CP437.LBLUE, CP437.BLACK if inside else CP437.BROWN)

	if rx >= 1 and ry >= 1 and rx < mw and ry < mh:
		_set_brook.call(rx - 1, ry, CP437.G_BULLET_OP)
		_set_brook.call(rx, ry, CP437.G_BOX_DTR)
		for dy in range(1, mini(3, mh - ry - 2)):
			_set_brook.call(rx, ry + dy, CP437.G_BOX_DV)
		var turn_y: int = mini(mh - 3, ry + 2)
		_set_brook.call(rx, turn_y, CP437.G_BOX_DBL)
		var next_x: int = mini(mw - 2, rx + 3)
		for dx in range(rx + 1, next_x):
			_set_brook.call(dx, turn_y, CP437.G_BOX_DH)
		_set_brook.call(next_x, turn_y, CP437.G_BOX_DTR)
		var end_y: int = mini(mh - 2, turn_y + 3)
		for dy2 in range(turn_y + 1, end_y):
			_set_brook.call(next_x, dy2, CP437.G_BOX_DV)
		_set_brook.call(next_x, end_y, CP437.G_BOX_DBL)
		for dx2 in range(next_x + 1, mw):
			_set_brook.call(dx2, end_y, CP437.G_BOX_DH)


static func build_default_embark_state(record: Dictionary) -> Dictionary:
	var wseed: int = int(record.get("world_seed", 1337))
	var h: int = abs(wseed)
	var site_names: Array[String] = ["The Tin Hill", "The Copper Vale", "The Iron Crags", "The Amber Moor"]
	var fort_site_names: Array[String] = ["Kosothkulal", "Bömbekath", "Dumatkogan", "Olonstinthäd"]
	var world_epithets: Array[String] = ["The Portentous Realms", "The Realm of Stone", "The Painted Continents", "The Deep Kingdoms"]
	var region_names: Array[String] = ["The Land of Numbers", "The Whispering Hills", "The Sunken Plains", "The Frostbound Reach"]
	var brook_names: Array[String] = ["Wnngdclnd th Tl Crck", "Olon Brook", "Bömbek Stream", "Rith Creek"]

	var cfg_rect := InitConfig.embark_rectangle()
	var criteria: Array[Dictionary] = [
		{"label": "X Dimension", "values": EmbarkGeo.finder_values(), "idx": cfg_rect.x - EmbarkGeo.AXIS_MIN},
		{"label": "Y Dimension", "values": EmbarkGeo.finder_values(), "idx": cfg_rect.y - EmbarkGeo.AXIS_MIN},
		{"label": "Savagery", "values": ["N/A", "Low", "Medium", "High"], "idx": 0},
		{"label": "Evil", "values": ["N/A", "Low", "Medium", "High"], "idx": 0},
		{"label": "Elevation", "values": ["N/A", "Low", "Medium", "High"], "idx": 0},
		{"label": "Temperature", "values": ["N/A", "Low", "Medium", "High"], "idx": 0},
		{"label": "Rain", "values": ["N/A", "Low", "Medium", "High"], "idx": 0},
		{"label": "Drainage", "values": ["N/A", "Low", "Medium", "High"], "idx": 0},
		{"label": "Flux Stone Layer", "values": ["N/A", "Yes", "No"], "idx": 0},
		{"label": "Aquifer (Light)", "values": ["N/A", "Yes", "No"], "idx": 0},
		{"label": "Aquifer (Heavy)", "values": ["N/A", "Yes", "No"], "idx": 0},
		{"label": "River", "values": ["N/A", "Yes", "No"], "idx": 0},
		{"label": "Shallow Metal", "values": ["N/A", "Yes", "No", "Multiple"], "idx": 0},
		{"label": "Deep Metal", "values": ["N/A", "Yes", "No", "Multiple"], "idx": 0},
		{"label": "Soil", "values": ["N/A", "None", "<=Little", "<=Some", "<=Deep"], "idx": 0},
		{"label": "Clay", "values": ["N/A", "Yes", "No"], "idx": 0},
	]

	var dwarves: Array[Dictionary] = [
		{"name": "Litast Taroneral", "prof": "Peasant", "pts": 10, "skills": {}},
		{"name": "Erush Edëmamud", "prof": "Peasant", "pts": 10, "skills": {}},
		{"name": "Äs Raluker", "prof": "Peasant", "pts": 10, "skills": {}},
		{"name": "Bomrek Nogunib", "prof": "Peasant", "pts": 10, "skills": {}},
		{"name": "Bomrek Sefolducim", "prof": "Peasant", "pts": 10, "skills": {}},
		{"name": "Rith Rovodavuz", "prof": "Peasant", "pts": 10, "skills": {}},
		{"name": "Sibrek Kâkdalonol", "prof": "Peasant", "pts": 10, "skills": {}},
	]

	var skill_names: Array[String] = [
		"Miner", "Wood Cutter", "Carpenter", "Mason", "Engraver",
		"Building Designer", "Weaponsmith", "Bowyer", "Armorsmith", "Metalsmith",
		"Furnace Operator", "Wood Burner", "Metal Crafter", "Stone Crafter", "Wood Crafter",
		"Bone Carver", "Gem Cutter", "Gem Setter", "Potter",
	]

	var items: Array[Dictionary] = [
		{"name": "copper picks", "qty": 2, "cost": 44},
		{"name": "copper battle axes", "qty": 2, "cost": 68},
		{"name": "iron anvil", "qty": 1, "cost": 100},
		{"name": "dwarven wine", "qty": 40, "cost": 2},
		{"name": "dwarven beer", "qty": 20, "cost": 2},
		{"name": "plump helmet spawn", "qty": 5, "cost": 1},
		{"name": "pig tail seeds", "qty": 5, "cost": 1},
		{"name": "cave wheat seeds", "qty": 5, "cost": 1},
		{"name": "sweet pod seeds", "qty": 5, "cost": 1},
		{"name": "quarry bush seeds", "qty": 5, "cost": 1},
		{"name": "dimple cup spawn", "qty": 5, "cost": 1},
		{"name": "prepared reindeer spleen", "qty": 15, "cost": 2},
		{"name": "cave fish, ♀", "qty": 15, "cost": 2},
		{"name": "plump helmets", "qty": 15, "cost": 4},
		{"name": "pig tail thread", "qty": 5, "cost": 12},
		{"name": "pig tail cloth", "qty": 5, "cost": 14},
		{"name": "pig tail bags", "qty": 5, "cost": 20},
		{"name": "pig tail ropes", "qty": 3, "cost": 20},
		{"name": "large rat leather quivers", "qty": 3, "cost": 10},
		{"name": "wheelbarrow", "qty": 1, "cost": 50},
		{"name": "stepladder", "qty": 1, "cost": 50},
		{"name": "wooden buckets", "qty": 3, "cost": 10},
		{"name": "wooden splints", "qty": 3, "cost": 10},
		{"name": "wooden crutches", "qty": 3, "cost": 10},
	]

	var animals: Array[Dictionary] = [
		{"name": "horse, ♂", "qty": 0, "cost": 101},
		{"name": "horse foal, ♂", "qty": 0, "cost": 101},
		{"name": "horse, ♀", "qty": 0, "cost": 101},
		{"name": "horse foal, ♀", "qty": 0, "cost": 101},
		{"name": "yak bull, ♂", "qty": 0, "cost": 101},
		{"name": "yak calf, ♂", "qty": 0, "cost": 101},
		{"name": "yak cow, ♀", "qty": 0, "cost": 101},
		{"name": "yak calf, ♀", "qty": 0, "cost": 101},
		{"name": "dog, ♀", "qty": 0, "cost": 16},
		{"name": "puppy, ♀", "qty": 0, "cost": 16},
		{"name": "hunting dog, ♀", "qty": 0, "cost": 31},
		{"name": "war dog, ♀", "qty": 0, "cost": 31},
		{"name": "dog, ♂", "qty": 0, "cost": 16},
		{"name": "puppy, ♂", "qty": 0, "cost": 16},
		{"name": "hunting dog, ♂", "qty": 0, "cost": 31},
		{"name": "war dog, ♂", "qty": 0, "cost": 31},
		{"name": "cat, ♀", "qty": 0, "cost": 11},
		{"name": "kitten, ♀", "qty": 0, "cost": 11},
		{"name": "cat, ♂", "qty": 0, "cost": 11},
	]

	var reg_x: int = 12
	var reg_y: int = 8
	var wparams: Dictionary = record.get("worldgen_params", {})
	var wsection: Dictionary = wparams.get("world", {}) \
		if wparams.get("world") is Dictionary else {}
	if SiteSel.has_fields(wsection):
		var cur: Vector2i = SiteSel.initial_cursor(
			SiteSel.bundle(wsection))
		reg_x = cur.x
		reg_y = cur.y
	# Step 4: origin civ defaults to first real dwarven civ.
	var hist4: Dictionary = _history_cached(record)
	var dcivs4: Array = WorldHist.dwarf_civs(hist4)
	var origin_name: String = str(dcivs4[0]["translated"]) \
		if not dcivs4.is_empty() else "The Mountainhomes"
	var origin_native: String = str(dcivs4[0]["name"]) \
		if not dcivs4.is_empty() else ""
	var origin_id: int = int(dcivs4[0]["id"]) \
		if not dcivs4.is_empty() else -1
	var journey_site: String = str(record.get("fortress_name", ""))
	if journey_site.is_empty():
		journey_site = fort_site_names[h % fort_site_names.size()]

	return {
		"seed": wseed,
		"site_name": site_names[h % site_names.size()],
		"journey_site": journey_site,
		"world_epithet": world_epithets[h % world_epithets.size()],
		"region_name": region_names[(h / 3) % region_names.size()],
		"brook_name": brook_names[(h / 5) % brook_names.size()],
		"reg_x": reg_x,
		"reg_y": reg_y,
		"loc_x": 3,
		"loc_y": 9,
		"loc_w": cfg_rect.x,
		"loc_h": cfg_rect.y,
		"finder_open": false,
		"mode_idx": 0,
		"biome_idx": 0,
		"notes_open": false,
		"finder_matches": [],
		"finder_msg": "",
		"finder_idx": 0,
		"criteria": criteria,
		"prepare_choice": 0,
		"careful_tab": "skills",
		"careful_pane": 0,
		"dwarf_idx": 0,
		"skill_idx": 0,
		"item_idx": 0,
		"animal_idx": 0,
		"points": maxi(0, int((record.get("worldgen_params", {}) as Dictionary).get("embark_points", 1504)) - 1104),
		"dwarves": dwarves,
		"skill_names": skill_names,
		"items": items,
		"animals": animals,
		"origin_idx": 0,
		"origin_civ_id": origin_id,
		"civ_name": origin_name,
		"civ_native": origin_native,
		"reclaim_available": not ReclaimOwner.sites(record).is_empty(),
		"reclaim_sites": ReclaimOwner.sites(record),
		"reclaim_list_open": false,
		"reclaim_idx": 0,
		"reclaim_history_open": false,
		"reclaim_site_id": "",
		"reclaim_kind": "",
		"status_msg": "",
	}


# Slice Step 3: field-driven embark panes.
static func _field_glyph(t: Dictionary) -> Array:
	var e: int = int(t["elevation"])
	match str(t["biome"]):
		"ocean": return [CP437.G_WAVES, CP437.BLUE]
		"glacier": return [CP437.G_SHADE_DARK, CP437.LCYAN]
		"tundra": return [CP437.G_QUOTE, CP437.LGRAY]
		"desert": return [CP437.G_WAVES, CP437.YELLOW]
		"badlands": return [CP437.G_INTERSECT, CP437.BROWN]
		"savanna": return [CP437.G_QUOTE, CP437.GREEN]
		"dense_forest": return [CP437.G_CLUB, CP437.GREEN]
		"swamp": return [CP437.G_INTERSECT, CP437.GREEN]
		"mountain": return [CP437.G_CARET, CP437.WHITE]
		"highland_ridge": return [CP437.G_TRI_UP, CP437.LGRAY]
		_:
			if e >= 260: return [CP437.G_TRI_UP, CP437.LGRAY]
			return [CP437.G_INTERSECT, CP437.LGREEN]

static func _render_field_pane(grid: TerminalGrid, ox: int, oy: int,
		mw: int, mh: int, b: Dictionary, cx: int, cy: int,
		whole_world: bool, matches: Array) -> void:
	var dim_x: int = int(b["dim_x"]); var dim_y: int = int(b["dim_y"])
	for my in range(mh):
		for mx in range(mw):
			var wx: int; var wy: int
			if whole_world:
				wx = mx * dim_x / maxi(1, mw)
				wy = my * dim_y / maxi(1, mh)
			else:
				wx = cx + mx - mw / 2
				wy = cy + my - mh / 2
			if wx < 0 or wy < 0 or wx >= dim_x or wy >= dim_y:
				grid.set_cell(ox + mx, oy + my, CP437.G_SPACE,
					CP437.BLACK, CP437.BLACK)
				continue
			var g: Array = _field_glyph(SiteSel.tile(b, wx, wy))
			grid.set_cell(ox + mx, oy + my, int(g[0]), int(g[1]),
				CP437.BLACK)
	# Finder matches: green X (genuine marking)
	for m in matches:
		var mv: Vector2i = m
		var px: int; var py: int
		if whole_world:
			px = mv.x * mw / maxi(1, dim_x)
			py = mv.y * mh / maxi(1, dim_y)
		else:
			px = mv.x - cx + mw / 2
			py = mv.y - cy + mh / 2
		if px >= 0 and py >= 0 and px < mw and py < mh:
			grid.set_cell(ox + px, oy + py, CP437.G_X_UPPER,
				CP437.LGREEN, CP437.BLACK)
	# Cursor X
	var cur_px: int = cx * mw / maxi(1, dim_x) if whole_world else mw / 2
	var cur_py: int = cy * mh / maxi(1, dim_y) if whole_world else mh / 2
	grid.set_cell(ox + clampi(cur_px, 0, mw - 1),
		oy + clampi(cur_py, 0, mh - 1), CP437.G_X_UPPER,
		CP437.YELLOW, CP437.BLACK)

static func _render_local_field(grid: TerminalGrid, ox: int, oy: int,
		mw: int, mh: int, b: Dictionary, reg_x: int, reg_y: int,
		lx: int, ly: int, lw: int, lh: int, mode_idx: int,
		sel_cells: Array) -> void:
	var centre: Dictionary = SiteSel.tile(b, reg_x, reg_y)
	for my in range(mh):
		for mx in range(mw):
			var cell_x: int = mx * 16 / maxi(1, mw)
			var cell_y: int = my * 16 / maxi(1, mh)
			var nx: int = reg_x; var ny: int = reg_y
			if cell_x == 0: nx = reg_x - 1
			elif cell_x == 15: nx = reg_x + 1
			if cell_y == 0: ny = reg_y - 1
			elif cell_y == 15: ny = reg_y + 1
			var t: Dictionary = SiteSel.tile(b, nx, ny)
			var in_box: bool = cell_x >= lx and cell_x < lx + lw \
				and cell_y >= ly and cell_y < ly + lh
			var glyph: int; var fg: int
			if mode_idx == 3: # Relative Elevation (interim glyphs)
				var rel: int = clampi((int(t["elevation"]) - 100) / 34, 0, 9)
				glyph = 48 + rel
				fg = CP437.LGREEN if in_box else CP437.GREEN
			elif mode_idx == 4: # Cliff Indicator (interim glyphs)
				var grad: int = absi(int(t["elevation"])
					- int(centre["elevation"]))
				glyph = CP437.G_CARET if grad >= 60 else \
					(CP437.G_TRI_UP if grad >= 25 else CP437.G_INTERSECT)
				fg = CP437.LRED if grad >= 60 else \
					(CP437.YELLOW if grad >= 25 else CP437.GREEN)
			else:
				var g: Array = _field_glyph(t)
				glyph = int(g[0]); fg = int(g[1])
				# Per-cell variation so local pane is not a solid block
				var hv: int = (mx * 374761393 + my * 668265263
					+ reg_x * 97 + reg_y * 131) & 0x7FFFFFFF
				hv = ((hv ^ (hv >> 13)) * 1274126177) & 0x7FFFFFFF
				if not in_box and (hv % 4) != 0 \
						and str(t["biome"]) not in ["ocean", "glacier"]:
					fg = CP437.BLACK if (hv % 4) == 1 else CP437.GREEN
				if in_box and fg == CP437.GREEN: fg = CP437.LGREEN
			var bg: int = CP437.BLACK if in_box else CP437.BROWN
			if str(t["biome"]) == "ocean": bg = CP437.BLACK
			grid.set_cell(ox + mx, oy + my, glyph, fg, bg)
	# Selected biome flashing Xs (static frame)
	for c in sel_cells:
		var cv: Vector2i = c
		var px: int = cv.x * mw / 16
		var py: int = cv.y * mh / 16
		if px >= 0 and py >= 0 and px < mw and py < mh:
			grid.set_cell(ox + px, oy + py, CP437.G_X_UPPER,
				CP437.YELLOW, CP437.BLACK)


static func render_embark_site(grid: TerminalGrid, record: Dictionary, state: Dictionary) -> void:
	# Exact Classic DF 0.47.05 Embark Site Selection (75) & Site Finder (76)
	grid.clear(CP437.BLACK)
	var cols: int = grid.cols
	var rows: int = grid.rows
	FortressRenderer._draw_classic_frame(grid, cols, rows, false)
	FortressRenderer._draw_top_title(grid, "Choose Fortress Location", 0, cols)

	var inner_w: int = maxi(1, cols - 2)
	var info_w: int = clampi(int(round(float(inner_w) * 0.34)), 27, 36)
	var map_w: int = clampi((inner_w - info_w - 3) / 3, 16, 60)
	var map_h: int = clampi(rows - 9, 16, 60)
	var local_x: int = 1
	var region_x: int = local_x + map_w + 1
	var world_x: int = region_x + map_w + 1
	var info_x: int = world_x + map_w + 1
	var info_lim: int = cols - 1
	var info_actual_w: int = maxi(1, info_lim - info_x)

	var finder_open: bool = bool(state.get("finder_open", false))
	var wseed: int = int(state.get("seed", int(record.get("world_seed", 1337))))
	var wparams: Dictionary = record.get("worldgen_params", {})
	var wsection: Dictionary = wparams.get("world", {}) \
		if wparams.get("world") is Dictionary else {}
	var has_fields: bool = SiteSel.has_fields(wsection)
	var bundle: Dictionary = SiteSel.bundle(wsection) if has_fields else {}
	var dim_x: int = int(bundle.get("dim_x", 17))
	var dim_y: int = int(bundle.get("dim_y", 17))
	var rx: int = clampi(int(state.get("reg_x", dim_x / 2)), 0, dim_x - 1)
	var ry: int = clampi(int(state.get("reg_y", dim_y / 2)), 0, dim_y - 1)
	var lw: int = EmbarkGeo.clamp_axis(int(state.get("loc_w", EmbarkGeo.DEFAULT_AXIS)))
	var lh: int = EmbarkGeo.clamp_axis(int(state.get("loc_h", EmbarkGeo.DEFAULT_AXIS)))
	var lx: int = EmbarkGeo.clamp_origin(int(state.get("loc_x", 3)), lw)
	var ly: int = EmbarkGeo.clamp_origin(int(state.get("loc_y", 9)), lh)
	var mode_idx: int = clampi(int(state.get("mode_idx", 0)), 0, 4)
	var matches: Array = state.get("finder_matches", [])

	# Row 1: Column titles
	grid.put_text(local_x, 1, "Local", CP437.WHITE, CP437.BLACK, map_w)
	grid.put_text(region_x, 1, "Region", CP437.WHITE, CP437.BLACK, map_w)
	grid.put_text(world_x, 1, "World", CP437.WHITE, CP437.BLACK, map_w)
	if finder_open:
		grid.put_text(info_x, 1, "Find Desired Location", CP437.WHITE, CP437.BLACK, info_actual_w)
	elif bool(state.get("notes_open", false)):
		grid.put_text(info_x, 1, "Notes", CP437.WHITE, CP437.BLACK, info_actual_w)
	elif mode_idx > 0:
		grid.put_text(info_x, 1, SiteSel.MODE_TITLES[mode_idx], CP437.WHITE, CP437.BLACK, info_actual_w)
	else:
		grid.put_text(info_x, 1, str(state.get("site_name", "The Tin Hill")), CP437.WHITE, CP437.BLACK, info_actual_w)

	# 3 Maps (y = 2 .. 2 + map_h - 1), Step 3 field-driven
	var sel_cells: Array = []
	if has_fields:
		var lbs: Array = SiteSel.local_biomes(bundle, rx, ry, lx, ly, lw, lh)
		var bidx: int = clampi(int(state.get("biome_idx", 0)), 0,
			maxi(0, lbs.size() - 1))
		if lbs.size() > 1 and mode_idx == 0:
			sel_cells = lbs[bidx]["cells"]
		_render_local_field(grid, local_x, 2, map_w, map_h, bundle,
			rx, ry, lx, ly, lw, lh, mode_idx, sel_cells)
		_render_field_pane(grid, region_x, 2, map_w, map_h, bundle,
			rx, ry, false, matches)
		_render_field_pane(grid, world_x, 2, map_w, map_h, bundle,
			rx, ry, true, matches)
	else:
		_render_embark_local_map(grid, local_x, 2, map_w, map_h, wseed + rx * 17 + ry * 31, lx, ly, lw, lh)
		_render_classic_world_map(grid, region_x, 2, map_w, map_h, wseed, rx, ry, true, true)
		_render_classic_world_map(grid, world_x, 2, map_w, map_h, wseed, rx, ry, false, true)

	# Region & World names directly below maps
	var below_y: int = 2 + map_h
	if below_y < rows - 4:
		grid.put_text(1, below_y, str(state.get("world_epithet", "The Portentous Realms")), CP437.WHITE, CP437.BLACK, info_x - 2)
	if below_y + 1 < rows - 4:
		grid.put_text(1, below_y + 1, str(state.get("region_name", "The Land of Numbers")), CP437.WHITE, CP437.BLACK, info_x - 2)

	# Right-hand info / finder pane
	if finder_open:
		# Reference 76-embark-site-finder.png
		var crits: Array = state.get("criteria", [])
		var fidx: int = clampi(int(state.get("finder_idx", 0)), 0, maxi(0, crits.size() - 1))
		var val_x: int = info_x + mini(18, maxi(12, info_actual_w - 8))
		for i in range(crits.size()):
			var cy: int = 3 + i
			if cy >= rows - 4:
				break
			var cd: Dictionary = crits[i]
			var is_sel: bool = (i == fidx)
			var fg: int = CP437.WHITE if is_sel else CP437.LGRAY
			var bg: int = CP437.BLACK
			if is_sel:
				grid.fill_rect(info_x, cy, info_actual_w, 1, CP437.G_SPACE, fg, bg)
			grid.put_text(info_x, cy, str(cd.get("label", "")), fg, bg, maxi(1, val_x - info_x - 1))
			var vals: Array = cd.get("values", ["N/A"])
			var vidx: int = clampi(int(cd.get("idx", 0)), 0, maxi(0, vals.size() - 1))
			grid.put_text(val_x, cy, str(vals[vidx]), fg, bg, maxi(1, info_lim - val_x))

		# 2-row Site Finder footer
		var f_mid: int = clampi(int(round(float(cols) * 0.36)), 26, 40)
		if rows >= 5:
			_put_key_label(grid, 1, rows - 3, "↑↓→←", ": Select", f_mid - 1)
			_put_key_label(grid, f_mid, rows - 3, "Enter", ": Do Search", cols - 1)
			_put_key_label(grid, 1, rows - 2, "←→", ": Change Selection", f_mid - 1)
			_put_key_label(grid, f_mid, rows - 2, "ESC", ": Done", cols - 1)
	else:
		# Reference 75; Step 3 readout from actual tile fields.
		if bool(state.get("notes_open", false)):
			grid.put_text(info_x, 3, "Site: %d, %d" % [rx, ry],
				CP437.LGRAY, CP437.BLACK, info_actual_w)
			grid.put_text(info_x, 4, "Embark: %dx%d" % [lw, lh],
				CP437.LGRAY, CP437.BLACK, info_actual_w)
			var note: String = str(state.get("site_note", ""))
			grid.put_text(info_x, 6, note if note != "" else "(no notes)",
				CP437.WHITE, CP437.BLACK, info_actual_w)
		elif mode_idx == 1:
			# Step 4 Neighbors: nearest reachable civ per race,
			# kobolds excluded, hostile red dashes (genuine).
			var hist_n: Dictionary = _history_cached(record)
			var nb: Array = WorldHist.neighbors(hist_n, rx, ry,
				int(state.get("origin_civ_id", -1)), dim_x)
			var ny: int = 3
			if nb.is_empty():
				grid.put_text(info_x, ny, "No neighbors can reach here.",
					CP437.LGRAY, CP437.BLACK, info_actual_w)
			for entry in nb:
				if ny >= rows - 4:
					break
				grid.put_text(info_x, ny, str(entry["label"]),
					CP437.WHITE, CP437.BLACK, info_actual_w)
				ny += 1
				if bool(entry["hostile"]) and ny < rows - 4:
					grid.put_text(info_x, ny, "-----",
						CP437.LRED, CP437.BLACK, info_actual_w)
					ny += 1
		elif mode_idx == 2:
			# Step 4 Your Civilization: real dwarven civs.
			var hist_c: Dictionary = _history_cached(record)
			var dcivs: Array = WorldHist.dwarf_civs(hist_c)
			var oi: int = clampi(int(state.get("origin_idx", 0)),
				0, maxi(0, dcivs.size() - 1))
			if dcivs.is_empty():
				grid.put_text(info_x, 3, "No dwarven civilization survives.",
					CP437.LRED, CP437.BLACK, info_actual_w)
			else:
				var oc: Dictionary = dcivs[oi]
				grid.put_text(info_x, 3, str(oc["translated"]),
					CP437.WHITE, CP437.BLACK, info_actual_w)
				grid.put_text(info_x, 4, str(oc["name"]),
					CP437.LGRAY, CP437.BLACK, info_actual_w)
				grid.put_text(info_x, 6, "Sites: %d" % int(oc["sites"]),
					CP437.LGRAY, CP437.BLACK, info_actual_w)
				grid.put_text(info_x, 7, "Population: %d" % int(oc["population"]),
					CP437.LGRAY, CP437.BLACK, info_actual_w)
				grid.put_text(info_x, 8, "Ruler: %s" % str(oc["ruler"]),
					CP437.LGRAY, CP437.BLACK, info_actual_w)
				if not bool(oc["alive"]):
					grid.put_text(info_x, 9, "This civilization has fallen.",
						CP437.LRED, CP437.BLACK, info_actual_w)
			grid.put_text(info_x, 11, "+/-: Cycle civilization",
				CP437.LGRAY, CP437.BLACK, info_actual_w)
		elif mode_idx == 3 or mode_idx == 4:
			if has_fields:
				var ct: Dictionary = SiteSel.tile(bundle, rx, ry)
				grid.put_text(info_x, 3, "Elevation: %d" % int(ct["elevation"]),
					CP437.LGRAY, CP437.BLACK, info_actual_w)
		elif has_fields:
			var lbs2: Array = SiteSel.local_biomes(bundle, rx, ry,
				lx, ly, lw, lh)
			var bidx2: int = clampi(int(state.get("biome_idx", 0)), 0,
				maxi(0, lbs2.size() - 1))
			var sel_tile: Dictionary = lbs2[bidx2]["tile"]
			var r: Dictionary = SiteSel.readout(bundle,
				int(sel_tile["x"]), int(sel_tile["y"]))
			grid.put_text(info_x, 3, str(r["biome_label"]),
				CP437.WHITE, CP437.BLACK, info_actual_w)
			_put_key_label(grid, info_x, 4, "Temperature: ",
				str(r["temperature_label"]), info_lim, CP437.LGRAY,
				SiteSel.temperature_colour(str(r["temperature_label"])))
			_put_key_label(grid, info_x, 5, "Trees: ",
				str(r["trees_label"]), info_lim, CP437.LGRAY,
				SiteSel.trees_colour(str(r["trees_label"])))
			_put_key_label(grid, info_x, 6, "Other Vegetation: ",
				str(r["vegetation_label"]), info_lim, CP437.LGRAY,
				SiteSel.vegetation_colour(str(r["vegetation_label"])))
			_put_key_label(grid, info_x, 7, "Surroundings: ",
				str(r["surroundings_label"]), info_lim, CP437.LGRAY,
				SiteSel.surroundings_colour(str(r["surroundings_label"])))
			if bool(r["river"]):
				grid.put_text(info_x, 9, "Brook: %s" % str(state.get(
					"brook_name", "")), CP437.LGRAY, CP437.BLACK,
					info_actual_w)
			var ly2: int = 12
			for layer in r["layers"]:
				if ly2 >= rows - 4: break
				var lcol: int = SiteSel.layer_colour(str(layer))
				grid.put_text(info_x, ly2, str(layer), lcol,
					CP437.BLACK, info_actual_w)
				ly2 += 1
			var fmsg: String = str(state.get("finder_msg", ""))
			if fmsg != "" and rows - 5 > ly2:
				grid.put_text(info_x, rows - 5, fmsg, CP437.LGREEN,
					CP437.BLACK, info_actual_w)
		else:
			grid.put_text(info_x, 3, "Temperate Grassland",
				CP437.WHITE, CP437.BLACK, info_actual_w)

		# 3-row Embark Site Selection footer
		if rows >= 6:
			var col_m2: int = clampi(int(round(float(cols) * 0.31)), 23, 34)
			var col_r2: int = clampi(int(round(float(cols) * 0.65)), 50, maxi(50, cols - 26))
			var col_n: int = clampi(int(round(float(cols) * 0.50)), 38, 54)
			var col_e: int = clampi(int(round(float(cols) * 0.24)), 19, 28)
			var col_rec: int = clampi(int(round(float(cols) * 0.39)), 31, 46)
			var rec_avail: bool = bool(state.get("reclaim_available", false))

			grid.put_text(1, rows - 4, "Movement keys control region cursor.", CP437.WHITE, CP437.BLACK, col_n - 2)
			_put_key_label(grid, col_n, rows - 4, "n", ": Notes", cols - 1)

			_put_key_label(grid, 1, rows - 3, "umkh", ": Move Local Area", col_m2 - 1)
			_put_key_label(grid, col_m2, rows - 3, "UMKH", ": Resize Local Area", col_r2 - 1)
			_put_key_label(grid, col_r2, rows - 3, "F1F2", ": View Biome", cols - 1)

			_put_key_label(grid, 1, rows - 2, "Tab", ": Change Mode", col_e - 1)
			_put_key_label(grid, col_e, rows - 2, "e", ": Embark!", col_rec - 1)
			var after_r: int = _put_key_label(grid, col_rec, rows - 2, "R", ": ", col_r2 - 1, CP437.LGREEN, CP437.WHITE)
			grid.put_text(after_r, rows - 2, "Reclaim/Unretire", CP437.WHITE if rec_avail else CP437.DGRAY, CP437.BLACK, maxi(0, col_r2 - after_r - 1))
			_put_key_label(grid, col_r2, rows - 2, "f", ": Find Desired Location", cols - 1)

	# Step 6: R reclaim/unretire list (layout interim, VERIFY).
	if bool(state.get("reclaim_list_open", false)):
		var sites6: Array = state.get("reclaim_sites", [])
		var bw: int = mini(cols - 4, 64)
		var bh: int = mini(rows - 4, maxi(8, sites6.size() + 7))
		var bx: int = (cols - bw) / 2
		var by: int = (rows - bh) / 2
		grid.fill_rect(bx, by, bw, bh, CP437.G_SPACE, CP437.WHITE, CP437.BLACK)
		for xx in range(bx, bx + bw):
			grid.set_cell(xx, by, 196, CP437.LGRAY, CP437.BLACK)
			grid.set_cell(xx, by + bh - 1, 196, CP437.LGRAY, CP437.BLACK)
		for yy in range(by, by + bh):
			grid.set_cell(bx, yy, 179, CP437.LGRAY, CP437.BLACK)
			grid.set_cell(bx + bw - 1, yy, 179, CP437.LGRAY, CP437.BLACK)
		grid.put_text(bx + 2, by + 1, "Reclaim/Unretire", CP437.WHITE, CP437.BLACK, bw - 4)
		if sites6.is_empty():
			grid.put_text(bx + 2, by + 3, "No reclaimable or retired sites.", CP437.LGRAY, CP437.BLACK, bw - 4)
		var sidx6: int = clampi(int(state.get("reclaim_idx", 0)), 0, maxi(0, sites6.size() - 1))
		for i in range(sites6.size()):
			var yy2: int = by + 3 + i
			if yy2 >= by + bh - 3: break
			var st6: Dictionary = sites6[i]
			var label6: String = "%s (%s) - %s" % [str(st6["name"]),
				str(st6["group"]), "Unretire" if str(st6["kind"]) == "retired" else "Reclaim"]
			if i == sidx6:
				grid.fill_rect(bx + 1, yy2, bw - 2, 1, CP437.G_SPACE, CP437.WHITE, CP437.BLUE)
			grid.put_text(bx + 2, yy2, label6, CP437.WHITE if i == sidx6 else CP437.LGRAY,
				CP437.BLUE if i == sidx6 else CP437.BLACK, bw - 4)
		if bool(state.get("reclaim_history_open", false)) and not sites6.is_empty():
			grid.put_text(bx + 2, by + bh - 3,
				str(sites6[sidx6].get("history", "")), CP437.YELLOW, CP437.BLACK, bw - 4)
		grid.put_text(bx + 2, by + bh - 2,
			"Enter: Select  Tab: History  Esc: Back", CP437.LGRAY, CP437.BLACK, bw - 4)


static func render_prepare_embark(grid: TerminalGrid, _record: Dictionary, state: Dictionary) -> void:
	# Exact Classic DF 0.47.05 Prepare for Embark Screen (Reference 77-prepare-for-embark.png)
	grid.clear(CP437.BLACK)
	var cols: int = grid.cols
	var rows: int = grid.rows
	FortressRenderer._draw_classic_frame(grid, cols, rows, false)
	var site_nm: String = str(state.get("journey_site", "Kosothkulal"))
	FortressRenderer._draw_top_title(grid, "Prepare for the Journey to %s" % site_nm, 0, cols)

	var sel: int = clampi(int(state.get("prepare_choice", 0)), 0, 1)
	var opt_w: int = mini(44, cols - 4)
	if sel == 0:
		grid.fill_rect(2, 2, opt_w, 1, CP437.G_SPACE, CP437.WHITE, CP437.BLUE)
	else:
		grid.fill_rect(2, 3, opt_w, 1, CP437.G_SPACE, CP437.WHITE, CP437.BLUE)
	grid.put_text(2, 2, "Play Now!", CP437.WHITE if sel == 0 else CP437.LGRAY, CP437.BLUE if sel == 0 else CP437.BLACK, opt_w)
	grid.put_text(2, 3, "Prepare for the journey carefully", CP437.WHITE if sel == 1 else CP437.LGRAY, CP437.BLUE if sel == 1 else CP437.BLACK, opt_w)

	# Concise expedition summary so the interior does not look like a huge empty void
	var info_y: int = 6
	if info_y + 5 < rows - 3:
		grid.put_text(2, info_y, "Destination: %s (%s)" % [site_nm, str(state.get("site_name", "The Tin Hill"))], CP437.LGRAY, CP437.BLACK, cols - 4)
		grid.put_text(2, info_y + 1, "Region:      %s" % str(state.get("region_name", "The Land of Numbers")), CP437.LGRAY, CP437.BLACK, cols - 4)
		grid.put_text(2, info_y + 2, "Embark Area: %dx%d local blocks" % [int(state.get("loc_w", 4)), int(state.get("loc_h", 4))], CP437.LGRAY, CP437.BLACK, cols - 4)
		grid.put_text(2, info_y + 3, "Expedition:  7 Dwarves   Pts: %d" % int(state.get("points", 400)), CP437.LCYAN, CP437.BLACK, cols - 4)
		grid.put_text(2, info_y + 5, "Choose 'Play Now!' to embark immediately with default skills & supplies,", CP437.DGRAY, CP437.BLACK, cols - 4)
		if info_y + 6 < rows - 3:
			grid.put_text(2, info_y + 6, "or 'Prepare for the journey carefully' to customize dwarves and items.", CP437.DGRAY, CP437.BLACK, cols - 4)

	if rows >= 4:
		var mid_x: int = clampi(cols / 2, 34, 56)
		_put_key_label(grid, 2, rows - 2, "Enter", ": Prepare to embark!", mid_x - 1)
		_put_key_label(grid, mid_x, rows - 2, "↑↓→←", ": Change selection", cols - 1)


static func _skill_level_prefix(lvl: int) -> String:
	match clampi(lvl, 0, 5):
		0:
			return "Not"
		1:
			return "Novice"
		2:
			return "Adequate"
		3:
			return "Competent"
		4:
			return "Skilled"
		_:
			return "Proficient"


static func render_prepare_carefully(grid: TerminalGrid, _record: Dictionary, state: Dictionary) -> void:
	# Exact Classic DF 0.47.05 Prepare Carefully Skills (78) & Items (79)
	grid.clear(CP437.BLACK)
	var cols: int = grid.cols
	var rows: int = grid.rows
	FortressRenderer._draw_classic_frame(grid, cols, rows, false)
	var site_nm: String = str(state.get("journey_site", "Kosothkulal"))
	FortressRenderer._draw_top_title(grid, "Prepare for the Journey to %s" % site_nm, 0, cols)

	var tab: String = str(state.get("careful_tab", "skills"))
	var pane: int = int(state.get("careful_pane", 0))
	var pts: int = int(state.get("points", 400))
	var mid_x: int = clampi(cols / 2, 38, 56)
	var list_h: int = maxi(1, rows - 6)

	if tab == "items":
		# Reference 79-embark-prepare-items.png
		var items: Array = state.get("items", [])
		var animals: Array = state.get("animals", [])
		var i_sel: int = clampi(int(state.get("item_idx", 0)), 0, maxi(0, items.size() - 1))
		var a_sel: int = clampi(int(state.get("animal_idx", 0)), 0, maxi(0, animals.size() - 1))
		var cost_lx: int = maxi(26, mid_x - 7)
		var right_x: int = mid_x + 2
		var cost_rx: int = maxi(right_x + 18, cols - 6)

		var i_off: int = maxi(0, i_sel - list_h + 1) if i_sel >= list_h else 0
		for idx in range(i_off, mini(items.size(), i_off + list_h)):
			var iy: int = 2 + (idx - i_off)
			var it: Dictionary = items[idx]
			var is_sel_i: bool = (idx == i_sel)
			var fg_i: int = CP437.WHITE if is_sel_i else CP437.LGRAY
			var bg_i: int = CP437.BLUE if (is_sel_i and pane == 0) else CP437.BLACK
			if is_sel_i and pane == 0:
				grid.fill_rect(2, iy, maxi(1, mid_x - 3), 1, CP437.G_SPACE, fg_i, bg_i)
			var qty: int = int(it.get("qty", 1))
			var nm: String = str(it.get("name", ""))
			var disp_i: String = "<%s [%d]>" % [nm, qty] if qty > 1 else "<%s>" % nm
			grid.put_text(2, iy, disp_i, fg_i, bg_i, maxi(1, cost_lx - 3))
			grid.put_text(cost_lx, iy, str(int(it.get("cost", 1))), fg_i, bg_i, 5)

		var a_off: int = maxi(0, a_sel - list_h + 1) if a_sel >= list_h else 0
		for idx in range(a_off, mini(animals.size(), a_off + list_h)):
			var ay: int = 2 + (idx - a_off)
			var an: Dictionary = animals[idx]
			var is_sel_a: bool = (idx == a_sel)
			var fg_a: int = CP437.WHITE if is_sel_a else CP437.LGRAY
			var bg_a: int = CP437.BLUE if (is_sel_a and pane == 1) else CP437.BLACK
			if is_sel_a and pane == 1:
				grid.fill_rect(right_x, ay, maxi(1, cols - right_x - 2), 1, CP437.G_SPACE, fg_a, bg_a)
			var aqty: int = int(an.get("qty", 0))
			var anm: String = str(an.get("name", ""))
			var disp_a: String = ("No %s" % anm) if aqty <= 0 else ("%d %s" % [aqty, anm])
			grid.put_text(right_x, ay, disp_a, fg_a, bg_a, maxi(1, cost_rx - right_x - 1))
			grid.put_text(cost_rx, ay, str(int(an.get("cost", 10))), fg_a, bg_a, 5)

		if rows >= 5:
			var c1: int = 2
			var c2: int = clampi(int(round(float(cols) * 0.31)), 22, 34)
			var c3: int = clampi(int(round(float(cols) * 0.52)), 40, 56)
			var c4: int = clampi(int(round(float(cols) * 0.66)), 52, 72)
			_put_key_label(grid, c1, rows - 3, "Tab", ": Dwarves", c2 - 1)
			_put_key_label(grid, c2, rows - 3, "e", ": Embark!", c3 - 1)
			_put_key_label(grid, c3, rows - 3, "+-", ": Add", c4 - 1)
			_put_key_label(grid, c4, rows - 3, "n", ": New", cols - 1)

			var b2: int = clampi(int(round(float(cols) * 0.20)), 16, 24)
			var b3: int = clampi(int(round(float(cols) * 0.39)), 31, 44)
			var b4: int = clampi(int(round(float(cols) * 0.52)), 42, 58)
			_put_key_label(grid, c1, rows - 2, "F", ": Name Fort", b2 - 1)
			_put_key_label(grid, b2, rows - 2, "G", ": Name Group", b3 - 1)
			_put_key_label(grid, b3, rows - 2, "y", ": Symbol", b4 - 1)
			_put_key_label(grid, b4, rows - 2, "s", ": Save", cols - 14)
			var pts_str: String = "Pts: %d" % pts
			grid.put_text(cols - pts_str.length() - 2, rows - 2, pts_str, CP437.WHITE, CP437.BLACK, pts_str.length())
		return

	# Default tab: "skills" (Reference 78-embark-prepare-skills.png)
	var dwarves: Array = state.get("dwarves", [])
	var skills: Array = state.get("skill_names", [])
	var d_sel: int = clampi(int(state.get("dwarf_idx", 0)), 0, maxi(0, dwarves.size() - 1))
	var s_sel: int = clampi(int(state.get("skill_idx", 0)), 0, maxi(0, skills.size() - 1))
	var pts_x: int = maxi(28, mid_x - 4)
	var cost_sx: int = maxi(mid_x + 22, cols - 6)

	for i in range(dwarves.size()):
		var dy: int = 2 + i
		if dy >= rows - 4:
			break
		var dw: Dictionary = dwarves[i]
		var is_sel_d: bool = (i == d_sel)
		var fg_d: int = CP437.WHITE if is_sel_d else CP437.LGRAY
		var bg_d: int = CP437.BLUE if is_sel_d else CP437.BLACK
		if is_sel_d:
			grid.fill_rect(2, dy, maxi(1, mid_x - 3), 1, CP437.G_SPACE, fg_d, bg_d)
		var d_line: String = "%s, %s" % [str(dw.get("name", "Dwarf")), str(dw.get("prof", "Peasant"))]
		grid.put_text(2, dy, d_line, fg_d, bg_d, maxi(1, pts_x - 3))
		grid.put_text(pts_x, dy, "%2d" % int(dw.get("pts", 10)), CP437.LCYAN, bg_d, 3)

	var sel_dw: Dictionary = dwarves[d_sel] if not dwarves.is_empty() else {}
	var dw_skills: Dictionary = sel_dw.get("skills", {})
	var s_off: int = maxi(0, s_sel - list_h + 1) if s_sel >= list_h else 0
	for idx in range(s_off, mini(skills.size(), s_off + list_h)):
		var sy: int = 2 + (idx - s_off)
		var sk_nm: String = str(skills[idx])
		var lvl: int = int(dw_skills.get(sk_nm, 0))
		var is_sel_s: bool = (idx == s_sel)
		var fg_s: int = CP437.WHITE if is_sel_s else CP437.LGRAY
		var bg_s: int = CP437.BLUE if is_sel_s else CP437.BLACK
		if is_sel_s:
			grid.fill_rect(mid_x, sy, maxi(1, cols - mid_x - 2), 1, CP437.G_SPACE, fg_s, bg_s)
		grid.put_text(mid_x, sy, "%s %s" % [_skill_level_prefix(lvl), sk_nm], fg_s, bg_s, maxi(1, cost_sx - mid_x - 1))
		grid.put_text(cost_sx, sy, str(5 + mini(lvl, 4)), fg_s, bg_s, 3)

	if rows >= 5:
		var c1: int = 2
		var c2: int = clampi(int(round(float(cols) * 0.31)), 22, 34)
		var c3: int = clampi(int(round(float(cols) * 0.52)), 40, 56)
		var c4: int = clampi(int(round(float(cols) * 0.66)), 52, 70)
		var c5: int = clampi(int(round(float(cols) * 0.77)), 62, 82)
		_put_key_label(grid, c1, rows - 3, "Tab", ": Items", c2 - 1)
		_put_key_label(grid, c2, rows - 3, "e", ": Embark!", c3 - 1)
		_put_key_label(grid, c3, rows - 3, "+-", ": Add", c4 - 1)
		_put_key_label(grid, c4, rows - 3, "v", ": View", c5 - 1)
		_put_key_label(grid, c5, rows - 3, "c", ": Customize", cols - 1)

		var b2: int = clampi(int(round(float(cols) * 0.20)), 16, 24)
		var b3: int = clampi(int(round(float(cols) * 0.39)), 31, 44)
		var b4: int = clampi(int(round(float(cols) * 0.52)), 42, 58)
		_put_key_label(grid, c1, rows - 2, "F", ": Name Fort", b2 - 1)
		_put_key_label(grid, b2, rows - 2, "G", ": Name Group", b3 - 1)
		_put_key_label(grid, b3, rows - 2, "y", ": Symbol", b4 - 1)
		_put_key_label(grid, b4, rows - 2, "s", ": Save", cols - 14)
		var pts_str2: String = "Pts: %d" % pts
		grid.put_text(cols - pts_str2.length() - 2, rows - 2, pts_str2, CP437.WHITE, CP437.BLACK, pts_str2.length())


static func render_adventure_create(grid: TerminalGrid, record: Dictionary, state: Dictionary) -> void:
	if str(state.get("step", "race")) == "detail":
		render_adventure_detail(grid, record, state)
		return
	# Exact Classic DF 0.47.05 Adventure Mode Create Character (Reference 80-adventure-create.png)
	grid.clear(CP437.BLACK)
	var cols: int = grid.cols
	var rows: int = grid.rows

	grid.put_text(1, 0, "Create Your Character", CP437.WHITE, CP437.BLACK, cols - 2)

	var races: Array[String] = [
		"Dwarf",
		"Elf",
		"Goblin",
		"Human",
		"Intelligent Wilderness Creature",
	]
	var race_civs: Array[String] = [
		"The Granite Kingdom",
		"The Verdant Canopy",
		"The Obsidian Spire",
		"The Amber League",
		"Untamed Wilderness",
	]
	var race_sites: Array[String] = [
		"Mebzuthturel, \"Oarlearned\"",
		"Lafóathe, \"Valerocks\"",
		"Ngôgdang, \"Fatherhorror\"",
		"Egauxen, \"Tamedsearch\"",
		"The Whispering Hills",
	]
	var race_coords: Array[Vector2i] = [
		Vector2i(11, 9),
		Vector2i(14, 12),
		Vector2i(9, 13),
		Vector2i(12, 7),
		Vector2i(8, 10),
	]
	var statuses: Array[String] = [
		"Peasant",
		"Hero",
		"Demigod",
	]
	var race_idx: int = clampi(int(state.get("race_idx", 0)), 0, races.size() - 1)
	var status_idx: int = clampi(int(state.get("status_idx", 1)), 0, statuses.size() - 1)
	var mid_x: int = clampi(int(round(float(cols) * 0.42)), 34, 48)
	var map_w: int = clampi(int(round(float(cols) * 0.24)), 17, 24)
	var map_h: int = clampi(rows - 6, 17, 26)
	var map_x: int = maxi(mid_x + 22, cols - map_w - 2)
	var mid_w: int = maxi(14, map_x - mid_x - 2)

	# Left race list (clearly highlighted selected race: WHITE on BLUE vs DGRAY)
	for i in range(races.size()):
		var is_sel_r: bool = (i == race_idx)
		var fg_r: int = CP437.WHITE if is_sel_r else CP437.DGRAY
		var bg_r: int = CP437.BLUE if is_sel_r else CP437.BLACK
		if is_sel_r:
			grid.fill_rect(1, 2 + i, maxi(1, mid_x - 3), 1, CP437.G_SPACE, fg_r, bg_r)
		grid.put_text(1, 2 + i, races[i], fg_r, bg_r, maxi(1, mid_x - 3))

	# Middle column: Status selector + Civilization & Starting Site details
	_put_key_label(grid, mid_x, 2, "-+", ": Status", map_x - 1)
	for i in range(statuses.size()):
		var is_sel_s: bool = (i == status_idx)
		var fg_s: int = CP437.WHITE if is_sel_s else CP437.DGRAY
		var bg_s: int = CP437.BLUE if is_sel_s else CP437.BLACK
		if is_sel_s:
			grid.fill_rect(mid_x, 4 + i, mini(14, mid_w), 1, CP437.G_SPACE, fg_s, bg_s)
		grid.put_text(mid_x, 4 + i, statuses[i], fg_s, bg_s, mini(14, mid_w))

	if rows > 13:
		grid.put_text(mid_x, 9, "Civilization:", CP437.WHITE, CP437.BLACK, mid_w)
		grid.put_text(mid_x, 10, race_civs[race_idx], CP437.LCYAN, CP437.BLACK, mid_w)
		grid.put_text(mid_x, 12, "Starting Site:", CP437.WHITE, CP437.BLACK, mid_w)
		grid.put_text(mid_x, 13, race_sites[race_idx], CP437.LGRAY, CP437.BLACK, mid_w)

	# Right-hand world map (NO cyan top strip; yellow X marks starting site)
	var wseed: int = int(record.get("world_seed", 1337))
	var sc: Vector2i = race_coords[race_idx]
	var sx: int = clampi(sc.x, 1, maxi(1, map_w - 2))
	var sy: int = clampi(sc.y, 1, maxi(1, map_h - 2))
	_render_classic_world_map(grid, map_x, 1, map_w, map_h, wseed, sx, sy, false, false)

	# Bottom 2-row footer aligned with middle column
	if rows >= 3:
		var esc_x: int = mini(cols - 20, mid_x + 16)
		_put_key_label(grid, mid_x, rows - 2, "Enter", ": Select", esc_x - 1)
		_put_key_label(grid, esc_x, rows - 2, "ESC", ": Options/Abort", cols)
		_put_key_label(grid, mid_x, rows - 1, "↑↓→←", ": Scroll", cols)


static func render_adventure_detail(grid: TerminalGrid, record: Dictionary, state: Dictionary) -> void:
	# Exact Classic DF 0.47.05 Adventure Create Attributes / Detail Your Character (Reference 81-adventure-create-attributes.png)
	grid.clear(CP437.BLACK)
	var cols: int = grid.cols
	var rows: int = grid.rows

	grid.put_text(1, 0, "Detail Your Character", CP437.WHITE, CP437.BLACK, cols - 2)

	# Top tab bar: Background  Skills   Appearance  Personality  Equipment  Mounts and pets
	var tabs: Array[Array] = [
		["B", "ackground", "  "],
		["S", "kills", "   "],
		["A", "ppearance", "  "],
		["P", "ersonality", "  "],
		["E", "quipment", "  "],
		["M", "ounts and pets", ""],
	]
	var tab_idx: int = clampi(int(state.get("detail_tab", 0)), 0, tabs.size() - 1)
	var tx: int = 1
	for i in range(tabs.size()):
		var t: Array = tabs[i]
		var rest_fg: int = CP437.WHITE if i == tab_idx else CP437.LGRAY
		tx = _put_key_label(grid, tx, 1, str(t[0]), str(t[1]), cols - 1, CP437.LGREEN, rest_fg)
		tx += str(t[2]).length()

	var races: Array[String] = ["Dwarf", "Elf", "Goblin", "Human", "Wilderness Creature"]
	var statuses: Array[String] = ["Peasant", "Hero", "Demigod"]
	var race_idx: int = clampi(int(state.get("race_idx", 0)), 0, races.size() - 1)
	var status_idx: int = clampi(int(state.get("status_idx", 1)), 0, statuses.size() - 1)
	var is_male: bool = bool(state.get("is_male", true))
	var gender_sym: String = "♂" if is_male else "♀"
	var opp_sym: String = "♀" if is_male else "♂"
	var char_name: String = str(state.get("char_name", "Tobul Titthaltun, \"Tobul Playdoors\""))
	var race_name: String = races[race_idx]
	var status_name: String = statuses[status_idx]

	# Right-hand world map geometry
	var map_w: int = clampi(int(round(float(cols) * 0.22)), 17, 22)
	var map_h: int = clampi(rows - 8, 17, 24)
	var map_x: int = maxi(56, cols - map_w - 2)
	var left_area_w: int = maxi(30, map_x - 3)

	# Name & Race lines
	_put_key_label(grid, 1, 2, "Name: ", char_name, map_x - 1, CP437.LGRAY, CP437.LCYAN)
	_put_key_label(grid, 1, 4, "Race: ", "%s, %s, %s" % [race_name, gender_sym, status_name], map_x - 1, CP437.LGRAY, CP437.LCYAN)

	var wseed: int = int(record.get("world_seed", 1337))
	var max_content_y: int = rows - 5

	if tab_idx == 0:
		# Tab 0: Background (exact Reference 81-adventure-create-attributes.png)
		var homes: Array[Dictionary] = [
			{"name": "Oarlearned", "type": "dwarven fortress", "desc": "Oarlearned is a dwarven fortress.  Hundreds live there and it is controlled by The Fatal Silvers."},
			{"name": "Vaultfissures", "type": "dwarven hillocks", "desc": "Vaultfissures is a dwarven hillocks.  Some dozens live there and it is controlled by The Fatal Silvers."},
			{"name": "Shortcrafted", "type": "dwarven hillocks", "desc": "Shortcrafted is a dwarven hillocks.  Some dozens live there and it is controlled by The Fatal Silvers."},
			{"name": "Fingerchannel", "type": "dwarven hillocks", "desc": "Fingerchannel is a dwarven hillocks.  Some dozens live there and it is controlled by The Fatal Silvers."},
			{"name": "Splatteredbronze", "type": "dwarven hillocks", "desc": "Splatteredbronze is a dwarven hillocks.  Some dozens live there and it is controlled by The Fatal Silvers."},
		]
		var occs: Array[Dictionary] = [
			{"name": "woodcrafter", "desc": "You are a skilled woodcrafter who has shaped mugs, crafts and totems in your home settlement."},
			{"name": "miner", "desc": "You have spent years delving into granite and ore veins beneath the hills."},
			{"name": "axedwarf", "desc": "You have trained with the battle axe to defend the hillocks from raiders and beasts."},
			{"name": "brewer", "desc": "You have brewed plump helmet wine and dwarven ale for the local tavern."},
			{"name": "peasant", "desc": "You have worked the fields and hauled stone without specializing in a single guild."},
		]
		var beliefs: Array[Dictionary] = [
			{"name": "Nabreth", "spheres": "dance, blight and disease", "desc": "Nabreth is a dwarven deity associated with dance, blight and disease."},
			{"name": "Kogan", "spheres": "mountains, stone and fortresses", "desc": "Kogan is a steadfast dwarven deity of mountains, stone and fortresses."},
			{"name": "Rith", "spheres": "metals, fire and smithing", "desc": "Rith is a fiery dwarven deity revered by smiths and furnace operators."},
		]

		var home_idx: int = clampi(int(state.get("home_idx", 2)), 0, homes.size() - 1)
		var occ_idx: int = clampi(int(state.get("occ_idx", 0)), 0, occs.size() - 1)
		var bel_idx: int = clampi(int(state.get("belief_idx", 0)), 0, beliefs.size() - 1)
		var sub_tab: int = clampi(int(state.get("sub_tab", 0)), 0, 2)

		var sel_home: Dictionary = homes[home_idx]
		var sel_occ: Dictionary = occs[occ_idx]
		var sel_bel: Dictionary = beliefs[bel_idx]

		var bio_text: String = "You are a %s in %s, a %s, and you have never strayed far from home.  You are a dubious worshipper of %s, the god of %s." % [
			str(sel_occ["name"]), str(sel_home["name"]), str(sel_home["type"]), str(sel_bel["name"]), str(sel_bel["spheres"])
		]
		var bio_lines: Array[String] = _wrap_lines(bio_text, mini(52, left_area_w))
		for i in range(mini(5, bio_lines.size())):
			grid.put_text(1, 6 + i, bio_lines[i], CP437.LCYAN, CP437.BLACK, left_area_w)

		var sub_y: int = clampi(12, 11, maxi(11, rows - 13))
		var sub_names: Array[String] = ["Home", "Occupation", "Beliefs"]
		var sx_pos: int = 1
		for i in range(sub_names.size()):
			var sfg: int = CP437.WHITE if i == sub_tab else CP437.LGRAY
			grid.put_text(sx_pos, sub_y, sub_names[i], sfg, CP437.BLACK, sub_names[i].length())
			sx_pos += sub_names[i].length() + 3

		var list_items: Array[Dictionary] = homes
		var active_idx: int = home_idx
		if sub_tab == 1:
			list_items = occs
			active_idx = occ_idx
		elif sub_tab == 2:
			list_items = beliefs
			active_idx = bel_idx

		var list_w: int = clampi(int(round(float(left_area_w) * 0.42)), 18, 26)
		var list_y: int = sub_y + 2
		for i in range(list_items.size()):
			if list_y + i >= max_content_y:
				break
			var is_sel_l: bool = (i == active_idx)
			var lfg: int = CP437.LCYAN if is_sel_l else CP437.LGRAY
			grid.put_text(1, list_y + i, str(list_items[i]["name"]), lfg, CP437.BLACK, list_w)

		var box_x: int = clampi(list_w + 4, 24, maxi(24, map_x - 24))
		var box_w: int = clampi(map_x - box_x - 2, 22, 34)
		var box_h: int = 7
		var box_y: int = sub_y
		if box_x + box_w < map_x and box_y + box_h < rows - 4:
			_draw_double_box(grid, box_x, box_y, box_w, box_h, CP437.DGRAY, CP437.BLACK)
			var desc_txt: String = str(list_items[active_idx]["desc"])
			var dlines: Array[String] = _wrap_lines(desc_txt, box_w - 2)
			for i in range(mini(box_h - 2, dlines.size())):
				grid.put_text(box_x + 1, box_y + 1 + i, dlines[i], CP437.YELLOW, CP437.BLACK, box_w - 2)

		_render_classic_world_map(grid, map_x, 3, map_w, map_h, wseed, -1, -1, false, true)

	elif tab_idx == 1:
		# Tab 1: Skills & Attributes (2-column Classic DF Attributes + Skills layout)
		var attr_names: Array[String] = [
			"Strength", "Agility", "Toughness", "Endurance",
			"Recuperation", "Disease Resist", "Analytical", "Focus",
			"Willpower", "Creativity", "Intuition", "Spatial Sense",
		]
		var attr_tiers: Array[String] = ["Low", "Average", "Above Average", "High", "Superior"]
		var attr_vals: Array = state.get("attr_vals", [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2])
		var skill_names: Array[String] = [
			"Hammerman", "Fighter", "Dodger", "Armor User",
			"Shield User", "Observer", "Climber", "Swimmer",
			"Striker", "Wrestler", "Persuader", "Intimidator",
		]
		var skill_tiers: Array[String] = ["Not", "Novice", "Adequate", "Competent", "Skilled", "Proficient"]
		var skill_vals: Array = state.get("skill_vals", [3, 2, 2, 1, 1, 2, 1, 0, 1, 0, 1, 0])

		var scol: int = int(state.get("skills_col", 0))
		var attr_idx: int = clampi(int(state.get("attr_idx", 0)), 0, attr_names.size() - 1)
		var skill_idx: int = clampi(int(state.get("skill_idx", 0)), 0, skill_names.size() - 1)

		var col1_x: int = 1
		var col2_x: int = clampi(cols / 2, 36, cols - 34)
		var col_w: int = maxi(26, col2_x - col1_x - 2)

		grid.put_text(col1_x, 6, "Attributes  (<-/->: Column, -/+: Adjust)", CP437.WHITE if scol == 0 else CP437.LGRAY, CP437.BLACK, col_w + 10)
		grid.put_text(col2_x, 6, "Skills", CP437.WHITE if scol == 1 else CP437.LGRAY, CP437.BLACK, cols - col2_x - 2)

		var list_y0: int = 8
		for i in range(attr_names.size()):
			var ry: int = list_y0 + i
			if ry >= max_content_y:
				break
			var av: int = clampi(int(attr_vals[i]) if i < attr_vals.size() else 2, 0, attr_tiers.size() - 1)
			var is_a_sel: bool = (scol == 0 and i == attr_idx)
			var fg_a: int = CP437.WHITE if is_a_sel else CP437.LGRAY
			var bg_a: int = CP437.BLUE if is_a_sel else CP437.BLACK
			var val_fg_a: int = CP437.LCYAN if not is_a_sel else CP437.YELLOW
			if is_a_sel:
				grid.fill_rect(col1_x, ry, mini(col_w, 34), 1, CP437.G_SPACE, fg_a, bg_a)
			grid.put_text(col1_x, ry, attr_names[i], fg_a, bg_a, 18)
			grid.put_text(col1_x + 19, ry, attr_tiers[av], val_fg_a, bg_a, 14)

		for i in range(skill_names.size()):
			var ry2: int = list_y0 + i
			if ry2 >= max_content_y:
				break
			var sv: int = clampi(int(skill_vals[i]) if i < skill_vals.size() else 0, 0, skill_tiers.size() - 1)
			var is_s_sel: bool = (scol == 1 and i == skill_idx)
			var fg_s: int = CP437.WHITE if is_s_sel else CP437.LGRAY
			var bg_s: int = CP437.BLUE if is_s_sel else CP437.BLACK
			var val_fg_s: int = CP437.LGREEN if sv > 0 else CP437.DGRAY
			if is_s_sel:
				grid.fill_rect(col2_x, ry2, mini(cols - col2_x - 2, 34), 1, CP437.G_SPACE, fg_s, bg_s)
				val_fg_s = CP437.YELLOW
			grid.put_text(col2_x, ry2, skill_names[i], fg_s, bg_s, 18)
			grid.put_text(col2_x + 19, ry2, skill_tiers[sv], val_fg_s, bg_s, 14)

	elif tab_idx == 2:
		# Tab 2: Appearance
		var traits: Array[Array] = [
			["Hair Style", ["Braided", "Double Braids", "Neat", "Unkempt"]],
			["Beard Style", ["Long Braided", "Double Braids", "Forked", "Clean-shaven"]],
			["Eye Color", ["Amber", "Deep Blue", "Hazel", "Grey"]],
			["Skin Tone", ["Pale", "Tan", "Weathered", "Ruddy"]],
			["Build", ["Broad-shouldered", "Stout", "Stocky", "Muscular"]],
			["Height", ["Average", "Short", "Tall", "Compact"]],
		]
		var app_vals: Array = state.get("appearance_vals", [0, 0, 0, 0, 0, 0])
		var app_idx: int = clampi(int(state.get("app_idx", 0)), 0, traits.size() - 1)
		grid.put_text(1, 6, "Physical Appearance  (<-/->: Cycle trait)", CP437.WHITE, CP437.BLACK, left_area_w)
		for i in range(traits.size()):
			var ry: int = 8 + i * 2
			if ry >= max_content_y:
				break
			var t_arr: Array = traits[i]
			var opts: Array = t_arr[1]
			var v_idx: int = clampi(int(app_vals[i]) if i < app_vals.size() else 0, 0, opts.size() - 1)
			var is_sel: bool = (i == app_idx)
			grid.put_text(1, ry, str(t_arr[0]) + ":", CP437.WHITE if is_sel else CP437.LGRAY, CP437.BLACK, 16)
			grid.put_text(18, ry, str(opts[v_idx]), CP437.LCYAN if is_sel else CP437.LGRAY, CP437.CYAN if is_sel else CP437.BLACK, 20)
		_render_classic_world_map(grid, map_x, 3, map_w, map_h, wseed, -1, -1, false, true)

	elif tab_idx == 3:
		# Tab 3: Personality
		var facets: Array[String] = [
			"Courage", "Calmness", "Ambition", "Curiosity",
			"Loyalty", "Craftsmanship", "Nature", "Martial Prowess",
		]
		var levels: Array[String] = ["Very Low", "Low", "Moderate", "High", "Very High"]
		var pers_vals: Array = state.get("personality_vals", [2, 2, 2, 2, 2, 2, 2, 2])
		var pers_idx: int = clampi(int(state.get("pers_idx", 0)), 0, facets.size() - 1)
		grid.put_text(1, 6, "Personality & Values  (<-/->: Adjust)", CP437.WHITE, CP437.BLACK, left_area_w)
		for i in range(facets.size()):
			var ry: int = 8 + i
			if ry >= max_content_y:
				break
			var pv: int = clampi(int(pers_vals[i]) if i < pers_vals.size() else 2, 0, levels.size() - 1)
			var is_sel: bool = (i == pers_idx)
			grid.put_text(1, ry, facets[i], CP437.WHITE if is_sel else CP437.LGRAY, CP437.BLUE if is_sel else CP437.BLACK, 18)
			grid.put_text(20, ry, levels[pv], CP437.YELLOW if is_sel else CP437.LCYAN, CP437.BLUE if is_sel else CP437.BLACK, 14)
		_render_classic_world_map(grid, map_x, 3, map_w, map_h, wseed, -1, -1, false, true)

	elif tab_idx == 4:
		# Tab 4: Equipment
		var eq_list: Array[Array] = [
			["copper war hammer", "Right hand", CP437.LGRAY],
			["goat leather trousers", "Lower body", CP437.LCYAN],
			["alpaca leather dress", "Upper body", CP437.LCYAN],
			["cave fish leather coat", "Upper body", CP437.LCYAN],
			["eagle leather cap", "Head", CP437.LCYAN],
			["emu leather right glove", "Right hand", CP437.LCYAN],
			["emu leather left glove", "Left hand", CP437.LCYAN],
			["llama wool sock (x2)", "Feet", CP437.LCYAN],
			["echidna leather shoe (x2)", "Feet", CP437.LCYAN],
			["hoary marmot leather backpack", "Upper body", CP437.LCYAN],
			["prepared horse kidney [5]", "Backpack", CP437.LGREEN],
			["water buffalo leather waterskin", "Backpack", CP437.LGREEN],
		]
		var eq_idx: int = clampi(int(state.get("equip_idx", 0)), 0, eq_list.size() - 1)
		grid.put_text(1, 6, "Starting Equipment", CP437.WHITE, CP437.BLACK, left_area_w)
		for i in range(eq_list.size()):
			var ry: int = 8 + i
			if ry >= max_content_y:
				break
			var row_e: Array = eq_list[i]
			var is_sel: bool = (i == eq_idx)
			var fg_e: int = CP437.WHITE if is_sel else int(row_e[2])
			var bg_e: int = CP437.BLUE if is_sel else CP437.BLACK
			if is_sel:
				grid.fill_rect(1, ry, mini(left_area_w, 48), 1, CP437.G_SPACE, fg_e, bg_e)
			grid.put_text(1, ry, str(row_e[0]), fg_e, bg_e, 33)
			grid.put_text(35, ry, str(row_e[1]), fg_e, bg_e, 14)
		_render_classic_world_map(grid, map_x, 3, map_w, map_h, wseed, -1, -1, false, true)

	else:
		# Tab 5: Mounts and pets
		var mounts: Array[Dictionary] = [
			{"name": "None", "desc": "Travel on foot without a mount or animal companion."},
			{"name": "War Dog", "desc": "A fierce trained war dog that fights alongside you in combat."},
			{"name": "Hunting Dog", "desc": "A keen-nosed hound that spots ambushes and tracks prey."},
			{"name": "Riding Horse", "desc": "A swift riding mount for covering overland distance quickly."},
			{"name": "Pack Mule", "desc": "A sturdy beast of burden capable of carrying extra supplies."},
			{"name": "Donkey", "desc": "A sure-footed companion suited to hills and mountain paths."},
		]
		var m_idx: int = clampi(int(state.get("mount_idx", 0)), 0, mounts.size() - 1)
		grid.put_text(1, 6, "Mounts and Pets", CP437.WHITE, CP437.BLACK, left_area_w)
		for i in range(mounts.size()):
			var ry: int = 8 + i
			if ry >= max_content_y:
				break
			var is_sel: bool = (i == m_idx)
			grid.put_text(1, ry, str(mounts[i]["name"]), CP437.LCYAN if is_sel else CP437.LGRAY, CP437.BLACK, 20)
		var mbox_x: int = 24
		var mbox_w: int = clampi(map_x - mbox_x - 2, 22, 34)
		if mbox_x + mbox_w < map_x and 8 + 6 < rows - 4:
			_draw_double_box(grid, mbox_x, 8, mbox_w, 6, CP437.DGRAY, CP437.BLACK)
			var mlines: Array[String] = _wrap_lines(str(mounts[m_idx]["desc"]), mbox_w - 2)
			for i in range(mini(4, mlines.size())):
				grid.put_text(mbox_x + 1, 9 + i, mlines[i], CP437.YELLOW, CP437.BLACK, mbox_w - 2)
		_render_classic_world_map(grid, map_x, 3, map_w, map_h, wseed, -1, -1, false, true)

	# Bottom 4-row LGREEN-keyed footer matching 81-adventure-create-attributes.png
	if rows >= 6:
		var mid_col: int = clampi(int(round(float(cols) * 0.50)), 36, cols - 30)
		var right_col: int = clampi(int(round(float(cols) * 0.75)), mid_col + 18, cols - 22)
		var scroll_col: int = clampi(int(round(float(cols) * 0.25)), 18, mid_col - 10)
		var esc_col: int = clampi(int(round(float(cols) * 0.70)), mid_col + 12, cols - 12)

		_put_key_label(grid, mid_col, rows - 4, "e", ": Set First Name", right_col - 1)
		_put_key_label(grid, right_col, rows - 4, "c", ": Customize Name", cols)
		_put_key_label(grid, right_col, rows - 3, "r", ": Random Name", cols)
		_put_key_label(grid, 1, rows - 2, "Enter", ": Select (may reset occupation and beliefs)", right_col - 1)
		_put_key_label(grid, right_col, rows - 2, "g", ": Become %s, %s" % [race_name.to_lower(), opp_sym], cols)
		_put_key_label(grid, 1, rows - 1, "R", ": Randomize", scroll_col - 1)
		_put_key_label(grid, scroll_col, rows - 1, "829346", ": Scroll", mid_col - 1)
		_put_key_label(grid, mid_col, rows - 1, "y", ": Next", esc_col - 1)
		_put_key_label(grid, esc_col, rows - 1, "ESC", ": Back", cols)

