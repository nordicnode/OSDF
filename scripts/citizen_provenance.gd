class_name CitizenProvenance
extends RefCounted

## Prompt 17.25 sole owner: citizen provenance forms --
## parentage, migration origin and inherited-versus-
## acquired traits. Prompt 17.24 owns the host surface
## and is cited, restated none and not edited;
## neighbours 17.23 and 17.24 are cited and not
## re-audited; provenance records cite the single
## Prompt 70.43 template and never redefine it;
## subordinate registers 140.28 and 444.25 are cited
## by label only. Built before 70.43, rows are interim,
## PARTIAL naming 70.43.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Relationship -- kin relationships are seen
## on the relationships screen from the dwarf profile;
## familial relationships do not require the dwarves
## to be in your fortress; children are described by
## sex and birth order (eldest son, second eldest
## daughter and so on), even twins have an older and a
## younger, and a child might not be in the fortress;
## known parents and grandparents appear, separated
## by generation; siblings who share only 1 parent
## are half-brother or half-sister (new in 0.47);
## aunts, uncles, nieces, nephews and cousins appear
## when known, and migrants, especially monarchs, can
## arrive with long lists of distant relatives; the
## death of a parent, child or spouse gives unhappy
## thoughts. Immigration -- immigration is people from
## another site of your home civilization moving into
## your fortress, arriving in groups once per season
## with a notification, spawning at the map edge and
## marching to the nearest meeting hall, often with
## children, pets and livestock; each migrant can
## arrive with a wide collection of skills, experience
## as high as Legendary, and equipment matching those
## skills; some immigrants are historical figures who
## come with skills representing their history and
## wounds suffered during world generation.
## Personality facet -- facets determine how a creature
## acts, values or beliefs determine what they
## believe, each facet runs 0 to 100 and each belief
## -50 to 50, facets are influenced by species and
## beliefs by cultural values, beliefs and facets
## together dictate needs, and memories may change
## facets and beliefs over time.
##
## PARTIAL: whether origin, derivation chain, source
## attribution, copied-versus-original status,
## inherited-versus-acquired split, provenance loss
## and forgery detection, and lineage persistence
## across death, legends, save/load, retire,
## transform, transfer and mode-transfer are recorded
## at all in genuine 0.47.05 is not staged, so those
## rows are interim and project-chosen, non-classic,
## behind the 1 open row
## VERIFY-48.23-17-25-provenance. The genuine-pinned
## kin labels with birth order, known parents and
## grandparents separated by generation, half-sibling
## for 1 shared parent, kin outside the fortress,
## seasonal group arrival from another site of the
## home civilization with notification, migrant skills
## up to Legendary with matching equipment, historical
## migrants carrying skills and wounds from their
## history, facet range 0 to 100, belief range -50 to
## 50, species influence on facets, cultural influence
## on beliefs, and memories changing facets and
## beliefs are kept faithful and never silently
## repaired. Owner not yet wired live into the
## fortress loop; no FULL claim, FULL remains 0.

const PROMPT_OWNER := "17.25"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-48.23-17-25-provenance"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.43"
const HOST_CITED := "17.24"
const NEIGHBOURS_CITED: Array[String] = ["17.23", "17.24"]
const REGISTERS_CITED: Array[String] = ["140.28", "444.25"]

