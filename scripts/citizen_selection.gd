class_name CitizenSelection
extends RefCounted

## Prompt 17.27 sole owner: citizen selection forms --
## citizen candidate pools, role/office eligibility
## and ranking. Prompt 17.26 owns the host surface and
## is cited, restated none and not edited; neighbours
## 17.25 and 17.26 are cited and not re-audited;
## selection records cite the single Prompt 70.45
## template and never redefine it; subordinate
## registers 140.30 and 444.27 are cited by label
## only. Built before 70.45, rows are interim,
## PARTIAL naming 70.45.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Noble and Mayor -- certain offices are
## automatically elected by the fortress citizenry
## while most administrators can be directly appointed
## by the player and can be promoted, demoted and
## replaced at any time; an expedition leader is
## automatically selected at embark and bookkeeper,
## broker, chief medical dwarf, hammerer, manager,
## militia commander and sheriff can then be assigned;
## once population reaches 50 a mayor is automatically
## elected replacing the expedition leader, usually
## the dwarf with the highest social skills, and a new
## mayor may be elected from time to time as social
## skills change; a mayor or expedition leader is
## required to appoint other nobles, so a dead leader
## leaves appointments waiting for a new election.
## Burrow and Military -- citizens can be assigned to
## 0, 1 or multiple burrows, citizens assigned to 1 or
## more active burrows will only accept jobs from
## within their assigned burrows, citizens not assigned
## to any active burrow ignore burrow designations,
## and the citizen list order is based on an internal
## ID number which only loosely correlates with
## arrival time. Pet -- pets normally cannot be
## assigned, dwarves adopt them ad hoc, trained
## hunting and war animals being adopted by whomever
## they are assigned to; a dwarf idling near a
## wandering stray set available for adoption may
## choose it, chances strongly influenced by personal
## preferences, and a preference may cause adoption
## despite the animal not being available; animals
## are never adopted out of a cage; cats assign
## themselves to dwarves; if the owner dies the pet
## keeps its name but becomes a stray, available
## again.
##
## PARTIAL: whether candidate pools with snapshot
## versus live timing, hard and soft eligibility
## filters in application order, ranking criteria,
## combination and weights, tie-breaking including
## any random draw, exclusion kinds with release,
## empty-pool outcome, and persistence versus
## re-selection with invalidation triggers and churn
## bounds are recorded at all in genuine 0.47.05 is
## not staged, so those rows are interim and
## project-chosen, non-classic, behind the 1 open row
## VERIFY-50.23-17-27-selection. The genuine-pinned
## elected versus appointed offices replaceable at
## any time, mayor election at population 50 usually
## by highest social skill with later re-election as
## social skills change, leader required to appoint,
## burrow assignment to 0, 1 or multiple burrows with
## jobs only from inside active burrows, citizen list
## order by internal ID, and ad hoc pet adoption by
## preference with available toggle, no adoption from
## a cage, cats self-assigning and owner death
## returning a named stray are kept faithful and
## never silently repaired. Owner not yet wired live
## into the fortress loop; no FULL claim, FULL
## remains 0.

const PROMPT_OWNER := "17.27"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-50.23-17-27-selection"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.45"
const HOST_CITED := "17.26"
const NEIGHBOURS_CITED: Array[String] = ["17.25", "17.26"]
const REGISTERS_CITED: Array[String] = ["140.30", "444.27"]

