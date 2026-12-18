class_name CameraState
extends RefCounted

## Authoritative camera state for ASCII Fortress Engine.
## Holds viewport position (x, y, z), viewport dimensions (cols, rows),
## follow-a-unit target ID, 16 named location bookmarks (F1-F8 and Shift+F1-F8), and minimap toggle.
## Clamped to map bounds at all times and serialized with Simulation save data.

const BOOKMARK_COUNT := 16
# Prompt 7.4: value owned by ScrollSteps behind VRF-7.4-fast-scroll-step-x/y (interim, unpinned)
const SHIFT_PAN_STEP := ScrollSteps.FAST_X

const ARRANGEMENT_MENU_AND_MINIMAP := 0
const ARRANGEMENT_MENU_WIDE := 1
const ARRANGEMENT_MENU_RIGHT := 2
const ARRANGEMENT_MENU_ONLY := 2
const ARRANGEMENT_MAP_ONLY := 3
const ARRANGEMENT_MINIMAP_ONLY := 4
const ARRANGEMENT_MINIMAP_EXPANDED := 4
const ARRANGEMENT_COUNT := FortressLayoutTable.ARRANGEMENT_COUNT

var x: int = 0
var y: int = 0
var z: int = 13
var viewport_cols: int = 103
var viewport_rows: int = 74
var follow_target_id: int = 0
var bookmarks: Array[Dictionary] = []
var minimap_visible: bool = true
var menu_arrangement: int = FortressLayoutTable.STARTING_ARRANGEMENT_EMBARK


func _init() -> void:
	_init_empty_bookmarks()


func cycle_arrangement() -> int:
	menu_arrangement = (menu_arrangement + 1) % ARRANGEMENT_COUNT
	var spec: Dictionary = FortressLayoutTable.get_arrangement_spec(menu_arrangement)
	minimap_visible = bool(spec["minimap_present"])
	return menu_arrangement


func is_menu_visible() -> bool:
	var spec: Dictionary = FortressLayoutTable.get_arrangement_spec(menu_arrangement)
	return bool(spec["menu_present"])


func get_arrangement_name() -> String:
	var spec: Dictionary = FortressLayoutTable.get_arrangement_spec(menu_arrangement)
	return str(spec["name"])


static func get_bookmark_key_label(slot: int) -> String:
	if slot < 0 or slot >= BOOKMARK_COUNT:
		return ""
	if slot < 8:
		return "F%d" % (slot + 1)
	return "Shift+F%d" % (slot - 7)


func _init_empty_bookmarks() -> void:
	bookmarks.clear()
	for i in range(BOOKMARK_COUNT):
		bookmarks.append({
			"name": HotkeySlots.default_name(i),
			"x": 0,
			"y": 0,
			"z": 0,
			"is_set": false,
			"state": HotkeySlots.STATE_EMPTY,
			"mode": HotkeySlots.MODE_NONE,
			"site_id": 0,
			"follow_unit_id": 0,
		})


const MAX_Z_ABOVE_SURFACE := 15


static func max_camera_z(w: SimWorld) -> int:
	if w == null:
		return 0
	return mini(maxi(0, w.depth - 1), w.surface_z + MAX_Z_ABOVE_SURFACE)


func reset_for_world(w: SimWorld, vp_cols: int = 103, vp_rows: int = 74) -> void:
	viewport_cols = maxi(1, vp_cols)
	viewport_rows = maxi(1, vp_rows)
	follow_target_id = 0
	menu_arrangement = FortressLayoutTable.STARTING_ARRANGEMENT_EMBARK
	minimap_visible = bool(FortressLayoutTable.get_arrangement_spec(menu_arrangement)["minimap_present"])
	_init_empty_bookmarks()
	if w != null:
		z = clampi(w.surface_z, 0, max_camera_z(w))
		center_on(w.camp_x, w.camp_y, w)
		bookmarks.assign(HotkeySlots.fresh_slots(0, Vector3i(x, y, z)))
	else:
		x = 0
		y = 0
		z = 0


