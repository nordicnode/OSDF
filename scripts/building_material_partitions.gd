class_name BuildingMaterialPartitions
extends RefCounted

## Prompt 16.10 sole owner: building material
## partitions and flag-action eligibility per
## partition -- fabric, contents, fuel, staged
## inputs, products, mechanism or ammunition.
## Distinct file/class from Prompt 16 InspectionModes
## (inspection_modes.gd), Prompt 16.1 ViewModeActions
## (view_mode_actions.gd), Prompt 16.2 nearest-creature
## selection (also inspection_modes.gd), Prompt 16.3
## BuildingContents (building_contents.gd), Prompt 16.4
## ViewCreatureSubviews (view_creature_subviews.gd),
## Prompt 16.5 ViewUnitDisclosure
## (view_unit_disclosure.gd), Prompt 16.6
## PanelSubjectInvalidation
## (panel_subject_invalidation.gd), Prompt 16.7
## PanelFactProvenance (panel_fact_provenance.gd),
## Prompt 16.8 ProfileIdentityContinuity
## (profile_identity_continuity.gd) and Prompt 16.9
## ThoughtPanelProvenance
## (thought_panel_provenance.gd), whose owners stay
## untouched and are re-validated preserved in the
## gate; no earlier building-material-partition owner
## existed (combat/core/diagnosis partitioning owners
## are not this table).
## Cited never restated: building-contents decision
## 16.3 (what the [t] view lists, [B] parts first,
## flag keys f/d/m/h), substitution verdicts for
## staged material 12.43, fixture contract 6.14,
## building exit fates 16.13 and title/rights per
## partition 16.14 (both later inserts; this table
## prints only the partition fate and reservation
## rows the spec assigns here and no ownership row).
## No rival material, substitution, degradation or
## provenance register is created. Every act ruled
## here prints the full tuple: input material and
## state, transformation or consumer, exactness or
## substitution verdict, retained facts, byproduct
## or waste fate, and provenance carried forward.
## Staged legs run only through Prompt 6.14 (fixture
## worlds outside data/save, never listed in Start
## Playing, never writing gamelog, legends or
## records, cleanup per Check, leak is Reject).
## PARTIAL naming the 1 open row
## VERIFY-30.7-building-partitions (owner Prompt
## 16.10, type EVIDENCE, deadline before consumers
## rely on this insert): no quoted genuine 0.47.05
## pin per row yet, every interim ruling below is
## candidate, interim, project-chosen and non-classic,
## and while the row is open this prompt
## and its consumers report PARTIAL naming it, never
## pass. The faithful hazard -- a forbid, dump or
## melt flag reaching a workshop's own fabric, loaded
## fuel or staged ingredients mid-reaction -- is
## neither silently preserved nor silently fixed:
## the repaired ruling below (protected partitions
## refuse with printed feedback) is VERIFY-flagged
## while classic behaviour is unevidenced. Owner not
## yet wired into any live building view.

const PROMPT_OWNER := "16.10"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-30.7-building-partitions"
const VRF_IDS: Array[String] = [VRF_ID]
# Partition enumeration, interim: every material item
# associated with a building belongs to exactly 1
# printed partition at any moment, and transitions
# between partitions are ruled acts, not list edits.
const PARTITIONS: Array[String] = [
	"construction_fabric", "stored_contents",
	"loaded_fuel", "staged_ingredients",
	"products_awaiting_hauling",
	"mechanism_or_ammunition"]
const FLAGS: Array[String] = ["forbid", "dump",
	"melt", "hide", "claim"]