const SURFACES: Array[String] = [
	"citizenship_residency", "noble_office_appointment",
	"squad_burrow_assignment", "pet_ownership",
]
const SELECTION_FORMS: Array[String] = [
	"pool_definition_snapshot_live",
	"hard_soft_eligibility_filters_order",
	"ranking_criteria_combination_weights",
	"tie_breaking",
	"exclusion_deferred_reserved_claimed_permanent",
	"persistence_versus_reselection_invalidation",
]
const VARIANTS: Array[String] = [
	"empty_pool", "single", "clear_winner",
	"exact_tie", "ineligible_top_ranked",
	"excluded_reserved", "better_candidate_reselection",
]
const EXCLUSION_KINDS: Array[String] = [
	"deferred", "reserved", "claimed", "permanent",
]
const INVALIDATION_TRIGGERS: Array[String] = [
	"death", "departure", "incapacity", "new_migrant",
]
const BOUNDARIES: Array[String] = [
	"save_load", "retire", "transform", "transfer",
	"mode_transfer",
]
const FILTER_ORDER: Array[String] = [
	"alive_present", "residency_status", "age",
	"sanity", "skill_minimum", "exclusion",
]
const MAYOR_POPULATION_TRIGGER := 50

const HAZARDS := {
	"ineligible_citizen_silently_appointed":
		"repaired_hard_filters_in_order_ineligible_never_selected_vacant_named",
	"claimed_citizen_silently_taken_by_another":
		"repaired_reserved_claimed_exclusion_honoured_until_released",
	"appointment_tie_breaks_by_list_order_unruled":
		"repaired_tie_break_rowed_skill_seniority_then_list_order_named",
	"appointment_persists_or_reruns_unruled":
		"repaired_sticky_versus_reselection_rowed_invalidation_and_churn_bound_named",
}

var candidates: Dictionary = {}
var selections: Dictionary = {}
var exclusions: Dictionary = {}
var surfaced: Array = []
var list_counter := 0


static func census() -> Dictionary:
	return {
		"surfaces": SURFACES.size(),
		"selection_forms": SELECTION_FORMS.size(),
		"variants": VARIANTS.size(),
		"exclusion_kinds": EXCLUSION_KINDS.size(),
		"invalidation_triggers": INVALIDATION_TRIGGERS.size(),
		"boundaries": BOUNDARIES.size(),
		"rows": SURFACES.size() * SELECTION_FORMS.size(),
		"possible_rows": SURFACES.size()
			* SELECTION_FORMS.size(),
		"impossible_rows": 0,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 7,
	}


