class_name PanelEquivalenceForms
extends RefCounted

## Prompt 16.29 sole owner: panel equivalence
## forms -- room/zone equivalence, furnishing
## substitution and value/function loss, the
## equivalence layer only. Distinct file/class
## from Prompt 16 InspectionModes
## (inspection_modes.gd), Prompt 16.1
## ViewModeActions (view_mode_actions.gd),
## Prompt 16.2 nearest-creature selection
## (inspection_modes.gd), Prompt 16.3
## BuildingContents (building_contents.gd),
## Prompt 16.4 ViewCreatureSubviews
## (view_creature_subviews.gd), Prompt 16.5
## ViewUnitDisclosure
## (view_unit_disclosure.gd), Prompt 16.6
## PanelSubjectInvalidation
## (panel_subject_invalidation.gd), Prompt
## 16.7 PanelFactProvenance
## (panel_fact_provenance.gd), Prompt 16.8
## ProfileIdentityContinuity
## (profile_identity_continuity.gd), Prompt
## 16.9 ThoughtPanelProvenance
## (thought_panel_provenance.gd), Prompt
## 16.10 BuildingMaterialPartitions
## (building_material_partitions.gd), Prompt
## 16.11 ObservableIntent
## (observable_intent.gd), Prompt 16.12
## PanelSubReferenceCleanup
## (panel_sub_reference_cleanup.gd), Prompt
## 16.13 BuildingExitFates
## (building_exit_fates.gd), Prompt 16.14
## BuildingPropertyPartitions
## (building_property_partitions.gd), Prompt
## 16.15 UnitPropertyPanel
## (unit_property_panel.gd), Prompt 16.16
## UnitPanelScaleTier
## (unit_panel_scale_tier.gd), Prompt 16.17
## BuildingContentsScale
## (building_contents_scale.gd), Prompt
## 16.18 PanelInvalidationPrecedence
## (panel_invalidation_precedence.gd), Prompt
## 16.19 RelationshipEdgeIdentity
## (relationship_edge_identity.gd), Prompt
## 16.20 ViewScreenKnowledgeCeilings
## (view_screen_knowledge_ceilings.gd),
## Prompt 16.21 BuildingLifecycleTransitions
## (building_lifecycle_transitions.gd),
## Prompt 16.22 UnitRecordAttribution
## (unit_record_attribution.gd), Prompt
## 16.23 PanelAbsenceForms
## (panel_absence_forms.gd), Prompt 16.24
## PanelSymmetryForms
## (panel_symmetry_forms.gd), Prompt 16.25
## PanelBoundaryForms
## (panel_boundary_forms.gd), Prompt 16.26
## PanelAggregationForms
## (panel_aggregation_forms.gd), Prompt
## 16.27 PanelFailureForms
## (panel_failure_forms.gd) and Prompt 16.28
## PanelProvenanceForms
## (panel_provenance_forms.gd), whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier panel
## equivalence-form owner existed.
## Cited never restated: host Prompt 16.28,
## the single equivalence record template
## 70.44 (a-N36: thing and equivalence
## classes, counts-as rule with its scope and
## purpose, fungible-versus-individual
## status, exact-versus-near-equivalence with
## the differing fields, substitution rules
## with per-substitution cost/loss,
## symmetry/transitivity of each equivalence
## relation citing round 44,
## equivalence-breaking events and their
## detection, equivalence persistence across
## save/load/retire/transform/transfer/
## mode-transfer, non-equivalence and
## unknown-equivalence representation, VERIFY
## status per row), subordinate registers
## 140.29 and 444.26 by label only, and
## fixture contract 6.14. This insert mints
## no rival equivalence vocabulary and prints
## only its own rows instantiating the 70.44
## template; built before 70.44 lands, its
## rows print labelled interim and the build
## reports PARTIAL naming 70.44. Equivalence,
## substitution and loss rules below are
## interim/project-chosen where unpinned,
## printed with identities so the Check can
## stage exact-equivalent, near-equivalent,
## overlapping, reassigned, resized and
## furnishing-removed cases concretely. No
## faithful quirk -- a near-equivalent room
## or furnishing silently satisfying a
## requirement at full value, overlapping or
## reassigned rooms retaining former
## equivalence, substitute occupants treated
## as the assigned owner, or value carried
## over after furnishing removal -- is
## silently preserved or fixed; each is ruled
## repaired interim below. PARTIAL naming
## the 1 open row
## VERIFY-49.22-16-29-equivalence (owner
## Prompt 16.29, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 equivalence classes,
## fungibility, counts-as scope, substitution
## cost/loss, near-equivalence, breaking and
## persistence for every row below are
## unpinned, no remembered classic behaviour
## is baked in, every interim row is interim,
## project-chosen and non-classic, and while
## the row is open this prompt and its
## consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live
## panel system.