const SURFACES: Array[String] = [
	"needs_mood", "migration_arrival_departure",
	"death_cleanup", "squad_burrow_membership",
]
const PROVENANCE_FORMS: Array[String] = [
	"origin_derivation_chain", "source_attribution",
	"copied_versus_original",
	"inherited_versus_acquired",
	"provenance_loss_forgery",
	"lineage_persistence_save_transform_transfer",
]
const VARIANTS: Array[String] = [
	"original", "copied", "inherited", "acquired",
	"forged", "provenance_lost", "unknown",
]
const IDENTITY_STATES: Array[String] = [
	"original", "copied", "forged", "unverifiable",
]
const BOUNDARIES: Array[String] = [
	"save_load", "retire", "transform", "transfer",
	"mode_transfer",
]
## Possible rows, printed; every other surface by form
## pair prints as impossible, never omitted. A dead
## citizen is not copied: the copied lineage record is
## the legends record, rowed under persistence, so
## death cleanup has no copied-versus-original row of
## its own. Squad and burrow membership is granted by
## its assigning order or system, neither an inherited
## trait nor an acquired trait, so membership has no
## inherited-versus-acquired row. Every other pair is
## reachable.
const POSSIBLE := {
	"needs_mood": [
		"origin_derivation_chain", "source_attribution",
		"copied_versus_original",
		"inherited_versus_acquired",
		"provenance_loss_forgery",
		"lineage_persistence_save_transform_transfer",
	],
	"migration_arrival_departure": [
		"origin_derivation_chain", "source_attribution",
		"copied_versus_original",
		"inherited_versus_acquired",
		"provenance_loss_forgery",
		"lineage_persistence_save_transform_transfer",
	],
	"death_cleanup": [
		"origin_derivation_chain", "source_attribution",
		"inherited_versus_acquired",
		"provenance_loss_forgery",
		"lineage_persistence_save_transform_transfer",
	],
	"squad_burrow_membership": [
		"origin_derivation_chain", "source_attribution",
		"copied_versus_original",
		"provenance_loss_forgery",
		"lineage_persistence_save_transform_transfer",
	],
}
const FACET_MINIMUM := 0
const FACET_MAXIMUM := 100
const BELIEF_MINIMUM := -50
const BELIEF_MAXIMUM := 50

const HAZARDS := {
	"forged_arrival_identity_accepted_as_genuine":
		"repaired_forged_identity_detected_surfaced_never_genuine_descent",
	"copied_identity_collapsed_with_original":
		"repaired_copy_generation_recorded_copied_distinct_from_original",
	"inherited_conflated_with_acquired":
		"repaired_per_trait_source_inherited_distinct_from_acquired",
	"parentage_invented_where_unknown":
		"repaired_unknown_parentage_explicit_never_invented",
	"lineage_silently_lost_at_death_save_or_transform":
		"repaired_loss_represented_as_loss_distinct_from_unknown",
	"membership_derived_from_family_grouping":
		"repaired_membership_from_assigning_order_only",
}

var citizens: Dictionary = {}
var surfaced: Array = []


static func _possible(surface: String, form: String) -> bool:
	return (POSSIBLE.get(surface, []) as Array).has(form)


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	for surface in SURFACES:
		for form in PROVENANCE_FORMS:
			rows += 1
			if _possible(surface, form):
				possible += 1
	return {
		"surfaces": SURFACES.size(),
		"provenance_forms": PROVENANCE_FORMS.size(),
		"variants": VARIANTS.size(),
		"boundaries": BOUNDARIES.size(),
		"rows": rows,
		"possible_rows": possible,
		"impossible_rows": rows - possible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 6,
		"identity_states": IDENTITY_STATES.size(),
	}


static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not PROVENANCE_FORMS.has(form):
		return {}
	var possible := _possible(surface, form)
	return {
		"surface": surface,
		"provenance_form": form,
		"variants": VARIANTS.duplicate(),
		"boundaries": BOUNDARIES.duplicate(),
		"possible": possible,
		"thing_and_provenance_classes":
			surface + "_citizen_parentage_migration_trait_skill_belief_membership"
			if possible else "impossible",
		"origin_event_and_source_attribution":
			"birth_or_arrival_event_with_parent_birthplace_origin_site_and_group_named_per_step"
			if possible else "impossible",
		"derivation_chain_steps":
			"each_step_source_and_generation_named_no_blanket_origin"
			if possible else "impossible",
		"copied_versus_original":
			"original_copied_forged_unverifiable_distinct_copy_generation_recorded"
			if possible else "impossible",
		"inherited_versus_acquired":
			"inherited_source_named_per_trait_acquired_from_fortress_experience_distinct"
			if possible else "impossible",
		"provenance_loss_and_forgery":
			"loss_represented_as_loss_forgery_detected_and_surfaced_unknown_distinct_from_both"
			if possible else "impossible",
		"lineage_persistence":
			"save_load_retire_transform_transfer_mode_transfer_preserve_exactly_rowed_lineage"
			if possible else "impossible",
		"unknown_unattributable":
			"explicit_unknown_parentage_or_origin_never_invented_never_silent_continuity"
			if possible else "impossible",
		"identities_generations_sequences":
			"citizen_parent_family_birthplace_migration_trait_skill_belief_membership_identities_arrival_sequence_generation"
			if possible else "impossible",
		"feedback_surface":
			"relationships_screen_parentage_origin_and_trait_split_where_row_grants_surface_no_interim_as_classic"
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
	if int(c["rows"]) != 24 or int(c["possible_rows"]) != 22 \
			or int(c["impossible_rows"]) != 2:
		problems.append("census_counts")
	for surface in SURFACES:
		for form in PROVENANCE_FORMS:
			var r := row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["derivation_chain_steps"]) == "" \
					or str(r["lineage_persistence"]) == "":
				problems.append("row_" + surface)
				return problems
	if _possible("death_cleanup", "copied_versus_original") \
			or _possible("squad_burrow_membership",
				"inherited_versus_acquired") \
			or not _possible("migration_arrival_departure",
				"copied_versus_original") \
			or not _possible("needs_mood",
				"inherited_versus_acquired"):
		problems.append("provenance_forms_distinct")
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"original_birth_parentage_and_family_chain",
			"copied_and_forged_arrival_identity_detected",
			"inherited_versus_acquired_trait_skill_belief",
			"unknown_parentage_explicit_never_invented",
			"provenance_lost_distinct_from_unknown",
			"death_transform_save_lineage_persistence"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"forged_identity_never_accepted_as_genuine",
				"copied_never_collapsed_with_original",
				"inherited_never_conflated_with_acquired",
				"unknown_parentage_never_invented",
				"lineage_loss_never_silent_or_unknown",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


