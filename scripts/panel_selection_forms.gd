class_name PanelSelectionForms
extends RefCounted

## Prompt 16.30 sole owner: panel selection
## forms -- room/zone candidate pools,
## assignment eligibility and ranking, the
## selection layer only. Distinct file/class
## from Prompt 15.28 LookPanelSelectionForms
## (look_panel_selection_forms.gd), Prompt 16
## InspectionModes (inspection_modes.gd),
## Prompt 16.1 ViewModeActions
## (view_mode_actions.gd), Prompt 16.2
## nearest-creature selection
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
## (building_contents_scale.gd), Prompt 16.18
## PanelInvalidationPrecedence
## (panel_invalidation_precedence.gd), Prompt
## 16.19 RelationshipEdgeIdentity
## (relationship_edge_identity.gd), Prompt
## 16.20 ViewScreenKnowledgeCeilings
## (view_screen_knowledge_ceilings.gd),
## Prompt 16.21 BuildingLifecycleTransitions
## (building_lifecycle_transitions.gd),
## Prompt 16.22 UnitRecordAttribution
## (unit_record_attribution.gd), Prompt 16.23
## PanelAbsenceForms
## (panel_absence_forms.gd), Prompt 16.24
## PanelSymmetryForms
## (panel_symmetry_forms.gd), Prompt 16.25
## PanelBoundaryForms
## (panel_boundary_forms.gd), Prompt 16.26
## PanelAggregationForms
## (panel_aggregation_forms.gd), Prompt
## 16.27 PanelFailureForms
## (panel_failure_forms.gd), Prompt 16.28
## PanelProvenanceForms
## (panel_provenance_forms.gd) and Prompt
## 16.29 PanelEquivalenceForms
## (panel_equivalence_forms.gd), whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier panel
## room/zone selection-form owner existed.
## Cited never restated: host Prompt 16.29,
## the single selection record template
## 70.45 (a-N36: selection site/chooser,
## candidate-pool definition with
## snapshot-versus-live timing and
## pool-entry/exit, eligibility filters
## hard/soft in application order with facts
## each may consult citing round 40, ranking
## criteria/direction/combination/weights/
## total-order status citing rounds 36/44,
## tie-breaking incl. any random draw citing
## round 38, exclusion kinds
## deferred/reserved/claimed/permanent with
## release, empty-pool/no-eligible outcome,
## persistence, invalidation triggers and
## re-selection/churn bounds, persistence
## across save/load/retire/transform/
## transfer/mode-transfer,
## unknown/unrankable representation, VERIFY
## status per row), subordinate registers
## 140.30 and 444.27 by label only, and
## fixture contract 6.14. This insert mints
## no rival selection vocabulary and prints
## only its own rows instantiating the 70.45
## template; built before 70.45 lands, its
## rows print labelled interim and the build
## reports PARTIAL naming 70.45. Pool,
## filter, ranking, tie-break, exclusion and
## persistence rules below are
## interim/project-chosen where unpinned,
## printed with identities so the Check can
## stage empty, single, clear-winner,
## exact-tie, ineligible-top-ranked,
## excluded/overlap-claimed and
## furnishing-change invalidation cases
## concretely. No faithful quirk -- an
## overlapping, unenclosed or already-claimed
## tile silently defining a room, a claimed
## furnishing taken by a rival room, owner
## ties breaking by list order, or an
## assignment persisting after the furnishing
## that defined it was removed -- is silently
## preserved or fixed; each is ruled repaired
## interim below. PARTIAL naming the 1 open
## row VERIFY-50.22-16-30-selection (owner
## Prompt 16.30, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 pools, filters, ranking,
## tie-breaking, exclusion and
## persistence/re-selection for every row
## below are unpinned, no remembered classic
## behaviour is baked in, every interim row
## is interim, project-chosen and non-classic,
## and while the row is open
## this prompt and its consumers report
## PARTIAL naming it, never pass. Owner not
## yet wired into any live panel system.

const PROMPT_OWNER := "16.30"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-50.22-16-30-selection"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with selection forms at
# 3 steps interim. Standing, on selection
# and across a boundary are 3 distinct rows,
# never merged, and no row inherits another
# row's fields.
const SURFACES: Array[String] = [
	"room_zone_definition",
	"furnishing",
	"owner_user_assignment",
	"room_value"]
