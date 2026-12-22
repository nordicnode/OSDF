class_name UnitListMechanicsCeiling
extends RefCounted

## Prompt 17.17 sole owner: unit-list mechanics ceiling --
## sort, group subtotals, labels and count changes as
## inference channels. Prompt 17.5 owns who is listed and is
## cited, restated none and not edited; neighbours 17.9 and
## 13.23 are cited and not re-audited; knowledge records cite
## the single Prompt 70.34 template and never redefine it;
## subordinate registers 140.20 and 444.17 are cited by label
## only. The host is not edited.
##
## Genuine evidence first (DF2014 wiki, older-version page):
## Unit list -- the unit list lists creatures on the map,
## accessible with u, subdivided into four separate screens
## whose individual counts are visible at the top, all with
## viewing, zooming, manager and removing a job order. The
## Citizens screen lists dwarves according to profession,
## ordered by category mining, carpentry, stoneworking,
## rangers, metalsmiths, jewelers, craftsdwarves, fishery
## workers, farmers, peasants, active-duty soldiers,
## children and finally babies; administrators appear in
## purple where they would normally appear, position in the
## sublists is determined by the order in which the dwarves
## arrived, and a flashing name means legendary skill. The
## Dead/Missing list keeps tabs on everything that entered
## the map and did not leave, reporting Deceased or Missing;
## the missing status is tacked on the moment a dwarf goes
## missing, not a week later as with the announcement,
## making it extremely useful for checking for vampires.
## So classic mechanics really are inference channels: the
## counts, ordering and labels are visible arithmetic over
## the roster, and the Missing label is a proven faithful
## leak that reveals a disappearance before its announcement.
##
## PARTIAL: the classic ceiling for the other mechanics --
## whether a hidden arrival, an undiscovered death or an
## unobserved profession change moves a count, a subtotal, a
## sort position or a label before discovery -- is not staged
## in genuine 0.47.05, so those rows are interim and
## project-chosen, non-classic, behind the 1 open row
## VERIFY-40.27-17-17-knowledge. The one genuine-pinned leak,
## Missing appearing at the moment of disappearance, is kept
## as a faithful leak with its inference bound printed, never
## silently repaired and never widened. Owner not yet wired
## live into the fortress loop; no FULL claim, FULL remains 0.

const PROMPT_OWNER := "17.17"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-40.27-17-17-knowledge"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.34"
const HOST_CITED := "17.5"
const NEIGHBOURS_CITED: Array[String] = ["17.9", "13.23"]
const REGISTERS_CITED: Array[String] = ["140.20", "444.17"]

## Genuine citizen category order, then arrival order inside
## each category. Believed profession carries the category.
const CATEGORY_ORDER: Array[String] = [
	"mining", "carpentry", "stoneworking", "rangers",
	"metalsmiths", "jewelers", "craftsdwarves", "fishery",
	"farmers", "peasants", "soldiers", "children", "babies",
]

const MECHANICS: Array[String] = [
	"sort_key", "group_subtotal", "profession_label",
	"total_count", "zoom",
]
const HIDDEN_CHANGES: Array[String] = [
	"arrival", "death", "profession_change",
	"hidden_presence", "disappearance",
]
## Impossible rows, printed as impossible, never omitted: a
## profession change alone moves no total count and changes
## no zoom entitlement, and a hidden presence has no entitled
## row whose profession label could change.
const IMPOSSIBLE := {
	"total_count": ["profession_change"],
	"zoom": ["profession_change"],
	"profession_label": ["hidden_presence"],
}

## Hazards printed and ruled, never silently preserved or
## fixed, labelled interim while the verification row is open.
const HAZARDS := {
	"mechanic_betrays_hidden_change_beyond_bound":
		"repaired_computed_from_entitled_set_only",
	"missing_label_at_disappearance_moment":
		"faithful_leak_bounded_identity_and_missing_moment_only",
	"stale_labels_never_corrected":
		"repaired_correction_channel_on_discovery",
	"missing_collapses_into_dead_without_evidence":
		"repaired_distinct_missing_and_deceased_belief_forms",
}

var units: Dictionary = {}
var tick := 0


static func _possible(mechanic: String, change: String) -> bool:
	return not (IMPOSSIBLE.get(mechanic, []) as Array) \
		.has(change)


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	for mechanic in MECHANICS:
		for change in HIDDEN_CHANGES:
			rows += 1
			if _possible(mechanic, change):
				possible += 1
	return {
		"mechanics": MECHANICS.size(),
		"hidden_changes": HIDDEN_CHANGES.size(),
		"rows": rows,
		"possible_rows": possible,
		"impossible_rows": rows - possible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 6,
	}


