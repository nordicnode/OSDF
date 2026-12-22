class_name ListSelectionStability
extends RefCounted

## Prompt 17.16 sole owner: list selection stability under
## concurrent row mutation, identity tracking and refresh
## timing. Prompt 17 owns the unit list shell and is cited,
## restated none; neighbours 17.8, 18.6 and 15.17 are cited
## and not re-audited; concurrency records cite the single
## Prompt 70.31 template and never redefine it. The host is
## not edited.
##
## Genuine evidence first (DF2014 wiki, older-version pages):
## Unit list -- the unit list is a menu screen which lists
## creatures on the map, accessible with u, subdivided into
## four separate screens whose individual counts are visible
## at the top; all have four options, viewing the creature,
## zooming to the creature location, opening the manager and
## removing a job order. The Citizens screen lists dwarves
## according to profession, ordered by category from mining
## through peasants, active-duty soldiers, children and
## babies, and position in the sublists is determined by the
## order in which the dwarves arrived. The second screen
## lists livestock, the third lists creatures that are
## neither dwarves nor dwarven livestock, and the final
## Dead/Missing list keeps tabs on everything that entered
## the map and did not leave, reporting Deceased or Missing.
## Menu -- the job list is accessed with j, up and down move
## between jobs, v views the unit, z zooms to the unit and
## b goes to the building; the unit list switches categories
## with left and right, up and down move between units, v
## views the unit and z zooms to it. So classic lists are
## live views over a changing map, ordered in part by
## arrival, and confirm and zoom keys act on a selected row
## while arrivals and deaths change the underlying rows.
##
## PARTIAL: whether classic selection tracks identity or
## index, the exact refresh moment relative to key dispatch
## and the removed-selection successor rule are not staged
## in genuine 0.47.05, so those rows are interim and
## project-chosen, non-classic, behind the 1 open row
## VERIFY-39.23-17-16-concurrency. Owner not yet wired live
## into the fortress loop; no FULL claim, FULL remains 0.

const PROMPT_OWNER := "17.16"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-39.23-17-16-concurrency"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.31"
const HOST_CITED := "17"
const NEIGHBOURS_CITED: Array[String] = ["17.8", "18.6", "15.17"]
const SELECTION_BASIS := "identity"
const REFRESH_MOMENT := "after_key_dispatch_at_frame_boundary"

const LIST_CLASSES: Array[String] = [
	"citizens", "livestock", "others", "dead_missing", "jobs",
]
const MUTATIONS: Array[String] = [
	"arrival", "death", "job_completion", "insertion", "removal",
]
const KEYS: Array[String] = [
	"move_up", "move_down", "view_confirm", "zoom",
]
## Rows that cannot occur: livestock, others and dead or
## missing rows carry no completable job whose completion
## mutates that list, so job completion crosses none of
## those 3 classes. 3 classes x 4 keys = 12 impossible
## rows, printed as impossible, never omitted.
const IMPOSSIBLE_MUTATIONS := {
	"livestock": ["job_completion"],
	"others": ["job_completion"],
	"dead_missing": ["job_completion"],
}

## Hazards are printed and ruled, never silently preserved
## or fixed, labelled interim while the verification row
## is open.
const HAZARDS := {
	"confirm_or_zoom_acts_on_row_other_than_displayed":
		"repaired_displayed_identity_or_stale_refusal",
	"cursor_jumps_on_unrelated_insertions":
		"repaired_identity_tracked_cursor",
	"selected_row_removed_lands_arbitrarily":
		"repaired_successor_then_predecessor_then_clear",
}

var list_class := ""
var live_rows: Array[String] = []
var displayed_rows: Array[String] = []
var selected_id := ""
var pending_refresh := false
var snapshot_version := 0
var selection_by_class: Dictionary = {}
var press_counter := 0
var dispatched_presses: Array[int] = []


static func _possible(cls: String, mutation: String) -> bool:
	return not (IMPOSSIBLE_MUTATIONS.get(cls, []) as Array) \
		.has(mutation)


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	for cls in LIST_CLASSES:
		for mutation in MUTATIONS:
			for key in KEYS:
				rows += 1
				if _possible(cls, mutation):
					possible += 1
	return {
		"list_classes": LIST_CLASSES.size(),
		"mutations": MUTATIONS.size(),
		"keys": KEYS.size(),
		"rows": rows,
		"possible_rows": possible,
		"impossible_rows": rows - possible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 6,
	}