func _new_citizen(id: String) -> Dictionary:
	return {
		"id": id, "alive": true, "present": true,
		"parents": [], "parentage_known": false,
		"birthplace": "", "origin_site": "",
		"arrival_group": "", "arrival_sequence": 0,
		"generation": 0, "identity_state": "original",
		"copy_generation": 0, "derivation_chain": [],
		"traits": {}, "skills": {}, "beliefs": {},
		"squad": "", "burrows": [],
		"membership_source": "", "spouse": "",
		"birth_order": 0, "form": "dwarf",
		"legends_record": {}, "lost_fields": [],
		"departed": false,
	}


## Birth in the fortress: original identity, parents
## and birthplace attributed, generation 1 past the
## parents, derivation chain step recorded. Empty
## parents means explicit unknown, never invented.
func record_birth(id: String, parents: Array,
		birthplace: String, birth_order: int = 1) -> Dictionary:
	if id == "" or citizens.has(id) or birth_order < 1:
		return {"standing": "refused_birth"}
	var c := _new_citizen(id)
	c["parents"] = parents.duplicate()
	c["parentage_known"] = not parents.is_empty()
	c["birthplace"] = birthplace
	c["origin_site"] = birthplace
	c["birth_order"] = birth_order
	var generation := 0
	for parent in parents:
		if citizens.has(parent):
			generation = maxi(generation,
				int(citizens[parent]["generation"]) + 1)
	c["generation"] = generation
	c["derivation_chain"] = [{
		"step": "birth", "source": birthplace,
		"parents": parents.duplicate(),
		"generation": generation,
	}]
	citizens[id] = c
	return {
		"standing": "born_original",
		"identity_state": "original",
		"parentage_known": c["parentage_known"],
		"parentage": parents.duplicate()
			if c["parentage_known"] else "unknown",
		"generation": generation,
		"birth_order": birth_order,
	}