func set_viewport_size(vp_cols: int, vp_rows: int, w: SimWorld) -> void:
	viewport_cols = maxi(1, vp_cols)
	viewport_rows = maxi(1, vp_rows)
	if w != null:
		clamp_to_world(w)


## Computes the exact minimum-shift map origin for a Tab arrangement toggle
## (Prompt 6.13; VRF-6.13-tab-anchor):
## - Shifts ONLY when the new viewport [origin, origin + vp - 1] would exclude cursor.
## - Embark edge clamp [0, max(0, world - vp)] wins over cursor screen position,
##   never over cursor world coordinate.
## - Never unconditionally recenters.
static func compute_min_tab_origin(
	cur_cam_x: int,
	cur_cam_y: int,
	new_vp_cols: int,
	new_vp_rows: int,
	cursor_wx: int,
	cursor_wy: int,
	world_w: int,
	world_h: int
) -> Vector2i:
	var vp_w: int = maxi(1, new_vp_cols)
	var vp_h: int = maxi(1, new_vp_rows)
	var nx: int = cur_cam_x
	var ny: int = cur_cam_y

	if cursor_wx < nx:
		nx = cursor_wx
	elif cursor_wx > nx + vp_w - 1:
		nx = cursor_wx - vp_w + 1

	if cursor_wy < ny:
		ny = cursor_wy
	elif cursor_wy > ny + vp_h - 1:
		ny = cursor_wy - vp_h + 1

	if world_w > 0 and world_h > 0:
		var max_x: int = maxi(0, world_w - vp_w)
		var max_y: int = maxi(0, world_h - vp_h)
		nx = clampi(nx, 0, max_x)
		ny = clampi(ny, 0, max_y)
	else:
		nx = maxi(0, nx)
		ny = maxi(0, ny)

	return Vector2i(nx, ny)


## Applies the Viewed-Tile Anchor Invariant on Tab arrangement toggle [VRF-6.13-tab-anchor].
## Cursor world (x, y, z) is never mutated; z never changes; origin shifts only by minimum
## delta needed when the new viewport would exclude cursor; embark edge clamp wins over
## cursor screen position, never world coordinate.
func apply_tab_anchor(new_vp_cols: int, new_vp_rows: int, cursor_wx: int, cursor_wy: int, w: SimWorld) -> Dictionary:
	var old_x: int = x
	var old_y: int = y
	var old_z: int = z
	viewport_cols = maxi(1, new_vp_cols)
	viewport_rows = maxi(1, new_vp_rows)
	var world_w: int = w.width if w != null else 0
	var world_h: int = w.height if w != null else 0
	var target_origin: Vector2i = compute_min_tab_origin(
		old_x,
		old_y,
		viewport_cols,
		viewport_rows,
		cursor_wx,
		cursor_wy,
		world_w,
		world_h
	)
	x = target_origin.x
	y = target_origin.y
	z = old_z
	return {
		"vrf_id": FortressLayoutTable.VRF_6_13_TAB_ANCHOR_ID,
		"old_origin": Vector2i(old_x, old_y),
		"new_origin": Vector2i(x, y),
		"origin_delta": Vector2i(x - old_x, y - old_y),
		"cursor_world": Vector3i(cursor_wx, cursor_wy, z),
		"z_unchanged": (z == old_z),
	}


func get_viewport_size() -> Dictionary:
	return {"cols": viewport_cols, "rows": viewport_rows}


func clamp_to_world(w: SimWorld) -> void:
	if w == null:
		x = maxi(0, x)
		y = maxi(0, y)
		z = maxi(0, z)
		return
	var max_x: int = maxi(0, w.width - viewport_cols)
	var max_y: int = maxi(0, w.height - viewport_rows)
	var max_z: int = max_camera_z(w)
	x = clampi(x, 0, max_x)
	y = clampi(y, 0, max_y)
	z = clampi(z, 0, max_z)


func shift_pan_step() -> int:
	return SHIFT_PAN_STEP


func page_step_x() -> int:
	return SHIFT_PAN_STEP


func page_step_y() -> int:
	return SHIFT_PAN_STEP


func center_on(wx: int, wy: int, w: SimWorld) -> void:
	x = wx - viewport_cols / 2
	y = wy - viewport_rows / 2
	clamp_to_world(w)