const PROMPT_OWNER := "16.29"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-49.22-16-29-equivalence"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with equivalence forms at
# 3 steps interim. Standing, on substitution
# and across a boundary are 3 distinct rows,
# never merged, and no row inherits another
# row's fields.
const SURFACES: Array[String] = [
	"room_zone_definition_assignment",
	"value_calculation",
	"occupant_assignment",
	"panel_edits"]
const FORMS: Array[String] = [
	"equivalence_class_fungibility",
	"counts_as",
	"substitution_cost_loss",
	"near_vs_exact",
	"equivalence_breaking",
	"equivalence_persistence"]
const STEPS: Array[String] = [
	"standing", "on_substitution",
	"across_boundary"]
# Standing per surface and form interim.
# Impossible combinations print as
# impossible: an occupant is an individual,
# so no fungible occupant class can arise on
# the occupant surface, and a value is an
# outcome, never itself a substitute room or
# furnishing, so substitution cannot arise on
# the value surface; substitution loss is
# rowed where the substitute enters and the
# value is re-derived.
const MATRIX := {
	"room_zone_definition_assignment": {
		"equivalence_class_fungibility": "equivalence_class_definition",
		"counts_as": "counts_as_definition",
		"substitution_cost_loss": "substitution_loss_definition",
		"near_vs_exact": "near_exact_definition",
		"equivalence_breaking": "breaking_definition",
		"equivalence_persistence": "persistence_definition"},
	"value_calculation": {
		"equivalence_class_fungibility": "equivalence_class_value",
		"counts_as": "counts_as_value",
		"substitution_cost_loss": "impossible",
		"near_vs_exact": "near_exact_value",
		"equivalence_breaking": "breaking_value",
		"equivalence_persistence": "persistence_value"},
	"occupant_assignment": {
		"equivalence_class_fungibility": "impossible",
		"counts_as": "counts_as_occupant",
		"substitution_cost_loss": "substitution_loss_occupant",
		"near_vs_exact": "near_exact_occupant",
		"equivalence_breaking": "breaking_occupant",
		"equivalence_persistence": "persistence_occupant"},
	"panel_edits": {
		"equivalence_class_fungibility": "equivalence_class_edit",
		"counts_as": "counts_as_edit",
		"substitution_cost_loss": "substitution_loss_edit",
		"near_vs_exact": "near_exact_edit",
		"equivalence_breaking": "breaking_edit",
		"equivalence_persistence": "persistence_edit"}}
