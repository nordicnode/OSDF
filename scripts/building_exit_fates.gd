class_name BuildingExitFates
extends RefCounted

## Prompt 16.13 sole owner: building exit fates --
## deconstruction, destruction by fire, collapse
## or siege, and abandonment, per material
## partition cited from Prompt 16.10 (fabric,
## contents, fuel, staged inputs, products, plus
## 16.10's sixth partition mechanism/ammunition).
## Distinct file/class from Prompt 16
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
## (building_material_partitions.gd), Prompt 16.11
## ObservableIntent (observable_intent.gd) and
## Prompt 16.12 PanelSubReferenceCleanup
## (panel_sub_reference_cleanup.gd), whose owners
## stay untouched and are re-validated preserved
## in the gate; no earlier building-exit owner
## existed (cascade_entity_cleanup.gd rules engine
## cascade cleanup, not building exit fates).
## Cited never restated: partitions 16.10, cascade
## cleanup 12.50, job claim-release order 18.12,
## tombstones and slot reuse 20.21, fixture
## contract 6.14. Classic building-assignment
## binds name bed, chair, table, cage, chain,
## coffin, statue and rack/stand anchors; no
## workshop room assignment is evidenced; a
## separate ASSIGN_LOCATION bind exists and its
## cleanup on exit is VERIFY-open under the same
## row; Pen/Pasture is an activity zone.
## PARTIAL naming the 1 open row
## VERIFY-32.9-building-exits (owner Prompt
## 16.13, type EVIDENCE, deadline before consumers
## rely on this insert): classic deconstruction
## and destruction refunds and contents fate are
## unpinned per partition, remembered building
## behaviour is not baked in, every interim row
## below is candidate, interim, project-chosen and non-classic,
## and while the row is open
## this prompt and its consumers report PARTIAL
## naming it, never pass. No refund fraction,
## probability or string is asserted as classic.
## Owner not yet wired into any live building
## engine; the building engine is a post-70
## consumer.

const PROMPT_OWNER := "16.13"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-32.9-building-exits"
const VRF_IDS: Array[String] = [VRF_ID]
const CAUSES: Array[String] = [
	"deconstruction", "destruction_fire",
	"destruction_collapse", "destruction_siege",
	"abandonment"]
# Partitions cited from 16.10, never redefined:
# the 5 the spec names plus 16.10's sixth.
const PARTITIONS: Array[String] = [
	"construction_fabric", "stored_contents",
	"loaded_fuel", "staged_ingredients",
	"products_awaiting_hauling",
	"mechanism_or_ammunition"]
const FATES: Array[String] = [
	"dropped_to_ground", "refunded_to_stock",
	"destroyed", "converted_to_residue",
	"remains_in_place_abandoned"]