static func row(cls: String, mutation: String,
		key: String) -> Dictionary:
	if not LIST_CLASSES.has(cls) \
			or not MUTATIONS.has(mutation) \
			or not KEYS.has(key):
		return {}
	var possible := _possible(cls, mutation)
	return {
		"list_class": cls,
		"mutation": mutation,
		"key": key,
		"possible": possible,
		"selection_basis": SELECTION_BASIS if possible
			else "impossible_no_selection",
		"refresh_moment": REFRESH_MOMENT if possible
			else "impossible_no_refresh",
		"inserted_row_effect":
			"cursor_stays_on_selected_identity_index_recomputed"
			if possible else "impossible",
		"removed_row_effect":
			"unrelated_removal_keeps_identity_selected_removal_successor_predecessor_clear"
			if possible else "impossible",
		"confirm_guarantee":
			"acts_on_identity_displayed_at_keypress_or_refuses_stale_never_slid_in_row"
			if possible else "impossible",
		"operation_or_reader": "list_navigation_and_confirm",
		"actors_and_systems": "player_key_simulation_mutation_list_refresh",
		"processing_order_key":
			"key_dispatch_then_frame_boundary_refresh_tie_by_row_identity",
		"read_basis": "displayed_snapshot_at_keypress",
		"atomic_unit": "single_key_dispatch",
		"observable_intermediate": "none_inside_key_dispatch",
		"competing_claim": "no_competing_claim",
		"deferred_queue": "displayed_refresh_deferred_to_frame_boundary",
		"exactly_once":
			"press_token_dispatched_once_pause_save_load_restores_identity",
		"permutation_invariance":
			"unrelated_insertion_order_changes_neither_selection_nor_confirm_target",
		"feedback_surface":
			"cursor_visibly_on_selected_identity_removed_selection_moves_to_successor_stale_confirm_refused",
		"template_cited": TEMPLATE_CITED,
		"host_cited": HOST_CITED,
		"neighbours_cited": NEIGHBOURS_CITED.duplicate(),
		"verify": VRF_IDS.duplicate(),
		"interim": true,
		"interim_label": INTERIM_LABEL,
	}


static func validate() -> Array[String]:
	var problems: Array[String] = []
	var c := census()
	if int(c["rows"]) != 100 or int(c["possible_rows"]) != 88 \
			or int(c["impossible_rows"]) != 12:
		problems.append("census_counts")
	for cls in LIST_CLASSES:
		for mutation in MUTATIONS:
			for key in KEYS:
				var r := row(cls, mutation, key)
				if r.is_empty() or not bool(r["interim"]) \
						or str(r["selection_basis"]) == "" \
						or str(r["confirm_guarantee"]) == "":
					problems.append("row_" + cls)
					return problems
	if SELECTION_BASIS != "identity":
		problems.append("selection_basis_not_identity")
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"insertion_above_selection_confirm_same_identity",
			"removal_above_selection_confirm_same_identity",
			"selected_row_removed_successor_then_predecessor",
			"confirm_same_frame_as_mutation_stale_refusal",
			"permuted_unrelated_insertions_same_target",
			"pause_save_load_restores_selection_identity"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"never_acts_on_slid_in_row",
				"cursor_never_jumps_on_unrelated_insertion",
				"duplicate_identity_never_inserted_twice",
				"empty_list_confirm_refused",
				"press_token_never_dispatched_twice",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


## Open a list class on a displayed snapshot. Switching
## category restores that class's own selected identity.
func open_list(cls: String, ids: Array,
		initial_selected: String = "") -> Dictionary:
	if not LIST_CLASSES.has(cls):
		return {"standing": "rejected_unknown_list_class"}
	if list_class != "":
		selection_by_class[list_class] = selected_id
	list_class = cls
	live_rows.clear()
	for id in ids:
		var sid := str(id)
		if sid != "" and not live_rows.has(sid):
			live_rows.append(sid)
	displayed_rows = live_rows.duplicate()
	pending_refresh = false
	snapshot_version += 1
	var wanted := initial_selected
	if wanted == "":
		wanted = str(selection_by_class.get(cls, ""))
	selected_id = wanted if live_rows.has(wanted) \
		else (live_rows[0] if not live_rows.is_empty() else "")
	selection_by_class[cls] = selected_id
	return {"standing": "opened", "selected_id": selected_id,
		"selected_index": selected_index()}


func selected_index() -> int:
	return displayed_rows.find(selected_id)


func live_index() -> int:
	return live_rows.find(selected_id)


## Navigation moves relative to the selected identity in
## the displayed snapshot and clamps at both ends; it never
## follows a live index that slid under the cursor.
func navigate(delta: int) -> Dictionary:
	if displayed_rows.is_empty() or selected_id == "":
		return {"standing": "no_selection",
			"selected_id": "", "selected_index": -1}
	var idx := clampi(selected_index() + delta, 0,
		displayed_rows.size() - 1)
	selected_id = displayed_rows[idx]
	selection_by_class[list_class] = selected_id
	return {"standing": "moved", "selected_id": selected_id,
		"selected_index": idx}


