class_name CitizenEquivalence
extends RefCounted

## Prompt 17.26 sole owner: citizen equivalence forms --
## citizen role equivalence, substitute-member loss and
## equivalence-breaking. Prompt 17.25 owns the host
## surface and is cited, restated none and not edited;
## neighbours 17.24 and 17.25 are cited and not
## re-audited; equivalence records cite the single
## Prompt 70.44 template and never redefine it;
## subordinate registers 140.29 and 444.26 are cited
## by label only. Built before 70.44, rows are interim,
## PARTIAL naming 70.44.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Labor -- labor is how jobs get done and
## which labors are enabled for a dwarf determines
## which jobs they can perform; the skill level and
## attributes of an individual determine how
## effectively they perform a job; a labor must be
## assigned individually to each dwarf; dwarves
## completely refuse to do unassigned labors; skill
## is proficiency for a labor and is not a synonym
## for the labor; a profession title is determined
## from the assigned labor with the highest skill
## level. Noble -- nobles are dwarves appointed to
## office; certain offices are automatically elected
## by the fortress citizenry while most administrators
## can be directly appointed by the player and can be
## promoted, demoted and replaced at any time; an
## expedition leader is automatically selected at
## embark and bookkeeper, broker, chief medical
## dwarf, hammerer, manager, militia commander and
## sheriff can then be assigned; once population
## reaches 50 a mayor is automatically elected
## replacing the expedition leader; barons are
## elevated rather than directly appointed, cannot be
## replaced via the nobles screen, and once a baron,
## count or duke dies no new noble can be created
## there. Burrow and Military -- citizens can be
## assigned to 0, 1 or multiple burrows; citizens
## assigned to 1 or more active burrows will only
## accept jobs from within their assigned burrows;
## citizens not assigned to any active burrow ignore
## burrow designations; squads are the groups of
## soldiers sharing schedule and active orders, led
## by the appointed militia commander and captains.
##
## PARTIAL: whether equivalence classes, counts-as
## rules, fungible-versus-individual status,
## exact-versus-near-equivalence differing fields,
## substitution rules with per-substitution cost and
## loss, symmetry and transitivity per relation,
## equivalence-breaking events and their detection,
## and equivalence persistence across save, load,
## retire, transform, transfer and mode-transfer are
## recorded at all in genuine 0.47.05 is not staged,
## so those rows are interim and project-chosen,
## non-classic, behind the 1 open row
## VERIFY-49.23-17-26-equivalence. The genuine-pinned
## individual labor assignment, refusal of unassigned
## labors, individual skill determining effectiveness,
## profession from highest skill, appointed and
## elected offices replaceable at any time, mayor
## election at population 50, landed noble death
## creating no replacement, burrow assignment to 0, 1
## or multiple burrows with jobs only from inside
## active burrows, and squads sharing schedule and
## orders under appointed leaders are kept faithful
## and never silently repaired. Owner not yet wired
## live into the fortress loop; no FULL claim, FULL
## remains 0.

const PROMPT_OWNER := "17.26"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-49.23-17-26-equivalence"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.44"
const HOST_CITED := "17.25"
const NEIGHBOURS_CITED: Array[String] = ["17.24", "17.25"]
const REGISTERS_CITED: Array[String] = ["140.29", "444.26"]

const SURFACES: Array[String] = [
	"needs_mood", "migration_arrival_departure",
	"death_cleanup", "squad_burrow_membership",
]
const EQUIVALENCE_FORMS: Array[String] = [
	"equivalence_class_and_fungibility",
	"counts_as_rule",
	"substitution_rule_cost_loss",
	"near_versus_exact_equivalence",
	"equivalence_breaking_event",
	"equivalence_persistence_save_transform_transfer",
]
const VARIANTS: Array[String] = [
	"exact", "fungible", "near_equivalent",
	"non_equivalent", "broken",
]
const PURPOSES: Array[String] = [
	"labour", "squad_place", "burrow_assignment",
	"noble_position", "population_count",
	"need_satisfaction",
]
const BREAKING_EVENTS: Array[String] = [
	"injury", "mood_change", "departure", "death",
]
const BOUNDARIES: Array[String] = [
	"save_load", "retire", "transform", "transfer",
	"mode_transfer",
]
const LANDED_POSITIONS: Array[String] = [
	"baron", "count", "duke", "monarch",
]
const MAYOR_POPULATION_TRIGGER := 50

