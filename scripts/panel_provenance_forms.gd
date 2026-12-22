class_name PanelProvenanceForms
extends RefCounted

## Prompt 16.28 sole owner: panel provenance
## forms -- room/zone value derivation and
## assignment lineage, the provenance layer
## only. Distinct file/class from Prompt 16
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
## (panel_aggregation_forms.gd) and Prompt
## 16.27 PanelFailureForms
## (panel_failure_forms.gd), whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier panel
## provenance-form owner existed.
## Cited never restated: host Prompt 16.27,
## the single provenance record template
## 70.43 (a-N36: thing and provenance
## classes, origin event and
## originator/source attribution, derivation
## chain steps with per-step source,
## copied-versus-original status and copy
## generation, inherited-versus-acquired
## traits/state with inheritance source,
## provenance loss points and forgery forms
## with detection, lineage persistence
## across save/load/retire/transform/
## transfer/mode-transfer,
## unknown/unattributable provenance
## representation, VERIFY status per row),
## subordinate registers 140.28 and 444.25
## by label only, and fixture contract 6.14.
## This insert mints no rival provenance
## vocabulary and prints only its own rows
## instantiating the 70.43 template; built
## before 70.43 lands, its rows print
## labelled interim and the build reports
## PARTIAL naming 70.43. Generation,
## inheritance and detection rules below are
## interim/project-chosen where unpinned,
## printed with identities so the Check can
## stage original, copied, inherited,
## acquired, forged and provenance-lost
## cases concretely. No faithful quirk --
## copied definitions presented as
## originals, values retaining contributions
## from removed furniture or departed
## occupants, inherited terms conflated with
## acquired edits, or value provenance lost
## across resize, reassign or save/load --
## is silently preserved or fixed; each is
## ruled repaired interim below. PARTIAL
## naming the 1 open row
## VERIFY-48.22-16-28-provenance (owner
## Prompt 16.28, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 origin, derivation chain,
## source attribution, copied-versus-
## original, inherited-versus-acquired,
## provenance loss/forgery and lineage
## persistence for every row below are
## unpinned, no remembered classic
## behaviour is baked in, every interim row
## is interim, project-chosen and non-classic,
## and while the row is open
## this prompt and its consumers report
## PARTIAL naming it, never pass. Owner not
## yet wired into any live panel system.

const PROMPT_OWNER := "16.28"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-48.22-16-28-provenance"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with provenance forms at
# 3 steps interim. At origin, during
# derivation and across a boundary are 3
# distinct rows, never merged, and no row
# inherits another row's fields.
const SURFACES: Array[String] = [
	"room_zone_definition_assignment",
	"value_calculation",
	"occupant_assignment",
	"panel_edits"]
const FORMS: Array[String] = [
	"origin_derivation_chain",
	"source_attribution",
	"copied_vs_original",
	"inherited_vs_acquired",
	"provenance_loss_forgery",
	"lineage_persistence"]
const STEPS: Array[String] = [
	"at_origin", "during_derivation",
	"across_boundary"]
# Standing per surface and form interim.
# Impossible combinations print as
# impossible: a value is derived, never
# copied as an original, and copying a room
# or zone creates no occupant assignment,
# so copied-versus-original cannot arise on
# the value or occupant surfaces.
const MATRIX := {
	"room_zone_definition_assignment": {
		"origin_derivation_chain": "origin_chain_definition",
		"source_attribution": "source_attributed_definition",
		"copied_vs_original": "copied_definition_generation",
		"inherited_vs_acquired": "inherited_acquired_definition",
		"provenance_loss_forgery": "loss_forgery_detected_definition",
		"lineage_persistence": "lineage_preserved_definition"},
	"value_calculation": {
		"origin_derivation_chain": "value_derivation_chain",
		"source_attribution": "source_attributed_value",
		"copied_vs_original": "impossible",
		"inherited_vs_acquired": "inherited_acquired_value",
		"provenance_loss_forgery": "loss_forgery_detected_value",
		"lineage_persistence": "lineage_preserved_value"},
	"occupant_assignment": {
		"origin_derivation_chain": "assignment_origin_chain",
		"source_attribution": "source_attributed_assignment",
		"copied_vs_original": "impossible",
		"inherited_vs_acquired": "inherited_acquired_assignment",
		"provenance_loss_forgery": "loss_forgery_detected_assignment",
		"lineage_persistence": "lineage_preserved_assignment"},
	"panel_edits": {
		"origin_derivation_chain": "edit_extends_chain",
		"source_attribution": "source_attributed_edit",
		"copied_vs_original": "copied_edit_generation",
		"inherited_vs_acquired": "inherited_acquired_edit",
		"provenance_loss_forgery": "loss_forgery_detected_edit",
		"lineage_persistence": "lineage_preserved_edit"}}