const FORMS: Array[String] = [
	"pool_definition_timing",
	"eligibility_filters",
	"ranking_criteria",
	"tie_breaking",
	"exclusion_kind",
	"persistence_reselection"]
const STEPS: Array[String] = [
	"standing", "on_selection",
	"across_boundary"]
# Standing per surface and form interim.
# Impossible combinations print as
# impossible: a room value is a derived
# criterion and outcome, never itself a
# candidate, so no candidate pool is defined
# by the value surface and no value is
# deferred, reserved, claimed or permanently
# excluded; the rooms and owners a value
# re-ranks enter pools and take exclusions
# on the definition, furnishing and
# assignment surfaces, and value filters,
# ranking, tie-breaking and re-selection
# triggers are rowed here.
const MATRIX := {
	"room_zone_definition": {
		"pool_definition_timing": "pool_definition",
		"eligibility_filters": "filters_definition",
		"ranking_criteria": "ranking_definition",
		"tie_breaking": "tie_break_definition",
		"exclusion_kind": "exclusion_definition",
		"persistence_reselection": "persistence_definition"},
	"furnishing": {
		"pool_definition_timing": "pool_furnishing",
		"eligibility_filters": "filters_furnishing",
		"ranking_criteria": "ranking_furnishing",
		"tie_breaking": "tie_break_furnishing",
		"exclusion_kind": "exclusion_furnishing",
		"persistence_reselection": "persistence_furnishing"},
	"owner_user_assignment": {
		"pool_definition_timing": "pool_assignment",
		"eligibility_filters": "filters_assignment",
		"ranking_criteria": "ranking_assignment",
		"tie_breaking": "tie_break_assignment",
		"exclusion_kind": "exclusion_assignment",
		"persistence_reselection": "persistence_assignment"},
	"room_value": {
		"pool_definition_timing": "impossible",
		"eligibility_filters": "filters_value",
		"ranking_criteria": "ranking_value",
		"tie_breaking": "tie_break_value",
		"exclusion_kind": "impossible",
		"persistence_reselection": "persistence_value"}}