const HAZARDS := {
	"substitute_inherits_skill_relationships_claims":
		"repaired_substitute_keeps_own_skill_relationships_claims_loss_named",
	"citizens_fungible_for_skilled_or_noble_roles":
		"repaired_headcount_fungibility_never_extends_to_skilled_or_noble",
	"arrival_replaces_departed_without_loss":
		"repaired_arrival_counts_for_headcount_only_history_difference_named",
	"memberships_persist_after_death_or_departure":
		"repaired_death_departure_end_memberships_claims_assignments",
	"near_equivalent_collapsed_with_exact":
		"repaired_differing_fields_printed_near_distinct_from_exact",
	"unknown_equivalence_backfilled_from_resemblance":
		"repaired_unknown_stays_unknown_resemblance_never_interchangeability",
}

var citizens: Dictionary = {}
var roles: Dictionary = {}
var surfaced: Array = []


static func census() -> Dictionary:
	return {
		"surfaces": SURFACES.size(),
		"equivalence_forms": EQUIVALENCE_FORMS.size(),
		"variants": VARIANTS.size(),
		"purposes": PURPOSES.size(),
		"breaking_events": BREAKING_EVENTS.size(),
		"boundaries": BOUNDARIES.size(),
		"rows": SURFACES.size() * EQUIVALENCE_FORMS.size(),
		"possible_rows": SURFACES.size()
			* EQUIVALENCE_FORMS.size(),
		"impossible_rows": 0,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 6,
	}


static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not EQUIVALENCE_FORMS.has(form):
		return {}
	return {
		"surface": surface,
		"equivalence_form": form,
		"variants": VARIANTS.duplicate(),
		"purposes": PURPOSES.duplicate(),
		"breaking_events": BREAKING_EVENTS.duplicate(),
		"boundaries": BOUNDARIES.duplicate(),
		"possible": true,
		"thing_and_equivalence_classes":
			surface + "_citizen_role_labour_squad_burrow_noble_claim",
		"counts_as_rule_scope_purpose":
			"purpose_by_purpose_headcount_never_implies_skilled_or_claimed_role",
		"fungible_versus_individual":
			"fungible_for_population_count_only_individual_for_skill_noble_need_claim",
		"exact_versus_near_differing_fields":
			"exact_no_differing_fields_for_purpose_near_fields_named_skill_mood_relationship_claim_history",
		"substitution_rules_cost_loss":
			"substitute_fills_vacated_role_only_loss_named_per_substitution_vacant_when_below_minimum_or_unappointed_noble",
		"symmetry_transitivity":
			"exact_symmetric_and_transitive_near_symmetric_not_transitive_substitution_directional_never_symmetric",
		"equivalence_breaking_events_detection":
			"injury_mood_change_departure_death_detected_and_surfaced_broken_distinct_from_persisting",
		"equivalence_persistence":
			"save_load_retire_transform_transfer_mode_transfer_preserve_class_scope_substitution_terms_or_print_breaking_point",
		"non_and_unknown_equivalence":
			"non_equivalent_distinct_from_interchangeable_unknown_stays_unknown_never_backfilled_from_resemblance",
		"identities_markers":
			"citizen_role_labour_squad_burrow_noble_position_claim_identities_skill_mood_relationship_membership_markers",
		"feedback_surface":
			"role_equivalence_per_purpose_substitute_status_and_loss_where_row_grants_surface_no_near_as_exact_no_substitute_as_original",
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
			or int(c["variants"]) != 5 \
			or int(c["purposes"]) != 6 \
			or int(c["breaking_events"]) != 4:
		problems.append("census_counts")
	for surface in SURFACES:
		for form in EQUIVALENCE_FORMS:
			var r := row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["counts_as_rule_scope_purpose"]) == "" \
					or str(r["substitution_rules_cost_loss"]) == "":
				problems.append("row_" + surface)
				return problems
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"exact_equivalent_labour_and_headcount",
			"near_equivalent_substitute_with_named_loss",
			"injured_and_mood_changed_breaking",
			"departed_and_deceased_membership_ending",
			"newly_arrived_counts_as_headcount_only",
			"save_transform_transfer_persistence"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"substitute_never_inherits_skill_relationships_claims",
				"fungible_headcount_never_skilled_or_noble",
				"arrival_never_replaces_departed_without_loss",
				"membership_never_persists_after_death_departure",
				"near_never_collapsed_with_exact",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