func pan(dx: int, dy: int, w: SimWorld) -> bool:
	var was_following: bool = clear_follow()
	var old_x: int = x
	var old_y: int = y
	x += dx
	y += dy
	clamp_to_world(w)
	return was_following or x != old_x or y != old_y


func change_z(delta_z: int, w: SimWorld) -> bool:
	var was_following: bool = clear_follow()
	var old_z: int = z
	z += delta_z
	clamp_to_world(w)
	return was_following or z != old_z


func set_follow_target(unit_id: int) -> void:
	follow_target_id = maxi(0, unit_id)


func clear_follow() -> bool:
	if follow_target_id != 0:
		follow_target_id = 0
		return true
	return false


func is_following() -> bool:
	return follow_target_id > 0


## Updates camera (x, y, z) to track follow_target_id.
## Returns "active" if tracking, "lost" if the followed unit vanished, or "idle" if not following.
func update_follow(sim: Simulation) -> String:
	if follow_target_id <= 0 or sim == null or sim.world == null:
		return "idle"
	var c: Dictionary = sim.get_creature_by_id(follow_target_id)
	if c.is_empty():
		follow_target_id = 0
		return "lost"
	z = clampi(int(c["z"]), 0, max_camera_z(sim.world))
	center_on(int(c["x"]), int(c["y"]), sim.world)
	return "active"


func get_bookmark(slot: int) -> Dictionary:
	if slot < 0 or slot >= BOOKMARK_COUNT or slot >= bookmarks.size():
		return {}
	return bookmarks[slot]


func save_bookmark(slot: int, custom_name: String = "") -> Dictionary:
	if slot < 0 or slot >= BOOKMARK_COUNT:
		return {}
	var existing: Dictionary = bookmarks[slot]
	var final_name: String = custom_name.strip_edges()
	if final_name.is_empty():
		var prev_name: String = str(existing.get("name", "")).strip_edges()
		if bool(existing.get("is_set", false)) and not prev_name.is_empty():
			final_name = prev_name
		else:
			final_name = HotkeySlots.default_name(slot)
	var bm: Dictionary = {
		"name": final_name.substr(0, ScrollSteps.RENAME_MAX),
		"x": x,
		"y": y,
		"z": z,
		"is_set": true,
		"state": HotkeySlots.STATE_SET,
		"mode": HotkeySlots.MODE_ZOOM,
		"site_id": int(existing.get("site_id", 0)),
		"follow_unit_id": 0,
	}
	bookmarks[slot] = bm
	return bm


func rename_bookmark(slot: int, new_name: String) -> Dictionary:
	if slot < 0 or slot >= BOOKMARK_COUNT:
		return {}
	var trimmed: String = ScrollSteps.rename_confirm(str(bookmarks[slot].get("name", HotkeySlots.default_name(slot))), new_name.strip_edges())
	bookmarks[slot]["name"] = trimmed
	return bookmarks[slot]


func clear_bookmark(slot: int) -> void:
	if slot < 0 or slot >= BOOKMARK_COUNT:
		return
	bookmarks[slot] = {
		"name": HotkeySlots.default_name(slot),
		"x": 0,
		"y": 0,
		"z": 0,
		"is_set": false,
		"state": HotkeySlots.STATE_EMPTY,
		"mode": HotkeySlots.MODE_NONE,
		"site_id": 0,
		"follow_unit_id": 0,
	}


func set_follow_bookmark(slot: int, unit_id: int, unit_name: String = "") -> Dictionary:
	if slot < 0 or slot >= BOOKMARK_COUNT or unit_id <= 0:
		return {}
	var nm: String = unit_name.strip_edges().substr(0, ScrollSteps.RENAME_MAX)
	if nm.is_empty():
		nm = str(bookmarks[slot].get("name", HotkeySlots.default_name(slot)))
	bookmarks[slot] = {"name": nm, "x": x, "y": y, "z": z, "is_set": true, "state": HotkeySlots.STATE_SET, "mode": HotkeySlots.MODE_FOLLOW, "site_id": int(bookmarks[slot].get("site_id", 0)), "follow_unit_id": unit_id}
	return bookmarks[slot]


