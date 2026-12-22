class_name PanelFailureForms
extends RefCounted

## Prompt 16.27 sole owner: panel failure
## forms -- failed room/zone assignment and
## value-recalculation recovery, the failure
## layer only. Distinct file/class from
## Prompt 16 InspectionModes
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
## (panel_boundary_forms.gd) and Prompt
## 16.26 PanelAggregationForms
## (panel_aggregation_forms.gd), whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier panel
## failure-form owner existed.
## Cited never restated: host Prompt 16.26,
## the single failure record template 70.42
## (a-N36: operation and failure classes,
## atomicity unit and observable
## intermediates, partial-failure
## persisted-versus-undone sub-effects,
## rollback versus forward-repair rule, retry
## rule with idempotence key and retry
## bound/loop detection, degraded-operation
## mode and its bounds, corruption detection
## point and method, error surfacing channel
## versus silent swallow with justification
## per swallow, recovery procedure and
## recovery invariants, persistence of
## failure/recovery state across
## save/load/retire/mode transfer, VERIFY ID
## and interim label), subordinate registers
## 140.27 and 444.24 by label only, and
## fixture contract 6.14. This insert mints
## no rival failure vocabulary and prints
## only its own rows instantiating the 70.42
## template; built before 70.42 lands, its
## rows print labelled interim and the build
## reports PARTIAL naming 70.42. Atomicity
## units, retry bounds and degraded bounds
## below are interim/project-chosen where
## unpinned, printed with identities and
## figures so the Check can stage overlap,
## invalid tiles, failed resizes, corrupt
## value inputs and refused assignments
## concretely. No faithful quirk -- partial
## zones left standing without a row, failed
## assignment clearing the prior assignment
## silently, stale values presented as
## current, or refused edits with no reason
## surfaced -- is silently preserved or
## fixed; each is ruled repaired interim
## below. PARTIAL naming the 1 open row
## VERIFY-47.22-16-27-failure (owner Prompt
## 16.27, type EVIDENCE, deadline before
## consumers rely on this insert): classic
## 0.47.05 partial-failure persistence,
## atomicity unit, rollback-versus-forward-
## repair, retry/idempotence, degraded
## operation, corruption detection, error
## surfacing and recovery invariants for
## every row below are unpinned, no
## remembered classic behaviour is baked in,
## every interim row is interim,
## project-chosen and non-classic, and while
## the row is open this prompt and its
## consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live
## panel system.

const PROMPT_OWNER := "16.27"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-47.22-16-27-failure"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with failure forms at 3
# failure points interim. Before, during and
# after the atomicity unit are 3 distinct
# rows, never merged, and no row inherits
# another row's fields.
const SURFACES: Array[String] = [
	"room_zone_definition_assignment",
	"value_calculation",
	"occupant_assignment",
	"panel_edits"]
const FORMS: Array[String] = [
	"partial_failure", "atomicity_unit",
	"rollback_vs_forward_repair",
	"retry_idempotence", "degraded_operation",
	"corruption_detection",
	"error_surfacing_vs_silent_swallow",
	"recovery_invariant"]
const FAILURE_POINTS: Array[String] = [
	"before", "during", "after"]