## Migration arrival from another site of the home
## civilization, in a seasonal group. Original,
## copied, forged and unverifiable identity records
## stay distinct: copied carries its copy generation,
## forged is detected and surfaced and never accepted
## as genuine descent, unverifiable parentage and
## origin stay explicit unknown. Migrant skills
## representing their history are recorded as
## pre-arrival acquired, never inherited.
func record_arrival(id: String, origin_site: String,
		group: String, identity_state: String = "original",
		parents: Array = [], skills: Dictionary = {},
		copy_generation: int = 0) -> Dictionary:
	if id == "" or citizens.has(id) \
			or not IDENTITY_STATES.has(identity_state) \
			or copy_generation < 0:
		return {"standing": "refused_arrival"}
	if identity_state == "copied" and copy_generation < 1:
		return {"standing": "refused_copy_without_generation"}
	if identity_state == "original" and copy_generation != 0:
		return {"standing": "refused_original_with_copy_generation"}
	var c := _new_citizen(id)
	c["origin_site"] = origin_site
	c["birthplace"] = origin_site
	c["arrival_group"] = group
	c["arrival_sequence"] = citizens.size() + 1
	c["identity_state"] = identity_state
	c["copy_generation"] = copy_generation
	if identity_state == "unverifiable":
		c["parents"] = []
		c["parentage_known"] = false
	else:
		c["parents"] = parents.duplicate()
		c["parentage_known"] = not parents.is_empty()
	for skill in skills:
		c["skills"][skill] = {
			"level": str(skills[skill]),
			"provenance": "acquired_before_arrival",
			"source": "history_at_" + origin_site,
		}
	c["derivation_chain"] = [{
		"step": "migration_arrival", "source": origin_site,
		"group": group, "identity_state": identity_state,
		"copy_generation": copy_generation,
	}]
	citizens[id] = c
	var genuine := identity_state == "original"
	if identity_state == "forged":
		surfaced.append({
			"channel": "arrival_identity_check",
			"citizen": id, "identity_state": "forged",
			"standing": "forged_identity_detected",
		})
	return {
		"standing": "arrived_" + identity_state,
		"identity_state": identity_state,
		"accepted_as_genuine": genuine,
		"copy_generation": copy_generation,
		"parentage": c["parents"].duplicate()
			if c["parentage_known"] else "unknown",
		"origin_site": origin_site, "group": group,
		"skills_recorded": skills.size(),
	}


## Kin label from recorded parentage only. Sharing 2
## parents is sibling, sharing exactly 1 is
## half-sibling (new in 0.47), parent and child are
## directional, grandparent is 2 generations up, and
## no recorded chain is unknown, never invented kin.
func kin_label(a: String, b: String) -> String:
	if not citizens.has(a) or not citizens.has(b) or a == b:
		return "unknown"
	var ca: Dictionary = citizens[a]
	var cb: Dictionary = citizens[b]
	if str(ca["spouse"]) == b:
		return "spouse"
	if (ca["parents"] as Array).has(b):
		return "parent"
	if (cb["parents"] as Array).has(a):
		return "child"
	for parent in ca["parents"]:
		if citizens.has(parent) \
				and (citizens[parent]["parents"] as Array).has(b):
			return "grandparent"
	for parent in cb["parents"]:
		if citizens.has(parent) \
				and (citizens[parent]["parents"] as Array).has(a):
			return "grandchild"
	var shared := 0
	for parent in ca["parents"]:
		if (cb["parents"] as Array).has(parent):
			shared += 1
	if shared >= 2:
		return "sibling"
	if shared == 1:
		return "half_sibling"
	if not bool(ca["parentage_known"]) \
			or not bool(cb["parentage_known"]):
		return "unknown"
	return "unrelated_recorded"


## One trait, skill aptitude or belief with its own
## provenance. Inherited requires a named lineage
## source and generation; acquired requires a named
## experience source. Re-recording the same name
## under the other kind is refused as conflation,
## never merged. Facets run 0 to 100, beliefs -50 to
## 50; out-of-range values are refused, not clamped.
func record_trait(id: String, kind: String, name: String,
		provenance: String, source: String, value: int,
		generation: int = 0) -> Dictionary:
	if not citizens.has(id) or name == "" or source == "" \
			or provenance not in ["inherited", "acquired"] \
			or kind not in ["trait", "skill", "belief"]:
		return {"standing": "refused_trait"}
	if kind == "trait" and (value < FACET_MINIMUM
			or value > FACET_MAXIMUM):
		return {"standing": "refused_facet_out_of_range"}
	if kind == "belief" and (value < BELIEF_MINIMUM
			or value > BELIEF_MAXIMUM):
		return {"standing": "refused_belief_out_of_range"}
	if provenance == "inherited" and generation < 1:
		return {"standing": "refused_inherited_without_generation"}
	var bucket: Dictionary = citizens[id][
		"traits" if kind == "trait"
		else "skills" if kind == "skill" else "beliefs"]
	if bucket.has(name):
		if str(bucket[name]["provenance"]) != provenance:
			surfaced.append({
				"channel": "trait_provenance_check",
				"citizen": id, "name": name,
				"standing": "inherited_acquired_conflation_refused",
			})
			return {"standing": "refused_conflation",
				"kept": str(bucket[name]["provenance"])}
		return {"standing": "already_recorded_no_duplicate"}
	bucket[name] = {
		"value": value, "provenance": provenance,
		"source": source, "generation": generation,
	}
	return {
		"standing": "recorded", "kind": kind, "name": name,
		"provenance": provenance, "source": source,
		"generation": generation,
	}


