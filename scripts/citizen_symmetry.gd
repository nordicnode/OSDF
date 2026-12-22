class_name CitizenSymmetry
extends RefCounted

## Prompt 17.21 sole owner: citizen symmetry forms --
## kin-role reciprocity, arrival/departure asymmetry and
## perspective-flipped status. Prompt 17.20 owns the host
## surface and is cited, restated none and not edited;
## neighbours 17.18 and 17.19 are cited and not
## re-audited; symmetry records cite the single Prompt
## 70.39 template and never redefine it; subordinate
## registers 140.24 and 444.21 are cited by label only.
## The host is not edited.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Relationship -- dwarves have relationships
## seen in detail on the relationships screen, familial
## dwarves do not have to be in your fortress, married
## dwarves are spouses of one another, children are
## described by sex and birth order as eldest son,
## second eldest son, eldest daughter and so on, known
## parents appear as Parent, siblings are described as
## older brother, younger brother, older sister and
## younger sister with half- forms when they share only
## one parent, and uncles, aunts, nieces, nephews and
## cousins are listed. So classic kin rendering is
## directional: a parent sees a child by birth order, a
## child sees a Parent, an older sibling is a younger
## sibling read from the other side, and only spouse
## (and cousin) render the same role on both sides.
## Immigration -- people from another site of your home
## civilization moving into your fortress arrive in
## groups once per season, a notification is received
## upon arrival, and the group spawns at the edge of the
## map and marches to the nearest meeting hall.
## Emigration -- exile happens when you order a dwarf to
## leave, to a holding if you have one or otherwise into
## the wilderness, nobles can never be expelled, the
## immediate family will willingly follow them into
## exile, dwarves sent into exile can never return in
## subsequent migrant waves but may come back if workers
## are requested from the same holding, and dwarves sent
## to the wild are supposed to never return. Arrival and
## departure are therefore not one form run backwards.
## Legends historical figures carry birth and death
## year, a world perspective distinct from the fortress
## Dead/Missing listing, so a status known in one
## perspective is not silently rewritten in the other.
##
## PARTIAL: the exact classic back-reference and
## obligation forms per kin pair, arrival and departure
## claim and property fates, return-interval changes and
## fortress-versus-world status transition rules are not
## staged in genuine 0.47.05, so those rows are interim
## and project-chosen, non-classic, behind the 1 open row
## VERIFY-44.23-17-21-symmetry. The genuine-pinned
## directional kin labels, spouse symmetry, seasonal
## group arrival with notification, expulsion with
## family following and no migrant-wave return, and
## legends birth/death year are kept faithful and never
## silently repaired. Owner not yet wired live into the
## fortress loop; no FULL claim, FULL remains 0.

const PROMPT_OWNER := "17.21"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-44.23-17-21-symmetry"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.39"
const HOST_CITED := "17.20"
const NEIGHBOURS_CITED: Array[String] = ["17.18", "17.19"]
const REGISTERS_CITED: Array[String] = ["140.24", "444.21"]