# Standing per surface and form interim,
# before the failure-point rule is applied.
# Impossible combinations print as
# impossible: an occupant assignment never
# stands degraded as assigned without
# function, and a panel edit never stands
# degraded, it applies whole or is refused.
const MATRIX := {
	"room_zone_definition_assignment": {
		"partial_failure": "partial_zone_rolled_back",
		"atomicity_unit": "atomic_whole_zone",
		"rollback_vs_forward_repair": "rollback_whole",
		"retry_idempotence": "idempotent_retry",
		"degraded_operation": "degraded_room_function",
		"corruption_detection": "corruption_detected",
		"error_surfacing_vs_silent_swallow": "surfaced_with_reason",
		"recovery_invariant": "recovery_invariant"},
	"value_calculation": {
		"partial_failure": "partial_recalc_discarded",
		"atomicity_unit": "atomic_whole_recalc",
		"rollback_vs_forward_repair": "rollback_last_value",
		"retry_idempotence": "idempotent_retry",
		"degraded_operation": "degraded_stale_value",
		"corruption_detection": "corruption_detected",
		"error_surfacing_vs_silent_swallow": "surfaced_with_reason",
		"recovery_invariant": "recovery_invariant"},
	"occupant_assignment": {
		"partial_failure": "prior_assignment_restored",
		"atomicity_unit": "atomic_single_assignment",
		"rollback_vs_forward_repair": "rollback_prior_assignment",
		"retry_idempotence": "idempotent_retry",
		"degraded_operation": "impossible",
		"corruption_detection": "corruption_detected",
		"error_surfacing_vs_silent_swallow": "surfaced_with_reason",
		"recovery_invariant": "recovery_invariant"},
	"panel_edits": {
		"partial_failure": "partial_edit_refused",
		"atomicity_unit": "atomic_single_edit",
		"rollback_vs_forward_repair": "rollback_whole_edit",
		"retry_idempotence": "idempotent_retry",
		"degraded_operation": "impossible",
		"corruption_detection": "corruption_detected",
		"error_surfacing_vs_silent_swallow": "surfaced_with_reason",
		"recovery_invariant": "recovery_invariant"}}