# Per-cause rows, interim. No cause inherits
# another cause's fates and deconstruction
# refunds never extend to destruction: in fact
# no row refunds to stock at all -- deconstruction
# drops every partition to the ground for ordinary
# hauling to reclaim, so nothing teleports into a
# stockpile. Fire destroys contents, fuel, staged
# inputs and products and leaves named residue
# for fabric and mechanism; collapse and siege
# drop everything except fabric, which becomes
# rubble residue; abandonment leaves every
# partition in place, physically present for a
# later reclaim but no longer a fortress building.
const ROWS := {
	"deconstruction": {
		"trigger": "player deconstruction designation completed by a worker",
		"performer": "building_engine",
		"state_before": "standing, possibly stocked and queued",
		"fates": {
			"construction_fabric": ["dropped_to_ground", "building material item on the tile"],
			"stored_contents": ["dropped_to_ground", "contents on the tile"],
			"loaded_fuel": ["dropped_to_ground", "unburned fuel on the tile"],
			"staged_ingredients": ["dropped_to_ground", "staged inputs on the tile, claims released"],
			"products_awaiting_hauling": ["dropped_to_ground", "products on the tile"],
			"mechanism_or_ammunition": ["dropped_to_ground", "mechanism or ammunition on the tile"]}},
	"destruction_fire": {
		"trigger": "fire destroys the building, cascade cited 12.50",
		"performer": "cascade_owner_citing_12.50",
		"state_before": "standing and burning",
		"fates": {
			"construction_fabric": ["converted_to_residue", "ash and charred residue"],
			"stored_contents": ["destroyed", "contents burned, printed loss"],
			"loaded_fuel": ["destroyed", "fuel burned, printed loss"],
			"staged_ingredients": ["destroyed", "staged inputs burned, never refunded"],
			"products_awaiting_hauling": ["destroyed", "products burned, printed loss"],
			"mechanism_or_ammunition": ["converted_to_residue", "melted scrap residue"]}},
	"destruction_collapse": {
		"trigger": "collapse destroys the building, cascade cited 12.50",
		"performer": "cascade_owner_citing_12.50",
		"state_before": "standing under failing support",
		"fates": {
			"construction_fabric": ["converted_to_residue", "rubble residue"],
			"stored_contents": ["dropped_to_ground", "contents on the tile among rubble"],
			"loaded_fuel": ["dropped_to_ground", "fuel on the tile"],
			"staged_ingredients": ["dropped_to_ground", "staged inputs on the tile, never refunded"],
			"products_awaiting_hauling": ["dropped_to_ground", "products on the tile"],
			"mechanism_or_ammunition": ["dropped_to_ground", "mechanism or ammunition on the tile"]}},
	"destruction_siege": {
		"trigger": "hostile destruction during siege, cascade cited 12.50",
		"performer": "cascade_owner_citing_12.50",
		"state_before": "standing under attack",
		"fates": {
			"construction_fabric": ["converted_to_residue", "rubble residue"],
			"stored_contents": ["dropped_to_ground", "contents on the tile, lootable"],
			"loaded_fuel": ["dropped_to_ground", "fuel on the tile"],
			"staged_ingredients": ["dropped_to_ground", "staged inputs on the tile, never refunded"],
			"products_awaiting_hauling": ["dropped_to_ground", "products on the tile"],
			"mechanism_or_ammunition": ["dropped_to_ground", "mechanism or ammunition on the tile"]}},
	"abandonment": {
		"trigger": "fortress abandonment or retire, building left behind",
		"performer": "fortress_exit_owner",
		"state_before": "standing at fortress exit",
		"fates": {
			"construction_fabric": ["remains_in_place_abandoned", "fabric stands, no longer a fortress building"],
			"stored_contents": ["remains_in_place_abandoned", "contents left in place"],
			"loaded_fuel": ["remains_in_place_abandoned", "fuel left in place"],
			"staged_ingredients": ["remains_in_place_abandoned", "staged inputs left in place, claims released"],
			"products_awaiting_hauling": ["remains_in_place_abandoned", "products left in place"],
			"mechanism_or_ammunition": ["remains_in_place_abandoned", "mechanism or ammunition left in place"]}},
}
# Cleanup reference classes, interim: each names
# its cancellation or release owner and order
# relative to the terminal transition. Job claims
# follow 18.12, cited; assignment anchors are the
# 8 classic building-assignment anchors plus
# Pen/Pasture zone assignments; ASSIGN_LOCATION
# cleanup is VERIFY-open and prints as such, never
# guessed; no workshop room assignment exists to
# release.
const CLEANUP_CLASSES := {
	"queued_and_inflight_jobs": {
		"owner": "job_engine_citing_18.12",
		"action": "cancel jobs targeting the building, release material claims in 18.12 order, before terminal transition"},
	"hauling_jobs": {
		"owner": "job_engine_citing_18.12",
		"action": "cancel hauling jobs for contents and staged inputs, release their claims, before terminal transition"},
	"room_zone_assignment_anchors": {
		"owner": "assignment_owner",
		"action": "release bedroom office dining and pasture-style assignments anchored to bed chair table cage chain coffin statue rack/stand or a Pen/Pasture activity zone, furniture list survives as dropped items, never deleted with the building"},
	"location_assignment": {
		"owner": "assignment_owner",
		"action": "VERIFY-open under VERIFY-32.9-building-exits: ASSIGN_LOCATION cleanup on exit unpinned, interim release with marker, never silently kept"},
	"stockpile_workshop_profile": {
		"owner": "profile_owner",
		"action": "remove building from stockpile links and workshop profile membership at terminal transition"},
	"scheduled_production": {
		"owner": "scheduler_owner",
		"action": "cancel scheduled production for the building, it never re-fires after exit"},
}
const ASSIGNMENT_ANCHORS: Array[String] = [
	"bed", "chair", "table", "cage", "chain",
	"coffin", "statue", "rack_stand"]