const SURFACES: Array[String] = [
	"kin_role_pair", "migrant_arrival_departure",
	"dead_missing_status_perspective",
]
const DIRECTION_FORMS: Array[String] = [
	"asymmetric_reciprocal", "one_way", "arrival_form",
	"departure_form", "perspective_flipped_status",
]
## Possible rows, printed; every other surface by form
## pair prints as impossible, never omitted. Kin pairs
## are asymmetric reciprocals (spouse and cousin are the
## genuine symmetric exceptions inside that row, never a
## licence to render parent as parent on both sides).
## Arrival, departure and the one-way exile bar are
## distinct migrant forms. Status is perspective-flipped
## and death itself is one-way, never an exact undo.
const POSSIBLE := {
	"kin_role_pair": ["asymmetric_reciprocal"],
	"migrant_arrival_departure": [
		"one_way", "arrival_form", "departure_form",
	],
	"dead_missing_status_perspective": [
		"one_way", "perspective_flipped_status",
	],
}
## Kin role of the other party as rendered from each
## side. The forward label is what the first party's
## relationships screen calls the second; the reverse
## label is what the second party's screen calls the
## first. They differ for every asymmetric pair.
const KIN_FORWARD := {
	"parent_of": "child",
	"child_of": "parent",
	"grandparent_of": "grandchild",
	"grandchild_of": "grandparent",
	"older_sibling_of": "younger_sibling",
	"younger_sibling_of": "older_sibling",
	"aunt_uncle_of": "niece_nephew",
	"niece_nephew_of": "aunt_uncle",
	"spouse_of": "spouse",
	"cousin_of": "cousin",
}
const KIN_REVERSE := {
	"parent_of": "parent",
	"child_of": "child",
	"grandparent_of": "grandparent",
	"grandchild_of": "grandchild",
	"older_sibling_of": "older_sibling",
	"younger_sibling_of": "younger_sibling",
	"aunt_uncle_of": "aunt_uncle",
	"niece_nephew_of": "niece_nephew",
	"spouse_of": "spouse",
	"cousin_of": "cousin",
}
const SYMMETRIC_KIN: Array[String] = ["spouse_of", "cousin_of"]
const FORTRESS_STATUSES: Array[String] = [
	"citizen", "missing", "deceased", "departed",
]
const WORLD_STATUSES: Array[String] = [
	"alive_elsewhere", "alive_in_fortress", "dead",
	"unknown_to_world",
]

## Hazards printed and ruled, never silently preserved or
## fixed, labelled interim while the verification row is
## open, except the genuine directional labels, spouse
## symmetry and exile return bar.
const HAZARDS := {
	"kin_roles_rendering_symmetrically_both_sides":
		"repaired_asymmetric_labels_spouse_cousin_only_symmetric",
	"arrival_and_departure_sharing_one_form":
		"repaired_distinct_announcement_transition_and_fates",
	"status_flip_one_perspective_rewriting_other":
		"repaired_perspectives_independent_explicit_sync_only",
	"one_way_link_rendered_as_mutual":
		"repaired_one_way_named_no_back_reference_invented",
	"returning_citizen_as_fresh_arrival_lossy_round_trip":
		"repaired_identity_history_and_interval_change_retained",
	"non_flippable_death_assumed_reversible":
		"faithful_preserved_death_one_way_no_exact_undo",
}

var kin_links: Array = []
var citizens: Dictionary = {}


static func _possible(surface: String, form: String) -> bool:
	return (POSSIBLE.get(surface, []) as Array).has(form)


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	for surface in SURFACES:
		for form in DIRECTION_FORMS:
			rows += 1
			if _possible(surface, form):
				possible += 1
	return {
		"surfaces": SURFACES.size(),
		"direction_forms": DIRECTION_FORMS.size(),
		"rows": rows,
		"possible_rows": possible,
		"impossible_rows": rows - possible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 6,
	}