const SURFACE_ROWS := {
	"room_zone_definition_assignment": {
		"thing": "thing and provenance classes interim: 1 room or zone definition by identity, its tiles, use and assignment, with definition, furniture and occupant identities named",
		"origin": "origin event and originator interim: each definition is attributed to its creating edit by identity, and a resized or redefined definition names its prior definition identity as the previous chain step; an original definition has no prior definition in words",
		"derivation": "derivation chain interim: creating edit, then each resize, redefine and overlap step in order, each step naming its source edit and the prior definition it derived from, append-only and never rewriting prior steps",
		"source": "source attribution interim: every definition term is attributed to the edit that introduced it or to the prior definition it was inherited from, by identity; unattributed terms print unknown, never silently dropped",
		"copy": "copied-versus-original interim: an original definition is generation 0; a copied definition carries its source definition identity and copy generation is source generation plus 1, a copy of a copy increments again and never resets, and a copied room claiming original definition or generation 0 is a forged provenance row",
		"inherited": "inherited-versus-acquired interim: tiles and terms retained through resize or redefine are inherited from the prior definition with that source named, tiles and terms added are acquired by the resizing edit, and terms on removed tiles leave the current definition while remaining in the chain history; inherited and acquired print as a stated split, never conflated",
		"loss_forgery": "provenance loss and forgery interim: loss is recorded at the step where a prior definition or creating edit identity is missing and prints as loss, never unknown or silent continuity; forgery is a copied definition presented as original, a generation that does not equal source generation plus 1, or a chain step whose source does not match the prior definition, detected at edit commit, on panel open and on load by checking source identity and generation arithmetic",
		"lineage": "lineage persistence interim: resize, reassign, overlap, save, load, retire, transform, transfer and mode transfer preserve origin, chain, copy status, generation and the inherited-versus-acquired split exactly as rowed; no boundary upgrades a copy to an original, fills a lost step or invents an ungranted outcome",
		"display": "provenance display interim: the panel states the definition origin, creating edit, prior definition where 1 exists, original or copied status and generation, and what resize and reassignment preserve"},
	"value_calculation": {
		"thing": "thing and provenance classes interim: 1 room or zone value by identity, derived from named definition terms, furniture and buildings present, surfaces and the occupant term, each contributor by identity",
		"origin": "origin event and originator interim: a value originates in 1 complete derivation over the definition and contents standing at that step, attributed to that derivation step and its input identities, never to a prior value number copied forward as current",
		"derivation": "derivation chain interim: every value prints its derivation in steps, definition terms first, then each contributing furniture or building identity, then surface terms, then the occupant term with its rowed contribution including 0 or excluded in words where that is the ruling, so a value is auditable to its sources rather than an unattributed number",
		"source": "source attribution interim: each contribution is attributed to its furniture, building, surface, occupant or definition-term source identity and amount; unknown value contributions print as unknown with their step named, never silently dropped from the derivation",
		"copy": "copied-versus-original interim: no copy distinction in words on this surface; a value is derived, never copied, and a copied room or zone value must be re-derived from its own contents, so a carried-over number claiming derivation is forged or stale provenance",
		"inherited": "inherited-versus-acquired interim: contributions from furniture, buildings and definition terms still present are inherited from those sources with identities named, contributions from newly added furniture or terms are acquired at the derivation step that first includes them, and contributions from removed furniture or departed occupants are removed in the same step and never retained",
		"loss_forgery": "provenance loss and forgery interim: loss is a derivation step or contributor identity missing, printed as loss at that step, distinct from an unknown contribution; forgery or stale provenance is a value retaining contributions from removed furniture or departed occupants, or claiming contributors not present, detected before the value is presented, on panel open and on load by re-deriving from present identities and comparing contributor sets",
		"lineage": "lineage persistence interim: resize, reassign, overlap, save, load, retire, transform, transfer and mode transfer preserve the derivation chain, contributor identities and loss or unknown marks exactly as rowed; a boundary never re-derives silently over changed contents while presenting the old derivation as current, and rowed loss stays loss",
		"display": "provenance display interim: the panel states every contributing furniture, building, surface, occupant and definition term with its source, and marks unknown or lost contributions in place"},
	"occupant_assignment": {
		"thing": "thing and provenance classes interim: 1 occupant assignment by occupant identity and room or zone identity, with the assigning edit or system and any prior assignment named",
		"origin": "origin event and originator interim: each assignment derives from its assigning edit or assigning system by identity, naming the prior occupant assignment or prior definition where 1 existed; an assignment with no assigning source prints unknown, never an invented originator",
		"derivation": "derivation chain interim: assigning edit or system, then each reassignment step in order naming its source and the prior assignment it superseded, append-only and never rewriting prior steps",
		"source": "source attribution interim: the assignment is attributed to its assigning edit or system, the room function terms to the definition in force, and the occupant identity to the occupant; no term is attributed to a prior occupant",
		"copy": "copied-versus-original interim: no copy distinction in words on this surface; copying a room or zone definition creates no occupant assignment, and an occupant is assigned only by a new assigning edit or system step, never by inheriting a copied assignment as original",
		"inherited": "inherited-versus-acquired interim: an assignment inherits the room or zone function and definition terms in force from the definition, and acquires the occupant identity, assigning source and assignment step on assignment or reassignment; it inherits nothing from the prior occupant, whose identity and state leave with the prior assignment, and inherited and acquired print as a stated split",
		"loss_forgery": "provenance loss and forgery interim: loss is a missing assigning source or prior assignment identity, printed as loss at that step; forgery is an assignment claiming a prior occupant's lineage, an assigning source that did not make it, or a copied assignment presented as made, detected at assignment commit, on panel open and on load by checking assigning source and chain step identities",
		"lineage": "lineage persistence interim: reassign, resize, overlap, save, load, retire, transform, transfer and mode transfer preserve assigning source, chain and the inherited-versus-acquired split exactly as rowed; transfer adds a transfer step with its source and never rewrites the assigning step",
		"display": "provenance display interim: the panel states the assignment origin and assigning source, what it inherits from the definition, what it acquired on reassignment, and what reassignment preserves"},
	"panel_edits": {
		"thing": "thing and provenance classes interim: 1 panel edit by identity against named room, zone, definition, furniture, occupant, assignment or value targets",
		"origin": "origin event and originator interim: each edit is attributed to its own edit identity and source, and names the chain step it extends; an edit claiming another edit as its origin is forged provenance",
		"derivation": "derivation chain interim: each edit extends the derivation chain by exactly 1 appended step without rewriting prior steps, and a correction is a new superseding step naming the step it supersedes, reaching every consumer the original reached",
		"source": "source attribution interim: every change an edit makes is attributed to that edit identity, and every term it leaves standing keeps its earlier source attribution unchanged",
		"copy": "copied-versus-original interim: an original edit is generation 0; a copied edit is a new edit carrying its source edit identity with copy generation source generation plus 1, applied as its own step, and never presents as the original edit or reuses the original step",
		"inherited": "inherited-versus-acquired interim: terms an edit leaves standing are inherited from their earlier sources, terms it introduces or changes are acquired by that edit, and the split prints per term, never conflated into the edit claiming the whole definition",
		"loss_forgery": "provenance loss and forgery interim: loss is a missing prior step or source identity in the chain an edit extends, printed as loss and never silently bridged; forgery is rewriting, reordering or deleting prior steps, or claiming a source edit that did not occur, detected at edit commit, on panel open and on load by checking step order, source identities and generation arithmetic",
		"lineage": "lineage persistence interim: save, load, retire, transform, transfer and mode transfer preserve every edit step, source, generation and supersession exactly as rowed; no boundary compacts the chain into a single unattributed state or drops superseded steps from history",
		"display": "provenance display interim: the panel states each edit origin and generation, the step it extends or supersedes, and what lineage the edit preserves"}}
