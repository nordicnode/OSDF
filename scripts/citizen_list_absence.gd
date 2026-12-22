class_name CitizenListAbsence
extends RefCounted

## Prompt 17.20 sole owner: citizen-list absence forms --
## zero population, empty dead/missing categories and
## unknown fate. Prompt 17.19 owns the host surface and is
## cited, restated none and not edited; neighbours 17.13,
## 17.17 and 17.18 are cited and not re-audited; absence
## records cite the single Prompt 70.38 template and never
## redefine it; subordinate registers 140.23 and 444.20
## are cited by label only. The host is not edited.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Unit list -- the unit list is a menu screen
## which lists creatures on the map, subdivided into four
## separate screens, whose individual counts are visible
## at the top of the screen, all with options for viewing
## the creature, zooming to the creature location, opening
## the manager and removing a job order; the first screen
## is the Citizens screen, which lists your dwarves
## according to their profession; the final list/screen is
## the Dead/Missing list, which reports either Deceased
## or Missing, with the missing status tacked on the
## moment a dwarf goes missing. So classic really does
## carry a visible count per screen, which this owner
## keeps as an explicit zero rather than a blank, lists
## citizens by profession, which is what a category filter
## narrows, and reports only Deceased or Missing on the
## final screen, so an unknown fate is never printed as
## dead and a known death without a corpse invents no
## corpse, grave or zoom target here.
##
## PARTIAL: the exact classic zero-population form, empty
## and filtered-empty category text, zoom and action
## refusal wording, and the unknown-fate versus
## known-dead-without-corpse forms are not staged in
## genuine 0.47.05, so those rows are interim and
## project-chosen, non-classic, behind the 1 open row
## VERIFY-43.23-17-20-absence. The genuine-pinned visible
## per-screen counts, profession-ordered citizens and
## Deceased-or-Missing final screen are kept faithful and
## never silently repaired. Owner not yet wired live into
## the fortress loop; no FULL claim, FULL remains 0.

const PROMPT_OWNER := "17.20"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-43.23-17-20-absence"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.38"
const HOST_CITED := "17.19"
const NEIGHBOURS_CITED: Array[String] = ["17.13", "17.17", "17.18"]
const REGISTERS_CITED: Array[String] = ["140.23", "444.20"]

const CATEGORIES: Array[String] = [
	"citizens", "dead", "missing", "dead_missing",
]
const ABSENCE_FORMS: Array[String] = [
	"zero_population", "empty_category", "filtered_empty",
	"unknown_fate", "known_dead_no_corpse",
]
## Possible rows, printed; every other category by form
## pair prints as impossible, never omitted. Zero
## population is the citizens form, distinct from an
## empty dead or missing category beside living citizens
## and from a category filtered to none while members
## exist. Unknown fate belongs to missing and the
## combined screen, never to citizens or dead, so it can
## never list as dead. Known-dead-without-corpse belongs
## to dead and the combined screen, never to missing, so
## it never lists as merely missing.
const POSSIBLE := {
	"citizens": ["zero_population", "filtered_empty"],
	"dead": [
		"empty_category", "filtered_empty",
		"known_dead_no_corpse",
	],
	"missing": [
		"empty_category", "filtered_empty", "unknown_fate",
	],
	"dead_missing": [
		"empty_category", "filtered_empty", "unknown_fate",
		"known_dead_no_corpse",
	],
}
## Member fates the engine holds. A missing citizen of
## unknown fate is neither dead nor known alive;
## known-dead-without-corpse is a third form.
const FATES: Array[String] = [
	"alive_citizen", "dead", "missing_unknown_fate",
	"known_dead_no_corpse", "not_a_citizen",
]
const FATE_CATEGORY := {
	"alive_citizen": "citizens",
	"dead": "dead",
	"missing_unknown_fate": "missing",
	"known_dead_no_corpse": "dead",
	"not_a_citizen": "none_not_a_citizen",
}

