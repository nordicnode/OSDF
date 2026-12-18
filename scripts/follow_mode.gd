class_name FollowMode
extends RefCounted
## Prompt 7.3 sole follow owner. PINNED genuine 0.47.05 interface.txt:
## [BIND:D_LOOK_FOLLOW][KEY:F] (Look k, unit at cursor), [BIND:UNITVIEW_FOLLOW][KEY:f] (v screen selected unit).
## No main-view direct follow bind exists; no v50 camera-lock UI. One mechanism: CameraState.follow_target_id.
const LOOK_KEY := "F"
const UNITVIEW_KEY := "f"
const EVIDENCE := "interface.txt D_LOOK_FOLLOW KEY:F; UNITVIEW_FOLLOW KEY:f"
static func cancellation_table() -> Array:
	return [
		{"input":"scroll_keys","effect":"cancel","pinned":false},
		{"input":"z_change_keys","effect":"cancel","pinned":false},
		{"input":"hotkey_recentre","effect":"cancel","pinned":false},
		{"input":"announcement_recentre","effect":"cancel","pinned":false},
		{"input":"tab_arrangement","effect":"keep","pinned":false},
		{"input":"menu_entry","effect":"keep","pinned":false},
		{"input":"cursor_move_in_look","effect":"keep","pinned":false},
	]
static func lifetime_table() -> Array:
	# interim a-C4 behind VRF-7.3-follow-scope
	var rows: Array = []
	for tr in ["save_load","retire","unretire","abandon","fortress_death","adventure_start"]:
		rows.append({"transition":tr,
			"follow":"persist_same_target" if tr=="save_load" else "clear",
			"camera":"restored" if tr=="save_load" else "reset_to_wagon_or_embark_centre",
			"cursor":"restored" if tr=="save_load" else "reset_to_wagon_or_embark_centre",
			"stored_form":"follow_target_id serialised in camera; camera/cursor serialised",
			"exactly_once":"load restores once; mode-end clears once, never resurrects"})
	return rows
static func target_end_rule() -> Dictionary:
	return {"z_change":"keep_following_new_level","death":"clear_no_retarget_no_corpse_chase",
		"departure":"clear_no_retarget","caged":"keep_if_on_map_interim","raid":"clear_interim",
		"announcement":"none_interim_no_toast"}
