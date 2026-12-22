class_name PanelSubReferenceCleanup
extends RefCounted

## Prompt 16.12 sole owner: panel sub-reference
## cleanup -- the rows beneath a panel subject
## (inventory, relationships, jobs, squads, wounds
## and treatment, scheduled actions) when the
## entities they reference die, are consumed or
## destroyed, depart or transform while the panel
## is open. Distinct file/class from Prompt 16
## InspectionModes (inspection_modes.gd), Prompt
## 16.1 ViewModeActions (view_mode_actions.gd),
## Prompt 16.2 nearest-creature selection (also
## inspection_modes.gd), Prompt 16.3
## BuildingContents (building_contents.gd), Prompt
## 16.4 ViewCreatureSubviews
## (view_creature_subviews.gd), Prompt 16.5
## ViewUnitDisclosure (view_unit_disclosure.gd),
## Prompt 16.6 PanelSubjectInvalidation
## (panel_subject_invalidation.gd), Prompt 16.7
## PanelFactProvenance (panel_fact_provenance.gd),
## Prompt 16.8 ProfileIdentityContinuity
## (profile_identity_continuity.gd), Prompt 16.9
## ThoughtPanelProvenance
## (thought_panel_provenance.gd), Prompt 16.10
## BuildingMaterialPartitions
## (building_material_partitions.gd) and Prompt
## 16.11 ObservableIntent (observable_intent.gd),
## whose owners stay untouched and are re-validated
## preserved in the gate; no earlier sub-reference
## cleanup owner existed (cascade_entity_cleanup.gd
## rules engine cascade cleanup, not panel rows).
## Cited never restated: subject close, freeze or
## retarget 16.6, profile identity through death
## 16.8, selection invalidation 15.10, tombstones
## and slot reuse 20.21, fixture contract 6.14.
## PARTIAL naming the 1 open row
## VERIFY-32.8-panel-subrefs (owner Prompt 16.12,
## type EVIDENCE, deadline before consumers rely
## on this insert): classic panel behaviour for
## dead subjects' inventory, relationships, jobs
## and schedules is unpinned, remembered panel
## behaviour is not baked in, every interim row,
## fate and marker below is candidate, interim,
## project-chosen and non-classic, and while the
## row is open this prompt and its consumers
## report PARTIAL naming it, never pass. No
## interim marker is presented as classic wording.
## Owner not yet wired into any live panel.

const PROMPT_OWNER := "16.12"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-32.8-panel-subrefs"
const VRF_IDS: Array[String] = [VRF_ID]
# The 10 panel families are the families ruled by
# 16.6 for the subject itself, cited here; this
# table governs only the rows beneath the subject
# and no family inherits another family's
# sub-reference fate by default -- every one of
# the 60 cells prints its own fate or a
# not-applicable ruling with a reason.
const FAMILIES: Array[String] = [
	"look_panel", "view_creature_g", "view_creature_i",
	"view_creature_p", "view_creature_w", "view_creature_z",
	"view_activity", "view_unit_panel", "building_panel",
	"item_panel"]
const CLASSES: Array[String] = [
	"inventory_item", "relationship_link",
	"job_assignment", "squad_assignment",
	"wound_treatment_entry", "scheduled_action"]
const FATES: Array[String] = [
	"tombstone_with_marker", "drop",
	"retarget_to_residue", "not_applicable"]