## Hazards printed and ruled, never silently preserved or
## fixed, labelled interim while the verification row is
## open, except the genuine visible per-screen counts.
const HAZARDS := {
	"empty_and_filtered_empty_behaving_identically":
		"repaired_distinct_form_text_and_count_context",
	"unknown_fate_listing_as_dead":
		"repaired_missing_unknown_fate_never_deceased",
	"zero_counts_rendering_blank":
		"faithful_preserved_visible_count_explicit_zero",
	"zoom_empty_category_landing_on_default_target":
		"repaired_zoom_refuses_no_default_citizen_or_tile",
	"placeholder_citizen_filling_empty_category":
		"repaired_no_placeholder_no_default_substitution",
	"known_dead_no_corpse_inventing_corpse_or_grave":
		"repaired_deceased_label_no_corpse_grave_or_zoom",
}

var members: Dictionary = {}


static func _possible(category: String, form: String) -> bool:
	return (POSSIBLE.get(category, []) as Array).has(form)


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	for category in CATEGORIES:
		for form in ABSENCE_FORMS:
			rows += 1
			if _possible(category, form):
				possible += 1
	return {
		"categories": CATEGORIES.size(),
		"absence_forms": ABSENCE_FORMS.size(),
		"rows": rows,
		"possible_rows": possible,
		"impossible_rows": rows - possible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 6,
	}


static func row(category: String, form: String) -> Dictionary:
	if not CATEGORIES.has(category) \
			or not ABSENCE_FORMS.has(form):
		return {}
	var possible := _possible(category, form)
	return {
		"category": category,
		"absence_form": form,
		"possible": possible,
		"subject_surface_class":
			"citizen_list_category" if possible else "impossible",
		"template_absence_form":
			"zero_quantity" if form == "zero_population"
			and possible else (
			"present_but_empty" if form in ["empty_category",
				"filtered_empty"] and possible else (
			"unknown_not_yet_known" if form == "unknown_fate"
			and possible else (
			"absent_corpse_known_dead"
			if form == "known_dead_no_corpse" and possible
			else "impossible"))),
		"empty_list_behaviour":
			"explicit_zero_count_distinct_empty_text_actions_refuse"
			if possible else "impossible",
		"no_target_owner_witness_forms":
			"no_target_no_owner_no_witness_named_in_words"
			if possible else "impossible",
		"missing_entity_reference_form":
			"null_reference_distinct_from_unknown_fate"
			if possible else "impossible",
		"behaviour":
			"refuse_zoom_and_actions_no_default_no_placeholder"
			if possible else "impossible",
		"empty_state_text_and_count_form":
			"count_zero_explicit_never_blank_text_per_form"
			if possible else "impossible",
		"negation_condition_wording":
			"not_dead_not_missing_not_a_citizen_none_recorded_"
			+ "fate_not_known_distinct" if possible
			else "impossible",
		"count_form":
			"zero_explicit" if possible else "impossible",
		"zoom_and_action_refusal":
			"refuses_with_rowed_text_no_default_target"
			if possible else "impossible",
		"default_source":
			"none_no_default_substituted" if possible
			else "impossible",
		"feedback_surface":
			"visible_count_per_screen_deceased_or_missing_only"
			if possible else "impossible",
		"save_load_retire_mode_survival":
			"as_of_saved_moment_unknown_never_hardens_to_dead"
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
	if int(c["rows"]) != 20 or int(c["possible_rows"]) != 12 \
			or int(c["impossible_rows"]) != 8:
		problems.append("census_counts")
	for category in CATEGORIES:
		for form in ABSENCE_FORMS:
			var r := row(category, form)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["count_form"]) == "" \
					or str(r["negation_condition_wording"]) == "":
				problems.append("row_" + category)
				return problems
	if _possible("dead", "unknown_fate") \
			or _possible("missing", "known_dead_no_corpse") \
			or _possible("citizens", "empty_category") \
			or not _possible("citizens", "zero_population"):
		problems.append("absence_forms_distinct")
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"zero_population_explicit_zero_actions_refuse",
			"empty_dead_and_missing_beside_living_citizens",
			"filtered_empty_distinct_from_empty_category",
			"unknown_fate_missing_never_listed_dead",
			"known_dead_no_corpse_no_corpse_grave_or_zoom",
			"null_reference_and_negations_distinct"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"empty_never_collapses_with_filtered_empty",
				"unknown_fate_never_lists_as_dead",
				"zero_count_never_renders_blank",
				"zoom_empty_never_lands_on_a_default_target",
				"no_placeholder_citizen_fills_an_empty_category",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