const SURFACE_ROWS := {
	"room_zone_definition_assignment": {
		"operation": "operation interim: defining, resizing or assigning 1 room or zone by identity, over named tiles with area in tiles and overlap in tiles against every existing room or zone",
		"atomicity": "atomicity unit interim: the whole definition or resize rectangle of 1 room or zone is 1 unit, never 1 tile alone; observable intermediates are none in words, no partial tile set is ever observable as the room or zone",
		"persisted": "persisted-versus-undone interim: on failure during the unit every tile and assignment sub-effect of the attempt is undone and the prior definition, where 1 existed, stands whole; persisted sub-effects of a failed attempt are none in words",
		"rollback": "rollback versus forward-repair interim: a definition or resize failing partway through overlap or invalid tiles rolls back the partial zone whole, never forward-repairs to the valid subset and never leaves the partial zone standing",
		"degraded": "degraded mode interim: where corruption is found in a standing room its function is degraded within bounds, that 1 room only, claiming no occupant, contents or value from invalid or overlapping tiles, until a valid redefinition recovers it; no other room degrades with it",
		"corruption": "corruption detection interim: at definition and resize commit, on load and on panel open, by scanning for tiles claimed beyond their rows, orphaned tiles belonging to no definition and assignments pointing at missing rooms; a corrupt room is named, never silently repaired",
		"recovery": "recovery interim: recovery is a valid redefinition of the whole room or zone; the recovery invariant is that a tile belongs to exactly the rooms and zones its rows allow, no tile is left in a rolled-back partial zone and no prior assignment is lost by a failed attempt",
		"display": "error surfacing interim: a refused definition or resize surfaces why assignment was refused, naming the overlapping room or zone or the invalid tiles by identity and count, in the panel that attempted it; silent swallow is none in words on this surface"},
	"value_calculation": {
		"operation": "operation interim: recalculating the value of 1 room or zone by identity from its named contents, buildings, surfaces and enclosure state, in whole value units",
		"atomicity": "atomicity unit interim: 1 whole recalculation for 1 room or zone is 1 unit; observable intermediates are none in words, no partial sum is ever published as the value",
		"persisted": "persisted-versus-undone interim: on failure during recalculation the partial result is discarded whole and undone, the last complete value persists marked stale, and no input sub-effect is persisted by the failed recalculation",
		"rollback": "rollback versus forward-repair interim: a failed recalculation rolls back to the last complete value retained and marked stale, or to unknown where no complete value exists; it never forward-repairs by publishing a partial or guessed figure",
		"degraded": "degraded mode interim: the degraded mode is the last value retained and marked stale with the failure reason, unknown where no last value exists, bounded to that 1 room or zone value; value-dependent claims from a stale value are suspended and the stale figure is never presented as current",
		"corruption": "corruption detection interim: before recalculation and on load, by checking every value input identity still exists and recomputing against the stored figure; corrupt or value-contradicting inputs are named and the recalculation refuses rather than absorbing them",
		"recovery": "recovery interim: recovery is 1 complete recalculation over valid inputs clearing the stale mark in the same step; the recovery invariant is that a value is either current from a complete recalculation, stale and marked stale, or unknown, never a fourth state",
		"display": "error surfacing interim: a failed recalculation surfaces the stale mark and the reason beside the value wherever the value shows; silent swallow is none in words on this surface"},
	"occupant_assignment": {
		"operation": "operation interim: assigning 1 occupant by identity to 1 room or zone by identity, replacing any prior assignment of that occupant",
		"atomicity": "atomicity unit interim: 1 occupant-to-room assignment pair is 1 unit; observable intermediates are none in words, the occupant is never observable in both rooms or in neither by a failed attempt",
		"persisted": "persisted-versus-undone interim: on failure during assignment the new assignment sub-effect is undone whole and the prior assignment persists exactly as it stood; persisted sub-effects of the failed attempt are none in words",
		"rollback": "rollback versus forward-repair interim: a failed assignment rolls back to the prior assignment restored, never cleared silently, never left unassigned by the failure and never forward-repaired into assigned without function",
		"degraded": "degraded mode interim: no degraded mode in words on this surface; an occupant is assigned with function, in the prior room, or unassigned by an explicit unassign, and assigned without function cannot arise",
		"corruption": "corruption detection interim: at assignment commit, on load and on panel open, by scanning for assignments pointing at missing rooms or missing occupants and occupants assigned beyond their rows; an orphaned assignment is named, never silently dropped",
		"recovery": "recovery interim: recovery is 1 successful assignment or explicit unassign; the recovery invariant is that an occupant belongs to exactly the rooms its rows allow and a failed attempt changes that belonging not at all",
		"display": "error surfacing interim: a refused occupant assignment surfaces why assignment was refused, naming the occupant, the room and the reason, and shows the prior assignment still standing; silent swallow is none in words on this surface"},
	"panel_edits": {
		"operation": "operation interim: 1 panel edit by identity against 1 named room, zone, occupant or value target, with its intended end state stated",
		"atomicity": "atomicity unit interim: 1 panel edit is 1 unit; observable intermediates are none in words, no half-applied edit is ever observable on any panel",
		"persisted": "persisted-versus-undone interim: on failure during an edit every sub-effect of the edit is undone whole and the target stands as before the edit; persisted sub-effects of a refused edit are none in words",
		"rollback": "rollback versus forward-repair interim: a refused edit rolls back whole to the prior state, never forward-repairs into a different edit the player did not ask for and never applies the valid subset silently",
		"degraded": "degraded mode interim: no degraded mode in words on this surface; an edit applies whole or is refused whole with its reason, and no degraded half-edit state exists",
		"corruption": "corruption detection interim: before an edit applies, by checking the edit target identities exist and the intended end state is well-formed; corrupt or truncated edit input is refused whole and named, never partially applied",
		"recovery": "recovery interim: recovery is reissuing a corrected edit; the recovery invariant is that reapplying the same edit changes nothing further and a refused edit leaves every target exactly as it stood",
		"display": "error surfacing interim: a refused edit surfaces why assignment was refused or the edit was refused in the panel that attempted it, never silently doing nothing; silent swallow is none in words on this surface"}}
