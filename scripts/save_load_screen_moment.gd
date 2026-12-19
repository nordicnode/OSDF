class_name SaveLoadScreenMoment
extends RefCounted

## Prompt 20.5 sole owner: save/load screen moment and
## autosave ordering.
##
## Exact-DF evidence first: genuine 0.47.05 d_init pins
## AUTOSAVE NONE/SEASONAL/YEARLY (no SEMIANNUAL),
## [AUTOSAVE_PAUSE:NO] and [PAUSE_ON_LOAD:YES] (Prompt 20,
## cited). No genuine capture of the transient saving /
## loading / disk-full screen text exists yet, so the
## visible strings below are the spec a-C8 interim
## candidate strings, project-chosen non-classic, never
## asserted as classic, behind the VERIFY rows. Freeze,
## input-swallow, music, season-line visibility and the
## foreign-file boundary are likewise interim candidate
## rulings until staged genuine evidence pins them.
## Loaded-folder rule cites register row
## 28.10-loaded-autosave-overwrite: manual save writes
## back into the loaded folder, no indicator anywhere.

const TEXTS := {
	"saving": "Saving game...",
	"loading": "Loading game...",
	"autosave": "Saving game...",
	"disk_full": "Disk full.",
}
const TEXT_ROW := 0
const TEXT_COL := 0
const PROGRESS_INDICATION := "none"
const INPUT_DURING_FREEZE := "swallowed_no_echo_no_queue"
const MUSIC_DURING_FREEZE := "continues_unchanged_interim"
const SEASON_LINE := "visible_before_during_after_interim"
const AUTOSAVE_STAGES: Array[String] = [
	"announcement", "freeze", "pause_per_autosave_pause"]
const FIRING_DATES := {
	"SEASONAL": ["1 Hematite", "1 Limestone", "1 Moonstone", "1 Granite"],
	"YEARLY": ["1 Granite"],
	"NONE": [],
}
const CAPTURED_BOUNDARY := "tick_0_of_firing_date_interim"
const FORBIDDEN_SURFACES: Array[String] = [
	"progress_bar", "percentage", "spinner",
	"loaded_folder_indicator", "cloud_save_prompt",
	"mouse_file_picker", "save_thumbnail", "save_date_column",
	"save_population_column", "save_wealth_column",
	"in_game_folder_rename", "overwrite_restore",
]
const VRF_ROWS: Array = [
	{"id": "VRF-20.5-saving-text", "owner": "20.5",
		"deadline": "before Prompt 20.5 is implemented",
		"interim": "candidate interim project-chosen non-classic; Saving game... row 0 cell 0 white on black over frozen map, no progress indication"},
	{"id": "VRF-20.5-loading-text", "owner": "20.5",
		"deadline": "before Prompt 20.5 is implemented",
		"interim": "candidate interim project-chosen non-classic; Loading game... row 0 cell 0 white on black over frozen screen"},
	{"id": "VRF-20.5-autosave-text", "owner": "20.5",
		"deadline": "before Prompt 20.5 is implemented",
		"interim": "candidate interim project-chosen non-classic; autosave shows Saving game... identical freeze to manual save"},
	{"id": "VRF-20.5-disk-full-text", "owner": "20.5",
		"deadline": "before Prompt 20.5 is implemented",
		"interim": "candidate interim project-chosen non-classic; Disk full. row 0 cell 0 white on black, previous save intact"},
	{"id": "VRF-20.5-freeze-input-music", "owner": "20.5",
		"deadline": "before Prompt 23.1 is implemented",
		"interim": "candidate interim project-chosen non-classic; world/render/animation halt, keys swallowed no echo no queue, music continues unchanged, pause/camera restore exact"},
	{"id": "VRF-20.5-foreign-file-boundary", "owner": "20.5",
		"deadline": "before Prompt 20.7 is implemented",
		"interim": "candidate interim project-chosen non-classic; foreign files ignored on load, residual save files corrupting, delete-first only supported restore"},
	{"id": "VRF-60.31-445.1-save-inventory", "owner": "445.1",
		"deadline": "before Prompt 445.1 is implemented",
		"interim": "candidate interim project-chosen non-classic; behaviour as shipped from Prompt 20.5 printed rows"},
]