func add_citizen(id: String, skills: Dictionary = {},
		labors: Array = [], relationships: Array = [],
		claims: Array = [], mood: String = "content",
		squad: String = "", burrows: Array = [],
		noble_position: String = "",
		history: String = "") -> Dictionary:
	if id == "" or citizens.has(id):
		return {"standing": "refused_citizen"}
	citizens[id] = {
		"id": id, "alive": true, "present": true,
		"injured": false, "mood": mood,
		"skills": skills.duplicate(true),
		"labors": labors.duplicate(),
		"relationships": relationships.duplicate(),
		"claims": claims.duplicate(),
		"squad": squad, "burrows": burrows.duplicate(),
		"noble_position": noble_position,
		"history": history, "broken_events": [],
		"ended_memberships": [], "ended_claims": [],
	}
	return {"standing": "added", "id": id}


func _differing(a: Dictionary, b: Dictionary,
		skill: String) -> Array:
	var fields: Array = []
	if skill != "":
		var la := int(a["skills"].get(skill, 0))
		var lb := int(b["skills"].get(skill, 0))
		if la != lb:
			fields.append("skill_" + skill + "_"
				+ str(la) + "_versus_" + str(lb))
	if str(a["mood"]) != str(b["mood"]):
		fields.append("mood")
	if a["relationships"] != b["relationships"]:
		fields.append("relationships")
	if a["claims"] != b["claims"]:
		fields.append("claims")
	if str(a["history"]) != str(b["history"]):
		fields.append("history")
	if str(a["squad"]) != str(b["squad"]):
		fields.append("squad")
	if a["burrows"] != b["burrows"]:
		fields.append("burrows")
	if str(a["noble_position"]) != str(b["noble_position"]):
		fields.append("noble_position")
	return fields


## Equivalence is purpose by purpose. Headcount is the
## only fungible purpose; personal needs are never
## fungible; a noble position is never interchangeable
## without appointment; labour equivalence requires
## the labor individually enabled on both citizens,
## because dwarves refuse unassigned labors, and the
## individual skill level is a differing field.
func equivalence(a_id: String, b_id: String,
		purpose: String, skill: String = "") -> Dictionary:
	if not PURPOSES.has(purpose):
		return {"standing": "refused_purpose"}
	if not citizens.has(a_id) or not citizens.has(b_id):
		return {
			"standing": "unknown",
			"counts_as": false, "fungible": false,
			"differing_fields": ["unknown_citizen"],
			"purpose": purpose,
		}
	var a: Dictionary = citizens[a_id]
	var b: Dictionary = citizens[b_id]
	var differing := _differing(a, b, skill)
	if not bool(a["alive"]) or not bool(b["alive"]) \
			or not bool(a["present"]) \
			or not bool(b["present"]):
		return {
			"standing": "broken", "counts_as": false,
			"fungible": false, "purpose": purpose,
			"differing_fields": differing,
			"broken_reason": "death_or_departure",
		}
	if bool(a["injured"]) or bool(b["injured"]) \
			or str(a["mood"]) in ["tantrum", "insane"] \
			or str(b["mood"]) in ["tantrum", "insane"]:
		if purpose in ["labour", "squad_place",
				"noble_position"]:
			return {
				"standing": "broken", "counts_as": false,
				"fungible": false, "purpose": purpose,
				"differing_fields": differing,
				"broken_reason": "injury_or_mood_change",
			}
	match purpose:
		"population_count":
			return {
				"standing": "exact_for_purpose",
				"counts_as": true, "fungible": true,
				"fungible_scope": "population_count_only",
				"purpose": purpose,
				"differing_fields": differing,
				"symmetric": true, "transitive": true,
			}
		"need_satisfaction":
			return {
				"standing": "non_equivalent",
				"counts_as": false, "fungible": false,
				"purpose": purpose,
				"differing_fields": differing,
				"reason": "personal_needs_individual_never_fungible",
				"symmetric": true, "transitive": false,
			}
		"noble_position":
			return {
				"standing": "near_equivalent"
					if differing.size() <= 3
					else "non_equivalent",
				"counts_as": false, "fungible": false,
				"purpose": purpose,
				"differing_fields": differing,
				"reason": "appointment_required_never_interchangeable",
				"symmetric": true, "transitive": false,
			}
		"labour":
			var labor := skill
			if labor == "" \
					or not (a["labors"] as Array).has(labor) \
					or not (b["labors"] as Array).has(labor):
				return {
					"standing": "non_equivalent",
					"counts_as": false, "fungible": false,
					"purpose": purpose,
					"differing_fields": differing,
					"reason": "labor_not_individually_enabled_refused",
					"symmetric": true, "transitive": false,
				}
			var exact := int(a["skills"].get(skill, 0)) \
				== int(b["skills"].get(skill, 0))
			return {
				"standing": "exact_for_purpose" if exact
					else "near_equivalent",
				"counts_as": true, "fungible": false,
				"purpose": purpose,
				"differing_fields": differing,
				"skill_delta": absi(
					int(a["skills"].get(skill, 0))
					- int(b["skills"].get(skill, 0))),
				"symmetric": true,
				"transitive": exact,
			}
		"squad_place":
			var exact_squad := differing.is_empty()
			return {
				"standing": "exact_for_purpose"
					if exact_squad else "near_equivalent",
				"counts_as": true, "fungible": false,
				"purpose": purpose,
				"differing_fields": differing,
				"symmetric": true,
				"transitive": exact_squad,
			}
		"burrow_assignment":
			var shared := false
			for burrow in a["burrows"]:
				if (b["burrows"] as Array).has(burrow):
					shared = true
			return {
				"standing": "exact_for_purpose" if shared
					else "non_equivalent",
				"counts_as": shared, "fungible": false,
				"purpose": purpose,
				"differing_fields": differing,
				"reason": "jobs_only_from_inside_assigned_active_burrows"
					if not shared else "shared_burrow",
				"symmetric": true, "transitive": shared,
			}
	return {"standing": "refused_purpose"}