const FORM_ROWS := {
	"partial_failure": {
		"template_form": "partial failure interim in 70.42 terms: failure partway through the atomicity unit, with persisted-versus-undone sub-effects named per surface, distinct from refusal before the unit and failure after it",
		"behaviour": "behaviour interim: the attempt stops at the failure point, every sub-effect already applied inside the unit is undone, and the prior state stands whole; no partial zone, partial value, partial assignment or partial edit is left standing without a row"},
	"atomicity_unit": {
		"template_form": "atomicity unit interim in 70.42 terms: the unit and its observable intermediates are named per surface, and failure points before, during and after the unit are distinct rows",
		"behaviour": "behaviour interim: the unit applies whole or not at all; before the unit nothing has changed, during it no intermediate is observable, and after it the whole result stands and only forward-repair by a new operation can change it"},
	"rollback_vs_forward_repair": {
		"template_form": "rollback versus forward-repair interim in 70.42 terms: 1 rule per surface, rollback whole during the unit and forward-repair only after the unit has committed, never merged without a row",
		"behaviour": "behaviour interim: during the unit the attempt rolls back whole to the prior state; after the unit a failure is repaired forward by a new complete operation superseding the result, never by rolling back a committed state as if it had not happened"},
	"retry_idempotence": {
		"template_form": "retry rule and idempotence key interim in 70.42 terms: the key is the operation identity plus target identity plus intended end state, with a retry bound and loop detection, distinct from a new operation",
		"behaviour": "behaviour interim: retrying with the same idempotence key reapplying the same operation changes nothing further once it has applied, automatic retry is bounded at 3 attempts and then surfaces and stops, and loop detection is the key plus attempt count, so the same key failing 3 times never retries a fourth time automatically"},
	"degraded_operation": {
		"template_form": "degraded-operation mode interim in 70.42 terms: the mode and its bounds are named per surface, or no degraded mode in words where that is the ruling, distinct from rollback and from silent swallow",
		"behaviour": "behaviour interim: degraded operation is bounded to the 1 room function or 1 stale value named per surface, claims nothing from invalid state, and ends only by the rowed recovery; occupant assignment and panel edits have no degraded mode and print impossible"},
	"corruption_detection": {
		"template_form": "corruption detection interim in 70.42 terms: detection point and method are named per surface, for overlapping, orphaned and value-contradicting state, distinct from the failure that caused it",
		"behaviour": "behaviour interim: detection runs at commit, before recalculation, on load and on panel open as rowed per surface, names the corrupt identities, and never silently repairs, drops or absorbs corrupt state"},
	"error_surfacing_vs_silent_swallow": {
		"template_form": "error surfacing versus silent swallow interim in 70.42 terms: the surfacing channel is named per surface and every silent swallow would carry its justification; on these surfaces silent swallow is none in words",
		"behaviour": "behaviour interim: every refusal and failure surfaces why assignment was refused or the operation failed, naming target identities and reason, in the attempting panel or beside the stale value; no failure is deliberately not surfaced on these surfaces"},
	"recovery_invariant": {
		"template_form": "recovery invariant interim in 70.42 terms: the recovery procedure and the invariant it restores are named per surface, distinct from retry and from degraded operation",
		"behaviour": "behaviour interim: recovery is 1 new complete operation of the rowed kind, already-recovered state recovers to itself changing nothing, and the invariant holds before, during and after recovery or the row reopens"}}
const HAZARDS := {
	"partial_zones_left_standing_without_a_row": "repaired",
	"failed_assignment_clearing_prior_assignment_silently": "repaired",
	"stale_values_presented_as_current": "repaired",
	"refused_edits_with_no_reason_surfaced": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"overlapping_invalid_tile_definitions",
	"failed_resizes",
	"corrupt_value_inputs",
	"refused_occupant_assignments",
	"retry_recover_before_during_after"]
const SAVE_LOAD := "save, load, retire and mode transfer preserve failure and degraded state interim: a stale value stays marked stale across save and load and is never cleared by loading, a degraded room stays degraded until its rowed recovery, retry attempt counts and idempotence keys persist so a reload never resets the retry bound, no partial zone or partial edit is ever persisted as valid, and no failure state is silently resolved by a boundary"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a failure state only"
const RETRY := "retry interim: idempotence key is operation identity plus target identity plus intended end state, automatic retry bound is 3 attempts then surface and stop, loop detection is the same key reaching the bound, and a manual reissue with the same key after success changes nothing further"