static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not DIRECTION_FORMS.has(form):
		return {}
	var possible := _possible(surface, form)
	return {
		"surface": surface,
		"direction_form": form,
		"possible": possible,
		"subject_surface_class":
			surface if possible else "impossible",
		"template_direction_form":
			"reciprocal_two_way_asymmetric" if form
			== "asymmetric_reciprocal" and possible else (
			"one_way" if form == "one_way" and possible else (
			"asymmetric_visibility_access_arrival"
			if form == "arrival_form" and possible else (
			"asymmetric_visibility_access_departure"
			if form == "departure_form" and possible else (
			"sign_orientation_perspective_flip"
			if form == "perspective_flipped_status"
			and possible else "impossible")))),
		"parties_or_sides":
			"both_parties_named_or_explicit_absence"
			if possible else "impossible",
		"forward_rule_and_effect":
			"forward_label_announcement_transition_per_side"
			if possible else "impossible",
		"reverse_rule_and_effect":
			"reverse_label_or_rowed_refusal_never_exact_undo"
			if possible else "impossible",
		"back_reference_per_side":
			"kin_both_sides_migrant_status_named_in_words"
			if possible else "impossible",
		"reciprocal_obligation":
			"per_direction_named_or_no_obligation_in_words"
			if possible else "impossible",
		"rendering_per_side":
			"each_side_own_label_spouse_cousin_only_symmetric"
			if possible else "impossible",
		"mirrored_rotated_sign_convention":
			"perspective_sign_rowed_never_assumed"
			if possible else "impossible",
		"feedback_surface":
			"relationships_screen_arrival_notice_list_perspective"
			if possible else "impossible",
		"save_load_retire_mode_survival":
			"as_of_saved_moment_never_symmetrised"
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
	if int(c["rows"]) != 15 or int(c["possible_rows"]) != 6 \
			or int(c["impossible_rows"]) != 9:
		problems.append("census_counts")
	for surface in SURFACES:
		for form in DIRECTION_FORMS:
			var r := row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["forward_rule_and_effect"]) == "" \
					or str(r["reverse_rule_and_effect"]) == "":
				problems.append("row_" + surface)
				return problems
	for relation in KIN_FORWARD:
		var forward := str(KIN_FORWARD[relation])
		var reverse := str(KIN_REVERSE[relation])
		if SYMMETRIC_KIN.has(relation):
			if forward != reverse:
				problems.append("symmetric_kin_" + relation)
		elif forward == reverse:
			problems.append("asymmetric_kin_" + relation)
	if _possible("kin_role_pair", "arrival_form") \
			or _possible("migrant_arrival_departure",
				"perspective_flipped_status") \
			or _possible("dead_missing_status_perspective",
				"asymmetric_reciprocal"):
		problems.append("direction_forms_distinct")
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"kin_parent_child_and_sibling_labels_flip_by_side",
			"spouse_and_cousin_only_symmetric_kin",
			"arrival_group_notice_distinct_from_departure",
			"exile_family_follows_no_migrant_wave_return",
			"return_from_holding_retains_identity_and_interval",
			"fortress_missing_world_dead_perspectives_independent"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"kin_never_renders_same_role_both_sides_unproven",
				"arrival_never_built_as_departure_run_backwards",
				"status_flip_never_rewrites_other_perspective",
				"one_way_never_rendered_as_mutual",
				"return_never_a_fresh_arrival_without_history",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


## Link a kin pair. Relation names the first party's
## position (parent_of, older_sibling_of, spouse_of...).
## Each side renders its own label; claiming the same
## label on both sides for an asymmetric pair refuses.
## Familial parties need not be in the fortress, genuine,
## so residency is recorded per side, never required.
func link_kin(first: String, second: String,
		relation: String, descriptor: String = "",
		half: bool = false) -> Dictionary:
	if first == "" or second == "" or first == second \
			or not KIN_FORWARD.has(relation):
		return {"standing": "refused_empty_self_or_relation"}
	for link in kin_links:
		if str(link["first"]) == first \
				and str(link["second"]) == second:
			return {"standing": "refused_duplicate_pair"}
	var prefix := "half_" if half else ""
	var forward := prefix + str(KIN_FORWARD[relation])
	var reverse := prefix + str(KIN_REVERSE[relation])
	if descriptor != "" and relation == "parent_of":
		# Genuine: children described by sex and birth
		# order, eldest son, second eldest daughter...
		forward = descriptor
	var link := {
		"first": first, "second": second,
		"relation": relation,
		"forward_label": forward,
		"reverse_label": reverse,
		"symmetric": SYMMETRIC_KIN.has(relation),
		"back_reference": "both_sides",
		"obligation_forward":
			"share_bed_and_bedroom_family_follows_exile"
			if relation == "spouse_of" else
			"named_per_direction_interim",
		"obligation_reverse":
			"share_bed_and_bedroom_family_follows_exile"
			if relation == "spouse_of" else
			"named_per_direction_interim",
	}
	kin_links.append(link)
	return {"standing": "linked", "link": link.duplicate(true)}