# Row fates by family and class, interim. A
# tombstoned row stays readable with its marker
# and is never actionable or zoomable; a dropped
# row vanishes and is re-derived, never
# resurrected, on reopen; the 1 retarget row
# (building contents) points at the dropped
# residue, zoomable but never actionable as the
# original. Relationship rows tombstone so a dead
# spouse stays distinguishable from a living one;
# job, squad and most inventory rows drop so no
# panel stays actionable against a deleted
# entity; wound history tombstones on the wounds
# panel but drops from the general summary; a
# cancelled scheduled action tombstones in the
# activity view but drops from the building queue.
const ROWS := {
	"look_panel": {
		"inventory_item": ["drop", "tile item row vanishes"],
		"relationship_link": ["not_applicable",
			"tile listing holds no relationship rows"],
		"job_assignment": ["not_applicable",
			"tile listing holds no job rows"],
		"squad_assignment": ["not_applicable",
			"tile listing holds no squad rows"],
		"wound_treatment_entry": ["not_applicable",
			"tile listing holds no wound rows"],
		"scheduled_action": ["not_applicable",
			"tile listing holds no schedule rows"]},
	"view_creature_g": {
		"inventory_item": ["not_applicable",
			"general view holds no inventory rows, 16.4 i view does"],
		"relationship_link": ["tombstone_with_marker",
			"deceased marker, read only"],
		"job_assignment": ["drop", "job row vanishes"],
		"squad_assignment": ["drop", "squad row vanishes"],
		"wound_treatment_entry": ["drop",
			"summary wound row vanishes, history stays on w view"],
		"scheduled_action": ["not_applicable",
			"general view holds no schedule rows"]},
	"view_creature_i": {
		"inventory_item": ["drop", "inventory row vanishes"],
		"relationship_link": ["not_applicable",
			"inventory view holds no relationship rows"],
		"job_assignment": ["not_applicable",
			"inventory view holds no job rows"],
		"squad_assignment": ["not_applicable",
			"inventory view holds no squad rows"],
		"wound_treatment_entry": ["not_applicable",
			"inventory view holds no wound rows"],
		"scheduled_action": ["not_applicable",
			"inventory view holds no schedule rows"]},
	"view_creature_p": {
		"inventory_item": ["not_applicable",
			"preferences name item types, not item entities"],
		"relationship_link": ["tombstone_with_marker",
			"deceased or departed marker, read only"],
		"job_assignment": ["not_applicable",
			"preferences hold no job rows"],
		"squad_assignment": ["not_applicable",
			"preferences hold no squad rows"],
		"wound_treatment_entry": ["not_applicable",
			"preferences hold no wound rows"],
		"scheduled_action": ["not_applicable",
			"preferences hold no schedule rows"]},
	"view_creature_w": {
		"inventory_item": ["not_applicable",
			"wounds view holds no inventory rows"],
		"relationship_link": ["not_applicable",
			"wounds view holds no relationship rows"],
		"job_assignment": ["not_applicable",
			"treatment jobs are wound rows here, not job rows"],
		"squad_assignment": ["not_applicable",
			"wounds view holds no squad rows"],
		"wound_treatment_entry": ["tombstone_with_marker",
			"closed or treater-deceased marker, read only"],
		"scheduled_action": ["not_applicable",
			"wounds view holds no schedule rows"]},
	"view_creature_z": {
		"inventory_item": ["not_applicable",
			"profile view holds no inventory rows"],
		"relationship_link": ["tombstone_with_marker",
			"deceased marker, read only"],
		"job_assignment": ["not_applicable",
			"profile view holds no job rows"],
		"squad_assignment": ["not_applicable",
			"profile view holds no squad rows"],
		"wound_treatment_entry": ["not_applicable",
			"profile view holds no wound rows"],
		"scheduled_action": ["not_applicable",
			"profile view holds no schedule rows"]},
	"view_activity": {
		"inventory_item": ["not_applicable",
			"activity view holds no inventory rows"],
		"relationship_link": ["not_applicable",
			"activity view holds no relationship rows"],
		"job_assignment": ["drop", "job row vanishes"],
		"squad_assignment": ["not_applicable",
			"activity view holds no squad rows"],
		"wound_treatment_entry": ["not_applicable",
			"activity view holds no wound rows"],
		"scheduled_action": ["tombstone_with_marker",
			"cancelled marker, read only"]},
	"view_unit_panel": {
		"inventory_item": ["not_applicable",
			"unit list holds no inventory rows"],
		"relationship_link": ["not_applicable",
			"unit list holds no relationship rows"],
		"job_assignment": ["drop", "job cell clears"],
		"squad_assignment": ["drop", "squad cell clears"],
		"wound_treatment_entry": ["not_applicable",
			"unit list holds no wound rows"],
		"scheduled_action": ["not_applicable",
			"unit list holds no schedule rows"]},
	"building_panel": {
		"inventory_item": ["retarget_to_residue",
			"row points at dropped contents, zoom only"],
		"relationship_link": ["not_applicable",
			"building panel holds no relationship rows"],
		"job_assignment": ["drop", "workshop job row vanishes"],
		"squad_assignment": ["not_applicable",
			"building panel holds no squad rows"],
		"wound_treatment_entry": ["not_applicable",
			"building panel holds no wound rows"],
		"scheduled_action": ["drop",
			"queued action row vanishes"]},
	"item_panel": {
		"inventory_item": ["drop",
			"container contents row vanishes"],
		"relationship_link": ["not_applicable",
			"item panel holds no relationship rows"],
		"job_assignment": ["drop", "haul job row vanishes"],
		"squad_assignment": ["not_applicable",
			"item panel holds no squad rows"],
		"wound_treatment_entry": ["not_applicable",
			"item panel holds no wound rows"],
		"scheduled_action": ["not_applicable",
			"item panel holds no schedule rows"]},
}
# Per class: referenced entity/state, exit
# triggers that can reach it, who owns cleanup,
# and cleanup obligations across jobs, claims,
# lists, relationships, inventories and
# schedules, each named or not applicable with a
# reason. The panel owns no cleanup and retains
# nothing: a displayed row never keeps its
# target, its jobs or its claims alive.
const CLASS_ROWS := {
	"inventory_item": {
		"entity": "item entity in a holder, container, building or tile row",
		"triggers": ["consumption", "destruction", "departure"],
		"cleanup_owner": "owning_engine",
		"obligations": {
			"jobs": "release haul and use jobs referencing the item",
			"claims": "release claims on the item",
			"lists": "remove from inventory and contents lists",
			"relationships": "not_applicable: items hold no relationship edges here",
			"inventories": "remove from holder and container inventories",
			"schedules": "not_applicable: items hold no scheduled actions"}},
	"relationship_link": {
		"entity": "spouse, family, friend, grudge or worship edge target",
		"triggers": ["death", "departure", "transformation"],
		"cleanup_owner": "entity_registry",
		"obligations": {
			"jobs": "not_applicable: edges own no jobs",
			"claims": "not_applicable: edges hold no claims",
			"lists": "leave living-relationship lists, stay in profile history",
			"relationships": "close the edge, reciprocal edge tombstoned same tick",
			"inventories": "not_applicable: edges hold no inventory",
			"schedules": "not_applicable: edges hold no scheduled actions"}},
	"job_assignment": {
		"entity": "job entity and its assigned worker or building",
		"triggers": ["death", "destruction", "departure"],
		"cleanup_owner": "owning_engine",
		"obligations": {
			"jobs": "cancel the job and release its worker",
			"claims": "release material claims held by the job",
			"lists": "remove from job and queue lists",
			"relationships": "not_applicable: jobs hold no relationship edges",
			"inventories": "release items reserved by the job",
			"schedules": "remove scheduled follow-up actions"}},
	"squad_assignment": {
		"entity": "squad entity and the member's place in it",
		"triggers": ["death", "departure"],
		"cleanup_owner": "owning_engine",
		"obligations": {
			"jobs": "cancel squad orders naming the member",
			"claims": "not_applicable: squad places hold no claims",
			"lists": "remove from squad roster lists",
			"relationships": "not_applicable: squad places are not relationship edges",
			"inventories": "release assigned-equipment claims",
			"schedules": "remove the member from squad schedules"}},
	"wound_treatment_entry": {
		"entity": "wound state and its treatment entry and treater",
		"triggers": ["death", "departure", "transformation"],
		"cleanup_owner": "owning_engine",
		"obligations": {
			"jobs": "cancel the treatment job",
			"claims": "not_applicable: wound entries hold no claims",
			"lists": "close the wound entry in wound lists",
			"relationships": "not_applicable: wound entries are not relationship edges",
			"inventories": "release reserved treatment supplies",
			"schedules": "cancel scheduled treatment actions"}},
	"scheduled_action": {
		"entity": "scheduled action and the entity that would perform it",
		"triggers": ["death", "destruction", "departure"],
		"cleanup_owner": "owning_engine",
		"obligations": {
			"jobs": "cancel the job the action would create",
			"claims": "release claims held for the action",
			"lists": "remove from schedule and activity lists",
			"relationships": "not_applicable: scheduled actions hold no edges",
			"inventories": "not_applicable: scheduled actions hold no inventory",
			"schedules": "remove the entry, it never re-fires"}},
}
# Cleanup order, interim: the owning engine and
# registry clean up first, panel rows update in
# the same tick, and only then is input accepted
# again, so no panel is ever actionable against a
# deleted entity and no 2 panels disagree.
# Cleanup by panel-refresh iteration order, where
# panels clean up at different times, is
# forbidden.
const CLEANUP_ORDER: Array[String] = [
	"owning_engine_cleanup", "registry_terminal_transition",
	"panel_rows_updated_same_tick", "input_accepted_again"]