const FORM_ROWS := {
	"origin_derivation_chain": {
		"template_form": "origin and derivation chain interim in 70.43 terms: origin event, originator and each derivation step with per-step source, distinct from source attribution of individual terms",
		"behaviour": "behaviour interim: the chain is append-only in step order, each step names its source and the prior step it derived from, and a thing with no origin or derivation-chain row is rejected, never given an invented origin"},
	"source_attribution": {
		"template_form": "source attribution interim in 70.43 terms: originator and source attribution per term and per step, distinct from the chain order itself",
		"behaviour": "behaviour interim: every term and contribution carries its source identity or prints unknown in place; attribution is never borrowed from a neighbouring term, a prior occupant or the most recent edit"},
	"copied_vs_original": {
		"template_form": "copied-versus-original status interim in 70.43 terms: copy status and copy generation with source identity, distinct from inherited-versus-acquired state",
		"behaviour": "behaviour interim: original is generation 0, copied carries source identity and generation source generation plus 1, copying never resets generation or upgrades a copy to an original, and a copy claim with no copied-versus-original row is rejected"},
	"inherited_vs_acquired": {
		"template_form": "inherited-versus-acquired traits and state interim in 70.43 terms: the split with inheritance source per term, distinct from copied-versus-original status",
		"behaviour": "behaviour interim: inherited terms name their inheritance source and acquired terms name the acquiring edit or step, the split is printed per term, and inherited never collapses with acquired without a row"},
	"provenance_loss_forgery": {
		"template_form": "provenance loss points and forgery forms interim in 70.43 terms: loss point, forgery form and detection, distinct from unknown provenance and from genuine descent",
		"behaviour": "behaviour interim: loss prints as loss at its named point, forged attribution prints as forged with its detection, genuine descent is a chain whose every step source and generation checks pass, and loss never collapses with unknown and forged never collapses with genuine without a row"},
	"lineage_persistence": {
		"template_form": "lineage persistence interim in 70.43 terms: persistence across save, load, retire, transform, transfer and mode transfer, with the lineage outcome per boundary",
		"behaviour": "behaviour interim: exactly the rowed lineage survives each boundary, transform and transfer append their own sourced step, ungranted outcomes are not invented at boundaries, and rowed loss is represented as loss after the boundary, never unknown or silent continuity"}}