## What one party's relationships screen calls the other.
func kin_label(viewer: String, other: String) -> String:
	for link in kin_links:
		if str(link["first"]) == viewer \
				and str(link["second"]) == other:
			return str(link["forward_label"])
		if str(link["second"]) == viewer \
				and str(link["first"]) == other:
			return str(link["reverse_label"])
	return "no_kin_link_recorded"


## A one-way link is named as one-way; no back-reference
## is invented to render it mutual.
func claim_symmetric_rendering(first: String,
		second: String) -> Dictionary:
	for link in kin_links:
		if (str(link["first"]) == first
				and str(link["second"]) == second) \
				or (str(link["first"]) == second
				and str(link["second"]) == first):
			if bool(link["symmetric"]):
				return {"standing": "permitted_symmetric",
					"label": str(link["forward_label"])}
			return {"standing": "refused_asymmetric_pair",
				"forward_label": str(link["forward_label"]),
				"reverse_label": str(link["reverse_label"])}
	return {"standing": "refused_no_kin_link",
		"back_reference": "none_no_back_reference_invented"}


func _ensure_citizen(id: String) -> Dictionary:
	if not citizens.has(id):
		citizens[id] = {
			"fortress_status": "departed",
			"world_status": "alive_elsewhere",
			"history": [],
			"claims": [],
			"noble": false,
			"exiled_to": "",
		}
	return citizens[id]


## Arrival form: seasonal group, notification, edge spawn
## marching to the meeting hall, genuine. A returning
## exile is not a fresh arrival: identity, history and
## the interval change are retained and named.
func arrive(id: String, origin: String,
		returning: bool = false,
		interval_change: String = "") -> Dictionary:
	if id == "" or origin == "":
		return {"standing": "refused_empty_id_or_origin"}
	var c := _ensure_citizen(id)
	if str(c["fortress_status"]) == "citizen":
		return {"standing": "refused_already_citizen"}
	if returning and str(c["exiled_to"]) == "":
		return {"standing": "refused_return_without_exile"}
	if returning and interval_change == "":
		return {"standing": "refused_interval_change_unnamed"}
	c["fortress_status"] = "citizen"
	c["world_status"] = "alive_in_fortress"
	(c["history"] as Array).append(
		"returned_from:%s:%s" % [origin, interval_change]
		if returning else "arrived_from:" + origin)
	return {
		"standing": "returned" if returning else "arrived",
		"announcement": "Some migrants have arrived.",
		"entry": "edge_of_map_to_nearest_meeting_hall",
		"list_transition": "non_citizen_to_citizen",
		"identity_retained": returning,
		"interval_change": interval_change,
		"history": (c["history"] as Array).duplicate(),
	}


## Departure form, distinct from arrival run backwards:
## ordered exile to a holding or the wilderness, nobles
## can never be expelled, immediate family follows, and
## the exile bar is one-way for migrant waves. Claims
## and property fate are named, not silently reversed.
func depart(id: String, destination: String,
		family: Array = []) -> Dictionary:
	if not citizens.has(id) \
			or str(citizens[id]["fortress_status"]) != "citizen":
		return {"standing": "refused_not_a_citizen"}
	if destination not in ["holding", "wilderness"]:
		return {"standing": "refused_unknown_destination"}
	var c: Dictionary = citizens[id]
	if bool(c["noble"]):
		return {"standing": "refused_noble_never_expelled"}
	c["fortress_status"] = "departed"
	c["world_status"] = "alive_elsewhere"
	c["exiled_to"] = destination
	(c["history"] as Array).append("exiled_to:" + destination)
	var followed: Array = []
	for member in family:
		var mid := str(member)
		if citizens.has(mid) and str(
				citizens[mid]["fortress_status"]) == "citizen":
			citizens[mid]["fortress_status"] = "departed"
			citizens[mid]["world_status"] = "alive_elsewhere"
			citizens[mid]["exiled_to"] = destination
			(citizens[mid]["history"] as Array).append(
				"followed_family_into_exile:" + destination)
			followed.append(mid)
	return {
		"standing": "departed",
		"announcement": "none_no_arrival_notice_in_reverse",
		"list_transition": "citizen_to_departed",
		"destination": destination,
		"family_followed": followed,
		"migrant_wave_return": "never_barred_one_way",
		"holding_worker_request_return":
			"may_return_if_requested" if destination
			== "holding" else "supposed_never_return",
		"claims_fate": "named_residue_not_silently_reversed",
		"history": (c["history"] as Array).duplicate(),
	}