static func failure_row(surface: String,
		form: String, point: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.42 failure tuple for 1 surface crossed
	# with 1 failure form at 1 failure point.
	# Host Prompt 16.26 cited, restated none.
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	if point not in FAILURE_POINTS:
		return {"standing": "rejected_unknown_failure_point",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	# Failure-point rule interim: before the
	# unit there is no partial failure, nothing
	# to roll back and no degraded state, so
	# those forms print impossible before;
	# after the unit rollback is impossible and
	# only forward-repair by a new operation
	# stands.
	if point == "before" and form in [
			"partial_failure",
			"rollback_vs_forward_repair",
			"degraded_operation"]:
		standing = "impossible"
	if point == "after" \
			and form == "rollback_vs_forward_repair":
		standing = "forward_repair_only"
	var impossible: bool = standing == "impossible"
	var behaviour := str(f["behaviour"])
	var persisted := str(s["persisted"])
	var rollback := str(s["rollback"])
	var degraded := str(s["degraded"])
	if impossible:
		behaviour = "impossible combination, printed as impossible interim: " \
			+ _impossible_reason(surface, form, point) \
			+ "; no failure behaviour is printed for an impossible row and no other row's behaviour is borrowed"
		persisted = "no partial failure interim in words: an impossible row persists no sub-effect and undoes none"
		rollback = "no rollback and no forward-repair interim in words on an impossible row"
		degraded = "no degraded mode interim in words on an impossible row"
	elif point == "before":
		behaviour += "; failure point before the atomicity unit interim: the operation is refused before anything applies, the prior state stands untouched and the reason surfaces"
		persisted = "persisted-versus-undone interim before the unit: nothing applied, nothing persisted and nothing undone, the prior state stands whole"
	elif point == "after":
		behaviour += "; failure point after the atomicity unit interim: the committed result stands whole, failure after it is repaired forward by a new complete operation or marked degraded or stale as rowed, never rolled back as if uncommitted"
		persisted = "persisted-versus-undone interim after the unit: the committed sub-effects persist whole and are undone by nothing; only a new superseding operation changes them"
	if standing == "forward_repair_only":
		rollback = "forward-repair only interim after the unit: rollback of a committed result is impossible, repair is 1 new complete operation superseding it with its reason surfaced"
	return {"surface": surface, "form": form,
		"failure_point": point,
		"operation_failure_classes": str(s["operation"]) \
			+ (" (impossible combination, printed as impossible)" if impossible else ""),
		"standing": standing,
		"failure_form": str(f["template_form"]),
		"atomicity_unit_intermediates": str(s["atomicity"]),
		"persisted_vs_undone": persisted,
		"rollback_vs_forward_repair": rollback,
		"behaviour": behaviour,
		"retry_idempotence_bound_loop": RETRY,
		"degraded_mode_bounds": degraded,
		"corruption_detection": str(s["corruption"]),
		"error_surfacing_vs_swallow": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed failures show no invented outcome and no surface presents interim as classic",
		"recovery_procedure_invariants": str(s["recovery"]),
		"correction": CORRECTION,
		"feedback_surface": "surface shows which tiles and occupants were assigned, what rolled back, whether value is current or stale and why an edit was refused for " \
			+ surface + " at failure point " + point + " interim",
		"save_load_retire_mode_fate": SAVE_LOAD,
		"template_cited": "70.42",
		"host_cited": "16.26",
		"parallel_registers_cited": "140.27 and 444.24 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func _impossible_reason(surface: String,
		form: String, point: String) -> String:
	if point == "before":
		return "failure before the atomicity unit applies nothing, so the " \
			+ form + " form cannot arise before the unit on the " \
			+ surface + " surface; refusal before the unit is rowed by the surfacing and recovery rows"
	if surface == "occupant_assignment":
		return "an occupant is assigned with function, in the prior room, or unassigned by explicit unassign, never assigned without function, so the degraded_operation form cannot arise on the occupant assignment surface"
	return "a panel edit applies whole or is refused whole with its reason, so the degraded_operation form cannot arise on the panel edits surface"


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# overlapping and invalid-tile definitions,
	# failed resizes, corrupt value inputs and
	# refused occupant assignments, failure
	# injected before, during and after each
	# atomicity unit, then retry and recover,
	# with undisturbed success and
	# already-recovered state as negative
	# controls, never a single undisturbed
	# happy path alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged overlapping and invalid-tile definitions, failed resizes, corrupt and truncated value inputs and refused occupant assignments, failure injected before, during and after each rowed atomicity unit, then retry and recover, with undisturbed success and already-recovered state as negative controls",
			"negative_assertions": [
				"a partial zone is left standing without a row",
				"a failed assignment clears the prior assignment silently",
				"a stale value is presented as current",
				"a refused edit surfaces no reason",
				"rollback, forward-repair, idempotent retry, degraded operation or silent swallow merge without a row",
				"an operation has no atomicity-unit or failure-point row, or a retry claim has no idempotence row",
				"persisted-versus-undone sub-effects or recovery invariants are unruled",
				"corruption is undetected or silently swallowed, or an interim failure rule is presented as classic"],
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
			for point in FAILURE_POINTS:
				var standing := str(failure_row(
					surface, form, point)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"failure_points": FAILURE_POINTS.size(),
		"rows": SURFACES.size() * FORMS.size() \
			* FAILURE_POINTS.size(),
		"partial_zone_rolled_back_rows": int(counts.get("partial_zone_rolled_back", 0)),
		"partial_recalc_discarded_rows": int(counts.get("partial_recalc_discarded", 0)),
		"prior_assignment_restored_rows": int(counts.get("prior_assignment_restored", 0)),
		"partial_edit_refused_rows": int(counts.get("partial_edit_refused", 0)),
		"atomic_rows": int(counts.get("atomic_whole_zone", 0)) \
			+ int(counts.get("atomic_whole_recalc", 0)) \
			+ int(counts.get("atomic_single_assignment", 0)) \
			+ int(counts.get("atomic_single_edit", 0)),
		"rollback_rows": int(counts.get("rollback_whole", 0)) \
			+ int(counts.get("rollback_last_value", 0)) \
			+ int(counts.get("rollback_prior_assignment", 0)) \
			+ int(counts.get("rollback_whole_edit", 0)),
		"forward_repair_only_rows": int(counts.get("forward_repair_only", 0)),
		"idempotent_retry_rows": int(counts.get("idempotent_retry", 0)),
		"degraded_rows": int(counts.get("degraded_room_function", 0)) \
			+ int(counts.get("degraded_stale_value", 0)),
		"corruption_rows": int(counts.get("corruption_detected", 0)),
		"surfaced_rows": int(counts.get("surfaced_with_reason", 0)),
		"recovery_rows": int(counts.get("recovery_invariant", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 4 \
			or int(c["forms"]) != 8 \
			or int(c["failure_points"]) != 3 \
			or int(c["rows"]) != 96 \
			or int(c["partial_zone_rolled_back_rows"]) != 2 \
			or int(c["partial_recalc_discarded_rows"]) != 2 \
			or int(c["prior_assignment_restored_rows"]) != 2 \
			or int(c["partial_edit_refused_rows"]) != 2 \
			or int(c["atomic_rows"]) != 12 \
			or int(c["rollback_rows"]) != 4 \
			or int(c["forward_repair_only_rows"]) != 4 \
			or int(c["idempotent_retry_rows"]) != 12 \
			or int(c["degraded_rows"]) != 4 \
			or int(c["corruption_rows"]) != 12 \
			or int(c["surfaced_rows"]) != 12 \
			or int(c["recovery_rows"]) != 12 \
			or int(c["impossible_rows"]) != 16 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		errs.append("census " + str(c))
	# Every row prints the full 70.42 tuple:
	# operation and failure classes, atomicity
	# unit and intermediates,
	# persisted-versus-undone, rollback versus
	# forward-repair, retry and idempotence,
	# degraded bounds, corruption detection,
	# surfacing, recovery, citations exact.
	for surface in SURFACES:
		for form in FORMS:
			for point in FAILURE_POINTS:
				var r := failure_row(surface, form, point)
				if str(r["operation_failure_classes"]).is_empty() \
						or str(r["failure_form"]).is_empty() \
						or str(r["atomicity_unit_intermediates"]).is_empty() \
						or str(r["persisted_vs_undone"]).is_empty() \
						or str(r["rollback_vs_forward_repair"]).is_empty() \
						or str(r["behaviour"]).is_empty() \
						or not str(r["retry_idempotence_bound_loop"]).contains("bound is 3 attempts") \
						or str(r["degraded_mode_bounds"]).is_empty() \
						or str(r["corruption_detection"]).is_empty() \
						or not str(r["error_surfacing_vs_swallow"]).contains("no invented outcome") \
						or str(r["recovery_procedure_invariants"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or str(r["feedback_surface"]).is_empty() \
						or not str(r["save_load_retire_mode_fate"]).contains("never cleared by loading") \
						or str(r["template_cited"]) != "70.42" \
						or str(r["host_cited"]) != "16.26" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + point)
	# Samples: partial zone rolled back whole,
	# prior assignment restored never cleared,
	# stale value marked never current, refused
	# edit surfaces why, retry idempotent and
	# bounded, impossible rows printed.
	var zone := failure_row(
		"room_zone_definition_assignment",
		"partial_failure", "during")
	if str(zone["standing"]) != "partial_zone_rolled_back" \
			or not str(zone["rollback_vs_forward_repair"]).contains("rolls back the partial zone whole") \
			or not str(zone["persisted_vs_undone"]).contains("none in words"):
		errs.append("partial zone")
	var occupant := failure_row("occupant_assignment",
		"rollback_vs_forward_repair", "during")
	if str(occupant["standing"]) != "rollback_prior_assignment" \
			or not str(occupant["rollback_vs_forward_repair"]).contains("never cleared silently"):
		errs.append("prior assignment")
	var value := failure_row("value_calculation",
		"degraded_operation", "during")
	if str(value["standing"]) != "degraded_stale_value" \
			or not str(value["degraded_mode_bounds"]).contains("marked stale") \
			or not str(value["degraded_mode_bounds"]).contains("never presented as current"):
		errs.append("stale value")
	var edit := failure_row("panel_edits",
		"error_surfacing_vs_silent_swallow", "before")
	if str(edit["standing"]) != "surfaced_with_reason" \
			or not str(edit["error_surfacing_vs_swallow"]).contains("why assignment was refused"):
		errs.append("refused edit reason")
	var retry := failure_row("panel_edits",
		"retry_idempotence", "after")
	if str(retry["standing"]) != "idempotent_retry" \
			or not str(retry["behaviour"]).contains("changes nothing further") \
			or not str(retry["retry_idempotence_bound_loop"]).contains("idempotence key"):
		errs.append("retry idempotence")
	if str(failure_row("room_zone_definition_assignment",
			"partial_failure", "before")["standing"]) != "impossible" \
			or str(failure_row("occupant_assignment",
			"degraded_operation", "during")["standing"]) != "impossible" \
			or str(failure_row("panel_edits",
			"degraded_operation", "after")["standing"]) != "impossible" \
			or str(failure_row("value_calculation",
			"rollback_vs_forward_repair", "after")["standing"]) \
			!= "forward_repair_only":
		errs.append("impossible rows")
	if str(failure_row("nope", "partial_failure", "during")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(failure_row("panel_edits", "nope", "during")["standing"]) \
			!= "rejected_unknown_form" \
			or str(failure_row("panel_edits", "partial_failure", "nope")["standing"]) \
			!= "rejected_unknown_failure_point":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