const SURFACE_ROWS := {
	"room_zone_definition": {
		"site": "selection site and chooser interim: 1 room or zone definition selection by room or zone, tile and defining-furniture identity, with enclosure, overlap, claim and reachability markers named; the chooser is the definition act, never a neighbouring panel row",
		"pool": "candidate pool interim: tiles and defining furniture inside the designated rectangle or flood area enter the pool live while the designation is being drawn, pool-entry and pool-exit follow wall and furniture change up to commit, and at commit the pool is snapshotted exactly as committed; a tile entering after commit joins no standing definition without a new definition or resize row",
		"filters": "eligibility filters interim, hard filters in application order: identity and existence, enclosure, overlap and existing claim, reachability, then defining type and function, citing round 40 for the facts each filter may consult, namely enclosure, overlap, claim, reachability and type markers only; soft filters, preferred size and shape, apply after every hard filter, deprioritise only, and never override a hard exclusion or admit an unenclosed, overlapping or already-claimed tile",
		"ranking": "ranking interim, citing rounds 36 and 44: eligible definitions rank lexicographically by defining function present first, then enclosed tile count descending, then overlap-free margin descending; combination is lexicographic with no numeric weights, direction is stated per criterion, and ranking is a partial order until the tie-break row makes it total",
		"tie": "tie-breaking interim, citing round 38: an exact tie breaks by stable room or zone identity ascending, never by presentation or list order and with no random draw; reordering any list changes no outcome, and an exact overlap tie is won by the earliest-committed definition, then stable identity, with the loser deferred",
		"exclusion": "exclusion interim: a tile overlapping a committed room or zone is claimed by that definition and deferred for any rival, released when the winner is resized away, undefined or removed; a tile reserved by a pending designation is reserved until that designation commits or is cancelled; permanent exclusion applies only while a tile is a wall or otherwise of a type that cannot define a room, and if that fact changes the tile is evaluated as a new candidate, never silently admitted",
		"empty": "empty-pool outcome interim: no enclosed eligible tiles means no room or zone is defined and no eligible candidate prints in words; no room, tile or defining furnishing is invented, and a single eligible candidate still passes every hard filter with no ranking shortcut",
		"persistence": "persistence and re-selection interim: a committed definition is sticky through value, occupant and non-defining furnishing change; invalidation triggers are defining furnishing removed, enclosure lost, a hard filter newly failing, resize or redefinition, each allowing at most 1 re-selection per invalidation event with no periodic re-ranking, so churn is bounded and a definition never persists past invalidation",
		"display": "selection display interim: the panel states each candidate tile and defining furnishing pool membership, hard and soft filter outcome in order, ranking, tie-break, overlap exclusion kind and release, and whether the definition is sticky or re-selected"},
	"furnishing": {
		"site": "selection site and chooser interim: 1 furnishing selection by furnishing, room and zone identity, with claim, reservation, type, function and value markers named; the chooser is the room or zone requirement being furnished",
		"pool": "candidate pool interim: furniture of a type that can define or furnish the room enters the pool live while the requirement is unfilled, pool-entry on construction or hauling-in and pool-exit on removal, forbidding or claim by another room, and the pool snapshots at the selection commit; a piece entering after commit is a candidate for the next requirement only",
		"filters": "eligibility filters interim, hard filters in application order: identity and existence, type and required function, existing claim or reservation by a rival room, reachability, then forbidden state, citing round 40 for the facts each filter may consult, namely type, function, claim, reachability and forbidden markers only; soft filters, preferred material and quality, deprioritise only after every hard filter and never admit a claimed, forbidden or functionless piece",
		"ranking": "ranking interim, citing rounds 36 and 44: eligible pieces rank lexicographically by required function present first, then quality descending, then value descending, then distance to the room ascending; combination is lexicographic with no numeric weights, direction is stated per criterion, and ranking is a partial order until the tie-break row makes it total",
		"tie": "tie-breaking interim, citing round 38: an exact tie between pieces breaks by stable furnishing identity ascending, never by presentation or list order and with no random draw; reordering any list changes no outcome",
		"exclusion": "exclusion interim: a furnishing claimed by 1 room is reserved against every rival room and is never taken by a rival, released when the claiming room is undefined, resized away from it, reassigned without it or the piece is removed; a piece awaiting hauling is deferred until it arrives or the requirement is cancelled; permanent exclusion applies only while the piece type cannot supply the required function, and a type change is evaluated as a new candidate",
		"empty": "empty-pool outcome interim: no eligible furnishing means the requirement stays unfilled and no eligible candidate prints in words; no furnishing is invented and no claimed or forbidden piece is substituted silently, and a single eligible piece still passes every hard filter",
		"persistence": "persistence and re-selection interim: a selected furnishing is sticky through value and occupant change; invalidation triggers are the defining furnishing removed, the piece forbidden, destroyed or claimed away under its own row, and the room resized or redefined, each allowing at most 1 re-selection per invalidation event, and an assignment never persists after the furnishing that defined it was removed without re-selection or an unfilled outcome",
		"display": "selection display interim: the panel states each piece pool membership, filter outcome in order, ranking and tie-break, reservation or deferral with its release, and whether the furnishing selection is sticky or re-selected"},
	"owner_user_assignment": {
		"site": "selection site and chooser interim: 1 owner or user assignment selection by citizen, room and zone identity, with existing claim, office, residency and value markers named; owner and user pools are separate selections and winning 1 grants nothing in the other",
		"pool": "candidate pool interim: citizens enter the owner pool and the user pool as separate pools snapshotted when the assignment selection opens; pool-entry after the snapshot waits for the next selection, pool-exit by death, departure or a new existing claim before commit invalidates that candidate in the standing selection, and the committed outcome records the snapshot it was chosen from",
		"filters": "eligibility filters interim, hard filters in application order: identity and existence, residency, existing owner claim where the row bars a second claim, office requirement where rowed, then reachability of the room, citing round 40 for the facts each filter may consult, namely residency, claim, office and reachability markers only; soft filters, preferred office seniority and need, deprioritise only after every hard filter and never admit a non-resident, already-claimed or office-ineligible citizen",
		"ranking": "ranking interim, citing rounds 36 and 44: eligible candidates rank lexicographically by office requirement met first where rowed, then unmet need descending, then existing claims ascending; combination is lexicographic with no numeric weights, direction is stated per criterion, and ranking is a partial order until the tie-break row makes it total; an ineligible top-ranked candidate is filtered before ranking and never selected",
		"tie": "tie-breaking interim, citing round 38: an exact owner or user tie breaks by stable citizen identity ascending, never by presentation or list order and with no random draw; reordering any list changes no outcome, and a tied outcome prints as tied-then-broken, never as a clear winner",
		"exclusion": "exclusion interim: a citizen already owning a room of the barred kind is claimed and excluded from that owner pool, released on vacating, reassignment or death; a citizen reserved by a pending assignment is reserved until it commits or is cancelled; a citizen temporarily unreachable is deferred until reachable or the selection is cancelled; permanent exclusion applies only while the citizen is not a resident citizen at all, and a residency change is evaluated as a new candidate",
		"empty": "empty-pool outcome interim: no eligible owner or user means the room or zone stays unassigned and no eligible candidate prints in words; no owner or user is invented, no ineligible citizen is assigned to fill the vacancy, and a single eligible candidate still passes every hard filter",
		"persistence": "persistence and re-selection interim: an assignment is sticky through furnishing, occupant and value change that leaves every hard filter standing; invalidation triggers are owner or user death or departure, the defining furnishing removed, enclosure lost, the room resized, redefined or undefined, and a hard filter newly failing, each allowing at most 1 re-selection per invalidation event with no periodic re-ranking, so assignments do not churn on value change alone",
		"display": "selection display interim: the panel states each candidate pool membership for owner and user separately, filter outcome in order, ranking, tie-break, exclusion kind and release, and whether the assignment is sticky or re-selected"},
	"room_value": {
		"site": "selection site and chooser interim: 1 room-value re-ranking by room, zone, owner and user identity, with value, enclosure, overlap and claim markers named; value is the criterion and outcome of this selection, never itself a candidate",
		"pool": "candidate pool interim: no pool in words on this surface; a value defines no candidate pool, and the rooms and owners value re-ranks enter their pools on the definition, furnishing and assignment surfaces, whose snapshot-versus-live timing governs",
		"filters": "eligibility filters interim, hard filters in application order: the candidate room or owner must already be eligible on its own surface, then value must be known and current, citing round 40 for the facts each filter may consult, namely standing eligibility and the value marker only; a soft value threshold deprioritises only and never makes an ineligible candidate eligible or an eligible candidate excluded",
		"ranking": "ranking interim, citing rounds 36 and 44: value re-ranks already-eligible candidate rooms or owners by value descending only after function, need and claim criteria on their own surfaces have ranked, lexicographically with no numeric weights and no value weight that can outweigh a hard filter; ranking is a partial order until the tie-break row makes it total, and value alone never re-ranks a sticky assignment",
		"tie": "tie-breaking interim, citing round 38: an exact value tie breaks by the owning surface tie-break, stable candidate identity ascending, never by presentation or list order and with no random draw; equal values never make 2 rooms or owners interchangeable",
		"exclusion": "exclusion interim: no exclusion kind in words on this surface; a value is never deferred, reserved, claimed or permanently excluded, and exclusion of the room or owner a value describes is rowed on the definition, furnishing or assignment surface with its release there",
		"empty": "empty-pool outcome interim: no eligible candidate with a known current value means no value re-ranking occurs and no eligible candidate prints in words; no value, room or owner is invented to fill the ranking",
		"persistence": "persistence and re-selection interim: value change alone never invalidates a sticky assignment and never triggers re-selection; value is consulted again only inside a re-selection already triggered by defining furnishing removal, enclosure loss, death, departure, resize or a hard filter newly failing, at most 1 re-selection per invalidation event, so value fluctuation cannot churn assignments",
		"display": "selection display interim: the panel states the value criterion, its direction, where it sits in the lexicographic ranking, the tie-break, and that value change alone leaves a sticky assignment standing"}}