## An exile trying to re-enter through a migrant wave is
## refused; only the holding worker-request route, with
## its interval change named, returns them.
func migrant_wave_return(id: String) -> Dictionary:
	if citizens.has(id) and str(citizens[id]["exiled_to"]) != "":
		return {"standing": "refused_exile_bar_one_way"}
	return {"standing": "permitted_no_exile_bar"}


## Perspective-flipped status: fortress and world views
## are independent records. A dwarf dead in the world
## can still list Missing in the fortress until evidence
## arrives; syncing one perspective never silently
## rewrites the other, and death never flips back.
func set_status(id: String, perspective: String,
		status: String) -> Dictionary:
	var c := _ensure_citizen(id)
	if perspective == "fortress":
		if not FORTRESS_STATUSES.has(status):
			return {"standing": "rejected_unknown_status"}
		if str(c["fortress_status"]) == "deceased" \
				and status != "deceased":
			return {"standing": "refused_death_one_way"}
		c["fortress_status"] = status
	elif perspective == "world":
		if not WORLD_STATUSES.has(status):
			return {"standing": "rejected_unknown_status"}
		if str(c["world_status"]) == "dead" \
				and status != "dead":
			return {"standing": "refused_death_one_way"}
		c["world_status"] = status
	else:
		return {"standing": "rejected_unknown_perspective"}
	(c["history"] as Array).append(
		"status:%s=%s" % [perspective, status])
	return {
		"standing": "recorded",
		"fortress_status": str(c["fortress_status"]),
		"world_status": str(c["world_status"]),
		"other_perspective_rewritten": false,
	}


func status_view(id: String) -> Dictionary:
	if not citizens.has(id):
		return {"fortress_status": "none_recorded",
			"world_status": "none_recorded"}
	return {
		"fortress_status": str(citizens[id]["fortress_status"]),
		"world_status": str(citizens[id]["world_status"]),
		"fortress_label":
			"Missing" if str(citizens[id]["fortress_status"])
			== "missing" else (
			"Deceased" if str(citizens[id]["fortress_status"])
			== "deceased" else str(
			citizens[id]["fortress_status"])),
		"world_label":
			"birth_death_year_recorded" if str(
			citizens[id]["world_status"]) == "dead"
			else str(citizens[id]["world_status"]),
	}


func set_noble(id: String, noble: bool) -> void:
	_ensure_citizen(id)["noble"] = noble


func record(id: String) -> Dictionary:
	if not citizens.has(id):
		return {}
	return (citizens[id] as Dictionary).duplicate(true)


func save_state() -> Dictionary:
	return {"kin_links": kin_links.duplicate(true),
		"citizens": citizens.duplicate(true)}


## Reload preserves kin direction, exile residue and
## status perspectives as of the saved moment, without
## symmetrising roles or statuses.
func load_state(state: Dictionary) -> void:
	kin_links = (state.get("kin_links", []) as Array) \
		.duplicate(true)
	citizens = (state.get("citizens", {}) as Dictionary) \
		.duplicate(true)