## A claimed parent is checked against the recorded
## chain. A claim contradicting recorded parentage is
## forged attribution, detected and surfaced, distinct
## from genuine descent; a claim where parentage is
## unknown stays unverifiable, never promoted.
func claim_parentage(id: String, claimed_parent: String) -> Dictionary:
	if not citizens.has(id) or claimed_parent == "":
		return {"standing": "refused_claim"}
	var c: Dictionary = citizens[id]
	if not bool(c["parentage_known"]):
		return {"standing": "unverifiable_unknown_parentage",
			"accepted_as_genuine": false}
	if (c["parents"] as Array).has(claimed_parent):
		return {"standing": "genuine_descent_confirmed",
			"accepted_as_genuine": true}
	surfaced.append({
		"channel": "parentage_check", "citizen": id,
		"claimed_parent": claimed_parent,
		"standing": "forged_attribution_detected",
	})
	return {"standing": "forged_attribution_detected",
		"accepted_as_genuine": false,
		"recorded_parents": c["parents"].duplicate()}


## Copying an identity record makes a copy, generation
## 1 past the source, distinct from the original; the
## original is untouched and never overwritten.
func copy_identity(source_id: String, copy_id: String) -> Dictionary:
	if not citizens.has(source_id) or copy_id == "" \
			or citizens.has(copy_id):
		return {"standing": "refused_copy"}
	var source: Dictionary = citizens[source_id]
	var c := _new_citizen(copy_id)
	c["parents"] = source["parents"].duplicate()
	c["parentage_known"] = source["parentage_known"]
	c["birthplace"] = source["birthplace"]
	c["origin_site"] = source["origin_site"]
	c["generation"] = source["generation"]
	c["identity_state"] = "copied"
	c["copy_generation"] = int(source["copy_generation"]) + 1
	c["derivation_chain"] = source["derivation_chain"].duplicate(true)
	c["derivation_chain"].append({
		"step": "identity_copy", "source": source_id,
		"copy_generation": c["copy_generation"],
	})
	citizens[copy_id] = c
	return {
		"standing": "copied", "identity_state": "copied",
		"copy_generation": c["copy_generation"],
		"original_untouched":
			str(citizens[source_id]["identity_state"])
				== str(source["identity_state"]),
		"accepted_as_genuine": false,
	}


## Membership derives from its assigning order or
## system only. Family or migration grouping grants
## no membership, and an assignment naming a family
## source is refused and surfaced.
func assign_membership(id: String, squad: String,
		burrows: Array, assigning_order: String) -> Dictionary:
	if not citizens.has(id) or assigning_order == "":
		return {"standing": "refused_membership"}
	if assigning_order in ["family", "migration_group",
			"parentage", "inherited"]:
		surfaced.append({
			"channel": "membership_check", "citizen": id,
			"standing": "membership_not_derived_from_family",
		})
		return {"standing": "refused_family_derived_membership"}
	citizens[id]["squad"] = squad
	citizens[id]["burrows"] = burrows.duplicate()
	citizens[id]["membership_source"] = assigning_order
	citizens[id]["derivation_chain"].append({
		"step": "membership_assignment",
		"source": assigning_order, "squad": squad,
		"burrows": burrows.duplicate(),
	})
	return {
		"standing": "assigned", "squad": squad,
		"burrows": burrows.duplicate(),
		"membership_source": assigning_order,
	}