# Per-partition rows, interim. listing cites 16.3:
# fabric keeps its [B] tag and first position,
# contents follow, and fuel, staged inputs, products
# and mechanism/ammunition list in their own groups
# after contents so the player can tell what the
# building owns from what it merely holds; nothing
# is hidden until consumed. Flag eligibility: only
# stored contents and products awaiting hauling are
# ordinary items a contents action may reach; fabric,
# loaded fuel, staged ingredients and installed
# mechanism/ammunition refuse every flag with printed
# feedback, never a silent skip or silent apply.
const PARTITION_ROWS := {
	"construction_fabric": {
		"listing": "listed_tagged_B_first_citing_16.3",
		"group_order": 0,
		"flags": {"forbid": "refused", "dump": "refused",
			"melt": "refused", "hide": "refused",
			"claim": "refused"},
		"deconstruction_fate": "recovered_as_material",
		"destruction_fate": "rubble",
		"reservation": "none_building_fabric"},
	"stored_contents": {
		"listing": "listed_contents_citing_16.3",
		"group_order": 1,
		"flags": {"forbid": "permitted",
			"dump": "permitted", "melt": "permitted",
			"hide": "permitted", "claim": "permitted"},
		"deconstruction_fate": "dropped",
		"destruction_fate": "dropped",
		"reservation": "follows_the_item"},
	"loaded_fuel": {
		"listing": "listed_grouped_fuel",
		"group_order": 2,
		"flags": {"forbid": "refused", "dump": "refused",
			"melt": "refused", "hide": "refused",
			"claim": "refused"},
		"deconstruction_fate": "released_dropped",
		"destruction_fate": "unburned_released_burned_ash",
		"reservation": "released_with_fuel"},
	"staged_ingredients": {
		"listing": "listed_grouped_staged",
		"group_order": 3,
		"flags": {"forbid": "refused", "dump": "refused",
			"melt": "refused", "hide": "refused",
			"claim": "refused"},
		"deconstruction_fate": "released_dropped",
		"destruction_fate": "released_dropped",
		"reservation": "released_to_pool_never_stranded"},
	"products_awaiting_hauling": {
		"listing": "listed_grouped_products",
		"group_order": 4,
		"flags": {"forbid": "permitted",
			"dump": "permitted", "melt": "permitted",
			"hide": "permitted", "claim": "permitted"},
		"deconstruction_fate": "preserved_dropped",
		"destruction_fate": "preserved_dropped",
		"reservation": "haul_reservation_follows_product"},
	"mechanism_or_ammunition": {
		"listing": "listed_grouped_mechanism_ammunition",
		"group_order": 5,
		"flags": {"forbid": "refused", "dump": "refused",
			"melt": "refused", "hide": "refused",
			"claim": "refused"},
		"deconstruction_fate": "recovered",
		"destruction_fate": "mechanism_recovered_ammunition_scattered",
		"reservation": "none_installed"},
}
# Full tuple per partition, interim: input material
# and state, transformation or consumer, exactness or
# substitution verdict (12.43 cited, never restated),
# retained facts, byproduct or waste fate, provenance
# carried forward. No row omits an element, and no
# provenance is laundered through a transformation.
const TUPLES := {
	"construction_fabric": {
		"input": "construction material, installed",
		"consumer": "the building itself",
		"exactness": "exact_material_citing_12.43",
		"retained": "material and quality retained",
		"byproduct": "rubble on destruction only",
		"provenance": "carried_into_building_record"},
	"stored_contents": {
		"input": "item stored in building, uninstalled",
		"consumer": "none until taken out",
		"exactness": "exact_item_citing_12.43",
		"retained": "all item facts retained",
		"byproduct": "none",
		"provenance": "unchanged_by_storage"},
	"loaded_fuel": {
		"input": "fuel item loaded for a reaction",
		"consumer": "the reaction that burns it",
		"exactness": "substitution_verdict_citing_12.43",
		"retained": "material retained until burned",
		"byproduct": "ash when burned",
		"provenance": "carried_to_ash_or_released_fuel"},
	"staged_ingredients": {
		"input": "ingredient staged for a job",
		"consumer": "the job or reaction staging it",
		"exactness": "substitution_verdict_citing_12.43",
		"retained": "material and quality retained",
		"byproduct": "per reaction, none invented here",
		"provenance": "carried_into_product_or_released_item"},
	"products_awaiting_hauling": {
		"input": "finished product in the building",
		"consumer": "hauling to storage",
		"exactness": "exact_product_citing_12.43",
		"retained": "material, quality and maker retained",
		"byproduct": "none",
		"provenance": "minted_by_reaction_never_laundered"},
	"mechanism_or_ammunition": {
		"input": "mechanism installed or ammunition loaded",
		"consumer": "the trap or engine using it",
		"exactness": "exact_item_citing_12.43",
		"retained": "material and quality retained",
		"byproduct": "spent ammunition per its own rows",
		"provenance": "unchanged_by_installation"},
}
# Ruled transitions, interim: partition changes only
# through these acts. Anything else (fabric straight
# to products, fuel straight to contents by a flag)
# is refused, not a list edit.
const TRANSITIONS := {
	"construction": ["stored_contents",
		"construction_fabric"],
	"deconstruction_recovery": ["construction_fabric",
		"stored_contents"],
	"load_fuel": ["stored_contents", "loaded_fuel"],
	"stage_ingredient": ["stored_contents",
		"staged_ingredients"],
	"reaction_product": ["staged_ingredients",
		"products_awaiting_hauling"],
	"haul_product_out": ["products_awaiting_hauling",
		"stored_contents"],
	"install_mechanism": ["stored_contents",
		"mechanism_or_ammunition"],
	"recover_mechanism": ["mechanism_or_ammunition",
		"stored_contents"],
	"release_on_exit": ["staged_ingredients",
		"stored_contents"],
	"release_fuel_on_exit": ["loaded_fuel",
		"stored_contents"],
}
const FIXTURE_LEGS: Array[String] = [
	"workshop_fuel_staged_products_bulk_flags",
	"fabric_protected_from_contents_action",
	"contents_control_flags_permitted",
	"deconstruct_reservation_release",
	"destruction_fate_per_partition",
	"trap_mechanism_and_ammunition",
	"product_haul_reservation_follows",
	"double_partition_rejected"]