const FORM_ROWS := {
	"pool_definition_timing": {
		"template_form": "pool definition and timing interim in 70.45 terms: candidate-pool definition with snapshot-versus-live timing and pool-entry/exit, distinct from eligibility filtering",
		"behaviour": "behaviour interim: every candidate prints pool membership or no pool in words where none is defined, entry and exit follow the rowed timing, a candidate outside the rowed pool is never selected, and selection with no pool row is rejected"},
	"eligibility_filters": {
		"template_form": "eligibility filters interim in 70.45 terms: hard and soft filters in application order with the facts each may consult, citing round 40, distinct from ranking",
		"behaviour": "behaviour interim: hard filters apply in the stated order before any ranking, an ineligible top-ranked candidate is excluded before ranking and the next eligible candidate wins, soft filters deprioritise only, and an ineligible or excluded candidate is never selected"},
	"ranking_criteria": {
		"template_form": "ranking interim in 70.45 terms: ranking criteria, direction, combination, weights and total-order status, citing rounds 36 and 44, distinct from tie-breaking",
		"behaviour": "behaviour interim: ranking is lexicographic over the stated criteria in the stated directions with no numeric weights, a clear winner prints as a clear winner, a tied ranking prints as tied until the tie-break row, and ranking other than rowed is rejected"},
	"tie_breaking": {
		"template_form": "tie-breaking interim in 70.45 terms: tie-breaking including any random draw, citing round 38, distinct from ranking criteria",
		"behaviour": "behaviour interim: every exact tie breaks by stable candidate identity ascending with no random draw and never by list order, tied never collapses with clear-winner without a row, and ranking with no tie-break row is rejected"},
	"exclusion_kind": {
		"template_form": "exclusion interim in 70.45 terms: exclusion kinds deferred, reserved, claimed and permanent with release, distinct from hard-filter ineligibility",
		"behaviour": "behaviour interim: every excluded candidate prints its exclusion kind and release condition or no exclusion kind in words where none applies, a reservation or claim is never ignored, excluded or reserved never collapses with available, and exclusion is never unruled"},
	"persistence_reselection": {
		"template_form": "persistence and re-selection interim in 70.45 terms: persistence, invalidation triggers, re-selection and churn bounds, distinct from the standing selection",
		"behaviour": "behaviour interim: a sticky selection persists until a rowed invalidation trigger, re-selection runs at most 1 time per invalidation event, selection persisting past invalidation and re-selection where sticky are both rejected, and sticky never collapses with re-selection without a row"}}