const SURFACE_ROWS := {
	"room_zone_definition_assignment": {
		"thing": "thing and equivalence classes interim: 1 room or zone definition by identity, its type and use, tile count, furnishing set by kind and quality, owner and requirement identities, value marker and overlap marker named",
		"counts_as": "counts-as rule interim: 2 rooms or zones count as equivalent only for 1 named purpose at a time, assignment, value, rent or need satisfaction, and only while type and use, tile count, furnishing set and owner all match for that purpose; equivalence for 1 purpose grants nothing for any other purpose",
		"fungible": "fungible-versus-individual interim: a room or zone is an individual thing and is never fungible; furnishing units of the same kind, material and quality with no individual claim or history are fungible for a furnishing requirement only, and a claimed or individually distinguished furnishing is individual",
		"near_exact": "exact-versus-near interim: exact equivalence requires type and use, tile count, furnishing set and owner all matching with no differing field; any 1 differing field makes the room or zone merely near-equivalent, the differing fields print by name, and a differing type or use, or a furnishing set missing the required function, is non-equivalent, never near",
		"substitution": "substitution cost and loss interim: a near-equivalent room or furnishing may substitute for a required 1 only where the required function is present; the substitute contributes its own actual value, never the required thing's value, the value shortfall and every function loss print as the per-substitution loss, and a substitute lacking the required function is refused rather than accepted at a loss",
		"breaking": "equivalence-breaking interim: overlap with another room or zone, reassignment, furnishing removal, resizing and owner change each end the former equivalence at that event; detection is at edit commit, on panel open and before value recalculation by re-checking type, tile count, furnishing set, owner and overlap, and value and assignment are re-derived under the rows, never carried over silently",
		"persistence": "equivalence persistence interim: save, load, retire, transform, transfer and mode transfer preserve each equivalence class, counts-as scope and purpose, substitution terms and broken marks exactly as rowed, or print the breaking point; no boundary upgrades near-equivalence to exact, heals a broken equivalence or back-fills unknown equivalence from resemblance",
		"display": "equivalence display interim: the panel states each room, zone and furnishing equivalence class, its value and function, the differing fields where near, and the loss on substitution"},
	"value_calculation": {
		"thing": "thing and equivalence classes interim: 1 room or zone value by identity with its value marker, the equivalence class of the room or zone it values, and the assignment, rent and need purposes that consume it named separately",
		"counts_as": "counts-as rule interim: rooms or zones equivalent for assignment are not automatically equivalent for value, rent or need satisfaction; a value counts as meeting a requirement only under a counts-as row for that exact purpose, and no value equivalence is borrowed from an assignment equivalence",
		"fungible": "fungible-versus-individual interim: a value is a derived marker of 1 individual room or zone and is never a fungible unit; equal values on 2 rooms do not make the rooms fungible or interchangeable",
		"near_exact": "exact-versus-near interim: exact value equivalence is the same value marker reached from matching type, tile count, furnishing set and owner; a near-equivalent room carries its own lower or differing value with the differing fields and the value difference printed, and its value is never rounded up to the required room's value",
		"substitution": "substitution cost and loss interim: no substitution cost or loss in words on this surface; a value never substitutes for a room, zone or furnishing, and where a substitute enters on another surface the value is re-derived from the substitute actually present with the shortfall printed there",
		"breaking": "equivalence-breaking interim: overlap, reassignment, furnishing removal, resizing and owner change break value equivalence with the room equivalence they fed; detection is before value recalculation, on panel open and on load, and value carried over after furnishing removal is a broken-equivalence row, never a standing value",
		"persistence": "equivalence persistence interim: save, load, retire, transform, transfer and mode transfer preserve value equivalence classes, counts-as purposes, value differences and broken marks exactly as rowed; no boundary re-values a near-equivalent room at the exact room's value or clears a broken mark",
		"display": "equivalence display interim: the panel states the value, the equivalence class it belongs to, the purpose it counts for, and any value difference or loss against the requirement"},
	"occupant_assignment": {
		"thing": "thing and equivalence classes interim: 1 occupant assignment by occupant, owner, user and room or zone identity, with the requirement the assignment satisfies and any substitute occupant named",
		"counts_as": "counts-as rule interim: an occupant counts as the assigned owner or user only for the named use purpose in the row; using a room never counts as owning it, and counts-as for use grants no claim, rent, need or mood equivalence beyond the row",
		"fungible": "fungible-versus-individual interim: no fungibility distinction in words on this surface; every occupant is an individual, no fungible occupant class exists, and 2 occupants are never interchangeable units",
		"near_exact": "exact-versus-near interim: the assigned owner or user in person is exact; a substitute occupant is at most near-equivalent for use, with the differing fields, claim, need and mood distinction printed, and a substitute with no rowed use right is non-equivalent, never near",
		"substitution": "substitution cost and loss interim: a substitute occupant may use the room or zone where rowed and is never treated as the assigned owner; the owner claim is unchanged, need satisfaction is credited to the actual user and not the owner, any mood or need distinction the substitution carries prints as its loss, and substitution never transfers the assignment itself",
		"breaking": "equivalence-breaking interim: reassignment, owner change, overlap, resizing and furnishing removal end any substitute occupant's counts-as standing at that event; detection is at assignment commit, on panel open and on load, and the former standing is re-derived under the rows, never carried over silently",
		"persistence": "equivalence persistence interim: save, load, retire, transform, transfer and mode transfer preserve occupant counts-as scope, substitution terms and broken marks exactly as rowed; no boundary upgrades a substitute occupant to owner or restores a broken standing",
		"display": "equivalence display interim: the panel states the assigned owner, the actual user where different, the purpose the user counts for, and the claim, need or mood loss on substitution"},
	"panel_edits": {
		"thing": "thing and equivalence classes interim: 1 panel edit by identity against named room, zone, furnishing, occupant, owner and requirement targets, with the equivalence it creates, changes or breaks named",
		"counts_as": "counts-as rule interim: an edit counts as establishing equivalence only for the purpose and scope its row names; an edit that makes 2 rooms equivalent for assignment establishes nothing for value, rent or need satisfaction without its own row",
		"fungible": "fungible-versus-individual interim: a panel edit is an individual act and is never fungible; applying a similar edit to another room is a new edit with its own equivalence outcome, never the same edit reused",
		"near_exact": "exact-versus-near interim: an edit producing a definition matching type, tile count, furnishing set and owner is exact; an edit differing in any of those fields produces a near-equivalent definition with the differing fields printed at commit, and an edit removing the required function produces a non-equivalent definition",
		"substitution": "substitution cost and loss interim: an edit substituting 1 furnishing or room for a required 1 prints the per-substitution value shortfall and function loss at commit and is refused where the required function would be absent; the loss is never silently absorbed into full value",
		"breaking": "equivalence-breaking interim: overlap, reassignment, furnishing removal, resizing and owner change edits break the former equivalence in the same commit that makes the change; detection is at edit commit by re-checking the rowed fields, and the broken mark prints with the edit, never discovered later as silent drift",
		"persistence": "equivalence persistence interim: save, load, retire, transform, transfer and mode transfer preserve the equivalence outcome of every edit, its scope, substitution loss and broken marks exactly as rowed; no boundary re-applies an edit as exact where it committed as near",
		"display": "equivalence display interim: the panel states the equivalence each edit establishes or breaks, its purpose, differing fields and substitution loss, at commit and on reopen"}}
