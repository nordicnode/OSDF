class_name MenuSystem
extends RefCounted

## Authoritative Classic Dwarf Fortress 0.47.05 Menu Stack, Keybindings & Per-Screen Hotkey System.
##
## Guarantees:
##   - Exact 31-entry classic DF 0.47.05 main-menu catalogue (exact keys, labels, case, order).
##   - Single source of truth for keybindings: renderer and input dispatcher both read the same
##     live bindings dictionary via get_screen_entries() / get_binding(). Rebinding updates the
##     displayed hotkey and stops the old key from working.
##   - Real menu stack: push/pop with Esc backing out one level at a time, and opening Options
##     ONLY when no menu/submenu is open (depth == 1).
##   - Classic list navigation: - / + (single step) and / / * (page step), plus Up/Down arrows.
##     NO PgUp/PgDn paging and NO universal typed search / letter-jump.
##   - Strictly case-sensitive hotkey dispatch everywhere (H vs h, N vs n, R vs r, D vs d).
##   - Unavailable entries are greyed in DGRAY with their hotkeys shown and do nothing when pressed.

const DEFAULT_PAGE_SIZE := 10

## Pinned dynamic Spacebar labels for pause/resume state.
const PAUSE_LABEL_WHEN_PAUSED := "Resume"
const PAUSE_LABEL_WHEN_UNPAUSED := "Pause"

## Authoritative default keybindings for the 31-entry main catalogue and shared controls.
const DEFAULT_KEYBINDINGS: Dictionary = {
	"main_announcements": "a",
	"main_building": "b",
	"main_reports": "r",
	"main_civs": "c",
	"main_designations": "d",
	"main_orders": "o",
	"main_look": "k",
	"main_jobs": "j",
	"main_military": "m",
	"main_squads": "s",
	"main_notes": "N",
	"main_burrows": "w",
	"main_hauling": "h",
	"main_stockpiles": "p",
	"main_zones": "i",
	"main_building_query": "q",
	"main_rooms": "R",
	"main_building_items": "t",
	"main_view_units": "v",
	"main_hotkeys": "H",
	"main_locations": "l",
	"main_nobles": "n",
	"main_status": "z",
	"main_arrange": "Tab",
	"main_help": "?",
	"main_options": "Esc",
	"main_movies": ";",
	"main_depot": "D",
	"main_pause": "Space",
	"main_one_step": ".",
	"main_units": "u",
	"menu_back": "Esc",
}

const USER_BINDINGS_PATH := "user://data/init/interface.txt"

## Ordered editable interface keybindings catalogue for the classic Key Bindings editor.
const KEYBINDING_CATALOGUE: Array[Dictionary] = [
	{"id": "main_announcements", "label": "View Announcements"},
	{"id": "main_building", "label": "Building"},
	{"id": "main_reports", "label": "Reports"},
	{"id": "main_civs", "label": "Civilizations/World Info"},
	{"id": "main_designations", "label": "Designations"},
	{"id": "main_orders", "label": "Set Order"},
	{"id": "main_look", "label": "Look"},
	{"id": "main_jobs", "label": "Job List"},
	{"id": "main_military", "label": "Military"},
	{"id": "main_squads", "label": "Squads"},
	{"id": "main_notes", "label": "Points/Routes/Notes"},
	{"id": "main_burrows", "label": "Make Burrows"},
	{"id": "main_hauling", "label": "Hauling"},
	{"id": "main_stockpiles", "label": "Stockpiles"},
	{"id": "main_zones", "label": "Zones"},
	{"id": "main_building_query", "label": "Set Building Tasks/Prefs"},
	{"id": "main_rooms", "label": "View Rooms/Buildings"},
	{"id": "main_building_items", "label": "View Items in Buildings"},
	{"id": "main_view_units", "label": "View Units"},
	{"id": "main_hotkeys", "label": "Hot Keys"},
	{"id": "main_locations", "label": "Locations and Occupations"},
	{"id": "main_nobles", "label": "Nobles and Administrators"},
	{"id": "main_status", "label": "Status"},
	{"id": "main_arrange", "label": "Move this menu/map"},
	{"id": "main_help", "label": "Help"},
	{"id": "main_options", "label": "Options"},
	{"id": "main_movies", "label": "Movies"},
	{"id": "main_depot", "label": "Depot Access"},
	{"id": "main_pause", "label": "Pause / Resume"},
	{"id": "main_one_step", "label": "One-Step"},
	{"id": "menu_back", "label": "Leave / Back"},
]