static func row(mechanic: String, change: String) -> Dictionary:
	if not MECHANICS.has(mechanic) \
			or not HIDDEN_CHANGES.has(change):
		return {}
	var possible := _possible(mechanic, change)
	# The single genuine-pinned faithful leak: disappearance
	# moves the Missing label and the screen counts at the
	# moment it happens. Every other row is closed: the
	# mechanic is computed from the entitled set and does not
	# move until the change is learned.
	var leak := possible and change == "disappearance" \
		and mechanic in ["profession_label", "total_count",
			"group_subtotal", "sort_key"]
	return {
		"mechanic": mechanic,
		"hidden_change": change,
		"possible": possible,
		"subject_fact_and_host":
			"unit_list_mechanic_over_roster_fact_host_17_5"
			if possible else "impossible",
		"knower_set": "player_fortress",
		"per_knower_state":
			"believed_true_or_stale_as_of_until_discovery"
			if possible else "impossible",
		"learning_channel":
			"discovery_announcement_or_witness_report"
			if possible else "impossible",
		"display_ceiling":
			"entitled_knowledge_set_only_never_live_truth"
			if possible else "impossible",
		"leakage_verdict":
			"faithful_leak" if leak else
			("closed" if possible else "impossible"),
		"inference_bound":
			"identity_and_missing_moment_only_no_cause_fate_or_location"
			if leak else
			("no_inference_permitted" if possible
				else "impossible"),
		"propagation_rule": "no_propagation",
		"persistence_decay_forgetting":
			"belief_persists_until_correction_no_decay_no_forgetting"
			if possible else "impossible",
		"correction_channel":
			"discovery_corrects_believed_value_and_clears_stale"
			if possible else "impossible",
		"stale_false_belief_action":
			"act_on_believed_value_until_corrected_zoom_refused_for_missing_or_dead"
			if possible else "impossible",
		"missing_versus_dead_form":
			"missing_and_deceased_distinct_belief_forms_until_evidence_resolves"
			if possible else "impossible",
		"count_change_moment":
			"at_disappearance_moment_faithful_leak" if leak
			else ("at_discovery_moment_only" if possible
				else "impossible"),
		"feedback_surface":
			"mechanic_shows_believed_value_and_moves_only_as_rowed"
			if possible else "impossible",
		"save_load_mode_transfer":
			"truth_belief_and_stale_as_of_preserved_exactly"
			if possible else "impossible",
		"template_cited": TEMPLATE_CITED,
		"host_cited": HOST_CITED,
		"neighbours_cited": NEIGHBOURS_CITED.duplicate(),
		"registers_cited": REGISTERS_CITED.duplicate(),
		"verify": VRF_IDS.duplicate(),
		"interim": true,
		"interim_label": INTERIM_LABEL,
	}


static func validate() -> Array[String]:
	var problems: Array[String] = []
	var c := census()
	if int(c["rows"]) != 25 or int(c["possible_rows"]) != 22 \
			or int(c["impossible_rows"]) != 3:
		problems.append("census_counts")
	for mechanic in MECHANICS:
		for change in HIDDEN_CHANGES:
			var r := row(mechanic, change)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["leakage_verdict"]) == "" \
					or str(r["inference_bound"]) == "":
				problems.append("row_" + mechanic)
				return problems
	if str(row("total_count", "disappearance")[
			"leakage_verdict"]) != "faithful_leak":
		problems.append("missing_leak_unrowed")
	if str(row("total_count", "death")[
			"leakage_verdict"]) != "closed":
		problems.append("death_count_not_closed")
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"hidden_arrival_moves_no_mechanic_until_learned",
			"undiscovered_death_stale_present_then_deceased",
			"profession_change_stale_label_then_corrected",
			"hidden_presence_search_neither_confirms_nor_denies",
			"disappearance_missing_leak_bounded_no_zoom",
			"permuted_hidden_changes_identical_mechanics"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"no_mechanic_computed_from_live_truth",
				"missing_never_collapses_into_dead",
				"stale_label_always_has_correction_channel",
				"search_never_confirms_hidden_unit",
				"zoom_never_back_door_to_withheld_subject",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


## Register a unit in truth. known=true seeds the entitled
## belief from truth; known=false is a hidden presence or an
## unlearned arrival: truth exists, belief does not.
func add_unit(id: String, profession: String,
		arrival_seq: int, known: bool) -> Dictionary:
	if id == "" or units.has(id):
		return {"standing": "refused_duplicate_or_empty"}
	if not CATEGORY_ORDER.has(profession):
		return {"standing": "refused_unknown_profession"}
	units[id] = {
		"true_profession": profession,
		"true_status": "present",
		"arrival_seq": arrival_seq,
		"known": known,
		"believed_profession": profession if known else "",
		"believed_status": "present" if known else "",
		"stale_as_of": -1,
	}
	return {"standing": "added", "known": known}