func add_member(id: String, fate: String,
		profession: String = "") -> Dictionary:
	if id == "" or members.has(id) or not FATES.has(fate):
		return {"standing": "refused_duplicate_empty_or_fate"}
	members[id] = {
		"fate": fate,
		"profession": profession,
		"history": ["recorded:" + fate],
	}
	return {"standing": "recorded", "fate": fate,
		"category": str(FATE_CATEGORY[fate])}


func population() -> int:
	var n := 0
	for id in members:
		if str(members[id]["fate"]) == "alive_citizen":
			n += 1
	return n


func _in_category(id: String, category: String) -> bool:
	var fate := str(members[id]["fate"])
	if category == "dead_missing":
		return fate in ["dead", "missing_unknown_fate",
			"known_dead_no_corpse"]
	return str(FATE_CATEGORY[fate]) == category


func _category_ids(category: String,
		profession_filter: String = "") -> Array:
	var ids: Array = []
	for id in members:
		if _in_category(id, category) and (
				profession_filter == ""
				or str(members[id]["profession"])
				== profession_filter):
			ids.append(id)
	ids.sort()
	return ids


func _any_fate(ids: Array, fate: String) -> bool:
	for id in ids:
		if str(members[id]["fate"]) == fate:
			return true
	return false


## The category surface. Counts print an explicit zero,
## never blank, matching the genuine visible per-screen
## counts. Zero population, an empty category beside
## living citizens and a category filtered to none are
## distinct forms with distinct text even though each
## visible list is empty, and no placeholder citizen or
## default target fills any of them.
func category_view(category: String,
		profession_filter: String = "") -> Dictionary:
	if not CATEGORIES.has(category):
		return {"standing": "rejected_unknown_category"}
	var ids := _category_ids(category, profession_filter)
	var unfiltered := _category_ids(category)
	var form := "present"
	var text := ""
	if ids.is_empty():
		if category == "citizens" and population() == 0 \
				and profession_filter == "":
			form = "zero_population"
			text = "No citizens. Population 0."
		elif profession_filter != "" \
				and not unfiltered.is_empty():
			form = "filtered_empty"
			text = "No %s match the filter. %d recorded." \
				% [category, unfiltered.size()]
		else:
			form = "empty_category"
			text = "No %s recorded." % category
	elif category in ["missing", "dead_missing"] \
			and _any_fate(ids, "missing_unknown_fate"):
		form = "unknown_fate"
	elif category in ["dead", "dead_missing"] \
			and _any_fate(ids, "known_dead_no_corpse"):
		form = "known_dead_no_corpse"
	return {
		"standing": "viewed",
		"category": category,
		"absence_form": form,
		"count": ids.size(),
		"count_form": "zero_explicit" if ids.is_empty()
			else "present_count",
		"count_text": str(ids.size()),
		"unfiltered_count": unfiltered.size(),
		"population": population(),
		"empty_state_text": text,
		"member_ids": ids,
		"placeholder": "none_no_placeholder_citizen",
		"default_target": "none_no_default_citizen_or_tile",
	}