# Obligations across the 6 domains per exit,
# each named or not applicable with a reason.
const OBLIGATIONS := {
	"jobs": "cancel queued, in-flight, hauling and scheduled jobs targeting the building",
	"claims": "release every material and item claim held for the building in 18.12 order",
	"lists": "remove from building, room, zone, stockpile-link and profile lists, tombstone where a record remains",
	"relationships": "release assignment holders; no relationship edge is created or kept by the exited building",
	"inventories": "apply the printed partition fate to every inventory item, none vanish or duplicate unprinted",
	"schedules": "cancel scheduled production and follow-up actions, none re-fire"}
# Cleanup order, interim: jobs and claims first
# (18.12), assignments next, then the terminal
# transition and partition fates, then lists and
# panels update the same tick, then input again.
# No job ever targets a building after its
# terminal transition.
const CLEANUP_ORDER: Array[String] = [
	"cancel_jobs_release_claims_citing_18.12",
	"release_assignment_anchors",
	"terminal_transition_and_partition_fates",
	"lists_and_panels_updated_same_tick",
	"input_accepted_again"]
# Conservation and identity, citing 20.21:
# dropped, residue and remains rows reconcile
# item counts exactly; destroyed rows are the
# only printed loss; no row gains items. The
# exited building id is tombstoned, never reused
# while jobs, rooms, zones, reports or panels can
# resolve to it, and rebuilding on the same tile
# creates a new building inheriting no claims,
# assignments or queued jobs.
const IDENTITY_GUARD := {
	"key": "building_id_plus_epoch_citing_20.21",
	"exited_id_tombstoned": true,
	"id_reused_while_resolvable": false,
	"rebuild_inherits_claims": false,
	"rebuild_inherits_assignments": false,
	"rebuild_inherits_queued_jobs": false,
	"rebuild_new_id": true}
const HAZARDS := {
	"staged_inputs_refunded_on_destruction": "repaired",
	"contents_deleted_with_workshop": "repaired",
	"room_assignment_survives_onto_rebuilt_building": "repaired"}
# Observable surface per cause, interim: the
# player can distinguish deconstructed, destroyed
# and abandoned after the fact where a record
# remains, and no exited building is listed,
# zoomable as live, or accepts jobs.
const OBSERVABLE := {
	"deconstruction": {
		"presentation": "dropped items on tile, building list entry removed, cancelled jobs shown cancelled",
		"listed_as_live": false, "accepts_jobs": false,
		"record_remains": "cancelled-job and announcement residue only"},
	"destruction_fire": {
		"presentation": "ash and scrap residue on tile, building list entry removed, destruction announcement residue",
		"listed_as_live": false, "accepts_jobs": false,
		"record_remains": "announcement and report residue"},
	"destruction_collapse": {
		"presentation": "rubble and dropped items on tile, building list entry removed, collapse announcement residue",
		"listed_as_live": false, "accepts_jobs": false,
		"record_remains": "announcement and report residue"},
	"destruction_siege": {
		"presentation": "rubble and dropped items on tile, building list entry removed, siege announcement residue",
		"listed_as_live": false, "accepts_jobs": false,
		"record_remains": "announcement and report residue"},
	"abandonment": {
		"presentation": "building and contents remain in place, fortress lists drop it, no jobs accepted",
		"listed_as_live": false, "accepts_jobs": false,
		"record_remains": "abandoned structure in place for reclaim"}}
const FIXTURE_LEGS: Array[String] = [
	"workshop_deconstruction", "workshop_destruction_fire",
	"workshop_destruction_collapse",
	"workshop_destruction_siege", "workshop_abandonment",
	"assignment_bearing_building_exit",
	"pen_pasture_zone_exit"]