const SCREEN_META: Dictionary = {
	"main": {"fullscreen": false, "cursor": false, "has_list": false, "title": "Main"},
	"designate": {"fullscreen": false, "cursor": true, "has_list": false, "title": "Designations"},
	"designate_properties": {"fullscreen": false, "cursor": true, "has_list": false, "title": "Set Building/Item Property"},
	"build_root": {"fullscreen": false, "cursor": false, "has_list": true, "title": "Building"},
	"build_workshops": {"fullscreen": false, "cursor": false, "has_list": true, "title": "Workshops (3x3)"},
	"build_furnaces": {"fullscreen": false, "cursor": false, "has_list": true, "title": "Furnaces (3x3)"},
	"build_furniture": {"fullscreen": false, "cursor": false, "has_list": true, "title": "Furniture"},
	"build_constructions": {"fullscreen": false, "cursor": false, "has_list": true, "title": "Constructions"},
	"build_place": {"fullscreen": false, "cursor": true, "has_list": false, "title": "Place Building"},
	"stockpile": {"fullscreen": false, "cursor": true, "has_list": false, "title": "Stockpiles"},
	"stockpile_settings": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Stockpile Settings"},
	"notes": {"fullscreen": false, "cursor": true, "has_list": false, "title": "Points/Routes/Notes"},
	"notes_routes": {"fullscreen": false, "cursor": true, "has_list": true, "title": "Patrol Routes"},
	"notes_route_edit": {"fullscreen": false, "cursor": true, "has_list": true, "title": "Edit Route"},
	"look": {"fullscreen": false, "cursor": true, "has_list": false, "title": "Look Around"},
	"view_units": {"fullscreen": false, "cursor": true, "has_list": true, "title": "View Units"},
	"building_query": {"fullscreen": false, "cursor": true, "has_list": false, "title": "Set Building Tasks/Prefs"},
	"building_items": {"fullscreen": false, "cursor": true, "has_list": true, "title": "View Items in Buildings"},
	"units": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Units List"},
	"unit_detail": {"fullscreen": true, "cursor": false, "has_list": false, "title": "Unit Detail"},
	"unit_thoughts": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Thoughts and Preferences"},
	"jobs": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Job List"},
	"manager_orders": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Work Orders"},
	"orders": {"fullscreen": false, "cursor": false, "has_list": false, "title": "Set Order"},
	"orders_forbid": {"fullscreen": false, "cursor": false, "has_list": false, "title": "Forbid Orders"},
	"reports": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Reports"},
	"reports_detail": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Report Detail"},
	"hotkeys": {"fullscreen": false, "cursor": false, "has_list": true, "title": "Hot Keys"},
	"status": {"fullscreen": true, "cursor": false, "has_list": false, "title": "Status"},
	"announcements": {"fullscreen": true, "cursor": false, "has_list": true, "title": "View Announcements"},
	"legends": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Civilizations/World Info"},
	"military": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Military"},
	"squads": {"fullscreen": false, "cursor": false, "has_list": true, "title": "Squads"},
	"burrows": {"fullscreen": false, "cursor": false, "has_list": true, "title": "Define Burrows"},
	"hauling": {"fullscreen": false, "cursor": false, "has_list": false, "title": "Hauling", "unbuilt": true},
	"zones": {"fullscreen": false, "cursor": true, "has_list": false, "title": "Zones"},
	"rooms": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Building List"},
	"locations": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Locations and Occupations"},
	"nobles": {"fullscreen": true, "cursor": false, "has_list": false, "title": "Nobles and Administrators", "unbuilt": true},
	"options": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Options"},
	"options_music": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Music and Sound"},
	"options_keybindings": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Key Bindings"},
	"options_abandon_confirm": {"fullscreen": true, "cursor": false, "has_list": false, "title": "Abandon the Fortress to Ruin"},
	"options_retire_confirm": {"fullscreen": true, "cursor": false, "has_list": false, "title": "Retire the Fortress (for the time being)"},
	"options_export_image": {"fullscreen": false, "cursor": true, "has_list": false, "title": "Export Local Image"},
	"movies": {"fullscreen": true, "cursor": false, "has_list": false, "title": "Movies"},
	"depot_access": {"fullscreen": true, "cursor": false, "has_list": false, "title": "Depot Access"},
	"embark": {"fullscreen": true, "cursor": false, "has_list": true, "title": "New Embark"},
	"help": {"fullscreen": true, "cursor": false, "has_list": true, "title": "Help"},
	"glyphs": {"fullscreen": true, "cursor": false, "has_list": false, "title": "CP437 Atlas"},
	"palette": {"fullscreen": true, "cursor": false, "has_list": false, "title": "Palette Audit"},
}

var stack: Array[Dictionary] = []
var bindings: Dictionary = {}


func _init() -> void:
	reset_bindings()
	reset_to_main()


func reset_bindings() -> void:
	bindings = DEFAULT_KEYBINDINGS.duplicate()


func reset_single_binding(binding_id: String) -> void:
	if DEFAULT_KEYBINDINGS.has(binding_id):
		bindings[binding_id] = str(DEFAULT_KEYBINDINGS[binding_id])


func get_binding(binding_id: String, fallback: String = "") -> String:
	if bindings.has(binding_id):
		return str(bindings[binding_id])
	if DEFAULT_KEYBINDINGS.has(binding_id):
		return str(DEFAULT_KEYBINDINGS[binding_id])
	return fallback


func rebind(binding_id: String, new_key: String) -> void:
	if new_key.is_empty():
		return
	bindings[binding_id] = new_key



func save_bindings_to_disk(path: String = USER_BINDINGS_PATH) -> bool:
	var dir_path: String = path.get_base_dir()
	if not dir_path.is_empty() and not DirAccess.dir_exists_absolute(dir_path):
		DirAccess.make_dir_recursive_absolute(dir_path)
	var lines: PackedStringArray = []
	for item in KEYBINDING_CATALOGUE:
		var bid: String = str(item["id"])
		var bkey: String = get_binding(bid, "")
		if not bkey.is_empty():
			lines.append("[BIND:%s:%s]" % [bid, bkey])
	var f: FileAccess = FileAccess.open(path, FileAccess.WRITE)
	if f == null:
		return false
	f.store_string("\n".join(lines) + "\n")
	f.flush()
	f.close()
	return true



func load_bindings_from_disk(path: String = USER_BINDINGS_PATH) -> bool:
	if not FileAccess.file_exists(path):
		return false
	var f: FileAccess = FileAccess.open(path, FileAccess.READ)
	if f == null:
		return false
	var raw: String = f.get_as_text()
	f.close()
	var lines: PackedStringArray = raw.replace("\r\n", "\n").replace("\r", "\n").split("\n")
	for line in lines:
		var trimmed: String = line.strip_edges()
		if trimmed.begins_with("[BIND:") and trimmed.ends_with("]"):
			var inner: String = trimmed.substr(6, trimmed.length() - 7)
			var sep: int = inner.find(":")
			if sep > 0:
				var bid: String = inner.substr(0, sep)
				var bkey: String = inner.substr(sep + 1)
				if DEFAULT_KEYBINDINGS.has(bid) and not bkey.is_empty():
					bindings[bid] = bkey
	return true