## Zoom, view and job removal against an empty category
## or an absent member refuse with rowed text rather
## than jumping to a default citizen or tile. Unknown
## fate has no known location to zoom to, and
## known-dead-without-corpse has no corpse or grave
## target; neither refusal invents one.
func action(category: String, verb: String,
		id: String = "") -> Dictionary:
	if verb not in ["zoom", "view", "remove_job"]:
		return {"standing": "rejected_unknown_action"}
	var view := category_view(category)
	if str(view.get("standing", "")) != "viewed":
		return view
	if id == "" or not members.has(id) \
			or not _in_category(id, category):
		return {
			"standing": "refused_no_target",
			"absence_form": str(view["absence_form"]),
			"refusal_text":
				"No %s to %s." % [category, verb],
			"default_target": "none_no_default_citizen_or_tile",
		}
	var fate := str(members[id]["fate"])
	if verb == "zoom" and fate == "missing_unknown_fate":
		return {"standing": "refused_fate_not_known",
			"refusal_text": "Fate not known; no location "
				+ "to zoom to.",
			"list_label": "Missing"}
	if verb == "zoom" and fate == "known_dead_no_corpse":
		return {"standing": "refused_no_corpse",
			"refusal_text": "Known dead; no corpse or "
				+ "grave to zoom to.",
			"list_label": "Deceased"}
	return {"standing": "permitted", "verb": verb, "id": id,
		"list_label": list_label(id)}


## The final screen reports Deceased or Missing only,
## genuine. Unknown fate is Missing, never Deceased;
## known-dead-without-corpse is Deceased, never merely
## Missing, and invents no corpse.
func list_label(id: String) -> String:
	if not members.has(id):
		return "none_recorded"
	match str(members[id]["fate"]):
		"dead", "known_dead_no_corpse":
			return "Deceased"
		"missing_unknown_fate":
			return "Missing"
		"alive_citizen":
			return "Citizen"
		_:
			return "not_a_citizen"


## Negation wording separates not dead, not missing, not
## a citizen, none recorded and fate not known; a null
## reference to an unrecorded id is none recorded,
## distinct from a recorded member of unknown fate.
func negation(id: String) -> Dictionary:
	if not members.has(id):
		return {"form": "null_reference",
			"wording": "none_recorded",
			"not_dead": "unknown_none_recorded",
			"not_missing": "unknown_none_recorded"}
	match str(members[id]["fate"]):
		"alive_citizen":
			return {"form": "negated_condition",
				"wording": "not_dead_and_not_missing",
				"not_dead": true, "not_missing": true}
		"missing_unknown_fate":
			return {"form": "unknown_not_yet_known",
				"wording": "fate_not_known",
				"not_dead": "unknown_fate_not_known",
				"not_missing": false}
		"known_dead_no_corpse":
			return {"form": "absent_corpse_known_dead",
				"wording": "dead_no_corpse_not_missing",
				"not_dead": false, "not_missing": true}
		"dead":
			return {"form": "negated_condition",
				"wording": "dead_not_missing",
				"not_dead": false, "not_missing": true}
		_:
			return {"form": "negated_condition",
				"wording": "not_a_citizen",
				"not_dead": "not_a_citizen",
				"not_missing": "not_a_citizen"}


## No default citizen is ever substituted for an empty
## category; the default source is named as none.
func request_default(category: String) -> Dictionary:
	return {"standing": "refused_no_default_substitution",
		"category": category,
		"default_source": "none_no_default_substituted",
		"placeholder": "none_no_placeholder_citizen"}


## Contradicting evidence supersedes the fate form and
## the correction is retained in history, reaching the
## same consumers: unknown fate resolved dead or alive
## stops listing as Missing from that moment, and the
## interim unknown period stays auditable.
func resolve_fate(id: String, new_fate: String) -> Dictionary:
	if not members.has(id) or not FATES.has(new_fate):
		return {"standing": "rejected_unknown_member_or_fate"}
	var old := str(members[id]["fate"])
	members[id]["fate"] = new_fate
	(members[id]["history"] as Array).append(
		"superseded:%s->%s" % [old, new_fate])
	return {"standing": "superseded", "from": old,
		"to": new_fate, "list_label": list_label(id)}


func record(id: String) -> Dictionary:
	if not members.has(id):
		return {}
	return (members[id] as Dictionary).duplicate(true)


func save_state() -> Dictionary:
	return {"members": members.duplicate(true)}


## Reload preserves emptiness, filtering context is the
## caller's, and fate forms as of the saved moment:
## unknown fate never hardens into death and empty
## categories never acquire members on reload.
func load_state(state: Dictionary) -> void:
	members = (state.get("members", {}) as Dictionary) \
		.duplicate(true)