static func partition_of(item: Dictionary) -> String:
	# Exactly 1 partition or the empty verdict; an item
	# claiming 2 partitions is a defect, never resolved
	# by list order.
	var claimed: Array = item.get("partitions", [])
	if claimed.size() != 1:
		return ""
	var partition := str(claimed[0])
	return partition if partition in PARTITIONS else ""


static func apply_flag(items: Array,
		flag: String) -> Dictionary:
	# Prompt 6.14 assertable surface for a contents
	# action, bulk or single: permitted partitions
	# take the flag, protected partitions refuse with
	# printed feedback naming the partition, and no
	# item is silently skipped or silently applied.
	var outcomes := []
	for it in items:
		var item: Dictionary = it
		var partition := partition_of(item)
		if partition.is_empty():
			outcomes.append({"item": str(item.get(
				"name", "item")), "partition": "",
				"outcome": "rejected_no_single_partition",
				"feedback": "item in no partition or two"})
			continue
		var verdict := str(PARTITION_ROWS[partition][
			"flags"][flag])
		outcomes.append({"item": str(item.get("name",
			"item")), "partition": partition,
			"outcome": "applied" if verdict == "permitted"
				else "refused",
			"feedback": "" if verdict == "permitted" else
				flag + " refused: " + partition
				+ " is protected"})
	return {"flag": flag, "outcomes": outcomes,
		"contents_decision_cited": "16.3",
		"substitution_cited": "12.43",
		"hazard_ruling": "repaired_interim_verify_flagged",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func exit_fate(partition: String,
		exit_kind: String) -> Dictionary:
	# Deconstruction and destruction fate plus the
	# reservation interaction, per partition. Building
	# exit mechanics beyond this table are 16.13, title
	# and rights are 16.14, both cited never restated.
	var row: Dictionary = PARTITION_ROWS[partition]
	return {"partition": partition,
		"exit": exit_kind,
		"fate": str(row["deconstruction_fate"]
			if exit_kind == "deconstruction"
			else row["destruction_fate"]),
		"reservation": str(row["reservation"]),
		"tuple": TUPLES[partition],
		"exit_fates_cited": "16.13",
		"title_rights_cited": "16.14",
		"interim": true, "verify": [VRF_ID]}


static func listing_order(items: Array) -> Array:
	# Grouped listing order citing 16.3: fabric [B]
	# first, then contents, fuel, staged, products,
	# mechanism/ammunition; stable within a group.
	var decorated := []
	for i in items.size():
		var item: Dictionary = items[i]
		var partition := partition_of(item)
		decorated.append({"item": item, "index": i,
			"order": int(PARTITION_ROWS[partition][
				"group_order"]) if not partition.is_empty()
				else 99})
	decorated.sort_custom(func(a: Dictionary,
			b: Dictionary) -> bool:
		if int(a["order"]) != int(b["order"]):
			return int(a["order"]) < int(b["order"])
		return int(a["index"]) < int(b["index"]))
	var out := []
	for entry in decorated:
		out.append(entry["item"])
	return out


static func transition_allowed(act: String,
		from_partition: String,
		to_partition: String) -> bool:
	if not TRANSITIONS.has(act):
		return false
	var pair: Array = TRANSITIONS[act]
	return str(pair[0]) == from_partition \
		and str(pair[1]) == to_partition


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check, descriptors
	# only. Negative assertions name the fabric, fuel
	# and staged item that must not be forbidden,
	# dumped or melted by a contents action.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"negative_assertions": [
				"fabric forbidden dumped or melted",
				"loaded fuel forbidden dumped or melted",
				"staged ingredient forbidden dumped or melted",
				"mechanism forbidden while installed",
				"reservation stranded after deconstruction",
				"item in no partition or two at once"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, " \
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var protected_partitions := 0
	var permitted_partitions := 0
	for partition in PARTITIONS:
		var flags: Dictionary = PARTITION_ROWS[
			partition]["flags"]
		if str(flags["forbid"]) == "refused":
			protected_partitions += 1
		else:
			permitted_partitions += 1
	return {"partitions": PARTITIONS.size(),
		"protected_partitions": protected_partitions,
		"permitted_partitions": permitted_partitions,
		"flags": FLAGS.size(),
		"tuples": TUPLES.size(),
		"transitions": TRANSITIONS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func _sample_items() -> Array:
	return [
		{"name": "workshop stone fabric",
			"partitions": ["construction_fabric"]},
		{"name": "stored bucket",
			"partitions": ["stored_contents"]},
		{"name": "loaded charcoal",
			"partitions": ["loaded_fuel"]},
		{"name": "staged iron bar",
			"partitions": ["staged_ingredients"]},
		{"name": "finished iron door",
			"partitions": ["products_awaiting_hauling"]},
		{"name": "trap mechanism",
			"partitions": ["mechanism_or_ammunition"]}]


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["partitions"]) != 6 \
			or int(c["protected_partitions"]) != 4 \
			or int(c["permitted_partitions"]) != 2 \
			or int(c["flags"]) != 5 \
			or int(c["tuples"]) != 6 \
			or int(c["transitions"]) != 10:
		errs.append("census " + str(c))
	# Every partition rowed in full: listing, group
	# order, all 5 flag verdicts, both exit fates,
	# reservation, and the full 6-element tuple.
	var orders := {}
	for partition in PARTITIONS:
		var row: Dictionary = PARTITION_ROWS[partition]
		for field in ["listing", "deconstruction_fate",
				"destruction_fate", "reservation"]:
			if str(row.get(field, "")).is_empty():
				errs.append("row " + partition)
		if orders.has(int(row["group_order"])):
			errs.append("group order clash " + partition)
		orders[int(row["group_order"])] = partition
		for flag in FLAGS:
			if str(row["flags"].get(flag, "")) not in [
					"permitted", "refused"]:
				errs.append("flag " + partition + flag)
		var tuple: Dictionary = TUPLES[partition]
		for field in ["input", "consumer", "exactness",
				"retained", "byproduct", "provenance"]:
			if str(tuple.get(field, "")).is_empty():
				errs.append("tuple " + partition)
	# Bulk contents actions: forbid, dump and melt
	# reach contents and products only; fabric, fuel,
	# staged inputs and mechanism refuse with feedback.
	var items := _sample_items()
	for flag in ["forbid", "dump", "melt", "hide",
			"claim"]:
		var result := apply_flag(items, flag)
		for outcome in result["outcomes"]:
			var partition := str(outcome["partition"])
			if partition in ["stored_contents",
					"products_awaiting_hauling"]:
				if str(outcome["outcome"]) != "applied":
					errs.append(flag + " permitted "
						+ partition)
			elif str(outcome["outcome"]) != "refused" \
					or str(outcome["feedback"]).is_empty():
				errs.append(flag + " protected "
					+ partition)
	# Exactly 1 partition: none and two both reject.
	if partition_of({"partitions": []}) != "" \
			or partition_of({"partitions": [
				"stored_contents", "loaded_fuel"]}) != "" \
			or partition_of({"partitions": [
				"bogus"]}) != "":
		errs.append("single partition")
	var rejected := apply_flag([{"name": "double item",
		"partitions": ["stored_contents",
			"staged_ingredients"]}], "melt")
	if str(rejected["outcomes"][0]["outcome"]) != \
			"rejected_no_single_partition":
		errs.append("double partition rejected")
	# Listing groups fabric first, mechanism last,
	# stable within group, citing 16.3.
	var shuffled := [items[5], items[3], items[0],
		items[4], items[1], items[2]]
	var listed := listing_order(shuffled)
	var listed_partitions := []
	for item in listed:
		listed_partitions.append(partition_of(item))
	if listed_partitions != PARTITIONS:
		errs.append("listing order " + str(
			listed_partitions))
	# Exit fates and reservations per partition.
	if str(exit_fate("construction_fabric",
			"deconstruction")["fate"]) != \
			"recovered_as_material" \
			or str(exit_fate("construction_fabric",
				"destruction")["fate"]) != "rubble" \
			or str(exit_fate("staged_ingredients",
				"deconstruction")["reservation"]) != \
				"released_to_pool_never_stranded" \
			or str(exit_fate("products_awaiting_hauling",
				"destruction")["fate"]) != \
				"preserved_dropped" \
			or str(exit_fate("mechanism_or_ammunition",
				"deconstruction")["fate"]) != "recovered":
		errs.append("exit fates")
	# Transitions are ruled acts only.
	if not transition_allowed("stage_ingredient",
			"stored_contents", "staged_ingredients") \
			or transition_allowed("stage_ingredient",
				"construction_fabric",
				"staged_ingredients") \
			or transition_allowed("invented_act",
				"stored_contents", "loaded_fuel"):
		errs.append("transitions")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