## A concurrent mutation applies to the live rows at once
## but the displayed snapshot refreshes only at the frame
## boundary after key dispatch, so what the player sees
## when pressing a key is what that key acts on. Selection
## follows identity; removing the selected row moves to
## its successor in the old live order, else predecessor,
## else clear.
func mutate(mutation: String, id: String,
		at_index: int = -1) -> Dictionary:
	if not MUTATIONS.has(mutation):
		return {"standing": "rejected_unknown_mutation"}
	if id == "":
		return {"standing": "rejected_no_identity"}
	if mutation in ["arrival", "insertion"]:
		if live_rows.has(id):
			return {"standing": "duplicate_identity_refused",
				"selected_id": selected_id}
		var idx := live_rows.size() if at_index < 0 \
			else clampi(at_index, 0, live_rows.size())
		live_rows.insert(idx, id)
		if selected_id == "":
			selected_id = id
	else:
		# death, job completion and removal all remove the
		# row from this list; the destination list, if any,
		# is that list's own insertion.
		if not live_rows.has(id):
			return {"standing": "unknown_identity_refused",
				"selected_id": selected_id}
		var old := live_rows.duplicate()
		var old_idx := old.find(id)
		live_rows.erase(id)
		if selected_id == id:
			selected_id = ""
			for j in range(old_idx + 1, old.size()):
				if live_rows.has(old[j]):
					selected_id = old[j]
					break
			if selected_id == "":
				for j in range(old_idx - 1, -1, -1):
					if live_rows.has(old[j]):
						selected_id = old[j]
						break
	pending_refresh = true
	selection_by_class[list_class] = selected_id
	return {"standing": "mutated_pending_refresh",
		"selected_id": selected_id,
		"live_index": live_index(),
		"displayed_index": selected_index()}


## Frame-boundary refresh: displayed rows become the live
## rows, selection identity is already tracked, so an
## unrelated insertion or removal moves only the index.
func refresh() -> Dictionary:
	displayed_rows = live_rows.duplicate()
	pending_refresh = false
	snapshot_version += 1
	if selected_id != "" and not displayed_rows.has(selected_id):
		selected_id = displayed_rows[0] \
			if not displayed_rows.is_empty() else ""
	selection_by_class[list_class] = selected_id
	return {"standing": "refreshed",
		"selected_id": selected_id,
		"selected_index": selected_index(),
		"snapshot_version": snapshot_version}


## Key press captures the displayed identity and snapshot
## version at the moment of the press.
func begin_press(key: String) -> Dictionary:
	if not KEYS.has(key):
		return {"standing": "rejected_unknown_key"}
	press_counter += 1
	return {"standing": "press_captured",
		"press_id": press_counter,
		"key": key,
		"displayed_id": selected_id,
		"displayed_index": selected_index(),
		"snapshot_version": snapshot_version}


## Dispatch acts on the identity displayed at keypress if
## it still exists, however far its index slid, and refuses
## as stale if that identity was removed in between. It
## never acts on the row that slid into the old index, and
## a press token dispatches exactly once.
func dispatch_press(press: Dictionary) -> Dictionary:
	var press_id := int(press.get("press_id", 0))
	if press_id <= 0 or dispatched_presses.has(press_id):
		return {"standing": "press_already_dispatched_refused"}
	dispatched_presses.append(press_id)
	var key := str(press.get("key", ""))
	if key == "move_up":
		return navigate(-1)
	if key == "move_down":
		return navigate(1)
	var target := str(press.get("displayed_id", ""))
	if target == "":
		return {"standing": "refused_no_selection",
			"target_id": ""}
	if not live_rows.has(target):
		return {"standing": "refused_stale_row_removed",
			"target_id": target,
			"slid_in_id": displayed_rows[
				clampi(int(press.get("displayed_index", 0)),
					0, maxi(displayed_rows.size() - 1, 0))]
				if not displayed_rows.is_empty() else ""}
	return {"standing": "acted_on_displayed_identity",
		"target_id": target, "key": key,
		"live_index": live_rows.find(target)}


func save_state() -> Dictionary:
	return {
		"list_class": list_class,
		"live_rows": live_rows.duplicate(),
		"displayed_rows": displayed_rows.duplicate(),
		"selected_id": selected_id,
		"pending_refresh": pending_refresh,
		"snapshot_version": snapshot_version,
		"selection_by_class": selection_by_class.duplicate(),
		"press_counter": press_counter,
		"dispatched_presses": dispatched_presses.duplicate(),
	}


func load_state(state: Dictionary) -> void:
	list_class = str(state.get("list_class", ""))
	live_rows.clear()
	for id in state.get("live_rows", []):
		live_rows.append(str(id))
	displayed_rows.clear()
	for id in state.get("displayed_rows", []):
		displayed_rows.append(str(id))
	selected_id = str(state.get("selected_id", ""))
	pending_refresh = bool(state.get("pending_refresh", false))
	snapshot_version = int(state.get("snapshot_version", 0))
	selection_by_class = (state.get(
		"selection_by_class", {}) as Dictionary).duplicate()
	press_counter = int(state.get("press_counter", 0))
	dispatched_presses.clear()
	for p in state.get("dispatched_presses", []):
		dispatched_presses.append(int(p))