## Death cleanup: lineage, family links and
## attribution persist into the legends record and
## descendants keep referencing the dead citizen;
## live membership and present state are what is
## lost, named as lost, never silent.
func record_death(id: String) -> Dictionary:
	if not citizens.has(id) or not bool(citizens[id]["alive"]):
		return {"standing": "refused_death"}
	var c: Dictionary = citizens[id]
	c["alive"] = false
	c["present"] = false
	var lost: Array[String] = []
	if str(c["squad"]) != "" or not (c["burrows"] as Array).is_empty():
		lost.append("live_squad_burrow_membership")
	lost.append("live_needs_and_mood_state")
	c["squad"] = ""
	c["burrows"] = []
	c["legends_record"] = {
		"parents": c["parents"].duplicate(),
		"parentage_known": c["parentage_known"],
		"birthplace": c["birthplace"],
		"origin_site": c["origin_site"],
		"generation": c["generation"],
		"identity_state": c["identity_state"],
		"derivation_chain": c["derivation_chain"].duplicate(true),
	}
	c["derivation_chain"].append({
		"step": "death", "source": "legends_record",
		"lost": lost.duplicate(),
	})
	var descendants := 0
	for other in citizens:
		if (citizens[other]["parents"] as Array).has(id):
			descendants += 1
	return {
		"standing": "dead_lineage_in_legends",
		"legends_parents": c["legends_record"]["parents"].duplicate(),
		"descendants_referencing": descendants,
		"lost_named": lost,
		"lineage_persisted": true,
	}


## Transformation keeps ancestry: the transformed
## citizen keeps parents, origin, generation and
## chain, with the transform as a new step, distinct
## from a fresh original with no ancestry.
func transform(id: String, new_form: String) -> Dictionary:
	if not citizens.has(id) or new_form == "" \
			or not bool(citizens[id]["alive"]):
		return {"standing": "refused_transform"}
	var c: Dictionary = citizens[id]
	var old_form := str(c["form"])
	c["form"] = new_form
	c["derivation_chain"].append({
		"step": "transform", "source": old_form,
		"form": new_form,
	})
	return {
		"standing": "transformed_ancestry_kept",
		"form": new_form,
		"parents_kept": c["parents"].duplicate(),
		"generation_kept": int(c["generation"]),
		"identity_state": str(c["identity_state"]),
		"fresh_original": false,
	}


## Provenance loss is represented as loss: the field
## is named in lost_fields and reads back as lost,
## distinct from unknown (never recorded) and from
## silent continuity (pretending it still holds).
func lose_provenance(id: String, field: String) -> Dictionary:
	if not citizens.has(id) or field == "":
		return {"standing": "refused_loss"}
	var c: Dictionary = citizens[id]
	if (c["lost_fields"] as Array).has(field):
		return {"standing": "already_lost_no_duplicate"}
	c["lost_fields"].append(field)
	if field == "parentage":
		c["parents"] = []
		c["parentage_known"] = false
	c["derivation_chain"].append({
		"step": "provenance_loss", "source": field,
	})
	surfaced.append({
		"channel": "provenance_loss", "citizen": id,
		"field": field, "standing": "loss_represented_as_loss",
	})
	return {
		"standing": "lost", "field": field,
		"reads_back_as": "lost_not_unknown",
		"lost_fields": c["lost_fields"].duplicate(),
	}


func provenance_state(id: String, field: String) -> String:
	if not citizens.has(id):
		return "unknown"
	var c: Dictionary = citizens[id]
	if (c["lost_fields"] as Array).has(field):
		return "lost"
	if field == "parentage" and not bool(c["parentage_known"]):
		return "unknown"
	return "recorded"


## Boundary crossing preserves exactly the rowed
## lineage: save/load, retire, transform, transfer
## and mode-transfer neither invent ungranted
## ancestry nor drop recorded or lost fields.
func cross_boundary(id: String, boundary: String) -> Dictionary:
	if not citizens.has(id) or not BOUNDARIES.has(boundary):
		return {"standing": "refused_boundary"}
	var c: Dictionary = citizens[id]
	return {
		"standing": "lineage_preserved",
		"boundary": boundary,
		"parents": c["parents"].duplicate(),
		"parentage_known": c["parentage_known"],
		"origin_site": c["origin_site"],
		"generation": int(c["generation"]),
		"identity_state": str(c["identity_state"]),
		"copy_generation": int(c["copy_generation"]),
		"lost_fields": c["lost_fields"].duplicate(),
		"chain_steps": (c["derivation_chain"] as Array).size(),
		"ungranted_outcomes_invented": false,
	}


func save_state() -> Dictionary:
	return {
		"citizens": citizens.duplicate(true),
		"surfaced": surfaced.duplicate(true),
	}


func load_state(state: Dictionary) -> void:
	citizens = (state.get("citizens", {}) as Dictionary).duplicate(true)
	surfaced = (state.get("surfaced", []) as Array).duplicate(true)