const HAZARDS := {
	"copied_definitions_presented_as_originals": "repaired",
	"values_retaining_removed_furniture_or_departed_occupants": "repaired",
	"inherited_terms_conflated_with_acquired_edits": "repaired",
	"value_provenance_lost_across_resize_reassign_save_load": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"original_copied_definitions",
	"inherited_acquired_resize_reassign",
	"value_derivation_removed_departed",
	"forged_and_lost_provenance",
	"save_load_transform_transfer_lineage"]
const UNKNOWN := "unknown and unattributable provenance interim: a contribution, term or source that was never recorded prints unknown with its step named, a source identity that is missing after being recorded prints loss at the loss point, and a claim whose source or generation check fails prints forged; unknown, loss and forged are 3 distinct representations, none is silently dropped, filled in or upgraded"
const JOINT := "joint provenance interim: joint claims compose row-by-row per surface, form and step, and any interaction between derivations, such as overlap sharing a contributor or a resize changing a value derivation, is its own row, never ordering accident"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede by an appended step in the printed form and reach every consumer the original reached, never by rewriting prior steps or silent edit of 1 side of a lineage only"


static func provenance_row(surface: String,
		form: String, step: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.43 provenance tuple for 1 surface
	# crossed with 1 provenance form at 1 step.
	# Host Prompt 16.27 cited, restated none.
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
	var copy_status := str(s["copy"])
	if impossible:
		behaviour = "impossible combination, printed as impossible interim: " \
			+ _impossible_reason(surface) \
			+ "; no provenance behaviour is printed for an impossible row and no other row's behaviour is borrowed"
	elif step == "at_origin":
		behaviour += "; step at origin interim: the origin event, originator, copy status and generation are recorded at creation, before any derivation step extends the chain"
	elif step == "during_derivation":
		behaviour += "; step during derivation interim: each derivation, resize, reassign or edit step appends 1 sourced step, updates the inherited-versus-acquired split, and leaves every prior step unchanged"
	else:
		behaviour += "; step across boundary interim: save, load, retire, transform, transfer and mode transfer preserve the rowed lineage exactly, append a sourced transform or transfer step where rowed, and never upgrade, fill or clear provenance at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"thing_provenance_classes": str(s["thing"]) \
			+ (" (impossible combination, printed as impossible)" if impossible else ""),
		"standing": standing,
		"provenance_form": str(f["template_form"]),
		"origin_event_originator": str(s["origin"]),
		"derivation_chain_steps": str(s["derivation"]),
		"source_attribution": str(s["source"]),
		"copied_vs_original_generation": copy_status,
		"inherited_vs_acquired": str(s["inherited"]),
		"loss_forgery_detection": str(s["loss_forgery"]),
		"lineage_persistence": str(s["lineage"]),
		"unknown_unattributable": UNKNOWN,
		"joint_provenance": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed provenance shows no invented attribution and no surface presents interim as classic",
		"template_cited": "70.43",
		"host_cited": "16.27",
		"parallel_registers_cited": "140.28 and 444.25 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func _impossible_reason(surface: String) -> String:
	if surface == "value_calculation":
		return "a value is derived from present contributors, never copied, so the copied_vs_original form cannot arise on the value calculation surface; a carried-over number is rowed as forged or stale provenance instead"
	return "copying a room or zone definition creates no occupant assignment, so the copied_vs_original form cannot arise on the occupant assignment surface; assignment requires a new assigning step"


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# original, copied, inherited, acquired,
	# forged and provenance-lost cases for each
	# surface, save/load, transform and transfer
	# where rowed, with an undisturbed original
	# and lineage persistence and loss as
	# negative controls, never a single
	# undisturbed original alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged original, copied, inherited, acquired, forged and provenance-lost definitions, values, assignments and edits, resized, reassigned, overlapped and taken across save/load, transform and transfer where rowed, with an undisturbed original, each variant, and lineage persistence and loss as negative controls",
			"negative_assertions": [
				"a copied room or zone definition is presented as an original",
				"a value retains contributions from removed furniture or departed occupants",
				"inherited definition terms are conflated with acquired edits",
				"value provenance is lost across resize, reassign or save/load",
				"copied collapses with original, inherited with acquired, forged attribution with genuine descent, or provenance loss with unknown provenance without a row",
				"a thing has no origin or derivation-chain row, or a copy claim has no copied-versus-original row",
				"source attribution or lineage outcomes have no rule, or a row lacks 70.43 fields",
				"rival vocabulary against 70.43, host 16.27 restated, or an interim provenance rule is presented as classic"],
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
				var standing := str(provenance_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var origin_rows := 0
	var source_rows := 0
	var copied_rows := 0
	var inherited_rows := 0
	var loss_forgery_rows := 0
	var lineage_rows := 0
	for standing in counts:
		var n := int(counts[standing])
		if standing.begins_with("origin_chain") \
				or standing in ["value_derivation_chain",
					"assignment_origin_chain",
					"edit_extends_chain"]:
			origin_rows += n
		elif standing.begins_with("source_attributed"):
			source_rows += n
		elif standing.begins_with("copied_"):
			copied_rows += n
		elif standing.begins_with("inherited_acquired"):
			inherited_rows += n
		elif standing.begins_with("loss_forgery_detected"):
			loss_forgery_rows += n
		elif standing.begins_with("lineage_preserved"):
			lineage_rows += n
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() \
			* STEPS.size(),
		"origin_chain_rows": origin_rows,
		"source_rows": source_rows,
		"copied_original_rows": copied_rows,
		"inherited_acquired_rows": inherited_rows,
		"loss_forgery_rows": loss_forgery_rows,
		"lineage_rows": lineage_rows,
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
			or int(c["origin_chain_rows"]) != 12 \
			or int(c["source_rows"]) != 12 \
			or int(c["copied_original_rows"]) != 6 \
			or int(c["inherited_acquired_rows"]) != 12 \
			or int(c["loss_forgery_rows"]) != 12 \
			or int(c["lineage_rows"]) != 12 \
			or int(c["impossible_rows"]) != 6 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		errs.append("census " + str(c))
	# Every row prints the full 70.43 tuple:
	# thing and provenance classes, origin and
	# originator, derivation steps, source
	# attribution, copied-versus-original and
	# generation, inherited-versus-acquired,
	# loss/forgery detection, lineage
	# persistence, unknown representation,
	# citations exact.
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := provenance_row(surface, form, step)
				if str(r["thing_provenance_classes"]).is_empty() \
						or str(r["provenance_form"]).is_empty() \
						or str(r["origin_event_originator"]).is_empty() \
						or str(r["derivation_chain_steps"]).is_empty() \
						or str(r["source_attribution"]).is_empty() \
						or str(r["copied_vs_original_generation"]).is_empty() \
						or str(r["inherited_vs_acquired"]).is_empty() \
						or str(r["loss_forgery_detection"]).is_empty() \
						or not str(r["lineage_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unattributable"]).contains("3 distinct representations") \
						or not str(r["joint_provenance"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented attribution") \
						or str(r["template_cited"]) != "70.43" \
						or str(r["host_cited"]) != "16.27" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	# Samples: copied definition generation,
	# value derivation auditable with removed
	# and departed contributions excluded,
	# assignment inherits definition not prior
	# occupant, edit appends without rewriting,
	# impossible rows printed.
	var copied := provenance_row(
		"room_zone_definition_assignment",
		"copied_vs_original", "at_origin")
	if str(copied["standing"]) != "copied_definition_generation" \
			or not str(copied["copied_vs_original_generation"]).contains("generation 0") \
			or not str(copied["copied_vs_original_generation"]).contains("source generation plus 1") \
			or not str(copied["copied_vs_original_generation"]).contains("forged provenance row"):
		errs.append("copied definition")
	var value := provenance_row("value_calculation",
		"origin_derivation_chain", "during_derivation")
	if str(value["standing"]) != "value_derivation_chain" \
			or not str(value["derivation_chain_steps"]).contains("auditable to its sources") \
			or not str(value["inherited_vs_acquired"]).contains("removed furniture or departed occupants") \
			or not str(value["source_attribution"]).contains("never silently dropped"):
		errs.append("value derivation")
	var assignment := provenance_row(
		"occupant_assignment",
		"inherited_vs_acquired", "during_derivation")
	if str(assignment["standing"]) != "inherited_acquired_assignment" \
			or not str(assignment["inherited_vs_acquired"]).contains("inherits nothing from the prior occupant"):
		errs.append("assignment inheritance")
	var edit := provenance_row("panel_edits",
		"origin_derivation_chain", "during_derivation")
	if str(edit["standing"]) != "edit_extends_chain" \
			or not str(edit["derivation_chain_steps"]).contains("without rewriting prior steps"):
		errs.append("edit chain")
	var boundary := provenance_row("value_calculation",
		"lineage_persistence", "across_boundary")
	if str(boundary["standing"]) != "lineage_preserved_value" \
			or not str(boundary["behaviour"]).contains("never upgrade, fill or clear"):
		errs.append("lineage boundary")
	if str(provenance_row("value_calculation",
			"copied_vs_original", "at_origin")["standing"]) != "impossible" \
			or str(provenance_row("occupant_assignment",
			"copied_vs_original", "across_boundary")["standing"]) != "impossible":
		errs.append("impossible rows")
	if str(provenance_row("nope", "copied_vs_original", "at_origin")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(provenance_row("panel_edits", "nope", "at_origin")["standing"]) \
			!= "rejected_unknown_form" \
			or str(provenance_row("panel_edits", "copied_vs_original", "nope")["standing"]) \
			!= "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
