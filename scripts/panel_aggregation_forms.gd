class_name PanelAggregationForms
extends RefCounted

## Prompt 16.26 sole owner: panel aggregation
## forms -- room/zone value rollups, occupant
## totals and contents composition, the
## aggregation layer only. Distinct file/class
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
## (panel_symmetry_forms.gd) and Prompt
## 16.25 PanelBoundaryForms
## (panel_boundary_forms.gd), whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier panel
## aggregation-form owner existed.
## Cited never restated: host Prompt 16.25,
## the single aggregation record template
## 70.41 (a-N36: whole and member classes,
## aggregation form (sum, average, weighted
## rollup, maximum/minimum, count, emergent
## total), member-set definition and
## exclusions, shared-member/double-counting
## rule, part-whole attribution on entry,
## exit and transfer, emergent-versus-summed
## divergence and its derivation,
## decomposition loss and recomposition
## fidelity, aggregate display form versus
## member truth and rounding at display,
## persistence and save/load/retire/mode-
## transfer survival of composed state,
## VERIFY ID and interim label), subordinate
## registers 140.26 and 444.23 by label only,
## and fixture contract 6.14. This insert
## mints no rival aggregation vocabulary and
## prints only its own rows instantiating
## the 70.41 template; built before 70.41
## lands, its rows print labelled interim
## and the build reports PARTIAL naming
## 70.41. Weights and derivations below are
## interim/project-chosen where unpinned,
## printed with units so the Check can stage
## 1 whole, 2 overlapping wholes and no
## whole concretely. No faithful quirk --
## overlapping rooms each claiming shared
## contents in full without a stated overlap,
## room value presented as a sum where a
## weighted or emergent form is rowed,
## assigned and present occupant counts
## conflated, or totals that cannot
## decompose to parts -- is silently
## preserved or fixed; each is ruled
## repaired interim below. PARTIAL naming
## the 1 open row
## VERIFY-46.22-16-26-aggregation (owner
## Prompt 16.26, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 whole-part relation,
## sum/average/rollup form, double-counting
## rule, part-whole attribution, emergent-
## versus-summed total, decomposition and
## recomposition loss and aggregate-display-
## versus-member-truth for every row below
## are unpinned, no remembered classic
## behaviour is baked in, every interim row
## is interim, project-chosen and non-classic,
## and while the row is open this prompt and
## its consumers report PARTIAL naming it,
## never pass. Owner not yet wired into any
## live panel system.

const PROMPT_OWNER := "16.26"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-46.22-16-26-aggregation"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with aggregation forms
# interim. A member in 1 whole, shared
# across 2 wholes, and in no whole are 3
# distinct fixture rows, never merged, and
# no row inherits another row's fields.
const SURFACES: Array[String] = [
	"room_value", "zone_totals",
	"occupant_counts",
	"contents_value_composition",
	"assignment_totals"]
const FORMS: Array[String] = [
	"whole_part_relation", "sum", "average",
	"weighted_rollup", "maximum_minimum",
	"count", "emergent_total",
	"shared_member_attribution"]
# Standing per surface and form interim.
# Impossible combinations print as
# impossible: room value is never a plain
# sum or a count, occupant counts never
# average, weight or emerge, and no total
# invents an emergent figure outside the
# room-value row that states its derivation.
const MATRIX := {
	"room_value": {
		"whole_part_relation": "whole_part",
		"sum": "impossible",
		"average": "average_derived",
		"weighted_rollup": "weighted_rollup",
		"maximum_minimum": "impossible",
		"count": "impossible",
		"emergent_total": "emergent_total",
		"shared_member_attribution": "shared_member"},
	"zone_totals": {
		"whole_part_relation": "whole_part",
		"sum": "sum",
		"average": "average_derived",
		"weighted_rollup": "impossible",
		"maximum_minimum": "impossible",
		"count": "count",
		"emergent_total": "impossible",
		"shared_member_attribution": "shared_member"},
	"occupant_counts": {
		"whole_part_relation": "whole_part",
		"sum": "impossible",
		"average": "impossible",
		"weighted_rollup": "impossible",
		"maximum_minimum": "impossible",
		"count": "count",
		"emergent_total": "impossible",
		"shared_member_attribution": "shared_member"},
	"contents_value_composition": {
		"whole_part_relation": "whole_part",
		"sum": "sum",
		"average": "average_derived",
		"weighted_rollup": "impossible",
		"maximum_minimum": "extremum_member",
		"count": "count",
		"emergent_total": "impossible",
		"shared_member_attribution": "shared_member"},
	"assignment_totals": {
		"whole_part_relation": "whole_part",
		"sum": "sum",
		"average": "average_derived",
		"weighted_rollup": "impossible",
		"maximum_minimum": "extremum_member",
		"count": "count",
		"emergent_total": "impossible",
		"shared_member_attribution": "shared_member"}}