static func exit_fate(cause: String,
		partition: String, count_before: int) -> Dictionary:
	# Prompt 6.14 assertable surface: apply the
	# table to 1 partition of 1 exiting building
	# and reconcile its item count. Unknown cause
	# or partition and negative counts reject.
	if cause not in CAUSES:
		return {"outcome": "rejected_unknown_cause",
			"interim": true, "verify": [VRF_ID]}
	if partition not in PARTITIONS:
		return {"outcome": "rejected_unknown_partition",
			"interim": true, "verify": [VRF_ID]}
	if count_before < 0:
		return {"outcome": "rejected_negative_count",
			"interim": true, "verify": [VRF_ID]}
	var cell: Array = ROWS[cause]["fates"][partition]
	var fate := str(cell[0])
	var count_after := count_before
	var printed_loss := 0
	if fate == "destroyed":
		count_after = 0
		printed_loss = count_before
	var surface: Dictionary = OBSERVABLE[cause]
	return {"outcome": fate, "cause": cause,
		"partition": partition,
		"residue_or_note": str(cell[1]),
		"trigger": str(ROWS[cause]["trigger"]),
		"performer": str(ROWS[cause]["performer"]),
		"state_before": str(ROWS[cause]["state_before"]),
		"count_before": count_before,
		"count_after": count_after,
		"printed_loss": printed_loss,
		"conserved_exactly": fate != "destroyed",
		"refunded_to_stock": fate == "refunded_to_stock",
		"cleanup_classes": CLEANUP_CLASSES,
		"obligations": OBLIGATIONS,
		"cleanup_order": CLEANUP_ORDER,
		"listed_as_live": bool(surface["listed_as_live"]),
		"accepts_jobs": bool(surface["accepts_jobs"]),
		"partitions_cited": "16.10",
		"cascade_cited": "12.50",
		"claim_order_cited": "18.12",
		"tombstone_cited": "20.21",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func attempt_job_on_exited(cause: String) -> Dictionary:
	# No exited building accepts jobs, whatever the
	# cause; a rebuilt building is a new building.
	if cause not in CAUSES:
		return {"outcome": "rejected_unknown_cause",
			"interim": true, "verify": [VRF_ID]}
	return {"outcome": "rejected_job_targets_exited_building",
		"cause": cause, "accepts_jobs": false,
		"interim": true, "verify": [VRF_ID]}


static func rebuild_on_tile(cause: String) -> Dictionary:
	# Rebuilding creates a new id inheriting no
	# claims, assignments or queued jobs.
	if cause not in CAUSES:
		return {"outcome": "rejected_unknown_cause",
			"interim": true, "verify": [VRF_ID]}
	return {"outcome": "new_building_new_id",
		"cause": cause, "inherits_claims": false,
		"inherits_assignments": false,
		"inherits_queued_jobs": false,
		"interim": true, "verify": [VRF_ID]}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check: a
	# seeded workshop with contents, fuel, staged
	# inputs, products and a queued job exited by
	# each cause, plus an assignment-bearing
	# building and a Pen/Pasture zone. Descriptors
	# only; negative assertions name what must
	# never happen.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "contents fuel staged inputs products queued job",
			"negative_assertions": [
				"staged inputs or contents vanish or duplicate unprinted",
				"job still targets an exited building",
				"rebuilt building inherits claims or assignments",
				"deconstruction refund extends to destruction",
				"room furniture list deleted with its building",
				"exited building listed zoomable or accepting jobs"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var dropped := 0
	var refunded := 0
	var destroyed := 0
	var residue := 0
	var remains := 0
	for cause in CAUSES:
		for partition in PARTITIONS:
			var fate := str(ROWS[cause]["fates"][partition][0])
			if fate == "dropped_to_ground":
				dropped += 1
			elif fate == "refunded_to_stock":
				refunded += 1
			elif fate == "destroyed":
				destroyed += 1
			elif fate == "converted_to_residue":
				residue += 1
			else:
				remains += 1
	return {"causes": CAUSES.size(),
		"partitions": PARTITIONS.size(),
		"cells": CAUSES.size() * PARTITIONS.size(),
		"dropped_cells": dropped,
		"refunded_cells": refunded,
		"destroyed_cells": destroyed,
		"residue_cells": residue,
		"remains_cells": remains,
		"cleanup_classes": CLEANUP_CLASSES.size(),
		"assignment_anchors": ASSIGNMENT_ANCHORS.size(),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["causes"]) != 5 \
			or int(c["partitions"]) != 6 \
			or int(c["cells"]) != 30 \
			or int(c["dropped_cells"]) != 16 \
			or int(c["refunded_cells"]) != 0 \
			or int(c["destroyed_cells"]) != 4 \
			or int(c["residue_cells"]) != 4 \
			or int(c["remains_cells"]) != 6 \
			or int(c["cleanup_classes"]) != 6 \
			or int(c["assignment_anchors"]) != 8 \
			or int(c["hazards"]) != 3:
		errs.append("census " + str(c))
	# Every cell ruled with a fate and a note; no
	# cell silently absent, no refund anywhere.
	for cause in CAUSES:
		if str(ROWS[cause]["trigger"]).is_empty() \
				or str(ROWS[cause]["performer"]).is_empty() \
				or str(ROWS[cause]["state_before"]).is_empty():
			errs.append("cause row " + cause)
		for partition in PARTITIONS:
			var cell: Array = ROWS[cause]["fates"][partition]
			if str(cell[0]) not in FATES \
					or str(cell[1]).is_empty() \
					or str(cell[0]) == "refunded_to_stock":
				errs.append("cell " + cause + partition)
	# Cleanup classes and all 6 obligation domains
	# named; order and identity guard exact.
	for klass in CLEANUP_CLASSES:
		if str(CLEANUP_CLASSES[klass]["owner"]).is_empty() \
				or str(CLEANUP_CLASSES[klass]["action"]).is_empty():
			errs.append("cleanup class " + klass)
	for domain in ["jobs", "claims", "lists",
			"relationships", "inventories", "schedules"]:
		if str(OBLIGATIONS[domain]).is_empty():
			errs.append("obligation " + domain)
	if CLEANUP_ORDER.size() != 5 \
			or not bool(IDENTITY_GUARD["exited_id_tombstoned"]) \
			or bool(IDENTITY_GUARD["id_reused_while_resolvable"]) \
			or bool(IDENTITY_GUARD["rebuild_inherits_claims"]) \
			or bool(IDENTITY_GUARD["rebuild_inherits_assignments"]) \
			or bool(IDENTITY_GUARD["rebuild_inherits_queued_jobs"]):
		errs.append("order or identity guard")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	# Samples: deconstruction drops staged inputs,
	# fire destroys them with printed loss and never
	# refunds, collapse drops contents, abandonment
	# leaves fabric in place, counts reconcile.
	var decon := exit_fate("deconstruction",
		"staged_ingredients", 7)
	if str(decon["outcome"]) != "dropped_to_ground" \
			or int(decon["count_after"]) != 7 \
			or bool(decon["refunded_to_stock"]):
		errs.append("deconstruction staged")
	var fire := exit_fate("destruction_fire",
		"staged_ingredients", 7)
	if str(fire["outcome"]) != "destroyed" \
			or int(fire["count_after"]) != 0 \
			or int(fire["printed_loss"]) != 7 \
			or bool(fire["refunded_to_stock"]):
		errs.append("fire staged")
	var collapse := exit_fate("destruction_collapse",
		"stored_contents", 3)
	if str(collapse["outcome"]) != "dropped_to_ground" \
			or not bool(collapse["conserved_exactly"]):
		errs.append("collapse contents")
	var abandoned := exit_fate("abandonment",
		"construction_fabric", 1)
	if str(abandoned["outcome"]) \
			!= "remains_in_place_abandoned" \
			or bool(abandoned["accepts_jobs"]) \
			or bool(abandoned["listed_as_live"]):
		errs.append("abandonment fabric")
	if str(exit_fate("nope", "stored_contents", 1)["outcome"]) \
			!= "rejected_unknown_cause" \
			or str(exit_fate("deconstruction", "nope", 1)["outcome"]) \
			!= "rejected_unknown_partition" \
			or str(exit_fate("deconstruction",
				"stored_contents", -1)["outcome"]) \
			!= "rejected_negative_count":
		errs.append("rejects")
	for cause in CAUSES:
		if bool(attempt_job_on_exited(cause)["accepts_jobs"]) \
				or bool(rebuild_on_tile(cause)["inherits_claims"]) \
				or bool(rebuild_on_tile(cause)["inherits_assignments"]):
			errs.append("exited accepts or inherits " + cause)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