static func resolve_binding(ui: Dictionary, binding_id: String, fallback: String = "") -> String:
	var m_obj: Variant = ui.get("menu", null)
	if m_obj is MenuSystem:
		return (m_obj as MenuSystem).get_binding(binding_id, fallback)
	if DEFAULT_KEYBINDINGS.has(binding_id):
		return str(DEFAULT_KEYBINDINGS[binding_id])
	return fallback


func reset_to_main() -> void:
	stack.clear()
	stack.append(_make_frame("main", {}))


func _make_frame(screen_id: String, data: Dictionary) -> Dictionary:
	var meta: Dictionary = SCREEN_META.get(screen_id, SCREEN_META["main"])
	return {
		"id": screen_id,
		"fullscreen": bool(meta.get("fullscreen", false)),
		"cursor": bool(meta.get("cursor", false)),
		"has_list": bool(meta.get("has_list", false)),
		"unbuilt": bool(meta.get("unbuilt", false)),
		"title": str(meta.get("title", screen_id)),
		"list_index": int(data.get("list_index", 0)),
		"scroll_offset": int(data.get("scroll_offset", 0)),
		"page_size": DEFAULT_PAGE_SIZE,
		"data": data.duplicate(true),
	}


func push(screen_id: String, data: Dictionary = {}) -> Dictionary:
	var frame: Dictionary = _make_frame(screen_id, data)
	stack.append(frame)
	return frame


func pop() -> bool:
	if stack.size() <= 1:
		return false
	stack.pop_back()
	return true


func depth() -> int:
	return stack.size()


func top() -> Dictionary:
	if stack.is_empty():
		reset_to_main()
	return stack[stack.size() - 1]


func current_id() -> String:
	return str(top()["id"])


func is_fullscreen() -> bool:
	return bool(top().get("fullscreen", false))


func is_cursor_active() -> bool:
	return bool(top().get("cursor", false))


func has_list() -> bool:
	return bool(top().get("has_list", false))


func get_stack_ids() -> Array[String]:
	var ids: Array[String] = []
	for f in stack:
		ids.append(str(f["id"]))
	return ids


## Decodes classic DF 0.47.05 list navigation keys ONLY:
##   - / KP_SUBTRACT : single step up (-1)
##   + / = / KP_ADD  : single step down (+1)
##   / / KP_DIVIDE   : page up (-page_size)
##   * / KP_MULTIPLY : page down (+page_size)
##   Up / Down arrows (when allow_arrows is true): single step up / down
## Explicitly does NOT bind PgUp or PgDn.
static func decode_list_nav(kc: int, hk: String, allow_arrows: bool = true) -> Dictionary:
	# Prompt 8.3 sole owner ListNavigation; PgUp/PgDn inert interim 0 screens.
	if not allow_arrows and (kc == KEY_UP or kc == KEY_DOWN or kc == KEY_KP_8 or kc == KEY_KP_2):
		return {}
	var nav: Dictionary = ListNavigation.decode(kc, hk, false)
	if nav.is_empty(): return {}
	return {"dir": int(nav["dir"]), "page": bool(nav["page"])}


## Advances a frame's list_index and adjusts its scroll_offset window.
static func step_list(frame: Dictionary, dir: int, is_page: bool, item_count: int, visible_rows: int = DEFAULT_PAGE_SIZE) -> bool:
	if item_count <= 0:
		frame["list_index"] = 0
		frame["scroll_offset"] = 0
		return false
	var vis: int = maxi(1, visible_rows)
	var page: int = ListNavigation.page_size(ListNavigation.family_for(str(frame.get("id",""))), vis) # 8.3 formula max(1,visible-reserve)
	var step: int = (page if is_page else 1) * (1 if dir >= 0 else -1)
	var old_idx: int = clampi(int(frame.get("list_index", 0)), 0, item_count - 1)
	var old_off: int = int(frame.get("scroll_offset", 0))
	var new_idx: int = clampi(old_idx + step, 0, item_count - 1)
	frame["list_index"] = new_idx
	clamp_list(frame, item_count, vis)
	return (int(frame["list_index"]) != old_idx) or (int(frame["scroll_offset"]) != old_off)


## Clamps list_index and scroll_offset to live item_count and visible_rows each frame.
static func clamp_list(frame: Dictionary, item_count: int, visible_rows: int) -> void:
	var vis: int = maxi(1, visible_rows)
	frame["page_size"] = vis
	if item_count <= 0:
		frame["list_index"] = 0
		frame["scroll_offset"] = 0
		return
	var idx: int = clampi(int(frame.get("list_index", 0)), 0, item_count - 1)
	var off: int = int(frame.get("scroll_offset", 0))
	if idx < off:
		off = idx
	elif idx >= off + vis:
		off = idx - vis + 1
	off = clampi(off, 0, maxi(0, item_count - vis))
	frame["list_index"] = idx
	frame["scroll_offset"] = off


## Helper to build a menu entry dictionary.
static func _entry(
	key: String,
	label: String,
	action: String,
	available: bool = true,
	short_reason: String = "",
	full_reason: String = "",
	selected: bool = false
) -> Dictionary:
	return {
		"key": key,
		"label": label,
		"action": action,
		"available": available,
		"short_reason": short_reason,
		"reason": full_reason if not full_reason.is_empty() else short_reason,
		"selected": selected,
	}


## Strictly case-sensitive exact hotkey lookup in a screen's entry table.
static func find_entry_by_key(entries: Array[Dictionary], hk: String) -> Dictionary:
	if hk.is_empty():
		return {}
	for e in entries:
		if str(e.get("key", "")) == hk:
			return e
	return {}