const SURFACE_ROWS := {
	"room_value": {
		"whole": "whole interim: 1 room; member classes are its contents items, buildings and surfaces, each named by identity, in whole value units; occupants and assignees are not value members",
		"members": "member set interim: contents and buildings standing on room tiles at weight 1.0 and room surfaces at weight 0.5; exclusions in words are occupants, assignees, items in containers counted through their container only, and shared members attributed to another whole",
		"shared": "shared-member rule interim: a contents item or building on tiles shared by 2 rooms is attributed in full to exactly 1 owner, the earliest-defined room, and the other room lists it as shared-excluded with the stated overlap quantity; summing room values therefore deduplicates shared parts and never double-counts them",
		"attribution": "part-whole attribution interim: moving an item or building into the room adds its weighted value on entry, moving it out removes exactly that weighted value on exit, and transfer between rooms removes from the old whole and adds to the new whole in the same step, never counted in both or neither",
		"display": "aggregate display interim: the room panel shows the weighted rollup, the emergent enclosure component and the total as 3 named figures, never the total presented as a plain sum of parts"},
	"zone_totals": {
		"whole": "whole interim: 1 zone; member classes are its tiles, contents items and occupants, each named by identity, in tiles, items and occupants",
		"members": "member set interim: every tile in the zone definition, contents standing on those tiles and occupants present on those tiles; exclusions in words are tiles, contents and occupants outside the definition and shared members attributed to another whole for value and count totals",
		"shared": "shared-member rule interim: contents shared by overlapping zones attribute for totals to exactly 1 owner, the earliest-defined zone, with the stated overlap quantity on the other zone; an occupant present on shared tiles is present in each zone list, but any fortress-wide occupant total deduplicates that occupant by identity exactly once",
		"attribution": "part-whole attribution interim: redrawing a zone adds entering tiles, contents and occupants and removes leaving ones in the same step; contents moved in or out and occupants entering or leaving change the totals on that step, never before or after",
		"display": "aggregate display interim: the zone panel shows tile count, contents count and value and present-occupant count as separate named totals with their member sets, never 1 merged figure"},
	"occupant_counts": {
		"whole": "whole interim: 1 room or zone; member classes are assigned occupants, present occupants and capacity places, 3 distinct member sets that are never substituted for one another",
		"members": "member set interim: assigned occupants are identities assigned to the whole wherever they stand, present occupants are identities standing on its tiles whether assigned or not, and capacity is its rowed places; exclusions in words are queued claimants, former occupants and occupants of other wholes",
		"shared": "shared-member rule interim: an occupant assigned to 1 whole is assigned to no second whole, an occupant present on tiles shared by 2 wholes is present in both lists, and any combined occupant total deduplicates by identity with the stated overlap quantity, never double-counting 1 occupant as 2",
		"attribution": "part-whole attribution interim: assigning adds to the assigned set only, entering adds to the present set only, unassigning removes from the assigned set only and leaving removes from the present set only; no entry, exit or transfer moves a member between the assigned and present sets",
		"display": "aggregate display interim: assigned, present and capacity counts print as 3 labelled figures side by side, and no surface prints 1 occupant count where the 3 sets differ"},
	"contents_value_composition": {
		"whole": "whole interim: the contents of 1 room, zone or building; member classes are contained and standing items, each named by identity, in whole value units and items",
		"members": "member set interim: every item in the whole at its own item value, container contents counted through the container item only so nothing is counted twice; exclusions in words are buildings, surfaces, occupants and shared items attributed to another whole",
		"shared": "shared-member rule interim: an item shared by 2 overlapping wholes is listed in both contents lists as shared, but its value and its count attribute to exactly 1 owner, the earliest-defined whole, with the stated overlap quantity on the other whole",
		"attribution": "part-whole attribution interim: an item entering adds its full item value and 1 to the count, an item leaving removes exactly that value and count, and transfer between wholes removes and adds in the same step with identity preserved",
		"display": "aggregate display interim: contents value and item count print beside the item list they decompose to, and the most and least valuable items are named, never an unrowed figure"},
	"assignment_totals": {
		"whole": "whole interim: the assignments of 1 fortress panel set; member classes are assignment pairs, rooms and assignees, each named by identity",
		"members": "member set interim: every current room-to-assignee pair counted per assignment, distinct rooms counted per room and distinct assignees counted per assignee, as 3 separate totals; exclusions in words are former assignments, queued claimants and unassigned rooms from the assignee total",
		"shared": "shared-member rule interim: 1 assignee holding several rooms counts several assignments, several rooms and 1 assignee; several assignees sharing 1 room count several assignments, 1 room and several assignees; shared members are never dropped and never double-counted inside any 1 of the 3 totals",
		"attribution": "part-whole attribution interim: assigning adds 1 assignment pair and updates the room and assignee totals only where that room or assignee is newly present, unassigning removes exactly that pair, and transfer of a room between assignees keeps the assignment count while changing the assignee set",
		"display": "aggregate display interim: assignments, rooms and assignees print as 3 labelled totals, and no surface prints 1 assignment total that mixes the 3 member sets"}}