const RETENTION := {
	"panel_row_retains_target": false,
	"panel_row_blocks_jobs": false,
	"panel_row_keeps_claim_alive": false,
	"cleanup_by_refresh_order": false,
	"panels_may_disagree": false}
# Identity, slot reuse and resurrection, citing
# 20.21: a row is keyed to entity id plus epoch,
# a reused slot or id never presents under a dead
# entity's row, and a transformed or raised
# target appears only under a printed retarget
# rule. Closing and reopening re-derives every
# row from the registry: dropped rows are never
# resurrected and tombstones re-derive with the
# same marker.
const IDENTITY_GUARD := {
	"key": "entity_id_plus_epoch_citing_20.21",
	"slot_reuse_presented": false,
	"reopen_resurrects_dropped_rows": false,
	"reopen_rederives_from_registry": true,
	"tombstone_actionable": false,
	"tombstone_zoomable": false,
	"tombstone_readable": true}
const RETARGET_RULES := {
	"building_contents_to_dropped_residue":
		"retarget_to_residue, zoom only, never actionable as the building contents row",
	"corpse_to_undead_relationship":
		"no retarget, relationship row stays tombstoned",
	"building_to_rubble_job_and_schedule":
		"no retarget, job and scheduled rows drop"}
# Faithful-versus-repaired hazards, interim
# rulings labelled project-chosen and non-classic
# while the VERIFY row is open: all 3 hazards are
# repaired, none silently preserved or silently
# fixed by a default, and later hazards join this
# table rather than acquiring private policies.
const HAZARDS := {
	"row_actionable_against_deleted_entity": "repaired",
	"subreference_retains_released_entity": "repaired",
	"panels_disagree_about_spouse_weapon_or_job": "repaired"}