## Near-equivalence is not transitive: a chain through
## an intermediate never extends equivalence to a
## further citizen or purpose without its own row.
func chain_equivalence(a_id: String, b_id: String,
		c_id: String, purpose: String,
		skill: String = "") -> Dictionary:
	var ab := equivalence(a_id, b_id, purpose, skill)
	var bc := equivalence(b_id, c_id, purpose, skill)
	var ac := equivalence(a_id, c_id, purpose, skill)
	var transitive := str(ab["standing"]) \
			== "exact_for_purpose" \
		and str(bc["standing"]) == "exact_for_purpose" \
		and str(ac["standing"]) == "exact_for_purpose"
	return {
		"standing": "transitive_exact" if transitive
			else "not_transitive",
		"transitive": transitive,
		"a_b": str(ab["standing"]),
		"b_c": str(bc["standing"]),
		"a_c": str(ac["standing"]),
		"a_c_differing_fields": ac["differing_fields"],
	}


func assign_role(role_id: String, purpose: String,
		holder: String, required_skill: String = "",
		minimum_level: int = 0,
		claimed: bool = false) -> Dictionary:
	if role_id == "" or roles.has(role_id) \
			or not PURPOSES.has(purpose) \
			or not citizens.has(holder):
		return {"standing": "refused_role"}
	roles[role_id] = {
		"id": role_id, "purpose": purpose,
		"holder": holder, "original_holder": holder,
		"required_skill": required_skill,
		"minimum_level": minimum_level,
		"claimed": claimed, "vacant": false,
		"suspended": false, "erased": false,
		"substitute": "", "losses": [],
		"broken_by": "",
	}
	return {"standing": "assigned", "role": role_id,
		"holder": holder, "vacant": false}