const FORM_ROWS := {
	"whole_part_relation": {
		"template_form": "whole-part relation interim in 70.41 terms: every member belongs to its whole by the stated member set, and a member in 1 whole, shared across 2 wholes and in no whole are 3 distinct states",
		"behaviour": "behaviour interim: membership is by identity and tile or assignment as rowed per surface; a member in no whole contributes to no total and is listed as unassigned to any whole, never silently adopted by the nearest whole",
		"divergence": "emergent divergence interim: none in words on this row; whole-part membership itself adds no value beyond its members",
		"decomposition": "decomposition interim: the whole decomposes to its named members with attribution preserved and no decomposition loss in words; recomposition from the same members restores the same whole exactly",
		"rounding": "rounding interim: membership is exact by identity, no rounding and no display rounding applies to this row in words",
		"persistence": "membership persists interim as of the saved moment; load reassigns no shared member and adopts no member that was in no whole"},
	"sum": {
		"template_form": "sum interim in 70.41 terms: the total is the arithmetic sum of its member values or counts, each member counted exactly once",
		"behaviour": "behaviour interim: adding a member adds exactly its value, removing a member subtracts exactly its value, and the total of an empty member set is 0, printed as 0",
		"divergence": "emergent divergence interim: none in words; a sum never diverges from the sum of its parts and any divergence found reopens the row",
		"decomposition": "decomposition interim: the total decomposes to member values that sum back to it with no decomposition loss in words; recomposition restores the total exactly",
		"rounding": "rounding interim: member values are whole units and the sum is exact; display shows the exact sum with no display rounding in words",
		"persistence": "the member set persists interim and the sum is re-derived from it on load; a stored sum that disagrees with its members is never presented as current"},
	"average": {
		"template_form": "average interim in 70.41 terms: a derived figure only, total divided by the stated denominator, never a replacement for the total",
		"behaviour": "behaviour interim: room and zone average value is per tile with denominator the tile count of the whole, contents average is per item with denominator the item count, and assignment average is assignments per assignee with denominator the distinct assignee count; a denominator of 0 prints no average, never 0 or an invented figure",
		"divergence": "emergent divergence interim: none in words; the average diverges from no member truth because it is derived from the total and denominator printed beside it",
		"decomposition": "decomposition interim: an average decomposes only together with its total and denominator, and that loss is named in words: the average alone cannot recompose the member set or the total",
		"rounding": "rounding interim: averages display truncated toward zero to 1 decimal place and never round up; the underlying total and denominator stay exact",
		"persistence": "total and denominator persist interim and the average is re-derived on load; no stored average is presented as current over changed members"},
	"weighted_rollup": {
		"template_form": "weighted rollup interim in 70.41 terms: member values enter at their stated weights, distinct from a plain sum and from an average",
		"behaviour": "behaviour interim: room contents and buildings enter at weight 1.0 and room surfaces at weight 0.5, occupants and assignees at weight 0 by exclusion; changing a weight is a row change, never a silent revalue",
		"divergence": "emergent divergence interim: the weighted rollup diverges from the plain sum of part values by exactly the surface half-weight, and that divergence and its derivation print beside the total",
		"decomposition": "decomposition interim: the rollup decomposes to members with their weights and weighted contributions preserved and no decomposition loss in words beyond display rounding; recomposition with the same weights restores the rollup",
		"rounding": "rounding interim: weighted contributions keep halves exactly and the displayed rollup rounds to the nearest whole value unit, half up, with the exact figure available in decomposition",
		"persistence": "members and weights persist interim as of the saved moment and the rollup is re-derived on load without reweighting any member"},
	"maximum_minimum": {
		"template_form": "maximum/minimum interim in 70.41 terms: the extremum member is named by identity with its value, distinct from any total",
		"behaviour": "behaviour interim: contents rows name the most and least valuable items and assignment rows name the assignee holding the most rooms and the room with the most assignees, ties broken by earliest identity and stated as tied; an empty member set prints no extremum",
		"divergence": "emergent divergence interim: none in words; an extremum is 1 member truth, never an aggregate figure",
		"decomposition": "decomposition interim: an extremum decomposes to its 1 named member with no decomposition loss in words, and it recomposes no total, stated in words",
		"rounding": "rounding interim: extremum values are exact member values or counts with no display rounding in words",
		"persistence": "the member set persists interim and extrema are re-derived on load; a departed extremum member is never still presented"},
	"count": {
		"template_form": "count interim in 70.41 terms: the total is the number of distinct members in the stated member set, each identity counted exactly once",
		"behaviour": "behaviour interim: counts change by exactly 1 per member entering or leaving the set, an empty set counts 0 printed as 0, and counts of different member sets are never substituted for one another",
		"divergence": "emergent divergence interim: none in words; a count never diverges from its member list",
		"decomposition": "decomposition interim: a count decomposes to the identities counted with no decomposition loss in words; recomposition counts the same identities to the same count",
		"rounding": "rounding interim: counts are whole identities, exact, with no display rounding in words",
		"persistence": "member identities persist interim and counts are re-derived on load without recounting any identity twice"},
	"emergent_total": {
		"template_form": "emergent total interim in 70.41 terms: the room total is the weighted rollup plus a stated emergent component, distinct from the sum of parts",
		"behaviour": "behaviour interim: a fully enclosed room adds an emergent enclosure component of 10 percent of its weighted rollup, an unenclosed room adds 0, and the component, its percentage and the enclosure state print beside the total; no other emergent component exists in words",
		"divergence": "emergent-versus-summed divergence interim: the total diverges from the weighted rollup by exactly the enclosure component and from the plain sum of parts by that component plus the surface half-weight, both derivations printed, never hidden inside a figure presented as a sum",
		"decomposition": "decomposition interim: the total decomposes to weighted members plus the named enclosure component with no decomposition loss in words beyond display rounding; recomposition from the same members, weights and enclosure state restores the total",
		"rounding": "rounding interim: the enclosure component is computed on the exact weighted rollup and the displayed total rounds to the nearest whole value unit, half up",
		"persistence": "members, weights and enclosure state persist interim and the emergent total is re-derived on load; a stored total over changed members is never presented as current"},
	"shared_member_attribution": {
		"template_form": "shared-member attribution interim in 70.41 terms: shared members attribute by the stated rule, distinct from double-counting and from dropping",
		"behaviour": "behaviour interim: value and count attribution goes to exactly 1 owner whole with the stated overlap quantity on every other whole listing the member as shared; presence and listing may appear in each whole, attribution never does",
		"divergence": "emergent divergence interim: none in words; shared attribution changes which whole holds a member, never the member value itself",
		"decomposition": "decomposition interim: each whole decomposes to owned members plus shared-excluded members named separately, so summing wholes deduplicates shared parts with no decomposition loss in words; recomposition restores each whole and the deduplicated combined total",
		"rounding": "rounding interim: overlap quantities are exact whole counts and values with no display rounding in words",
		"persistence": "shared attribution and overlap quantities persist interim across save, load, retire and mode transfer without reassigning shared contents to a different owner on load"}}