const FORM_ROWS := {
	"equivalence_class_fungibility": {
		"template_form": "equivalence class and fungibility interim in 70.44 terms: thing and equivalence classes with fungible-versus-individual status, distinct from counts-as scope",
		"behaviour": "behaviour interim: every thing prints its equivalence class or no equivalence class recorded in words, fungible units are interchangeable only inside their class and purpose, individual things are never treated as fungible units, and a thing with no equivalence-class row is rejected"},
	"counts_as": {
		"template_form": "counts-as rule interim in 70.44 terms: the counts-as rule with its scope and purpose, distinct from the equivalence class itself",
		"behaviour": "behaviour interim: when X counts as Y prints with scope and purpose, counts-as never extends to a further thing or purpose without its own row, and a thing with no counts-as row is rejected"},
	"substitution_cost_loss": {
		"template_form": "substitution rule interim in 70.44 terms: substitution rules with per-substitution cost and loss, distinct from near-equivalence itself",
		"behaviour": "behaviour interim: every substitution prints its value shortfall and function loss or no substitution cost or loss in words where none applies, a substitute lacking the required function is refused, and a substitution claim with no cost or loss row is rejected"},
	"near_vs_exact": {
		"template_form": "near-versus-exact interim in 70.44 terms: exact-versus-near-equivalence with the differing fields, distinct from non-equivalence",
		"behaviour": "behaviour interim: exact requires no differing field, near prints every differing field, non-equivalent prints as non-equivalent and never as near, and near-equivalent never collapses with exact without a row"},
	"equivalence_breaking": {
		"template_form": "equivalence-breaking interim in 70.44 terms: equivalence-breaking events and their detection, distinct from persistence",
		"behaviour": "behaviour interim: overlap, reassignment, furnishing removal, resizing and owner change break equivalence at the event with detection stated, broken equivalence never collapses with persisting equivalence, and equivalence-breaking points are never unruled"},
	"equivalence_persistence": {
		"template_form": "equivalence persistence interim in 70.44 terms: persistence across save, load, retire, transform, transfer and mode transfer, with the outcome per boundary",
		"behaviour": "behaviour interim: exactly the rowed class, scope, substitution terms and broken marks survive each boundary or the breaking point prints, broken stays broken, near stays near, and unknown equivalence stays unknown, never back-filled from resemblance"}}