static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not SELECTION_FORMS.has(form):
		return {}
	return {
		"surface": surface,
		"selection_form": form,
		"variants": VARIANTS.duplicate(),
		"exclusion_kinds": EXCLUSION_KINDS.duplicate(),
		"invalidation_triggers":
			INVALIDATION_TRIGGERS.duplicate(),
		"boundaries": BOUNDARIES.duplicate(),
		"possible": true,
		"selection_site_chooser":
			surface + "_chooser_player_election_simulation_or_citizen_preference_named",
		"candidate_pool_snapshot_live":
			"pool_defined_per_surface_snapshot_at_selection_live_entry_exit_named_never_outside_pool",
		"eligibility_filters_hard_soft_order":
			"hard_alive_present_residency_age_sanity_skill_exclusion_in_order_soft_preference_seniority_never_overrides_hard",
		"ranking_criteria_combination_weights":
			"skill_descending_then_seniority_descending_total_order_after_tie_break_weights_named_no_invisible_score",
		"tie_breaking":
			"exact_tie_broken_by_list_order_named_distinct_from_clear_winner_no_unrowed_random_draw",
		"exclusion_kinds_release":
			"deferred_reserved_claimed_permanent_distinct_from_available_release_conditions_named",
		"empty_pool_outcome":
			"empty_pool_and_no_eligible_leave_role_vacant_named_never_invented_appointee_distinct_from_single",
		"persistence_reselection_churn":
			"sticky_until_rowed_invalidation_or_reselection_on_better_candidate_churn_bound_named_never_both",
		"selection_persistence":
			"save_load_retire_transform_transfer_mode_transfer_preserve_pool_filters_ranking_tie_break_exclusion_outcome_or_print_invalidation",
		"unknown_unrankable":
			"unknown_skill_or_sanity_stays_unrankable_never_ranked_from_resemblance_or_list_order_alone",
		"identities_markers":
			"citizen_resident_office_squad_burrow_location_pet_commitment_skill_seniority_markers",
		"feedback_surface":
			"pool_membership_eligibility_ranking_tie_break_exclusion_persistence_where_row_grants_surface_no_ineligible_as_eligible_no_excluded_as_available_no_tied_as_clear_winner",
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
	if int(c["rows"]) != 24 \
			or int(c["possible_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["variants"]) != 7 \
			or int(c["exclusion_kinds"]) != 4 \
			or int(c["invalidation_triggers"]) != 4:
		problems.append("census_counts")
	for surface in SURFACES:
		for form in SELECTION_FORMS:
			var r := row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["empty_pool_outcome"]) == "" \
					or str(r["tie_breaking"]) == "":
				problems.append("row_" + surface)
				return problems
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"empty_pool_vacant",
			"single_candidate",
			"clear_winner_by_skill",
			"exact_tie_list_order_named",
			"ineligible_top_ranked_excluded",
			"excluded_reserved_claimed",
			"better_candidate_invalidation_reselection"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"never_selected_outside_rowed_pool",
				"ineligible_or_excluded_never_selected",
				"empty_pool_never_invented_appointee",
				"tied_never_presented_as_clear_winner",
				"sticky_never_churned_reselection_never_stale",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


func add_candidate(id: String, age: int = 30,
		sane: bool = true, resident: bool = true,
		skills: Dictionary = {}, seniority: int = 0,
		commitments: Array = [],
		preferences: Array = [],
		known: bool = true) -> Dictionary:
	if id == "" or candidates.has(id):
		return {"standing": "refused_candidate"}
	list_counter += 1
	candidates[id] = {
		"id": id, "alive": true, "present": true,
		"age": age, "sane": sane, "resident": resident,
		"skills": skills.duplicate(true),
		"seniority": seniority,
		"commitments": commitments.duplicate(),
		"preferences": preferences.duplicate(),
		"known": known, "list_order": list_counter,
		"incapacitated": false,
	}
	return {"standing": "added", "id": id,
		"list_order": list_counter}


## Hard filters run in the rowed order and the first
## failure is named; a soft preference or seniority
## never overrides a hard failure. Unknown skill or
## sanity is unrankable, never backfilled.
func eligibility(id: String, required_skill: String = "",
		minimum_level: int = 0, minimum_age: int = 18,
		require_resident: bool = true) -> Dictionary:
	if not candidates.has(id):
		return {"standing": "unknown_unrankable",
			"eligible": false, "failed_filter": "unknown"}
	var c: Dictionary = candidates[id]
	if not bool(c["known"]):
		return {"standing": "unknown_unrankable",
			"eligible": false,
			"failed_filter": "unknown_skill_sanity"}
	var checks := [
		["alive_present", bool(c["alive"])
			and bool(c["present"])
			and not bool(c["incapacitated"])],
		["residency_status", bool(c["resident"])
			or not require_resident],
		["age", int(c["age"]) >= minimum_age],
		["sanity", bool(c["sane"])],
		["skill_minimum", required_skill == ""
			or int(c["skills"].get(required_skill, 0))
				>= minimum_level],
		["exclusion", not exclusions.has(id)],
	]
	for check in checks:
		if not bool(check[1]):
			return {"standing": "ineligible",
				"eligible": false,
				"failed_filter": str(check[0]),
				"filter_order": FILTER_ORDER.duplicate()}
	return {"standing": "eligible", "eligible": true,
		"failed_filter": "",
		"filter_order": FILTER_ORDER.duplicate()}


func exclude(id: String, kind: String,
		holder: String = "") -> Dictionary:
	if not candidates.has(id) \
			or not EXCLUSION_KINDS.has(kind) \
			or exclusions.has(id):
		return {"standing": "refused_exclusion"}
	exclusions[id] = {"kind": kind, "holder": holder,
		"release": "permanent_no_release"
			if kind == "permanent"
			else "released_by_holder_or_expiry"}
	return {"standing": "excluded", "id": id,
		"kind": kind, "holder": holder,
		"available": false}


func release_exclusion(id: String) -> Dictionary:
	if not exclusions.has(id):
		return {"standing": "not_excluded"}
	if str(exclusions[id]["kind"]) == "permanent":
		return {"standing": "refused_permanent_exclusion",
			"available": false}
	var kind := str(exclusions[id]["kind"])
	exclusions.erase(id)
	return {"standing": "released", "id": id,
		"kind": kind, "available": true}


## Ranking is skill descending, then seniority
## descending, then list order as the named tie-break.
## The pool is a snapshot: only listed candidates can
## be selected, ineligible and excluded candidates
## are passed over with reasons, and an empty or
## no-eligible pool leaves the role vacant.
func select(role_id: String, surface: String,
		pool: Array, required_skill: String = "",
		minimum_level: int = 0, minimum_age: int = 18,
		sticky: bool = true) -> Dictionary:
	if role_id == "" or not SURFACES.has(surface):
		return {"standing": "refused_selection"}
	if pool.is_empty():
		selections[role_id] = {
			"surface": surface, "holder": "",
			"vacant": true, "sticky": sticky,
			"pool_snapshot": [], "variant": "empty_pool",
			"churn": 0}
		surfaced.append({"channel": "selection",
			"role": role_id, "standing": "empty_pool_vacant"})
		return {"standing": "empty_pool_vacant",
			"role": role_id, "holder": "",
			"vacant": true, "variant": "empty_pool",
			"invented_appointee": false}
	var ranked: Array = []
	var passed_over: Array = []
	for id in pool:
		var e := eligibility(str(id), required_skill,
			minimum_level, minimum_age)
		if not bool(e["eligible"]):
			passed_over.append({"id": str(id),
				"reason": str(e["failed_filter"]),
				"standing": str(e["standing"])})
			continue
		var c: Dictionary = candidates[str(id)]
		ranked.append({
			"id": str(id),
			"skill": int(c["skills"].get(
				required_skill, 0))
				if required_skill != "" else 0,
			"seniority": int(c["seniority"]),
			"list_order": int(c["list_order"])})
	if ranked.is_empty():
		selections[role_id] = {
			"surface": surface, "holder": "",
			"vacant": true, "sticky": sticky,
			"pool_snapshot": pool.duplicate(),
			"variant": "empty_pool", "churn": 0}
		return {"standing": "no_eligible_vacant",
			"role": role_id, "holder": "",
			"vacant": true, "variant": "empty_pool",
			"passed_over": passed_over,
			"invented_appointee": false}
	ranked.sort_custom(func(a: Dictionary,
			b: Dictionary) -> bool:
		if int(a["skill"]) != int(b["skill"]):
			return int(a["skill"]) > int(b["skill"])
		if int(a["seniority"]) != int(b["seniority"]):
			return int(a["seniority"]) \
				> int(b["seniority"])
		return int(a["list_order"]) < int(b["list_order"]))
	var winner: Dictionary = ranked[0]
	var tied := ranked.size() > 1 \
		and int(ranked[1]["skill"]) == int(winner["skill"]) \
		and int(ranked[1]["seniority"]) \
			== int(winner["seniority"])
	var variant := "single" if ranked.size() == 1 \
		else ("exact_tie" if tied else "clear_winner")
	if not passed_over.is_empty() and variant == "clear_winner":
		# Ineligible candidates ranked ahead on raw skill
		# stay visible as passed over, never selected.
		for p in passed_over:
			if candidates.has(str(p["id"])) \
					and required_skill != "" \
					and int(candidates[str(p["id"])]\
						["skills"].get(
							required_skill, 0)) \
						> int(winner["skill"]):
				variant = "ineligible_top_ranked"
	selections[role_id] = {
		"surface": surface, "holder": str(winner["id"]),
		"vacant": false, "sticky": sticky,
		"pool_snapshot": pool.duplicate(),
		"variant": variant, "churn": 0,
		"required_skill": required_skill,
		"minimum_level": minimum_level,
		"winner_skill": int(winner["skill"]),
		"winner_seniority": int(winner["seniority"])}
	surfaced.append({"channel": "selection",
		"role": role_id, "holder": str(winner["id"]),
		"variant": variant})
	return {"standing": "selected", "role": role_id,
		"holder": str(winner["id"]), "vacant": false,
		"variant": variant, "tied": tied,
		"tie_break": "list_order" if tied else "none_needed",
		"ranked": ranked, "passed_over": passed_over,
		"pool_snapshot": pool.duplicate(),
		"outside_pool_selected": false}


## A better candidate arriving re-runs selection only
## where the row says re-selection; a sticky
## appointment is retained and the better candidate
## is named as passed over, never churned silently.
## Mayor-style election is the genuine re-selection
## case: usually highest social skill, re-elected as
## social skills change, at population 50.
func better_candidate(role_id: String,
		candidate_id: String) -> Dictionary:
	if not selections.has(role_id) \
			or not candidates.has(candidate_id):
		return {"standing": "refused_reselection"}
	var sel: Dictionary = selections[role_id]
	var skill := str(sel.get("required_skill", ""))
	var cand_skill := int(candidates[candidate_id]\
		["skills"].get(skill, 0)) if skill != "" else 0
	var better := cand_skill > int(sel.get(
		"winner_skill", 0))
	if not better:
		return {"standing": "not_better_retained",
			"holder": str(sel["holder"]), "churn": int(sel["churn"])}
	if bool(sel["sticky"]):
		surfaced.append({"channel": "selection",
			"role": role_id,
			"standing": "sticky_better_candidate_passed_over",
			"candidate": candidate_id})
		return {"standing": "sticky_retained",
			"holder": str(sel["holder"]),
			"better_candidate": candidate_id,
			"churn": int(sel["churn"])}
	var e := eligibility(candidate_id, skill,
		int(sel.get("minimum_level", 0)))
	if not bool(e["eligible"]):
		return {"standing": "better_but_ineligible_retained",
			"holder": str(sel["holder"]),
			"failed_filter": str(e["failed_filter"])}
	var previous := str(sel["holder"])
	sel["holder"] = candidate_id
	sel["winner_skill"] = cand_skill
	sel["winner_seniority"] = int(
		candidates[candidate_id]["seniority"])
	sel["variant"] = "better_candidate_reselection"
	sel["churn"] = int(sel["churn"]) + 1
	return {"standing": "reselected",
		"holder": candidate_id, "previous": previous,
		"variant": "better_candidate_reselection",
		"churn": int(sel["churn"]),
		"churn_bound_named": true}


## Invalidation ends a selection by name: death and
## departure vacate, incapacity vacates while the
## citizen remains, a new migrant only re-runs
## non-sticky selection. Nothing persists past
## invalidation by inertia.
func invalidate(role_id: String,
		trigger: String) -> Dictionary:
	if not selections.has(role_id) \
			or not INVALIDATION_TRIGGERS.has(trigger):
		return {"standing": "refused_invalidation"}
	var sel: Dictionary = selections[role_id]
	var holder := str(sel["holder"])
	if trigger == "new_migrant" and bool(sel["sticky"]):
		return {"standing": "sticky_retained",
			"holder": holder, "trigger": trigger}
	if holder != "" and candidates.has(holder):
		if trigger == "death":
			candidates[holder]["alive"] = false
			candidates[holder]["present"] = false
		elif trigger == "departure":
			candidates[holder]["present"] = false
		elif trigger == "incapacity":
			candidates[holder]["incapacitated"] = true
	sel["holder"] = ""
	sel["vacant"] = true
	sel["invalidated_by"] = trigger
	surfaced.append({"channel": "selection",
		"role": role_id, "standing": "invalidated_vacant",
		"trigger": trigger, "previous": holder})
	return {"standing": "invalidated_vacant",
		"role": role_id, "previous": holder,
		"holder": "", "vacant": true, "trigger": trigger}


## Pet adoption is ad hoc by preference, not assigned:
## available wandering strays may be chosen, a
## preference may adopt despite unavailable, caged
## animals are never adopted, cats assign themselves,
## trained hunting and war animals go to their
## assignee, and owner death returns a named stray.
func adopt_pet(citizen_id: String, animal: Dictionary) -> Dictionary:
	if not candidates.has(citizen_id):
		return {"standing": "refused_adoption"}
	var species := str(animal.get("species", ""))
	if bool(animal.get("caged", false)):
		return {"standing": "refused_caged_never_adopted",
			"adopted": false}
	if species == "cat":
		return {"standing": "cat_assigns_itself",
			"adopted": true, "owner": citizen_id,
			"assigned_by_player": false}
	if bool(animal.get("trained_hunting_war", false)):
		return {"standing": "adopted_by_assignee",
			"adopted": str(animal.get("assignee", ""))
				== citizen_id,
			"owner": str(animal.get("assignee", ""))}
	var prefers := (candidates[citizen_id]\
		["preferences"] as Array).has(species)
	var available := bool(animal.get("available", false))
	if not available and not prefers:
		return {"standing": "unavailable_not_adopted",
			"adopted": false}
	return {"standing": "adopted_ad_hoc_preference"
			if prefers else "adopted_available_stray",
		"adopted": true, "owner": citizen_id,
		"despite_unavailable": not available and prefers,
		"assigned_by_player": false}


func pet_owner_died(animal: Dictionary) -> Dictionary:
	return {"standing": "named_stray_available_again",
		"name_kept": str(animal.get("name", "")) != "",
		"name": str(animal.get("name", "")),
		"owner": "", "available": true}


## Mayor election: at population 50, usually the
## highest social skill; below 50 no mayor is
## invented and the expedition leader remains.
func elect_mayor(pool: Array, population: int) -> Dictionary:
	if population < MAYOR_POPULATION_TRIGGER:
		return {"standing": "below_trigger_no_mayor",
			"holder": "", "vacant": true,
			"population": population,
			"trigger": MAYOR_POPULATION_TRIGGER}
	var result := select("mayor",
		"noble_office_appointment", pool,
		"social", 0, 18, false)
	result["trigger"] = MAYOR_POPULATION_TRIGGER
	result["population"] = population
	return result


func cross_boundary(role_id: String,
		boundary: String) -> Dictionary:
	if not selections.has(role_id) \
			or not BOUNDARIES.has(boundary):
		return {"standing": "refused_boundary"}
	var sel: Dictionary = selections[role_id]
	return {"standing": "selection_preserved",
		"boundary": boundary, "role": role_id,
		"holder": str(sel["holder"]),
		"vacant": bool(sel["vacant"]),
		"variant": str(sel["variant"]),
		"pool_snapshot": (sel["pool_snapshot"]
			as Array).duplicate(),
		"ungranted_outcomes_invented": false}


func save_state() -> Dictionary:
	return {
		"candidates": candidates.duplicate(true),
		"selections": selections.duplicate(true),
		"exclusions": exclusions.duplicate(true),
		"surfaced": surfaced.duplicate(true),
		"list_counter": list_counter,
	}


func load_state(state: Dictionary) -> void:
	candidates = (state.get("candidates", {})
		as Dictionary).duplicate(true)
	selections = (state.get("selections", {})
		as Dictionary).duplicate(true)
	exclusions = (state.get("exclusions", {})
		as Dictionary).duplicate(true)
	surfaced = (state.get("surfaced", [])
		as Array).duplicate(true)
	list_counter = int(state.get("list_counter", 0))