const HAZARDS := {
	"overlapping_rooms_claiming_shared_contents_in_full_unstated": "repaired",
	"room_value_presented_as_sum_where_weighted_or_emergent": "repaired",
	"assigned_and_present_occupant_counts_conflated": "repaired",
	"totals_that_cannot_decompose_to_parts": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"contents_occupants_in_one_room",
	"shared_across_two_overlapping_rooms_zones",
	"contents_occupants_in_no_room",
	"assigned_present_capacity_counts",
	"compose_decompose_recompose_totals"]
const SAVE_LOAD := "save, load, retire and mode transfer preserve membership, shared attribution, weights, enclosure state and value rollups as of the saved moment interim: no reassigning shared contents on load, no adopting members that were in no whole, no recounting any identity twice and no stored total presented as current over changed members"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a total only"


static func aggregation_row(surface: String,
		form: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.41 aggregation tuple for 1 surface
	# crossed with 1 aggregation form. Host
	# Prompt 16.25 cited, restated none.
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var impossible: bool = standing == "impossible"
	var behaviour := str(f["behaviour"])
	var divergence := str(f["divergence"])
	var decomposition := str(f["decomposition"])
	if impossible:
		behaviour = "impossible combination, printed as impossible interim: " \
			+ _impossible_reason(surface, form) \
			+ "; no aggregation behaviour is printed for an impossible row and no other row's behaviour is borrowed"
		divergence = "no emergent divergence interim in words: an impossible row composes no total and diverges from nothing"
		decomposition = "no decomposition interim in words: an impossible row has no total to decompose and recomposes nothing"
	return {"surface": surface, "form": form,
		"whole_member_classes": str(s["whole"]) \
			+ (" (impossible combination, printed as impossible)" if impossible else ""),
		"standing": standing,
		"aggregation_form": str(f["template_form"]),
		"member_set_exclusions": str(s["members"]),
		"shared_member_rule": str(s["shared"]),
		"part_whole_attribution": str(s["attribution"]),
		"behaviour": behaviour,
		"emergent_divergence": divergence,
		"decomposition_loss": decomposition,
		"recomposition": "recomposition fidelity interim: recomposing the decomposed members under the same form, weights, attribution and enclosure state restores the total exactly, or reports the named display-rounding difference; an average alone recomposes nothing, stated in words",
		"display_vs_member_truth": str(s["display"]) \
			+ "; aggregate display equals member truth or prints its rowed divergence and rounding interim, identical rows present identical surfaces, unrowed totals show no invented figure and no surface presents interim as classic",
		"rounding": str(f["rounding"]),
		"persistence": str(f["persistence"]),
		"correction": CORRECTION,
		"feedback_surface": "surface shows what each " + surface \
			+ " whole is worth or counts and by which form, who occupies and is assigned to it, which whole owns shared contents and what moving 1 item or occupant changes interim",
		"save_load_retire_mode_fate": SAVE_LOAD,
		"template_cited": "70.41",
		"host_cited": "16.25",
		"parallel_registers_cited": "140.26 and 444.23 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func _impossible_reason(surface: String,
		form: String) -> String:
	if surface == "room_value":
		return "room value is a weighted rollup plus a stated emergent component, never a plain sum, a count or an extremum, so the " \
			+ form + " form cannot arise on the room value surface"
	if surface == "occupant_counts":
		return "occupant totals are distinct assigned, present and capacity counts, never summed, averaged, weighted or emergent, so the " \
			+ form + " form cannot arise on the occupant counts surface"
	return "the " + surface + " total composes by its rowed sum, average, count and shared-member rows with no weights and no emergent component, so the " \
		+ form + " form cannot arise here"


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# contents and occupants in 1 room, shared
	# across 2 overlapping rooms or zones, and
	# in no room, composed, decomposed and
	# recomposed as negative controls, never a
	# single undisturbed happy path alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged contents and occupants in 1 room, shared across 2 overlapping rooms or zones, and in no room, with room values, zone totals, occupant counts and assignment totals composed, decomposed and recomposed",
			"negative_assertions": [
				"overlapping rooms each claim shared contents in full without a stated overlap",
				"room value is presented as a sum where a weighted or emergent form is rowed",
				"assigned and present occupant counts are conflated or substituted",
				"a total cannot decompose to its parts, or recomposition silently differs",
				"sum collapses with average or weighted rollup, or emergent total collapses with sum of parts",
				"shared-member attribution collapses with double-counting or dropping without a row",
				"a total has no member-set or exclusion row, or a decomposition claim has no loss row",
				"an interim aggregation rule is presented as classic"],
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
			var standing := str(aggregation_row(
				surface, form)["standing"])
			counts[standing] = int(counts.get(standing, 0)) + 1
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"rows": SURFACES.size() * FORMS.size(),
		"whole_part_rows": int(counts.get("whole_part", 0)),
		"sum_rows": int(counts.get("sum", 0)),
		"average_rows": int(counts.get("average_derived", 0)),
		"weighted_rows": int(counts.get("weighted_rollup", 0)),
		"extremum_rows": int(counts.get("extremum_member", 0)),
		"count_rows": int(counts.get("count", 0)),
		"emergent_rows": int(counts.get("emergent_total", 0)),
		"shared_rows": int(counts.get("shared_member", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 \
			or int(c["forms"]) != 8 \
			or int(c["rows"]) != 40 \
			or int(c["whole_part_rows"]) != 5 \
			or int(c["sum_rows"]) != 3 \
			or int(c["average_rows"]) != 4 \
			or int(c["weighted_rows"]) != 1 \
			or int(c["extremum_rows"]) != 2 \
			or int(c["count_rows"]) != 4 \
			or int(c["emergent_rows"]) != 1 \
			or int(c["shared_rows"]) != 5 \
			or int(c["impossible_rows"]) != 15 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		errs.append("census " + str(c))
	# Every row prints the full 70.41 tuple:
	# whole and member classes, aggregation
	# form, member set and exclusions, shared
	# rule, attribution, divergence,
	# decomposition, display, rounding,
	# persistence, citations exact.
	for surface in SURFACES:
		for form in FORMS:
			var r := aggregation_row(surface, form)
			if str(r["whole_member_classes"]).is_empty() \
					or str(r["aggregation_form"]).is_empty() \
					or str(r["member_set_exclusions"]).is_empty() \
					or str(r["shared_member_rule"]).is_empty() \
					or str(r["part_whole_attribution"]).is_empty() \
					or str(r["behaviour"]).is_empty() \
					or str(r["emergent_divergence"]).is_empty() \
					or str(r["decomposition_loss"]).is_empty() \
					or not str(r["recomposition"]).contains("restores the total") \
					or not str(r["display_vs_member_truth"]).contains("no invented figure") \
					or str(r["rounding"]).is_empty() \
					or str(r["persistence"]).is_empty() \
					or not str(r["correction"]).contains("supersede") \
					or str(r["feedback_surface"]).is_empty() \
					or not str(r["save_load_retire_mode_fate"]).contains("no reassigning shared contents") \
					or str(r["template_cited"]) != "70.41" \
					or str(r["host_cited"]) != "16.25" \
					or r["verify"] != [VRF_ID] \
					or not bool(r["interim"]):
				errs.append("tuple " + surface + form)
	# Samples: room value weighted plus
	# emergent and never a plain sum, shared
	# contents attributed once with stated
	# overlap, assigned and present distinct,
	# assignment totals per pair, room and
	# assignee, impossible rows printed.
	var weighted := aggregation_row("room_value", "weighted_rollup")
	if str(weighted["standing"]) != "weighted_rollup" \
			or not str(weighted["behaviour"]).contains("weight 0.5") \
			or not str(weighted["member_set_exclusions"]).contains("occupants"):
		errs.append("weighted room value")
	var emergent := aggregation_row("room_value", "emergent_total")
	if str(emergent["standing"]) != "emergent_total" \
			or not str(emergent["behaviour"]).contains("10 percent") \
			or not str(emergent["emergent_divergence"]).contains("never hidden"):
		errs.append("emergent room value")
	var shared := aggregation_row("contents_value_composition",
		"shared_member_attribution")
	if str(shared["standing"]) != "shared_member" \
			or not str(shared["shared_member_rule"]).contains("exactly 1 owner") \
			or not str(shared["shared_member_rule"]).contains("stated overlap"):
		errs.append("shared contents")
	var occupants := aggregation_row("occupant_counts", "count")
	if str(occupants["standing"]) != "count" \
			or not str(occupants["whole_member_classes"]).contains("never substituted") \
			or not str(occupants["display_vs_member_truth"]).contains("3 labelled figures"):
		errs.append("occupant counts")
	var assignments := aggregation_row("assignment_totals",
		"shared_member_attribution")
	if not str(assignments["shared_member_rule"]).contains("several assignments") \
			or not str(assignments["member_set_exclusions"]).contains("3 separate totals"):
		errs.append("assignment totals")
	if str(aggregation_row("room_value", "sum")["standing"]) != "impossible" \
			or str(aggregation_row("occupant_counts", "average")["standing"]) != "impossible" \
			or str(aggregation_row("zone_totals", "emergent_total")["standing"]) != "impossible" \
			or str(aggregation_row("contents_value_composition", "weighted_rollup")["standing"]) != "impossible":
		errs.append("impossible rows")
	if str(aggregation_row("nope", "sum")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(aggregation_row("room_value", "nope")["standing"]) \
			!= "rejected_unknown_form":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