const UNKNOWN := "unknown and unrankable interim: a candidate whose deciding fact is missing, unknown enclosure, unknown claim or unknown value, prints unrankable with the missing fact named and is not selected until it is known; a candidate checked and found ineligible prints ineligible with the deciding filter named, and an empty pool prints no eligible candidate; unrankable, ineligible and empty-pool are 3 distinct representations, none is presented as eligible, available or ranked"
const BOUNDARY := "boundary persistence interim: save, load, retire, transform, transfer and mode transfer preserve pool definition and timing, filter order, ranking, tie-break, exclusion kind and release, sticky outcome and invalidation triggers exactly as rowed, or print the invalidation point; no boundary re-runs selection, admits an excluded candidate, breaks a tie differently or fills an empty pool"
const JOINT := "joint selection interim: joint changes compose row-by-row per surface, form and step, and any interaction between selections, such as 1 furnishing defining 2 overlapping rooms or an owner change inside a value re-ranking, is its own row, never ordering accident"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a selection only"
const HAZARDS := {
	"overlapping_unenclosed_claimed_tile_defining_room": "repaired",
	"claimed_furnishing_taken_by_rival_room": "repaired",
	"owner_ties_breaking_by_list_order": "repaired",
	"assignment_persisting_after_defining_furnishing_removed": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"empty_single_pools",
	"clear_winner_exact_tie",
	"ineligible_top_ranked",
	"excluded_overlap_claimed",
	"furnishing_change_invalidation",
	"save_load_transform_transfer_selection"]