## Breaking events end role equivalence and are
## surfaced. Death and departure end memberships,
## claims and assignments by name, never by inertia;
## a landed noble position is erased with no
## replacement. Injury and mood change suspend the
## role while membership itself is retained.
func break_equivalence(id: String,
		event: String) -> Dictionary:
	if not citizens.has(id) \
			or not BREAKING_EVENTS.has(event):
		return {"standing": "refused_breaking"}
	var c: Dictionary = citizens[id]
	if event == "death" and not bool(c["alive"]):
		return {"standing": "already_broken_no_duplicate"}
	if (c["broken_events"] as Array).has(event):
		return {"standing": "already_broken_no_duplicate"}
	c["broken_events"].append(event)
	var ended_roles: Array = []
	var erased_roles: Array = []
	for role_id in roles:
		var role: Dictionary = roles[role_id]
		if str(role["holder"]) != id:
			continue
		role["broken_by"] = event
		ended_roles.append(role_id)
		if event in ["death", "departure"]:
			role["holder"] = ""
			role["vacant"] = true
			role["suspended"] = false
			if str(role["purpose"]) == "noble_position" \
					and event == "death" \
					and LANDED_POSITIONS.has(
						str(c["noble_position"])):
				role["erased"] = true
				erased_roles.append(role_id)
		else:
			role["suspended"] = true
			role["vacant"] = true
	var ended_memberships: Array = []
	var ended_claims: Array = []
	if event == "injury":
		c["injured"] = true
	elif event == "mood_change":
		c["mood"] = "tantrum"
	elif event == "departure":
		c["present"] = false
	elif event == "death":
		c["alive"] = false
		c["present"] = false
	if event in ["death", "departure"]:
		if str(c["squad"]) != "":
			ended_memberships.append("squad_" + str(c["squad"]))
		for burrow in c["burrows"]:
			ended_memberships.append("burrow_" + str(burrow))
		if str(c["noble_position"]) != "":
			ended_memberships.append(
				"noble_" + str(c["noble_position"]))
		ended_claims = (c["claims"] as Array).duplicate()
		c["ended_memberships"] = ended_memberships.duplicate()
		c["ended_claims"] = ended_claims.duplicate()
		c["squad"] = ""
		c["burrows"] = []
		c["claims"] = []
		if event == "death" and LANDED_POSITIONS.has(
				str(c["noble_position"])):
			c["noble_position"] = ""
	surfaced.append({
		"channel": "equivalence_breaking",
		"citizen": id, "event": event,
		"standing": "equivalence_broken",
		"ended_roles": ended_roles.duplicate(),
	})
	return {
		"standing": "equivalence_broken",
		"event": event, "citizen": id,
		"ended_roles": ended_roles,
		"erased_roles": erased_roles,
		"ended_memberships": ended_memberships,
		"ended_claims": ended_claims,
		"relationships_retained_as_history":
			(c["relationships"] as Array).duplicate(),
		"membership_retained": event in
			["injury", "mood_change"],
	}


