class_name StartPlayingFlow
extends RefCounted
## Prompt 10.3 sole owner. Evidence refs 02/70 title, 10 load list, 71 mode, 09 about.
## Spec six-entry/no-Continue candidate CONTRADICTED by refs: Continue+Start both present.
const MODE_NO_ACTIVE: Array[String] = ["Dwarf Fortress", "Adventurer", "Legends"]
const WORLD_ROW_FIELDS: Array[String] = ["site_name", "mode_label", "world_name", "year", "folder"]
const UNAVAILABLE: Array = [
 ["Start Playing","no_saved_worlds","greyed_refused_VERIFY"],
 ["Legends","active_game","absent"],
 ["Arena","any","available_interim_10.5"],
 ["Continue Playing","no_active_game","absent_ref70_has_both_when_active"],
]
const TRANSITIONS: Array = [
 ["none","fortress","embark_commit","active_mode=fortress"],
 ["none","adventure","create_commit","active_mode=adventurer"],
 ["active","ended_retire_abandon_crumble_death","mode_end_commit","active_mode=''"],
 ["ended","legends","read_only","unchanged"],
 ["ended","new_game","embark_create_commit","active_mode=new"],
]
const DESTRUCTION_REFUSED := true # replace-destruction refused until list pinned VRF-10.3
const COPY_FOLDER_LEGENDS := "VERIFY_replicate_or_waive_unruled"
const MUSIC_INTERIM := "title_theme_continues_worldgen_embark_VERIFY"
static func mode_labels(active_mode: String) -> Array[String]:
	if active_mode == "fortress" or active_mode == "adventurer":
		return ["Dwarf Fortress", "Adventurer"] # Legends absent, never greyed
	return MODE_NO_ACTIVE.duplicate()
static func esc_destination(screen: String) -> String:
	match screen:
		"title_world_list": return "title"
		"title_mode_select": return "title_world_list"
		"title_about": return "title"
		_: return "title"