static func status() -> Dictionary:
	# Class membership/corruption legs cite Prompt 20.8
	# SAVE IDs and report PARTIAL naming its open rows.
	return {"status": "PARTIAL", "owner": "20.5",
		"verify": VRF_ROWS,
		"cited_open": ["VRF-20.8-save-classes",
			"VRF-20.8-class-patterns",
			"VRF-20.8-corruption-behaviour"]}

static func moment_text(kind: String) -> String:
	return str(TEXTS.get(kind, ""))

static func behaviour_table() -> Array:
	var rows: Array = []
	for kind in ["saving", "loading", "autosave", "disk_full"]:
		rows.append({
			"kind": kind, "text": moment_text(kind),
			"row": TEXT_ROW, "col": TEXT_COL,
			"fg": "white", "bg": "black",
			"progress": PROGRESS_INDICATION,
			"input": INPUT_DURING_FREEZE,
			"music": MUSIC_DURING_FREEZE,
			"freeze": "world_render_animation_halt",
			"season_line": SEASON_LINE,
		})
	return rows

## Autosave ordering state machine: announcement, then
## freeze, then pause per AUTOSAVE_PAUSE. Out-of-order
## stage transitions are refused, never reordered silently.
static func autosave_order(stage_log: Array, autosave_pause: bool) -> Dictionary:
	var want: Array = ["announcement", "freeze"]
	if autosave_pause:
		want.append("pause_per_autosave_pause")
	return {"ok": stage_log == want, "want": want,
		"season_line": SEASON_LINE, "boundary": CAPTURED_BOUNDARY}

## Save-and-continue restoration: pause and camera return
## exactly as captured; never unpause, never recentre.
static func restore_after_save(captured: Dictionary) -> Dictionary:
	return {
		"paused": bool(captured.get("paused", false)),
		"cam_x": int(captured.get("cam_x", 0)),
		"cam_y": int(captured.get("cam_y", 0)),
		"cam_z": int(captured.get("cam_z", 0)),
		"arrangement": int(captured.get("arrangement", 0)),
	}

## Register row 28.10-loaded-autosave-overwrite: the manual
## save target is the loaded folder itself, autosave copy
## included; no indicator, no redirect to a region folder.
static func manual_save_target(loaded_folder: String) -> Dictionary:
	return {"folder": loaded_folder, "indicator": "none",
		"redirect": "none", "register": "28.10-loaded-autosave-overwrite"}

static func load_list_disambiguation() -> Dictionary:
	return {"by": "folder_name_only",
		"forbidden": ["date", "population", "wealth", "thumbnail"]}

## Extra-file class boundary (interim): foreign files are
## ignored; residual save-system files are corrupting,
## which is why restore is delete-first, never overwrite.
static func classify_extra_file(name: String) -> String:
	var n := name.to_lower()
	if n.ends_with(".tmp") or n.ends_with(".partial") \
			or n.begins_with("world.sav.") or n == "current" \
			or n.begins_with(".staging"):
		return "corrupting_residual"
	return "ignored_foreign"

static func extra_file_table() -> Array:
	return [
		{"class": "dfhack_files", "ruling": "ignored_foreign"},
		{"class": "notes_and_images", "ruling": "ignored_foreign"},
		{"class": "unknown_foreign", "ruling": "ignored_foreign"},
		{"class": "stale_temp_save", "ruling": "corrupting_residual"},
		{"class": "mixed_version_residual", "ruling": "corrupting_residual"},
		{"class": "staging_leftovers", "ruling": "corrupting_residual"},
		{"restore": "delete_first_only",
			"rename_delete": "only_while_game_not_running"},
	]

static func census() -> Array:
	var rows: Array = []
	for b in behaviour_table():
		rows.append({"surface": "moment_" + str(b["kind"]),
			"text": b["text"], "progress": PROGRESS_INDICATION})
	for s in AUTOSAVE_STAGES:
		rows.append({"surface": "autosave_stage", "stage": s})
	for f in FORBIDDEN_SURFACES:
		rows.append({"surface": "forbidden_absent", "name": f})
	for e in extra_file_table():
		rows.append({"surface": "extra_file", "row": e})
	return rows