static func selection_row(surface: String,
		form: String, step: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.45 selection tuple for 1 surface
	# crossed with 1 selection form at 1 step.
	# Host Prompt 16.29 cited, restated none.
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
			+ _impossible_reason(form) \
			+ "; no selection behaviour is printed for an impossible row and no other row's behaviour is borrowed"
	elif step == "standing":
		behaviour += "; step standing interim: pool membership, filter outcome, ranking, tie-break and exclusion stand as rowed while enclosure, overlap, claim, furnishing and occupants are unchanged, and a single candidate and an empty pool print as themselves, never as a clear winner"
	elif step == "on_selection":
		behaviour += "; step on selection interim: hard filters apply in order before ranking, the clear winner or tie-broken winner is selected from inside the rowed pool only, an ineligible top-ranked or excluded candidate is never selected, and an empty pool selects nothing and invents no candidate"
	else:
		behaviour += "; step across boundary interim: save, load, retire, transform, transfer and mode transfer preserve the rowed selection exactly or print the invalidation point, and never re-run selection, admit an excluded candidate or fill an empty pool at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"selection_site_chooser": str(s["site"]) \
			+ (" (impossible combination, printed as impossible)" if impossible else ""),
		"standing": standing,
		"selection_form": str(f["template_form"]),
		"candidate_pool_timing": str(s["pool"]),
		"eligibility_filters_order": str(s["filters"]),
		"ranking_criteria_combination": str(s["ranking"]),
		"tie_breaking": str(s["tie"]),
		"exclusion_kinds_release": str(s["exclusion"]),
		"empty_pool_outcome": str(s["empty"]),
		"persistence_invalidation_reselection": str(s["persistence"]),
		"boundary_persistence": BOUNDARY,
		"unknown_unrankable": UNKNOWN,
		"joint_selection": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed selection shows no invented pool, filter or ranking, where a row grants no surface no surface prints in words, and no surface presents interim as classic, ineligible as eligible, excluded as available, tied as clear-winner, or unknown as ranked",
		"template_cited": "70.45",
		"host_cited": "16.29",
		"parallel_registers_cited": "140.30 and 444.27 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func _impossible_reason(form: String) -> String:
	if form == "pool_definition_timing":
		return "a room value is a derived criterion and outcome, never itself a candidate, so the pool_definition_timing form cannot arise on the room value surface as a value-defined pool; the rooms and owners value re-ranks enter pools on the definition, furnishing and assignment surfaces"
	return "a value is never deferred, reserved, claimed or permanently excluded, so the exclusion_kind form cannot arise on the room value surface; exclusion of the room or owner a value describes is rowed with its release on the definition, furnishing or assignment surface"


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# empty, single, clear-winner, exact-tie,
	# ineligible-top-ranked, excluded and
	# overlap-claimed and furnishing-change
	# invalidation panel pools through
	# definition, furnishing, assignment,
	# valuation, save and load, with empty-pool,
	# single-candidate, clear-winner, exact-tie,
	# ineligible-top-ranked, excluded/reserved
	# and invalidation/re-selection cases as
	# negative controls, never a single
	# undisturbed clear winner alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged empty, single, clear-winner, exact-tie, ineligible-top-ranked, excluded and overlap-claimed and furnishing-change invalidation panel pools taken through definition, furnishing, assignment, valuation, save, load, transform and transfer where rowed, with empty-pool, single-candidate, clear-winner, exact-tie, ineligible-top-ranked, excluded/reserved and invalidation/re-selection cases as negative controls",
			"negative_assertions": [
				"a candidate outside the rowed pool, or an ineligible or excluded candidate, is selected",
				"ranking or tie-breaking other than rowed, including an owner tie breaking by list order",
				"an overlapping, unenclosed or already-claimed tile silently defines a room, or a claimed furnishing is taken by a rival room",
				"an assignment persists after the furnishing that defined it was removed, or a sticky selection is re-selected without invalidation and churns",
				"empty-pool collapses with single, tied with clear-winner, ineligible-top-ranked with eligible, excluded or reserved with available, or sticky with re-selection without a row",
				"a selection has no pool or eligibility row, a ranking has no tie-break row, or exclusion and re-selection are unruled",
				"an empty pool invents a room, furnishing, owner or user, or unknown enclosure is ranked instead of unrankable",
				"rival vocabulary against 70.45, host 16.29 restated, a row lacks 70.45 fields, or an interim selection rule is presented as classic"],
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
				var standing := str(selection_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var pool_rows := 0
	var filter_rows := 0
	var ranking_rows := 0
	var tie_rows := 0
	var exclusion_rows := 0
	var persistence_rows := 0
	for standing in counts:
		var n := int(counts[standing])
		if standing.begins_with("pool_"):
			pool_rows += n
		elif standing.begins_with("filters_"):
			filter_rows += n
		elif standing.begins_with("ranking_"):
			ranking_rows += n
		elif standing.begins_with("tie_break_"):
			tie_rows += n
		elif standing.begins_with("exclusion_"):
			exclusion_rows += n
		elif standing.begins_with("persistence_"):
			persistence_rows += n
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() \
			* STEPS.size(),
		"pool_rows": pool_rows,
		"filter_rows": filter_rows,
		"ranking_rows": ranking_rows,
		"tie_break_rows": tie_rows,
		"exclusion_rows": exclusion_rows,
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
			or int(c["pool_rows"]) != 9 \
			or int(c["filter_rows"]) != 12 \
			or int(c["ranking_rows"]) != 12 \
			or int(c["tie_break_rows"]) != 12 \
			or int(c["exclusion_rows"]) != 9 \
			or int(c["persistence_rows"]) != 12 \
			or int(c["impossible_rows"]) != 6 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		errs.append("census " + str(c))
	# Every row prints the full 70.45 tuple:
	# site/chooser, pool timing, filter order,
	# ranking combination, tie-break, exclusion
	# release, empty-pool outcome, persistence
	# and re-selection, boundary persistence,
	# unknown representation, citations exact.
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := selection_row(surface, form, step)
				if str(r["selection_site_chooser"]).is_empty() \
						or str(r["selection_form"]).is_empty() \
						or str(r["candidate_pool_timing"]).is_empty() \
						or not str(r["eligibility_filters_order"]).contains("round 40") \
						or not str(r["ranking_criteria_combination"]).contains("rounds 36 and 44") \
						or not str(r["tie_breaking"]).contains("round 38") \
						or not str(r["tie_breaking"]).contains("never by presentation or list order") \
						or str(r["exclusion_kinds_release"]).is_empty() \
						or not str(r["empty_pool_outcome"]).contains("no eligible candidate") \
						or not str(r["persistence_invalidation_reselection"]).contains("at most 1 re-selection") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unrankable"]).contains("3 distinct representations") \
						or not str(r["joint_selection"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented pool, filter or ranking") \
						or str(r["template_cited"]) != "70.45" \
						or str(r["host_cited"]) != "16.29" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	# Samples: definition hard-filter order and
	# overlap claim, claimed furnishing reserved
	# against rivals, owner tie never by list
	# order, empty pool invents nothing, value
	# change alone never churns, impossible
	# rows printed.
	var definition := selection_row(
		"room_zone_definition",
		"eligibility_filters", "standing")
	if str(definition["standing"]) != "filters_definition" \
			or not str(definition["eligibility_filters_order"]).contains("enclosure, overlap and existing claim, reachability") \
			or not str(definition["exclusion_kinds_release"]).contains("claimed by that definition and deferred for any rival"):
		errs.append("definition filters exclusion")
	var furnishing := selection_row("furnishing",
		"exclusion_kind", "on_selection")
	if str(furnishing["standing"]) != "exclusion_furnishing" \
			or not str(furnishing["exclusion_kinds_release"]).contains("reserved against every rival room") \
			or not str(furnishing["persistence_invalidation_reselection"]).contains("never persists after the furnishing that defined it was removed"):
		errs.append("furnishing reservation")
	var assignment := selection_row(
		"owner_user_assignment", "tie_breaking",
		"on_selection")
	if str(assignment["standing"]) != "tie_break_assignment" \
			or not str(assignment["tie_breaking"]).contains("stable citizen identity ascending") \
			or not str(assignment["empty_pool_outcome"]).contains("no owner or user is invented"):
		errs.append("assignment tie empty")
	var ranking := selection_row(
		"owner_user_assignment", "ranking_criteria",
		"on_selection")
	if not str(ranking["ranking_criteria_combination"]).contains("ineligible top-ranked candidate is filtered before ranking"):
		errs.append("ineligible top ranked")
	var value := selection_row("room_value",
		"persistence_reselection", "standing")
	if str(value["standing"]) != "persistence_value" \
			or not str(value["persistence_invalidation_reselection"]).contains("value change alone never invalidates"):
		errs.append("value sticky")
	var boundary := selection_row("furnishing",
		"persistence_reselection", "across_boundary")
	if not str(boundary["behaviour"]).contains("never re-run selection"):
		errs.append("persistence boundary")
	if str(selection_row("room_value",
			"pool_definition_timing", "standing")["standing"]) != "impossible" \
			or str(selection_row("room_value",
			"exclusion_kind", "across_boundary")["standing"]) != "impossible":
		errs.append("impossible rows")
	if str(selection_row("nope", "ranking_criteria", "standing")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(selection_row("furnishing", "nope", "standing")["standing"]) \
			!= "rejected_unknown_form" \
			or str(selection_row("furnishing", "ranking_criteria", "nope")["standing"]) \
			!= "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
