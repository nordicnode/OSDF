extends Control

## Main scene controller for ASCII Fortress Engine.
## Maintains a strict fixed-timestep accumulator decoupled from rendering FPS.
## Player commands are queued into sim.input_queue and applied at tick boundaries.

const SPEED_STEPS: Array[int] = [2, 5, 10, 20, 40]
const FLASH_TICKS_PER_PHASE := 4
const LOCAL_SAVE_PATH := "user://fortress_save_v3.json"
const INTRO_DURATION := 27.98  # 335 captured frames @50fps, real 0.47.05 intro
const ArenaLayoutOwner = preload("res://scripts/arena_layout.gd")
const FortressIntroOwner = preload("res://scripts/fortress_intro.gd")
# Explicit preload: direct `godot --path .` launch must not depend on the
# editor global-class cache having scanned a newly added class_name file.
const PauseStepIndicatorsOwner = preload("res://scripts/pause_step_indicators.gd")
const ListSharedKeysOwner = preload("res://scripts/list_shared_keys.gd")
const SaveLoadOwner = preload("res://scripts/save_load_world_folders.gd")
const AutosaveOwner = preload("res://scripts/autosave_backup_compression.gd") # Prompt 20.1
const MomentOwner = preload("res://scripts/save_load_screen_moment.gd") # Prompt 20.5
const WorldGenOwner = preload("res://scripts/world_generation.gd") # Slice Step 2
const SiteSelOwner = preload("res://scripts/site_selection.gd") # Slice Step 3
const LocalMapOwner = preload("res://scripts/local_map_fields.gd") # Slice Step 7
const WorldHistOwner = preload("res://scripts/world_history.gd") # Slice Step 4
const WorldGenParamsOwner = preload("res://scripts/world_gen_params.gd") # Slice Step 5
const EmbarkLoadout = preload("res://scripts/embark_loadout.gd") # Slice Step 1 explicit preload
const EmbarkGeo = preload("res://scripts/embark_geometry.gd") # M1 Lane 1 geometry owner
const ReclaimOwner = preload("res://scripts/reclaim_unretire.gd") # Slice Step 6

@onready var terminal: TerminalGrid = $TerminalGrid
@onready var audio: RetroAudio = $RetroAudio

var world_store: WorldSaveStore
var sim: Simulation
var renderer: FortressRenderer
var menu: MenuSystem
var text_entry: TextEntry
var fixture_runner: FixtureRunner = null
var fixture_mode_active: bool = false
var fixture_launch_status: Dictionary = {}

var app_screen: String = "title"
var _last_rendered_screen: String = ""
var _last_rendered_geom: Vector4i = Vector4i.ZERO
var intro_elapsed: float = 0.0
var _intro_start_msec: int = 0
var title_sel_idx: int = 0
var title_status_msg: String = ""
var title_status_fg: int = CP437.LCYAN
var world_list_sel_idx: int = 0
var selected_world_folder: String = ""
var selected_world_record: Dictionary = {}
var mode_sel_idx: int = 0
var mode_status_msg: String = ""
var title_legends_sel_idx: int = 0
var title_options_sel_idx: int = 0
var title_legends_state: Dictionary = {}
var embark_site_state: Dictionary = {}
var adv_create_state: Dictionary = {}
var create_world_sel_idx: int = 0
var create_world_cfg: Dictionary = {}
var adv_world_sel_idx: int = 0
var adv_world_cfg: Dictionary = {}
var worldgen_progress: Dictionary = {}
var active_world_folder: String = ""

var arena_source_sel_idx: int = 0
var continue_list_sel_idx: int = 0
var arena_sim: Simulation = null
var arena_ui: Dictionary = {}
var _arena_tick_accum: float = 0.0

var adv_sim: Simulation = null
var adv_ui: Dictionary = {}
var legends_ui_state: Dictionary = AnnouncementPresentation.make_empty_ui_queue_state("legends")

var _tick_accum: float = 0.0
var _mission_anim_accum: float = 0.0
var _speed_idx: int = 2  # Default 10 ticks/sec
var _last_ann_count: int = 0
var _save_in_progress: bool = false
var _moment_kind: String = "" # Prompt 20.5 save/load screen moment
var _moment_stage_log: Array = []
var _save_config: Dictionary = {}
var _mouse_drag_active: bool = false
var _mouse_drag_start_x: int = -1
var _mouse_drag_start_y: int = -1
var _options_snapshot: Dictionary = {}

var ui_state: Dictionary = {
	"queue_mode": "fortress",
	"cam_x": 0,
	"cam_y": 0,
	"current_z": 13,
	"cursor_x": 96,
	"cursor_y": 96,
	"cursor_active": false,
	"box_anchor_active": false,
	"box_anchor_x": 0,
	"box_anchor_y": 0,
	"box_anchor_z": 0,
	"mode": "main",
	"sub_tool": "mine",
	"desig_marker_only": false,
	"desig_tool_selected": false,
	"desig_automining": false,
	"desig_prop_tool": "reclaim",
	"military_tab": "positions",
	"military_alert_idx": 0,
	"overlay": "",
	"list_index": 0,
	"scroll_offset": 0,
	"legends_index": 0,
	"civ_subtab": "world",
	"civ_holdings_on": false,
	"civ_legend_on": false,
	"hotkey_index": 0,
	"notes_sub": "notes",
	"note_edit_part": "symbol",
	"route_index": 0,
	"waypoint_index": 0,
	"text_edit_active": false,
	"text_edit_target": "",
	"ann_scroll": 0,
	"unread_announcements": false,
	"alert_entry": {},
	"ann_feedback_msg": "",
	"unread_report_combat": false,
	"unread_report_sparring": false,
	"unread_report_hunting": false,
	"unread_report_mission": false,
	"unread_report_interrogation": false,
	"unread_report_spoils": false,
	"unread_report_tribute": false,
	"unread_report_unique_action": false,
	"unread_reports": false,
	"unread_combat": false,
	"report_filter": "all",
	"report_flag_banner_cats": [],
	"report_feedback_msg": "",
	"open_box": {},
	"pending_box_queue": [],
	"popup_queue": [],
	"pending_pause": false,
	"pending_pause_entry": {},
	"pending_pause_queue": [],
	"last_applied_deferred_pauses": [],
	"pending_recenter": false,
	"pending_recenter_target": {"has_location": false, "location_marker": "none"},
	"pending_recenter_entry": {},
	"dismissed_box_ids": [],
	"dismissed_box_entries": [],
	"last_dismissed_id": 0,
	"last_dismissed_seq": 0,
	"dismissal_count": 0,
	"paused": false,
	"pause_reason": "",
	"tps": 10,
	"fps": 60,
	"sim_fps_cap": 100,
	"gfx_fps_cap": 50,
	"blink_phase": false,
	"muted": false,
	"music_enabled": true,
	"music_volume": 255,
	"has_active_fortress": true,
	"options_status_msg": "",
	"options_status_fg": CP437.LCYAN,
	"keybind_capture_active": false,
	"keybind_status_msg": "",
	"export_show_designations": false,
	"export_status_msg": "",
	"export_status_fg": CP437.LGREEN,
	"zoom_step": 1,
	"show_flow_amounts": false,
	"desig_priority": 4,
	"show_desig_priority": false,
	"status_subscreen": "",
	"status_tab_idx": 0,
	"status_sub_list_idx": 0,
	"status_kitchen_cat": 0,
	"status_stone_cat": 0,
	"embark_cfg": {
		"primary_biome": "temperate_grassland",
		"blocks_x": 5,
		"blocks_y": 4,
		"sky_levels": SimWorld.DEFAULT_SKY_LEVELS,
		"depth_preset": 1,
		"seed": 1337,
		"seed_str": "1337",
		"world_name": "",
		"fortress_name": "",
		"group_name": "",
		"world_name_custom": false,
		"fortress_name_custom": false,
		"group_name_custom": false,
		"name_regen_step": 0,
		"cursor_row": 0,
	},
}


func _ready() -> void:
	InitConfig.init_config()
	if InitConfig.is_windowed():
		DisplayServer.window_set_size(InitConfig.launch_window_size())
		DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_RESIZE_DISABLED, not InitConfig.is_resizable())
	CP437.init_palette()
	InitConfig.init_config()
	AnnouncementsConfig.init_config()
	RenderingServer.set_default_clear_color(CP437.color(CP437.BLACK))
	world_store = WorldSaveStore.new()
	_save_config = SaveLoadOwner.load_config()
	world_store.save_config = _save_config
	# Perf: do NOT create a Simulation at boot. It costs ~1.7s desktop
	# (several seconds in web wasm) before the intro can start, and every
	# fortress/arena/adventurer entry path creates or loads its own sim.
	# sim stays null on intro/title screens; all title paths guard it.
	renderer = FortressRenderer.new()
	menu = MenuSystem.new()
	menu.load_bindings_from_disk()
	text_entry = TextEntry.new()
	ui_state["menu"] = menu
	ui_state["text_entry"] = text_entry
	ui_state["sim_fps_cap"] = InitConfig.get_sim_fps_cap()
	ui_state["gfx_fps_cap"] = InitConfig.get_gfx_fps_cap()
	Engine.max_fps = int(ui_state["gfx_fps_cap"])
	ui_state["music_enabled"] = InitConfig.is_music_enabled()
	ui_state["music_volume"] = InitConfig.get_music_volume()
	ui_state["muted"] = not InitConfig.is_music_enabled()
	_sync_ui_from_menu()
	terminal.grid_resized.connect(_on_terminal_resized)
	_last_ann_count = 0
	ui_state["unread_announcements"] = false
	ReportsSystem.clear_ui_report_flags(ui_state)
	ui_state["report_filter"] = "all"
	ui_state["report_flag_banner_cats"] = []
	_init_worldgen_configs()
	if InitConfig.is_intro_enabled() and TitleRenderer.intro_duration() > 0.0:
		# No intro frames shipped (e.g. public/web build): go straight
		# to the title instead of holding a black screen for the full
		# INTRO_DURATION with nothing to show.
		app_screen = "intro"
		intro_elapsed = 0.0
		_intro_start_msec = Time.get_ticks_msec()
	else:
		app_screen = "title"
	title_sel_idx = 0
	var fixture_manifest_path: String = FixtureRunner.parse_fixture_cli_arg()
	if not fixture_manifest_path.is_empty():
		var loaded_m: Dictionary = FixtureRunner.load_manifest(fixture_manifest_path)
		if bool(loaded_m.get("ok", false)):
			fixture_runner = FixtureRunner.new()
			fixture_launch_status = fixture_runner.stage_manifest(loaded_m["manifest"], fixture_manifest_path)
			fixture_mode_active = bool(fixture_launch_status.get("ok", false))
		else:
			fixture_launch_status = loaded_m
			fixture_mode_active = false
	_refresh_screen()
	if not fixture_mode_active:
		_hydrate_persistent_state()


func _hydrate_persistent_state() -> void:
	if world_store != null:
		await world_store.hydrate_from_durable()
		if not is_inside_tree():
			return
	_refresh_screen()


func _find_continue_world_folder() -> String:
	if world_store == null:
		return ""
	var folders: Array[String] = world_store.list_world_folders()
	for folder in folders:
		var rec: Dictionary = world_store.load_world(folder)
		if str(rec.get("active_mode", "")) in ["fortress", "adventurer"]:
			return folder
	return ""


func _get_arena_sources() -> Array[String]:
	var out: Array[String] = ["raw (Default)"]
	if world_store != null:
		for folder in world_store.list_world_folders():
			out.append("%s/raw" % folder)
	return out


func _get_continue_saves() -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	if world_store == null:
		return out
	for folder in world_store.list_world_folders():
		var rec: Dictionary = world_store.load_world(folder)
		var amode: String = str(rec.get("active_mode", ""))
		if amode in ["fortress", "adventurer"]:
			var fort_name: String = str(rec.get("fortress_name", ""))
			if fort_name.is_empty():
				fort_name = str(rec.get("world_name", folder))
			var world_name: String = str(rec.get("world_name", ""))
			# Genuine right side is "<world>, <current year>":
			# start year plus elapsed fortress years, never a
			# bare default. Adventurer state carries its year.
			var yr: int = int(rec.get("start_year", 251))
			var fsim: Variant = rec.get("fortress_sim", {})
			if fsim is Dictionary and not (fsim as Dictionary).is_empty():
				yr = int((fsim as Dictionary).get("start_year", yr)) 					+ int((fsim as Dictionary).get("tick", 0)) / 403200
			out.append({
				"folder": folder,
				"active_mode": amode,
				"mode_label": "Adventurer" if amode == "adventurer" else "Dwarf Fortress",
				"fortress_name": fort_name,
				"world_name": world_name,
				"year": yr,
			})
	return out


func get_title_entries() -> Array[Dictionary]:
	# Audit #6 staged genuine: Start Playing only when a world has
	# no active game. One active fort, and even two active forts,
	# show Continue Playing with no Start Playing entry.
	var has_worlds: bool = false
	if world_store != null:
		for folder in world_store.list_world_folders():
			var rec: Dictionary = world_store.load_world(folder)
			if not rec.is_empty() and not (str(rec.get("active_mode", "")) in ["fortress", "adventurer"]):
				has_worlds = true
				break
	var continue_folder: String = _find_continue_world_folder()
	var out: Array[Dictionary] = []
	if not continue_folder.is_empty():
		out.append({
			"id": "continue_playing",
			"label": "Continue Playing",
			"available": true,
			"reason": "",
			"folder": continue_folder,
		})
	# Prompt 20.12 staged genuine: with no listable save
	# (incl. only-corrupt), Start Playing is absent entirely
	# and no explanatory line is printed.
	if has_worlds and continue_folder.is_empty():
		out.append({
			"id": "start_playing",
			"label": "Start Playing",
			"available": true,
			"reason": "",
		})
	out.append({"id": "create_world", "label": "Create New World!", "available": true, "reason": ""})
	out.append({"id": "advanced_world", "label": "Design New World with Advanced Parameters", "available": true, "reason": ""})
	out.append({"id": "arena", "label": "Object Testing Arena", "available": true, "reason": ""})
	out.append({"id": "about", "label": "About DF", "available": true, "reason": ""})
	if not OS.has_feature("web"):
		# Quit crashes the wasm build (nothing to quit to in a tab);
		# hide it on web only. Desktop title is genuine, unchanged.
		out.append({"id": "quit", "label": "Quit", "available": true, "reason": ""})
	return out


func _sync_ui_from_menu() -> void:
	if menu == null:
		return
	var top_f: Dictionary = menu.top()
	var sid: String = str(top_f["id"])
	ui_state["cursor_active"] = bool(top_f.get("cursor", false))
	ui_state["list_index"] = int(top_f.get("list_index", 0))
	ui_state["scroll_offset"] = int(top_f.get("scroll_offset", 0))

	if bool(top_f.get("fullscreen", false)):
		ui_state["overlay"] = sid
		if sid == "legends":
			ui_state["legends_index"] = int(top_f.get("list_index", 0))
		elif sid == "hotkeys":
			ui_state["hotkey_index"] = int(top_f.get("list_index", 0))
		elif sid == "announcements":
			ui_state["ann_scroll"] = int(top_f.get("scroll_offset", 0))
		elif sid == "embark":
			var cfg: Dictionary = ui_state["embark_cfg"]
			cfg["cursor_row"] = clampi(int(top_f.get("list_index", 0)), 0, 8)
		return

	ui_state["overlay"] = ""
	if sid.begins_with("build_"):
		ui_state["mode"] = "build"
		ui_state["build_sub"] = sid.substr(6)
	elif sid == "notes":
		ui_state["mode"] = "notes"
		ui_state["notes_sub"] = "notes"
	elif sid == "notes_routes":
		ui_state["mode"] = "notes"
		ui_state["notes_sub"] = "routes"
		ui_state["route_index"] = int(top_f.get("list_index", 0))
	elif sid == "notes_route_edit":
		ui_state["mode"] = "notes"
		ui_state["notes_sub"] = "route_edit"
		ui_state["waypoint_index"] = int(top_f.get("list_index", 0))
	elif sid == "hotkeys":
		ui_state["mode"] = "hotkeys"
		ui_state["hotkey_index"] = int(top_f.get("list_index", 0))
	else:
		ui_state["mode"] = sid


func _recompute_layout_from_scratch() -> void:
	if renderer == null or sim == null or sim.camera == null or terminal == null:
		return
	renderer.compute_layout(terminal.cols, terminal.rows, sim.camera.menu_arrangement)
	var mw: int = maxi(1, renderer.map_rect.size.x)
	var mh: int = maxi(1, renderer.map_rect.size.y)
	sim.camera.set_viewport_size(mw, mh, sim.world)


func _on_terminal_resized() -> void:
	if renderer == null or sim == null or terminal == null:
		return
	_recompute_layout_from_scratch()
	if sim.camera.is_following():
		_update_follow_camera()
	_sync_ui_from_camera()
	_refresh_screen()


func _sync_ui_from_camera() -> void:
	if sim == null or sim.camera == null:
		return
	sim.camera.clamp_to_world(sim.world)
	ui_state["cam_x"] = sim.camera.x
	ui_state["cam_y"] = sim.camera.y
	ui_state["current_z"] = sim.camera.z


func _sync_camera_to_world() -> void:
	var mw: int = maxi(1, renderer.map_rect.size.x)
	var mh: int = maxi(1, renderer.map_rect.size.y)
	sim.camera.reset_for_world(sim.world, mw, mh)
	ui_state["cursor_x"] = sim.world.camp_x
	ui_state["cursor_y"] = sim.world.camp_y
	_sync_ui_from_camera()


func _update_follow_camera() -> void:
	if sim == null or sim.camera == null or not sim.camera.is_following():
		return
	var status: String = sim.camera.update_follow(sim)
	if status == "lost":
		_sync_ui_from_camera()





func _compute_flash_phase() -> bool:
	# Prompt 16.2 interim VRF-16.2-flash-marker-timing: graphical
	# ticks (rendered frames, incl. paused), 50 normal / 50 swapped.
	# Distress alone uses its measured 40/20 duty below; every
	# other flashing overlay keeps this 50/50 phase.
	return (int(ui_state.get("graphical_tick", 0)) / 50) % 2 == 1


func _compute_distress_phase() -> bool:
	# VERIFY-35.17 measured genuine duty: identity 40 graphical
	# ticks, distress 20, cycle 60 (owner FlashingStatePrecedence).
	return FlashingStatePrecedence.distress_phase_at(
		int(ui_state.get("graphical_tick", 0)))


func _compute_legendary_phase() -> bool:
	# VERIFY-35.17 measured genuine legendary phase: grey 66
	# graphical ticks, white 34, cycle 100, offset so combined
	# legendary plus distress slices match genuine exactly
	# (owner FlashingStatePrecedence).
	return FlashingStatePrecedence.legendary_phase_at(
		int(ui_state.get("graphical_tick", 0)))


func _compute_fire_phase() -> bool:
	# VERIFY-35.17 measured genuine on-fire flicker:
	# identity slot 12 / slot 14 rapid irregular
	# runs roughly half each (owner
	# FlashingStatePrecedence).
	return FlashingStatePrecedence.fire_phase_at(
		int(ui_state.get("graphical_tick", 0)))


func _is_options_flow_open() -> bool:
	if menu == null:
		return false
	return menu.current_id() in [
		"options",
		"options_music",
		"options_keybindings",
		"options_abandon_confirm",
		"options_retire_confirm",
		"options_export_image",
	]


func _process(delta: float) -> void:
	if audio != null:
		audio.set_context(app_screen)
	if app_screen == "intro":
		# Wall clock, not accumulated delta: a hitch or slow frame must
		# not stretch the movie or shift later frame boundaries.
		intro_elapsed = float(Time.get_ticks_msec() - _intro_start_msec) / 1000.0
		if intro_elapsed >= INTRO_DURATION:
			app_screen = "title"
		_refresh_screen()
		return

	if app_screen == "arena":
		if arena_sim != null and not bool(arena_ui.get("paused", false)) and str(arena_ui.get("arena_mode", "main")) in ["main", "look", "view", "hotkeys", "tree"]:
			var a_step_dt: float = 0.1
			_arena_tick_accum = minf(_arena_tick_accum + delta, a_step_dt * 5.0)
			var a_stepped: bool = false
			while _arena_tick_accum >= a_step_dt:
				_arena_tick_accum -= a_step_dt
				arena_sim.step_tick()
				a_stepped = true
			if a_stepped:
				_refresh_screen()
		return

	if app_screen == "title_worldgen_progress":
		# Slice Step 2: one real generation phase per frame.
		if not bool(worldgen_progress.get("done", false)):
			_advance_worldgen_phase()
		return

	if app_screen != "fortress":
		# Never leave a stale frame (e.g. early intro specks) on screen:
		# if the screen or terminal geometry changed since the last
		# refresh (resize/maximise/fullscreen after the 640x300 launch
		# size, or a screen transition), redraw the current screen.
		if terminal != null and (app_screen != _last_rendered_screen or Vector4i(terminal.cols, terminal.rows, terminal.cell_w, terminal.cell_h) != _last_rendered_geom):
			_refresh_screen()
		return

	ui_state["graphical_tick"] = int(ui_state.get("graphical_tick", 0)) + 1
	# Fixed-timestep simulation loop, completely independent of frame rate.
	# Classic rule: Opening Options (or any Options subscreen), Announcements/Reports, or an active modal popup
	# freezes simulation time cleanly without altering the player's saved pause state.
	var stepped: bool = false
	var has_new_ann: bool = false
	var popup_active: bool = AnnouncementPresentation.is_box_modal_open(ui_state)
	var log_screen_open: bool = menu != null and (menu.current_id() == "announcements" or menu.current_id() == "reports" or menu.current_id() == "reports_detail")
	if bool(ui_state["paused"]) or popup_active:
		_tick_accum = 0.0  # Prompt 14: pause halts accumulator; menus/camera/input continue
	if _moment_kind.is_empty() and not bool(ui_state["paused"]) and not _is_options_flow_open() and not popup_active and not log_screen_open:
		var tps: int = TimeControls.effective_tps(SPEED_STEPS[_speed_idx], int(ui_state.get("sim_fps_cap", 100)))
		ui_state["tps"] = tps
		var step_dt: float = 1.0 / float(tps)
		_tick_accum = minf(_tick_accum + delta, step_dt * 5.0)
		while _tick_accum >= step_dt:
			_tick_accum -= step_dt
			var prev_tick: int = sim.tick
			sim.step_tick()
			stepped = true
			# Prompt 20: seasonal/yearly autosave at the boundary
			# tick (genuine default NONE never fires).
			if app_screen == "fortress" and not _save_in_progress \
					and SaveLoadOwner.autosave_due(prev_tick, sim.tick, _save_config):
				_autosave_fortress()
			if _process_new_announcements():
				has_new_ann = true
			if bool(ui_state["paused"]) or AnnouncementPresentation.is_box_modal_open(ui_state):
				_tick_accum = 0.0
				break

	if stepped:
		_update_follow_camera()

	var new_phase: bool = _compute_flash_phase()
	var new_distress: bool = _compute_distress_phase()
	var new_legendary: bool = _compute_legendary_phase()
	var new_fire: bool = _compute_fire_phase()
	var phase_changed: bool = (new_phase != bool(ui_state["blink_phase"])) \
		or (new_distress != bool(ui_state.get("distress_phase", false))) \
		or (new_legendary != bool(ui_state.get("legendary_phase", false))) \
		or (new_fire != bool(ui_state.get("fire_phase", false)))
	if phase_changed:
		ui_state["blink_phase"] = new_phase
		ui_state["distress_phase"] = new_distress
		ui_state["legendary_phase"] = new_legendary
		ui_state["fire_phase"] = new_fire

	var dirty_render: bool = sim != null and sim.world != null and sim.world.has_dirty_render()
	if _process_new_announcements():
		has_new_ann = true
	var fps_changed: bool = false
	if InitConfig.is_fps_enabled():
		var live_fps: int = int(Engine.get_frames_per_second())
		if live_fps > 0 and live_fps != int(ui_state.get("fps", 60)):
			ui_state["fps"] = live_fps
			fps_changed = true
	var mission_anim_advanced: bool = false
	if menu != null and menu.current_id() == "reports_detail" and sim != null:
		var m_top: Dictionary = menu.top()
		var m_data: Dictionary = m_top.get("data", {})
		var m_rid: int = int(m_data.get("report_id", 0))
		var m_rep: Dictionary = sim.get_report_by_id(m_rid)
		var m_map: Variant = m_rep.get("mission_map", {})
		if bool(m_rep.get("detail_available", true)) and m_map is Dictionary and int((m_map as Dictionary).get("frame_count", 0)) > 1:
			if not bool(m_data.get("mission_paused", false)):
				_mission_anim_accum += delta
				if _mission_anim_accum >= ReportsSystem.MISSION_MAP_FRAME_INTERVAL_SEC:
					_mission_anim_accum = fmod(_mission_anim_accum, ReportsSystem.MISSION_MAP_FRAME_INTERVAL_SEC)
					var fc: int = int((m_map as Dictionary).get("frame_count", 1))
					m_data["mission_frame"] = posmod(int(m_data.get("mission_frame", 0)) + 1, fc)
					mission_anim_advanced = true
		else:
			_mission_anim_accum = 0.0
	else:
		_mission_anim_accum = 0.0

	if stepped or dirty_render or has_new_ann or fps_changed or mission_anim_advanced:
		_refresh_screen()
	elif phase_changed and terminal != null:
		terminal.set_flash_phase(new_phase)
		terminal.set_distress_phase(new_distress)
		terminal.set_legendary_phase(new_legendary)
		terminal.set_fire_phase(new_fire)


## Syncs any pending 8-category report flags from Simulation into main-view ui_state.
func _sync_report_flags_from_sim() -> bool:
	if sim == null:
		return false
	var cur_screen: String = menu.current_id() if menu != null else "main"
	var pend: Dictionary = sim.consume_pending_report_flags()
	var changed: bool = false
	if cur_screen != "reports" and cur_screen != "reports_detail":
		for rk in ReportsSystem.REPORT_TYPES:
			if bool(pend.get(rk, false)):
				var ui_key: String = ReportsSystem.get_ui_flag_key(rk)
				if not bool(ui_state.get(ui_key, false)):
					changed = true
				ui_state[ui_key] = true
				ui_state["unread_reports"] = true
	return changed


## Routes newly appended simulation announcements strictly via data/init/announcements.txt options:
##   ALERT         -> Family 1: lights 'A' ALERT indicator on main view (cleared by 'a' Announcements)
##   UCR creation  -> Family 2: lights report flag letters in upper-left (cleared by 'r' Reports)
##   P / PAUSE     -> pauses the simulation immediately
##   R / RECENTER  -> centres camera and Z-level on the event's exact (x, y, z) ONLY when a location exists
##   BOX / DO_MEGA -> queues a centred announcement box modal (More/Okay) and pauses play
func _process_new_announcements() -> bool:
	if sim == null:
		return false
	var flag_changed: bool = _sync_report_flags_from_sim()
	var cur_total: int = sim.total_announcements_added
	if cur_total <= _last_ann_count:
		return flag_changed
	var delta: int = cur_total - _last_ann_count
	_last_ann_count = cur_total
	var cur_screen: String = menu.current_id() if menu != null else "main"
	var start_idx: int = maxi(0, sim.announcements.size() - delta)
	var batch: Array[Dictionary] = []
	for i in range(start_idx, sim.announcements.size()):
		batch.append(sim.announcements[i])
	var ordered_batch: Array[Dictionary] = AnnouncementPresentation.sort_same_tick_announcements(batch)
	for a in ordered_batch:
		var ev_type: String = str(a.get("event_type", "SYSTEM"))
		var routing: Dictionary = a.get("routing", AnnouncementsConfig.get_routing(ev_type))
		var route_res: Dictionary = AnnouncementPresentation.apply_same_tick_routing(
			a,
			routing,
			ui_state,
			sim,
			cur_screen,
			Callable(self, "_center_on_announcement_location")
		)
		if bool(route_res.get("paused_triggered", false)) or bool(route_res.get("box_queued", false)):
			_tick_accum = 0.0

	_sync_report_flags_from_sim()
	return true


func _center_on_announcement_location(a: Dictionary) -> bool:
	if sim == null or sim.world == null or sim.camera == null:
		return false
	if not bool(a.get("has_location", false)):
		return false
	var tx: int = clampi(int(a["x"]), 0, sim.world.width - 1)
	var ty: int = clampi(int(a["y"]), 0, sim.world.height - 1)
	var tz: int = clampi(int(a["z"]), 0, sim.world.depth - 1)
	sim.camera.clear_follow()
	sim.camera.z = tz
	ui_state["cursor_x"] = tx
	ui_state["cursor_y"] = ty
	_center_camera_on(tx, ty)
	return true


func _sync_screen_zoom() -> void:
	if terminal == null:
		return
	ui_state["zoom_steps"] = terminal.zoom_steps


## Exact DF zoom: wheel down in, wheel up out, F10 reset, global on every
## screen except the intro movie (overridden grid). See DisplayControls.
func _apply_display_zoom(dir: int) -> void:
	if terminal == null or app_screen == "intro":
		return
	# emit_resize=false: grid_resized would refresh once here and the explicit
	# _refresh_screen below refreshed again -- every wheel notch paid for two
	# full fortress rebuilds. One refresh, and none at the silent bound.
	if not terminal.apply_zoom(dir, false):
		return
	ui_state["zoom_steps"] = terminal.zoom_steps
	if app_screen == "fortress" and sim != null:
		_recompute_layout_from_scratch()
		if sim.camera.is_following():
			_update_follow_camera()
		_sync_ui_from_camera()
	_refresh_screen()


func _refresh_screen() -> void:
	if terminal == null or renderer == null:
		return
	_sync_screen_zoom()
	_last_rendered_screen = app_screen
	_last_rendered_geom = Vector4i(terminal.cols, terminal.rows, terminal.cell_w, terminal.cell_h)

	if app_screen == "intro":
		if TitleRenderer.render_intro(terminal, intro_elapsed, INTRO_DURATION):
			terminal.commit()
		return
	elif app_screen == "title":
		TitleRenderer.render_title(terminal, get_title_entries(), title_sel_idx, title_status_msg, title_status_fg)
		terminal.commit()
		return
	elif app_screen == "title_world_list":
		var folders: Array[String] = world_store.list_world_folders() if world_store != null else []
		TitleRenderer.render_world_list(terminal, folders, world_list_sel_idx)
		terminal.commit()
		return
	elif app_screen == "title_mode_select":
		var modes: Array[Dictionary] = WorldSaveStore.get_world_modes(selected_world_record)
		TitleRenderer.render_mode_select(terminal, selected_world_folder, modes, mode_sel_idx, mode_status_msg, str(selected_world_record.get("world_name", "")))
		terminal.commit()
		return
	elif app_screen == "title_options":
		TitleRenderer.render_title_options(terminal, title_options_sel_idx)
		terminal.commit()
		return
	elif app_screen == "title_legends":
		TitleRenderer.render_title_legends(terminal, selected_world_record, title_legends_sel_idx, title_legends_state)
		terminal.commit()
		return
	elif app_screen == "title_embark_site":
		TitleRenderer.render_embark_site(terminal, selected_world_record, embark_site_state)
		terminal.commit()
		return
	elif app_screen == "title_prepare_embark":
		TitleRenderer.render_prepare_embark(terminal, selected_world_record, embark_site_state)
		terminal.commit()
		return
	elif app_screen == "title_prepare_carefully":
		TitleRenderer.render_prepare_carefully(terminal, selected_world_record, embark_site_state)
		terminal.commit()
		return
	elif app_screen == "title_adventure_create":
		TitleRenderer.render_adventure_create(terminal, selected_world_record, adv_create_state)
		terminal.commit()
		return
	elif app_screen == "title_create_world":
		TitleRenderer.render_create_world(terminal, create_world_cfg, create_world_sel_idx, text_entry)
		terminal.commit()
		return
	elif app_screen == "title_advanced_world":
		TitleRenderer.render_advanced_world(terminal, adv_world_cfg, adv_world_sel_idx, text_entry)
		terminal.commit()
		return
	elif app_screen == "title_worldgen_progress":
		TitleRenderer.render_worldgen_progress(terminal, worldgen_progress)
		terminal.commit()
		return
	elif app_screen == "title_about":
		TitleRenderer.render_about(terminal)
		terminal.commit()
		return
	elif app_screen == "title_arena_source":
		TitleRenderer.render_arena_source(terminal, _get_arena_sources(), arena_source_sel_idx)
		terminal.commit()
		return
	elif app_screen == "title_continue_list":
		TitleRenderer.render_continue_list(terminal, _get_continue_saves(), continue_list_sel_idx)
		_draw_moment_overlay()
		terminal.commit()
		return
	elif app_screen == "fortress_intro":
		TitleRenderer.render_fortress_intro(terminal,
			str(ui_state.get("intro_civ", "")), str(ui_state.get("intro_predator", "")),
			str(ui_state.get("intro_fort", "")), str(ui_state.get("intro_fort_translated", "")))
		terminal.commit()
		return
	elif app_screen == "title_halted":
		TitleRenderer.render_halted(terminal)
		terminal.commit()
		return
	elif app_screen == "arena":
		if arena_sim != null:
			renderer.compute_layout(terminal.cols, terminal.rows, arena_sim.camera.menu_arrangement)
			var amw: int = maxi(1, renderer.map_rect.size.x)
			var amh: int = maxi(1, renderer.map_rect.size.y)
			if arena_sim.camera.viewport_cols != amw or arena_sim.camera.viewport_rows != amh:
				arena_sim.camera.set_viewport_size(amw, amh, arena_sim.world)
			if not bool(arena_ui.get("arena_cam_unclamped", false)):
				_arena_clamp_camera()
			arena_sim.camera.z = clampi(arena_sim.camera.z, arena_sim.world.surface_z + ArenaLayoutOwner.MIN_REL_Z, arena_sim.world.surface_z + ArenaLayoutOwner.MAX_REL_Z)
			arena_ui["cam_x"] = arena_sim.camera.x
			arena_ui["cam_y"] = arena_sim.camera.y
			arena_ui["current_z"] = arena_sim.camera.z
			TitleRenderer.render_arena(terminal, renderer, arena_sim, arena_ui)
			arena_sim.world.consume_dirty_render()
		terminal.commit()
		return
	elif app_screen == "adventurer":
		if adv_sim != null:
			renderer.compute_layout(terminal.cols, terminal.rows, CameraState.ARRANGEMENT_MENU_AND_MINIMAP)
			var dmw: int = maxi(1, renderer.map_rect.size.x)
			var dmh: int = maxi(1, renderer.map_rect.size.y)
			if adv_sim.camera.viewport_cols != dmw or adv_sim.camera.viewport_rows != dmh:
				adv_sim.camera.set_viewport_size(dmw, dmh, adv_sim.world)
			adv_sim.camera.center_on(int(adv_ui.get("adv_x", adv_sim.world.camp_x)), int(adv_ui.get("adv_y", adv_sim.world.camp_y)), adv_sim.world)
			adv_sim.camera.z = clampi(int(adv_ui.get("adv_z", adv_sim.world.surface_z)), 0, adv_sim.world.depth - 1)
			adv_ui["cam_x"] = adv_sim.camera.x
			adv_ui["cam_y"] = adv_sim.camera.y
			adv_ui["current_z"] = adv_sim.camera.z
			TitleRenderer.render_adventurer(terminal, renderer, adv_sim, adv_ui)
			adv_sim.world.consume_dirty_render()
		terminal.commit()
		return

	if sim == null:
		return
	renderer.compute_layout(terminal.cols, terminal.rows, sim.camera.menu_arrangement)
	var mw: int = maxi(1, renderer.map_rect.size.x)
	var mh: int = maxi(1, renderer.map_rect.size.y)
	if sim.camera.viewport_cols != mw or sim.camera.viewport_rows != mh:
		sim.camera.set_viewport_size(mw, mh, sim.world)
	if sim.camera.is_following():
		_update_follow_camera()
	else:
		_sync_ui_from_camera()
	ui_state["tps"] = TimeControls.effective_tps(SPEED_STEPS[_speed_idx], int(ui_state.get("sim_fps_cap", 100)))
	_sync_time_controls()
	var cur_fps: int = int(Engine.get_frames_per_second())
	ui_state["fps"] = cur_fps if cur_fps > 0 else 60
	ui_state["muted"] = audio.muted if audio != null else false
	ui_state["music_enabled"] = audio.music_enabled if audio != null else InitConfig.is_music_enabled()
	ui_state["music_volume"] = audio.music_volume if audio != null else InitConfig.get_music_volume()
	ui_state["zoom_steps"] = terminal.zoom_steps
	var phase: bool = _compute_flash_phase()
	ui_state["blink_phase"] = phase
	terminal.flash_phase = phase
	var distress: bool = _compute_distress_phase()
	ui_state["distress_phase"] = distress
	terminal.distress_phase = distress
	var legendary: bool = _compute_legendary_phase()
	ui_state["legendary_phase"] = legendary
	terminal.legendary_phase = legendary
	var fire: bool = _compute_fire_phase()
	ui_state["fire_phase"] = fire
	terminal.fire_phase = fire
	_sync_ui_from_menu()
	renderer.render(terminal, sim, ui_state)
	sim.world.consume_dirty_render()
	_draw_moment_overlay()
	terminal.commit()


func _center_camera_on(wx: int, wy: int) -> void:
	if renderer != null and terminal != null and sim != null and sim.camera != null:
		renderer.compute_layout(terminal.cols, terminal.rows, sim.camera.menu_arrangement)
		var mw: int = maxi(1, renderer.map_rect.size.x)
		var mh: int = maxi(1, renderer.map_rect.size.y)
		sim.camera.set_viewport_size(mw, mh, sim.world)
	sim.camera.center_on(wx, wy, sim.world)
	_sync_ui_from_camera()


func _ensure_cursor_visible() -> void:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cam_x: int = sim.camera.x
	var cam_y: int = sim.camera.y
	var mw: int = maxi(1, renderer.map_rect.size.x)
	var mh: int = maxi(1, renderer.map_rect.size.y)
	if cx < cam_x + 2:
		cam_x = maxi(0, cx - 2)
	elif cx >= cam_x + mw - 2:
		cam_x = mini(maxi(0, sim.world.width - mw), cx - mw + 3)
	if cy < cam_y + 2:
		cam_y = maxi(0, cy - 2)
	elif cy >= cam_y + mh - 2:
		cam_y = mini(maxi(0, sim.world.height - mh), cy - mh + 3)
	sim.camera.x = cam_x
	sim.camera.y = cam_y
	sim.camera.clamp_to_world(sim.world)
	_sync_ui_from_camera()


func _snap_cursor_to_nearest_building() -> void:
	if sim == null or sim.world == null:
		return
	var cx: int = int(ui_state.get("cursor_x", sim.world.camp_x))
	var cy: int = int(ui_state.get("cursor_y", sim.world.camp_y))
	var cz: int = sim.camera.z if sim.camera != null else sim.world.surface_z
	if sim.world.is_revealed(cx, cy, cz):
		if not sim.world.get_buildings_at(cx, cy, cz).is_empty():
			return
		if not FortressRenderer._wagon_visual_at(sim, cx, cy, cz).is_empty():
			return

	var best_d: int = 999999
	var found: bool = false
	var best_x: int = cx
	var best_y: int = cy
	var best_z: int = cz

	# Prefer revealed buildings on current Z-level first, then any Z-level
	for pass_idx in range(2):
		for b in sim.buildings:
			var bx: int = int(b.get("x", sim.world.camp_x))
			var by: int = int(b.get("y", sim.world.camp_y))
			var bz: int = clampi(int(b.get("z", sim.world.surface_z)), 0, sim.world.depth - 1)
			if pass_idx == 0 and bz != cz:
				continue
			if not sim.world.is_revealed(bx, by, bz):
				continue
			var dd: int = abs(bx - cx) + abs(by - cy) + abs(bz - cz) * 20
			if dd < best_d:
				best_d = dd
				best_x = bx
				best_y = by
				best_z = bz
				found = true
		if not sim.acceptance_scene_active:
			var wx: int = sim.world.camp_x
			var wy: int = sim.world.camp_y - 2
			var wz: int = sim.world.surface_z
			if (pass_idx == 1 or wz == cz) and sim.world.in_bounds(wx, wy, wz) and sim.world.is_revealed(wx, wy, wz):
				var wdd: int = abs(wx - cx) + abs(wy - cy) + abs(wz - cz) * 20
				if wdd < best_d:
					best_d = wdd
					best_x = wx
					best_y = wy
					best_z = wz
					found = true
		if found:
			break

	if found:
		if sim.camera != null:
			sim.camera.z = best_z
		ui_state["cursor_x"] = best_x
		ui_state["cursor_y"] = best_y
		_ensure_cursor_visible()


func _get_pan_direction(kc: int) -> Vector2i:
	match kc:
		KEY_LEFT, KEY_KP_4: return Vector2i(-1, 0)
		KEY_RIGHT, KEY_KP_6: return Vector2i(1, 0)
		KEY_UP, KEY_KP_8: return Vector2i(0, -1)
		KEY_DOWN, KEY_KP_2: return Vector2i(0, 1)
		KEY_KP_7: return Vector2i(-1, -1)
		KEY_KP_9: return Vector2i(1, -1)
		KEY_KP_1: return Vector2i(-1, 1)
		KEY_KP_3: return Vector2i(1, 1)
		_: return Vector2i.ZERO


func _resolve_hotkey_char(ev: InputEventKey) -> String:
	if ev.ctrl_pressed or ev.alt_pressed or ev.meta_pressed:
		return ""
	var u: int = ev.unicode
	if u >= 33 and u <= 126:
		return char(u)
	var kc: int = ev.keycode if ev.keycode != KEY_NONE else ev.physical_keycode
	var shift: bool = ev.shift_pressed or Input.is_key_pressed(KEY_SHIFT)
	if kc >= KEY_A and kc <= KEY_Z:
		return char(kc) if shift else char(kc + 32)
	if kc >= KEY_0 and kc <= KEY_9:
		if not shift:
			return char(kc)
		match kc:
			KEY_1: return "!"
			KEY_2: return "@"
			KEY_3: return "#"
			KEY_4: return "$"
			KEY_5: return "%"
			KEY_6: return "^"
			KEY_7: return "&"
			KEY_8: return "*"
			KEY_9: return "("
			KEY_0: return ")"
		return ""
	match kc:
		KEY_SLASH: return "?" if shift else "/"
		KEY_QUESTION: return "?"
		KEY_KP_DIVIDE: return "/"
		KEY_EQUAL: return "+" if shift else "="
		KEY_PLUS, KEY_KP_ADD: return "+"
		KEY_MINUS: return "_" if shift else "-"
		KEY_KP_SUBTRACT: return "-"
		KEY_ASTERISK, KEY_KP_MULTIPLY: return "*"
		KEY_COMMA: return "<" if shift else ","
		KEY_PERIOD: return ">" if shift else "."
		KEY_LESS: return "<"
		KEY_GREATER: return ">"
		KEY_SEMICOLON: return ":" if shift else ";"
		KEY_BRACKETLEFT: return "{" if shift else "["
		KEY_BRACKETRIGHT: return "}" if shift else "]"
	return ""


func _resolve_binding_key(ev: InputEventKey) -> String:
	if ev.ctrl_pressed or ev.alt_pressed or ev.meta_pressed:
		return ""
	var kc: int = ev.keycode if ev.keycode != KEY_NONE else ev.physical_keycode
	match kc:
		KEY_TAB: return "Tab"
		KEY_ESCAPE: return "Esc"
		KEY_SPACE: return "Space"
	return _resolve_hotkey_char(ev)


func _draw_moment_overlay() -> void:
	# Prompt 20.5 interim: candidate text row 0 cell 0 white
	# on black over the frozen screen, no progress indication.
	if _moment_kind.is_empty():
		return
	terminal.put_text(MomentOwner.TEXT_COL, MomentOwner.TEXT_ROW,
		MomentOwner.moment_text(_moment_kind), CP437.WHITE, CP437.BLACK)


func _input(event: InputEvent) -> void:
	if not _moment_kind.is_empty():
		# Prompt 20.5 interim freeze: input swallowed, no echo.
		get_viewport().set_input_as_handled()
		return
	if event is InputEventKey:
		var ev: InputEventKey = event as InputEventKey
		if text_entry != null and text_entry.active:
			if ev.pressed and not ev.echo:
				audio.ensure_unlocked()
				_handle_text_entry_event(ev)
				get_viewport().set_input_as_handled()
			elif ev.pressed and ev.echo:
				var ekc: int = ev.keycode if ev.keycode != KEY_NONE else ev.physical_keycode
				if ekc in [KEY_BACKSPACE, KEY_DELETE, KEY_LEFT, KEY_RIGHT]:
					_handle_text_entry_event(ev)
				get_viewport().set_input_as_handled()
			elif not ev.pressed:
				var rkc: int = ev.keycode if ev.keycode != KEY_NONE else ev.physical_keycode
				if rkc == KEY_ALT:
					_handle_text_entry_event(ev)
					get_viewport().set_input_as_handled()
			return
		if ev.pressed and not ev.echo:
			audio.ensure_unlocked()
			_handle_key(ev)
		elif ev.pressed and ev.echo:
			if app_screen != "fortress":
				return
			if AnnouncementPresentation.is_box_modal_open(ui_state):
				get_viewport().set_input_as_handled()
				return
			var kc: int = ev.keycode if ev.keycode != KEY_NONE else ev.physical_keycode
			var hk: String = _resolve_hotkey_char(ev)
			var nav_info: Dictionary = MenuSystem.decode_list_nav(kc, hk, menu.is_fullscreen())
			var pan_dir: Vector2i = _get_pan_direction(kc)
			if not nav_info.is_empty() or pan_dir != Vector2i.ZERO:
				_handle_navigation_repeat(kc, hk, ev.shift_pressed or Input.is_key_pressed(KEY_SHIFT))
	elif event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.pressed and InitConfig.is_mouse_enabled() and DisplayControls.wheel_dir(mb.button_index) != 0:
			_apply_display_zoom(DisplayControls.wheel_dir(mb.button_index))
			get_viewport().set_input_as_handled()
			return
		if app_screen != "fortress" or not InitConfig.is_mouse_enabled():
			return
		_handle_mouse_button(mb)
	elif event is InputEventMouseMotion:
		if app_screen != "fortress" or not InitConfig.is_mouse_enabled():
			return
		_handle_mouse_motion(event as InputEventMouseMotion)


func _handle_navigation_repeat(kc: int, hk: String, shift: bool) -> void:
	var sid: String = menu.current_id()
	if menu.is_fullscreen():
		var nav: Dictionary = MenuSystem.decode_list_nav(kc, hk, true)
		if not nav.is_empty() and menu.has_list():
			_step_current_list(int(nav["dir"]), bool(nav["page"]))
		return
	if sid == "notes":
		var n_nav: Dictionary = MenuSystem.decode_list_nav(kc, hk, false)
		if not n_nav.is_empty():
			_notes_step_symbol(int(n_nav["dir"]), bool(n_nav["page"]))
			return
	elif menu.has_list():
		var sub_nav: Dictionary = MenuSystem.decode_list_nav(kc, hk, false)
		if not sub_nav.is_empty():
			_step_current_list(int(sub_nav["dir"]), bool(sub_nav["page"]))
			return
	var dir: Vector2i = _get_pan_direction(kc)
	if dir != Vector2i.ZERO:
		_pan_by_direction(dir, shift)


func _pan_by_direction(dir: Vector2i, shift: bool) -> void:
	var d: Vector2i = ScrollSteps.step_for(dir, shift) # Prompt 7.4 sole owner
	_move_view_or_cursor(d.x, d.y)


func _get_screen_list_count(sid: String) -> int:
	match sid:
		"units":
			var utab: int = int(ui_state.get("units_tab", 0))
			return FortressRenderer.get_units_for_tab(sim, utab).size()
		"unit_thoughts":
			return 60
		"jobs":
			return _jobs_row_count()
		"manager_orders":
			return maxi(1, sim.work_orders.size())
		"legends":
			return sim.legends_entries.size()
		"hotkeys":
			return CameraState.BOOKMARK_COUNT
		"announcements":
			return sim.get_log_announcements().size()
		"reports":
			return sim.get_grouped_reports(str(ui_state.get("report_filter", "all"))).size()
		"reports_detail":
			var fdata_rd: Dictionary = menu.top().get("data", {})
			var rid_rd: int = int(fdata_rd.get("report_id", 0))
			var rep_rd: Dictionary = sim.get_report_by_id(rid_rd)
			return ReportsSystem.get_report_detail_lines(rep_rd).size() if not rep_rd.is_empty() else 0
		"embark":
			return 9
		"help":
			return 9
		"military":
			return sim.squads.size()
		"squads":
			return sim.squads.size()
		"burrows":
			return sim.burrows.size()
		"zones":
			return sim.zones.size()
		"stockpile_settings":
			return 18
		"rooms":
			var wagon_cnt: int = 0 if (sim == null or sim.acceptance_scene_active) else 1
			return wagon_cnt + sim.buildings.size() + sim.zones.size()
		"locations":
			return sim.locations.size()
		"options", "options_music":
			return MenuSystem.get_screen_entries(sid, sim, ui_state).size()
		"options_keybindings":
			return MenuSystem.KEYBINDING_CATALOGUE.size()
		"notes_routes":
			return sim.patrol_routes.size()
		"notes_route_edit":
			if sim.patrol_routes.is_empty():
				return 0
			var r_idx: int = clampi(int(ui_state.get("route_index", 0)), 0, sim.patrol_routes.size() - 1)
			return (sim.patrol_routes[r_idx].get("waypoints", []) as Array).size()
		"view_units":
			var vtab: String = str(ui_state.get("view_unit_tab", "g"))
			if vtab == "g":
				return 12
			elif vtab == "i":
				return 5
			elif vtab == "w":
				return 16
			return 0
		"building_items":
			var bi_cnt: int = _get_items_in_cursor_building().size()
			return bi_cnt if bi_cnt > 0 else 13
		"build_root":
			return FortressRenderer.BUILD_ROOT_ITEMS.size()
		"build_workshops":
			return GlyphTable.BUILD_WORKSHOPS.size()
		"build_furnaces":
			return GlyphTable.BUILD_FURNACES.size()
		"build_furniture":
			return GlyphTable.BUILD_FURNITURE.size()
		"build_constructions":
			return GlyphTable.BUILD_CONSTRUCTIONS.size()
	return 0


func _step_current_list(dir: int, is_page: bool) -> void:
	var top_f: Dictionary = menu.top()
	var sid: String = str(top_f["id"])
	var count: int = _get_screen_list_count(sid)
	var vis: int = maxi(1, int(top_f.get("page_size", MenuSystem.DEFAULT_PAGE_SIZE)))
	if MenuSystem.step_list(top_f, dir, is_page, count, vis):
		if sid == "notes_routes":
			ui_state["route_index"] = int(top_f["list_index"])
			ui_state["waypoint_index"] = 0
		elif sid == "notes_route_edit":
			ui_state["waypoint_index"] = int(top_f["list_index"])
		elif sid == "options":
			ui_state["options_status_msg"] = ""
		elif sid == "announcements" or sid == "reports":
			ui_state["ann_feedback_msg"] = ""
		_sync_ui_from_menu()
		audio.play_sfx("select")
		_refresh_screen()


func _dispatch_screen_hotkey(sid: String, bk: String) -> bool:
	if bk.is_empty():
		return false
	var entries: Array[Dictionary] = MenuSystem.get_screen_entries(sid, sim, ui_state)
	var entry: Dictionary = MenuSystem.find_entry_by_key(entries, bk)
	if entry.is_empty():
		return false
	if not bool(entry.get("available", true)):
		if sid == "options":
			ui_state["options_status_msg"] = str(entry.get("reason", "Unavailable."))
			ui_state["options_status_fg"] = CP437.DGRAY
			audio.play_sfx("fail")
			_refresh_screen()
		return true
	_run_menu_action(str(entry["action"]))
	return true


func _menu_push(screen_id: String, data: Dictionary = {}) -> void:
	_clear_box_anchor()
	# Prompt 14.14: entering all menus except squads auto-pauses.
	PauseStepIndicatorsOwner.enter_menu(ui_state, screen_id)
	menu.push(screen_id, data)
	_sync_ui_from_menu()
	audio.play_sfx("select")
	_refresh_screen()


func _menu_pop_one() -> void:
	_clear_box_anchor()
	if text_entry != null and text_entry.active:
		text_entry.close()
	ui_state["text_edit_active"] = false
	ui_state["text_edit_target"] = ""
	ui_state["keybind_capture_active"] = false
	ui_state["ann_feedback_msg"] = ""
	var leaving_id: String = menu.current_id() if menu != null else ""
	var leaving_frame: Dictionary = menu.top() if menu != null else {}
	var leaving_data: Dictionary = leaving_frame.get("data", {}) if leaving_frame.get("data") is Dictionary else {}
	if menu.pop():
		if leaving_id == "announcements" and not bool(leaving_data.get("zoomed", false)) and leaving_data.has("prev_cam"):
			var pc: Dictionary = leaving_data["prev_cam"]
			if sim != null and sim.camera != null:
				sim.camera.x = int(pc.get("x", sim.camera.x))
				sim.camera.y = int(pc.get("y", sim.camera.y))
				sim.camera.z = int(pc.get("z", sim.camera.z))
				sim.camera.follow_target_id = int(pc.get("follow_target_id", 0))
				ui_state["cursor_x"] = int(pc.get("cursor_x", ui_state["cursor_x"]))
				ui_state["cursor_y"] = int(pc.get("cursor_y", ui_state["cursor_y"]))
				_sync_ui_from_camera()
		_sync_ui_from_menu()
		audio.play_sfx("select")
		_refresh_screen()
	else:
		ui_state["cursor_active"] = false
		_sync_ui_from_menu()
		_refresh_screen()


func _cycle_menu_arrangement() -> void:
	if sim == null or sim.camera == null or renderer == null or terminal == null:
		return
	var cursor_wx: int = int(ui_state.get("cursor_x", sim.world.camp_x if sim.world != null else 0))
	var cursor_wy: int = int(ui_state.get("cursor_y", sim.world.camp_y if sim.world != null else 0))
	var prev_z: int = sim.camera.z
	sim.camera.cycle_arrangement()
	renderer.compute_layout(terminal.cols, terminal.rows, sim.camera.menu_arrangement)
	var mw: int = maxi(1, renderer.map_rect.size.x)
	var mh: int = maxi(1, renderer.map_rect.size.y)
	# Viewed-Tile Anchor Invariant [VRF-6.13-tab-anchor]:
	# Reject unconditional recentring; cursor world (x, y, z) stays identical, z never changes,
	# and origin shifts only by minimum delta when the new viewport would exclude cursor.
	sim.camera.apply_tab_anchor(mw, mh, cursor_wx, cursor_wy, sim.world)
	sim.camera.z = prev_z
	_sync_ui_from_camera()
	audio.play_sfx("select")
	_refresh_screen()


func _toggle_pause() -> void:
	ui_state["paused"] = not bool(ui_state["paused"])
	if bool(ui_state["paused"]):
		ui_state["pause_reason"] = "player"
	else:
		ui_state["pause_reason"] = "running"
		ui_state["pending_pause"] = false
		ui_state["pending_pause_entry"] = {}
	_sync_time_controls()
	audio.play_sfx("pause" if bool(ui_state["paused"]) else "resume")
	_refresh_screen()


func _sync_time_controls() -> void:
	if sim != null:
		sim.time_controls_state = TimeControls.capture(ui_state, _speed_idx)

func _restore_time_controls() -> void:
	if sim != null and not sim.time_controls_state.is_empty():
		var idx: int = TimeControls.restore(ui_state, sim.time_controls_state)
		if idx >= 0:
			_speed_idx = clampi(idx, 0, SPEED_STEPS.size() - 1)
		Engine.max_fps = int(ui_state.get("gfx_fps_cap", 50))

func _adjust_sim_cap(dir: int) -> void:
	var state: String = TimeControls.state_of(ui_state, AnnouncementPresentation.is_box_modal_open(ui_state), _is_options_flow_open(), menu.current_id() != "main")
	if TimeControls.speed_key_verdict(state) != "accepted":
		return
	ui_state["sim_fps_cap"] = TimeControls.adjust_sim_cap(int(ui_state.get("sim_fps_cap", 100)), dir)
	InitConfig.set_sim_fps_cap(int(ui_state["sim_fps_cap"]))
	_sync_time_controls()
	audio.play_sfx("select")
	_refresh_screen()

func _one_step_simulation() -> void:
	if sim == null or AnnouncementPresentation.is_box_modal_open(ui_state):
		return
	ui_state["paused"] = true
	ui_state["pause_reason"] = "one_step"
	_tick_accum = 0.0
	for i in TimeControls.step_ticks(sim.game_mode, "."):
		sim.step_tick()
		_process_new_announcements()
		if AnnouncementPresentation.is_box_modal_open(ui_state):
			break
	_update_follow_camera()
	_sync_time_controls()
	audio.play_sfx("select")
	_refresh_screen()


func _handle_key(ev: InputEventKey) -> void:
	var kc: int = ev.keycode if ev.keycode != KEY_NONE else ev.physical_keycode
	var shift: bool = ev.shift_pressed or Input.is_key_pressed(KEY_SHIFT)
	var hk: String = _resolve_hotkey_char(ev)
	var bk: String = _resolve_binding_key(ev)
	var sid: String = menu.current_id()

	# Shared TextEntry component captures all keys until Enter or Esc
	if text_entry != null and text_entry.active:
		_handle_text_entry_event(ev)
		get_viewport().set_input_as_handled()
		return

	# Global display keys (interface.txt): F10 ZOOM_RESET, F12 TOGGLE_TTF, F11 fullscreen.
	if kc == KEY_F10:
		_apply_display_zoom(0)
		get_viewport().set_input_as_handled()
		return
	if kc == KEY_F12:
		InitConfig.set_truetype(DisplayControls.toggle_ttf(InitConfig.get_truetype(), terminal.ttf_active))
		terminal.refresh_ttf_mode()
		_refresh_screen()
		get_viewport().set_input_as_handled()
		return
	if app_screen != "fortress":
		_handle_non_fortress_key(ev, kc, shift, hk)
		get_viewport().set_input_as_handled()
		return

	# Centred announcement box (BOX / DO_MEGA modal): Enter closes; Space/Esc explicitly do nothing.
	# Stays paused after dismissal, repeats message into bottom announcement lines and `a` list,
	# and never eats the next keypress after dismissal.
	if AnnouncementPresentation.is_box_modal_open(ui_state):
		var box_res: Dictionary = AnnouncementPresentation.handle_box_modal_key(kc, ui_state, sim)
		if bool(box_res.get("dismissed", false)):
			# Prompt 14: dismissal key consumed here, never also unpauses (14.8 flush)
			_sync_time_controls()
			if sim != null:
				_last_ann_count = sim.total_announcements_added
			_tick_accum = 0.0
			audio.play_sfx("select")
			_refresh_screen()
		get_viewport().set_input_as_handled()
		return

	# Key Bindings editor capture mode intercepts the next key before global Esc/Tab
	if sid == "options_keybindings" and bool(ui_state.get("keybind_capture_active", false)):
		_handle_keybind_capture(ev, kc, bk)
		get_viewport().set_input_as_handled()
		return

	# Fullscreen toggle (F11 / Alt+Enter): switches windowed/fullscreen classic font without losing state
	if kc == KEY_F11 or (ev.alt_pressed and (kc == KEY_ENTER or kc == KEY_KP_ENTER)):
		_toggle_fullscreen_mode()
		get_viewport().set_input_as_handled()
		return

	# Tab (or rebound arrange key): Cycles menu/map arrangements on fortress main view
	# without cancelling active cursor/menu modes, moving cursor, changing z, unpausing,
	# dismissing announcement boxes, or altering follow target.
	if not _is_options_flow_open() and not menu.is_fullscreen() and not (sid == "status" and not str(ui_state.get("status_subscreen", "")).is_empty()) and bk == menu.get_binding("main_arrange", "Tab"):
		_cycle_menu_arrangement()
		get_viewport().set_input_as_handled()
		return

	# Global Escape / menu_back:
	# - When a designation/stockpile/export box anchor is active, Esc cancels the anchor first.
	# - When inside Options root, Esc returns to play with identical pre-options state.
	# - When any menu or submenu is open (depth > 1), backs out strictly ONE level.
	# - When NO menu is open (depth == 1, on main), Esc opens Options ONLY if bound to main_options.
	#   Never both closes a menu and opens Options in one press.
	var back_key: String = menu.get_binding("menu_back", "Esc")
	if kc == KEY_ESCAPE or (not back_key.is_empty() and bk == back_key):
		if bool(ui_state.get("box_anchor_active", false)):
			_clear_box_anchor()
			audio.play_sfx("select")
			_refresh_screen()
			get_viewport().set_input_as_handled()
			return
		if sid == "status" and not str(ui_state.get("status_subscreen", "")).is_empty():
			ui_state["status_subscreen"] = ""
			ui_state["status_tab_idx"] = 0
			ui_state["status_sub_list_idx"] = 0
			audio.play_sfx("select")
			_refresh_screen()
			get_viewport().set_input_as_handled()
			return
		if sid == "legends" and bool(ui_state.get("civ_legend_on", false)):
			ui_state["civ_legend_on"] = false
			_refresh_screen(); get_viewport().set_input_as_handled(); return
		if sid == "options":
			_close_options_and_continue()
			get_viewport().set_input_as_handled()
			return
		if menu.depth() > 1:
			_menu_pop_one()
			get_viewport().set_input_as_handled()
			return
		elif bk == menu.get_binding("main_options", "Esc"):
			_open_options_menu()
			get_viewport().set_input_as_handled()
			return
		return

	# F1-F8 (slots 0-7) and Shift+F1-F8 (slots 8-15): Jump to 16 named camera location bookmarks
	if not _is_options_flow_open() and kc >= KEY_F1 and kc <= KEY_F8:
		var slot: int = (kc - KEY_F1) + (8 if shift else 0)
		if sid == "hotkeys":
			menu.top()["list_index"] = slot
			_sync_ui_from_menu()
			_refresh_screen()
		else:
			_jump_to_bookmark(slot)
		return

	# Fullscreen screens on top of menu stack
	if menu.is_fullscreen():
		if sid == "glyphs":
			if bk == menu.get_binding("main_pause", "Space"):
				_toggle_pause()
			return
		if sid == "palette":
			if bk == menu.get_binding("main_pause", "Space"):
				_toggle_pause()
			elif hk == "<":
				_change_z(1)
			elif hk == ">":
				_change_z(-1)
			return
		if sid == "embark":
			_handle_embark_overlay_key(kc, hk)
			return

		# Mission report animated map keyboard controls (Space pause/resume, -/+/Left/Right step frames)
		if sid == "reports_detail" and _handle_mission_detail_map_key(kc, hk):
			get_viewport().set_input_as_handled()
			return

		# Classic - + / * and Up/Down list navigation (NO PgUp/PgDn, NO universal search)
		if menu.has_list():
			var fs_nav: Dictionary = MenuSystem.decode_list_nav(kc, hk, true)
			if not fs_nav.is_empty():
				_step_current_list(int(fs_nav["dir"]), bool(fs_nav["page"]))
				return

		# Screen-specific Enter / Left-Right / numeric slot handling
		if sid == "options" or sid == "options_music":
			var opt_entries: Array[Dictionary] = MenuSystem.get_screen_entries(sid, sim, ui_state)
			var opt_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, maxi(0, opt_entries.size() - 1))
			var sel_opt: Dictionary = opt_entries[opt_idx] if not opt_entries.is_empty() else {}
			if str(sel_opt.get("action", "")) == "options_step_music_volume":
				if kc == KEY_LEFT or kc == KEY_KP_4:
					_options_step_music_volume(-1)
					return
				if kc == KEY_RIGHT or kc == KEY_KP_6:
					_options_step_music_volume(1)
					return
			if kc == KEY_ENTER or kc == KEY_KP_ENTER:
				if not sel_opt.is_empty():
					if not bool(sel_opt.get("available", true)):
						ui_state["options_status_msg"] = str(sel_opt.get("reason", "Unavailable."))
						ui_state["options_status_fg"] = CP437.DGRAY
						audio.play_sfx("fail")
						_refresh_screen()
					else:
						_run_menu_action(str(sel_opt["action"]))
				return
		elif sid == "options_keybindings":
			if kc == KEY_ENTER or kc == KEY_KP_ENTER:
				ui_state["keybind_capture_active"] = true
				ui_state["keybind_status_msg"] = ""
				audio.play_sfx("select")
				_refresh_screen()
				return
		elif sid == "hotkeys":
			if kc >= KEY_1 and kc <= KEY_8:
				var top_hk: Dictionary = menu.top()
				top_hk["list_index"] = (kc - KEY_1) + (8 if shift else 0)
				MenuSystem.clamp_list(top_hk, CameraState.BOOKMARK_COUNT, int(top_hk.get("page_size", 16)))
				_sync_ui_from_menu()
				audio.play_sfx("select")
				_refresh_screen()
				return
			if kc == KEY_ENTER or kc == KEY_KP_ENTER:
				_dispatch_screen_hotkey("hotkeys", "z")
				return
		elif sid == "units":
			if kc == KEY_LEFT or kc == KEY_KP_4:
				_units_remember_selection()
				ui_state["units_tab"] = (int(ui_state.get("units_tab", 0)) + 3) % 4
				menu.top()["list_index"] = _units_recall_selection()
				menu.top()["scroll_offset"] = 0
				audio.play_sfx("select")
				_refresh_screen()
				return
			if kc == KEY_RIGHT or kc == KEY_KP_6:
				_units_remember_selection()
				ui_state["units_tab"] = (int(ui_state.get("units_tab", 0)) + 1) % 4
				menu.top()["list_index"] = _units_recall_selection()
				menu.top()["scroll_offset"] = 0
				audio.play_sfx("select")
				_refresh_screen()
				return
		elif sid == "view_units":
			if kc == KEY_ENTER or kc == KEY_KP_ENTER:
				# Prompt 16.1 sixth route: Enter View Activity/job
				# (ref 63), distinct from z profile. Esc returns
				# to same v tile/tab (menu stack).
				if str(ui_state.get("view_unit_tab", "g")) == "g":
					_menu_push("jobs", {"list_index": 0})
				return
		elif sid == "unit_detail":
			if kc == KEY_ENTER or kc == KEY_KP_ENTER:
				var ud_data: Dictionary = menu.top().get("data", {})
				_menu_push("unit_thoughts", {"list_index": 0, "scroll_offset": 0, "data": {"unit_id": int(ud_data.get("unit_id", 0))}})
				return
		elif sid == "jobs":
			if kc == KEY_ENTER or kc == KEY_KP_ENTER:
				_jobs_zoom_selected()
				return
		elif sid == "announcements":
			if kc == KEY_ENTER or kc == KEY_KP_ENTER: # 12.20 footer: Enter only
				_announcements_zoom_selected()
				get_viewport().set_input_as_handled()
				return
		elif sid == "reports":
			if kc == KEY_ENTER or kc == KEY_KP_ENTER:
				_reports_open_selected()
				get_viewport().set_input_as_handled()
				return
			if hk == "z" or (kc == KEY_Z and not shift):
				_reports_zoom_selected()
				get_viewport().set_input_as_handled()
				return
		elif sid == "reports_detail":
			if hk == "z" or (kc == KEY_Z and not shift):
				_reports_detail_zoom()
				get_viewport().set_input_as_handled()
				return
		elif sid == "legends":
			if hk == "w":
				ui_state["civ_subtab"] = "world"
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return
			elif hk == "c":
				ui_state["civ_subtab"] = "civs"
				menu.top()["list_index"] = 0
				menu.top()["scroll_offset"] = 0
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return
			elif hk == "p":
				ui_state["civ_subtab"] = "people"
				menu.top()["list_index"] = 0
				menu.top()["scroll_offset"] = 0
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return
			elif hk == "a":
				ui_state["civ_subtab"] = "artifacts"
				menu.top()["list_index"] = 0
				menu.top()["scroll_offset"] = 0
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return
			elif hk == "m":
				ui_state["civ_subtab"] = "missions"
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return
			elif hk == "n":
				ui_state["civ_subtab"] = "news"
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return
			elif hk == "h" and str(ui_state.get("civ_subtab", "world")) == "world":
				ui_state["civ_holdings_on"] = not bool(ui_state.get("civ_holdings_on", false))
				audio.play_sfx("select"); _refresh_screen(); get_viewport().set_input_as_handled(); return
			elif hk == "l" and str(ui_state.get("civ_subtab", "world")) == "world":
				ui_state["civ_legend_on"] = not bool(ui_state.get("civ_legend_on", false))
				audio.play_sfx("select"); _refresh_screen(); get_viewport().set_input_as_handled(); return
			elif hk == "y": # centre on fort; subtab/toggles unchanged (genuine)
				pass
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return
			if kc == KEY_ENTER or kc == KEY_KP_ENTER:
				if not sim.legends_entries.is_empty():
					var lidx: int = clampi(int(menu.top()["list_index"]), 0, sim.legends_entries.size() - 1)
					var entry: Dictionary = sim.legends_entries[lidx]
					sim.legends_visited[str(entry["id"])] = true
					audio.play_sfx("select")
					_refresh_screen()
				return

		elif sid == "status":
			const StatusMain19 = preload("res://scripts/status_main_screen.gd")
			var STATUS_TABS: Array[String] = [""]
			STATUS_TABS.append_array(StatusMain19.tabs(sim.creatures))
			var cur_tidx: int = clampi(int(ui_state.get("status_tab_idx", 0)), 0, STATUS_TABS.size() - 1)
			# Prompt 19.10 precedence (restored audit2; arena commit dropped it):
			# inside a z sub-screen Tab/Left/Right do only their local job.
			const Chrome19 = preload("res://scripts/status_subscreens_chrome.gd")
			var sub_now: String = str(ui_state.get("status_subscreen", ""))
			var prec_key: String = "Tab" if kc == KEY_TAB else ("Left" if kc in [KEY_LEFT, KEY_KP_4] else ("Right" if kc in [KEY_RIGHT, KEY_KP_6] else ""))
			if not sub_now.is_empty() and not prec_key.is_empty() and not Chrome19.is_local_action(sub_now, prec_key):
				get_viewport().set_input_as_handled(); return
			var tab_step: int = 0
			if kc == KEY_TAB and str(ui_state.get("status_subscreen", "")) == "stocks":
				ui_state["status_stocks_mode"] = "single" if str(ui_state.get("status_stocks_mode", "grouped")) != "single" else "grouped"
				ui_state["status_stocks_single_idx"] = 0
				audio.play_sfx("select"); _refresh_screen()
				get_viewport().set_input_as_handled(); return
			elif kc == KEY_TAB and str(ui_state.get("status_subscreen", "")) in ["kitchen", "stone"]:
				tab_step = 0 # Prompt 19.1: Tab changes kitchen category
			elif kc == KEY_TAB:
				tab_step = -1 if shift else 1
			elif (kc == KEY_LEFT or kc == KEY_KP_4 or kc == KEY_RIGHT or kc == KEY_KP_6) and str(ui_state.get("status_subscreen", "")) == "animals":
				ui_state["status_animals_view"] = 1 - int(ui_state.get("status_animals_view", 0))
				ui_state["status_sub_list_idx"] = 0
				audio.play_sfx("select"); _refresh_screen()
				get_viewport().set_input_as_handled(); return
			elif (kc == KEY_LEFT or kc == KEY_KP_4) and str(ui_state.get("status_subscreen", "")) != "stone":
				tab_step = -1
			elif (kc == KEY_RIGHT or kc == KEY_KP_6) and str(ui_state.get("status_subscreen", "")) != "stone":
				tab_step = 1
			if tab_step != 0:
				var next_tidx: int = (cur_tidx + tab_step + STATUS_TABS.size()) % STATUS_TABS.size()
				ui_state["status_tab_idx"] = next_tidx
				ui_state["status_subscreen"] = STATUS_TABS[next_tidx]
				ui_state["status_sub_list_idx"] = 0
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return

			var sub_s: String = str(ui_state.get("status_subscreen", ""))
			if sub_s == "health" and hk == "r":
				# D_STATUS_OVERALL_HEALTH_RECENTER r: zoom to patient.
				const Health19z = preload("res://scripts/health_screen.gd")
				var hrows: Array = Health19z.rows(sim.creatures)
				if not hrows.is_empty():
					var hsel: int = clampi(int(ui_state.get("status_sub_list_idx", 0)), 0, hrows.size() - 1)
					var hp: Vector3i = hrows[hsel]["pos"]
					sim.camera.center_on(hp.x, hp.y, sim.world)
					sim.camera.z = hp.z
					_menu_pop_one()
				audio.play_sfx("select"); _refresh_screen()
				get_viewport().set_input_as_handled(); return
			if sub_s.is_empty():
				if hk == "B":
					# Prompt 19.1: kitchen entry is z then B.
					ui_state["status_tab_idx"] = 2
					ui_state["status_subscreen"] = "kitchen"
					ui_state["status_sub_list_idx"] = 0
					audio.play_sfx("select")
					_refresh_screen()
					get_viewport().set_input_as_handled()
					return
				if kc == KEY_ENTER or kc == KEY_KP_ENTER:
					ui_state["status_tab_idx"] = 1
					ui_state["status_subscreen"] = "animals"
					ui_state["status_sub_list_idx"] = 0
					audio.play_sfx("select")
					_refresh_screen()
					get_viewport().set_input_as_handled()
					return
			else:
				var s_nav: Dictionary = MenuSystem.decode_list_nav(kc, hk, true)
				if not s_nav.is_empty():
					var delta_s: int = int(s_nav["dir"]) * (10 if bool(s_nav["page"]) else 1)
					ui_state["status_sub_list_idx"] = maxi(0, int(ui_state.get("status_sub_list_idx", 0)) + delta_s)
					audio.play_sfx("select")
					_refresh_screen()
					get_viewport().set_input_as_handled()
					return
				if sub_s == "kitchen":
					# Prompt 19.1 ref47: Tab changes category, c/b toggle
					# real permissions (no invented 1-4 category keys).
					if kc == KEY_TAB:
						var kstep: int = -1 if shift else 1
						ui_state["status_kitchen_cat"] = (int(ui_state.get("status_kitchen_cat", 0)) + kstep + 4) % 4
						ui_state["status_sub_list_idx"] = 0
						audio.play_sfx("select")
						_refresh_screen()
						get_viewport().set_input_as_handled()
						return
					elif hk in ["c", "b"]:
						const Kitchen19 = preload("res://scripts/kitchen_permissions.gd")
						var krows: Array = Kitchen19.rows(sim.items, sim.kitchen_permissions, int(ui_state.get("status_kitchen_cat", 0)), 1)
						if not krows.is_empty():
							var ksel: int = clampi(int(ui_state.get("status_sub_list_idx", 0)), 0, krows.size() - 1)
							sim.toggle_kitchen_permission(str(krows[ksel]["definition_id"]), "cook" if hk == "c" else "brew")
						audio.play_sfx("select")
						_refresh_screen()
						get_viewport().set_input_as_handled()
						return
				elif sub_s == "stone":
					# Prompt 19.2 ref48: Tab Stone type, Enter Set toggle.
					if kc == KEY_TAB:
						ui_state["status_stone_cat"] = (int(ui_state.get("status_stone_cat", 0)) + 1) % 2
						ui_state["status_sub_list_idx"] = 0
						ui_state["status_stone_reaction_idx"] = 0
						audio.play_sfx("select")
						_refresh_screen()
						get_viewport().set_input_as_handled()
						return
					elif kc == KEY_LEFT or kc == KEY_RIGHT:
						var rstep: int = -1 if kc == KEY_LEFT else 1
						ui_state["status_stone_reaction_idx"] = maxi(0, int(ui_state.get("status_stone_reaction_idx", 0)) + rstep)
						audio.play_sfx("select")
						_refresh_screen()
						get_viewport().set_input_as_handled()
						return
					elif kc == KEY_ENTER or kc == KEY_KP_ENTER:
						const Stone19 = preload("res://scripts/stone_permissions.gd")
						var srows: Array = Stone19.rows(sim.stone_permissions, int(ui_state.get("status_stone_cat", 0)), sim.present_layer_stones())
						if not srows.is_empty():
							var ssel: int = clampi(int(ui_state.get("status_sub_list_idx", 0)), 0, srows.size() - 1)
							sim.toggle_stone_restriction(str(srows[ssel]["definition_id"]))
						audio.play_sfx("select")
						_refresh_screen()
						get_viewport().set_input_as_handled()
						return
				elif sub_s == "animals":
					if kc == KEY_ENTER or kc == KEY_KP_ENTER or hk in ["b", "x", "t", "w", "h"]:
						const Animals19 = preload("res://scripts/animals_screen.gd")
						var arows: Array = Animals19.rows(sim.creatures, int(ui_state.get("status_animals_view", 0)))
						if not arows.is_empty():
							var asel: int = clampi(int(ui_state.get("status_sub_list_idx", 0)), 0, arows.size() - 1)
							var act: String = "adoption" if kc in [KEY_ENTER, KEY_KP_ENTER] else {"b": "slaughter", "x": "geld", "t": "trainer", "w": "war", "h": "hunting"}[hk]
							sim.toggle_animal_action(int(arows[asel]["id"]), act)
						audio.play_sfx("select")
						_refresh_screen()
						get_viewport().set_input_as_handled()
						return
				elif sub_s == "stocks":
					if hk in ["m", "f", "d", "h", "z", "v"]:
						# Prompt 19.5: flags group/single; z/v single only.
						const Anat19 = preload("res://scripts/status_anatomy_stocks.gd")
						var mode19: String = str(ui_state.get("status_stocks_mode", "grouped"))
						var rows19: Array = Anat19.grouped_rows(sim.items)
						var sel19: int = clampi(int(ui_state.get("status_sub_list_idx", 0)), 0, maxi(0, rows19.size() - 1))
						var ids19: Array = rows19[sel19].get("item_ids", []) if not rows19.is_empty() else []
						if mode19 == "single" and not rows19.is_empty():
							var singles19: Array = Anat19.single_rows(sim.items, str(rows19[sel19]["label"]))
							var sidx19: int = clampi(int(ui_state.get("status_stocks_single_idx", 0)), 0, maxi(0, singles19.size() - 1))
							ids19 = [int(singles19[sidx19]["id"])] if not singles19.is_empty() else []
						if hk in ["m", "f", "d", "h"]:
							Anat19.apply_flag(sim.items, ids19, hk)
						elif hk in ["z", "v"] and Anat19.zoom_view_allowed(mode19) and not ids19.is_empty():
							var it19: Dictionary = sim.get_item_by_id(int(ids19[0]))
							if not it19.is_empty():
								sim.camera.z = clampi(int(it19.get("z", sim.camera.z)), 0, sim.world.depth - 1)
								ui_state["cursor_x"] = int(it19.get("x", 0))
								ui_state["cursor_y"] = int(it19.get("y", 0))
								_center_camera_on(int(it19.get("x", 0)), int(it19.get("y", 0)))
								ui_state["status_subscreen"] = ""
								ui_state["status_tab_idx"] = 0
								_menu_pop_one()
						audio.play_sfx("select")
						_refresh_screen()
						get_viewport().set_input_as_handled()
						return
				elif sub_s == "justice":
					if kc == KEY_ENTER or kc == KEY_KP_ENTER or hk in ["i", "c"]:
						audio.play_sfx("select")
						_refresh_screen()
						get_viewport().set_input_as_handled()
						return
				# Consume unhandled keys on status subscreens so they never leak to rename prompts
				get_viewport().set_input_as_handled()
				return

		elif sid == "stockpile_settings":
			var cat_idx_sp: int = clampi(int(menu.top().get("list_index", 0)), 0, 17)
			if not (ui_state.get("stockpile_cat_enabled", null) is Dictionary):
				ui_state["stockpile_cat_enabled"] = {}
			var sp_en: Dictionary = ui_state["stockpile_cat_enabled"]
			if hk == "e" or hk == "a":
				sp_en[cat_idx_sp] = true
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return
			elif hk == "d" or hk == "b":
				sp_en[cat_idx_sp] = false
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return
			elif kc == KEY_ENTER or kc == KEY_KP_ENTER:
				var cur_en: bool = bool(sp_en.get(cat_idx_sp, true))
				sp_en[cat_idx_sp] = not cur_en
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return
			elif kc == KEY_LEFT or kc == KEY_KP_4:
				ui_state["stockpile_col"] = 0
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return
			elif kc == KEY_RIGHT or kc == KEY_KP_6:
				ui_state["stockpile_col"] = 1
				audio.play_sfx("select")
				_refresh_screen()
				get_viewport().set_input_as_handled()
				return

		elif sid == "rooms":
			if kc == KEY_ENTER or kc == KEY_KP_ENTER or hk == "q" or hk == "t":
				var r_idx: int = int(menu.top().get("list_index", 0))
				var r_entries: Array[Dictionary] = FortressRenderer.get_rooms_building_list(sim)
				if not r_entries.is_empty():
					var r_sel: Dictionary = r_entries[clampi(r_idx, 0, r_entries.size() - 1)]
					var rx_w: int = int(r_sel.get("x", sim.world.camp_x))
					var ry_w: int = int(r_sel.get("y", sim.world.camp_y))
					var rz_w: int = clampi(int(r_sel.get("z", sim.world.surface_z)), 0, sim.world.depth - 1)
					sim.camera.z = rz_w
					ui_state["cursor_x"] = rx_w
					ui_state["cursor_y"] = ry_w
					_center_camera_on(rx_w, ry_w)
					_menu_pop_one()
					if hk == "t":
						_menu_push("building_items")
					else:
						_menu_push("building_query")
					get_viewport().set_input_as_handled()
					return

		# Strictly case-sensitive per-screen hotkey dispatch
		_dispatch_screen_hotkey(sid, bk)
		return

	# --- Map / Right-Column Screens ---

	# Side-panel Hot Keys (H): Up/Down, 1-8, Enter work directly in the 3-pane side menu
	if sid == "hotkeys":
		var hk_nav: Dictionary = MenuSystem.decode_list_nav(kc, hk, true)
		if not hk_nav.is_empty():
			_step_current_list(int(hk_nav["dir"]), bool(hk_nav["page"]))
			return
		if kc >= KEY_1 and kc <= KEY_8:
			var top_hk2: Dictionary = menu.top()
			top_hk2["list_index"] = (kc - KEY_1) + (8 if shift else 0)
			MenuSystem.clamp_list(top_hk2, CameraState.BOOKMARK_COUNT, int(top_hk2.get("page_size", 16)))
			_sync_ui_from_menu()
			audio.play_sfx("select")
			_refresh_screen()
			return
		if kc == KEY_ENTER or kc == KEY_KP_ENTER:
			_dispatch_screen_hotkey("hotkeys", "z")
			return

	# Z-level up/down: < and > (strictly < and >, never . which is One-Step)
	if hk == "<":
		_change_z(1)
		return
	if hk == ">":
		_change_z(-1)
		return

	# Alt+= / Alt+- : sim FPS cap only, graphical cap independent (Prompt 14)
	if ev.alt_pressed and (hk == "=" or hk == "+" or kc == KEY_EQUAL or kc == KEY_KP_ADD):
		_adjust_sim_cap(1)
		return
	if ev.alt_pressed and (hk == "-" or kc == KEY_MINUS or kc == KEY_KP_SUBTRACT):
		_adjust_sim_cap(-1)
		return

	# Space (or rebound pause key): Pause / Resume directly without opening a menu
	if not _is_options_flow_open() and bk == menu.get_binding("main_pause", "Space"):
		_toggle_pause()
		return

	# . (or rebound one-step key): One-Step directly from main view without opening a menu
	if bk == menu.get_binding("main_one_step", "."): # 14.14: . steps in every fortress mode, stays
		_one_step_simulation()
		return

	# Classic - + / * handling on right-column screens:
	#   - notes: steps symbol/forecolor/backcolor
	#   - has_list right-column submenus: steps/pages the submenu list
	#   - main (no list): +/- adjusts simulation speed
	if sid == "notes":
		var n_step: Dictionary = MenuSystem.decode_list_nav(kc, hk, false)
		if not n_step.is_empty():
			_notes_step_symbol(int(n_step["dir"]), bool(n_step["page"]))
			return
	elif menu.has_list():
		var rc_nav: Dictionary = MenuSystem.decode_list_nav(kc, hk, false)
		if not rc_nav.is_empty():
			_step_current_list(int(rc_nav["dir"]), bool(rc_nav["page"]))
			return
	elif sid == "main":
		if hk == "+" or hk == "=" or kc == KEY_KP_ADD:
			_speed_idx = mini(SPEED_STEPS.size() - 1, _speed_idx + 1)
			audio.play_sfx("select")
			_refresh_screen()
			return
		if hk == "-" or kc == KEY_KP_SUBTRACT:
			_speed_idx = maxi(0, _speed_idx - 1)
			audio.play_sfx("select")
			_refresh_screen()
			return

	# Arrow keys & Numpad 1-9: tile-by-tile pan or Shift+10-tile fast-pan (cancels follow mode)
	var pan_dir: Vector2i = _get_pan_direction(kc)
	if pan_dir != Vector2i.ZERO:
		_pan_by_direction(pan_dir, shift)
		return

	# Screen-specific Enter / numeric actions
	if sid == "options_export_image":
		if kc == KEY_ENTER or kc == KEY_KP_ENTER:
			_export_image_confirm_corner()
			return
	elif sid == "designate":
		if kc == KEY_ENTER or kc == KEY_KP_ENTER:
			_confirm_cursor_tool()
			return
		if hk in ["1", "2", "3", "4", "5", "6", "7"]:
			ui_state["desig_priority"] = int(hk)
			audio.play_sfx("select")
			_refresh_screen()
			return
		if hk == "-" or kc == KEY_KP_SUBTRACT:
			ui_state["desig_priority"] = clampi(int(ui_state.get("desig_priority", 4)) - 1, 1, 7)
			audio.play_sfx("select")
			_refresh_screen()
			return
		if hk == "+" or hk == "=" or kc == KEY_KP_ADD:
			ui_state["desig_priority"] = clampi(int(ui_state.get("desig_priority", 4)) + 1, 1, 7)
			audio.play_sfx("select")
			_refresh_screen()
			return
		if hk == "a" and bool(ui_state.get("desig_tool_selected", false)) and str(ui_state.get("sub_tool", "")) in ["mine", "up_stair", "down_stair", "ud_stair", "up_ramp"]: # genuine: a-line mine/stair/ramp only, absent channel
			ui_state["desig_automining"] = not bool(ui_state.get("desig_automining", false))
			audio.play_sfx("select")
			_refresh_screen()
			return
	elif sid == "stockpile" or sid == "build_place":
		if kc == KEY_ENTER or kc == KEY_KP_ENTER:
			_confirm_cursor_tool()
			return
	elif sid == "zones":
		if kc == KEY_ENTER or kc == KEY_KP_ENTER:
			ui_state["zones_placing"] = not bool(ui_state.get("zones_placing", false))
			audio.play_sfx("select")
			_refresh_screen()
			return
	elif sid == "build_root":
		if kc == KEY_ENTER or kc == KEY_KP_ENTER:
			var br_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, maxi(0, FortressRenderer.BUILD_ROOT_ITEMS.size() - 1))
			var br_item: Dictionary = FortressRenderer.BUILD_ROOT_ITEMS[br_idx]
			var br_act: String = str(br_item.get("action", ""))
			if not br_act.is_empty():
				_run_menu_action(br_act)
			return
	elif sid in ["build_workshops", "build_furnaces", "build_furniture", "build_constructions"]:
		if kc == KEY_ENTER or kc == KEY_KP_ENTER:
			var b_entries: Array[Dictionary] = MenuSystem.get_screen_entries(sid, sim, ui_state)
			var b_count: int = _get_screen_list_count(sid)
			if b_count > 0:
				var bi: int = clampi(int(menu.top()["list_index"]), 0, b_count - 1)
				if bi < b_entries.size():
					_run_menu_action(str(b_entries[bi]["action"]))
			return
	elif sid == "look":
		# Prompt 15.1/15.2: +-*/ browse/page, Enter detail, f/d/m/h flags, F follow.
		var _lp = preload("res://scripts/look_panel.gd")
		var _lm = preload("res://scripts/look_mode.gd")
		var _la = preload("res://scripts/look_action_keys.gd")
		var _ents: Array = _lm.entries(sim, renderer, int(ui_state.get("cursor_x", sim.world.camp_x)), int(ui_state.get("cursor_y", sim.world.camp_y)), sim.camera.z)
		var _sel: int = clampi(int(menu.top().get("list_index", 0)), 0, maxi(0, _ents.size() - 1))
		if hk in ["+", "-", "*", "/"]:
			menu.top()["list_index"] = _la.page_move(_sel, hk, _ents.size(), terminal.rows if terminal != null else 25); _refresh_screen(); return
		if hk in ["f", "d", "m", "h"] and not _ents.is_empty() and _la.action_allowed(hk, str(_ents[_sel].get("kind", "")), str(_ents[_sel].get("label", "")) == "Unexplored", false):
			_lp.toggle_flag(sim, _ents[_sel], hk); _refresh_screen(); return
		if hk == "F" and not _ents.is_empty() and _la.action_allowed(hk, str(_ents[_sel].get("kind", "")), false, false):
			_follow_unit_at_cursor(); _refresh_screen(); return
		if (kc == KEY_ENTER or kc == KEY_KP_ENTER) and not _ents.is_empty():
			var _t: Dictionary = _lm.detail_target(_ents[_sel])
			if bool(_t.get("open", false)) and str(_t.get("kind","")) == "creature":
				_menu_push("unit_detail", {"data": {"unit_id": int(_t.get("id", 0))}})
			return

	# Strictly case-sensitive per-screen hotkey dispatch (from single-source-of-truth bindings)
	if _dispatch_screen_hotkey(sid, bk):
		return

	# Utility hotkeys (classic-visible settings only; debug hatch deleted Prompt 6.11)
	if hk == "O":
		_toggle_varied_ground_tiles()
		return
	if hk == "F" or hk == "[":
		_toggle_flow_amounts()
		return
	if hk == "S":
		_save_game()
		return
	if hk == "L":
		_load_game()
		return
	if hk == "M":
		audio.toggle_mute()
		_refresh_screen()
		return


func _toggle_fullscreen_mode() -> void:
	var cur_mode: int = DisplayServer.window_get_mode()
	var going_fs: bool = (cur_mode != DisplayServer.WINDOW_MODE_FULLSCREEN and cur_mode != DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if going_fs else DisplayServer.WINDOW_MODE_WINDOWED)
	if terminal != null:
		terminal.apply_window_mode_font(going_fs)
	_on_terminal_resized()


# --- Points / Notes / Patrol Routes (Classic DF 0.47.05 N Menu) ---

func _open_notes_mode() -> void:
	if text_entry != null and text_entry.active:
		text_entry.close()
	ui_state["text_edit_active"] = false
	ui_state["text_edit_target"] = ""
	_menu_push("notes")


## Opens the single shared TextEntry component for any catalogue field.
func _open_text_entry(
	field_id: String,
	initial_value: String,
	ctx: Dictionary = {},
	custom_label: String = "",
	custom_fallback: String = ""
) -> void:
	text_entry.open(field_id, initial_value, ctx, custom_label, custom_fallback)
	ui_state["text_edit_active"] = true
	ui_state["text_edit_target"] = field_id
	audio.play_sfx("select")
	_refresh_screen()


func _handle_text_entry_event(ev: InputEventKey) -> void:
	var res: Dictionary = text_entry.handle_key_event(ev)
	var act: String = str(res.get("action", "none"))
	match act:
		"cancel":
			ui_state["text_edit_active"] = false
			ui_state["text_edit_target"] = ""
			audio.play_sfx("select")
			_refresh_screen()
		"confirm":
			ui_state["text_edit_active"] = false
			ui_state["text_edit_target"] = ""
			_commit_text_entry(str(res.get("field_id", "")), str(res.get("value", "")), res.get("context", {}))
		"regenerate":
			var fid: String = str(res.get("field_id", ""))
			var cand: String = NameGenerator.generate_for_field(fid, sim.rng_names)
			if not cand.is_empty():
				text_entry.set_candidate(cand)
				audio.play_sfx("select")
			_refresh_screen()
		"rejected":
			audio.play_sfx("fail")
			_refresh_screen()
		"edited":
			_refresh_screen()


func _commit_text_entry(field_id: String, value: String, ctx: Dictionary) -> void:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	var scope: String = str(ctx.get("scope", "live"))

	if scope == "create_world":
		match field_id:
			"world_name":
				create_world_cfg["world_name"] = value
				create_world_cfg["world_name_custom"] = true
			"world_seed":
				create_world_cfg["seed_str"] = value
				create_world_cfg["seed"] = Simulation.parse_seed_string(value, int(create_world_cfg.get("seed", 1337)))
				if not bool(create_world_cfg.get("world_name_custom", false)):
					var crng := SeededRng.new(int(create_world_cfg["seed"]), 404)
					create_world_cfg["world_name"] = NameGenerator.generate_world_name(crng)
		audio.play_sfx("order")
		_refresh_screen()
		return

	if scope == "advanced_world":
		match field_id:
			"param_title":
				var sets5: Array = adv_world_cfg.get("param_sets", [])
				var idx5: int = clampi(int(adv_world_cfg.get("preset_idx", 0)), 0, maxi(0, sets5.size() - 1))
				if not sets5.is_empty():
					sets5[idx5]["title"] = value
					adv_world_cfg["preset_title"] = value
					adv_world_cfg["param_sets"] = sets5
			"param_value":
				var sets6: Array = adv_world_cfg.get("param_sets", [])
				var idx6: int = clampi(int(adv_world_cfg.get("preset_idx", 0)), 0, maxi(0, sets6.size() - 1))
				var defs6: Array = WorldGenParamsOwner.param_defs()
				var pidx6: int = clampi(int(adv_world_cfg.get("param_idx", 0)), 0, defs6.size() - 1)
				if not sets6.is_empty():
					if WorldGenParamsOwner.set_typed(sets6[idx6], defs6[pidx6], value):
						adv_world_cfg["param_sets"] = sets6
					else:
						adv_world_cfg["status_msg"] = "Value not accepted."
			"world_name_custom":
				var sets7: Array = adv_world_cfg.get("param_sets", [])
				var idx7: int = clampi(int(adv_world_cfg.get("preset_idx", 0)), 0, maxi(0, sets7.size() - 1))
				if not sets7.is_empty():
					sets7[idx7]["values"]["CUSTOM_NAME"] = value
					adv_world_cfg["param_sets"] = sets7
				adv_world_cfg["world_name"] = value
				adv_world_cfg["world_name_custom"] = true
			"world_name":
				adv_world_cfg["world_name"] = value
				adv_world_cfg["world_name_custom"] = true
			"world_seed":
				adv_world_cfg["seed_str"] = value
				adv_world_cfg["seed"] = Simulation.parse_seed_string(value, int(adv_world_cfg.get("seed", 2048)))
				if not bool(adv_world_cfg.get("world_name_custom", false)):
					var arng := SeededRng.new(int(adv_world_cfg["seed"]), 404)
					adv_world_cfg["world_name"] = NameGenerator.generate_world_name(arng)
		audio.play_sfx("order")
		_refresh_screen()
		return

	if scope == "embark":
		var cfg: Dictionary = ui_state["embark_cfg"]
		match field_id:
			"world_name":
				cfg["world_name"] = value
				cfg["world_name_custom"] = true
			"fortress_name":
				cfg["fortress_name"] = value
				cfg["fortress_name_custom"] = true
			"group_name":
				cfg["group_name"] = value
				cfg["group_name_custom"] = true
			"world_seed":
				cfg["seed_str"] = value
				cfg["seed"] = Simulation.parse_seed_string(value, int(cfg.get("seed", 1337)))
				_refresh_embark_generated_names(false)
		audio.play_sfx("order")
		_refresh_screen()
		return

	match field_id:
		"fortress_name":
			var fn: String = sim.set_fortress_name(value)
			sim.add_announcement("Fortress renamed to \"%s\"." % fn, CP437.LIGHT_CYAN)
			audio.play_sfx("order")
		"group_name":
			var gn: String = sim.set_group_name(value)
			sim.add_announcement("Fortress group renamed to \"%s\"." % gn, CP437.LIGHT_CYAN)
			audio.play_sfx("order")
		"world_name":
			var wn: String = sim.set_world_name(value)
			sim.add_announcement("World renamed to \"%s\"." % wn, CP437.LIGHT_CYAN)
			audio.play_sfx("order")
		"adventurer_name":
			var an: String = sim.set_adventurer_name(value)
			sim.add_announcement("Adventurer renamed to \"%s\"." % an, CP437.LIGHT_CYAN)
			audio.play_sfx("order")
		"dwarf_nickname", "animal_name":
			var cid: int = int(ctx.get("creature_id", 0))
			var c: Dictionary = sim.set_creature_nickname(cid, value)
			if not c.is_empty():
				sim.add_announcement("Updated name for %s." % CreatureTable.format_creature_name(c), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"custom_profession":
			var cid2: int = int(ctx.get("creature_id", 0))
			var c2: Dictionary = sim.set_creature_custom_profession(cid2, value)
			if not c2.is_empty():
				sim.add_announcement("%s is now titled \"%s\"." % [
					CreatureTable.format_creature_name(c2),
					CreatureTable.get_display_profession(c2),
				], CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"note_name":
			var n: Dictionary = sim.set_note_name_at(cx, cy, cz, value)
			if not n.is_empty():
				sim.add_announcement("Note named \"%s\" at (%d,%d,Z%d)." % [str(n["name"]), cx, cy, cz], CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"note_text":
			var n2: Dictionary = sim.set_note_text_at(cx, cy, cz, value)
			if not n2.is_empty():
				sim.add_announcement("Updated text for note \"%s\"." % str(n2["name"]), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"patrol_route_name":
			var rid: int = int(ctx.get("route_id", 0))
			var rt: Dictionary = sim.rename_patrol_route(rid, value)
			if not rt.is_empty():
				sim.add_announcement("Renamed patrol route to \"%s\"." % str(rt["name"]), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"hotkey_name":
			var slot: int = int(ctx.get("slot", 0))
			var bm: Dictionary = sim.camera.rename_bookmark(slot, value)
			sim.add_announcement("Renamed %s to \"%s\"." % [CameraState.get_bookmark_key_label(slot), str(bm.get("name", ""))], CP437.LIGHT_CYAN)
			audio.play_sfx("order")
		"squad_name":
			var sq_id: int = int(ctx.get("squad_id", 0))
			var sq: Dictionary = sim.rename_squad(sq_id, value)
			if not sq.is_empty():
				sim.add_announcement("Renamed squad to \"%s\"." % str(sq["name"]), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"uniform_name":
			var un_id: int = int(ctx.get("uniform_id", 0))
			var un: Dictionary = sim.rename_uniform(un_id, value)
			if not un.is_empty():
				sim.add_announcement("Renamed uniform to \"%s\"." % str(un["name"]), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"burrow_name":
			var b_id: int = int(ctx.get("burrow_id", 0))
			var br: Dictionary = sim.rename_burrow(b_id, value)
			if not br.is_empty():
				sim.add_announcement("Renamed burrow to \"%s\"." % str(br["name"]), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"stockpile_name":
			var skind: String = str(ctx.get("stockpile_kind", ""))
			var sp: Dictionary = sim.rename_stockpile_def(skind, value)
			if not sp.is_empty():
				sim.add_announcement("Renamed stockpile to \"%s\"." % str(sp["name"]), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"zone_name":
			var z_id: int = int(ctx.get("zone_id", 0))
			var zn: Dictionary = sim.rename_zone(z_id, value)
			if not zn.is_empty():
				sim.add_announcement("Renamed zone to \"%s\"." % str(zn["name"]), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"location_name":
			var l_id: int = int(ctx.get("location_id", 0))
			var loc: Dictionary = sim.rename_location(l_id, value)
			if not loc.is_empty():
				sim.add_announcement("Renamed location to \"%s\"." % str(loc["name"]), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"building_name":
			var bld_id: int = int(ctx.get("building_id", 0))
			var bld: Dictionary = sim.rename_building(bld_id, value)
			if not bld.is_empty():
				sim.add_announcement("Building named \"%s\"." % str(bld["name"]), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"work_order_name":
			var wo_id: int = int(ctx.get("work_order_id", 0))
			var wo: Dictionary = sim.rename_work_order(wo_id, value)
			if not wo.is_empty():
				sim.add_announcement("Renamed work order to \"%s\"." % str(wo["name"]), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
		"macro_name":
			var m_id: int = int(ctx.get("macro_id", 0))
			var mc: Dictionary = sim.rename_macro(m_id, value)
			if not mc.is_empty():
				sim.add_announcement("Renamed macro to \"%s\"." % str(mc["name"]), CP437.LIGHT_CYAN)
				audio.play_sfx("order")
	_refresh_screen()


func _notes_place_at_cursor() -> void:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	if sim.has_note_at(cx, cy, cz):
		sim.add_announcement("A note already exists at (%d,%d,Z%d)." % [cx, cy, cz], CP437.LIGHT_GREY)
		audio.play_sfx("fail")
		_refresh_screen()
		return
	var note: Dictionary = sim.place_note(cx, cy, cz)
	if not note.is_empty():
		sim.add_announcement("Placed note \"%s\" at (%d,%d,Z%d)." % [str(note["name"]), cx, cy, cz], CP437.LIGHT_GREEN)
		audio.play_sfx("order")
	_refresh_screen()


func _notes_delete_at_cursor() -> void:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	if sim.delete_note_at(cx, cy, cz):
		sim.add_announcement("Deleted note at (%d,%d,Z%d)." % [cx, cy, cz], CP437.YELLOW)
		audio.play_sfx("select")
	else:
		audio.play_sfx("fail")
	_refresh_screen()


func _notes_begin_edit_name() -> void:
	var note: Dictionary = sim.get_note_at(int(ui_state["cursor_x"]), int(ui_state["cursor_y"]), sim.camera.z)
	if note.is_empty():
		audio.play_sfx("fail")
		return
	_open_text_entry("note_name", str(note.get("name", "")))


func _notes_begin_edit_text() -> void:
	var note: Dictionary = sim.get_note_at(int(ui_state["cursor_x"]), int(ui_state["cursor_y"]), sim.camera.z)
	if note.is_empty():
		audio.play_sfx("fail")
		return
	_open_text_entry("note_text", str(note.get("text", "")))


func _notes_step_symbol(dir: int, is_large: bool) -> void:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	var part: String = str(ui_state.get("note_edit_part", "symbol"))
	if sim.has_note_at(cx, cy, cz):
		sim.modify_note_symbol_at(cx, cy, cz, part, dir, is_large)
	else:
		sim.modify_default_note_symbol(part, dir, is_large)
	audio.play_sfx("select")
	_refresh_screen()


func _notes_adopt_symbol() -> void:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	var adopted: Dictionary = sim.adopt_note_defaults_from_tile(cx, cy, cz)
	if adopted.is_empty():
		audio.play_sfx("fail")
		return
	sim.add_announcement("Adopted default symbol %03d (%s on %s) for future notes." % [
		int(adopted["symbol"]),
		CP437.slot_name(int(adopted["fg"])),
		CP437.slot_name(int(adopted["bg"])),
	], CP437.LIGHT_CYAN)
	audio.play_sfx("order")
	_refresh_screen()


func _notes_open_routes() -> void:
	var r_idx: int = 0
	if not sim.patrol_routes.is_empty():
		r_idx = clampi(int(ui_state.get("route_index", 0)), 0, sim.patrol_routes.size() - 1)
	ui_state["route_index"] = r_idx
	ui_state["waypoint_index"] = 0
	_menu_push("notes_routes", {"list_index": r_idx})


func _routes_add() -> void:
	var route: Dictionary = sim.add_patrol_route()
	var new_i: int = maxi(0, sim.patrol_routes.size() - 1)
	ui_state["route_index"] = new_i
	ui_state["waypoint_index"] = 0
	if menu.current_id() == "notes_routes":
		menu.top()["list_index"] = new_i
		MenuSystem.clamp_list(menu.top(), sim.patrol_routes.size(), int(menu.top().get("page_size", 10)))
	sim.add_announcement("Added patrol route \"%s\"." % str(route["name"]), CP437.LIGHT_GREEN)
	audio.play_sfx("order")
	_refresh_screen()


func _routes_begin_edit() -> void:
	if sim.patrol_routes.is_empty():
		audio.play_sfx("fail")
		return
	var r_idx: int = clampi(int(ui_state.get("route_index", 0)), 0, sim.patrol_routes.size() - 1)
	ui_state["route_index"] = r_idx
	var wps: Array = sim.patrol_routes[r_idx].get("waypoints", [])
	var wp_i: int = clampi(int(ui_state.get("waypoint_index", 0)), 0, maxi(0, wps.size() - 1))
	ui_state["waypoint_index"] = wp_i
	_menu_push("notes_route_edit", {"list_index": wp_i})


func _routes_delete() -> void:
	if sim.patrol_routes.is_empty():
		audio.play_sfx("fail")
		return
	var r_idx: int = clampi(int(ui_state.get("route_index", 0)), 0, sim.patrol_routes.size() - 1)
	var rt: Dictionary = sim.patrol_routes[r_idx]
	var rname: String = str(rt["name"])
	if sim.delete_patrol_route(int(rt["id"])):
		var clamped_r: int = clampi(r_idx, 0, maxi(0, sim.patrol_routes.size() - 1))
		ui_state["route_index"] = clamped_r
		ui_state["waypoint_index"] = 0
		if menu.current_id() == "notes_routes":
			menu.top()["list_index"] = clamped_r
			MenuSystem.clamp_list(menu.top(), sim.patrol_routes.size(), int(menu.top().get("page_size", 10)))
		sim.add_announcement("Deleted patrol route \"%s\"." % rname, CP437.YELLOW)
		audio.play_sfx("select")
	_refresh_screen()


func _routes_begin_rename() -> void:
	if sim.patrol_routes.is_empty():
		audio.play_sfx("fail")
		return
	var r_idx: int = clampi(int(ui_state.get("route_index", 0)), 0, sim.patrol_routes.size() - 1)
	var rt: Dictionary = sim.patrol_routes[r_idx]
	_open_text_entry("patrol_route_name", str(rt["name"]), {"route_id": int(rt["id"])})


func _routes_center_waypoint() -> void:
	if sim.patrol_routes.is_empty():
		audio.play_sfx("fail")
		return
	var r_idx: int = clampi(int(ui_state.get("route_index", 0)), 0, sim.patrol_routes.size() - 1)
	var wps: Array = sim.patrol_routes[r_idx].get("waypoints", [])
	if wps.is_empty():
		audio.play_sfx("fail")
		return
	var wp_idx: int = clampi(int(ui_state.get("waypoint_index", 0)), 0, wps.size() - 1)
	ui_state["waypoint_index"] = wp_idx
	var wp: Dictionary = wps[wp_idx]
	sim.camera.clear_follow()
	sim.camera.z = clampi(int(wp["z"]), 0, sim.world.depth - 1)
	ui_state["cursor_x"] = clampi(int(wp["x"]), 0, sim.world.width - 1)
	ui_state["cursor_y"] = clampi(int(wp["y"]), 0, sim.world.height - 1)
	_center_camera_on(int(ui_state["cursor_x"]), int(ui_state["cursor_y"]))
	audio.play_sfx("select")
	_refresh_screen()


func _route_edit_add_waypoint() -> void:
	if sim.patrol_routes.is_empty():
		audio.play_sfx("fail")
		return
	var r_idx: int = clampi(int(ui_state.get("route_index", 0)), 0, sim.patrol_routes.size() - 1)
	var rid: int = int(sim.patrol_routes[r_idx]["id"])
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	var new_wp_idx: int = sim.add_route_waypoint(rid, cx, cy, cz)
	if new_wp_idx >= 0:
		ui_state["waypoint_index"] = new_wp_idx
		if menu.current_id() == "notes_route_edit":
			menu.top()["list_index"] = new_wp_idx
			var wps_sz: int = (sim.patrol_routes[r_idx].get("waypoints", []) as Array).size()
			MenuSystem.clamp_list(menu.top(), wps_sz, int(menu.top().get("page_size", 12)))
		sim.add_announcement("Added waypoint %d at (%d,%d,Z%d) to \"%s\"." % [
			new_wp_idx + 1, cx, cy, cz, str(sim.patrol_routes[r_idx]["name"])
		], CP437.LIGHT_GREEN)
		audio.play_sfx("order")
	_refresh_screen()


func _route_edit_delete_waypoint() -> void:
	if sim.patrol_routes.is_empty():
		audio.play_sfx("fail")
		return
	var r_idx: int = clampi(int(ui_state.get("route_index", 0)), 0, sim.patrol_routes.size() - 1)
	var rt: Dictionary = sim.patrol_routes[r_idx]
	var wps: Array = rt.get("waypoints", [])
	if wps.is_empty():
		audio.play_sfx("fail")
		return
	var wp_idx: int = clampi(int(ui_state.get("waypoint_index", 0)), 0, wps.size() - 1)
	if sim.delete_route_waypoint(int(rt["id"]), wp_idx):
		var new_w: int = clampi(wp_idx, 0, maxi(0, (rt["waypoints"] as Array).size() - 1))
		ui_state["waypoint_index"] = new_w
		if menu.current_id() == "notes_route_edit":
			menu.top()["list_index"] = new_w
			MenuSystem.clamp_list(menu.top(), (rt["waypoints"] as Array).size(), int(menu.top().get("page_size", 12)))
		sim.add_announcement("Deleted waypoint %d from \"%s\"." % [wp_idx + 1, str(rt["name"])], CP437.YELLOW)
		audio.play_sfx("select")
	_refresh_screen()


func _get_visible_units() -> Array[Dictionary]:
	var visible_units: Array[Dictionary] = []
	if sim == null or sim.world == null:
		return visible_units
	for c in sim.creatures:
		if sim.world.is_revealed(int(c["x"]), int(c["y"]), int(c["z"])):
			visible_units.append(c)
	return visible_units


func _units_zoom_selected() -> void:
	var utab: int = int(ui_state.get("units_tab", 0))
	var vis_units: Array[Dictionary] = FortressRenderer.get_units_for_tab(sim, utab)
	if vis_units.is_empty():
		sim.add_announcement("Zoom unavailable: no revealed units.", CP437.LIGHT_GREY)
		audio.play_sfx("fail")
		_refresh_screen()
		return
	var idx: int = clampi(int(menu.top()["list_index"]), 0, vis_units.size() - 1)
	var c: Dictionary = vis_units[idx]
	if not ListSharedKeysOwner.live(ListSharedKeysOwner.context(c, {}), "z"):
		var stale: Dictionary = StaleRowActionsOwner.resolve("units", "zoom", int(c.get("id", -1)), c)
		sim.add_announcement(str(stale.get("feedback", "That entry is no longer available.")), CP437.LIGHT_GREY)
		audio.play_sfx("fail")
		_refresh_screen()
		return
	# 17.2 captured exact: z lands in v View Units mode on unit.
	sim.camera.clear_follow()
	sim.camera.z = clampi(int(c["z"]), 0, sim.world.depth - 1)
	ui_state["cursor_x"] = int(c["x"])
	ui_state["cursor_y"] = int(c["y"])
	ui_state["view_unit_tab"] = "g"
	ui_state["view_unit_selected_id"] = int(c.get("id", -1))
	ui_state["view_anchor_x"] = int(c["x"])
	ui_state["view_anchor_y"] = int(c["y"])
	ui_state["view_anchor_z"] = int(c["z"])
	ui_state["view_anchor_valid"] = true
	menu.reset_to_main()
	menu.push("view_units")
	_sync_ui_from_menu()
	_center_camera_on(int(c["x"]), int(c["y"]))
	audio.play_sfx("select")
	_refresh_screen()


func _units_view_selected() -> void:
	var utab: int = int(ui_state.get("units_tab", 0))
	var vis_units: Array[Dictionary] = FortressRenderer.get_units_for_tab(sim, utab)
	if vis_units.is_empty():
		audio.play_sfx("fail")
		return
	var idx: int = clampi(int(menu.top().get("list_index", 0)), 0, vis_units.size() - 1)
	var c: Dictionary = vis_units[idx]
	_menu_push("unit_detail", {"data": {"unit_id": int(c.get("id", 0))}})


func _units_follow_selected() -> void:
	var utab: int = int(ui_state.get("units_tab", 0))
	var vis_units: Array[Dictionary] = FortressRenderer.get_units_for_tab(sim, utab)
	if vis_units.is_empty():
		audio.play_sfx("fail")
		return
	var idx: int = clampi(int(menu.top()["list_index"]), 0, vis_units.size() - 1)
	_start_follow_unit(int(vis_units[idx]["id"]))


func _units_selected() -> Dictionary:
	var utab: int = int(ui_state.get("units_tab", 0))
	var vis: Array[Dictionary] = FortressRenderer.get_units_for_tab(sim, utab)
	if vis.is_empty():
		return {}
	return vis[clampi(int(menu.top().get("list_index", 0)), 0, vis.size() - 1)]


func _units_selected_job() -> Dictionary:
	var c: Dictionary = _units_selected()
	if c.is_empty():
		return {}
	var jid: int = int(c.get("job_id", 0))
	for j in sim.jobs:
		if (jid > 0 and int(j.get("id", 0)) == jid) or int(j.get("assigned_id", 0)) == int(c.get("id", -1)):
			return j
	return {}


func _units_remember_selection() -> void:
	# Prompt 17.1 interim selection memory per category (VRF-17.1-selection-memory).
	var sel: Dictionary = ui_state.get("units_sel", {})
	sel[int(ui_state.get("units_tab", 0))] = int(menu.top().get("list_index", 0))
	ui_state["units_sel"] = sel


func _units_recall_selection() -> int:
	var sel: Dictionary = ui_state.get("units_sel", {})
	return int(sel.get(int(ui_state.get("units_tab", 0)), 0))


func _list_zoom_to(x: int, y: int, z: int) -> void:
	# Interim z/b landing: centre camera, cursor on tile, look mode
	# (VRF-17.1-z-landing; centre-only vs mode uncaptured).
	sim.camera.clear_follow()
	sim.camera.z = clampi(z, 0, sim.world.depth - 1)
	ui_state["cursor_x"] = x
	ui_state["cursor_y"] = y
	menu.reset_to_main()
	menu.push("look")
	_sync_ui_from_menu()
	_center_camera_on(x, y)
	audio.play_sfx("select")
	_refresh_screen()


func _units_job_verb(verb: String) -> void:
	# Prompt 17.1 shared verbs; inert rows do nothing, never fall through.
	var c: Dictionary = _units_selected()
	var j: Dictionary = _units_selected_job()
	var ctx: Dictionary = ListSharedKeysOwner.context(c, j)
	var key_for := {"go_building": "b", "remove_worker": "x", "toggle_repeat": "r",
		"view_job": "j", "toggle_suspend": "s", "cancel_job": "c"}
	if not ListSharedKeysOwner.live(ctx, str(key_for.get(verb, ""))):
		audio.play_sfx("fail")
		return
	match verb:
		"go_building":
			_list_zoom_to(int(j["x"]), int(j["y"]), int(j["z"]))
			return
		"view_job":
			var active: Array[Dictionary] = sim.get_active_jobs()
			var jidx: int = 0
			for i in range(active.size()):
				if int(active[i].get("id", 0)) == int(j.get("id", -1)):
					jidx = i
			_menu_push("jobs", {"list_index": jidx})
			return
		"cancel_job":
			sim.cancel_job_by_id(int(j["id"]))
		_:
			ListSharedKeysOwner.apply_job_verb(j, c, verb)
	audio.play_sfx("select")
	_refresh_screen()


const JobsListShellOwner = preload("res://scripts/jobs_list_shell.gd")
const JobDisclosureOwner = preload("res://scripts/job_disclosure.gd")
const StaleRowActionsOwner = preload("res://scripts/stale_row_actions.gd")
const JobIdentityOwner = preload("res://scripts/job_identity.gd") # Prompt 18.8


func _jobs_rows() -> Array[Dictionary]:
	# Prompt 18 owner: queue-mirroring rows, then No Job rows.
	return JobsListShellOwner.rows(sim)


func _jobs_row_count() -> int:
	return _jobs_rows().size()


func _jobs_selected_row() -> Dictionary:
	var rows: Array[Dictionary] = _jobs_rows()
	if rows.is_empty():
		return {}
	return rows[clampi(int(menu.top().get("list_index", 0)), 0, rows.size() - 1)]


func _jobs_shared_verb(verb: String) -> void:
	var row: Dictionary = _jobs_selected_row()
	if row.is_empty():
		audio.play_sfx("fail")
		return
	var j: Dictionary = row.get("job", {})
	var c: Dictionary = row.get("unit", {})
	var ctx: Dictionary = ListSharedKeysOwner.context(c, j)
	var key_for := {"view_unit": "v", "zoom_unit": "z", "go_building": "b",
		"remove_worker": "x", "toggle_repeat": "r", "view_job": "j",
		"toggle_suspend": "s"}
	if not ListSharedKeysOwner.live(ctx, str(key_for.get(verb, ""))):
		audio.play_sfx("fail")
		return
	match verb:
		"view_unit":
			if c.is_empty():
				audio.play_sfx("fail")
				return
			_menu_push("unit_detail", {"data": {"unit_id": int(c.get("id", 0))}})
			return
		"zoom_unit":
			_list_zoom_to(int(c["x"]), int(c["y"]), int(c["z"]))
			return
		"go_building", "view_job":
			_list_zoom_to(int(j["x"]), int(j["y"]), int(j["z"]))
			return
		_:
			ListSharedKeysOwner.apply_job_verb(j, c, verb)
	audio.play_sfx("select")
	_refresh_screen()


func _jobs_zoom_selected() -> void:
	# 18.5: zoom follows disclosure row of selected visible
	# row only; hidden jobs are unlisted and zoom refused.
	var row: Dictionary = _jobs_selected_row()
	if row.is_empty() or not bool(row.get("is_job", false)):
		audio.play_sfx("fail")
		_refresh_screen()
		return
	var j: Dictionary = row.get("job", {})
	var probe: Dictionary = j.duplicate()
	if not probe.has("target_discovered") and sim.get("world") != null:
		probe["target_discovered"] = sim.world.is_revealed(int(j.get("x", 0)), int(j.get("y", 0)), int(j.get("z", 0)))
	var zt: Dictionary = JobDisclosureOwner.zoom_target(probe)
	if zt.is_empty():
		audio.play_sfx("fail")
		_refresh_screen()
		return
	sim.camera.clear_follow()
	sim.camera.z = clampi(int(zt["z"]), 0, sim.world.depth - 1)
	ui_state["cursor_x"] = int(zt["x"])
	ui_state["cursor_y"] = int(zt["y"])
	menu.reset_to_main()
	menu.push("look")
	_sync_ui_from_menu()
	_center_camera_on(int(zt["x"]), int(zt["y"]))
	audio.play_sfx("select")
	_refresh_screen()


func _reports_open_selected() -> void:
	if sim == null or menu == null:
		return
	var grouped: Array[Dictionary] = sim.get_grouped_reports(str(ui_state.get("report_filter", "all")))
	if grouped.is_empty():
		audio.play_sfx("fail")
		return
	var idx: int = clampi(int(menu.top().get("list_index", 0)), 0, grouped.size() - 1)
	var rep: Dictionary = grouped[idx]
	var rid: int = int(rep.get("id", 0))
	ui_state["report_feedback_msg"] = ""
	# Unread-clear split: Enter on a report clears ONLY that report's unread indicator.
	sim.mark_report_read(rid)
	_mission_anim_accum = 0.0
	_menu_push("reports_detail", {
		"report_id": rid,
		"list_index": 0,
		"scroll_offset": 0,
		"mission_frame": 0,
		"mission_paused": false,
	})


func _handle_mission_detail_map_key(kc: int, hk: String) -> bool:
	if sim == null or menu == null or menu.current_id() != "reports_detail":
		return false
	var top_f: Dictionary = menu.top()
	var fdata: Dictionary = top_f.get("data", {})
	var rid: int = int(fdata.get("report_id", 0))
	var rep: Dictionary = sim.get_report_by_id(rid)
	if rep.is_empty() or not bool(rep.get("detail_available", true)) or str(rep.get("kind", "")) != "mission":
		return false
	var mmap_v: Variant = rep.get("mission_map", {})
	if not (mmap_v is Dictionary) or int((mmap_v as Dictionary).get("frame_count", 0)) <= 0:
		return false
	var fc: int = int((mmap_v as Dictionary).get("frame_count", 1))
	if kc == KEY_SPACE:
		fdata["mission_paused"] = not bool(fdata.get("mission_paused", false))
		_mission_anim_accum = 0.0
		audio.play_sfx("select")
		_refresh_screen()
		return true
	if kc == KEY_LEFT or kc == KEY_KP_4 or hk == "-":
		fdata["mission_paused"] = true
		fdata["mission_frame"] = posmod(int(fdata.get("mission_frame", 0)) - 1, fc)
		_mission_anim_accum = 0.0
		audio.play_sfx("nav")
		_refresh_screen()
		return true
	if kc == KEY_RIGHT or kc == KEY_KP_6 or hk == "+" or hk == "=":
		fdata["mission_paused"] = true
		fdata["mission_frame"] = posmod(int(fdata.get("mission_frame", 0)) + 1, fc)
		_mission_anim_accum = 0.0
		audio.play_sfx("nav")
		_refresh_screen()
		return true
	return false


func _reports_zoom_to_record(rep: Dictionary) -> bool:
	if sim == null or sim.world == null or sim.camera == null or rep.is_empty():
		return false
	if not bool(rep.get("has_location", false)) or rep.get("x", null) == null or rep.get("y", null) == null or rep.get("z", null) == null:
		ui_state["report_feedback_msg"] = "No event location for this report."
		audio.play_sfx("fail")
		_refresh_screen()
		return false
	var tx: int = clampi(int(rep["x"]), 0, sim.world.width - 1)
	var ty: int = clampi(int(rep["y"]), 0, sim.world.height - 1)
	var tz: int = clampi(int(rep["z"]), 0, sim.world.depth - 1)
	ui_state["report_feedback_msg"] = ""
	# Prompt 13.5 (VRF-13.5-zoom-landing, unpinned/interim): moves view to report's location tile;
	# exact 0.47.05 centring and cursor placement remain VERIFY behind SAFE_DEFAULT_VRF_13_5_ZOOM_LANDING.
	ui_state["report_zoom_landing_verify_id"] = ReportsSystem.VRF_13_5_ZOOM_LANDING_ID
	sim.camera.clear_follow()
	sim.camera.z = tz
	ui_state["cursor_x"] = tx
	ui_state["cursor_y"] = ty
	menu.reset_to_main()
	_sync_ui_from_menu()
	renderer.compute_layout(terminal.cols, terminal.rows, sim.camera.menu_arrangement)
	_center_camera_on(tx, ty)
	audio.play_sfx("select")
	_refresh_screen()
	return true


func _reports_zoom_selected() -> void:
	if sim == null or menu == null:
		return
	var grouped: Array[Dictionary] = sim.get_grouped_reports(str(ui_state.get("report_filter", "all")))
	if grouped.is_empty():
		ui_state["report_feedback_msg"] = "No report selected."
		audio.play_sfx("fail")
		_refresh_screen()
		return
	var idx: int = clampi(int(menu.top().get("list_index", 0)), 0, grouped.size() - 1)
	_reports_zoom_to_record(grouped[idx])


func _reports_detail_zoom() -> void:
	if sim == null or menu == null:
		return
	var fdata: Dictionary = menu.top().get("data", {})
	var rid: int = int(fdata.get("report_id", 0))
	_reports_zoom_to_record(sim.get_report_by_id(rid))


func _set_report_filter(cat: String) -> void:
	var target: String = cat.strip_edges().to_lower()
	if target != "all" and not ReportsSystem.is_valid_kind(target):
		target = "all"
	# Categories flag and filter ONLY; never clear or mutate reports or unread indicators.
	ui_state["report_filter"] = target
	ui_state["report_feedback_msg"] = ""
	if menu != null and menu.current_id() == "reports":
		var top_f: Dictionary = menu.top()
		var cnt: int = sim.get_grouped_reports(target).size() if sim != null else 0
		top_f["list_index"] = 0
		top_f["scroll_offset"] = 0
		top_f["disp_scroll_offset"] = 0
		MenuSystem.clamp_list(top_f, cnt, int(top_f.get("page_size", MenuSystem.DEFAULT_PAGE_SIZE)))
		_sync_ui_from_menu()
	audio.play_sfx("select")
	_refresh_screen()


func _announcements_zoom_selected() -> void:
	if sim == null or sim.world == null or sim.camera == null:
		return
	var cur_sid: String = menu.current_id() if menu != null else "announcements"
	var items_list: Array[Dictionary] = sim.reports if cur_sid == "reports" else sim.get_log_announcements()
	if items_list.is_empty():
		ui_state["ann_feedback_msg"] = "No location for this announcement."
		audio.play_sfx("fail")
		_refresh_screen()
		return
	var idx: int = clampi(int(menu.top().get("list_index", 0)), 0, items_list.size() - 1)
	var a: Dictionary = items_list[idx]
	if not bool(a.get("has_location", false)):
		ui_state["ann_feedback_msg"] = "No location for this announcement."
		audio.play_sfx("fail")
		_refresh_screen()
		return
	var was_paused: bool = bool(ui_state.get("paused", false))
	var tx: int = clampi(int(a["x"]), 0, sim.world.width - 1)
	var ty: int = clampi(int(a["y"]), 0, sim.world.height - 1)
	var tz: int = clampi(int(a["z"]), 0, sim.world.depth - 1)
	sim.camera.clear_follow()
	sim.camera.z = tz
	ui_state["cursor_x"] = tx
	ui_state["cursor_y"] = ty
	var top_data: Variant = menu.top().get("data", null)
	if top_data is Dictionary:
		(top_data as Dictionary)["zoomed"] = true
	ui_state["ann_feedback_msg"] = ""
	menu.reset_to_main()
	menu.push("look")
	_sync_ui_from_menu()
	_center_camera_on(tx, ty)
	ui_state["paused"] = was_paused
	audio.play_sfx("select")
	_refresh_screen()


func _jobs_cancel_selected() -> void:
	var row: Dictionary = _jobs_selected_row()
	var j: Dictionary = row.get("job", {}) if not row.is_empty() else {}
	if j.is_empty():
		audio.play_sfx("fail")
		return
	# 18.8: cancel keyed by stable ID+generation, never row/label;
	# a successor in the reused slot cannot absorb this action.
	var token: Dictionary = JobIdentityOwner.action_token(j, int(menu.top().get("list_index", 0)))
	var resolved: Dictionary = sim.resolve_job_action(token, "cancel")
	if str(resolved.get("outcome", "")) == "act" and sim.cancel_job_by_id(int(j["id"])):
		MenuSystem.clamp_list(menu.top(), _jobs_row_count(), int(menu.top().get("page_size", 10)))
		audio.play_sfx("select")
	else:
		var oc: Dictionary = StaleRowActionsOwner.cancel_outcome(j)
		sim.add_announcement(str(oc.get("feedback", "That job was already cancelled.")), CP437.LIGHT_GREY)
		audio.play_sfx("fail")
	_refresh_screen()


func _get_items_in_cursor_building() -> Array[Dictionary]:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	if not sim.world.is_revealed(cx, cy, cz):
		return []
	var bids: Array = sim.world.get_buildings_at(cx, cy, cz)
	if bids.is_empty():
		return []
	var bld: Dictionary = sim.get_building_by_id(int(bids[0]))
	return sim.get_items_in_building(bld)


## M1 Lane 5: q-menu workshop task keys. a queues the workshop's M1
## production job through the sim input queue (validation lives in
## Simulation.queue_workshop_job); A queues Make Barrel at a
## carpenter's. c/r/s act on the newest task of the cursor workshop.
func _cursor_workshop() -> Dictionary:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	if not sim.world.is_revealed(cx, cy, cz):
		return {}
	var bids: Array = sim.world.get_buildings_at(cx, cy, cz)
	if bids.is_empty():
		return {}
	var bld: Dictionary = sim.get_building_by_id(int(bids[0]))
	if str(bld.get("kind", "")) != "workshop":
		return {}
	return bld


func _queue_workshop_task_at_cursor(secondary: bool) -> void:
	var bld: Dictionary = _cursor_workshop()
	var job_type: String = ""
	if not bld.is_empty():
		job_type = {"carpenter": "make_bed", "mason": "make_blocks",
			"still": "brew_drink", "kitchen": "prepare_meal"}.get(
			str(bld.get("workshop_type", "")), "")
		if secondary and str(bld.get("workshop_type", "")) == "carpenter":
			job_type = "make_barrel"
	if job_type == "":
		audio.play_sfx("fail")
		return
	sim.queue_input({"type": "queue_workshop_job", "job_type": job_type,
		"x": int(ui_state["cursor_x"]), "y": int(ui_state["cursor_y"]),
		"z": sim.camera.z})
	audio.play_sfx("select")
	_refresh_screen()


func _workshop_task_action_at_cursor(action_id: String) -> void:
	var bld: Dictionary = _cursor_workshop()
	var task: Dictionary = {}
	if not bld.is_empty():
		for j in sim.get_active_jobs():
			if int(j.get("building_id", -2)) == int(bld.get("id", -1)):
				task = j
	if task.is_empty():
		audio.play_sfx("fail")
		return
	var cmd_type: String = {"workshop_cancel_task": "cancel_job",
		"workshop_toggle_repeat": "toggle_job_repeat",
		"workshop_toggle_suspend": "toggle_job_suspend"}[action_id]
	sim.queue_input({"type": cmd_type, "job_id": int(task["id"]),
		"x": int(ui_state["cursor_x"]), "y": int(ui_state["cursor_y"]),
		"z": sim.camera.z})
	audio.play_sfx("select")
	_refresh_screen()


func _building_remove_at_cursor() -> void:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	if not sim.world.is_revealed(cx, cy, cz):
		audio.play_sfx("fail")
		return
	var bids: Array = sim.world.get_buildings_at(cx, cy, cz)
	if bids.is_empty():
		audio.play_sfx("fail")
		return
	if sim.remove_building_by_id(int(bids[0])):
		audio.play_sfx("select")
		_refresh_screen()


func _follow_view_unit() -> void:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	if not sim.world.is_revealed(cx, cy, cz):
		return
	var cids: Array = sim.world.get_creatures_at(cx, cy, cz)
	if cids.is_empty():
		audio.play_sfx("fail")
		return
	var u_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, cids.size() - 1)
	_start_follow_unit(int(cids[u_idx]))


func _open_hotkeys_overlay() -> void:
	_menu_push("hotkeys", {"list_index": int(ui_state.get("hotkey_index", 0))})


func _save_bookmark(slot: int) -> void:
	var bm: Dictionary = sim.camera.save_bookmark(slot)
	sim.add_announcement("Saved %s (%s) at (%d,%d,Z%d)." % [
		CameraState.get_bookmark_key_label(slot), str(bm.get("name", "")), int(bm.get("x", 0)), int(bm.get("y", 0)), int(bm.get("z", 0))
	], CP437.LIGHT_GREEN)
	audio.play_sfx("order")
	_refresh_screen()


func _jump_to_bookmark(slot: int) -> void:
	var key_lbl: String = CameraState.get_bookmark_key_label(slot)
	if sim.camera.jump_to_bookmark(slot, sim.world):
		var bm: Dictionary = sim.camera.get_bookmark(slot)
		if menu.is_fullscreen():
			menu.pop()
		_sync_ui_from_menu()
		var mw: int = maxi(1, renderer.map_rect.size.x)
		var mh: int = maxi(1, renderer.map_rect.size.y)
		ui_state["cursor_x"] = clampi(sim.camera.x + mw / 2, 0, sim.world.width - 1)
		ui_state["cursor_y"] = clampi(sim.camera.y + mh / 2, 0, sim.world.height - 1)
		_sync_ui_from_camera()
		sim.add_announcement("Jumped to %s (%s) at (%d,%d,Z%d)." % [
			key_lbl, str(bm.get("name", "")), sim.camera.x, sim.camera.y, sim.camera.z
		], CP437.LIGHT_CYAN)
		audio.play_sfx("select")
		_refresh_screen()
	else:
		sim.add_announcement("Bookmark %s is not set (use %s: Hot Keys to save)." % [key_lbl, menu.get_binding("main_hotkeys", "H")], CP437.LIGHT_GREY)
		audio.play_sfx("fail")
		_refresh_screen()


func _start_follow_unit(unit_id: int) -> void:
	var c: Dictionary = sim.get_creature_by_id(unit_id)
	if c.is_empty():
		return
	sim.camera.set_follow_target(unit_id)
	menu.reset_to_main()
	_sync_ui_from_menu()
	_update_follow_camera()
	audio.play_sfx("select")
	_refresh_screen()


func _follow_unit_at_cursor() -> void:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	if not sim.world.is_revealed(cx, cy, cz):
		return
	var cids: Array = sim.world.get_creatures_at(cx, cy, cz)
	if cids.is_empty():
		audio.play_sfx("fail")
		_refresh_screen()
		return
	_start_follow_unit(int(cids[0]))


func _toggle_varied_ground_tiles() -> void:
	if sim == null:
		return
	sim.varied_ground_tiles = not sim.varied_ground_tiles
	sim.add_announcement(
		"VARIED_GROUND_TILES: %s." % ("ON (. , ' `)" if sim.varied_ground_tiles else "OFF (plain .)"),
		"system_info"
	)
	audio.play_sfx("select")
	_refresh_screen()


func _toggle_flow_amounts() -> void:
	ui_state["show_flow_amounts"] = not bool(ui_state["show_flow_amounts"])
	sim.add_announcement("Show Flow Amounts: %s." % ("ON (1-7)" if bool(ui_state["show_flow_amounts"]) else "OFF (waves)"), "system_info")
	audio.play_sfx("select")
	_refresh_screen()


func _refresh_embark_generated_names(force_fortress_and_group: bool) -> void:
	var cfg: Dictionary = ui_state["embark_cfg"]
	var seed_val: int = int(cfg.get("seed", 1337))
	var step: int = int(cfg.get("name_regen_step", 0))
	var rng := SeededRng.new(seed_val, 404 + step * 17)
	var gen_fort: String = NameGenerator.generate_fortress_name(rng)
	var gen_group: String = NameGenerator.generate_group_name(rng)
	var gen_world: String = NameGenerator.generate_world_name(rng)
	if force_fortress_and_group or not bool(cfg.get("fortress_name_custom", false)) or str(cfg.get("fortress_name", "")).is_empty():
		cfg["fortress_name"] = gen_fort
		if force_fortress_and_group:
			cfg["fortress_name_custom"] = false
	if force_fortress_and_group or not bool(cfg.get("group_name_custom", false)) or str(cfg.get("group_name", "")).is_empty():
		cfg["group_name"] = gen_group
		if force_fortress_and_group:
			cfg["group_name_custom"] = false
	if not bool(cfg.get("world_name_custom", false)) or str(cfg.get("world_name", "")).is_empty():
		cfg["world_name"] = gen_world


func _open_embark_overlay() -> void:
	var cfg: Dictionary = ui_state["embark_cfg"]
	cfg["primary_biome"] = sim.world.primary_biome
	cfg["blocks_x"] = sim.world.embark_blocks_x
	cfg["blocks_y"] = sim.world.embark_blocks_y
	cfg["sky_levels"] = sim.world.sky_levels
	cfg["seed"] = sim.world_seed
	cfg["seed_str"] = sim.world_seed_str
	cfg["world_name"] = sim.world_name
	cfg["fortress_name"] = sim.fortress_name
	cfg["group_name"] = sim.group_name
	cfg["world_name_custom"] = false
	cfg["fortress_name_custom"] = false
	cfg["group_name_custom"] = false
	cfg["name_regen_step"] = 0
	cfg["cursor_row"] = 0
	_menu_push("embark", {"list_index": 0})


func _handle_embark_overlay_key(kc: int, hk: String) -> void:
	var cfg: Dictionary = ui_state["embark_cfg"]
	var nav: Dictionary = MenuSystem.decode_list_nav(kc, hk, true)
	if not nav.is_empty():
		_step_current_list(int(nav["dir"]), bool(nav["page"]))
		return
	var row: int = clampi(int(menu.top().get("list_index", 0)), 0, 8)
	cfg["cursor_row"] = row

	# Classic DF 0.47.05 embark name-regeneration key: 'r' regenerates fortress & group names in place
	if hk == "r":
		cfg["name_regen_step"] = int(cfg.get("name_regen_step", 0)) + 1
		_refresh_embark_generated_names(true)
		audio.play_sfx("select")
		_refresh_screen()
		return

	# 'n' edits the highlighted name/seed row (rows 0..3)
	if hk == "n":
		match row:
			0:
				_open_text_entry("world_name", str(cfg.get("world_name", "")), {"scope": "embark"})
				return
			1:
				_open_text_entry("world_seed", str(cfg.get("seed_str", str(cfg.get("seed", 1337)))), {"scope": "embark"})
				return
			2:
				_open_text_entry("fortress_name", str(cfg.get("fortress_name", "")), {"scope": "embark"})
				return
			3:
				_open_text_entry("group_name", str(cfg.get("group_name", "")), {"scope": "embark"})
				return

	if kc == KEY_LEFT or kc == KEY_RIGHT or kc == KEY_KP_4 or kc == KEY_KP_6:
		var delta: int = -1 if (kc == KEY_LEFT or kc == KEY_KP_4) else 1
		match row:
			1:
				var next_seed: int = maxi(1, int(cfg["seed"]) + delta)
				cfg["seed"] = next_seed
				cfg["seed_str"] = str(next_seed)
				_refresh_embark_generated_names(false)
			4:
				var b_count: int = BiomeTable.EMBARK_BIOMES.size()
				var cur_idx: int = BiomeTable.get_embark_biome_index(str(cfg.get("primary_biome", "temperate_grassland")))
				var next_idx: int = (cur_idx + delta + b_count) % b_count
				cfg["primary_biome"] = str(BiomeTable.EMBARK_BIOMES[next_idx]["key"])
			5:
				cfg["blocks_x"] = clampi(int(cfg["blocks_x"]) + delta, SimWorld.MIN_EMBARK_BLOCKS, SimWorld.MAX_EMBARK_BLOCKS)
			6:
				cfg["blocks_y"] = clampi(int(cfg["blocks_y"]) + delta, SimWorld.MIN_EMBARK_BLOCKS, SimWorld.MAX_EMBARK_BLOCKS)
			7:
				cfg["sky_levels"] = clampi(int(cfg["sky_levels"]) + delta, 2, 15)
			8:
				cfg["depth_preset"] = clampi(int(cfg["depth_preset"]) + delta, 0, 2)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "2":
		cfg["blocks_x"] = 2
		cfg["blocks_y"] = 2
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "3":
		cfg["blocks_x"] = 3
		cfg["blocks_y"] = 3
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "4":
		cfg["blocks_x"] = 4
		cfg["blocks_y"] = 4
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "5":
		cfg["blocks_x"] = 5
		cfg["blocks_y"] = 5
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "R":
		var rand_seed: int = maxi(1, (int(cfg["seed"]) * 1103515245 + 12345) & 0x7FFF)
		cfg["seed"] = rand_seed
		cfg["seed_str"] = str(rand_seed)
		_refresh_embark_generated_names(false)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "e":
		_apply_new_embark()
		return
	if kc == KEY_ENTER or kc == KEY_KP_ENTER:
		if row == 0:
			_open_text_entry("world_name", str(cfg.get("world_name", "")), {"scope": "embark"})
			return
		elif row == 1:
			_open_text_entry("world_seed", str(cfg.get("seed_str", str(cfg.get("seed", 1337)))), {"scope": "embark"})
			return
		elif row == 2:
			_open_text_entry("fortress_name", str(cfg.get("fortress_name", "")), {"scope": "embark"})
			return
		elif row == 3:
			_open_text_entry("group_name", str(cfg.get("group_name", "")), {"scope": "embark"})
			return
		_apply_new_embark()


func _quick_embark_biome(biome_idx: int) -> void:
	if biome_idx < 0 or biome_idx >= BiomeTable.EMBARK_BIOMES.size():
		return
	var cfg: Dictionary = ui_state["embark_cfg"]
	cfg["primary_biome"] = str(BiomeTable.EMBARK_BIOMES[biome_idx]["key"])
	cfg["blocks_x"] = sim.world.embark_blocks_x
	cfg["blocks_y"] = sim.world.embark_blocks_y
	cfg["sky_levels"] = sim.world.sky_levels
	cfg["seed"] = sim.world_seed
	cfg["seed_str"] = sim.world_seed_str
	cfg["world_name"] = sim.world_name
	cfg["fortress_name"] = sim.fortress_name
	cfg["group_name"] = sim.group_name
	_apply_new_embark()


func _apply_new_embark() -> void:
	var cfg: Dictionary = ui_state["embark_cfg"]
	var preset: int = int(cfg.get("depth_preset", 1))
	var keep_varied: bool = sim.varied_ground_tiles if sim != null else true
	var new_seed: int = int(cfg.get("seed", 1337))
	var params: Dictionary = {
		"primary_biome": str(cfg.get("primary_biome", "temperate_grassland")),
		"embark_blocks_x": int(cfg.get("blocks_x", 4)),
		"embark_blocks_y": int(cfg.get("blocks_y", 4)),
		"sky_levels": int(cfg.get("sky_levels", SimWorld.DEFAULT_SKY_LEVELS)),
		"soil_levels": 1 if preset == 0 else (2 if preset == 1 else 3),
		"stone_levels": 2 if preset == 0 else (4 if preset == 1 else 6),
		"cavern_levels": 2 if preset == 0 else (3 if preset == 1 else 4),
		"magma_levels": 1 if preset == 0 else (2 if preset == 1 else 3),
		"underworld_levels": 1 if preset == 0 else (2 if preset == 1 else 3),
		"world_seed_str": str(cfg.get("seed_str", str(new_seed))),
		"world_name": str(cfg.get("world_name", "")),
		"fortress_name": str(cfg.get("fortress_name", "")),
		"group_name": str(cfg.get("group_name", "")),
		"start_year": sim.start_year if sim != null else 251,
	}
	sim = Simulation.new(new_seed, params)
	sim.varied_ground_tiles = keep_varied
	_last_ann_count = sim.total_announcements_added
	ui_state["acceptance_table"] = 0
	ui_state["paused"] = true
	menu.reset_to_main()
	_sync_ui_from_menu()
	_sync_camera_to_world()
	_show_fortress_intro()
	audio.play_sfx("pass")
	_refresh_screen()


func _queue_live_tile_edit(edit_type: String) -> void:
	var cmd: Dictionary = {
		"type": edit_type,
		"x": int(ui_state["cursor_x"]),
		"y": int(ui_state["cursor_y"]),
		"z": int(ui_state["current_z"]),
	}
	sim.queue_input(cmd)
	if bool(ui_state["paused"]):
		sim.drain_inputs_now()
	audio.play_sfx("order")
	_refresh_screen()


func _change_z(delta_z: int) -> void:
	ui_state["view_anchor_valid"] = false # 16.2: z move resets tie cycle
	var prev_z: int = sim.camera.z
	var changed: bool = sim.camera.change_z(delta_z, sim.world)
	if changed:
		_sync_ui_from_camera()
		if sim.camera.z != prev_z:
			audio.play_sfx("z_up" if delta_z > 0 else "z_down")
		else:
			audio.play_sfx("select")
		_refresh_screen()


func _move_view_or_cursor(dx: int, dy: int) -> void:
	ui_state["view_anchor_valid"] = false # 16.2: cursor move resets tie cycle
	sim.camera.clear_follow()
	if bool(ui_state["cursor_active"]):
		ui_state["cursor_x"] = clampi(int(ui_state["cursor_x"]) + dx, 0, sim.world.width - 1)
		ui_state["cursor_y"] = clampi(int(ui_state["cursor_y"]) + dy, 0, sim.world.height - 1)
		_ensure_cursor_visible()
	else:
		sim.camera.pan(dx, dy, sim.world)
		ui_state["cursor_x"] = clampi(int(ui_state["cursor_x"]) + dx, 0, sim.world.width - 1)
		ui_state["cursor_y"] = clampi(int(ui_state["cursor_y"]) + dy, 0, sim.world.height - 1)
		_sync_ui_from_camera()
	_refresh_screen()


func _clear_box_anchor() -> void:
	ui_state["box_anchor_active"] = false
	_mouse_drag_active = false
	_mouse_drag_start_x = -1
	_mouse_drag_start_y = -1


func _set_cursor_world_pos(wx: int, wy: int, refresh: bool = true) -> bool:
	if sim == null or sim.world == null:
		return false
	if not sim.world.in_bounds(wx, wy, sim.camera.z):
		return false
	if int(ui_state["cursor_x"]) == wx and int(ui_state["cursor_y"]) == wy:
		return false
	ui_state["cursor_x"] = wx
	ui_state["cursor_y"] = wy
	if refresh:
		_refresh_screen()
	return true


func _build_tool_command(sid: String, tool: String, wx: int, wy: int, wz: int) -> Dictionary:
	if sid == "designate":
		var prio: int = int(ui_state.get("desig_priority", 4))
		var marker_only: bool = bool(ui_state.get("desig_marker_only", false))
		var automining: bool = bool(ui_state.get("desig_automining", false))
		match tool:
			"mine":
				return {"type": "designate_mine", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"channel":
				return {"type": "designate_channel", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"up_stair":
				return {"type": "designate_up_stair", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"down_stair":
				return {"type": "designate_down_stair", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"ud_stair":
				return {"type": "designate_ud_stair", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"up_ramp":
				return {"type": "designate_up_ramp", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"remove_stairs":
				return {"type": "designate_remove_stairs", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"remove_construction":
				return {"type": "designate_remove_construction", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"chop":
				return {"type": "designate_chop", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"smooth":
				return {"type": "designate_smooth", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"engrave":
				return {"type": "designate_engrave", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"fortify":
				return {"type": "designate_fortify", "x": wx, "y": wy, "z": wz, "priority": prio, "marker_only": marker_only, "automining": automining}
			"clear":
				return {"type": "designate_clear", "x": wx, "y": wy, "z": wz}
			"toggle_marking":
				return {"type": "designate_toggle_marking", "x": wx, "y": wy, "z": wz}
	elif sid == "build_place":
		if tool == "build_workshop":
			return {
				"type": "build_workshop",
				"x": wx,
				"y": wy,
				"z": wz,
				"workshop_type": str(ui_state.get("build_workshop_type", "mason")),
				"material": int(ui_state.get("build_material", SimWorld.M_STONE_BRICK)),
			}
		elif tool == "build_farm_plot":
			return {
				"type": "build_farm_plot",
				"x": wx,
				"y": wy,
				"z": wz,
				"w": 3,
				"h": 3,
				"crop_species": "plump_helmet",
			}
		elif tool == "build_furniture":
			return {
				"type": "build_furniture",
				"x": wx,
				"y": wy,
				"z": wz,
				"furniture_kind": str(ui_state.get("build_furniture_kind", "bed")),
				"material": int(ui_state.get("build_material", -1)),
			}
		elif not tool.is_empty():
			return {"type": tool, "x": wx, "y": wy, "z": wz}
	elif sid == "stockpile":
		var kind: int = SimWorld.S_NONE
		match tool:
			"sp_food": kind = SimWorld.S_FOOD
			"sp_stone": kind = SimWorld.S_STONE
			"sp_wood": kind = SimWorld.S_WOOD
			"sp_ore": kind = SimWorld.S_ORE
		return {"type": "set_stockpile", "x": wx, "y": wy, "z": wz, "kind": kind}
	return {}


## Shared confirmation entry point for BOTH keyboard Enter and classic mouse left-click/drag.
## Routes every designation, stockpile box, and building placement through identical logic,
## validation, cancellation, and announcements.
func _confirm_cursor_tool() -> void:
	var sid: String = menu.current_id()
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	if sid in ["designate", "stockpile"]:
		if not bool(ui_state.get("box_anchor_active", false)):
			ui_state["box_anchor_active"] = true
			ui_state["box_anchor_x"] = cx
			ui_state["box_anchor_y"] = cy
			ui_state["box_anchor_z"] = cz
			audio.play_sfx("select")
			_refresh_screen()
		else:
			var ax: int = int(ui_state["box_anchor_x"])
			var ay: int = int(ui_state["box_anchor_y"])
			var az: int = int(ui_state["box_anchor_z"])
			_clear_box_anchor()
			_apply_active_tool_rect(ax, ay, az, cx, cy, cz)
	elif sid == "build_place":
		_apply_active_tool(cx, cy, cz)


func _apply_active_tool_rect(x0: int, y0: int, z0: int, x1: int, y1: int, z1: int) -> void:
	var sid: String = menu.current_id()
	var tool: String = str(ui_state["sub_tool"])
	var min_x: int = mini(x0, x1)
	var max_x: int = maxi(x0, x1)
	var min_y: int = mini(y0, y1)
	var max_y: int = maxi(y0, y1)
	var min_z: int = mini(z0, z1)
	var max_z: int = maxi(z0, z1)
	var queued_any: bool = false
	for wz in range(min_z, max_z + 1):
		for wy in range(min_y, max_y + 1):
			for wx in range(min_x, max_x + 1):
				var cmd: Dictionary = _build_tool_command(sid, tool, wx, wy, wz)
				if not cmd.is_empty():
					sim.queue_input(cmd)
					queued_any = true
	if queued_any:
		if bool(ui_state["paused"]):
			sim.drain_inputs_now()
		audio.play_sfx("order")
		_refresh_screen()


func _apply_active_tool(wx: int, wy: int, wz: int = -1) -> void:
	var target_z: int = sim.camera.z if wz < 0 else wz
	var sid: String = menu.current_id()
	var tool: String = str(ui_state["sub_tool"])
	var cmd: Dictionary = _build_tool_command(sid, tool, wx, wy, target_z)
	if not cmd.is_empty():
		sim.queue_input(cmd)
		if bool(ui_state["paused"]):
			sim.drain_inputs_now()
		audio.play_sfx("order")
		_refresh_screen()


func _open_build_root() -> void:
	ui_state["sub_tool"] = ""
	ui_state["build_label"] = ""
	ui_state["build_footprint"] = Vector2i(1, 1)
	_menu_push("build_root")


func _enter_build_workshop(entry: Dictionary) -> void:
	ui_state["sub_tool"] = "build_workshop"
	ui_state["build_workshop_type"] = str(entry["id"])
	ui_state["build_material"] = int(entry.get("mat", SimWorld.M_STONE_BRICK))
	ui_state["build_label"] = str(entry["label"])
	ui_state["build_footprint"] = WorkshopFootprints.footprint(str(entry["id"]))
	_menu_push("build_place")


func _enter_build_furniture(entry: Dictionary) -> void:
	ui_state["sub_tool"] = "build_furniture"
	ui_state["build_furniture_kind"] = str(entry["id"])
	ui_state["build_material"] = int(entry.get("mat", -1))
	ui_state["build_label"] = str(entry["label"])
	ui_state["build_footprint"] = Vector2i(1, 1)
	_menu_push("build_place")


func _enter_build_construction(entry: Dictionary) -> void:
	ui_state["sub_tool"] = str(entry["id"])
	ui_state["build_label"] = str(entry["label"])
	ui_state["build_footprint"] = Vector2i(1, 1)
	_menu_push("build_place")


## M1 Lane 6: Farm Plot placement. Genuine plots are player-sized
## with seasonal crop assignment; interim default is a 3x3 plot
## assigned plump helmet all-season until that UI is wired. PARTIAL.
func _enter_build_farm_plot() -> void:
	ui_state["sub_tool"] = "build_farm_plot"
	ui_state["build_label"] = "Farm Plot (3x3)"
	ui_state["build_footprint"] = Vector2i(3, 3)
	_menu_push("build_place")


func _enter_build_depot() -> void:
	ui_state["sub_tool"] = "build_trade_depot"
	ui_state["build_label"] = "Trade Depot (5x5)"
	ui_state["build_footprint"] = Vector2i(5, 5)
	_menu_push("build_place")



func _mouse_screen_to_world_tile(screen_pos: Vector2) -> Dictionary:
	if terminal == null or renderer == null or sim == null or sim.world == null:
		return {}
	var cell: Vector2i = terminal.screen_to_cell(screen_pos)
	if not renderer.map_rect.has_point(cell):
		return {}
	var wx: int = sim.camera.x + (cell.x - renderer.map_rect.position.x)
	var wy: int = sim.camera.y + (cell.y - renderer.map_rect.position.y)
	if not sim.world.in_bounds(wx, wy, sim.camera.z):
		return {}
	return {"wx": wx, "wy": wy}


func _can_use_classic_map_mouse() -> bool:
	if not InitConfig.is_mouse_enabled():
		return false
	if text_entry != null and text_entry.active:
		return false
	if AnnouncementPresentation.is_box_modal_open(ui_state):
		return false
	if menu == null or menu.is_fullscreen():
		return false
	if not bool(ui_state.get("cursor_active", false)):
		return false
	# Prompt 9.1 closed list: live map mouse only where MouseScope
	# catalogues it (designations top menu). Unlisted screens, designation
	# submenus, stockpile/build placement, look: clicks ignored entirely.
	# Right-click/wheel never reach here as actions (left-only handler).
	if MouseScope.area_for_menu(menu.current_id()) != "designations_menu_top":
		return false
	return true


func _handle_mouse_motion(ev: InputEventMouseMotion) -> void:
	if not _can_use_classic_map_mouse():
		return
	var hit: Dictionary = _mouse_screen_to_world_tile(ev.position)
	if hit.is_empty():
		return
	_set_cursor_world_pos(int(hit["wx"]), int(hit["wy"]), true)


func _handle_mouse_button(ev: InputEventMouseButton) -> void:
	if not InitConfig.is_mouse_enabled():
		return
	# Centred announcement box (BOX / DO_MEGA modal): mouse click explicitly does nothing.
	var box_mouse: Dictionary = AnnouncementPresentation.handle_box_modal_mouse(ui_state)
	if bool(box_mouse.get("handled", false)):
		get_viewport().set_input_as_handled()
		return
	# Strictly classic 0.47.05 scope:
	# - Only LEFT button operates on map viewport in cursor modes.
	# - RIGHT button NEVER cancels (Esc / keyboard cancels).
	# - WHEEL UP / DOWN NEVER changes z-level (< / > changes z-level).
	# - Right-hand menu column, overlays, and bottom announcement lines are NEVER clickable.
	# Exact DF: wheel down (BUTTON 5) zooms in, wheel up (BUTTON 4) out,
	# globally; never list-scroll, never z. See DisplayControls.
	if DisplayControls.wheel_dir(ev.button_index) != 0:
		if ev.pressed:
			_apply_display_zoom(DisplayControls.wheel_dir(ev.button_index))
		get_viewport().set_input_as_handled()
		return
	if ev.button_index != MOUSE_BUTTON_LEFT:
		return

	if not ev.pressed:
		if _mouse_drag_active:
			_mouse_drag_active = false
			if not _can_use_classic_map_mouse():
				return
			var rel_hit: Dictionary = _mouse_screen_to_world_tile(ev.position)
			if rel_hit.is_empty():
				return
			var rx: int = int(rel_hit["wx"])
			var ry: int = int(rel_hit["wy"])
			var sid_rel: String = menu.current_id()
			if sid_rel == "designate" and bool(ui_state.get("box_anchor_active", false)):
				if rx != _mouse_drag_start_x or ry != _mouse_drag_start_y:
					_set_cursor_world_pos(rx, ry, false)
					_confirm_cursor_tool()
		return

	audio.ensure_unlocked()
	if not _can_use_classic_map_mouse():
		return

	var hit: Dictionary = _mouse_screen_to_world_tile(ev.position)
	if hit.is_empty():
		return

	var wx: int = int(hit["wx"])
	var wy: int = int(hit["wy"])
	_set_cursor_world_pos(wx, wy, false)
	var sid_cur: String = menu.current_id()
	if sid_cur == "designate":
		var had_anchor: bool = bool(ui_state.get("box_anchor_active", false))
		_confirm_cursor_tool()
		if not had_anchor and bool(ui_state.get("box_anchor_active", false)):
			_mouse_drag_active = true
			_mouse_drag_start_x = wx
			_mouse_drag_start_y = wy
		else:
			_mouse_drag_active = false
	elif sid_cur == "build_place":
		_confirm_cursor_tool()
	else:
		audio.play_sfx("select")
		_refresh_screen()


func _run_menu_action(action_id: String) -> void:
	match action_id:
		"menu_back":
			_menu_pop_one()
		"cycle_arrangement":
			_cycle_menu_arrangement()
		"toggle_pause":
			_toggle_pause()
		"one_step":
			_one_step_simulation()
		"push_designate":
			ui_state["sub_tool"] = "mine"
			ui_state["desig_tool_selected"] = false
			ui_state["desig_automining"] = false
			_menu_push("designate")
		"push_build_root":
			_open_build_root()
		"push_build_workshops":
			_menu_push("build_workshops")
		"push_build_furnaces":
			_menu_push("build_furnaces")
		"push_build_furniture":
			_menu_push("build_furniture")
		"push_build_constructions":
			_menu_push("build_constructions")
		"build_pick_depot":
			_enter_build_depot()
		"build_pick_farm_plot":
			_enter_build_farm_plot()
		"push_stockpile":
			ui_state["sub_tool"] = "sp_stone"
			_menu_push("stockpile")
		"stockpile_rename":
			var sp_kind: String = str(ui_state.get("sub_tool", "sp_stone"))
			var sp_def: Dictionary = sim.get_stockpile_def(sp_kind)
			if not sp_def.is_empty():
				_open_text_entry("stockpile_name", str(sp_def["name"]), {"stockpile_kind": sp_kind})
		"push_building_query":
			_snap_cursor_to_nearest_building()
			_menu_push("building_query")
		"push_building_items":
			_snap_cursor_to_nearest_building()
			_menu_push("building_items")
		"building_item_forbid", "building_item_dump", "building_item_melt", "building_item_hide":
			# Prompt 16.1 ref 61: t f/d/m/h toggles write back.
			var _bi: Array = _get_items_in_cursor_building()
			var _bk: String = {"building_item_forbid": "f", "building_item_dump": "d", "building_item_melt": "m", "building_item_hide": "h"}[action_id]
			var _bidx: int = clampi(int(menu.top().get("list_index", 0)) - 1, 0, maxi(0, _bi.size() - 1)) # row0=[B] part ref61
			if not _bi.is_empty():
				preload("res://scripts/view_mode_actions.gd").toggle_item_flag(_bi[_bidx], _bk)
			audio.play_sfx("select")
			_refresh_screen()
		"building_rename_at_cursor":
			var bcx: int = int(ui_state["cursor_x"])
			var bcy: int = int(ui_state["cursor_y"])
			var bcz: int = sim.camera.z
			if sim.world.is_revealed(bcx, bcy, bcz):
				var bids_r: Array = sim.world.get_buildings_at(bcx, bcy, bcz)
				if not bids_r.is_empty():
					var bld_r: Dictionary = sim.get_building_by_id(int(bids_r[0]))
					if not bld_r.is_empty():
						_open_text_entry("building_name", str(bld_r.get("name", "")), {"building_id": int(bld_r["id"])})
		"building_remove_at_cursor":
			_building_remove_at_cursor()
		"workshop_queue_primary":
			_queue_workshop_task_at_cursor(false)
		"workshop_queue_secondary":
			_queue_workshop_task_at_cursor(true)
		"workshop_cancel_task", "workshop_toggle_repeat", "workshop_toggle_suspend":
			_workshop_task_action_at_cursor(action_id)
		"push_view_units":
			# 16.2: nearest creature, no exact-tile placement; entering
			# resets tie cycle to first (lowest id) tied creature.
			ui_state["view_unit_tab"] = "g"
			var vcx0: int = int(ui_state["cursor_x"])
			var vcy0: int = int(ui_state["cursor_y"])
			var vcz0: int = sim.camera.z
			ui_state["view_anchor_x"] = vcx0
			ui_state["view_anchor_y"] = vcy0
			ui_state["view_anchor_z"] = vcz0
			ui_state["view_anchor_valid"] = true
			var IM = preload("res://scripts/inspection_modes.gd")
			var ties: Array = IM.nearest_creatures(sim, vcx0, vcy0, vcz0)
			if not ties.is_empty():
				var sel: Dictionary = ties[0]
				ui_state["view_unit_selected_id"] = int(sel["id"])
				ui_state["cursor_x"] = int(sel["x"])
				ui_state["cursor_y"] = int(sel["y"])
				sim.camera.z = int(sel.get("z", vcz0))
			else:
				ui_state["view_unit_selected_id"] = -1
			ui_state["view_unit_cursor_idx"] = 0
			_menu_push("view_units")
		"view_unit_tab_g":
			ui_state["view_unit_tab"] = "g"
			menu.top()["list_index"] = 0
			menu.top()["scroll_offset"] = 0
			audio.play_sfx("select")
			_refresh_screen()
		"view_unit_tab_i":
			ui_state["view_unit_tab"] = "i"
			menu.top()["list_index"] = 0
			menu.top()["scroll_offset"] = 0
			audio.play_sfx("select")
			_refresh_screen()
		"view_unit_tab_p":
			ui_state["view_unit_tab"] = "p"
			menu.top()["list_index"] = 0
			menu.top()["scroll_offset"] = 0
			audio.play_sfx("select")
			_refresh_screen()
		"view_unit_tab_w":
			ui_state["view_unit_tab"] = "w"
			menu.top()["list_index"] = 0
			menu.top()["scroll_offset"] = 0
			audio.play_sfx("select")
			_refresh_screen()
		"view_unit_open_status":
			var scx: int = int(ui_state["cursor_x"])
			var scy: int = int(ui_state["cursor_y"])
			var scz: int = sim.camera.z
			if sim.world.is_revealed(scx, scy, scz):
				var scids: Array = sim.world.get_creatures_at(scx, scy, scz)
				if not scids.is_empty():
					var sidx: int = clampi(int(ui_state.get("view_unit_cursor_idx", 0)), 0, scids.size() - 1)
					_menu_push("unit_detail", {"data": {"unit_id": int(scids[sidx])}})
		"view_unit_next":
			# 16.2: repeated v cycles equal-distance ties from the
			# anchor cursor, ascending id, wrapping; stack cyclable
			# creature by creature. Anchor invalid (cursor/z moved)
			# resets to first tied creature at the new cursor.
			var IMn = preload("res://scripts/inspection_modes.gd")
			var anchor_ok: bool = bool(ui_state.get("view_anchor_valid", false))
			var ncx: int = int(ui_state.get("view_anchor_x", ui_state["cursor_x"])) if anchor_ok else int(ui_state["cursor_x"])
			var ncy: int = int(ui_state.get("view_anchor_y", ui_state["cursor_y"])) if anchor_ok else int(ui_state["cursor_y"])
			var ncz: int = int(ui_state.get("view_anchor_z", sim.camera.z)) if anchor_ok else sim.camera.z
			if not anchor_ok:
				ui_state["view_anchor_x"] = ncx
				ui_state["view_anchor_y"] = ncy
				ui_state["view_anchor_z"] = ncz
				ui_state["view_anchor_valid"] = true
			var nties: Array = IMn.nearest_creatures(sim, ncx, ncy, ncz)
			if nties.is_empty():
				ui_state["view_unit_selected_id"] = -1
			else:
				var nsel: Dictionary = IMn.cycle_tie(nties, int(ui_state.get("view_unit_selected_id", -1))) if anchor_ok else nties[0]
				ui_state["view_unit_selected_id"] = int(nsel["id"])
				ui_state["cursor_x"] = int(nsel["x"])
				ui_state["cursor_y"] = int(nsel["y"])
				sim.camera.z = int(nsel.get("z", ncz))
				var stack_ids: Array = sim.world.get_creatures_at(int(nsel["x"]), int(nsel["y"]), sim.camera.z)
				ui_state["view_unit_cursor_idx"] = maxi(0, stack_ids.find(int(nsel["id"])))
			audio.play_sfx("select")
			_refresh_screen()
		"follow_view_unit":
			_follow_view_unit()
		"view_unit_nickname":
			var vcx: int = int(ui_state["cursor_x"])
			var vcy: int = int(ui_state["cursor_y"])
			var vcz: int = sim.camera.z
			if sim.world.is_revealed(vcx, vcy, vcz):
				var vcids: Array = sim.world.get_creatures_at(vcx, vcy, vcz)
				if not vcids.is_empty():
					var vidx: int = clampi(int(menu.top().get("list_index", 0)), 0, vcids.size() - 1)
					var vc: Dictionary = sim.get_creature_by_id(int(vcids[vidx]))
					if not vc.is_empty():
						var fid_v: String = "dwarf_nickname" if str(vc.get("species", "")) == "dwarf" else "animal_name"
						_open_text_entry(fid_v, str(vc.get("nickname", "")), {"creature_id": int(vc["id"])})
		"view_unit_profession":
			var pcx: int = int(ui_state["cursor_x"])
			var pcy: int = int(ui_state["cursor_y"])
			var pcz: int = sim.camera.z
			if sim.world.is_revealed(pcx, pcy, pcz):
				var pcids: Array = sim.world.get_creatures_at(pcx, pcy, pcz)
				if not pcids.is_empty():
					var pidx: int = clampi(int(menu.top().get("list_index", 0)), 0, pcids.size() - 1)
					var pc: Dictionary = sim.get_creature_by_id(int(pcids[pidx]))
					if not pc.is_empty() and str(pc.get("species", "")) == "dwarf":
						_open_text_entry("custom_profession", str(pc.get("custom_profession", "")), {"creature_id": int(pc["id"])})
		"push_look":
			_menu_push("look")
		"follow_look_unit":
			_follow_unit_at_cursor()
		"push_notes":
			_open_notes_mode()
		"notes_place":
			_notes_place_at_cursor()
		"notes_delete":
			_notes_delete_at_cursor()
		"notes_edit_name":
			_notes_begin_edit_name()
		"notes_edit_text":
			_notes_begin_edit_text()
		"notes_cycle_part":
			ui_state["note_edit_part"] = NotesRoutes.next_symbol_part(str(ui_state.get("note_edit_part", "symbol")))
			audio.play_sfx("select")
			_refresh_screen()
		"notes_adopt_symbol":
			_notes_adopt_symbol()
		"push_notes_routes":
			_notes_open_routes()
		"routes_add":
			_routes_add()
		"push_notes_route_edit":
			_routes_begin_edit()
		"routes_delete":
			_routes_delete()
		"routes_rename":
			_routes_begin_rename()
		"routes_center":
			_routes_center_waypoint()
		"route_edit_add":
			_route_edit_add_waypoint()
		"route_edit_del":
			_route_edit_delete_waypoint()
		"route_edit_center":
			_routes_center_waypoint()
		"push_orders":
			_menu_push("orders")
		"cycle_job_cancel_filter":
			var new_f: String = sim.cycle_job_cancel_filter()
			var fc: Dictionary = JobCancellationCatalogue.get_tier_counts()
			sim.add_announcement("Job Cancellation Announcements -> %s (%d/%d reasons; display only)." % [
				new_f.to_upper(), int(fc.get(new_f, 0)), int(fc.get("total", 25))
			], CP437.LIGHT_CYAN)
			audio.play_sfx("select")
			_refresh_screen()
		"toggle_varied_ground":
			_toggle_varied_ground_tiles()
		"toggle_flow_amounts":
			_toggle_flow_amounts()
		"toggle_desig_priority":
			ui_state["show_desig_priority"] = not bool(ui_state["show_desig_priority"])
			audio.play_sfx("select")
			_refresh_screen()
		"push_embark":
			_open_embark_overlay()
		"push_units":
			_menu_push("units", {"list_index": 0})
		"units_view_selected":
			_units_view_selected()
		"units_zoom_selected":
			_units_zoom_selected()
		"units_follow_selected":
			_units_follow_selected()
		"units_go_building":
			_units_job_verb("go_building")
		"units_remove_worker":
			_units_job_verb("remove_worker")
		"units_toggle_repeat":
			_units_job_verb("toggle_repeat")
		"units_view_job":
			_units_job_verb("view_job")
		"units_toggle_suspend":
			_units_job_verb("toggle_suspend")
		"units_cancel_job":
			_units_job_verb("cancel_job")
		"units_nickname_selected":
			var vis_n: Array[Dictionary] = _get_visible_units()
			if not vis_n.is_empty():
				var un_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, vis_n.size() - 1)
				var uc: Dictionary = vis_n[un_idx]
				var fid_u: String = "dwarf_nickname" if str(uc.get("species", "")) == "dwarf" else "animal_name"
				_open_text_entry(fid_u, str(uc.get("nickname", "")), {"creature_id": int(uc["id"])})
		"units_profession_selected":
			var vis_p: Array[Dictionary] = _get_visible_units()
			if not vis_p.is_empty():
				var up_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, vis_p.size() - 1)
				var upc: Dictionary = vis_p[up_idx]
				if str(upc.get("species", "")) == "dwarf":
					_open_text_entry("custom_profession", str(upc.get("custom_profession", "")), {"creature_id": int(upc["id"])})
		"push_jobs":
			_menu_push("jobs", {"list_index": 0})
		"push_manager_orders":
			_menu_push("manager_orders", {"list_index": 0})
		"jobs_view_unit":
			_jobs_shared_verb("view_unit")
		"jobs_zoom_unit":
			_jobs_shared_verb("zoom_unit")
		"jobs_go_building":
			_jobs_shared_verb("go_building")
		"jobs_remove_worker":
			_jobs_shared_verb("remove_worker")
		"jobs_toggle_repeat":
			_jobs_shared_verb("toggle_repeat")
		"jobs_view_job":
			_jobs_shared_verb("view_job")
		"jobs_toggle_suspend":
			_jobs_shared_verb("toggle_suspend")
		"jobs_cancel_selected":
			_jobs_cancel_selected()
		"work_order_add":
			var wo_new: Dictionary = sim.add_work_order("Make rock blocks")
			sim.add_announcement("Added work order \"%s\"." % str(wo_new["name"]), CP437.LIGHT_GREEN)
			audio.play_sfx("order")
			_refresh_screen()
		"work_order_remove":
			if not sim.work_orders.is_empty():
				var ridx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.work_orders.size() - 1)
				sim.work_orders.remove_at(ridx)
				audio.play_sfx("select")
				_refresh_screen()
		"work_order_inc_prio":
			if sim.work_orders.size() > 1:
				var pidx2: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.work_orders.size() - 1)
				if pidx2 > 0:
					var tmp_wo: Dictionary = sim.work_orders[pidx2]
					sim.work_orders[pidx2] = sim.work_orders[pidx2 - 1]
					sim.work_orders[pidx2 - 1] = tmp_wo
					menu.top()["list_index"] = pidx2 - 1
				audio.play_sfx("select")
				_refresh_screen()
		"work_order_max_prio":
			if sim.work_orders.size() > 1:
				var midx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.work_orders.size() - 1)
				if midx > 0:
					var top_wo: Dictionary = sim.work_orders[midx]
					sim.work_orders.remove_at(midx)
					sim.work_orders.insert(0, top_wo)
					menu.top()["list_index"] = 0
				audio.play_sfx("select")
				_refresh_screen()
		"work_order_rename":
			if not sim.work_orders.is_empty():
				var wo_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.work_orders.size() - 1)
				var wo_sel: Dictionary = sim.work_orders[wo_idx]
				_open_text_entry("work_order_name", str(wo_sel["name"]), {"work_order_id": int(wo_sel["id"])})
		"push_reports":
			# Flag-clear split: opening `r` clears main-view report flags ONLY,
			# capturing previously lit categories for flag sentences inside `r`.
			# Per-report `unread` indicators remain true until Enter opens the report.
			var lit_ui: Array[String] = ReportsSystem.clear_ui_report_flags(ui_state)
			var lit_sim: Array[String] = sim.clear_active_report_flags() if sim != null else []
			var merged_lit: Array[String] = []
			for c in lit_ui:
				if not (c in merged_lit):
					merged_lit.append(c)
			for c in lit_sim:
				if not (c in merged_lit):
					merged_lit.append(c)
			ui_state["report_flag_banner_cats"] = merged_lit
			ui_state["report_filter"] = "all"
			ui_state["report_feedback_msg"] = ""
			_menu_push("reports", {"list_index": 0, "scroll_offset": 0, "disp_scroll_offset": 0})
		"report_open_selected":
			_reports_open_selected()
		"report_zoom_selected":
			_reports_zoom_selected()
		"report_detail_zoom":
			_reports_detail_zoom()
		"report_filter_all":
			_set_report_filter("all")
		"report_filter_combat":
			_set_report_filter("combat")
		"report_filter_sparring":
			_set_report_filter("sparring")
		"report_filter_hunting":
			_set_report_filter("hunting")
		"report_filter_mission":
			_set_report_filter("mission")
		"report_filter_interrogation":
			_set_report_filter("interrogation")
		"report_filter_spoils":
			_set_report_filter("spoils")
		"report_filter_tribute":
			_set_report_filter("tribute")
		"report_filter_unique_action":
			_set_report_filter("unique_action")
		"push_hotkeys":
			_open_hotkeys_overlay()
		"hotkey_jump_selected":
			var sel_j: int = clampi(int(menu.top().get("list_index", 0)), 0, CameraState.BOOKMARK_COUNT - 1)
			_jump_to_bookmark(sel_j)
		"hotkey_save_selected":
			var sel_s: int = clampi(int(menu.top().get("list_index", 0)), 0, CameraState.BOOKMARK_COUNT - 1)
			_save_bookmark(sel_s)
		"hotkey_rename_selected":
			var sel_n: int = clampi(int(menu.top().get("list_index", 0)), 0, CameraState.BOOKMARK_COUNT - 1)
			var bm: Dictionary = sim.camera.get_bookmark(sel_n)
			var hk_lbl: String = "Rename %s" % CameraState.get_bookmark_key_label(sel_n)
			var hk_fb: String = "Location %d" % (sel_n + 1)
			ui_state["hotkey_index"] = sel_n
			_open_text_entry("hotkey_name", str(bm.get("name", hk_fb)), {"slot": sel_n}, hk_lbl, hk_fb)
		"hotkey_clear_selected":
			var sel_x: int = clampi(int(menu.top().get("list_index", 0)), 0, CameraState.BOOKMARK_COUNT - 1)
			sim.camera.clear_bookmark(sel_x)
			sim.add_announcement("Cleared bookmark %s." % CameraState.get_bookmark_key_label(sel_x), CP437.LIGHT_GREY)
			audio.play_sfx("select")
			_refresh_screen()
		"status_rename_fortress":
			_open_text_entry("fortress_name", sim.fortress_name)
		"status_rename_group":
			_open_text_entry("group_name", sim.group_name)
		"status_rename_world":
			_open_text_entry("world_name", sim.world_name)
		"status_rename_adventurer":
			_open_text_entry("adventurer_name", sim.adventurer_name)
		"squad_add":
			var sq_new: Dictionary = sim.add_squad("")
			if menu.current_id() in ["military", "squads"]:
				menu.top()["list_index"] = maxi(0, sim.squads.size() - 1)
			sim.add_announcement("Formed squad \"%s\"." % str(sq_new["name"]), CP437.LIGHT_GREEN)
			audio.play_sfx("order")
			_refresh_screen()
		"squad_rename":
			if not sim.squads.is_empty():
				var sq_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.squads.size() - 1)
				var sq_sel: Dictionary = sim.squads[sq_idx]
				_open_text_entry("squad_name", str(sq_sel["name"]), {"squad_id": int(sq_sel["id"])})
		"squad_disband":
			if not sim.squads.is_empty():
				var sqd_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.squads.size() - 1)
				var sqd_name: String = str(sim.squads[sqd_idx]["name"])
				var sqd_res: Dictionary = sim.disband_squad(int(sim.squads[sqd_idx]["id"]))
				if bool(sqd_res.get("ok", false)):
					sim.add_announcement("Disbanded squad \"%s\"." % sqd_name, CP437.LIGHT_GREY)
					menu.top()["list_index"] = maxi(0, mini(sqd_idx, sim.squads.size() - 1))
				audio.play_sfx("order")
				_refresh_screen()
		"squad_assign_candidate":
			if not sim.squads.is_empty():
				var sqa_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.squads.size() - 1)
				var sqa: Dictionary = sim.squads[sqa_idx]
				sim.normalize_squads()
				var free_pos: int = -1
				for p_i in range(sqa["positions"].size()):
					if int(sqa["positions"][p_i].get("creature_id", 0)) <= 0:
						free_pos = p_i
						break
				var cands: Array = sim.squad_candidates()
				if free_pos >= 0 and not cands.is_empty():
					var cand: Dictionary = cands[0]
					var asg: Dictionary = sim.assign_squad_position(int(sqa["id"]), free_pos, int(cand["id"]))
					if bool(asg.get("ok", false)):
						sim.add_announcement("%s joined \"%s\"." % [str(cand["name"]), str(sqa["name"])], CP437.LIGHT_GREEN)
					else:
						sim.add_announcement("Could not assign candidate (%s)." % str(asg.get("reason", "")), CP437.LIGHT_GREY)
				else:
					sim.add_announcement("No vacant position or candidate.", CP437.LIGHT_GREY)
				audio.play_sfx("order")
				_refresh_screen()
		"squad_remove_member":
			if not sim.squads.is_empty():
				var sqr_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.squads.size() - 1)
				var sqr: Dictionary = sim.squads[sqr_idx]
				sim.normalize_squads()
				var last_pos: int = -1
				for p_j in range(sqr["positions"].size()):
					if int(sqr["positions"][p_j].get("creature_id", 0)) > 0:
						last_pos = p_j
				if last_pos >= 0:
					var rem: Dictionary = sim.unassign_squad_position(int(sqr["id"]), last_pos)
					if bool(rem.get("ok", false)):
						sim.add_announcement("Removed member from \"%s\"." % str(sqr["name"]), CP437.LIGHT_GREY)
				else:
					sim.add_announcement("Squad has no members to remove.", CP437.LIGHT_GREY)
				audio.play_sfx("order")
				_refresh_screen()
		"uniform_add":
			var un_new: Dictionary = sim.add_uniform("")
			sim.add_announcement("Created uniform \"%s\"." % str(un_new["name"]), CP437.LIGHT_GREEN)
			audio.play_sfx("order")
			_refresh_screen()
		"uniform_rename":
			if not sim.uniforms.is_empty():
				var un_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.uniforms.size() - 1)
				var un_sel: Dictionary = sim.uniforms[un_idx]
				_open_text_entry("uniform_name", str(un_sel["name"]), {"uniform_id": int(un_sel["id"])})
		"burrow_add":
			var br_new: Dictionary = sim.add_burrow("")
			if menu.current_id() == "burrows":
				menu.top()["list_index"] = maxi(0, sim.burrows.size() - 1)
			sim.add_announcement("Defined burrow \"%s\"." % str(br_new["name"]), CP437.LIGHT_GREEN)
			audio.play_sfx("order")
			_refresh_screen()
		"burrow_rename":
			if not sim.burrows.is_empty():
				var br_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.burrows.size() - 1)
				var br_sel: Dictionary = sim.burrows[br_idx]
				_open_text_entry("burrow_name", str(br_sel["name"]), {"burrow_id": int(br_sel["id"])})
		"zone_add":
			var zn_new: Dictionary = sim.add_zone("")
			if menu.current_id() == "zones":
				menu.top()["list_index"] = maxi(0, sim.zones.size() - 1)
			sim.add_announcement("Created zone \"%s\"." % str(zn_new["name"]), CP437.LIGHT_GREEN)
			audio.play_sfx("order")
			_refresh_screen()
		"zone_rename":
			if not sim.zones.is_empty():
				var zn_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.zones.size() - 1)
				var zn_sel: Dictionary = sim.zones[zn_idx]
				_open_text_entry("zone_name", str(zn_sel["name"]), {"zone_id": int(zn_sel["id"])})
		"location_add":
			var loc_new: Dictionary = sim.add_location("", "Tavern")
			if menu.current_id() == "locations":
				menu.top()["list_index"] = maxi(0, sim.locations.size() - 1)
			sim.add_announcement("Established location \"%s\"." % str(loc_new["name"]), CP437.LIGHT_GREEN)
			audio.play_sfx("order")
			_refresh_screen()
		"location_rename":
			if not sim.locations.is_empty():
				var loc_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.locations.size() - 1)
				var loc_sel: Dictionary = sim.locations[loc_idx]
				_open_text_entry("location_name", str(loc_sel["name"]), {"location_id": int(loc_sel["id"])})
		"macro_add":
			var mc_new: Dictionary = sim.add_macro("")
			if menu.current_id() == "options":
				menu.top()["list_index"] = maxi(0, sim.macros.size() - 1)
			sim.add_announcement("Added macro \"%s\"." % str(mc_new["name"]), CP437.LIGHT_GREEN)
			audio.play_sfx("order")
			_refresh_screen()
		"macro_rename":
			if not sim.macros.is_empty():
				var mc_idx: int = clampi(int(menu.top().get("list_index", 0)), 0, sim.macros.size() - 1)
				var mc_sel: Dictionary = sim.macros[mc_idx]
				_open_text_entry("macro_name", str(mc_sel["name"]), {"macro_id": int(mc_sel["id"])})
		"options_continue_playing":
			_close_options_and_continue()
		"options_save_and_continue":
			_fortress_save_and_continue()
		"options_save_and_title":
			_fortress_save_and_return_to_title()
		"options_open_abandon":
			_menu_push("options_abandon_confirm")
		"options_confirm_abandon":
			_fortress_abandon_and_return_to_title()
		"options_open_retire":
			_menu_push("options_retire_confirm")
		"options_confirm_retire":
			_fortress_retire_and_return_to_title()
		"options_open_keybindings":
			_open_keybindings_editor()
		"keybind_reset_selected":
			_keybind_reset_selected()
		"keybind_reset_all":
			_keybind_reset_all()
		"options_open_export_image":
			_open_export_local_image()
		"export_toggle_designations":
			ui_state["export_show_designations"] = not bool(ui_state.get("export_show_designations", false))
			audio.play_sfx("select")
			_refresh_screen()
		"options_open_music":
			_menu_push("options_music", {"list_index": 0})
		"options_toggle_music":
			_options_toggle_music()
		"options_step_music_volume":
			_options_step_music_volume(1)
		"push_status":
			ui_state["status_subscreen"] = ""
			ui_state["status_tab_idx"] = 0
			ui_state["status_sub_list_idx"] = 0
			_menu_push("status")
		"push_announcements":
			ui_state["unread_announcements"] = false
			ui_state["alert_entry"] = {}
			ui_state["ann_feedback_msg"] = ""
			var prev_cam: Dictionary = {
				"x": sim.camera.x if sim != null and sim.camera != null else 0,
				"y": sim.camera.y if sim != null and sim.camera != null else 0,
				"z": sim.camera.z if sim != null and sim.camera != null else 0,
				"cursor_x": int(ui_state.get("cursor_x", 0)),
				"cursor_y": int(ui_state.get("cursor_y", 0)),
				"follow_target_id": sim.camera.follow_target_id if sim != null and sim.camera != null else 0,
			}
			_menu_push("announcements", {
				"list_index": maxi(0, sim.get_log_announcements().size() - 1),
				"prev_cam": prev_cam,
				"zoomed": false,
			})
		"push_legends":
			ui_state["civ_subtab"] = "world"
			ui_state["civ_holdings_on"] = false
			ui_state["civ_legend_on"] = false
			_menu_push("legends", {"list_index": 0})
		"push_help":
			_menu_push("help", {"list_index": 0})
		"push_military":
			ui_state["military_tab"] = "positions"
			_menu_push("military")
		"military_tab_positions":
			ui_state["military_tab"] = "positions"
			audio.play_sfx("select")
			_refresh_screen()
		"military_tab_alerts":
			ui_state["military_tab"] = "alerts"
			audio.play_sfx("select")
			_refresh_screen()
		"military_tab_equip":
			ui_state["military_tab"] = "equip"
			audio.play_sfx("select")
			_refresh_screen()
		"push_orders_forbid":
			_menu_push("orders_forbid")
		"push_designate_properties":
			ui_state["desig_prop_tool"] = "reclaim"
			_menu_push("designate_properties")
		"toggle_desig_marker":
			ui_state["desig_marker_only"] = not bool(ui_state.get("desig_marker_only", false))
			audio.play_sfx("select")
			_refresh_screen()
		"push_squads":
			_menu_push("squads")
		"push_burrows":
			_menu_push("burrows")
		"push_hauling":
			_menu_push("hauling")
		"push_zones":
			ui_state["zones_placing"] = false
			_menu_push("zones")
		"push_stockpile_settings":
			_menu_push("stockpile_settings", {"list_index": 0, "scroll_offset": 0})
		"push_rooms":
			_menu_push("rooms", {"list_index": 0, "scroll_offset": 0})
		"push_locations":
			_menu_push("locations")
		"push_nobles":
			_menu_push("nobles")
		"push_options":
			_open_options_menu()
		"push_movies":
			_menu_push("movies")
		"push_depot_access":
			_menu_push("depot_access")
		"edit_traffic", "edit_fluid", "edit_contaminant", "edit_shape", "edit_smooth", "edit_desig_toggle", "edit_light_outside":
			_queue_live_tile_edit(action_id)
		_:
			if action_id.begins_with("build_ws_"):
				var wid: String = action_id.substr(9)
				for entry in GlyphTable.BUILD_WORKSHOPS:
					if str(entry["id"]) == wid:
						_enter_build_workshop(entry)
						return
				for entry in GlyphTable.BUILD_FURNACES:
					if str(entry["id"]) == wid:
						_enter_build_workshop(entry)
						return
			elif action_id.begins_with("build_furn_"):
				var fid: String = action_id.substr(11)
				for entry in GlyphTable.BUILD_FURNITURE:
					if str(entry["id"]) == fid:
						_enter_build_furniture(entry)
						return
			elif action_id.begins_with("build_const_"):
				var cid: String = action_id.substr(12)
				for entry in GlyphTable.BUILD_CONSTRUCTIONS:
					if str(entry["id"]) == cid:
						_enter_build_construction(entry)
						return
			elif action_id.begins_with("embark_biome_"):
				var b_idx: int = int(action_id.substr(13))
				_quick_embark_biome(b_idx)
			elif action_id.begins_with("prop_"):
				ui_state["desig_prop_tool"] = action_id.substr(5)
				audio.play_sfx("select")
				_refresh_screen()
			elif action_id.begins_with("tool_"):
				_clear_box_anchor()
				ui_state["sub_tool"] = action_id.substr(5)
				ui_state["desig_tool_selected"] = true
				ui_state["desig_automining"] = false
				audio.play_sfx("select")
				_refresh_screen()


func _trigger_determinism_test() -> void:
	var report: Dictionary = Simulation.run_determinism_test(sim.world_seed, 1000, sim.world.get_worldgen_params())
	sim.last_determinism_report = report
	var ok: bool = bool(report["passed"])
	var msg: String = "Determinism Test (1,000 ticks, Seed %d): %s [Hash %s == %s, %d announcements]." % [
		int(report["seed"]),
		"PASS" if ok else "FAIL",
		str(report["hash_a"]),
		str(report["hash_b"]),
		int(report["announcement_count"]),
	]
	sim.add_announcement(msg, CP437.LIGHT_GREEN if ok else CP437.LIGHT_RED)
	audio.play_sfx("pass" if ok else "fail")
	_refresh_screen()


func _save_game() -> void:
	if _save_in_progress:
		return
	if not active_world_folder.is_empty():
		_save_in_progress = true
		var wres: Dictionary = await _save_active_fortress_world()
		_save_in_progress = false
		if not is_inside_tree():
			return
		if bool(wres.get("ok", false)):
			sim.add_announcement("Fortress saved to %s (Tick %d)." % [str(wres.get("folder", active_world_folder)), sim.tick], CP437.LIGHT_GREEN)
			audio.play_sfx("order")
		else:
			sim.add_announcement("Save failed: %s" % str(wres.get("error", "unknown")), CP437.LIGHT_RED)
			audio.play_sfx("fail")
		_refresh_screen()
		return

	sim.announcement_queue_state = AnnouncementPresentation.capture_queue_state(ui_state, sim)
	var payload: Dictionary = sim.serialize(true)
	var f: FileAccess = FileAccess.open(LOCAL_SAVE_PATH, FileAccess.WRITE)
	if f != null:
		f.store_string(JSON.stringify(payload))
		f.close()
		sim.add_announcement("Fortress saved locally (Tick %d)." % sim.tick, CP437.LIGHT_GREEN)
	else:
		sim.add_announcement("Save failed: could not open local save file.", CP437.LIGHT_RED)
	audio.play_sfx("order")
	_refresh_screen()


func _load_game() -> void:
	var loaded: Variant = null
	if FileAccess.file_exists(LOCAL_SAVE_PATH):
		var f: FileAccess = FileAccess.open(LOCAL_SAVE_PATH, FileAccess.READ)
		if f != null:
			loaded = JSON.parse_string(f.get_as_text())
			f.close()

	if loaded is Dictionary:
		sim = Simulation.deserialize(loaded as Dictionary)
		AnnouncementPresentation.restore_queue_state_on_load(ui_state, sim)
		_restore_time_controls()
		_last_ann_count = sim.total_announcements_added
		ui_state["text_edit_active"] = false
		ui_state["text_edit_target"] = ""
		ui_state["route_index"] = clampi(int(ui_state.get("route_index", 0)), 0, maxi(0, sim.patrol_routes.size() - 1))
		ui_state["waypoint_index"] = 0
		var mw: int = maxi(1, renderer.map_rect.size.x)
		var mh: int = maxi(1, renderer.map_rect.size.y)
		sim.camera.set_viewport_size(mw, mh, sim.world)
		if sim.camera.is_following():
			_update_follow_camera()
		else:
			_sync_ui_from_camera()
		ui_state["cursor_x"] = clampi(sim.camera.x + mw / 2, 0, sim.world.width - 1)
		ui_state["cursor_y"] = clampi(sim.camera.y + mh / 2, 0, sim.world.height - 1)
		# Requirement 2 (VRF_12_Q_OPEN_BOX_REOPEN): load generates NO announcement of its own;
		# bottom lines remain the saved lines in saved order.
		audio.play_sfx("pass")
	else:
		sim.add_announcement("No saved fortress found to load.", CP437.YELLOW)
		audio.play_sfx("fail")
	_refresh_screen()


# =============================================================================
# Classic Dwarf Fortress 0.47.05 Title Screen, Worldgen, Mode Select, Arena & Adventurer
# =============================================================================

func _init_worldgen_configs() -> void:
	var rng1 := SeededRng.new(1337, 404)
	create_world_cfg = {
		"size_idx": 3, # 0=Pocket, 1=Smaller, 2=Small, 3=Medium, 4=Large
		"history_idx": 2, # 0=Very Short, 1=Short, 2=Medium, 3=Long, 4=Very Long
		"civs_idx": 2,
		"sites_idx": 2,
		"beasts_idx": 2,
		"savagery_idx": 2,
		"minerals_idx": 2, # 2=Sparse
		"primary_biome": "temperate_grassland",
		"seed": 1337,
		"seed_str": "1337",
		"world_name": NameGenerator.generate_world_name(rng1),
		"world_name_custom": false,
		"name_regen_step": 0,
	}
	var rng2 := SeededRng.new(2048, 404)
	adv_world_cfg = {
		"subview": "presets",
		"preset_idx": 0,
		"preset_title": "LARGE ISLAND",
		"param_idx": 0,
		"param_vals": {},
		"param_sets": WorldGenParamsOwner.shipped_sets(),
		"status_msg": "",
		"custom_seed": false,
		"primary_biome": "temperate_grassland",
		"blocks_x": 6,
		"blocks_y": 6,
		"sky_levels": SimWorld.DEFAULT_SKY_LEVELS,
		"soil_levels": 2,
		"stone_levels": 4,
		"cavern_levels": 3,
		"magma_levels": 2,
		"underworld_levels": 2,
		"start_year": 251,
		"seed": 2048,
		"seed_str": "2048",
		"world_name": NameGenerator.generate_world_name(rng2),
		"world_name_custom": false,
		"name_regen_step": 0,
	}


func _return_to_title(msg: String = "", fg: int = CP437.LCYAN) -> void:
	app_screen = "title"
	title_status_msg = msg
	title_status_fg = fg
	if menu != null:
		menu.reset_to_main()
		_sync_ui_from_menu()
	audio.play_sfx("select")
	_refresh_screen()


func _open_options_menu() -> void:
	if sim != null and sim.camera != null:
		_options_snapshot = {
			"paused": bool(ui_state.get("paused", false)),
			"cam_x": sim.camera.x,
			"cam_y": sim.camera.y,
			"cam_z": sim.camera.z,
			"follow_target_id": sim.camera.follow_target_id,
			"menu_arrangement": sim.camera.menu_arrangement,
			"minimap_visible": sim.camera.minimap_visible,
			"cursor_x": int(ui_state.get("cursor_x", 0)),
			"cursor_y": int(ui_state.get("cursor_y", 0)),
		}
	ui_state["options_status_msg"] = ""
	ui_state["options_status_fg"] = CP437.LCYAN
	ui_state["keybind_capture_active"] = false
	ui_state["keybind_status_msg"] = ""
	ui_state["export_status_msg"] = ""
	_tick_accum = 0.0
	_menu_push("options", {"list_index": 0})


func _restore_options_snapshot() -> void:
	if _options_snapshot.is_empty() or sim == null or sim.camera == null:
		return
	ui_state["paused"] = bool(_options_snapshot.get("paused", false))
	sim.camera.menu_arrangement = int(_options_snapshot.get("menu_arrangement", sim.camera.menu_arrangement))
	sim.camera.minimap_visible = bool(_options_snapshot.get("minimap_visible", sim.camera.minimap_visible))
	renderer.compute_layout(terminal.cols, terminal.rows, sim.camera.menu_arrangement)
	var mw: int = maxi(1, renderer.map_rect.size.x)
	var mh: int = maxi(1, renderer.map_rect.size.y)
	sim.camera.set_viewport_size(mw, mh, sim.world)
	sim.camera.x = int(_options_snapshot.get("cam_x", sim.camera.x))
	sim.camera.y = int(_options_snapshot.get("cam_y", sim.camera.y))
	sim.camera.z = int(_options_snapshot.get("cam_z", sim.camera.z))
	sim.camera.follow_target_id = int(_options_snapshot.get("follow_target_id", 0))
	sim.camera.clamp_to_world(sim.world)
	ui_state["cursor_x"] = int(_options_snapshot.get("cursor_x", ui_state.get("cursor_x", 0)))
	ui_state["cursor_y"] = int(_options_snapshot.get("cursor_y", ui_state.get("cursor_y", 0)))
	_sync_ui_from_camera()


func _close_options_and_continue() -> void:
	_clear_box_anchor()
	ui_state["keybind_capture_active"] = false
	ui_state["options_status_msg"] = ""
	_restore_options_snapshot()
	_options_snapshot.clear()
	menu.reset_to_main()
	_sync_ui_from_menu()
	audio.play_sfx("select")
	_refresh_screen()


func _save_active_fortress_world(moment_kind: String = "saving") -> Dictionary:
	if sim == null or sim.world == null:
		return {"ok": false, "folder": "", "error": "Save failed: no active fortress to save."}
	if active_world_folder.is_empty():
		active_world_folder = world_store.allocate_next_folder()
	# Restore pre-options camera/arrangement before serializing so save reflects player's exact view
	_restore_options_snapshot()
	var rec: Dictionary = world_store.load_world(active_world_folder)
	if rec.is_empty():
		rec = {
			"folder": active_world_folder,
			"world_name": sim.world_name,
			"fortress_name": sim.fortress_name,
			"group_name": sim.group_name,
			"adventurer_name": sim.adventurer_name,
			"world_seed": sim.world_seed,
			"world_seed_str": sim.world_seed_str,
			"start_year": sim.start_year,
			"worldgen_params": sim.world.get_worldgen_params(),
			"legends_entries": sim.legends_entries.duplicate(true),
		}
	rec["world_name"] = sim.world_name
	rec["fortress_name"] = sim.fortress_name
	rec["group_name"] = sim.group_name
	rec["adventurer_name"] = sim.adventurer_name
	rec["start_year"] = sim.start_year
	rec["legends_entries"] = sim.legends_entries.duplicate(true)
	rec["active_mode"] = "fortress"
	# Prompt 20.1: PAUSE_ON_LOAD:NO remains in this saved state.
	rec["saved_paused"] = bool(ui_state.get("paused", false))
	sim.announcement_queue_state = AnnouncementPresentation.capture_queue_state(ui_state, sim)
	rec["fortress_sim"] = sim.serialize(true)
	rec["fortress_queue_discharged"] = false
	# Prompt 20.5: freeze moment shown before the write;
	# pause/camera captured and restored exactly after.
	var captured: Dictionary = {
		"paused": bool(ui_state.get("paused", false)),
		"cam_x": sim.camera.x, "cam_y": sim.camera.y,
		"cam_z": sim.camera.z,
		"arrangement": sim.camera.menu_arrangement}
	_moment_kind = moment_kind
	_refresh_screen()
	await get_tree().process_frame
	var res: Dictionary = await world_store.save_world_checked_async(active_world_folder, rec)
	res["folder"] = active_world_folder
	res["save_target"] = MomentOwner.manual_save_target(active_world_folder)
	if not bool(res.get("ok", false)) and ("full" in str(res.get("error", "")).to_lower() or "space" in str(res.get("error", "")).to_lower()):
		_moment_kind = "disk_full"
		_refresh_screen()
		await get_tree().process_frame
	_moment_kind = ""
	var restored: Dictionary = MomentOwner.restore_after_save(captured)
	ui_state["paused"] = bool(restored["paused"])
	sim.camera.x = int(restored["cam_x"])
	sim.camera.y = int(restored["cam_y"])
	sim.camera.z = int(restored["cam_z"])
	sim.camera.menu_arrangement = int(restored["arrangement"])
	return res


func _autosave_fortress() -> void:
	if _save_in_progress or sim == null:
		return
	_save_in_progress = true
	# Prompt 20.5 ordering: announcement, freeze, pause.
	_moment_stage_log = ["announcement"]
	_process_new_announcements()
	_moment_stage_log.append("freeze")
	var res: Dictionary = await _save_active_fortress_world("autosave")
	_save_in_progress = false
	if not is_inside_tree():
		return
	if bool(res.get("ok", false)):
		if bool(_save_config.get("autosave_pause", false)):
			_moment_stage_log.append("pause_per_autosave_pause")
			ui_state["paused"] = true
	else:
		sim.add_announcement(str(res.get("error", "Autosave failed.")), CP437.LRED)
	_refresh_screen()


func _fortress_save_and_continue() -> void:
	if _save_in_progress:
		return
	_save_in_progress = true
	var res: Dictionary = await _save_active_fortress_world()
	_save_in_progress = false
	if not is_inside_tree():
		return
	if not bool(res.get("ok", false)):
		var err_msg: String = str(res.get("error", "Save failed."))
		ui_state["options_status_msg"] = err_msg
		ui_state["options_status_fg"] = CP437.LRED
		sim.add_announcement(err_msg, CP437.LRED)
		audio.play_sfx("fail")
		_refresh_screen()
		return
	var folder: String = str(res.get("folder", active_world_folder))
	sim.add_announcement("Saved %s to %s (Year %d, Tick %d)." % [sim.fortress_name, folder, sim.start_year, sim.tick], CP437.LGREEN)
	_last_ann_count = sim.total_announcements_added
	audio.play_sfx("pass")
	_close_options_and_continue()


func _fortress_save_and_return_to_title() -> void:
	if _save_in_progress:
		return
	_save_in_progress = true
	var res: Dictionary = await _save_active_fortress_world()
	_save_in_progress = false
	if not is_inside_tree():
		return
	if not bool(res.get("ok", false)):
		var err_msg: String = str(res.get("error", "Save failed."))
		ui_state["options_status_msg"] = err_msg
		ui_state["options_status_fg"] = CP437.LRED
		sim.add_announcement(err_msg, CP437.LRED)
		audio.play_sfx("fail")
		_refresh_screen()
		return
	var folder: String = str(res.get("folder", active_world_folder))
	_options_snapshot.clear()
	audio.play_sfx("pass")
	_return_to_title("Saved %s to %s (Year %d, Tick %d)." % [sim.fortress_name, folder, sim.start_year, sim.tick], CP437.LGREEN)


func _fortress_abandon_and_return_to_title() -> void:
	if _save_in_progress:
		return
	if sim == null:
		_return_to_title("Returned to Title Screen.")
		return
	if active_world_folder.is_empty():
		active_world_folder = world_store.allocate_next_folder()
	var rec: Dictionary = world_store.load_world(active_world_folder)
	if rec.is_empty():
		rec = {
			"folder": active_world_folder,
			"world_name": sim.world_name,
			"fortress_name": sim.fortress_name,
			"group_name": sim.group_name,
			"adventurer_name": sim.adventurer_name,
			"world_seed": sim.world_seed,
			"world_seed_str": sim.world_seed_str,
			"start_year": sim.start_year,
			"worldgen_params": sim.world.get_worldgen_params(),
			"legends_entries": sim.legends_entries.duplicate(true),
		}
	# Preserve fortress announcement history before discharging pending fortress BOX/PAUSE/RECENTER/ALERT (VRF_12_Q_MODE_TRANSITION).
	rec["fortress_announcement_history"] = sim.announcements.duplicate(true)
	AnnouncementPresentation.discharge_mode_queue(ui_state, sim, "abandon")
	ReportsSystem.discharge_mode_reports_on_transition(ui_state, sim, "abandon")
	rec["world_name"] = sim.world_name
	rec["fortress_name"] = sim.fortress_name
	rec["group_name"] = sim.group_name
	rec["start_year"] = sim.start_year
	rec["active_mode"] = ""
	# Step 6: abandon = ruin, persists for reclaim (never deleted).
	rec = ReclaimOwner.end_site(rec, sim.serialize(true), "ruin",
		int(embark_site_state.get("reg_x", -1)),
		int(embark_site_state.get("reg_y", -1)),
		"Abandoned to ruin in year %d." % sim.start_year)
	rec["fortress_queue_discharged"] = true
	var legs: Array = rec.get("legends_entries", [])
	legs.append({
		"id": "fortress_abandoned_%d" % sim.tick,
		"category": "Sites",
		"title": sim.fortress_name,
		"year": sim.start_year,
		"summary": "%s abandoned %s to ruin after %d ticks." % [sim.group_name, sim.fortress_name, sim.tick],
	})
	rec["legends_entries"] = legs
	_save_in_progress = true
	var res: Dictionary = await world_store.save_world_checked_async(active_world_folder, rec)
	_save_in_progress = false
	if not is_inside_tree():
		return
	if not bool(res.get("ok", false)):
		var err_msg: String = str(res.get("error", "Save failed during abandon."))
		menu.pop()
		_sync_ui_from_menu()
		ui_state["options_status_msg"] = err_msg
		ui_state["options_status_fg"] = CP437.LRED
		audio.play_sfx("fail")
		_refresh_screen()
		return
	_options_snapshot.clear()
	_return_to_title("Abandoned %s to ruin in %s. Legends and Adventurer unlocked." % [sim.fortress_name, active_world_folder], CP437.LRED)


func _fortress_retire_and_return_to_title() -> void:
	if _save_in_progress:
		return
	if sim == null:
		_return_to_title("Returned to Title Screen.")
		return
	if active_world_folder.is_empty():
		active_world_folder = world_store.allocate_next_folder()
	var rec: Dictionary = world_store.load_world(active_world_folder)
	if rec.is_empty():
		rec = {
			"folder": active_world_folder,
			"world_name": sim.world_name,
			"fortress_name": sim.fortress_name,
			"group_name": sim.group_name,
			"adventurer_name": sim.adventurer_name,
			"world_seed": sim.world_seed,
			"world_seed_str": sim.world_seed_str,
			"start_year": sim.start_year,
			"worldgen_params": sim.world.get_worldgen_params(),
			"legends_entries": sim.legends_entries.duplicate(true),
		}
	# Preserve fortress announcement history before discharging pending fortress BOX/PAUSE/RECENTER/ALERT (VRF_12_Q_MODE_TRANSITION).
	rec["fortress_announcement_history"] = sim.announcements.duplicate(true)
	AnnouncementPresentation.discharge_mode_queue(ui_state, sim, "retire")
	ReportsSystem.discharge_mode_reports_on_transition(ui_state, sim, "retire")
	rec["world_name"] = sim.world_name
	rec["fortress_name"] = sim.fortress_name
	rec["group_name"] = sim.group_name
	rec["start_year"] = sim.start_year
	rec["active_mode"] = ""
	# Step 6: retire = inhabited site, persists for unretire.
	rec = ReclaimOwner.end_site(rec, sim.serialize(true), "retired",
		int(embark_site_state.get("reg_x", -1)),
		int(embark_site_state.get("reg_y", -1)),
		"Retired in year %d." % sim.start_year)
	rec["fortress_queue_discharged"] = true
	var legs: Array = rec.get("legends_entries", [])
	legs.append({
		"id": "fortress_retired_%d" % sim.tick,
		"category": "Sites",
		"title": sim.fortress_name,
		"year": sim.start_year,
		"summary": "%s retired from %s after %d ticks." % [sim.group_name, sim.fortress_name, sim.tick],
	})
	rec["legends_entries"] = legs
	_save_in_progress = true
	var res: Dictionary = await world_store.save_world_checked_async(active_world_folder, rec)
	_save_in_progress = false
	if not is_inside_tree():
		return
	if not bool(res.get("ok", false)):
		var err_msg: String = str(res.get("error", "Save failed during retire."))
		menu.pop()
		_sync_ui_from_menu()
		ui_state["options_status_msg"] = err_msg
		ui_state["options_status_fg"] = CP437.LRED
		audio.play_sfx("fail")
		_refresh_screen()
		return
	_options_snapshot.clear()
	_return_to_title("Retired %s in %s. Legends and Adventurer unlocked." % [sim.fortress_name, active_world_folder], CP437.YELLOW)


func _fortress_death_and_return_to_title() -> void:
	if _save_in_progress:
		return
	if sim == null:
		_return_to_title("Returned to Title Screen.")
		return
	if active_world_folder.is_empty():
		active_world_folder = world_store.allocate_next_folder()
	var rec: Dictionary = world_store.load_world(active_world_folder)
	if rec.is_empty():
		rec = {
			"folder": active_world_folder,
			"world_name": sim.world_name,
			"fortress_name": sim.fortress_name,
			"group_name": sim.group_name,
			"adventurer_name": sim.adventurer_name,
			"world_seed": sim.world_seed,
			"world_seed_str": sim.world_seed_str,
			"start_year": sim.start_year,
			"worldgen_params": sim.world.get_worldgen_params(),
			"legends_entries": sim.legends_entries.duplicate(true),
		}
	rec["fortress_announcement_history"] = sim.announcements.duplicate(true)
	AnnouncementPresentation.discharge_mode_queue(ui_state, sim, "fortress_death")
	ReportsSystem.discharge_mode_reports_on_transition(ui_state, sim, "fortress_death")
	rec["world_name"] = sim.world_name
	rec["fortress_name"] = sim.fortress_name
	rec["group_name"] = sim.group_name
	rec["start_year"] = sim.start_year
	rec["active_mode"] = ""
	rec = ReclaimOwner.end_site(rec, sim.serialize(true), "ruin",
		int(embark_site_state.get("reg_x", -1)),
		int(embark_site_state.get("reg_y", -1)),
		"Fell to ruin in year %d." % sim.start_year)
	rec["fortress_queue_discharged"] = true
	var legs: Array = rec.get("legends_entries", [])
	legs.append({
		"id": "fortress_fallen_%d" % sim.tick,
		"category": "Sites",
		"title": sim.fortress_name,
		"year": sim.start_year,
		"summary": "%s fell to ruin after %d ticks." % [sim.fortress_name, sim.tick],
	})
	rec["legends_entries"] = legs
	_save_in_progress = true
	var res: Dictionary = await world_store.save_world_checked_async(active_world_folder, rec)
	_save_in_progress = false
	if not is_inside_tree():
		return
	_options_snapshot.clear()
	_return_to_title("%s has fallen in %s. Legends and Adventurer unlocked." % [sim.fortress_name, active_world_folder], CP437.LRED)


func _open_keybindings_editor() -> void:
	ui_state["keybind_capture_active"] = false
	ui_state["keybind_status_msg"] = ""
	_menu_push("options_keybindings", {"list_index": 0})


func _handle_keybind_capture(_ev: InputEventKey, kc: int, bk: String) -> void:
	var total: int = MenuSystem.KEYBINDING_CATALOGUE.size()
	if total <= 0:
		ui_state["keybind_capture_active"] = false
		_refresh_screen()
		return
	var idx: int = clampi(int(menu.top().get("list_index", 0)), 0, total - 1)
	var item: Dictionary = MenuSystem.KEYBINDING_CATALOGUE[idx]
	var bid: String = str(item["id"])
	var blabel: String = str(item["label"])
	if kc == KEY_ESCAPE:
		ui_state["keybind_capture_active"] = false
		ui_state["keybind_status_msg"] = "Rebind cancelled."
		audio.play_sfx("select")
		_refresh_screen()
		return
	if bk.is_empty():
		ui_state["keybind_status_msg"] = "Unsupported key; press a printable key, Space, or Tab (Esc to cancel)."
		audio.play_sfx("fail")
		_refresh_screen()
		return
	menu.rebind(bid, bk)
	menu.save_bindings_to_disk()
	ui_state["keybind_capture_active"] = false
	ui_state["keybind_status_msg"] = "Bound \"%s\" to [%s]." % [blabel, bk]
	audio.play_sfx("order")
	_refresh_screen()


func _keybind_reset_selected() -> void:
	var total: int = MenuSystem.KEYBINDING_CATALOGUE.size()
	if total <= 0:
		return
	var idx: int = clampi(int(menu.top().get("list_index", 0)), 0, total - 1)
	var item: Dictionary = MenuSystem.KEYBINDING_CATALOGUE[idx]
	var bid: String = str(item["id"])
	var blabel: String = str(item["label"])
	menu.reset_single_binding(bid)
	menu.save_bindings_to_disk()
	ui_state["keybind_capture_active"] = false
	ui_state["keybind_status_msg"] = "Reset \"%s\" to default [%s]." % [blabel, menu.get_binding(bid, "")]
	audio.play_sfx("select")
	_refresh_screen()


func _keybind_reset_all() -> void:
	menu.reset_bindings()
	menu.save_bindings_to_disk()
	ui_state["keybind_capture_active"] = false
	ui_state["keybind_status_msg"] = "Reset all key bindings to defaults."
	audio.play_sfx("select")
	_refresh_screen()


func _options_toggle_music() -> void:
	var next_on: bool = not audio.music_enabled
	audio.set_music_enabled(next_on, true)
	ui_state["music_enabled"] = audio.music_enabled
	ui_state["muted"] = not audio.music_enabled
	ui_state["options_status_msg"] = "Music %s (saved to init.txt)." % ("ON" if audio.music_enabled else "OFF")
	ui_state["options_status_fg"] = CP437.LCYAN
	if audio.music_enabled:
		audio.play_sfx("select")
	_refresh_screen()


func _options_step_music_volume(delta_steps: int) -> void:
	var new_vol: int = audio.step_music_volume(delta_steps, true)
	ui_state["music_volume"] = new_vol
	ui_state["options_status_msg"] = "Music Volume: %d/255 (saved to init.txt)." % new_vol
	ui_state["options_status_fg"] = CP437.LCYAN
	audio.play_sfx("select")
	_refresh_screen()


func _open_export_local_image() -> void:
	_clear_box_anchor()
	ui_state["export_status_msg"] = ""
	ui_state["export_status_fg"] = CP437.LGREEN
	if sim != null and sim.world != null and sim.camera != null:
		var mw: int = maxi(1, renderer.map_rect.size.x)
		var mh: int = maxi(1, renderer.map_rect.size.y)
		ui_state["cursor_x"] = clampi(sim.camera.x + mw / 2, 0, sim.world.width - 1)
		ui_state["cursor_y"] = clampi(sim.camera.y + mh / 2, 0, sim.world.height - 1)
	_menu_push("options_export_image")


func _export_image_confirm_corner() -> void:
	var cx: int = int(ui_state["cursor_x"])
	var cy: int = int(ui_state["cursor_y"])
	var cz: int = sim.camera.z
	if not bool(ui_state.get("box_anchor_active", false)):
		ui_state["box_anchor_active"] = true
		ui_state["box_anchor_x"] = cx
		ui_state["box_anchor_y"] = cy
		ui_state["box_anchor_z"] = cz
		ui_state["export_status_msg"] = "Corner 1 set at (%d,%d,Z%d). Move to Corner 2 and press Enter." % [cx, cy, cz]
		ui_state["export_status_fg"] = CP437.YELLOW
		audio.play_sfx("select")
		_refresh_screen()
		return

	var ax: int = int(ui_state["box_anchor_x"])
	var ay: int = int(ui_state["box_anchor_y"])
	var az: int = int(ui_state["box_anchor_z"])
	_clear_box_anchor()
	var flash_phase: bool = bool(ui_state.get("blink_phase", false))
	var show_desig: bool = bool(ui_state.get("export_show_designations", false))
	var res: Dictionary = LocalImageExporter.export_region(
		terminal, renderer, sim, ui_state, ax, ay, az, cx, cy, cz, flash_phase, show_desig
	)
	if not bool(res.get("ok", false)):
		var err_msg: String = str(res.get("error", "Export failed."))
		ui_state["export_status_msg"] = err_msg
		ui_state["export_status_fg"] = CP437.LRED
		sim.add_announcement(err_msg, CP437.LRED)
		audio.play_sfx("fail")
		_refresh_screen()
		return

	var paths: Array = res.get("paths", [])
	var summary: String = ""
	if paths.size() == 1:
		summary = "Exported %dx%d (%dx%dpx) to %s" % [
			int(res["width_tiles"]), int(res["height_tiles"]),
			int(res["pixel_w"]), int(res["pixel_h"]),
			str(paths[0]),
		]
	else:
		summary = "Exported %d Z-levels (%dx%d tiles) starting at %s" % [
			paths.size(), int(res["width_tiles"]), int(res["height_tiles"]), str(paths[0])
		]
	ui_state["export_status_msg"] = summary
	ui_state["export_status_fg"] = CP437.LGREEN
	sim.add_announcement(summary, CP437.LGREEN)
	audio.play_sfx("pass")
	_refresh_screen()


func _is_nav_up(kc: int, hk: String) -> bool:
	return kc == KEY_UP or kc == KEY_KP_8 or hk == "-" or kc == KEY_KP_SUBTRACT


func _is_nav_down(kc: int, hk: String) -> bool:
	return kc == KEY_DOWN or kc == KEY_KP_2 or hk == "+" or hk == "=" or kc == KEY_KP_ADD


func _is_enter(kc: int) -> bool:
	return kc == KEY_ENTER or kc == KEY_KP_ENTER


func _handle_non_fortress_key(_ev: InputEventKey, kc: int, shift: bool, hk: String) -> void:
	match app_screen:
		"intro":
			if kc == KEY_ESCAPE or kc == KEY_SPACE or _is_enter(kc):
				app_screen = "title"
				audio.play_sfx("select")
				_refresh_screen()
		"title":
			_handle_title_key(kc, hk)
		"title_world_list":
			_handle_world_list_key(kc, hk)
		"title_mode_select":
			_handle_mode_select_key(kc, hk)
		"title_options":
			_handle_title_options_key(kc, hk)
		"title_legends":
			_handle_title_legends_key(kc, hk)
		"title_embark_site":
			_handle_embark_site_key(kc, hk)
		"title_prepare_embark":
			_handle_prepare_embark_key(kc, hk)
		"title_prepare_carefully":
			_handle_prepare_carefully_key(kc, hk)
		"title_adventure_create":
			_handle_adventure_create_key(kc, hk)
		"title_create_world":
			_handle_create_world_key(kc, hk)
		"title_advanced_world":
			_handle_advanced_world_key(kc, hk)
		"title_worldgen_progress":
			_handle_worldgen_progress_key(kc, hk)
		"title_about":
			if kc == KEY_ESCAPE or _is_enter(kc):
				_return_to_title()
		"title_arena_source":
			_handle_arena_source_key(kc, hk)
		"title_continue_list":
			_handle_continue_list_key(kc, hk)
		"fortress_intro":
			# Genuine: Enter dismisses to the paused fortress
			# (g08->g09 capture); Esc/Space interim, FortressIntro.
			if FortressIntroOwner.is_dismiss_key(kc):
				app_screen = "fortress"
				audio.play_sfx("select")
				_refresh_screen()
		"title_halted":
			if kc == KEY_ESCAPE or _is_enter(kc):
				_return_to_title()
		"arena":
			_handle_arena_key(kc, shift, hk)
		"adventurer":
			_handle_adventurer_key(kc, hk)


func _handle_arena_source_key(kc: int, hk: String) -> void:
	if kc == KEY_ESCAPE:
		_return_to_title()
		return
	var sources: Array[String] = _get_arena_sources()
	if sources.is_empty():
		return
	if _is_nav_up(kc, hk):
		arena_source_sel_idx = (arena_source_sel_idx - 1 + sources.size()) % sources.size()
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_nav_down(kc, hk):
		arena_source_sel_idx = (arena_source_sel_idx + 1) % sources.size()
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_enter(kc):
		_launch_object_testing_arena()


func _handle_continue_list_key(kc: int, hk: String) -> void:
	if kc == KEY_ESCAPE:
		_return_to_title()
		return
	var saves: Array[Dictionary] = _get_continue_saves()
	if saves.is_empty():
		return
	if _is_nav_up(kc, hk):
		continue_list_sel_idx = clampi(continue_list_sel_idx - 1, 0, saves.size() - 1)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_nav_down(kc, hk):
		continue_list_sel_idx = clampi(continue_list_sel_idx + 1, 0, saves.size() - 1)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_enter(kc):
		var sidx: int = clampi(continue_list_sel_idx, 0, saves.size() - 1)
		var entry: Dictionary = saves[sidx]
		var cfolder: String = str(entry.get("folder", ""))
		if not cfolder.is_empty():
			if str(entry.get("active_mode", "")) == "adventurer":
				_launch_adventurer_for_world(cfolder)
			else:
				_launch_fortress_for_world(cfolder)


func _handle_worldgen_progress_key(kc: int, hk: String) -> void:
	var pan_d: Vector2i = _get_pan_direction(kc)
	if pan_d != Vector2i.ZERO:
		worldgen_progress["pan_x"] = clampi(int(worldgen_progress.get("pan_x", 0)) + pan_d.x, -8, 8)
		worldgen_progress["pan_y"] = clampi(int(worldgen_progress.get("pan_y", 0)) + pan_d.y, -8, 8)
		_refresh_screen()
		return
	if hk == "a" or kc == KEY_ESCAPE:
		# Abort discards the generated world; nothing saved yet.
		worldgen_progress = {}
		audio.play_sfx("select")
		_return_to_title("World generation aborted.", CP437.LGRAY)
		return
	if kc == KEY_SPACE and not bool(worldgen_progress.get("done", false)):
		while not bool(worldgen_progress.get("done", false)):
			_advance_worldgen_phase()
		audio.play_sfx("pass")
		_refresh_screen()
		return
	if _is_enter(kc):
		if not bool(worldgen_progress.get("done", false)):
			while not bool(worldgen_progress.get("done", false)):
				_advance_worldgen_phase()
			_refresh_screen()
			return
		_accept_generated_world()
		return
	if hk == "p" and bool(worldgen_progress.get("done", false)):
		audio.play_sfx("select")
		_refresh_screen()


func _handle_title_options_key(kc: int, hk: String) -> void:
	if kc == KEY_ESCAPE:
		_return_to_title()
		return
	if _is_nav_up(kc, hk):
		title_options_sel_idx = clampi(title_options_sel_idx - 1, 0, 5)
		_refresh_screen()
		return
	if _is_nav_down(kc, hk):
		title_options_sel_idx = clampi(title_options_sel_idx + 1, 0, 5)
		_refresh_screen()
		return
	if _is_enter(kc) and title_options_sel_idx == 0:
		_return_to_title()
	# Greyed Save/Export/Abort and unstaged Key Bindings/Music: no-op, never confirm Abort.

func _handle_title_key(kc: int, hk: String) -> void:
	if kc == KEY_ESCAPE:
		title_options_sel_idx = 0
		app_screen = "title_options"
		audio.play_sfx("select")
		_refresh_screen()
		return
	var entries: Array[Dictionary] = get_title_entries()
	if entries.is_empty():
		return
	if _is_nav_up(kc, hk):
		title_sel_idx = (title_sel_idx - 1 + entries.size()) % entries.size()
		title_status_msg = ""
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_nav_down(kc, hk):
		title_sel_idx = (title_sel_idx + 1) % entries.size()
		title_status_msg = ""
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_enter(kc):
		if world_store != null and not world_store._hydrated:
			await world_store.ensure_hydrated()
			if not is_inside_tree():
				return
			entries = get_title_entries()
		var idx: int = clampi(title_sel_idx, 0, entries.size() - 1)
		var chosen: Dictionary = entries[idx]
		if not bool(chosen.get("available", true)):
			title_status_msg = str(chosen.get("reason", "Unavailable."))
			title_status_fg = CP437.LRED
			audio.play_sfx("fail")
			_refresh_screen()
			return
		var cid: String = str(chosen["id"])
		match cid:
			"continue_playing":
				if _get_continue_saves().is_empty():
					return
				continue_list_sel_idx = 0
				app_screen = "title_continue_list"
				audio.play_sfx("select")
				_refresh_screen()
			"start_playing":
				var folders: Array[String] = world_store.list_world_folders()
				if folders.size() == 1:
					selected_world_folder = folders[0]
					selected_world_record = world_store.load_world(selected_world_folder)
					mode_sel_idx = 0
					mode_status_msg = ""
					app_screen = "title_mode_select"
				else:
					world_list_sel_idx = 0
					app_screen = "title_world_list"
				audio.play_sfx("select")
				_refresh_screen()
			"create_world":
				create_world_sel_idx = 0
				app_screen = "title_create_world"
				audio.play_sfx("select")
				_refresh_screen()
			"advanced_world":
				adv_world_sel_idx = 0
				app_screen = "title_advanced_world"
				audio.play_sfx("select")
				_refresh_screen()
			"arena":
				arena_source_sel_idx = 0
				app_screen = "title_arena_source"
				audio.play_sfx("select")
				_refresh_screen()
			"about":
				app_screen = "title_about"
				audio.play_sfx("select")
				_refresh_screen()
			"quit":
				if not OS.has_feature("web"):
					get_tree().quit()


func _handle_world_list_key(kc: int, hk: String) -> void:
	if kc == KEY_ESCAPE:
		_return_to_title()
		return
	var folders: Array[String] = world_store.list_world_folders()
	if folders.is_empty():
		return
	if _is_nav_up(kc, hk):
		world_list_sel_idx = clampi(world_list_sel_idx - 1, 0, folders.size() - 1)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_nav_down(kc, hk):
		world_list_sel_idx = clampi(world_list_sel_idx + 1, 0, folders.size() - 1)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_enter(kc):
		var fidx: int = clampi(world_list_sel_idx, 0, folders.size() - 1)
		selected_world_folder = folders[fidx]
		selected_world_record = world_store.load_world(selected_world_folder)
		mode_sel_idx = 0
		mode_status_msg = ""
		app_screen = "title_mode_select"
		audio.play_sfx("select")
		_refresh_screen()


func _handle_mode_select_key(kc: int, hk: String) -> void:
	if kc == KEY_ESCAPE:
		_return_to_title()
		mode_status_msg = ""
		audio.play_sfx("select")
		_refresh_screen()
		return
	var modes: Array[Dictionary] = WorldSaveStore.get_world_modes(selected_world_record)
	if modes.is_empty():
		return
	if _is_nav_up(kc, hk):
		mode_sel_idx = (mode_sel_idx - 1 + modes.size()) % modes.size()
		mode_status_msg = ""
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_nav_down(kc, hk):
		mode_sel_idx = (mode_sel_idx + 1) % modes.size()
		mode_status_msg = ""
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_enter(kc):
		var midx: int = clampi(mode_sel_idx, 0, modes.size() - 1)
		var m: Dictionary = modes[midx]
		if not bool(m.get("available", true)):
			mode_status_msg = str(m.get("reason", "Mode locked."))
			audio.play_sfx("fail")
			_refresh_screen()
			return
		var mid: String = str(m["id"])
		match mid:
			"fortress":
				if str(selected_world_record.get("active_mode", "")) == "fortress":
					_launch_fortress_for_world(selected_world_folder)
				else:
					embark_site_state = TitleRenderer.build_default_embark_state(selected_world_record)
					app_screen = "title_embark_site"
					audio.play_sfx("select")
					_refresh_screen()
			"adventurer":
				if str(selected_world_record.get("active_mode", "")) == "adventurer":
					_launch_adventurer_for_world(selected_world_folder)
				else:
					adv_create_state = {"race_idx": 0, "status_idx": 1}
					app_screen = "title_adventure_create"
					audio.play_sfx("select")
					_refresh_screen()
			"legends":
				title_legends_sel_idx = 0
				title_legends_state = {
					"subview": "main",
					"main_idx": 0,
					"sub_idx": 0,
					"filter_str": "",
					"filter_editing": false,
					"status_msg": "",
					"prev_subview": "main",
				}
				app_screen = "title_legends"
				audio.play_sfx("select")
				_refresh_screen()


func _handle_title_legends_key(kc: int, hk: String) -> void:
	if title_legends_state.is_empty():
		title_legends_state = {"subview": "main", "main_idx": 0, "sub_idx": 0, "filter_str": "", "filter_editing": false, "status_msg": ""}
	var subview: String = str(title_legends_state.get("subview", "main"))
	var data: Dictionary = TitleRenderer.build_legends_data(selected_world_record)

	if bool(title_legends_state.get("filter_editing", false)):
		if kc == KEY_ESCAPE or _is_enter(kc):
			title_legends_state["filter_editing"] = false
			audio.play_sfx("select")
			_refresh_screen()
			return
		if kc == KEY_BACKSPACE:
			var cur_f: String = str(title_legends_state.get("filter_str", ""))
			if cur_f.length() > 0:
				title_legends_state["filter_str"] = cur_f.substr(0, cur_f.length() - 1)
				title_legends_state["sub_idx"] = 0
			_refresh_screen()
			return
		if hk.length() == 1 and hk.unicode_at(0) >= 32 and hk.unicode_at(0) <= 126:
			title_legends_state["filter_str"] = str(title_legends_state.get("filter_str", "")) + hk
			title_legends_state["sub_idx"] = 0
			_refresh_screen()
			return
		return

	if kc == KEY_ESCAPE:
		title_legends_state["status_msg"] = ""
		if subview == "detail":
			title_legends_state["subview"] = str(title_legends_state.get("prev_subview", "main"))
			audio.play_sfx("select")
			_refresh_screen()
			return
		if subview != "main":
			title_legends_state["subview"] = "main"
			title_legends_state["filter_str"] = ""
			audio.play_sfx("select")
			_refresh_screen()
			return
		_return_to_title()
		audio.play_sfx("select")
		_refresh_screen()
		return

	if hk == "p":
		title_legends_state["status_msg"] = "Exported map/gen info for %s." % selected_world_folder
		audio.play_sfx("pass")
		_refresh_screen()
		return
	if hk == "x":
		title_legends_state["status_msg"] = "Exported Legends XML dump for %s." % selected_world_folder
		audio.play_sfx("pass")
		_refresh_screen()
		return
	if hk == "d" and subview == "main":
		title_legends_state["status_msg"] = "Exported detailed world map for %s." % selected_world_folder
		audio.play_sfx("pass")
		_refresh_screen()
		return
	if hk == "f" and subview != "main" and subview != "detail":
		title_legends_state["filter_editing"] = true
		title_legends_state["status_msg"] = ""
		audio.play_sfx("select")
		_refresh_screen()
		return

	if subview == "main":
		var cats: Array = data["categories"]
		var cur_i: int = int(title_legends_state.get("main_idx", 0))
		if _is_nav_up(kc, hk):
			title_legends_state["main_idx"] = clampi(cur_i - 1, 0, maxi(0, cats.size() - 1))
			title_legends_sel_idx = int(title_legends_state["main_idx"])
			audio.play_sfx("select")
			_refresh_screen()
			return
		if _is_nav_down(kc, hk):
			title_legends_state["main_idx"] = clampi(cur_i + 1, 0, maxi(0, cats.size() - 1))
			title_legends_sel_idx = int(title_legends_state["main_idx"])
			audio.play_sfx("select")
			_refresh_screen()
			return
		if _is_enter(kc) and cur_i >= 0 and cur_i < cats.size():
			var cid: String = str(cats[cur_i].get("id", ""))
			title_legends_state["status_msg"] = ""
			title_legends_state["filter_str"] = ""
			title_legends_state["sub_idx"] = 0
			if cid in ["figures", "sites", "artifacts", "codices", "regions", "ug_regions", "civs", "structures", "age"]:
				title_legends_state["subview"] = cid
			else:
				title_legends_state["prev_subview"] = "main"
				title_legends_state["detail_title"] = str(cats[cur_i].get("label", "Legends"))
				title_legends_state["detail_body"] = "%s in %s." % [str(cats[cur_i].get("label", "")), str(selected_world_record.get("world_name", "Unknown World"))]
				title_legends_state["subview"] = "detail"
			audio.play_sfx("select")
			_refresh_screen()
		return

	if subview in ["figures", "sites", "codices", "regions", "ug_regions", "civs", "structures", "age"]:
		var items: Array = data.get(subview, [])
		var flt: String = str(title_legends_state.get("filter_str", "")).to_lower()
		var filtered: Array = []
		for it in items:
			var txt: String = ("%s, \"%s\" %s" % [str(it.get("name", "")), str(it.get("translated", "")), str(it.get("type", ""))]) if subview == "sites" else str(it.get("display", ""))
			if flt.is_empty() or txt.to_lower().find(flt) >= 0:
				filtered.append(it)
		if filtered.is_empty():
			return
		var sidx: int = clampi(int(title_legends_state.get("sub_idx", 0)), 0, filtered.size() - 1)
		if _is_nav_up(kc, hk):
			title_legends_state["sub_idx"] = clampi(sidx - 1, 0, filtered.size() - 1)
			audio.play_sfx("select")
			_refresh_screen()
		elif _is_nav_down(kc, hk):
			title_legends_state["sub_idx"] = clampi(sidx + 1, 0, filtered.size() - 1)
			audio.play_sfx("select")
			_refresh_screen()
		elif _is_enter(kc):
			var chosen: Dictionary = filtered[sidx]
			title_legends_state["prev_subview"] = subview
			title_legends_state["detail_title"] = str(chosen.get("display", chosen.get("name", "Record")))
			title_legends_state["detail_body"] = str(chosen.get("summary", ""))
			title_legends_state["subview"] = "detail"
			audio.play_sfx("select")
			_refresh_screen()


func _handle_embark_site_key(kc: int, hk: String) -> void:
	if embark_site_state.is_empty():
		embark_site_state = TitleRenderer.build_default_embark_state(selected_world_record)
	var finder_open: bool = bool(embark_site_state.get("finder_open", false))

	if finder_open:
		if kc == KEY_ESCAPE:
			embark_site_state["finder_open"] = false
			audio.play_sfx("select")
			_refresh_screen()
			return
		var crits: Array = embark_site_state.get("criteria", [])
		var fidx: int = clampi(int(embark_site_state.get("finder_idx", 0)), 0, maxi(0, crits.size() - 1))
		if _is_nav_up(kc, hk):
			embark_site_state["finder_idx"] = clampi(fidx - 1, 0, maxi(0, crits.size() - 1))
			audio.play_sfx("select")
			_refresh_screen()
			return
		if _is_nav_down(kc, hk):
			embark_site_state["finder_idx"] = clampi(fidx + 1, 0, maxi(0, crits.size() - 1))
			audio.play_sfx("select")
			_refresh_screen()
			return
		if kc == KEY_LEFT or kc == KEY_RIGHT or kc == KEY_KP_4 or kc == KEY_KP_6:
			if fidx >= 0 and fidx < crits.size():
				var cd: Dictionary = crits[fidx]
				var vals: Array = cd.get("values", ["N/A"])
				var delta: int = -1 if (kc == KEY_LEFT or kc == KEY_KP_4) else 1
				cd["idx"] = (int(cd.get("idx", 0)) + delta + vals.size()) % vals.size()
				# Genuine: finder dimension change does not touch live rect pre-search.
				audio.play_sfx("select")
				_refresh_screen()
			return
		if _is_enter(kc):
			# Search applies finder dimensions to the rect (not pre-search).
			if crits.size() >= 2:
				var xv: Array = crits[0].get("values", [])
				var yv: Array = crits[1].get("values", [])
				if not xv.is_empty(): embark_site_state["loc_w"] = EmbarkGeo.clamp_axis(int(xv[int(crits[0].get("idx", 0))]))
				if not yv.is_empty(): embark_site_state["loc_h"] = EmbarkGeo.clamp_axis(int(yv[int(crits[1].get("idx", 0))]))
				embark_site_state["loc_x"] = EmbarkGeo.clamp_origin(int(embark_site_state.get("loc_x", 3)), int(embark_site_state["loc_w"]))
				embark_site_state["loc_y"] = EmbarkGeo.clamp_origin(int(embark_site_state.get("loc_y", 9)), int(embark_site_state["loc_h"]))
			# Step 3: finder actually searches the whole world.
			var wp: Dictionary = selected_world_record.get(
				"worldgen_params", {})
			var wsec: Dictionary = wp.get("world", {}) \
				if wp.get("world") is Dictionary else {}
			if SiteSelOwner.has_fields(wsec):
				var res: Dictionary = SiteSelOwner.search(
					SiteSelOwner.bundle(wsec), crits)
				var best: Dictionary = res["best"]
				if int(best["x"]) >= 0:
					embark_site_state["reg_x"] = int(best["x"])
					embark_site_state["reg_y"] = int(best["y"])
					embark_site_state["biome_idx"] = 0
					embark_site_state["finder_matches"] = res["matches"]
					embark_site_state["finder_msg"] = \
						"%d match(es)" % (res["matches"] as Array).size() \
						if bool(res["perfect"]) else \
						"Best candidate: %d/%d" % [int(best["score"]),
						int(res["active"])]
			embark_site_state["finder_open"] = false
			audio.play_sfx("pass")
			_refresh_screen()
			return
		return

	if kc == KEY_ESCAPE:
		app_screen = "title_mode_select"
		audio.play_sfx("select")
		_refresh_screen()
		return
	if kc == KEY_TAB:
		embark_site_state["mode_idx"] = \
			(int(embark_site_state.get("mode_idx", 0)) + 1) % 5
		audio.play_sfx("select")
		_refresh_screen()
		return
	if (hk == "+" or hk == "=" or hk == "-") \
			and int(embark_site_state.get("mode_idx", 0)) == 2:
		# Step 4: +/- cycles origin among real dwarven civs.
		var hist4: Dictionary = WorldHistOwner.history_for_record(
			selected_world_record)
		var dcivs: Array = WorldHistOwner.dwarf_civs(hist4)
		if not dcivs.is_empty():
			var delta4: int = -1 if hk == "-" else 1
			var oi: int = (int(embark_site_state.get("origin_idx", 0))
				+ delta4 + dcivs.size()) % dcivs.size()
			embark_site_state["origin_idx"] = oi
			embark_site_state["origin_civ_id"] = int(dcivs[oi]["id"])
			embark_site_state["civ_name"] = str(dcivs[oi]["translated"])
			embark_site_state["civ_native"] = str(dcivs[oi]["name"])
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "n":
		embark_site_state["notes_open"] = \
			not bool(embark_site_state.get("notes_open", false))
		audio.play_sfx("select")
		_refresh_screen()
		return
	if kc >= KEY_F1 and kc <= KEY_F9:
		embark_site_state["biome_idx"] = kc - KEY_F1
		embark_site_state["mode_idx"] = 0
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "f":
		embark_site_state["finder_open"] = true
		audio.play_sfx("select")
		_refresh_screen()
		return
	if bool(embark_site_state.get("reclaim_list_open", false)):
		var sites6: Array = ReclaimOwner.sites(selected_world_record)
		var sidx6: int = clampi(int(embark_site_state.get("reclaim_idx", 0)),
			0, maxi(0, sites6.size() - 1))
		if kc == KEY_ESCAPE:
			embark_site_state["reclaim_list_open"] = false
			_refresh_screen()
			return
		if _is_nav_up(kc, hk):
			embark_site_state["reclaim_idx"] = maxi(0, sidx6 - 1)
			_refresh_screen()
			return
		if _is_nav_down(kc, hk):
			embark_site_state["reclaim_idx"] = mini(
				maxi(0, sites6.size() - 1), sidx6 + 1)
			_refresh_screen()
			return
		if kc == KEY_TAB:
			embark_site_state["reclaim_history_open"] = \
				not bool(embark_site_state.get("reclaim_history_open", false))
			_refresh_screen()
			return
		if _is_enter(kc) and not sites6.is_empty():
			var site6: Dictionary = sites6[sidx6]
			embark_site_state["reclaim_list_open"] = false
			embark_site_state["reclaim_site_id"] = str(site6["id"])
			embark_site_state["reclaim_kind"] = str(site6["kind"])
			if int(site6.get("reg_x", -1)) >= 0:
				embark_site_state["reg_x"] = int(site6["reg_x"])
				embark_site_state["reg_y"] = int(site6["reg_y"])
			if str(site6["kind"]) == "retired":
				# Unretire: no prepare screen, straight in.
				_launch_fortress_for_world(selected_world_folder, true)
			else:
				# Reclaim: prepare identical to normal embark.
				embark_site_state["prepare_choice"] = 0
				app_screen = "title_prepare_embark"
				_refresh_screen()
			return
		return
	if hk == "R":
		embark_site_state["reclaim_sites"] = \
			ReclaimOwner.sites(selected_world_record)
		embark_site_state["reclaim_list_open"] = true
		embark_site_state["reclaim_idx"] = 0
		embark_site_state["reclaim_history_open"] = false
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "e":
		embark_site_state["prepare_choice"] = 0
		app_screen = "title_prepare_embark"
		audio.play_sfx("select")
		_refresh_screen()
		return

	var pan_d: Vector2i = _get_pan_direction(kc)
	if pan_d != Vector2i.ZERO:
		var wp2: Dictionary = selected_world_record.get(
			"worldgen_params", {})
		var wsec2: Dictionary = wp2.get("world", {}) \
			if wp2.get("world") is Dictionary else {}
		var dims: Vector2i = SiteSelOwner.dims(wsec2)
		var max_x: int = maxi(0, dims.x - 1) if dims.x > 0 else 15
		var max_y: int = maxi(0, dims.y - 1) if dims.y > 0 else 15
		embark_site_state["reg_x"] = clampi(
			int(embark_site_state.get("reg_x", 12)) + pan_d.x, 0, max_x)
		embark_site_state["reg_y"] = clampi(
			int(embark_site_state.get("reg_y", 8)) + pan_d.y, 0, max_y)
		embark_site_state["biome_idx"] = 0
		_refresh_screen()
		return

	if hk in ["u", "m", "h", "k"]:
		var moved := EmbarkGeo.move_rect(embark_site_state, hk)
		embark_site_state["loc_x"] = moved["loc_x"]; embark_site_state["loc_y"] = moved["loc_y"]
		embark_site_state["loc_w"] = moved["loc_w"]; embark_site_state["loc_h"] = moved["loc_h"]
		_refresh_screen()
	elif hk in ["U", "M", "H", "K"]:
		var resized := EmbarkGeo.resize_rect(embark_site_state, hk)
		embark_site_state["loc_x"] = resized["loc_x"]; embark_site_state["loc_y"] = resized["loc_y"]
		embark_site_state["loc_w"] = resized["loc_w"]; embark_site_state["loc_h"] = resized["loc_h"]
		_refresh_screen()


func _handle_prepare_embark_key(kc: int, hk: String) -> void:
	if kc == KEY_ESCAPE:
		app_screen = "title_embark_site"
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_nav_up(kc, hk) or _is_nav_down(kc, hk) or kc == KEY_LEFT or kc == KEY_RIGHT:
		embark_site_state["prepare_choice"] = 1 - clampi(int(embark_site_state.get("prepare_choice", 0)), 0, 1)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_enter(kc):
		var choice: int = clampi(int(embark_site_state.get("prepare_choice", 0)), 0, 1)
		if choice == 0:
			embark_site_state["play_now"] = true
			_launch_fortress_for_world(selected_world_folder)
		else:
			embark_site_state["careful_tab"] = "skills"
			embark_site_state["careful_pane"] = 0
			app_screen = "title_prepare_carefully"
			audio.play_sfx("select")
			_refresh_screen()


func _handle_prepare_carefully_key(kc: int, hk: String) -> void:
	if kc == KEY_ESCAPE:
		app_screen = "title_prepare_embark"
		audio.play_sfx("select")
		_refresh_screen()
		return
	if kc == KEY_TAB:
		var cur_tab: String = str(embark_site_state.get("careful_tab", "skills"))
		embark_site_state["careful_tab"] = "items" if cur_tab == "skills" else "skills"
		embark_site_state["careful_pane"] = 0
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "e":
		embark_site_state["play_now"] = false
		_launch_fortress_for_world(selected_world_folder)
		return
	if kc == KEY_LEFT or kc == KEY_RIGHT or kc == KEY_KP_4 or kc == KEY_KP_6:
		embark_site_state["careful_pane"] = 0 if (kc == KEY_LEFT or kc == KEY_KP_4) else 1
		audio.play_sfx("select")
		_refresh_screen()
		return

	var tab: String = str(embark_site_state.get("careful_tab", "skills"))
	var pane: int = int(embark_site_state.get("careful_pane", 0))
	if tab == "skills":
		if pane == 0:
			var dws: Array = embark_site_state.get("dwarves", [])
			if _is_nav_up(kc, hk):
				embark_site_state["dwarf_idx"] = clampi(int(embark_site_state.get("dwarf_idx", 0)) - 1, 0, maxi(0, dws.size() - 1))
				audio.play_sfx("select")
				_refresh_screen()
			elif _is_nav_down(kc, hk):
				embark_site_state["dwarf_idx"] = clampi(int(embark_site_state.get("dwarf_idx", 0)) + 1, 0, maxi(0, dws.size() - 1))
				audio.play_sfx("select")
				_refresh_screen()
		else:
			var sks: Array = embark_site_state.get("skill_names", [])
			if _is_nav_up(kc, hk):
				embark_site_state["skill_idx"] = clampi(int(embark_site_state.get("skill_idx", 0)) - 1, 0, maxi(0, sks.size() - 1))
				audio.play_sfx("select")
				_refresh_screen()
			elif _is_nav_down(kc, hk):
				embark_site_state["skill_idx"] = clampi(int(embark_site_state.get("skill_idx", 0)) + 1, 0, maxi(0, sks.size() - 1))
				audio.play_sfx("select")
				_refresh_screen()
			elif hk == "+" or hk == "=" or hk == "-":
				var dws2: Array = embark_site_state.get("dwarves", [])
				var di: int = clampi(int(embark_site_state.get("dwarf_idx", 0)), 0, maxi(0, dws2.size() - 1))
				var si: int = clampi(int(embark_site_state.get("skill_idx", 0)), 0, maxi(0, sks.size() - 1))
				if not dws2.is_empty() and not sks.is_empty():
					var dw: Dictionary = dws2[di]
					var sk_nm: String = str(sks[si])
					var dsk: Dictionary = dw.get("skills", {})
					var cur_lvl: int = int(dsk.get(sk_nm, 0))
					var d_pts: int = int(dw.get("pts", 10))
					var tot_pts: int = int(embark_site_state.get("points", 400))
					var rank_cost: int = EmbarkLoadout.skill_rank_cost(cur_lvl)
					if (hk == "+" or hk == "=") and cur_lvl < 5 and d_pts > 0 and tot_pts >= rank_cost:
						dsk[sk_nm] = cur_lvl + 1
						dw["skills"] = dsk
						dw["pts"] = d_pts - 1
						embark_site_state["points"] = tot_pts - rank_cost
						audio.play_sfx("select")
						_refresh_screen()
					elif hk == "-" and cur_lvl > 0:
						dsk[sk_nm] = cur_lvl - 1
						dw["skills"] = dsk
						dw["pts"] = d_pts + 1
						embark_site_state["points"] = tot_pts + EmbarkLoadout.skill_rank_cost(cur_lvl - 1)
						audio.play_sfx("select")
						_refresh_screen()
	else:
		if pane == 0:
			var items: Array = embark_site_state.get("items", [])
			var ii: int = clampi(int(embark_site_state.get("item_idx", 0)), 0, maxi(0, items.size() - 1))
			if _is_nav_up(kc, hk):
				embark_site_state["item_idx"] = clampi(ii - 1, 0, maxi(0, items.size() - 1))
				audio.play_sfx("select")
				_refresh_screen()
			elif _is_nav_down(kc, hk):
				embark_site_state["item_idx"] = clampi(ii + 1, 0, maxi(0, items.size() - 1))
				audio.play_sfx("select")
				_refresh_screen()
			elif (hk == "+" or hk == "=" or hk == "-") and not items.is_empty():
				var it: Dictionary = items[ii]
				var cost: int = int(it.get("cost", 1))
				var qty: int = int(it.get("qty", 1))
				var tot_pts2: int = int(embark_site_state.get("points", 400))
				if (hk == "+" or hk == "=") and tot_pts2 >= cost:
					it["qty"] = qty + 1
					embark_site_state["points"] = tot_pts2 - cost
					audio.play_sfx("select")
					_refresh_screen()
				elif hk == "-" and qty > 0:
					it["qty"] = qty - 1
					embark_site_state["points"] = tot_pts2 + cost
					audio.play_sfx("select")
					_refresh_screen()
		else:
			var animals: Array = embark_site_state.get("animals", [])
			var ai: int = clampi(int(embark_site_state.get("animal_idx", 0)), 0, maxi(0, animals.size() - 1))
			if _is_nav_up(kc, hk):
				embark_site_state["animal_idx"] = clampi(ai - 1, 0, maxi(0, animals.size() - 1))
				audio.play_sfx("select")
				_refresh_screen()
			elif _is_nav_down(kc, hk):
				embark_site_state["animal_idx"] = clampi(ai + 1, 0, maxi(0, animals.size() - 1))
				audio.play_sfx("select")
				_refresh_screen()
			elif (hk == "+" or hk == "=" or hk == "-") and not animals.is_empty():
				var an: Dictionary = animals[ai]
				var acost: int = int(an.get("cost", 10))
				var aqty: int = int(an.get("qty", 0))
				var tot_pts3: int = int(embark_site_state.get("points", 400))
				if (hk == "+" or hk == "=") and tot_pts3 >= acost:
					an["qty"] = aqty + 1
					embark_site_state["points"] = tot_pts3 - acost
					audio.play_sfx("select")
					_refresh_screen()
				elif hk == "-" and aqty > 0:
					an["qty"] = aqty - 1
					embark_site_state["points"] = tot_pts3 + acost
					audio.play_sfx("select")
					_refresh_screen()


func _handle_adventure_create_key(kc: int, hk: String) -> void:
	if str(adv_create_state.get("step", "race")) == "detail":
		if kc == KEY_ESCAPE:
			adv_create_state["step"] = "race"
			audio.play_sfx("select")
			_refresh_screen()
			return
		var hk_low: String = hk.to_lower()
		if hk_low == "y":
			_launch_adventurer_for_world(selected_world_folder, true)
			return
		var tab_keys: Dictionary = {"b": 0, "s": 1, "a": 2, "p": 3, "e": 4, "m": 5}
		if tab_keys.has(hk_low):
			adv_create_state["detail_tab"] = int(tab_keys[hk_low])
			audio.play_sfx("select")
			_refresh_screen()
			return
		if hk_low == "g":
			adv_create_state["is_male"] = not bool(adv_create_state.get("is_male", true))
			audio.play_sfx("select")
			_refresh_screen()
			return
		if hk == "r" or hk == "R":
			var seed_n: int = int(selected_world_record.get("world_seed", 1337)) + int(adv_create_state.get("rand_step", 0)) * 31 + 7
			adv_create_state["rand_step"] = int(adv_create_state.get("rand_step", 0)) + 1
			var rng_adv := SeededRng.new(seed_n, 811)
			var nm_adv: String = NameGenerator.generate_dwarf_name(rng_adv)
			adv_create_state["char_name"] = "%s, \"%s\"" % [nm_adv, nm_adv]
			if hk == "R":
				adv_create_state["home_idx"] = abs(seed_n) % 5
				adv_create_state["occ_idx"] = abs(seed_n / 3) % 5
				adv_create_state["belief_idx"] = abs(seed_n / 7) % 3
			audio.play_sfx("select")
			_refresh_screen()
			return
		var dtab: int = clampi(int(adv_create_state.get("detail_tab", 0)), 0, 5)
		if kc == KEY_LEFT or kc == KEY_KP_4:
			if dtab == 0:
				adv_create_state["sub_tab"] = clampi(int(adv_create_state.get("sub_tab", 0)) - 1, 0, 2)
			elif dtab == 1:
				adv_create_state["skills_col"] = 0
			elif dtab == 2:
				var app_vals: Array = adv_create_state.get("appearance_vals", [0, 0, 0, 0, 0, 0])
				var ai: int = clampi(int(adv_create_state.get("app_idx", 0)), 0, 5)
				app_vals[ai] = (int(app_vals[ai]) + 3) % 4
				adv_create_state["appearance_vals"] = app_vals
			elif dtab == 3:
				var pers_vals: Array = adv_create_state.get("personality_vals", [2, 2, 2, 2, 2, 2, 2, 2])
				var pi: int = clampi(int(adv_create_state.get("pers_idx", 0)), 0, 7)
				pers_vals[pi] = clampi(int(pers_vals[pi]) - 1, 0, 4)
				adv_create_state["personality_vals"] = pers_vals
			audio.play_sfx("select")
			_refresh_screen()
			return
		if kc == KEY_RIGHT or kc == KEY_KP_6:
			if dtab == 0:
				adv_create_state["sub_tab"] = clampi(int(adv_create_state.get("sub_tab", 0)) + 1, 0, 2)
			elif dtab == 1:
				adv_create_state["skills_col"] = 1
			elif dtab == 2:
				var app_vals2: Array = adv_create_state.get("appearance_vals", [0, 0, 0, 0, 0, 0])
				var ai2: int = clampi(int(adv_create_state.get("app_idx", 0)), 0, 5)
				app_vals2[ai2] = (int(app_vals2[ai2]) + 1) % 4
				adv_create_state["appearance_vals"] = app_vals2
			elif dtab == 3:
				var pers_vals2: Array = adv_create_state.get("personality_vals", [2, 2, 2, 2, 2, 2, 2, 2])
				var pi2: int = clampi(int(adv_create_state.get("pers_idx", 0)), 0, 7)
				pers_vals2[pi2] = clampi(int(pers_vals2[pi2]) + 1, 0, 4)
				adv_create_state["personality_vals"] = pers_vals2
			audio.play_sfx("select")
			_refresh_screen()
			return
		if dtab == 1 and (hk == "+" or hk == "=" or hk == "-"):
			var delta: int = 1 if (hk == "+" or hk == "=") else -1
			var scol: int = int(adv_create_state.get("skills_col", 0))
			if scol == 0:
				var avals: Array = adv_create_state.get("attr_vals", [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2])
				var aidx: int = clampi(int(adv_create_state.get("attr_idx", 0)), 0, avals.size() - 1)
				avals[aidx] = clampi(int(avals[aidx]) + delta, 0, 4)
				adv_create_state["attr_vals"] = avals
			else:
				var svals: Array = adv_create_state.get("skill_vals", [3, 2, 2, 1, 1, 2, 1, 0, 1, 0, 1, 0])
				var sidx: int = clampi(int(adv_create_state.get("skill_idx", 0)), 0, svals.size() - 1)
				svals[sidx] = clampi(int(svals[sidx]) + delta, 0, 5)
				adv_create_state["skill_vals"] = svals
			audio.play_sfx("select")
			_refresh_screen()
			return
		if _is_nav_up(kc, hk) or _is_nav_down(kc, hk):
			var d_dir: int = -1 if _is_nav_up(kc, hk) else 1
			if dtab == 0:
				var st: int = clampi(int(adv_create_state.get("sub_tab", 0)), 0, 2)
				if st == 0:
					adv_create_state["home_idx"] = clampi(int(adv_create_state.get("home_idx", 2)) + d_dir, 0, 4)
				elif st == 1:
					adv_create_state["occ_idx"] = clampi(int(adv_create_state.get("occ_idx", 0)) + d_dir, 0, 4)
				else:
					adv_create_state["belief_idx"] = clampi(int(adv_create_state.get("belief_idx", 0)) + d_dir, 0, 2)
			elif dtab == 1:
				if int(adv_create_state.get("skills_col", 0)) == 0:
					adv_create_state["attr_idx"] = clampi(int(adv_create_state.get("attr_idx", 0)) + d_dir, 0, 11)
				else:
					adv_create_state["skill_idx"] = clampi(int(adv_create_state.get("skill_idx", 0)) + d_dir, 0, 11)
			elif dtab == 2:
				adv_create_state["app_idx"] = clampi(int(adv_create_state.get("app_idx", 0)) + d_dir, 0, 5)
			elif dtab == 3:
				adv_create_state["pers_idx"] = clampi(int(adv_create_state.get("pers_idx", 0)) + d_dir, 0, 7)
			elif dtab == 4:
				adv_create_state["equip_idx"] = clampi(int(adv_create_state.get("equip_idx", 0)) + d_dir, 0, 11)
			elif dtab == 5:
				adv_create_state["mount_idx"] = clampi(int(adv_create_state.get("mount_idx", 0)) + d_dir, 0, 5)
			audio.play_sfx("select")
			_refresh_screen()
			return
		if _is_enter(kc):
			audio.play_sfx("select")
			_refresh_screen()
			return
		return

	if kc == KEY_ESCAPE:
		app_screen = "title_mode_select"
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_nav_up(kc, hk):
		adv_create_state["race_idx"] = clampi(int(adv_create_state.get("race_idx", 0)) - 1, 0, 4)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_nav_down(kc, hk):
		adv_create_state["race_idx"] = clampi(int(adv_create_state.get("race_idx", 0)) + 1, 0, 4)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "-" or kc == KEY_LEFT:
		adv_create_state["status_idx"] = clampi(int(adv_create_state.get("status_idx", 1)) - 1, 0, 2)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "+" or hk == "=" or kc == KEY_RIGHT:
		adv_create_state["status_idx"] = clampi(int(adv_create_state.get("status_idx", 1)) + 1, 0, 2)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_enter(kc):
		adv_create_state["step"] = "detail"
		adv_create_state["detail_tab"] = 0
		adv_create_state["sub_tab"] = 0
		if not adv_create_state.has("home_idx"):
			adv_create_state["home_idx"] = 2
		if not adv_create_state.has("is_male"):
			adv_create_state["is_male"] = true
		if not adv_create_state.has("char_name"):
			adv_create_state["char_name"] = "Tobul Titthaltun, \"Tobul Playdoors\""
		audio.play_sfx("select")
		_refresh_screen()


func _handle_create_world_key(kc: int, hk: String) -> void:
	if kc == KEY_ESCAPE:
		_return_to_title()
		return
	if _is_nav_up(kc, hk):
		create_world_sel_idx = clampi(create_world_sel_idx - 1, 0, 6)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if _is_nav_down(kc, hk):
		create_world_sel_idx = clampi(create_world_sel_idx + 1, 0, 6)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if kc == KEY_LEFT or kc == KEY_RIGHT or kc == KEY_KP_4 or kc == KEY_KP_6:
		var delta: int = -1 if (kc == KEY_LEFT or kc == KEY_KP_4) else 1
		var keys_by_row: Array[String] = [
			"size_idx", "history_idx", "civs_idx", "sites_idx", "beasts_idx", "savagery_idx", "minerals_idx"
		]
		var ridx: int = clampi(create_world_sel_idx, 0, keys_by_row.size() - 1)
		var rkey: String = keys_by_row[ridx]
		var def_v: int = 3 if ridx == 0 else 2
		create_world_cfg[rkey] = clampi(int(create_world_cfg.get(rkey, def_v)) + delta, 0, 4)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "r":
		create_world_cfg["name_regen_step"] = int(create_world_cfg.get("name_regen_step", 0)) + 1
		var rng := SeededRng.new(int(create_world_cfg.get("seed", 1337)), 404 + int(create_world_cfg["name_regen_step"]) * 19)
		create_world_cfg["world_name"] = NameGenerator.generate_world_name(rng)
		create_world_cfg["world_name_custom"] = false
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "R":
		var rseed: int = maxi(1, (int(create_world_cfg.get("seed", 1337)) * 1103515245 + 12345) & 0x7FFF)
		create_world_cfg["seed"] = rseed
		create_world_cfg["seed_str"] = str(rseed)
		if not bool(create_world_cfg.get("world_name_custom", false)):
			var rng_r := SeededRng.new(rseed, 404)
			create_world_cfg["world_name"] = NameGenerator.generate_world_name(rng_r)
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "y" or _is_enter(kc):
		_execute_create_world_basic()


func _open_worldgen_progress_screen(params: Dictionary, seed_val: int,
		seed_str: String, created_mode: String) -> void:
	# Slice Step 2: real generation job; record saved on Accept.
	var state := {"params": params, "seed": seed_val, "attempt": 0}
	worldgen_progress = {
		"world_name": str(params.get("world_name", "")),
		"epithet": "", "region_title": "",
		"rejected": 0, "seed": seed_val, "seed_str": seed_str,
		"created_mode": created_mode, "params": params, "state": state,
		"phase": 0, "step_idx": 1, "done": false,
		"year": int(params.get("end_year", 250)),
		"pan_x": 0, "pan_y": 0, "folder": "",
	}
	app_screen = "title_worldgen_progress"
	audio.play_sfx("pass")
	_refresh_screen()


func _advance_worldgen_phase() -> void:
	var state: Dictionary = worldgen_progress.get("state", {})
	if state.is_empty():
		worldgen_progress["done"] = true
		return
	var phase: int = int(worldgen_progress.get("phase", 0)) + 1
	WorldGenOwner.generate_phase(state, phase)
	worldgen_progress["state"] = state
	worldgen_progress["step_idx"] = clampi(phase + 1, 1, 7)
	if phase >= 5:
		var rejection: String = str(state.get("rejection", ""))
		var attempt: int = int(state.get("attempt", 0))
		if rejection != "" and attempt < 40:
			state["attempt"] = attempt + 1
			worldgen_progress["rejected"] = attempt + 1
			worldgen_progress["phase"] = 0
			worldgen_progress["step_idx"] = 1
		else:
			state["rejected"] = int(worldgen_progress.get("rejected", 0))
			state["accepted"] = rejection == ""
			var section: Dictionary = WorldGenOwner.record_section(state)
			# Slice Step 4: civs + coarse history over the fields.
			var history: Dictionary = WorldHistOwner.generate(section)
			section["history"] = history
			worldgen_progress["world_section"] = section
			worldgen_progress["history_summary"] = history.get("summary", {})
			worldgen_progress["age_name"] = str(history.get("age_name", ""))
			worldgen_progress["tallies"] = section.get("tallies", {})
			worldgen_progress["primary_biome"] = \
				WorldGenOwner.primary_biome(section)
			worldgen_progress["step_idx"] = 7
			worldgen_progress["done"] = true
	else:
		worldgen_progress["phase"] = phase
	_refresh_screen()


func _accept_generated_world() -> void:
	if _save_in_progress:
		return
	var params: Dictionary = (worldgen_progress.get("params", {}) as Dictionary).duplicate(true)
	params["world"] = worldgen_progress.get("world_section", {})
	params["primary_biome"] = str(worldgen_progress.get("primary_biome",
		"temperate_grassland"))
	params["embark_blocks_x"] = 4
	params["embark_blocks_y"] = 4
	params["sky_levels"] = SimWorld.DEFAULT_SKY_LEVELS
	params["soil_levels"] = 2
	params["stone_levels"] = 4
	params["cavern_levels"] = 3
	params["magma_levels"] = 2
	params["underworld_levels"] = 2
	# Step 5: depth params consumed into the world record.
	if params.get("param_set") is Dictionary:
		var pset5: Dictionary = params["param_set"]
		params["sky_levels"] = clampi(WorldGenParamsOwner.get_int(
			pset5, "LEVELS_ABOVE_GROUND", 0, 15), 2, 100)
		params["cavern_levels"] = clampi(WorldGenParamsOwner.get_int(
			pset5, "CAVERN_LAYER_COUNT", 0, 3), 0, 3)
		params["magma_levels"] = 2 if WorldGenParamsOwner.get_int(
			pset5, "HAVE_BOTTOM_LAYER_1", 0, 1) != 0 else 0
		params["underworld_levels"] = 2 if WorldGenParamsOwner.get_int(
			pset5, "HAVE_BOTTOM_LAYER_2", 0, 1) != 0 else 0
	var seed_val: int = int(worldgen_progress.get("seed", 1337))
	var seed_str: String = str(worldgen_progress.get("seed_str", str(seed_val)))
	var start_yr: int = int(params.get("end_year", 250))
	var mode: String = str(worldgen_progress.get("created_mode", "standard"))
	_save_in_progress = true
	var cres: Dictionary = await world_store.create_world_async(
		seed_val, seed_str, params, start_yr, mode)
	_save_in_progress = false
	if not is_inside_tree():
		return
	if not bool(cres.get("ok", false)):
		audio.play_sfx("fail")
		_return_to_title(str(cres.get("error",
			"Save failed: could not persist new world.")), CP437.LRED)
		return
	var folder: String = str(cres.get("folder", ""))
	worldgen_progress = {}
	audio.play_sfx("pass")
	_return_to_title("Created new world in folder %s. Select Start Playing to enter." % folder, CP437.LGREEN)


func _execute_create_world_basic() -> void:
	if _save_in_progress:
		return
	var params: Dictionary = WorldGenOwner.basic_params(create_world_cfg)
	var seed_val: int = int(create_world_cfg.get("seed", 1337))
	var seed_str: String = str(create_world_cfg.get("seed_str", str(seed_val)))
	var next_seed: int = maxi(1, (seed_val * 1103515245 + 12345) & 0x7FFF)
	create_world_cfg["seed"] = next_seed
	create_world_cfg["seed_str"] = str(next_seed)
	create_world_cfg["world_name_custom"] = false
	create_world_cfg["world_name"] = NameGenerator.generate_world_name(SeededRng.new(next_seed, 404))
	_open_worldgen_progress_screen(params, seed_val, seed_str, "standard")


func _adv_sets() -> Array:
	var sets: Array = adv_world_cfg.get("param_sets", []) \
		if adv_world_cfg.get("param_sets") is Array else []
	if sets.is_empty():
		sets = WorldGenParamsOwner.shipped_sets()
		adv_world_cfg["param_sets"] = sets
	return sets

func _adv_sync_title() -> void:
	var sets := _adv_sets()
	var idx: int = clampi(int(adv_world_cfg.get("preset_idx", 0)),
		0, maxi(0, sets.size() - 1))
	adv_world_cfg["preset_idx"] = idx
	adv_world_sel_idx = idx
	if not sets.is_empty():
		adv_world_cfg["preset_title"] = str(sets[idx].get("title", ""))

# Genuine binds (interface.txt WORLD_PARAM_*): a/c/d/t/e, N/n, S/s,
# u/i/o/p dimensions, F1 load, F6 save, 4/6 adjust, Enter type,
# n nullify, p preset field values, ESC done/abort, Enter create.
func _handle_advanced_world_key(kc: int, hk: String) -> void:
	var sets := _adv_sets()
	var idx: int = clampi(int(adv_world_cfg.get("preset_idx", 0)),
		0, maxi(0, sets.size() - 1))
	var subview: String = str(adv_world_cfg.get("subview", "presets"))
	if subview == "params":
		if kc == KEY_ESCAPE:
			adv_world_cfg["subview"] = "presets"
			audio.play_sfx("select")
			_refresh_screen()
			return
		var defs: Array = WorldGenParamsOwner.param_defs()
		var pcount: int = defs.size()
		if _is_nav_up(kc, hk):
			adv_world_cfg["param_idx"] = clampi(
				int(adv_world_cfg.get("param_idx", 0)) - 1, 0, pcount - 1)
			audio.play_sfx("select")
			_refresh_screen()
			return
		if _is_nav_down(kc, hk):
			adv_world_cfg["param_idx"] = clampi(
				int(adv_world_cfg.get("param_idx", 0)) + 1, 0, pcount - 1)
			audio.play_sfx("select")
			_refresh_screen()
			return
		var pidx: int = clampi(int(adv_world_cfg.get("param_idx", 0)),
			0, pcount - 1)
		var pd: Dictionary = defs[pidx]
		if kc == KEY_LEFT or kc == KEY_RIGHT or kc == KEY_KP_4 \
				or kc == KEY_KP_6 or hk == "4" or hk == "6":
			var delta: int = -1 if (kc == KEY_LEFT or kc == KEY_KP_4 \
				or hk == "4") else 1
			WorldGenParamsOwner.adjust(sets[idx], pd, delta)
			adv_world_cfg["param_sets"] = sets
			audio.play_sfx("select")
			_refresh_screen()
			return
		if _is_enter(kc):
			_open_text_entry("param_value",
				WorldGenParamsOwner.display_value(sets[idx], pd),
				{"scope": "advanced_world"}, str(pd["label"]))
			return
		if hk == "n":
			WorldGenParamsOwner.nullify(sets[idx], pd)
			adv_world_cfg["param_sets"] = sets
			audio.play_sfx("select")
			_refresh_screen()
			return
		if hk == "p":
			# Set preset field values: restore shipped set by title.
			for s in WorldGenParamsOwner.shipped_sets():
				if str(s["title"]) == str(sets[idx].get("title", "")):
					sets[idx] = s
					break
			adv_world_cfg["param_sets"] = sets
			adv_world_cfg["status_msg"] = "Preset field values restored."
			audio.play_sfx("select")
			_refresh_screen()
			return
		return

	# Preset list screen (05-design-advanced-params.png)
	if kc == KEY_ESCAPE:
		_return_to_title()
		return
	if _is_nav_up(kc, hk) or _is_nav_down(kc, hk):
		var d: int = -1 if _is_nav_up(kc, hk) else 1
		adv_world_cfg["preset_idx"] = clampi(idx + d, 0, sets.size() - 1)
		_adv_sync_title()
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "e":
		adv_world_cfg["subview"] = "params"
		adv_world_cfg["param_idx"] = 0
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "a":
		var fresh: Dictionary = sets[idx].duplicate(true)
		fresh["title"] = "NEW PARAM SET"
		sets.append(fresh)
		adv_world_cfg["param_sets"] = sets
		adv_world_cfg["preset_idx"] = sets.size() - 1
		_adv_sync_title()
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "c":
		var copy_set: Dictionary = sets[idx].duplicate(true)
		copy_set["title"] = str(copy_set.get("title", "")) + " COPY"
		sets.insert(idx + 1, copy_set)
		adv_world_cfg["param_sets"] = sets
		adv_world_cfg["preset_idx"] = idx + 1
		_adv_sync_title()
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "d":
		if sets.size() > 1:
			sets.remove_at(idx)
			adv_world_cfg["param_sets"] = sets
			adv_world_cfg["preset_idx"] = clampi(idx, 0, sets.size() - 1)
			_adv_sync_title()
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "t":
		_open_text_entry("param_title",
			str(sets[idx].get("title", "")), {"scope": "advanced_world"})
		return
	if hk in ["u", "i", "o", "p"]:
		var dim_x: int = WorldGenParamsOwner.get_int(sets[idx], "DIM", 0, 129)
		var dim_y: int = WorldGenParamsOwner.get_int(sets[idx], "DIM", 1, dim_x)
		var xi: int = WorldGenParamsOwner.DIMS.find(dim_x)
		var yi: int = WorldGenParamsOwner.DIMS.find(dim_y)
		if hk == "u": xi = clampi(xi - 1, 0, 4)
		if hk == "i": xi = clampi(xi + 1, 0, 4)
		if hk == "o": yi = clampi(yi - 1, 0, 4)
		if hk == "p": yi = clampi(yi + 1, 0, 4)
		sets[idx] = WorldGenParamsOwner.resized_set(sets[idx],
			WorldGenParamsOwner.DIMS[xi], WorldGenParamsOwner.DIMS[yi])
		adv_world_cfg["param_sets"] = sets
		adv_world_cfg["status_msg"] = "Dimensions changed; parameters reset."
		audio.play_sfx("select")
		_refresh_screen()
		return
	if kc == KEY_F1:
		var loaded: Array = WorldGenParamsOwner.load_sets(
			"user://world_gen.txt")
		if loaded.is_empty():
			adv_world_cfg["status_msg"] = "No world_gen.txt to load."
		else:
			adv_world_cfg["param_sets"] = loaded
			adv_world_cfg["preset_idx"] = 0
			_adv_sync_title()
			adv_world_cfg["status_msg"] = "Loaded %d param sets." % loaded.size()
		audio.play_sfx("select")
		_refresh_screen()
		return
	if kc == KEY_F6:
		var ok: bool = WorldGenParamsOwner.save_sets(sets,
			"user://world_gen.txt")
		adv_world_cfg["status_msg"] = "Saved world params." if ok \
			else "Save failed."
		audio.play_sfx("select" if ok else "fail")
		_refresh_screen()
		return
	if hk == "N":
		sets[idx]["values"].erase("CUSTOM_NAME")
		adv_world_cfg["param_sets"] = sets
		adv_world_cfg["world_name_custom"] = false
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "n":
		_open_text_entry("world_name_custom",
			str(adv_world_cfg.get("world_name", "")),
			{"scope": "advanced_world"})
		return
	if hk == "S":
		for tok in WorldGenParamsOwner.SEED_TOKENS:
			sets[idx]["values"].erase(tok)
		adv_world_cfg["param_sets"] = sets
		adv_world_cfg["custom_seed"] = false
		audio.play_sfx("select")
		_refresh_screen()
		return
	if hk == "s":
		adv_world_cfg["custom_seed"] = true
		_open_text_entry("world_seed",
			str(adv_world_cfg.get("seed_str", "2048")),
			{"scope": "advanced_world"})
		return
	if hk == "g" or _is_enter(kc):
		_execute_create_world_advanced()

func _execute_create_world_advanced() -> void:
	if _save_in_progress:
		return
	var sets := _adv_sets()
	var idx: int = clampi(int(adv_world_cfg.get("preset_idx", 0)),
		0, maxi(0, sets.size() - 1))
	var set_: Dictionary = sets[idx]
	var params: Dictionary = WorldGenParamsOwner.generation_params(
		set_, adv_world_cfg)
	# Seed tokens consumed: SEED overrides, others carried in params.
	var seed_val: int = int(adv_world_cfg.get("seed", 2048))
	var seed_str: String = str(adv_world_cfg.get("seed_str", str(seed_val)))
	var vals: Dictionary = set_.get("values", {})
	if vals.has("SEED"):
		seed_str = str(vals["SEED"])
		seed_val = Simulation.parse_seed_string(seed_str, seed_val)
	params["history_seed"] = str(vals.get("HISTORY_SEED", ""))
	params["name_seed"] = str(vals.get("NAME_SEED", ""))
	params["creature_seed"] = str(vals.get("CREATURE_SEED", ""))
	if str(params.get("world_name", "")) == "":
		params["world_name"] = str(adv_world_cfg.get("world_name", ""))
	var next_seed: int = maxi(1, (seed_val * 1103515245 + 12345) & 0x7FFF)
	adv_world_cfg["seed"] = next_seed
	adv_world_cfg["seed_str"] = str(next_seed)
	adv_world_cfg["world_name_custom"] = false
	adv_world_cfg["world_name"] = NameGenerator.generate_world_name(SeededRng.new(next_seed, 404))
	_open_worldgen_progress_screen(params, seed_val, seed_str, "advanced")


func _show_fortress_intro() -> void:
	# Embark welcome screen (FortressIntro owner). Vars interim:
	# civ = expedition group name, fort native = translated (sim
	# carries one name), predator by embark biome.
	var origin4: Dictionary = sim.worldgen_params.get("origin_civ", {}) \
		if sim.worldgen_params.get("origin_civ") is Dictionary else {}
	ui_state["intro_civ"] = str(origin4.get("name", "")) \
		if str(origin4.get("name", "")) != "" else sim.group_name
	ui_state["intro_predator"] = FortressIntroOwner.predator_for_biome(
		str(sim.worldgen_params.get("primary_biome", "")))
	ui_state["intro_fort"] = sim.fortress_native_name
	ui_state["intro_fort_translated"] = sim.fortress_name
	app_screen = "fortress_intro"


func _launch_fortress_for_world(folder: String, unretire: bool = false) -> void:
	_moment_kind = "loading"
	_refresh_screen()
	await get_tree().process_frame
	var rec: Dictionary = world_store.load_world(folder)
	if rec.is_empty():
		_moment_kind = ""
		mode_status_msg = "Failed to load saved world folder %s." % folder
		audio.play_sfx("fail")
		_refresh_screen()
		return
	active_world_folder = folder
	var saved_sim: Variant = rec.get("fortress_sim", {})
	var loaded_from_save: bool = false
	# Step 6: persistent site entry (unretire retired / reclaim ruin).
	var site_id6: String = str(embark_site_state.get("reclaim_site_id", ""))
	var site6: Dictionary = ReclaimOwner.site_by_id(rec, site_id6) \
		if site_id6 != "" else {}
	if not site6.is_empty():
		var site_sim: Dictionary = (site6["sim"] as Dictionary).duplicate(true)
		if str(site6["kind"]) == "retired":
			site_sim = ReclaimOwner.apply_unretire(site_sim)
		else:
			# Fresh party/wagon from a fresh embark sim, transplanted
			# onto the OLD map with reclaim losses applied.
			var pparams: Dictionary = (rec.get("worldgen_params", {}) as Dictionary).duplicate(true)
			pparams["embark_party"] = EmbarkLoadout.party_from_state(
				embark_site_state,
				bool(embark_site_state.get("play_now", true)))
			pparams["embark_arrival"] = true
			pparams["start_year"] = int(rec.get("start_year", 251))
			var party_sim = Simulation.new(int(rec.get("world_seed", 1337)), pparams)
			site_sim = ReclaimOwner.apply_reclaim(site_sim,
				party_sim.serialize(true))
		sim = Simulation.deserialize(site_sim)
		loaded_from_save = true
		rec = ReclaimOwner.take_site(rec, site_id6)
		rec["active_mode"] = "fortress"
		rec["fortress_sim"] = sim.serialize(true)
		embark_site_state["reclaim_site_id"] = ""
		world_store.remember_record(folder, rec)
		AnnouncementPresentation.restore_queue_state_on_load(ui_state, sim)
	elif (str(rec.get("active_mode", "")) == "fortress" or unretire) and saved_sim is Dictionary and not (saved_sim as Dictionary).is_empty():
		sim = Simulation.deserialize(saved_sim as Dictionary)
		if rec.has("start_year"):
			var rec_yr: int = maxi(1, int(rec.get("start_year", sim.start_year)))
			if sim.start_year != rec_yr:
				sim.set_start_year(rec_yr)
		loaded_from_save = true
		if unretire:
			sim.tick += ReclaimOwner.ADVANCE_TICKS
			rec["active_mode"] = "fortress"
			rec["fortress_retired"] = false
			world_store.remember_record(folder, rec)
		# Requirement 2 (VRF_12_Q_OPEN_BOX_REOPEN): load generates NO announcement of its own;
		# restore all 7 queue rows (a)-(g) verbatim with zero side-effect re-firing.
		AnnouncementPresentation.restore_queue_state_on_load(ui_state, sim)
	else:
		var wseed: int = int(rec.get("world_seed", 1337))
		var params: Dictionary = (rec.get("worldgen_params", {}) as Dictionary).duplicate(true)
		if int(params.get("sky_levels", 0)) < SimWorld.DEFAULT_SKY_LEVELS:
			params["sky_levels"] = SimWorld.DEFAULT_SKY_LEVELS
		params["world_seed_str"] = str(rec.get("world_seed_str", str(wseed)))
		params["world_name"] = str(rec.get("world_name", ""))
		params["fortress_name"] = str(rec.get("fortress_name", ""))
		params["group_name"] = str(rec.get("group_name", ""))
		params["adventurer_name"] = str(rec.get("adventurer_name", ""))
		params["start_year"] = int(rec.get("start_year", 251))
		# Slice Step 1: embark state honoured into launch.
		var play_now: bool = bool(embark_site_state.get("play_now", true))
		params["embark_party"] = EmbarkLoadout.party_from_state(embark_site_state, play_now)
		# Step 4: origin civ honoured into launch/welcome.
		params["origin_civ"] = {
			"id": int(embark_site_state.get("origin_civ_id", -1)),
			"name": str(embark_site_state.get("civ_native", "")),
			"translated": str(embark_site_state.get("civ_name", ""))}
		params["embark_arrival"] = true
		params["embark_blocks_x"] = EmbarkGeo.clamp_axis(int(embark_site_state.get("loc_w", EmbarkGeo.DEFAULT_AXIS)))
		params["embark_blocks_y"] = EmbarkGeo.clamp_axis(int(embark_site_state.get("loc_h", EmbarkGeo.DEFAULT_AXIS)))
		params["embark_site"] = {
			"reg_x": int(embark_site_state.get("reg_x", 12)),
			"reg_y": int(embark_site_state.get("reg_y", 8)),
			"loc_x": EmbarkGeo.clamp_origin(int(embark_site_state.get("loc_x", 3)), int(params["embark_blocks_x"])),
			"loc_y": EmbarkGeo.clamp_origin(int(embark_site_state.get("loc_y", 9)), int(params["embark_blocks_y"])),
			"site_name": str(embark_site_state.get("site_name", "")),
			"region_name": str(embark_site_state.get("region_name", "")),
		}
		# Slice Step 2: biome from generated world fields at the
		# embark region tile (Step 3 makes site selection real).
		var world_section: Dictionary = params.get("world", {}) \
			if params.get("world") is Dictionary else {}
		var field_biome: String = WorldGenOwner.biome_at(world_section,
			int(embark_site_state.get("reg_x", 12)),
			int(embark_site_state.get("reg_y", 8)))
		if field_biome in ["temperate_grassland", "dense_forest",
				"desert", "tundra", "savanna", "badlands", "glacier",
				"highland_ridge"]:
			params["primary_biome"] = field_biome
		elif not world_section.is_empty():
			params["primary_biome"] = WorldGenOwner.primary_biome(world_section)
		# Step 3: chosen tile geology honoured into local map params.
		if SiteSelOwner.has_fields(world_section):
			var sb: Dictionary = SiteSelOwner.bundle(world_section)
			var sread: Dictionary = SiteSelOwner.readout(sb,
				int(embark_site_state.get("reg_x", 12)),
				int(embark_site_state.get("reg_y", 8)))
			var sgeo: Dictionary = sread["geology"]
			params["soil_levels"] = clampi(int(sgeo["soil"]), 0, 4)
			params["embark_geology"] = sgeo
			# Step 7: local map generated from world fields.
			params["local_map"] = LocalMapOwner.profile(world_section,
				int(embark_site_state.get("reg_x", 12)),
				int(embark_site_state.get("reg_y", 8)), {
				"sky_levels": int(params.get("sky_levels", 15)),
				"cavern_levels": int(params.get("cavern_levels", 3)),
				"magma_levels": int(params.get("magma_levels", 2)),
				"underworld_levels": int(params.get("underworld_levels", 2)),
				"stone_levels": int(params.get("stone_levels", 4)),
				"rect_x": EmbarkGeo.clamp_origin(int(embark_site_state.get("loc_x", 3)), int(params["embark_blocks_x"])),
				"rect_y": EmbarkGeo.clamp_origin(int(embark_site_state.get("loc_y", 9)), int(params["embark_blocks_y"])),
				"rect_w": int(params["embark_blocks_x"]),
				"rect_h": int(params["embark_blocks_y"])})
			if not (params["local_map"] as Dictionary).is_empty():
				params["primary_biome"] = str(
					params["local_map"].get("biome", params["primary_biome"]))
			params["embark_readout"] = {
				"biome_label": str(sread["biome_label"]),
				"temperature": str(sread["temperature_label"]),
				"surroundings": str(sread["surroundings_label"]),
				"river": bool(sread["river"])}
			params["embark_site"]["biome_label"] = \
				str(sread["biome_label"])
		sim = Simulation.new(wseed, params)
		sim.legends_entries.clear()
		var raw_legs: Variant = rec.get("legends_entries", [])
		if raw_legs is Array:
			for le in (raw_legs as Array):
				if le is Dictionary:
					sim.legends_entries.append((le as Dictionary).duplicate(true))
		# Requirement 4 (VRF_12_Q_MODE_TRANSITION): fresh embark / unretire / reclaim starts with
		# an empty queue and no inherited pause; discharged fortress entries never resurrect.
		AnnouncementPresentation.reset_ui_queue_state(ui_state, "fortress")
		sim.announcement_queue_state = AnnouncementPresentation.capture_queue_state(ui_state, sim)
		# Embark welcome is the fortressintro screen (FortressIntro),
		# not an announcement: no a-log entry is seeded for it.
		# Immediately persist active fortress lock onto this world folder
		rec["active_mode"] = "fortress"
		rec["saved_paused"] = false
		rec["fortress_sim"] = sim.serialize(true)
		rec["fortress_queue_discharged"] = false
		# Prompt 20.1: INITIAL_SAVE:NO (genuine default) writes
		# no initial save; the fortress exists in memory until
		# a manual save or autosave, exactly as classic.
		if AutosaveOwner.initial_save_due(_save_config):
			var lres: Dictionary = await world_store.save_world_checked_async(folder, rec)
			if not is_inside_tree():
				return
			if not bool(lres.get("ok", false)):
				sim.add_announcement(str(lres.get("error", "Warning: initial fortress save failed.")), CP437.LRED)
		else:
			world_store.remember_record(folder, rec)

	_last_ann_count = sim.total_announcements_added
	ReportsSystem.clear_ui_report_flags(ui_state)
	ui_state["report_filter"] = "all"
	ui_state["report_flag_banner_cats"] = []
	if loaded_from_save:
		ReportsSystem.apply_flags_to_ui(sim.active_report_flags, ui_state, true)
	ui_state["has_active_fortress"] = true
	if not loaded_from_save or site_id6 != "":
		ui_state["unread_announcements"] = false
		# Genuine arrival is paused behind the welcome screen
		# (g09-paused.png *PAUSED*, Space: Resume).
		ui_state["paused"] = true
	else:
		# Prompt 20.1: PAUSE_ON_LOAD:YES pauses; NO remains in
		# the saved pause state, never force-unpausing.
		ui_state["paused"] = AutosaveOwner.resolve_pause_on_load(
			_save_config, rec.get("saved_paused", null))
	menu.reset_to_main()
	_sync_ui_from_menu()
	sim.camera.menu_arrangement = FortressLayoutTable.STARTING_ARRANGEMENT_LOAD if loaded_from_save else FortressLayoutTable.STARTING_ARRANGEMENT_EMBARK
	sim.camera.minimap_visible = bool(FortressLayoutTable.get_arrangement_spec(sim.camera.menu_arrangement)["minimap_present"])
	_recompute_layout_from_scratch()
	if loaded_from_save:
		var mw: int = maxi(1, renderer.map_rect.size.x)
		var mh: int = maxi(1, renderer.map_rect.size.y)
		if sim.camera.is_following():
			_update_follow_camera()
		else:
			_sync_ui_from_camera()
		ui_state["cursor_x"] = clampi(sim.camera.x + mw / 2, 0, sim.world.width - 1)
		ui_state["cursor_y"] = clampi(sim.camera.y + mh / 2, 0, sim.world.height - 1)
	else:
		_sync_camera_to_world()
	if loaded_from_save and str(embark_site_state.get("reclaim_kind", "")) != "ruin":
		app_screen = "fortress"
	else:
		_show_fortress_intro()
	embark_site_state["reclaim_kind"] = ""
	_moment_kind = ""
	audio.play_sfx("pass")
	_refresh_screen()


func _launch_adventurer_for_world(folder: String, is_new_char: bool = false) -> void:
	var rec: Dictionary = world_store.load_world(folder)
	if rec.is_empty():
		mode_status_msg = "Failed to load saved world folder %s." % folder
		audio.play_sfx("fail")
		_refresh_screen()
		return
	active_world_folder = folder
	var wseed: int = int(rec.get("world_seed", 1337))
	var params: Dictionary = (rec.get("worldgen_params", {}) as Dictionary).duplicate(true)
	params["world_seed_str"] = str(rec.get("world_seed_str", str(wseed)))
	params["world_name"] = str(rec.get("world_name", ""))
	params["adventurer_name"] = str(rec.get("adventurer_name", ""))
	params["start_year"] = int(rec.get("start_year", 251))
	adv_sim = Simulation.new(wseed, params)
	adv_sim.game_mode = "adventurer"

	var saved_adv: Dictionary = {} if is_new_char else (rec.get("adventurer_state", {}) if rec.get("adventurer_state") is Dictionary else {})
	var ax: int = int(saved_adv.get("x", adv_sim.world.camp_x))
	var ay: int = int(saved_adv.get("y", adv_sim.world.camp_y))
	var az: int = int(saved_adv.get("z", adv_sim.world.surface_z))
	adv_sim.adventure_pos = Vector3i(ax, ay, az)
	var turns: int = 0 if is_new_char else int(saved_adv.get("turns", 0))
	var adv_disp_name: String = str(adv_create_state.get("char_name", ""))
	if adv_disp_name.find(",") >= 0:
		adv_disp_name = adv_disp_name.substr(0, adv_disp_name.find(",")).strip_edges()
	if adv_disp_name.is_empty():
		adv_disp_name = adv_sim.adventurer_name if not adv_sim.adventurer_name.is_empty() else "Tobul Titthaltun"
	adv_ui = {
		"cam_x": 0,
		"cam_y": 0,
		"current_z": az,
		"cursor_x": ax,
		"cursor_y": ay,
		"cursor_active": false,
		"mode": "main",
		"paused": false,
		"show_flow_amounts": false,
		"show_desig_priority": false,
		"adv_x": ax,
		"adv_y": ay,
		"adv_z": az,
		"adv_turns": turns,
		"adv_name": adv_disp_name,
		"adv_group": "The Axe of Scribes",
		"intro_open": (is_new_char or turns == 0),
		"inventory_open": false,
		"inventory_page": 0,
	}
	# Adventure mode owns its own queue under the same 7-row table, completely isolated from fortress ui_state.
	AnnouncementPresentation.init_ui_queue_fields(adv_ui, "adventurer")
	var saved_adv_qs: Variant = saved_adv.get("announcement_queue_state", null)
	if saved_adv_qs is Dictionary and not (saved_adv_qs as Dictionary).is_empty():
		adv_sim.announcement_queue_state = (saved_adv_qs as Dictionary).duplicate(true)
		AnnouncementPresentation.restore_queue_state_on_load(adv_ui, adv_sim)
	else:
		adv_sim.add_announcement("%s enters %s (%s) in Adventurer Mode." % [adv_sim.adventurer_name, adv_sim.world_name, folder], CP437.LCYAN)
		adv_sim.announcement_queue_state = AnnouncementPresentation.capture_queue_state(adv_ui, adv_sim)
	rec["active_mode"] = "adventurer"
	rec["adventurer_state"] = {
		"x": ax,
		"y": ay,
		"z": az,
		"turns": turns,
		"announcement_queue_state": adv_sim.announcement_queue_state.duplicate(true),
	}
	await world_store.save_world_checked_async(folder, rec)
	if not is_inside_tree():
		return

	app_screen = "adventurer"
	audio.play_sfx("pass")
	_refresh_screen()


func _handle_adventurer_key(kc: int, hk: String) -> void:
	if adv_sim == null:
		_return_to_title()
		return
	if bool(adv_ui.get("intro_open", false)):
		if _is_enter(kc) or kc == KEY_SPACE or kc == KEY_ESCAPE:
			adv_ui["intro_open"] = false
			audio.play_sfx("select")
			_refresh_screen()
		return
	if bool(adv_ui.get("inventory_open", false)):
		if kc == KEY_ESCAPE or hk == "i":
			adv_ui["inventory_open"] = false
			audio.play_sfx("select")
			_refresh_screen()
		elif hk == "/" or kc == KEY_KP_DIVIDE:
			adv_ui["inventory_page"] = maxi(0, int(adv_ui.get("inventory_page", 0)) - 1)
			audio.play_sfx("select")
			_refresh_screen()
		elif hk == "*" or kc == KEY_KP_MULTIPLY:
			adv_ui["inventory_page"] = int(adv_ui.get("inventory_page", 0)) + 1
			audio.play_sfx("select")
			_refresh_screen()
		return
	if hk == "i":
		adv_ui["inventory_open"] = true
		adv_ui["inventory_page"] = 0
		audio.play_sfx("select")
		_refresh_screen()
		return
	if kc == KEY_ESCAPE or hk == "s":
		if _save_in_progress:
			return
		var rec: Dictionary = world_store.load_world(active_world_folder)
		if not rec.is_empty():
			adv_sim.announcement_queue_state = AnnouncementPresentation.capture_queue_state(adv_ui, adv_sim)
			rec["active_mode"] = "adventurer"
			rec["adventurer_state"] = {
				"x": int(adv_ui.get("adv_x", adv_sim.world.camp_x)),
				"y": int(adv_ui.get("adv_y", adv_sim.world.camp_y)),
				"z": int(adv_ui.get("adv_z", adv_sim.world.surface_z)),
				"turns": int(adv_ui.get("adv_turns", 0)),
				"announcement_queue_state": adv_sim.announcement_queue_state.duplicate(true),
			}
			_save_in_progress = true
			var ares: Dictionary = await world_store.save_world_checked_async(active_world_folder, rec)
			_save_in_progress = false
			if not is_inside_tree():
				return
			if not bool(ares.get("ok", false)):
				adv_sim.add_announcement(str(ares.get("error", "Save failed.")), CP437.LRED)
				audio.play_sfx("fail")
				_refresh_screen()
				return
		_return_to_title("Saved Adventurer in %s." % active_world_folder, CP437.LGREEN)
		return
	if hk == "R":
		if _save_in_progress:
			return
		AnnouncementPresentation.discharge_mode_queue(adv_ui, adv_sim, "adventurer_retire")
		var rec_r: Dictionary = world_store.load_world(active_world_folder)
		if not rec_r.is_empty():
			rec_r["active_mode"] = ""
			rec_r["adventurer_state"] = {}
			_save_in_progress = true
			var rres: Dictionary = await world_store.save_world_checked_async(active_world_folder, rec_r)
			_save_in_progress = false
			if not is_inside_tree():
				return
			if not bool(rres.get("ok", false)):
				adv_sim.add_announcement(str(rres.get("error", "Save failed.")), CP437.LRED)
				audio.play_sfx("fail")
				_refresh_screen()
				return
		_return_to_title("Retired Adventurer in %s. Legends and Dwarf Fortress unlocked." % active_world_folder, CP437.YELLOW)
		return
	if hk == "<":
		var nz_up: int = clampi(int(adv_ui["adv_z"]) + 1, 0, adv_sim.world.depth - 1)
		adv_ui["adv_z"] = nz_up
		audio.play_sfx("z_up")
		_refresh_screen()
		return
	if hk == ">":
		var nz_dn: int = clampi(int(adv_ui["adv_z"]) - 1, 0, adv_sim.world.depth - 1)
		adv_ui["adv_z"] = nz_dn
		audio.play_sfx("z_down")
		_refresh_screen()
		return
	if hk == ".":
		adv_ui["adv_turns"] = int(adv_ui["adv_turns"]) + 1
		adv_sim.step_tick()
		_refresh_screen()
		return
	var dir: Vector2i = _get_pan_direction(kc)
	if dir != Vector2i.ZERO:
		var nx: int = clampi(int(adv_ui["adv_x"]) + dir.x, 1, adv_sim.world.width - 2)
		var ny: int = clampi(int(adv_ui["adv_y"]) + dir.y, 1, adv_sim.world.height - 2)
		var nz: int = int(adv_ui["adv_z"])
		adv_ui["adv_x"] = nx
		adv_ui["adv_y"] = ny
		adv_ui["adv_turns"] = int(adv_ui["adv_turns"]) + 1
		adv_sim.world.reveal_tile_and_neighbors(nx, ny, nz, true, true)
		adv_sim.step_tick()
		_refresh_screen()


func _launch_object_testing_arena() -> void:
	# Exact 0.47.05 arena: 144x144, nine levels Z=-4..+4 (live-captured
	# 2026-12-18). Sky 4 gives surface+4; soil/stone/cavern strata below
	# surface-4 exist in the host world but camera/play clamp to the nine.
	var arena_params: Dictionary = {
		"primary_biome": "temperate_grassland",
		"embark_blocks_x": 3,
		"embark_blocks_y": 3,
		"sky_levels": 4,
		"soil_levels": 1,
		"stone_levels": 2,
		"cavern_levels": 2,
		"magma_levels": 1,
		"underworld_levels": 1,
		"world_name": "Object Testing Arena",
		"fortress_name": "Object Testing Arena",
		"group_name": "Arena Testers",
	}
	arena_sim = Simulation.new(4705, arena_params)
	ArenaLayoutOwner.build(arena_sim)
	arena_sim.announcements.clear()
	arena_sim.camera.clear_follow()
	arena_sim.camera.menu_arrangement = CameraState.ARRANGEMENT_MENU_AND_MINIMAP
	arena_sim.camera.z = arena_sim.world.surface_z
	if terminal != null and renderer != null:
		renderer.compute_layout(terminal.cols, terminal.rows, arena_sim.camera.menu_arrangement)
		arena_sim.camera.set_viewport_size(maxi(1, renderer.map_rect.size.x), maxi(1, renderer.map_rect.size.y), arena_sim.world)
	# Real arena opens paused, camera top-left (72,71), unclamped: SE
	# quadrant visible, black east; first pan snaps into normal clamps.
	arena_sim.camera.x = 72
	arena_sim.camera.y = 71
	arena_ui = {
		"cam_x": 72, "cam_y": 71, "arena_cam_unclamped": true, "current_z": arena_sim.camera.z,
		"cursor_x": 72, "cursor_y": 72, "cursor_active": false,
		"mode": "main", "arena_mode": "main", "paused": true,
		"show_flow_amounts": false, "show_desig_priority": false,
		"arena_conflict_idx": 0, "arena_conflict_level": "No Quarter",
		"arena_morale_on": false, "arena_side": 0,
		"arena_species_idx": 0, "arena_skill_idx": 0, "arena_item_idx": 0,
		"arena_selector_col": 0, "arena_skills": [], "arena_items": [],
		"arena_tame": true, "arena_effect_idx": 0, "arena_filter": "",
		"arena_filtering": false, "arena_item_cat_idx": 0, "arena_item_sel_idx": 0,
		"arena_item_filter": "", "arena_tree_idx": 0, "arena_tree_age_idx": 0,
		"arena_tree_filter": "", "arena_tree_filtering": false,
		"arena_weather_col": 0, "arena_weather_row": 0,
		"arena_cumulus_idx": 0, "arena_stratus_idx": 0, "arena_fog_idx": 0,
		"arena_temp_idx": 5, "arena_time_idx": 3,
		"arena_options_idx": 0, "arena_created_count": 0,
		"arena_mount_rider_id": 0, "arena_possessed_id": 0,
		"arena_source": _get_arena_sources()[clampi(arena_source_sel_idx, 0, maxi(0, _get_arena_sources().size() - 1))],
	}
	for i in range(ArenaLayoutOwner.SKILLS.size()):
		(arena_ui["arena_skills"] as Array).append(0)
	_arena_tick_accum = 0.0
	app_screen = "arena"
	audio.play_sfx("pass")
	_refresh_screen()


func _arena_species_entries() -> Array:
	var out: Array = []
	var ids: Array = CreatureTable.SPAWNABLE_SPECIES_IDS.duplicate()
	ids.sort_custom(func(a: Variant, b: Variant) -> bool:
		return str(CreatureTable.SPECIES_TABLE.get(str(a), {}).get("name", a)).to_lower() < str(CreatureTable.SPECIES_TABLE.get(str(b), {}).get("name", b)).to_lower())
	for sid_v in ids:
		var sid: String = str(sid_v)
		var nm: String = str(CreatureTable.SPECIES_TABLE.get(sid, {}).get("name", sid)).to_lower()
		out.append({"id": sid, "label": "%s, ♀" % nm, "sex": "female", "name": nm})
		out.append({"id": sid, "label": "%s, ♂" % nm, "sex": "male", "name": nm})
		if sid in ["dwarf", "human", "elf", "goblin", "kobold"]:
			out.append({"id": sid, "label": "%s woman, ♀" % nm, "sex": "female", "name": nm})
			out.append({"id": sid, "label": "%s man, ♂" % nm, "sex": "male", "name": nm})
	var filt: String = str(arena_ui.get("arena_filter", "")).to_lower()
	if not filt.is_empty():
		out = out.filter(func(e: Variant) -> bool: return filt in str((e as Dictionary)["label"]))
	return out


func _arena_item_catalogue() -> Array:
	# Categories/items in live-captured Select Item order (iron defaults).
	return [
		{"cat": "Weapons", "items": ["iron whips", "iron battle axes", "iron war hammers", "iron short swords", "iron spears", "iron maces", "iron picks", "iron pikes", "iron halberds", "iron two-handed swords", "iron long swords", "iron mauls", "iron great axes", "large iron daggers", "iron scourges", "iron flails"]},
		{"cat": "Training Weapons", "items": ["wooden training axes", "wooden training swords", "wooden training spears"]},
		{"cat": "Ammo", "items": ["iron bolts", "iron arrows", "iron blowdarts"]},
		{"cat": "Bodywear", "items": ["iron breastplates", "iron mail shirts", "leather armor"]},
		{"cat": "Headwear", "items": ["iron helms", "iron caps"]},
		{"cat": "Handwear", "items": ["iron gauntlets", "leather gloves"]},
		{"cat": "Footwear", "items": ["iron high boots", "leather shoes"]},
		{"cat": "Legwear", "items": ["iron greaves", "leather leggings"]},
		{"cat": "Shields", "items": ["iron shields", "iron bucklers"]},
		{"cat": "Tools", "items": ["iron picks", "iron axes"]},
		{"cat": "Crutches", "items": ["wooden crutches"]},
	]


func _arena_tree_names() -> Array[String]:
	return ["abaca tree", "banana tree", "carambola tree", "cashew tree", "coffee tree", "durian tree", "guava tree", "papaya tree", "paradise nut tree", "rambutan tree", "tea tree", "avocado tree", "lime tree", "pomelo tree", "citron tree", "orange tree", "bitter orange tree", "finger lime tree", "round lime tree", "desert lime tree", "kumquat tree", "custard-apple tree", "date palm", "lychee tree", "macadamia tree", "olive tree", "pomegranate tree", "apricot tree", "bayberry tree", "cherry tree", "ginkgo tree", "hazel tree", "peach tree", "pear tree", "pecan tree", "persimmon tree", "plum tree", "sand pear tree", "walnut tree", "mangrove", "saguaro", "pine", "cedar", "oak", "mahogany", "acacia", "kapok", "maple", "willow", "tower-cap", "black-cap", "nether-cap", "goblin-cap", "fungiwood", "tunnel tube", "spore tree", "blood thorn", "glumprong"]


func _arena_set_mode(mode: String) -> void:
	arena_ui["arena_mode"] = mode
	arena_ui["cursor_active"] = mode in ["look", "view", "tree"]
	audio.play_sfx("select")
	_refresh_screen()


func _arena_clamp_z() -> void:
	arena_sim.camera.z = clampi(arena_sim.camera.z, arena_sim.world.surface_z + ArenaLayoutOwner.MIN_REL_Z, arena_sim.world.surface_z + ArenaLayoutOwner.MAX_REL_Z)


func _arena_clamp_camera() -> void:
	# Normal clamps keep the viewport inside 144x144 (x 0..1, y 0..71 at
	# 200x75 menu+minimap); wider Tab arrangements force x to 0.
	arena_sim.camera.x = clampi(arena_sim.camera.x, 0, maxi(0, arena_sim.world.width - arena_sim.camera.viewport_cols))
	arena_sim.camera.y = clampi(arena_sim.camera.y, 0, maxi(0, arena_sim.world.height - arena_sim.camera.viewport_rows))


func _arena_pan(dir: Vector2i, shift: bool) -> void:
	# Main arrows pan 10 tiles, Shift+arrow 30 (image-correlation exact).
	var step: int = 30 if shift else 10
	arena_ui["arena_cam_unclamped"] = false
	arena_sim.camera.x += dir.x * step
	arena_sim.camera.y += dir.y * step
	_arena_clamp_camera()
	_refresh_screen()


func _arena_move_cursor(dir: Vector2i, shift: bool) -> void:
	var step: int = 10 if shift else 1
	arena_ui["cursor_x"] = clampi(int(arena_ui["cursor_x"]) + dir.x * step, 0, arena_sim.world.width - 1)
	arena_ui["cursor_y"] = clampi(int(arena_ui["cursor_y"]) + dir.y * step, 0, arena_sim.world.height - 1)
	# Camera follows only enough to keep the cursor visible.
	var cx: int = int(arena_ui["cursor_x"])
	var cy: int = int(arena_ui["cursor_y"])
	if cx < arena_sim.camera.x:
		arena_sim.camera.x = cx
	elif cx >= arena_sim.camera.x + arena_sim.camera.viewport_cols:
		arena_sim.camera.x = cx - arena_sim.camera.viewport_cols + 1
	if cy < arena_sim.camera.y:
		arena_sim.camera.y = cy
	elif cy >= arena_sim.camera.y + arena_sim.camera.viewport_rows:
		arena_sim.camera.y = cy - arena_sim.camera.viewport_rows + 1
	arena_ui["arena_cam_unclamped"] = false
	_arena_clamp_camera()
	_arena_clamp_z()
	_refresh_screen()


func _arena_creatures_at_cursor() -> Array:
	var out: Array = []
	for c in arena_sim.creatures:
		if int(c["x"]) == int(arena_ui["cursor_x"]) and int(c["y"]) == int(arena_ui["cursor_y"]) and int(c["z"]) == arena_sim.camera.z:
			out.append(c)
	return out


func _arena_create_creature() -> void:
	var entries: Array = _arena_species_entries()
	if entries.is_empty():
		return
	var e: Dictionary = entries[clampi(int(arena_ui["arena_species_idx"]), 0, entries.size() - 1)]
	var sid: String = str(e["id"])
	var sp_name: String = str(CreatureTable.SPECIES_TABLE.get(sid, {}).get("name", sid))
	arena_ui["arena_created_count"] = int(arena_ui["arena_created_count"]) + 1
	var side: int = int(arena_ui["arena_side"])
	var pos := Vector3i(int(arena_ui["cursor_x"]), int(arena_ui["cursor_y"]), arena_sim.camera.z)
	var c: Dictionary = arena_sim.spawn_creature(sid, "%s %d" % [sp_name, int(arena_ui["arena_created_count"])], sp_name, "arena_side_%d" % side, "wildlife_roam", pos, {
		"arena_side": side, "arena_side_label": ArenaLayoutOwner.side_label(side),
		"sex": str(e["sex"]), "arena_skills": (arena_ui["arena_skills"] as Array).duplicate(),
		"arena_items": (arena_ui["arena_items"] as Array).duplicate(),
		"arena_tame": bool(arena_ui["arena_tame"]), "arena_effect_idx": int(arena_ui["arena_effect_idx"]),
	})
	for item_name_v in arena_ui["arena_items"]:
		var it: Dictionary = arena_sim.spawn_item("weapon", str(item_name_v), SimWorld.M_IRON, pos.x, pos.y, pos.z)
		it["owner_id"] = int(c["id"])
	_arena_set_mode("look")


func _handle_arena_key(kc: int, shift: bool, hk: String) -> void:
	if arena_sim == null:
		_return_to_title()
		return
	var mode: String = str(arena_ui.get("arena_mode", "main"))
	# --- Full-screen lists ---
	if mode in ["announcements", "reports", "units", "help", "movies"]:
		if kc == KEY_ESCAPE or _is_enter(kc):
			_arena_set_mode("main")
		return
	if mode == "options":
		var opts: Array[String] = ["Return to Game", "Save Game", "Key Bindings", "Export Local Image", "Music and Sound", "Abort Game"]
		if _is_nav_up(kc, hk):
			arena_ui["arena_options_idx"] = posmod(int(arena_ui["arena_options_idx"]) - 1, opts.size())
			_refresh_screen()
		elif _is_nav_down(kc, hk):
			arena_ui["arena_options_idx"] = posmod(int(arena_ui["arena_options_idx"]) + 1, opts.size())
			_refresh_screen()
		elif kc == KEY_ESCAPE:
			_arena_set_mode("main")
		elif _is_enter(kc):
			match int(arena_ui["arena_options_idx"]):
				0: _arena_set_mode("main")
				5: _return_to_title()
				_: _arena_set_mode("main")
		return
	# --- Create a Creature ---
	if mode == "create":
		if bool(arena_ui.get("arena_filtering", false)):
			if kc == KEY_ESCAPE or _is_enter(kc):
				arena_ui["arena_filtering"] = false
				arena_ui["arena_species_idx"] = 0
			elif kc == KEY_BACKSPACE:
				var f: String = str(arena_ui["arena_filter"])
				arena_ui["arena_filter"] = f.substr(0, maxi(0, f.length() - 1))
				arena_ui["arena_species_idx"] = 0
			elif hk.length() == 1 and hk >= " ":
				arena_ui["arena_filter"] = str(arena_ui["arena_filter"]) + hk
				arena_ui["arena_species_idx"] = 0
			_refresh_screen()
			return
		var entries: Array = _arena_species_entries()
		var col: int = int(arena_ui["arena_selector_col"])
		match hk:
			"s":
				arena_ui["arena_side"] = ArenaLayoutOwner.cycle_side(int(arena_ui["arena_side"]), -1)
			"d":
				arena_ui["arena_side"] = ArenaLayoutOwner.cycle_side(int(arena_ui["arena_side"]), 1)
			"n":
				_arena_set_mode("item")
				return
			"b":
				arena_ui["arena_skills"] = []
				for i in range(ArenaLayoutOwner.SKILLS.size()):
					(arena_ui["arena_skills"] as Array).append(0)
				arena_ui["arena_items"] = []
				arena_ui["arena_tame"] = true
				arena_ui["arena_effect_idx"] = 0
			"r":
				if col == 2 and not (arena_ui["arena_items"] as Array).is_empty():
					(arena_ui["arena_items"] as Array).remove_at(clampi(int(arena_ui["arena_item_idx"]), 0, (arena_ui["arena_items"] as Array).size() - 1))
			"t":
				arena_ui["arena_tame"] = not bool(arena_ui["arena_tame"])
			"u":
				arena_ui["arena_effect_idx"] = posmod(int(arena_ui["arena_effect_idx"]) + 1, 7)
			"f":
				arena_ui["arena_filtering"] = true
			"2":
				_arena_create_move_selector(0, 1)
			"8":
				_arena_create_move_selector(0, -1)
			"4":
				arena_ui["arena_selector_col"] = maxi(0, col - 1)
			"6":
				arena_ui["arena_selector_col"] = mini(2, col + 1)
			"9":
				_arena_create_move_selector(0, -10)
			"3":
				_arena_create_move_selector(0, 10)
			"-", "+", "*":
				if col == 1:
					var si: int = clampi(int(arena_ui["arena_skill_idx"]), 0, ArenaLayoutOwner.SKILLS.size() - 1)
					var delta: int = -1 if hk == "-" else (10 if hk == "*" else 1)
					var skills: Array = arena_ui["arena_skills"]
					skills[si] = clampi(int(skills[si]) + delta, 0, ArenaLayoutOwner.SKILL_LEVELS.size() - 1)
				elif col == 0 and hk in ["-", "+"]:
					_arena_create_move_selector(0, -1 if hk == "-" else 1)
			_:
				if kc == KEY_ESCAPE:
					_arena_set_mode("look")
					return
				if _is_enter(kc):
					_arena_create_creature()
					return
				if kc == KEY_DOWN:
					_arena_create_move_selector(0, 1)
				elif kc == KEY_UP:
					_arena_create_move_selector(0, -1)
				elif kc == KEY_LEFT:
					arena_ui["arena_selector_col"] = maxi(0, col - 1)
				elif kc == KEY_RIGHT:
					arena_ui["arena_selector_col"] = mini(2, col + 1)
		_refresh_screen()
		return
	if mode == "item":
		var cats: Array = _arena_item_catalogue()
		var cat_idx: int = clampi(int(arena_ui["arena_item_cat_idx"]), 0, cats.size() - 1)
		var items: Array = (cats[cat_idx] as Dictionary)["items"]
		var filt: String = str(arena_ui.get("arena_item_filter", "")).to_lower()
		if not filt.is_empty():
			items = items.filter(func(v: Variant) -> bool: return filt in str(v))
		if kc == KEY_ESCAPE:
			arena_ui["arena_item_filter"] = ""
			_arena_set_mode("create")
		elif _is_enter(kc):
			if not items.is_empty():
				(arena_ui["arena_items"] as Array).append(str(items[clampi(int(arena_ui["arena_item_sel_idx"]), 0, items.size() - 1)]))
				arena_ui["arena_selector_col"] = 2
			arena_ui["arena_item_filter"] = ""
			_arena_set_mode("create")
		elif kc == KEY_BACKSPACE:
			var f2: String = str(arena_ui["arena_item_filter"])
			arena_ui["arena_item_filter"] = f2.substr(0, maxi(0, f2.length() - 1))
			arena_ui["arena_item_sel_idx"] = 0
			_refresh_screen()
		elif hk in ["8", "-"] or kc == KEY_UP:
			arena_ui["arena_item_sel_idx"] = maxi(0, int(arena_ui["arena_item_sel_idx"]) - 1)
			_refresh_screen()
		elif hk in ["2", "+"] or kc == KEY_DOWN:
			arena_ui["arena_item_sel_idx"] = mini(maxi(0, items.size() - 1), int(arena_ui["arena_item_sel_idx"]) + 1)
			_refresh_screen()
		elif hk in ["4"] or kc == KEY_LEFT:
			arena_ui["arena_item_cat_idx"] = maxi(0, cat_idx - 1)
			arena_ui["arena_item_sel_idx"] = 0
			_refresh_screen()
		elif hk in ["6"] or kc == KEY_RIGHT:
			arena_ui["arena_item_cat_idx"] = mini(cats.size() - 1, cat_idx + 1)
			arena_ui["arena_item_sel_idx"] = 0
			_refresh_screen()
		elif hk == "9":
			arena_ui["arena_item_sel_idx"] = maxi(0, int(arena_ui["arena_item_sel_idx"]) - 10)
			_refresh_screen()
		elif hk == "3":
			arena_ui["arena_item_sel_idx"] = mini(maxi(0, items.size() - 1), int(arena_ui["arena_item_sel_idx"]) + 10)
			_refresh_screen()
		elif hk.length() == 1 and hk >= "a" and hk <= "z":
			arena_ui["arena_item_filter"] = str(arena_ui["arena_item_filter"]) + hk
			arena_ui["arena_item_sel_idx"] = 0
			_refresh_screen()
		return
	# --- Weather / temp / time overlay ---
	if mode == "weather":
		if kc == KEY_ESCAPE or _is_enter(kc):
			_arena_set_mode("main")
			return
		var cols: Array = [5, 4, 4, 13, 13] # cumulus/stratus/fog groups in col0 rows, temp, time
		var wcol: int = int(arena_ui["arena_weather_col"])
		var wrow: int = int(arena_ui["arena_weather_row"])
		if hk in ["s", "m", "x"]:
			arena_ui["arena_spatter"] = {"s": "snow", "m": "mud", "x": ""}[hk]
		elif kc == KEY_LEFT or hk == "4":
			arena_ui["arena_weather_col"] = maxi(0, wcol - 1)
		elif kc == KEY_RIGHT or hk == "6":
			arena_ui["arena_weather_col"] = mini(2, wcol + 1)
		elif kc == KEY_UP or hk in ["8", "-"]:
			arena_ui["arena_weather_row"] = maxi(0, wrow - 1)
			_arena_weather_apply()
		elif kc == KEY_DOWN or hk in ["2", "+"]:
			arena_ui["arena_weather_row"] = mini(12, wrow + 1)
			_arena_weather_apply()
		_refresh_screen()
		return
	# --- Tree creation (side pane) ---
	if mode == "tree":
		if bool(arena_ui.get("arena_tree_filtering", false)):
			if kc == KEY_ESCAPE or _is_enter(kc):
				arena_ui["arena_tree_filtering"] = false
			elif kc == KEY_BACKSPACE:
				var tf: String = str(arena_ui["arena_tree_filter"])
				arena_ui["arena_tree_filter"] = tf.substr(0, maxi(0, tf.length() - 1))
			elif hk.length() == 1 and hk >= " ":
				arena_ui["arena_tree_filter"] = str(arena_ui["arena_tree_filter"]) + hk
				arena_ui["arena_tree_idx"] = 0
			_refresh_screen()
			return
		if kc == KEY_ESCAPE:
			_arena_set_mode("look")
		elif _is_enter(kc):
			var w: SimWorld = arena_sim.world
			var ti: int = w.idx(int(arena_ui["cursor_x"]), int(arena_ui["cursor_y"]), arena_sim.camera.z)
			if w.shape[ti] == SimWorld.SHAPE_FLOOR:
				w.flora[ti] = SimWorld.FLORA_TREE
				w.path_revision += 1
			_arena_set_mode("look")
		elif hk == "f":
			arena_ui["arena_tree_filtering"] = true
			_refresh_screen()
		elif hk == "a":
			arena_ui["arena_tree_age_idx"] = posmod(int(arena_ui["arena_tree_age_idx"]) + 1, 4)
			_refresh_screen()
		elif hk in ["-", "8"] or kc == KEY_UP:
			arena_ui["arena_tree_idx"] = maxi(0, int(arena_ui["arena_tree_idx"]) - 1)
			_refresh_screen()
		elif hk in ["+", "2"] or kc == KEY_DOWN:
			arena_ui["arena_tree_idx"] = int(arena_ui["arena_tree_idx"]) + 1
			_refresh_screen()
		elif hk == "*":
			arena_ui["arena_tree_idx"] = int(arena_ui["arena_tree_idx"]) + 10
			_refresh_screen()
		elif hk == "/":
			arena_ui["arena_tree_idx"] = maxi(0, int(arena_ui["arena_tree_idx"]) - 10)
			_refresh_screen()
		return
	# --- Look Around / Create and View Units ---
	if mode in ["look", "view"]:
		if kc == KEY_ESCAPE:
			_arena_set_mode("main")
			return
		if kc == KEY_TAB:
			arena_sim.camera.cycle_arrangement()
			arena_ui["arena_cam_unclamped"] = false
			_refresh_screen()
			return
		if hk == "<":
			arena_sim.camera.z = mini(arena_sim.world.surface_z + ArenaLayoutOwner.MAX_REL_Z, arena_sim.camera.z + 1)
			_refresh_screen()
			return
		if hk == ">":
			arena_sim.camera.z = maxi(arena_sim.world.surface_z + ArenaLayoutOwner.MIN_REL_Z, arena_sim.camera.z - 1)
			_refresh_screen()
			return
		var dir: Vector2i = _get_pan_direction(kc)
		if dir != Vector2i.ZERO:
			_arena_move_cursor(dir, shift)
			return
		if mode == "look":
			match hk:
				"c":
					_arena_set_mode("create")
				"t":
					_arena_set_mode("tree")
				"w", "l":
					var w2: SimWorld = arena_sim.world
					var ti2: int = w2.idx(int(arena_ui["cursor_x"]), int(arena_ui["cursor_y"]), arena_sim.camera.z)
					w2.fluid_type[ti2] = SimWorld.F_WATER if hk == "w" else SimWorld.F_MAGMA
					w2.fluid_depth[ti2] = 7
					if not arena_sim.fluid_queue.has(ti2):
						arena_sim.fluid_queue.append(ti2)
					w2.render_revision += 1
					_refresh_screen()
				"a":
					var here: Array = _arena_creatures_at_cursor()
					if not here.is_empty():
						arena_ui["arena_possessed_id"] = int((here[0] as Dictionary)["id"])
					_refresh_screen()
				"r":
					var here2: Array = _arena_creatures_at_cursor()
					if int(arena_ui.get("arena_mount_rider_id", 0)) == 0:
						if not here2.is_empty():
							arena_ui["arena_mount_rider_id"] = int((here2[0] as Dictionary)["id"])
					elif not here2.is_empty():
						var mount: Dictionary = here2[0]
						mount["arena_rider_id"] = int(arena_ui["arena_mount_rider_id"])
						arena_ui["arena_mount_rider_id"] = 0
					_refresh_screen()
				"F":
					var here3: Array = _arena_creatures_at_cursor()
					if not here3.is_empty():
						arena_sim.camera.set_follow_target(int((here3[0] as Dictionary)["id"]))
					_refresh_screen()
				"-", "+", "*", "/":
					_refresh_screen()
				_:
					if _is_enter(kc):
						_refresh_screen()
		else:
			if hk == "f":
				var here4: Array = _arena_creatures_at_cursor()
				if not here4.is_empty():
					arena_sim.camera.set_follow_target(int((here4[0] as Dictionary)["id"]))
			_refresh_screen()
		return
	if mode == "hotkeys":
		if kc == KEY_ESCAPE:
			_arena_set_mode("main")
		return
	# --- Main arena menu ---
	if kc == KEY_ESCAPE:
		arena_ui["arena_options_idx"] = 0
		_arena_set_mode("options")
		return
	if kc == KEY_TAB:
		arena_sim.camera.cycle_arrangement()
		arena_ui["arena_cam_unclamped"] = false
		_refresh_screen()
		return
	if kc == KEY_SPACE:
		arena_ui["paused"] = not bool(arena_ui["paused"])
		audio.play_sfx("pause" if bool(arena_ui["paused"]) else "resume")
		_refresh_screen()
		return
	match hk:
		".":
			arena_ui["paused"] = true
			arena_sim.step_tick()
			_refresh_screen()
		"a":
			_arena_set_mode("announcements")
		"r":
			_arena_set_mode("reports")
		"u":
			_arena_set_mode("units")
		"k":
			# Cursor starts at the centre of the visible map.
			arena_ui["cursor_x"] = clampi(arena_sim.camera.x + arena_sim.camera.viewport_cols / 2, 0, arena_sim.world.width - 1)
			arena_ui["cursor_y"] = clampi(arena_sim.camera.y + arena_sim.camera.viewport_rows / 2, 0, arena_sim.world.height - 1)
			_arena_set_mode("look")
		"v":
			arena_ui["cursor_x"] = clampi(arena_sim.camera.x + arena_sim.camera.viewport_cols / 2, 0, arena_sim.world.width - 1)
			arena_ui["cursor_y"] = clampi(arena_sim.camera.y + arena_sim.camera.viewport_rows / 2, 0, arena_sim.world.height - 1)
			_arena_set_mode("view")
		"H":
			_arena_set_mode("hotkeys")
		"c":
			arena_ui["arena_conflict_idx"] = ArenaLayoutOwner.cycle_conflict(int(arena_ui["arena_conflict_idx"]), 1)
			arena_ui["arena_conflict_level"] = ArenaLayoutOwner.CONFLICT_LEVELS[int(arena_ui["arena_conflict_idx"])]
			_refresh_screen()
		"C":
			arena_ui["arena_conflict_idx"] = ArenaLayoutOwner.cycle_conflict(int(arena_ui["arena_conflict_idx"]), -1)
			arena_ui["arena_conflict_level"] = ArenaLayoutOwner.CONFLICT_LEVELS[int(arena_ui["arena_conflict_idx"])]
			_refresh_screen()
		"m":
			arena_ui["arena_morale_on"] = not bool(arena_ui["arena_morale_on"])
			_refresh_screen()
		"w":
			_arena_set_mode("weather")
		"?":
			_arena_set_mode("help")
		";":
			_arena_set_mode("movies")
		"<":
			arena_sim.camera.z = mini(arena_sim.world.surface_z + ArenaLayoutOwner.MAX_REL_Z, arena_sim.camera.z + 1)
			audio.play_sfx("z_up")
			_refresh_screen()
		">":
			arena_sim.camera.z = maxi(arena_sim.world.surface_z + ArenaLayoutOwner.MIN_REL_Z, arena_sim.camera.z - 1)
			audio.play_sfx("z_down")
			_refresh_screen()
		_:
			var dir2: Vector2i = _get_pan_direction(kc)
			if dir2 != Vector2i.ZERO:
				_arena_pan(dir2, shift)


func _arena_create_move_selector(_col: int, delta: int) -> void:
	var col: int = int(arena_ui["arena_selector_col"])
	if col == 0:
		var n: int = _arena_species_entries().size()
		if n > 0:
			arena_ui["arena_species_idx"] = clampi(int(arena_ui["arena_species_idx"]) + delta, 0, n - 1)
	elif col == 1:
		arena_ui["arena_skill_idx"] = clampi(int(arena_ui["arena_skill_idx"]) + delta, 0, ArenaLayoutOwner.SKILLS.size() - 1)
	else:
		var n2: int = (arena_ui["arena_items"] as Array).size()
		if n2 > 0:
			arena_ui["arena_item_idx"] = clampi(int(arena_ui["arena_item_idx"]) + delta, 0, n2 - 1)


func _arena_weather_apply() -> void:
	var col: int = int(arena_ui["arena_weather_col"])
	var row: int = int(arena_ui["arena_weather_row"])
	if col == 0:
		if row < 5:
			arena_ui["arena_cumulus_idx"] = row
		elif row < 9:
			arena_ui["arena_stratus_idx"] = row - 5
		else:
			arena_ui["arena_fog_idx"] = row - 9
	elif col == 1:
		arena_ui["arena_temp_idx"] = clampi(row, 0, 12)
	else:
		arena_ui["arena_time_idx"] = clampi(row, 0, 12)