# Observable surface per fate, interim: the
# player can always distinguish a living spouse,
# weapon or job from a tombstoned one, and a
# deleted entity's row is never presented as
# live. The subject's own close, freeze or
# retarget under 16.6 governs the whole panel and
# is cited, never restated; surviving sub-rows
# follow this table until that subject ruling
# closes or freezes the panel.
const OBSERVABLE := {
	"tombstone_with_marker": {
		"presentation": "row stays with interim deceased, closed or cancelled marker",
		"selectable": true, "zoomable": false,
		"actionable": false, "presented_as_live": false},
	"drop": {
		"presentation": "row vanishes, no marker survives",
		"selectable": false, "zoomable": false,
		"actionable": false, "presented_as_live": false},
	"retarget_to_residue": {
		"presentation": "row points at the dropped residue, labelled as residue",
		"selectable": true, "zoomable": true,
		"actionable": false, "presented_as_live": false},
	"not_applicable": {
		"presentation": "no row exists in this family",
		"selectable": false, "zoomable": false,
		"actionable": false, "presented_as_live": false}}
const FIXTURE_LEGS: Array[String] = [
	"look_panel_kill_consume_deconstruct_depart",
	"view_creature_g_kill_consume_deconstruct_depart",
	"view_creature_i_kill_consume_deconstruct_depart",
	"view_creature_p_kill_consume_deconstruct_depart",
	"view_creature_w_kill_consume_deconstruct_depart",
	"view_creature_z_kill_consume_deconstruct_depart",
	"view_activity_kill_consume_deconstruct_depart",
	"view_unit_panel_kill_consume_deconstruct_depart",
	"building_panel_kill_consume_deconstruct_depart",
	"item_panel_kill_consume_deconstruct_depart"]