## A hidden change mutates truth only. No mechanic moves,
## except disappearance, whose Missing label is the proven
## faithful leak: belief flips to missing at once, bounded to
## identity and missing moment, with no cause, fate or
## location disclosed and zoom refused.
func hidden_change(change: String, id: String,
		value: String = "") -> Dictionary:
	if not HIDDEN_CHANGES.has(change):
		return {"standing": "rejected_unknown_change"}
	if not units.has(id):
		return {"standing": "rejected_unknown_unit"}
	tick += 1
	var u: Dictionary = units[id]
	match change:
		"arrival", "hidden_presence":
			u["true_status"] = "present"
		"death":
			u["true_status"] = "dead"
		"profession_change":
			if not CATEGORY_ORDER.has(value):
				return {"standing":
					"rejected_unknown_profession"}
			u["true_profession"] = value
		"disappearance":
			u["true_status"] = "missing"
			if bool(u["known"]):
				u["believed_status"] = "missing"
	units[id] = u
	if bool(u["known"]) and change != "disappearance" \
			and (str(u["believed_status"]) != str(u["true_status"])
				or str(u["believed_profession"])
					!= str(u["true_profession"])):
		u["stale_as_of"] = tick
		units[id] = u
	return {"standing": "truth_changed_belief_held",
		"tick": tick,
		"stale_as_of": int(u["stale_as_of"])}


## Discovery is the correction channel: belief becomes truth,
## stale clears, and only then do sort, subtotals, labels and
## counts move.
func learn(id: String) -> Dictionary:
	if not units.has(id):
		return {"standing": "rejected_unknown_unit"}
	var u: Dictionary = units[id]
	u["known"] = true
	u["believed_profession"] = u["true_profession"]
	u["believed_status"] = u["true_status"]
	u["stale_as_of"] = -1
	units[id] = u
	return {"standing": "learned", "id": id,
		"believed_status": str(u["believed_status"])}


## Every mechanic in 1 snapshot, computed from the entitled
## set only: citizens sorted by believed category then
## arrival, group subtotals by believed profession, labels,
## screen total counts, and zoom entitlement per row.
func mechanics() -> Dictionary:
	var citizens: Array[String] = []
	var dead_missing: Array[String] = []
	var labels := {}
	var subtotals := {}
	var zoom := {}
	for id in units:
		var u: Dictionary = units[id]
		if not bool(u["known"]):
			continue
		var status := str(u["believed_status"])
		labels[id] = str(u["believed_profession"]) \
			if status == "present" else \
			("Missing" if status == "missing" else "Deceased")
		zoom[id] = status == "present"
		if status == "present":
			citizens.append(id)
			var prof := str(u["believed_profession"])
			subtotals[prof] = int(subtotals.get(prof, 0)) + 1
		else:
			dead_missing.append(id)
	citizens.sort_custom(func(a: String, b: String) -> bool:
		var ua: Dictionary = units[a]
		var ub: Dictionary = units[b]
		var ca := CATEGORY_ORDER.find(
			str(ua["believed_profession"]))
		var cb := CATEGORY_ORDER.find(
			str(ub["believed_profession"]))
		if ca != cb:
			return ca < cb
		return int(ua["arrival_seq"]) < int(ub["arrival_seq"]))
	dead_missing.sort()
	return {
		"citizens_sorted": citizens,
		"dead_missing_sorted": dead_missing,
		"group_subtotals": subtotals,
		"labels": labels,
		"citizens_count": citizens.size(),
		"dead_missing_count": dead_missing.size(),
		"zoom_entitled": zoom,
	}


## Filtering and searching run over the entitled set only, so
## a hidden unit and a nonexistent unit answer identically:
## neither confirm nor deny.
func search(query: String) -> Array[String]:
	var hits: Array[String] = []
	for id in units:
		var u: Dictionary = units[id]
		if bool(u["known"]) and id.contains(query):
			hits.append(id)
	hits.sort()
	return hits


## Zoom follows the same ceiling as the row that offered it.
## A withheld, missing or dead subject is refused with the
## same generic standing, so zoom is never a back door.
func zoom(id: String) -> Dictionary:
	var m := mechanics()
	if bool((m["zoom_entitled"] as Dictionary).get(id, false)):
		return {"standing": "zoom_entitled", "id": id}
	return {"standing": "zoom_refused_no_entitlement"}


func belief(id: String) -> Dictionary:
	if not units.has(id):
		return {}
	var u: Dictionary = units[id]
	return {
		"known": bool(u["known"]),
		"believed_profession": str(u["believed_profession"]),
		"believed_status": str(u["believed_status"]),
		"stale_as_of": int(u["stale_as_of"]),
	}


func save_state() -> Dictionary:
	return {"units": units.duplicate(true), "tick": tick}


func load_state(state: Dictionary) -> void:
	units = (state.get("units", {}) as Dictionary) \
		.duplicate(true)
	tick = int(state.get("tick", 0))