func jump_to_bookmark(slot: int, w: SimWorld) -> bool:
	if slot < 0 or slot >= BOOKMARK_COUNT or slot >= bookmarks.size():
		return false
	var bm: Dictionary = bookmarks[slot]
	if not bool(bm.get("is_set", false)) or str(bm.get("state", "")) == HotkeySlots.STATE_INVALIDATED:
		return false
	if str(bm.get("mode", "")) == HotkeySlots.MODE_FOLLOW and int(bm.get("follow_unit_id", 0)) > 0:
		set_follow_target(int(bm["follow_unit_id"]))
		return true
	clear_follow()
	x = int(bm.get("x", 0))
	y = int(bm.get("y", 0))
	z = int(bm.get("z", w.surface_z if w != null else 0))
	clamp_to_world(w)
	return true


func serialize() -> Dictionary:
	return {
		"x": x,
		"y": y,
		"z": z,
		"viewport_size": {
			"cols": viewport_cols,
			"rows": viewport_rows,
		},
		"follow_target_id": follow_target_id,
		"bookmarks": bookmarks.duplicate(true),
		"minimap_visible": minimap_visible,
		"menu_arrangement": menu_arrangement,
	}


static func deserialize(data: Dictionary, w: SimWorld) -> CameraState:
	var cam := CameraState.new()
	if w != null:
		cam.reset_for_world(w)
	if data.is_empty():
		return cam

	var vp: Variant = data.get("viewport_size")
	if vp is Dictionary:
		cam.viewport_cols = maxi(1, int((vp as Dictionary).get("cols", cam.viewport_cols)))
		cam.viewport_rows = maxi(1, int((vp as Dictionary).get("rows", cam.viewport_rows)))

	if data.has("x"):
		cam.x = int(data.get("x", cam.x))
	if data.has("y"):
		cam.y = int(data.get("y", cam.y))
	if data.has("z"):
		cam.z = int(data.get("z", cam.z))

	cam.follow_target_id = maxi(0, int(data.get("follow_target_id", 0)))
	# Classic DF 0.47.05: Tab arrangement does not persist across save/load; starts at arrangement 0 on load.
	cam.menu_arrangement = FortressLayoutTable.STARTING_ARRANGEMENT_LOAD
	cam.minimap_visible = bool(FortressLayoutTable.get_arrangement_spec(cam.menu_arrangement)["minimap_present"])

	var raw_bms: Variant = data.get("bookmarks")
	if raw_bms is Array:
		var arr: Array = raw_bms as Array
		for i in range(mini(BOOKMARK_COUNT, arr.size())):
			var entry: Variant = arr[i]
			if entry is Dictionary:
				var ed: Dictionary = entry as Dictionary
				var bm_name: String = str(ed.get("name", "Hotkey %d" % (i + 1))).strip_edges().substr(0, ScrollSteps.RENAME_MAX)
				if bm_name.is_empty():
					bm_name = HotkeySlots.default_name(i)
				var bx: int = int(ed.get("x", 0))
				var by: int = int(ed.get("y", 0))
				var bz: int = int(ed.get("z", 0))
				var in_range: bool = w == null or (bx >= 0 and by >= 0 and bz >= 0 and bx < w.width and by < w.height and bz <= max_camera_z(w))
				cam.bookmarks[i] = {
					"name": bm_name,
					"x": bx,
					"y": by,
					"z": bz,
					"is_set": bool(ed.get("is_set", false)) and in_range,
					"state": str(ed.get("state", HotkeySlots.STATE_SET if bool(ed.get("is_set", false)) else HotkeySlots.STATE_EMPTY)) if in_range else HotkeySlots.STATE_INVALIDATED,
					"mode": str(ed.get("mode", HotkeySlots.MODE_ZOOM if bool(ed.get("is_set", false)) else HotkeySlots.MODE_NONE)),
					"site_id": int(ed.get("site_id", 0)),
					"follow_unit_id": int(ed.get("follow_unit_id", 0)),
				}

	cam.clamp_to_world(w)
	return cam