static func cleanup_row(family: String,
		sub_class: String, event: Dictionary) -> Dictionary:
	# Prompt 6.14 assertable surface: apply the
	# table to 1 sub-reference row whose target
	# exited. Unknown family or class and triggers
	# that cannot reach the class reject; a reused
	# slot never presents its new occupant; a
	# transformed target retargets only where the
	# printed rule says so.
	if family not in FAMILIES:
		return {"outcome": "rejected_unknown_family",
			"interim": true, "verify": [VRF_ID]}
	if sub_class not in CLASSES:
		return {"outcome": "rejected_unknown_class",
			"interim": true, "verify": [VRF_ID]}
	var cell: Array = ROWS[family][sub_class]
	var fate := str(cell[0])
	var trigger := str(event.get("trigger", ""))
	if fate != "not_applicable" and trigger not in \
			CLASS_ROWS[sub_class]["triggers"]:
		return {"outcome": "rejected_trigger_cannot_reach",
			"family": family, "sub_class": sub_class,
			"interim": true, "verify": [VRF_ID]}
	var slot_reused := bool(event.get("slot_reused", false))
	var epoch_matches := bool(
		event.get("epoch_matches", true))
	var presented := "none"
	if fate == "tombstone_with_marker":
		presented = "tombstone_marker_only"
	elif fate == "retarget_to_residue":
		presented = "residue_only"
	if slot_reused and not epoch_matches:
		presented = "none_slot_reuse_blocked"
	var surface: Dictionary = OBSERVABLE[fate]
	return {"outcome": fate, "family": family,
		"sub_class": sub_class, "trigger": trigger,
		"reason_or_marker": str(cell[1]),
		"entity": str(CLASS_ROWS[sub_class]["entity"]),
		"cleanup_owner":
			str(CLASS_ROWS[sub_class]["cleanup_owner"]),
		"obligations": CLASS_ROWS[sub_class]["obligations"],
		"cleanup_order": CLEANUP_ORDER,
		"presented_entity": presented,
		"selectable": bool(surface["selectable"]),
		"zoomable": bool(surface["zoomable"]),
		"actionable": bool(surface["actionable"]),
		"presented_as_live":
			bool(surface["presented_as_live"]),
		"panel_retains_target": false,
		"subject_fate_cited": "16.6",
		"identity_cited": "16.8",
		"selection_cited": "15.10",
		"tombstone_cited": "20.21",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func attempt_action(family: String,
		sub_class: String) -> Dictionary:
	# No row in any family is actionable once its
	# target has exited; a retargeted residue row
	# zooms to the residue but never acts as the
	# original row.
	if family not in FAMILIES or sub_class not in CLASSES:
		return {"outcome": "rejected_unknown_row",
			"interim": true, "verify": [VRF_ID]}
	var fate := str(ROWS[family][sub_class][0])
	if fate == "retarget_to_residue":
		return {"outcome": "rejected_action_as_original",
			"zoomable": true, "actionable": false,
			"interim": true, "verify": [VRF_ID]}
	return {"outcome":
		"rejected_actionable_against_deleted_entity",
		"fate": fate, "zoomable": false,
		"actionable": false,
		"interim": true, "verify": [VRF_ID]}


static func reopen_row(family: String,
		sub_class: String) -> Dictionary:
	# Reopening re-derives rows from the registry:
	# dropped rows never resurrect, tombstones
	# re-derive with the same marker.
	if family not in FAMILIES or sub_class not in CLASSES:
		return {"outcome": "rejected_unknown_row",
			"interim": true, "verify": [VRF_ID]}
	var fate := str(ROWS[family][sub_class][0])
	return {"outcome": "rederived_from_registry",
		"fate": fate, "resurrected": false,
		"interim": true, "verify": [VRF_ID]}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check: open
	# each of the 10 panel families on a seeded
	# subject, then kill, consume, deconstruct and
	# depart its referenced entities, including
	# forced slot reuse. Descriptors only; negative
	# assertions name what must never happen.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"triggers": ["kill", "consume",
				"deconstruct", "depart",
				"forced_slot_reuse"],
			"negative_assertions": [
				"row actionable against a deleted entity",
				"sub-reference retaining a released entity",
				"reused slot presented under a dead row",
				"panels disagreeing by refresh order",
				"deleted entity row presented as live",
				"dropped row resurrected on reopen"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var applicable := 0
	var not_applicable := 0
	var tombstone := 0
	var drop := 0
	var retarget := 0
	for family in FAMILIES:
		for sub_class in CLASSES:
			var fate := str(ROWS[family][sub_class][0])
			if fate == "not_applicable":
				not_applicable += 1
			else:
				applicable += 1
				if fate == "tombstone_with_marker":
					tombstone += 1
				elif fate == "drop":
					drop += 1
				else:
					retarget += 1
	return {"families": FAMILIES.size(),
		"classes": CLASSES.size(),
		"cells": FAMILIES.size() * CLASSES.size(),
		"applicable_cells": applicable,
		"not_applicable_cells": not_applicable,
		"tombstone_cells": tombstone,
		"drop_cells": drop,
		"retarget_cells": retarget,
		"hazards": HAZARDS.size(),
		"retarget_rules": RETARGET_RULES.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["families"]) != 10 \
			or int(c["classes"]) != 6 \
			or int(c["cells"]) != 60 \
			or int(c["applicable_cells"]) != 18 \
			or int(c["not_applicable_cells"]) != 42 \
			or int(c["tombstone_cells"]) != 5 \
			or int(c["drop_cells"]) != 12 \
			or int(c["retarget_cells"]) != 1 \
			or int(c["hazards"]) != 3:
		errs.append("census " + str(c))
	# Every cell ruled with a fate and a reason or
	# marker; no cell silently absent.
	for family in FAMILIES:
		for sub_class in CLASSES:
			var cell: Array = ROWS[family][sub_class]
			if str(cell[0]) not in FATES \
					or str(cell[1]).is_empty():
				errs.append("cell " + family + sub_class)
	# Every class: entity, triggers, cleanup owner
	# and all 6 obligation domains named.
	for sub_class in CLASSES:
		var row: Dictionary = CLASS_ROWS[sub_class]
		if str(row["entity"]).is_empty() \
				or (row["triggers"] as Array).is_empty() \
				or str(row["cleanup_owner"]) not in \
					["panel", "entity_registry",
						"owning_engine"]:
			errs.append("class row " + sub_class)
		for domain in ["jobs", "claims", "lists",
				"relationships", "inventories",
				"schedules"]:
			if str(row["obligations"][domain]).is_empty():
				errs.append("obligation " + sub_class
					+ domain)
	# Retention, order and identity guard.
	if bool(RETENTION["panel_row_retains_target"]) \
			or bool(RETENTION["panel_row_blocks_jobs"]) \
			or bool(RETENTION["panel_row_keeps_claim_alive"]) \
			or bool(RETENTION["cleanup_by_refresh_order"]) \
			or bool(RETENTION["panels_may_disagree"]) \
			or CLEANUP_ORDER.size() != 4 \
			or bool(IDENTITY_GUARD["slot_reuse_presented"]) \
			or bool(IDENTITY_GUARD[
				"reopen_resurrects_dropped_rows"]) \
			or bool(IDENTITY_GUARD["tombstone_actionable"]) \
			or bool(IDENTITY_GUARD["tombstone_zoomable"]):
		errs.append("retention or identity guard")
	# Hazards all ruled repaired, interim labelled.
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	# Samples: dead spouse tombstones read only,
	# consumed inventory drops, building contents
	# retarget to residue, slot reuse never
	# presents the new occupant, no row actionable.
	var spouse := cleanup_row("view_creature_g",
		"relationship_link", {"trigger": "death"})
	if str(spouse["outcome"]) != "tombstone_with_marker" \
			or bool(spouse["actionable"]) \
			or bool(spouse["zoomable"]) \
			or bool(spouse["presented_as_live"]):
		errs.append("spouse tombstone")
	var weapon := cleanup_row("view_creature_i",
		"inventory_item", {"trigger": "consumption"})
	if str(weapon["outcome"]) != "drop" \
			or bool(weapon["selectable"]):
		errs.append("weapon drop")
	var contents := cleanup_row("building_panel",
		"inventory_item", {"trigger": "destruction"})
	if str(contents["outcome"]) != "retarget_to_residue" \
			or not bool(contents["zoomable"]) \
			or bool(contents["actionable"]):
		errs.append("contents retarget")
	var reused := cleanup_row("view_creature_g",
		"relationship_link", {"trigger": "death",
			"slot_reused": true, "epoch_matches": false})
	if str(reused["presented_entity"]) != \
			"none_slot_reuse_blocked":
		errs.append("slot reuse presented")
	var bad_trigger := cleanup_row("view_creature_i",
		"inventory_item", {"trigger": "death"})
	if str(bad_trigger["outcome"]) != \
			"rejected_trigger_cannot_reach":
		errs.append("bad trigger")
	for family in FAMILIES:
		for sub_class in CLASSES:
			if bool(attempt_action(family,
					sub_class)["actionable"]):
				errs.append("actionable " + family
					+ sub_class)
			if bool(reopen_row(family,
					sub_class)["resurrected"]):
				errs.append("resurrected " + family
					+ sub_class)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