## Computes the authoritative per-screen hotkey table against LIVE Simulation & UI state.
static func get_screen_entries(screen_id: String, sim: Simulation, ui: Dictionary) -> Array[Dictionary]:
	var entries: Array[Dictionary] = []
	var sub_tool: String = str(ui.get("sub_tool", ""))
	var cx: int = int(ui.get("cursor_x", 0))
	var cy: int = int(ui.get("cursor_y", 0))
	var cz: int = sim.camera.z if (sim != null and sim.camera != null) else int(ui.get("current_z", 0))
	var back_key: String = resolve_binding(ui, "menu_back", "Esc")

	match screen_id:
		"main":
			# Exact 31-entry classic Dwarf Fortress 0.47.05 main-menu catalogue:
			# exact keys (from live keybinding data), exact labels, case, and order.
			var paused: bool = bool(ui.get("paused", false))
			var pause_label: String = PAUSE_LABEL_WHEN_PAUSED if paused else PAUSE_LABEL_WHEN_UNPAUSED
			entries.append(_entry(resolve_binding(ui, "main_announcements", "a"), "View Announcements", "push_announcements"))
			entries.append(_entry(resolve_binding(ui, "main_building", "b"), "Building", "push_build_root"))
			entries.append(_entry(resolve_binding(ui, "main_reports", "r"), "Reports", "push_reports"))
			entries.append(_entry(resolve_binding(ui, "main_civs", "c"), "Civilizations/World Info", "push_legends"))
			entries.append(_entry(resolve_binding(ui, "main_designations", "d"), "Designations", "push_designate"))
			entries.append(_entry(resolve_binding(ui, "main_orders", "o"), "Set Order", "push_orders"))
			entries.append(_entry(resolve_binding(ui, "main_units", "u"), "Unit List", "push_units"))
			entries.append(_entry(resolve_binding(ui, "main_jobs", "j"), "Job List", "push_jobs"))
			entries.append(_entry(resolve_binding(ui, "main_military", "m"), "Military", "push_military"))
			entries.append(_entry(resolve_binding(ui, "main_squads", "s"), "Squads", "push_squads"))
			entries.append(_entry(resolve_binding(ui, "main_notes", "N"), "Points/Routes/Notes", "push_notes"))
			entries.append(_entry(resolve_binding(ui, "main_burrows", "w"), "Make Burrows", "push_burrows"))
			entries.append(_entry(resolve_binding(ui, "main_hauling", "h"), "Hauling", "push_hauling"))
			entries.append(_entry(resolve_binding(ui, "main_stockpiles", "p"), "Stockpiles", "push_stockpile"))
			entries.append(_entry(resolve_binding(ui, "main_zones", "i"), "Zones", "push_zones"))
			entries.append(_entry(resolve_binding(ui, "main_building_query", "q"), "Set Building Tasks/Prefs", "push_building_query"))
			entries.append(_entry(resolve_binding(ui, "main_rooms", "R"), "View Rooms/Buildings", "push_rooms"))
			entries.append(_entry(resolve_binding(ui, "main_building_items", "t"), "View Items in Buildings", "push_building_items"))
			entries.append(_entry(resolve_binding(ui, "main_view_units", "v"), "View Units", "push_view_units"))
			entries.append(_entry(resolve_binding(ui, "main_hotkeys", "H"), "Hot Keys", "push_hotkeys"))
			entries.append(_entry(resolve_binding(ui, "main_locations", "l"), "Locations and Occupations", "push_locations"))
			entries.append(_entry(resolve_binding(ui, "main_nobles", "n"), "Nobles and Administrators", "push_nobles"))
			entries.append(_entry(resolve_binding(ui, "main_status", "z"), "Status", "push_status"))
			entries.append(_entry(resolve_binding(ui, "main_look", "k"), "Look", "push_look"))
			entries.append(_entry(resolve_binding(ui, "main_arrange", "Tab"), "Move this menu/map", "cycle_arrangement"))
			entries.append(_entry(resolve_binding(ui, "main_help", "?"), "Help", "push_help"))
			entries.append(_entry(resolve_binding(ui, "main_options", "Esc"), "Options", "push_options"))
			entries.append(_entry(resolve_binding(ui, "main_movies", ";"), "Movies", "push_movies"))
			entries.append(_entry(resolve_binding(ui, "main_depot", "D"), "Depot Access", "push_depot_access"))
			entries.append(_entry(resolve_binding(ui, "main_pause", "Space"), pause_label, "toggle_pause"))
			if paused:
				entries.append(_entry(resolve_binding(ui, "main_one_step", "."), "One-Step", "one_step"))

		"designate":
			entries.append(_entry("d", "Mine", "tool_mine", true, "", "", sub_tool == "mine"))
			entries.append(_entry("h", "Channel", "tool_channel", true, "", "", sub_tool == "channel"))
			entries.append(_entry("u", "Up Stair", "tool_up_stair", true, "", "", sub_tool == "up_stair"))
			entries.append(_entry("j", "Down Stair", "tool_down_stair", true, "", "", sub_tool == "down_stair"))
			entries.append(_entry("i", "U/D Stair", "tool_ud_stair", true, "", "", sub_tool == "ud_stair"))
			entries.append(_entry("r", "Up Ramp", "tool_up_ramp", true, "", "", sub_tool == "up_ramp"))
			entries.append(_entry("z", "Remove Up Stairs/Ramps", "tool_remove_stairs", true, "", "", sub_tool == "remove_stairs"))
			entries.append(_entry("n", "Remove Construction", "tool_remove_construction", true, "", "", sub_tool == "remove_construction"))
			entries.append(_entry("t", "Chop Down Trees", "tool_chop", true, "", "", sub_tool == "chop"))
			entries.append(_entry("s", "Smooth Stone", "tool_smooth", true, "", "", sub_tool == "smooth"))
			entries.append(_entry("e", "Engrave Stone", "tool_engrave", true, "", "", sub_tool == "engrave"))
			entries.append(_entry("F", "Carve Fortifications", "tool_fortify", true, "", "", sub_tool == "fortify"))
			entries.append(_entry("x", "Remove Designation", "tool_clear", true, "", "", sub_tool == "clear"))
			entries.append(_entry("b", "Set Building/Item Property", "push_designate_properties"))
			entries.append(_entry("M", "Toggle Standard/Marking", "tool_toggle_marking", true, "", "", sub_tool == "toggle_marking"))
			entries.append(_entry("m", "Standard/Marker Only", "toggle_desig_marker"))
			entries.append(_entry("p", "Gather Plants", "tool_gather_plants", true, "", "", sub_tool == "gather_plants")) # DESIGNATE_PLANTS p; priority is -/+
			entries.append(_entry(back_key, "Done", "menu_back"))

		"designate_properties":
			var prop_tool: String = str(ui.get("desig_prop_tool", "reclaim"))
			entries.append(_entry("c", "Reclaim Items/Buildings", "prop_reclaim", true, "", "", prop_tool == "reclaim"))
			entries.append(_entry("f", "Forbid Items/Buildings", "prop_forbid", true, "", "", prop_tool == "forbid"))
			entries.append(_entry("m", "Melt Items", "prop_melt", true, "", "", prop_tool == "melt"))
			entries.append(_entry("M", "Remove Melt", "prop_unmelt", true, "", "", prop_tool == "unmelt"))
			entries.append(_entry("d", "Dump Items", "prop_dump", true, "", "", prop_tool == "dump"))
			entries.append(_entry("D", "Remove Dump", "prop_undump", true, "", "", prop_tool == "undump"))
			entries.append(_entry("h", "Hide Items/Buildings", "prop_hide", true, "", "", prop_tool == "hide"))
			entries.append(_entry("H", "Unhide Items/Buildings", "prop_unhide", true, "", "", prop_tool == "unhide"))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"build_root":
			entries.append(_entry("w", "Workshops (3x3)", "push_build_workshops"))
			entries.append(_entry("e", "Furnaces (3x3)", "push_build_furnaces"))
			entries.append(_entry("b", "Furniture", "push_build_furniture"))
			entries.append(_entry("D", "Trade Depot (5x5)", "build_pick_depot"))
			entries.append(_entry("C", "Constructions", "push_build_constructions"))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"build_workshops":
			for e in GlyphTable.BUILD_WORKSHOPS:
				entries.append(_entry(str(e["key"]), str(e["label"]), "build_ws_%s" % str(e["id"])))
			entries.append(_entry(back_key, "Back", "menu_back"))

		"build_furnaces":
			for e in GlyphTable.BUILD_FURNACES:
				entries.append(_entry(str(e["key"]), str(e["label"]), "build_ws_%s" % str(e["id"])))
			entries.append(_entry(back_key, "Back", "menu_back"))

		"build_furniture":
			for e in GlyphTable.BUILD_FURNITURE:
				entries.append(_entry(str(e["key"]), str(e["label"]), "build_furn_%s" % str(e["id"])))
			entries.append(_entry(back_key, "Back", "menu_back"))

		"build_constructions":
			for e in GlyphTable.BUILD_CONSTRUCTIONS:
				entries.append(_entry(str(e["key"]), str(e["label"]), "build_const_%s" % str(e["id"])))
			entries.append(_entry(back_key, "Back", "menu_back"))

		"build_place":
			entries.append(_entry(back_key, "Back", "menu_back"))

		"stockpile":
			var has_sp_kind: bool = sub_tool in ["sp_food", "sp_stone", "sp_wood", "sp_ore"]
			entries.append(_entry("f", "Food", "tool_sp_food", true, "", "", sub_tool == "sp_food"))
			entries.append(_entry("s", "Stone", "tool_sp_stone", true, "", "", sub_tool == "sp_stone"))
			entries.append(_entry("w", "Wood", "tool_sp_wood", true, "", "", sub_tool == "sp_wood"))
			entries.append(_entry("o", "Ore", "tool_sp_ore", true, "", "", sub_tool == "sp_ore"))
			entries.append(_entry("t", "Custom Settings", "push_stockpile_settings"))
			entries.append(_entry("x", "Remove Stockpile", "tool_sp_none", true, "", "", sub_tool == "sp_none"))
			entries.append(_entry("n", "Rename Stockpile", "stockpile_rename", has_sp_kind))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"stockpile_settings":
			entries.append(_entry(back_key, "Leave", "menu_back"))

		"notes":
			var has_note: bool = (sim != null and sim.has_note_at(cx, cy, cz))
			var part: String = str(ui.get("note_edit_part", "symbol"))
			var r_cnt: int = sim.patrol_routes.size() if sim != null else 0
			entries.append(_entry("p", "Place Note", "notes_place", not has_note))
			entries.append(_entry("d", "Delete Note", "notes_delete", has_note))
			entries.append(_entry("n", "Edit Name", "notes_edit_name", has_note))
			entries.append(_entry("t", "Edit Text", "notes_edit_text", has_note))
			entries.append(_entry("c", "Cycle (%s)" % NotesRoutes.part_label(part), "notes_cycle_part"))
			entries.append(_entry("s", "Adopt Symbol", "notes_adopt_symbol", has_note))
			entries.append(_entry("r", "Routes (%d)" % r_cnt, "push_notes_routes"))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"notes_routes":
			var r_count: int = sim.patrol_routes.size() if sim != null else 0
			var has_routes: bool = r_count > 0
			var r_idx: int = clampi(int(ui.get("route_index", 0)), 0, maxi(0, r_count - 1))
			var has_wps: bool = false
			if has_routes:
				var wps: Array = sim.patrol_routes[r_idx].get("waypoints", [])
				has_wps = not wps.is_empty()
			entries.append(_entry("a", "Add Route", "routes_add"))
			entries.append(_entry("e", "Edit Waypoints", "push_notes_route_edit", has_routes))
			entries.append(_entry("d", "Delete Route", "routes_delete", has_routes))
			entries.append(_entry("n", "Name Route", "routes_rename", has_routes))
			entries.append(_entry("c", "Center Waypoint", "routes_center", has_wps))
			entries.append(_entry("p", "Notes", "menu_back"))
			entries.append(_entry(back_key, "Back", "menu_back"))

		"notes_route_edit":
			var rc2: int = sim.patrol_routes.size() if sim != null else 0
			var wp_count: int = 0
			if rc2 > 0:
				var ri2: int = clampi(int(ui.get("route_index", 0)), 0, rc2 - 1)
				wp_count = (sim.patrol_routes[ri2].get("waypoints", []) as Array).size()
			entries.append(_entry("a", "Add Waypoint", "route_edit_add"))
			entries.append(_entry("d", "Delete Waypoint", "route_edit_del", wp_count > 0))
			entries.append(_entry("c", "Center Waypoint", "route_edit_center", wp_count > 0))
			entries.append(_entry("p", "Done Editing", "menu_back"))
			entries.append(_entry(back_key, "Back", "menu_back"))

		"look":
			var has_unit_here: bool = false
			if sim != null and sim.world != null and sim.world.is_revealed(cx, cy, cz):
				has_unit_here = not sim.world.get_creatures_at(cx, cy, cz).is_empty()
			entries.append(_entry("F", "Follow Unit", "follow_look_unit", has_unit_here))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"view_units":
			var has_unit_v: bool = false
			var is_dwarf_v: bool = false
			if sim != null and sim.world != null and sim.world.is_revealed(cx, cy, cz):
				var cids_v: Array = sim.world.get_creatures_at(cx, cy, cz)
				has_unit_v = not cids_v.is_empty()
				if has_unit_v:
					var uid_v: int = int(cids_v[clampi(int(ui.get("list_index", 0)), 0, cids_v.size() - 1)])
					var cv: Dictionary = sim.get_creature_by_id(uid_v)
					is_dwarf_v = (str(cv.get("species", "")) == "dwarf")
			entries.append(_entry("g", "Gen", "view_unit_tab_g"))
			entries.append(_entry("i", "Inv", "view_unit_tab_i"))
			entries.append(_entry("p", "Prf", "view_unit_tab_p"))
			entries.append(_entry("w", "Wnd", "view_unit_tab_w"))
			entries.append(_entry("z", "St", "view_unit_open_status", has_unit_v))
			entries.append(_entry("l", "Labor Preferences", "view_unit_tab_p", has_unit_v))
			entries.append(_entry("v", "Next", "view_unit_next", has_unit_v))
			entries.append(_entry("f", "Follow Unit", "follow_view_unit", has_unit_v))
			entries.append(_entry("n", "Nickname" if is_dwarf_v else "Name Animal", "view_unit_nickname", has_unit_v))
			entries.append(_entry("u", "Unit List", "push_units"))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"building_query":
			var has_bld_q: bool = false
			var ws_type_q: String = ""
			var ws_tasks_q: int = 0
			if sim != null and sim.world != null and sim.world.is_revealed(cx, cy, cz):
				has_bld_q = (not sim.world.get_buildings_at(cx, cy, cz).is_empty()) or (not FortressRenderer._wagon_visual_at(sim, cx, cy, cz).is_empty())
				var bids_q: Array = sim.world.get_buildings_at(cx, cy, cz)
				if not bids_q.is_empty():
					var bld_q: Dictionary = sim.get_building_by_id(int(bids_q[0]))
					if str(bld_q.get("kind", "")) == "workshop":
						ws_type_q = str(bld_q.get("workshop_type", ""))
						for j_q in sim.get_active_jobs():
							if int(j_q.get("building_id", -2)) == int(bld_q.get("id", -1)):
								ws_tasks_q += 1
			# M1 Lane 5: workshop task keys drawn by the q panel are live.
			# a queues the workshop's M1 job (PARTIAL: genuine opens a
			# task list; carpenter A queues Make Barrel).
			var ws_label_q: String = {"carpenter": "Add Task: Make Bed",
				"mason": "Add Task: Make Blocks", "still": "Add Task: Brew Drink",
				"kitchen": "Add Task: Prepare Meal"}.get(ws_type_q, "Add new task")
			entries.append(_entry("a", ws_label_q, "workshop_queue_primary", ws_type_q != ""))
			if ws_type_q == "carpenter":
				entries.append(_entry("A", "Add Task: Make Barrel", "workshop_queue_secondary", true))
			entries.append(_entry("c", "Cancel task", "workshop_cancel_task", ws_tasks_q > 0))
			entries.append(_entry("r", "Repeat", "workshop_toggle_repeat", ws_tasks_q > 0))
			entries.append(_entry("s", "Suspend", "workshop_toggle_suspend", ws_tasks_q > 0))
			entries.append(_entry("n", "Name Building", "building_rename_at_cursor", has_bld_q))
			entries.append(_entry("x", "Remove Building", "building_remove_at_cursor", has_bld_q))
			entries.append(_entry("t", "View Items in Buildings", "push_building_items", has_bld_q))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"building_items":
			entries.append(_entry("f", "Forbid", "building_item_forbid"))
			entries.append(_entry("d", "Dump", "building_item_dump"))
			entries.append(_entry("m", "Melt", "building_item_melt"))
			entries.append(_entry("h", "Hide", "building_item_hide"))
			entries.append(_entry("x", "Remove Building", "building_remove_at_cursor"))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"orders":
			entries.append(_entry("x", "Announce job cancellations", "cycle_job_cancel_filter"))
			entries.append(_entry("c", "Job Cancellation Announcements", "cycle_job_cancel_filter"))
			entries.append(_entry("F", "Forbid", "push_orders_forbid"))
			entries.append(_entry("v", "VARIED_GROUND_TILES", "toggle_varied_ground"))
			entries.append(_entry("f", "Show Flow Amounts", "toggle_flow_amounts"))
			entries.append(_entry("b", "Embark Biome", "push_embark"))
			entries.append(_entry("1", "Temperate Grassland", "embark_biome_0"))
			entries.append(_entry("2", "Temperate Dense Forest", "embark_biome_1"))
			entries.append(_entry("3", "Arid Desert", "embark_biome_2"))
			entries.append(_entry("4", "Frozen Tundra", "embark_biome_3"))
			entries.append(_entry(back_key, "Back", "menu_back"))

		"orders_forbid":
			entries.append(_entry(back_key, "Back", "menu_back"))

		"units":
			var vis_u: Array[Dictionary] = []
			if sim != null and sim.world != null:
				for c in sim.creatures:
					if sim.world.is_revealed(int(c["x"]), int(c["y"]), int(c["z"])):
						vis_u.append(c)
			var has_u: bool = not vis_u.is_empty()
			var sel_is_dwarf: bool = false
			if has_u:
				var sel_u: Dictionary = vis_u[clampi(int(ui.get("list_index", 0)), 0, vis_u.size() - 1)]
				sel_is_dwarf = (str(sel_u.get("species", "")) == "dwarf")
			entries.append(_entry("v", "View Unit", "units_view_selected", has_u))
			entries.append(_entry("z", "Go to Unit", "units_zoom_selected", has_u))
			entries.append(_entry("b", "Go to Bld", "units_go_building", has_u))
			entries.append(_entry("m", "Manager", "push_manager_orders", has_u))
			entries.append(_entry("x", "Remove Worker", "units_remove_worker", has_u))
			entries.append(_entry("r", "Set Job Repeat", "units_toggle_repeat", has_u))
			entries.append(_entry("j", "View Job", "units_view_job", has_u))
			entries.append(_entry("s", "Suspend Job", "units_toggle_suspend", has_u))
			entries.append(_entry("c", "Cancel Job", "units_cancel_job", has_u))
			entries.append(_entry(back_key, "Leave", "menu_back"))

		"jobs":
			# Prompt 17.1 shared key set identical to unit list (ref 26);
			# invented a/n work-order keys removed. Inert rows handled
			# in main via ListSharedKeys availability, never fall through.
			entries.append(_entry("v", "View Unit", "jobs_view_unit"))
			entries.append(_entry("z", "Go to Unit", "jobs_zoom_unit"))
			entries.append(_entry("b", "Go to Bld", "jobs_go_building"))
			entries.append(_entry("m", "Manager", "push_manager_orders"))
			entries.append(_entry("x", "Remove Worker", "jobs_remove_worker"))
			entries.append(_entry("r", "Set Job Repeat", "jobs_toggle_repeat"))
			entries.append(_entry("j", "View Job", "jobs_view_job"))
			entries.append(_entry("s", "Suspend Job", "jobs_toggle_suspend"))
			entries.append(_entry("c", "Cancel Job", "jobs_cancel_selected"))
			entries.append(_entry(back_key, "Leave", "menu_back"))

		"manager_orders":
			var wo_cnt2: int = sim.work_orders.size() if sim != null else 0
			entries.append(_entry("q", "New Order", "work_order_add"))
			entries.append(_entry("r", "Remove", "work_order_remove", wo_cnt2 > 0))
			entries.append(_entry("p", "Increase priority", "work_order_inc_prio", wo_cnt2 > 0))
			entries.append(_entry("t", "Max priority", "work_order_max_prio", wo_cnt2 > 0))
			entries.append(_entry(back_key, "Leave", "menu_back"))

		"hotkeys":
			var sel_hk: int = clampi(int(ui.get("hotkey_index", 0)), 0, CameraState.BOOKMARK_COUNT - 1)
			var is_set: bool = false
			if sim != null and sim.camera != null:
				var bm: Dictionary = sim.camera.get_bookmark(sel_hk)
				is_set = bool(bm.get("is_set", false))
			entries.append(_entry("c", "Clear", "hotkey_clear_selected", is_set))
			entries.append(_entry("n", "Change Name", "hotkey_rename_selected"))
			entries.append(_entry("z", "Zoom Here", "hotkey_save_selected"))
			entries.append(_entry(back_key, "Back", "menu_back"))

		"status":
			if str(ui.get("status_subscreen", "")).is_empty():
				entries.append(_entry("f", "Rename Fortress", "status_rename_fortress"))
				entries.append(_entry("g", "Rename Group", "status_rename_group"))
				entries.append(_entry("w", "Rename World", "status_rename_world"))
			entries.append(_entry(back_key, "Leave", "menu_back"))

		"military":
			var sq_cnt: int = sim.squads.size() if sim != null else 0
			var un_cnt: int = sim.uniforms.size() if sim != null else 0
			entries.append(_entry("p", "Positions", "military_tab_positions"))
			entries.append(_entry("a", "Alerts", "military_tab_alerts"))
			entries.append(_entry("e", "Equip", "military_tab_equip"))
			entries.append(_entry("c", "Create squad", "squad_add"))
			entries.append(_entry("n", "Rename Squad", "squad_rename", sq_cnt > 0))
			entries.append(_entry("d", "Disband squad", "squad_disband", sq_cnt > 0))
			entries.append(_entry("a", "Assign candidate", "squad_assign_candidate", sq_cnt > 0))
			entries.append(_entry("r", "Remove member", "squad_remove_member", sq_cnt > 0))
			entries.append(_entry("u", "Add Uniform", "uniform_add"))
			entries.append(_entry("U", "Rename Uniform", "uniform_rename", un_cnt > 0))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"squads":
			var sq_cnt2: int = sim.squads.size() if sim != null else 0
			entries.append(_entry("m", "Military screen", "push_military"))
			entries.append(_entry("a", "Add Squad", "squad_add"))
			entries.append(_entry("n", "Rename Squad", "squad_rename", sq_cnt2 > 0))
			entries.append(_entry("d", "Disband squad", "squad_disband", sq_cnt2 > 0))
			entries.append(_entry("e", "Assign candidate", "squad_assign_candidate", sq_cnt2 > 0))
			entries.append(_entry("r", "Remove member", "squad_remove_member", sq_cnt2 > 0))
			var paused_sq: bool = bool(ui.get("paused", false))
			entries.append(_entry(resolve_binding(ui, "main_pause", "Space"), PAUSE_LABEL_WHEN_PAUSED if paused_sq else PAUSE_LABEL_WHEN_UNPAUSED, "toggle_pause"))
			if paused_sq:
				entries.append(_entry(resolve_binding(ui, "main_one_step", "."), "One-Step", "one_step"))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"burrows":
			var b_cnt: int = sim.burrows.size() if sim != null else 0
			entries.append(_entry("a", "Add Burrow", "burrow_add"))
			entries.append(_entry("n", "Rename Burrow", "burrow_rename", b_cnt > 0))
			entries.append(_entry(back_key, "Leave", "menu_back"))

		"zones":
			var z_cnt: int = sim.zones.size() if sim != null else 0
			entries.append(_entry("a", "Add Zone", "zone_add"))
			entries.append(_entry("n", "Rename Zone", "zone_rename", z_cnt > 0))
			entries.append(_entry(back_key, "Leave", "menu_back"))

		"locations":
			var l_cnt: int = sim.locations.size() if sim != null else 0
			entries.append(_entry("a", "Add Location", "location_add"))
			entries.append(_entry("n", "Rename Location", "location_rename", l_cnt > 0))
			entries.append(_entry(back_key, "Leave", "menu_back"))

		"options":
			# Genuine 0.47.05 Esc menu, wave-v3b census 2026-12-22: exactly
			# 7 entries peacetime, 6 in siege (retire replaced by succumb,
			# Music and Sound greyed). No invented save/music rows here.
			var has_fort: bool = bool(ui.get("has_active_fortress", sim != null and sim.world != null))
			var besieged: bool = bool(ui.get("siege", false)) or bool(ui.get("invasion", false))
			entries.append(_entry(back_key, "Return to Game", "options_continue_playing"))
			entries.append(_entry("S", "Save Game", "options_save_and_title", has_fort, "No active fortress", "No active fortress to save."))
			entries.append(_entry("k", "Key Bindings", "options_open_keybindings"))
			entries.append(_entry("e", "Export Local Image", "options_open_export_image", has_fort, "No active fortress", "Unavailable: no active fortress map to export."))
			entries.append(_entry("m", "Music and Sound", "options_open_music", not besieged, "Siege", ""))
			if besieged:
				entries.append(_entry("x", "Succumb to the Invasion", "options_open_abandon", has_fort))
			else:
				entries.append(_entry("r", "Retire the Fortress (for the time being)", "options_open_retire", has_fort, "No active fortress", "Unavailable: no active fortress to retire."))
				entries.append(_entry("a", "Abandon the Fortress to Ruin", "options_open_abandon", has_fort, "No active fortress", "Unavailable: no active fortress to abandon."))

		"options_music":
			# Submenu strings unverified vs genuine (PARTIAL); controls
			# preserved here so the Esc menu itself stays exact.
			var music_on: bool = bool(ui.get("music_enabled", true))
			var music_vol: int = clampi(int(ui.get("music_volume", 255)), 0, 255)
			entries.append(_entry("m", "Music: %s" % ("ON" if music_on else "OFF"), "options_toggle_music"))
			entries.append(_entry("v", "Music Volume: %d/255" % music_vol, "options_step_music_volume"))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"options_keybindings":
			entries.append(_entry("r", "Reset Selected to Default", "keybind_reset_selected"))
			entries.append(_entry("R", "Reset All to Default", "keybind_reset_all"))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"options_abandon_confirm":
			entries.append(_entry("y", "Yes, abandon the fortress to ruin", "options_confirm_abandon"))
			entries.append(_entry("n", "No, return to Options", "menu_back"))
			entries.append(_entry(back_key, "Cancel", "menu_back"))

		"options_retire_confirm":
			entries.append(_entry("y", "Yes, retire the fortress", "options_confirm_retire"))
			entries.append(_entry("n", "No, return to Options", "menu_back"))
			entries.append(_entry(back_key, "Cancel", "menu_back"))

		"options_export_image":
			var desig_on: bool = bool(ui.get("export_show_designations", false))
			entries.append(_entry("d", "Show Designations (%s)" % ("ON" if desig_on else "OFF"), "export_toggle_designations", true, "", "", desig_on))
			entries.append(_entry(back_key, "Done", "menu_back"))

		"reports":
			var cur_rf: String = str(ui.get("report_filter", "all")).to_lower()
			entries.append(_entry("Enter", "Open Report", "report_open_selected"))
			entries.append(_entry("z", "Zoom to Event", "report_zoom_selected"))
			entries.append(_entry(ReportsSystem.FILTER_KEY_ALL, "All Reports", "report_filter_all", true, "", "", cur_rf == "all"))
			for rk in ReportsSystem.REPORT_TYPES:
				var rmeta: Dictionary = ReportsSystem.get_category_meta(rk)
				entries.append(_entry(str(rmeta["filter_key"]), str(rmeta["label"]), "report_filter_%s" % rk, true, "", "", cur_rf == rk))
			entries.append(_entry(back_key, "Leave", "menu_back"))

		"reports_detail":
			entries.append(_entry("z", "Zoom to Event", "report_detail_zoom"))
			entries.append(_entry(back_key, "Back", "menu_back"))

		"announcements", "legends", "help", "embark", "glyphs", "palette", \
		"hauling", "rooms", "nobles", "movies", "depot_access", "unit_detail", "unit_thoughts":
			entries.append(_entry(back_key, "Leave", "menu_back"))

	return entries