## A substitute fills a vacated role only, keeps their
## own skill, relationships and claims, and the loss
## against the original is named per substitution.
## Below the role minimum, unappointed for a noble
## position, or an erased landed position: the role
## stays vacant rather than accept the substitution.
func substitute(role_id: String, substitute_id: String,
		appointed: bool = false) -> Dictionary:
	if not roles.has(role_id) \
			or not citizens.has(substitute_id):
		return {"standing": "refused_substitution"}
	var role: Dictionary = roles[role_id]
	var sub: Dictionary = citizens[substitute_id]
	if bool(role["erased"]):
		return {"standing": "refused_position_erased",
			"vacant": true}
	if not bool(role["vacant"]):
		return {"standing": "refused_role_not_vacant",
			"vacant": false}
	if not bool(sub["alive"]) or not bool(sub["present"]) \
			or bool(sub["injured"]) \
			or str(sub["mood"]) in ["tantrum", "insane"]:
		return {"standing": "refused_substitute_unavailable",
			"vacant": true}
	var purpose := str(role["purpose"])
	if purpose == "noble_position" and not appointed:
		surfaced.append({
			"channel": "substitution_check",
			"role": role_id, "substitute": substitute_id,
			"standing": "noble_substitution_needs_appointment",
		})
		return {
			"standing": "refused_noble_needs_appointment",
			"vacant": true,
		}
	var skill := str(role["required_skill"])
	if skill != "":
		if purpose == "labour" \
				and not (sub["labors"] as Array).has(skill):
			return {
				"standing": "refused_labor_not_enabled",
				"vacant": true,
			}
		if int(sub["skills"].get(skill, 0)) \
				< int(role["minimum_level"]):
			return {
				"standing": "refused_below_minimum_stays_vacant",
				"vacant": true,
				"substitute_level":
					int(sub["skills"].get(skill, 0)),
				"minimum_level": int(role["minimum_level"]),
			}
	var original_id := str(role["original_holder"])
	var losses: Array = []
	if citizens.has(original_id):
		var original: Dictionary = citizens[original_id]
		if skill != "":
			var delta := int(original["skills"].get(skill, 0)) \
				- int(sub["skills"].get(skill, 0))
			if delta != 0:
				losses.append("skill_" + skill
					+ "_delta_" + str(delta))
		if original["relationships"] != sub["relationships"]:
			losses.append("relationships_not_inherited")
		if not (original["ended_claims"] as Array).is_empty() \
				or original["claims"] != sub["claims"]:
			losses.append("claims_not_inherited")
		if str(original["mood"]) != str(sub["mood"]):
			losses.append("mood_difference")
		if str(original["history"]) != str(sub["history"]):
			losses.append("history_difference")
	var own_skills_before: Dictionary = \
		(sub["skills"] as Dictionary).duplicate(true)
	var own_relationships_before: Array = \
		(sub["relationships"] as Array).duplicate()
	var own_claims_before: Array = \
		(sub["claims"] as Array).duplicate()
	role["holder"] = substitute_id
	role["substitute"] = substitute_id
	role["vacant"] = false
	role["suspended"] = false
	role["losses"] = losses.duplicate()
	return {
		"standing": "substituted_near_equivalent"
			if not losses.is_empty()
			else "substituted_exact_for_purpose",
		"role": role_id, "substitute": substitute_id,
		"original": original_id, "vacant": false,
		"losses": losses,
		"inherited_skill": sub["skills"] != own_skills_before,
		"inherited_relationships":
			sub["relationships"] != own_relationships_before,
		"inherited_claims":
			sub["claims"] != own_claims_before,
		"substitute_is_original": false,
	}


## An arrival counts as 1 head replacing 1 departed
## head for population purposes only; history, skill
## and relationship differences are named, never
## erased as a replacement without loss.
func arrival_counts_as_departed(arrival_id: String,
		departed_id: String) -> Dictionary:
	if not citizens.has(arrival_id) \
			or not citizens.has(departed_id):
		return {"standing": "unknown", "counts_as": false}
	var arrival: Dictionary = citizens[arrival_id]
	var departed: Dictionary = citizens[departed_id]
	if not bool(arrival["alive"]) \
			or not bool(arrival["present"]):
		return {"standing": "broken", "counts_as": false}
	var differing := _differing(arrival, departed, "")
	for skill in departed["skills"]:
		if int(arrival["skills"].get(skill, 0)) \
				!= int(departed["skills"][skill]):
			differing.append("skill_" + str(skill))
	return {
		"standing": "counts_for_headcount_only",
		"counts_as": true,
		"fungible_scope": "population_count_only",
		"replacement_without_loss": false,
		"differing_fields": differing,
	}


func cross_boundary(id: String,
		boundary: String) -> Dictionary:
	if not citizens.has(id) \
			or not BOUNDARIES.has(boundary):
		return {"standing": "refused_boundary"}
	var c: Dictionary = citizens[id]
	var held: Array = []
	for role_id in roles:
		if str(roles[role_id]["holder"]) == id:
			held.append(role_id)
	return {
		"standing": "equivalence_preserved",
		"boundary": boundary, "citizen": id,
		"alive": bool(c["alive"]),
		"present": bool(c["present"]),
		"broken_events":
			(c["broken_events"] as Array).duplicate(),
		"held_roles": held,
		"ended_memberships":
			(c["ended_memberships"] as Array).duplicate(),
		"ungranted_outcomes_invented": false,
	}


func save_state() -> Dictionary:
	return {
		"citizens": citizens.duplicate(true),
		"roles": roles.duplicate(true),
		"surfaced": surfaced.duplicate(true),
	}


func load_state(state: Dictionary) -> void:
	citizens = (state.get("citizens", {}) as Dictionary) \
		.duplicate(true)
	roles = (state.get("roles", {}) as Dictionary) \
		.duplicate(true)
	surfaced = (state.get("surfaced", []) as Array) \
		.duplicate(true)