const SYMMETRY := "symmetry and transitivity interim, citing round 44: exact equivalence is symmetric and transitive only inside the same scope and purpose; near-equivalence differing fields are symmetric, but substitution acceptance is directional, a higher-value or fuller-function thing may substitute downward at a printed loss while the reverse is refused or loses more under its own row; near-equivalence never extends through an intermediate thing, losses compound per substitution step, and counts-as never transfers across purposes"
const UNKNOWN := "non-equivalence and unknown equivalence interim: a thing checked and found not equivalent prints non-equivalent with the deciding field named, a thing whose equivalence was never checked or whose deciding field is missing prints unknown equivalence with the missing field named, and broken equivalence prints broken with its breaking event; non-equivalent, unknown and broken are 3 distinct representations, none is presented as interchangeable or established equivalence"
const JOINT := "joint equivalence interim: joint claims compose row-by-row per surface, form and step, and any interaction between equivalences, such as 1 furnishing serving 2 overlapping rooms or a substitute occupant in a near-equivalent room, is its own row, never ordering accident"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of an equivalence only"
const HAZARDS := {
	"near_equivalent_satisfying_at_full_value": "repaired",
	"overlapping_reassigned_rooms_retaining_equivalence": "repaired",
	"substitute_occupants_treated_as_owner": "repaired",
	"value_carried_over_after_furnishing_removal": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"exact_equivalent_rooms_zones",
	"near_equivalent_furnishing_substitution",
	"overlapping_reassigned_resized",
	"furnishing_removed_value_loss",
	"save_load_transform_transfer_equivalence"]


static func equivalence_row(surface: String,
		form: String, step: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.44 equivalence tuple for 1 surface
	# crossed with 1 equivalence form at 1 step.
	# Host Prompt 16.28 cited, restated none.
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	if step not in STEPS:
		return {"standing": "rejected_unknown_step",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var impossible: bool = standing == "impossible"
	var behaviour := str(f["behaviour"])
	if impossible:
		behaviour = "impossible combination, printed as impossible interim: " \
			+ _impossible_reason(surface) \
			+ "; no equivalence behaviour is printed for an impossible row and no other row's behaviour is borrowed"
	elif step == "standing":
		behaviour += "; step standing interim: the equivalence class, counts-as scope, fungibility and exact-versus-near split stand as rowed while type, tile count, furnishing set, owner and overlap are unchanged"
	elif step == "on_substitution":
		behaviour += "; step on substitution interim: the substitute is accepted only where the required function is present, contributes its own actual value, and prints its value shortfall and function loss in the same step, never satisfying at full value"
	else:
		behaviour += "; step across boundary interim: save, load, retire, transform, transfer and mode transfer preserve the rowed equivalence exactly or print the breaking point, and never upgrade near to exact, heal broken or fill unknown at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"thing_equivalence_classes": str(s["thing"]) \
			+ (" (impossible combination, printed as impossible)" if impossible else ""),
		"standing": standing,
		"equivalence_form": str(f["template_form"]),
		"counts_as_rule_scope_purpose": str(s["counts_as"]),
		"fungible_vs_individual": str(s["fungible"]),
		"exact_vs_near_differing_fields": str(s["near_exact"]),
		"substitution_cost_loss": str(s["substitution"]),
		"symmetry_transitivity": SYMMETRY,
		"breaking_events_detection": str(s["breaking"]),
		"equivalence_persistence": str(s["persistence"]),
		"non_equivalence_unknown": UNKNOWN,
		"joint_equivalence": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed equivalence shows no invented counts-as claim, and no surface presents interim as classic, near-equivalent as exact, a substitute as the original, or unknown equivalence as established interchangeability",
		"template_cited": "70.44",
		"host_cited": "16.28",
		"parallel_registers_cited": "140.29 and 444.26 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func _impossible_reason(surface: String) -> String:
	if surface == "value_calculation":
		return "a value is a derived outcome, never itself a substitute room, zone or furnishing, so the substitution_cost_loss form cannot arise on the value calculation surface; substitution loss is rowed where the substitute enters and the value is re-derived from what is actually present"
	return "every occupant is an individual, so the equivalence_class_fungibility form cannot arise on the occupant assignment surface as a fungible class; a substitute occupant is rowed under substitution, never as a fungible unit"


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# exact-equivalent, near-equivalent-
	# furnishing, overlapping, reassigned,
	# resized and furnishing-removed rooms and
	# zones, save, load, transform and transfer
	# where rowed, with exact, fungible, near,
	# non-equivalent, substitution-at-loss and
	# broken cases as negative controls, never
	# a single undisturbed exact equivalent
	# alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged exact-equivalent, near-equivalent-furnishing, overlapping, reassigned, resized and furnishing-removed rooms and zones, taken across save, load, transform and transfer where rowed, with exact-equivalent, fungible, near-equivalent, non-equivalent, substitution-at-cost/loss and equivalence-broken cases as negative controls",
			"negative_assertions": [
				"a near-equivalent room or furnishing silently satisfies a requirement at full value",
				"an overlapping or reassigned room retains its former equivalence",
				"a substitute occupant is treated as the assigned owner",
				"value is carried over after furnishing removal",
				"near-equivalent collapses with exact, fungible units with individual things, non-equivalent with interchangeable, or broken equivalence with persisting equivalence without a row",
				"a thing has no equivalence-class or counts-as row, or a substitution claim has no cost or loss row",
				"equivalence-breaking points or equivalence outcomes are unruled, or a row lacks 70.44 fields",
				"rival vocabulary against 70.44, host 16.28 restated, or an interim equivalence rule is presented as classic"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var counts := {}
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var standing := str(equivalence_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var class_rows := 0
	var counts_as_rows := 0
	var substitution_rows := 0
	var near_exact_rows := 0
	var breaking_rows := 0
	var persistence_rows := 0
	for standing in counts:
		var n := int(counts[standing])
		if standing.begins_with("equivalence_class"):
			class_rows += n
		elif standing.begins_with("counts_as"):
			counts_as_rows += n
		elif standing.begins_with("substitution_loss"):
			substitution_rows += n
		elif standing.begins_with("near_exact"):
			near_exact_rows += n
		elif standing.begins_with("breaking"):
			breaking_rows += n
		elif standing.begins_with("persistence"):
			persistence_rows += n
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() \
			* STEPS.size(),
		"class_fungibility_rows": class_rows,
		"counts_as_rows": counts_as_rows,
		"substitution_rows": substitution_rows,
		"near_exact_rows": near_exact_rows,
		"breaking_rows": breaking_rows,
		"persistence_rows": persistence_rows,
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 4 \
			or int(c["forms"]) != 6 \
			or int(c["steps"]) != 3 \
			or int(c["rows"]) != 72 \
			or int(c["class_fungibility_rows"]) != 9 \
			or int(c["counts_as_rows"]) != 12 \
			or int(c["substitution_rows"]) != 9 \
			or int(c["near_exact_rows"]) != 12 \
			or int(c["breaking_rows"]) != 12 \
			or int(c["persistence_rows"]) != 12 \
			or int(c["impossible_rows"]) != 6 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		errs.append("census " + str(c))
	# Every row prints the full 70.44 tuple:
	# thing and equivalence classes, counts-as
	# scope and purpose, fungible-versus-
	# individual, exact-versus-near differing
	# fields, substitution cost/loss, symmetry
	# and transitivity, breaking detection,
	# persistence, non-equivalence and unknown
	# representation, citations exact.
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := equivalence_row(surface, form, step)
				if str(r["thing_equivalence_classes"]).is_empty() \
						or str(r["equivalence_form"]).is_empty() \
						or str(r["counts_as_rule_scope_purpose"]).is_empty() \
						or str(r["fungible_vs_individual"]).is_empty() \
						or str(r["exact_vs_near_differing_fields"]).is_empty() \
						or str(r["substitution_cost_loss"]).is_empty() \
						or not str(r["symmetry_transitivity"]).contains("round 44") \
						or str(r["breaking_events_detection"]).is_empty() \
						or not str(r["equivalence_persistence"]).contains("exactly as rowed") \
						or not str(r["non_equivalence_unknown"]).contains("3 distinct representations") \
						or not str(r["joint_equivalence"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented counts-as claim") \
						or str(r["template_cited"]) != "70.44" \
						or str(r["host_cited"]) != "16.28" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	# Samples: exact definition fields, near
	# substitution at printed loss and refusal
	# without function, value purpose split,
	# substitute occupant never owner, breaking
	# events, impossible rows printed.
	var definition := equivalence_row(
		"room_zone_definition_assignment",
		"near_vs_exact", "standing")
	if str(definition["standing"]) != "near_exact_definition" \
			or not str(definition["exact_vs_near_differing_fields"]).contains("type and use, tile count, furnishing set and owner") \
			or not str(definition["exact_vs_near_differing_fields"]).contains("non-equivalent, never near"):
		errs.append("definition exact near")
	var substitution := equivalence_row(
		"room_zone_definition_assignment",
		"substitution_cost_loss", "on_substitution")
	if str(substitution["standing"]) != "substitution_loss_definition" \
			or not str(substitution["substitution_cost_loss"]).contains("never the required thing's value") \
			or not str(substitution["substitution_cost_loss"]).contains("refused rather than accepted at a loss") \
			or not str(substitution["behaviour"]).contains("never satisfying at full value"):
		errs.append("substitution loss")
	var value := equivalence_row("value_calculation",
		"counts_as", "standing")
	if str(value["standing"]) != "counts_as_value" \
			or not str(value["counts_as_rule_scope_purpose"]).contains("not automatically equivalent for value, rent or need satisfaction"):
		errs.append("value purpose split")
	var occupant := equivalence_row(
		"occupant_assignment",
		"substitution_cost_loss", "on_substitution")
	if str(occupant["standing"]) != "substitution_loss_occupant" \
			or not str(occupant["substitution_cost_loss"]).contains("never treated as the assigned owner") \
			or not str(occupant["substitution_cost_loss"]).contains("credited to the actual user"):
		errs.append("occupant substitution")
	var breaking := equivalence_row("panel_edits",
		"equivalence_breaking", "standing")
	if str(breaking["standing"]) != "breaking_edit" \
			or not str(breaking["breaking_events_detection"]).contains("overlap, reassignment, furnishing removal, resizing and owner change"):
		errs.append("breaking events")
	var boundary := equivalence_row("value_calculation",
		"equivalence_persistence", "across_boundary")
	if str(boundary["standing"]) != "persistence_value" \
			or not str(boundary["behaviour"]).contains("never upgrade near to exact"):
		errs.append("persistence boundary")
	if str(equivalence_row("value_calculation",
			"substitution_cost_loss", "standing")["standing"]) != "impossible" \
			or str(equivalence_row("occupant_assignment",
			"equivalence_class_fungibility", "across_boundary")["standing"]) != "impossible":
		errs.append("impossible rows")
	if str(equivalence_row("nope", "counts_as", "standing")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(equivalence_row("panel_edits", "nope", "standing")["standing"]) \
			!= "rejected_unknown_form" \
			or str(equivalence_row("panel_edits", "counts_as", "nope")["standing"]) \
			!= "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
