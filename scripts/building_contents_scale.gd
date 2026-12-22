class_name BuildingContentsScale
extends RefCounted

## Prompt 16.17 sole owner: building contents
## aggregate without a contents-scale contract --
## the scale layer only. Distinct file/class from
## Prompt 16 InspectionModes (inspection_modes.gd),
## Prompt 16.1 ViewModeActions
## (view_mode_actions.gd), Prompt 16.2
## nearest-creature selection (inspection_modes.gd),
## Prompt 16.3 BuildingContents
## (building_contents.gd), Prompt 16.4
## ViewCreatureSubviews (view_creature_subviews.gd),
## Prompt 16.5 ViewUnitDisclosure
## (view_unit_disclosure.gd), Prompt 16.6
## PanelSubjectInvalidation
## (panel_subject_invalidation.gd), Prompt 16.7
## PanelFactProvenance (panel_fact_provenance.gd),
## Prompt 16.8 ProfileIdentityContinuity
## (profile_identity_continuity.gd), Prompt 16.9
## ThoughtPanelProvenance
## (thought_panel_provenance.gd), Prompt 16.10
## BuildingMaterialPartitions
## (building_material_partitions.gd), Prompt 16.11
## ObservableIntent (observable_intent.gd), Prompt
## 16.12 PanelSubReferenceCleanup
## (panel_sub_reference_cleanup.gd), Prompt 16.13
## BuildingExitFates (building_exit_fates.gd),
## Prompt 16.14 BuildingPropertyPartitions
## (building_property_partitions.gd), Prompt 16.15
## UnitPropertyPanel (unit_property_panel.gd) and
## Prompt 16.16 UnitPanelScaleTier
## (unit_panel_scale_tier.gd), whose owners stay
## untouched and are re-validated preserved in the
## gate; no earlier building-contents scale owner
## existed. Cited never restated: host material
## partitions 16.10 (fabric, contents, fuel, staged
## inputs and products), building contents title
## 16.14, job input rights 18.13, the single
## scale-tier record template 70.26 (grain,
## cadence tier, materialisation and
## dematerialisation trigger, loss ledger,
## count-versus-individual boundary, conservation
## equation) and fixture contract 6.14. This
## insert mints no rival tier vocabulary, grain
## label or loss ledger and prints only its own
## rows instantiating the 70.26 template; no
## update rate is claimed here beyond the
## cadence-tier field cited from it.
## PARTIAL naming the 1 open row
## VERIFY-34.9-scale (owner Prompt 16.17, type
## EVIDENCE, deadline before consumers rely on
## this insert): classic 0.47.05 scale and
## abstraction behaviour for every row below is
## unpinned, remembered materialisation,
## aggregation, cadence, pooling or off-screen
## rules are not baked in, every interim row is
## candidate and interim, project-chosen and non-classic,
## and while the row is open this
## prompt and its consumers report PARTIAL naming
## it, never pass. Absence in classic evidence
## prints as absence, not a guessed rule. Owner
## not yet wired into any live stockpile,
## container, workshop queue, trade depot or
## hauling engine.

const PROMPT_OWNER := "16.17"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-34.9-scale"
const VRF_IDS: Array[String] = [VRF_ID]
# Classes: the 5 the spec names. No class
# inherits another class's grain by default.
const CLASSES: Array[String] = [
	"stockpile", "bin_and_container",
	"workshop_queue", "trade_depot",
	"other_contents_holding_buildings"]
const TRANSITIONS: Array[String] = [
	"pooling", "stacking", "itemised_storage",
	"partial_removal", "de_pooling",
	"capacity_accounting"]
# Representation per class, interim, instantiating
# the 70.26 template. Pooling interim is an
# aggregate view over retained individuals, never
# a quantity that destroys quality, ownership or
# wear: heterogeneous items are never pooled into
# a bare count, and only identical stackable
# items with identical quality, ownership and
# wear fields may stack. Capacity is counted in
# exactly 1 named unit per class and units are
# never summed across classes. No surface prints
# detail finer than the grain that produced it.
const CLASS_ROWS := {
	"stockpile": {
		"grain": "itemised_individuals_and_identical_stacks_on_tiles",
		"representation": "full_individuals",
		"contents_representation": "each stored item an individual or a member of an identical stack, placed on a stockpile tile; the aggregate count is a view over those individuals",
		"capacity_accounting_unit": "stockpile tiles occupied, 1 unit only, never summed with container volume or item counts",
		"de_pool_selection_rule": "exact item identity first where a job names one, otherwise oldest stored matching individual first, stated on the row and identical across save and load",
		"count_versus_individual_boundary": "individual-resolved; the pooled count expands to exactly the individuals stored and no remainder exists outside them",
		"conservation_equation": "items removed plus items remaining plus losses = starting stored count, per identity and per identical stack, at every stage",
		"observable_surface": "building query and look-mode lines cited from 16.3 and 16.10 show itemised contents and stack counts at individual fidelity, restated none of them; an aggregate line never hides a differing quality, ownership or wear field",
		"loss_ledger": "pooling as aggregate view destroys and degrades no field; stacking destroys separate identity only inside an identical stack whose members share quality, ownership and wear, and any differing field blocks the stack instead of being lost"},
	"bin_and_container": {
		"grain": "container_contents_individuals_and_identical_stacks",
		"representation": "full_individuals",
		"contents_representation": "each contained item an individual or a member of an identical stack inside 1 container individual; the container count is a view over those individuals",
		"capacity_accounting_unit": "container contents volume, 1 unit only, never summed with stockpile tiles or item counts",
		"de_pool_selection_rule": "exact item identity first where a job names one, otherwise oldest contained matching individual first, stated on the row and identical across save and load",
		"count_versus_individual_boundary": "individual-resolved inside the container; de-pooling returns the same individuals that were pooled, never substitutes",
		"conservation_equation": "items removed plus items remaining in the container plus losses = starting contained count, per identity and per identical stack, at every stage",
		"observable_surface": "items-in-building and container contents lines cited from 16.3 show contained individuals and identical stack counts, restated none of them; no bare pooled quantity replaces a differing field",
		"loss_ledger": "pooling into a container destroys and degrades no field; stacking inside a container follows the identical-fields rule and a differing quality, ownership or wear field blocks the stack instead of being lost"},
	"workshop_queue": {
		"grain": "ordered_job_entries_with_itemised_staged_inputs",
		"representation": "full_individuals",
		"contents_representation": "queue entries are ordered jobs, never a pooled quantity; staged inputs and products are itemised individuals cited from 16.10",
		"capacity_accounting_unit": "queued job entries, 1 unit only, never summed with staged item counts or container volume",
		"de_pool_selection_rule": "no de-pooling exists because nothing is pooled; staged inputs leave by the partial-removal row under exact identity, cited job input rights 18.13",
		"count_versus_individual_boundary": "job-resolved and individual-resolved; a queue count never expands into or absorbs staged individuals",
		"conservation_equation": "staged items consumed plus staged items remaining plus losses = starting staged count, and queued entries completed plus queued entries remaining = starting queue count, accounted separately",
		"observable_surface": "workshop query lines cited from 16.10 show queue entries in order and staged contents itemised, restated none of them; no aggregate contents count merges jobs with items",
		"loss_ledger": "no pooling or stacking transition reaches the queue, so no field is destroyed by aggregation here; consumption loss is named on the host rows cited from 16.10, never silently here"},
	"trade_depot": {
		"grain": "depot_goods_individuals_and_identical_stacks",
		"representation": "full_individuals",
		"contents_representation": "each depot good an individual or a member of an identical stack held for trade; the goods count is a view over those individuals, title cited from 16.14",
		"capacity_accounting_unit": "depot goods items, 1 unit only, never summed with stockpile tiles or container volume",
		"de_pool_selection_rule": "exact item identity first where a trade selection names one, otherwise oldest depot matching individual first, stated on the row and identical across save and load",
		"count_versus_individual_boundary": "individual-resolved; a traded or removed subset is exactly the individuals selected and the remainder stays itemised",
		"conservation_equation": "goods traded or removed plus goods remaining plus losses = starting depot count, per identity and per identical stack, at every stage",
		"observable_surface": "depot query and trade lines cited from 16.10 and 16.14 show goods itemised with identical stack counts, restated none of them; value aggregation never hides a differing field",
		"loss_ledger": "pooling as aggregate view destroys and degrades no field; stacking follows the identical-fields rule and a differing quality, ownership or wear field blocks the stack instead of being lost"},
	"other_contents_holding_buildings": {
		"grain": "contents_individuals_no_stacking",
		"representation": "full_individuals",
		"contents_representation": "each content an individual held by the building; no stack grain is inherited from stockpiles, containers or depots",
		"capacity_accounting_unit": "contents items, 1 unit only, never summed with tiles, volume or queued entries",
		"de_pool_selection_rule": "exact item identity first where a job names one, otherwise oldest held matching individual first, stated on the row and identical across save and load",
		"count_versus_individual_boundary": "individual-resolved; the contents count expands to exactly the individuals held and no pooled remainder exists",
		"conservation_equation": "contents removed plus contents remaining plus losses = starting contents count, per identity, at every stage",
		"observable_surface": "building query and look-mode lines cited from 16.3 and 16.10 show contents itemised, restated none of them; no stack count is printed for a class with no stacking row",
		"loss_ledger": "pooling as aggregate view destroys and degrades no field; stacking does not reach this class, so no identity is merged and no differing field can be hidden by a stack"}}
# Applicable transitions per class, interim.
# Pooling, stacking and de-pooling cannot reach
# the workshop queue, whose entries are ordered
# jobs with itemised staged inputs, and stacking
# cannot reach other contents-holding buildings,
# which inherit no stack grain. Those 4 rows
# print impossible, never omitted. 26 applicable
# rows and 4 impossible rows of 30.
const APPLICABLE := {
	"stockpile": ["pooling", "stacking",
		"itemised_storage", "partial_removal",
		"de_pooling", "capacity_accounting"],
	"bin_and_container": ["pooling", "stacking",
		"itemised_storage", "partial_removal",
		"de_pooling", "capacity_accounting"],
	"workshop_queue": ["itemised_storage",
		"partial_removal", "capacity_accounting"],
	"trade_depot": ["pooling", "stacking",
		"itemised_storage", "partial_removal",
		"de_pooling", "capacity_accounting"],
	"other_contents_holding_buildings": ["pooling",
		"itemised_storage", "partial_removal",
		"de_pooling", "capacity_accounting"]}
const HAZARDS := {
	"pooling_silently_destroying_quality_ownership_or_wear": "repaired",
	"de_pooling_returning_different_individuals_than_pooled_with_no_selection_row": "repaired",
	"capacity_counted_in_mixed_units": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"marked_heterogeneous_bin_pool_depool_varied_order",
	"marked_stockpile_identical_stacks_partial_removal",
	"workshop_queue_staged_inputs_no_pooling",
	"marked_depot_goods_capacity_save_depool"]


static func contents_row(klass: String,
		transition: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.26 scale-tier tuple for 1 class and 1
	# transition. Observation alone never changes
	# the tuple. Pooling interim aggregates a view
	# over retained individuals and loses no
	# quality, ownership or wear field; stacking
	# merges only identical items with identical
	# fields; de-pooling returns the same
	# individuals under the printed selection rule;
	# capacity counts in exactly 1 named unit per
	# class. The un-removed remainder stays
	# itemised, never re-sampled, pooled into a
	# bare quantity or discarded. Two
	# representations of 1 member at once is a
	# defect.
	if klass not in CLASSES:
		return {"outcome": "rejected_unknown_class",
			"interim": true, "verify": [VRF_ID]}
	if transition not in TRANSITIONS:
		return {"outcome": "rejected_unknown_transition",
			"interim": true, "verify": [VRF_ID]}
	var base: Dictionary = CLASS_ROWS[klass]
	var outcome := ""
	var representation_after := str(base["representation"])
	var trigger := ""
	var moment := ""
	var remainder_fate := "un-removed remainder stays itemised as the same individuals, never re-sampled, pooled into a bare quantity or discarded"
	var fields_fixed_before := "identity, quality, ownership and wear fixed before the transition stay exactly as recorded"
	var fields_sampled_at := "none sampled at this transition; contents fields are never sampled by aggregation"
	var fields_carried_through := "identity, quality, ownership and wear carried through unchanged for every retained and every removed individual"
	var fields_discarded_by := "none discarded by this transition"
	if transition not in APPLICABLE[klass]:
		outcome = "impossible_printed"
		if klass == "workshop_queue":
			trigger = "queue entries are ordered jobs with itemised staged inputs; pooling, stacking and de-pooling cannot reach them without destroying job identity"
		else:
			trigger = "other contents-holding buildings inherit no stack grain from stockpiles, containers or depots; stacking cannot reach them"
		moment = "never"
		remainder_fate = "contents are untouched by an impossible transition"
	elif transition == "pooling":
		outcome = "pooled_aggregate_identity_retained"
		trigger = "contents are aggregated into a count view over retained individuals; heterogeneous items are never pooled into a bare quantity"
		moment = "at the aggregation commit relative to the host transitions cited from 16.10"
	elif transition == "stacking":
		outcome = "identical_stack_only_fields_kept"
		trigger = "only identical stackable items with identical quality, ownership and wear fields merge into a stack; any differing field blocks the stack"
		moment = "at the stacking commit relative to the host transitions cited from 16.10"
		fields_discarded_by = "separate identity inside an identical stack only, named in the loss ledger; no quality, ownership or wear field is discarded"
	elif transition == "itemised_storage":
		outcome = "itemised_individuals_retained"
		trigger = "contents are stored and listed as individuals, or as members of identical stacks where a stacking row exists"
		moment = "at the storage commit relative to the host transitions cited from 16.10"
	elif transition == "partial_removal":
		outcome = "partial_removal_identity_conserved"
		trigger = "a stated subset leaves under exact identity or the printed selection rule; the remainder is the same individuals minus exactly that subset"
		moment = "at the removal commit relative to the host transitions cited from 16.10"
	elif transition == "de_pooling":
		outcome = "depool_same_individuals_selection_row"
		trigger = "the aggregate expands back to the same individuals that were pooled, selected by the printed selection rule, never substitutes"
		moment = "at the de-pooling commit relative to the host transitions cited from 16.10"
	else:
		outcome = "capacity_single_named_unit"
		trigger = "capacity is accounted in exactly the 1 named unit for this class; units are never summed or converted across classes without a printed row"
		moment = "at the capacity accounting commit relative to the host transitions cited from 16.10"
	return {"outcome": outcome, "class": klass,
		"transition": transition,
		"grain": str(base["grain"]),
		"cadence_tier": "cited_from_70.26_no_rate_claimed_here",
		"materialisation_trigger": trigger,
		"dematerialisation_trigger": "cited from 70.26 and the host transition; aggregation and observation dematerialise nothing interim",
		"loss_ledger": str(base["loss_ledger"]),
		"count_versus_individual_boundary": str(
			base["count_versus_individual_boundary"]),
		"conservation_equation": str(
			base["conservation_equation"]),
		"representation_before": str(base["representation"]),
		"representation_after": representation_after,
		"contents_representation": str(
			base["contents_representation"]),
		"fields_lost_or_kept_on_pooling": "quality, ownership, wear and identity all kept on pooling; a differing field blocks stacking instead of being lost",
		"de_pool_selection_rule": str(
			base["de_pool_selection_rule"]),
		"capacity_accounting_unit": str(
			base["capacity_accounting_unit"]),
		"boundary_trigger": trigger,
		"boundary_moment": moment,
		"remainder_fate": remainder_fate,
		"fields_fixed_before": fields_fixed_before,
		"fields_sampled_at": fields_sampled_at,
		"fields_carried_through": fields_carried_through,
		"fields_discarded_by": fields_discarded_by,
		"observable_surface": str(base["observable_surface"]),
		"template_cited": "70.26",
		"host_cited": "16.10",
		"title_cited": "16.14",
		"job_input_rights_cited": "18.13",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# marked heterogeneous items pooled, subsets
	# removed in varied orders, conservation and
	# the selection rule asserted per container
	# class across pooling, save and de-pooling.
	# Descriptors only; negative assertions name
	# what must never happen.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked heterogeneous items differing in quality, ownership and wear, identical stackable items, workshop queue with staged inputs, depot goods, subsets removed in varied orders across pooling, save and de-pooling",
			"negative_assertions": [
				"pooling silently destroys quality, ownership or wear",
				"de-pooling returns different individuals than pooled with no selection row",
				"capacity counted in mixed units or summed across classes",
				"counts, pools and individuals convert with no conservation row",
				"observation changes outcomes or mints facts without a printed row",
				"two representations of 1 member observable at once",
				"rival tier vocabulary beside the 70.26 template"],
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
	for klass in CLASSES:
		for transition in TRANSITIONS:
			var outcome := str(contents_row(
				klass, transition)["outcome"])
			counts[outcome] = int(
				counts.get(outcome, 0)) + 1
	var applicable := CLASSES.size() \
		* TRANSITIONS.size() \
		- int(counts.get("impossible_printed", 0))
	return {"classes": CLASSES.size(),
		"transitions": TRANSITIONS.size(),
		"rows": CLASSES.size() * TRANSITIONS.size(),
		"applicable_rows": applicable,
		"impossible_rows": int(
			counts.get("impossible_printed", 0)),
		"pooling_rows": int(counts.get(
			"pooled_aggregate_identity_retained", 0)),
		"stacking_rows": int(counts.get(
			"identical_stack_only_fields_kept", 0)),
		"itemised_rows": int(counts.get(
			"itemised_individuals_retained", 0)),
		"partial_removal_rows": int(counts.get(
			"partial_removal_identity_conserved", 0)),
		"de_pooling_rows": int(counts.get(
			"depool_same_individuals_selection_row", 0)),
		"capacity_rows": int(counts.get(
			"capacity_single_named_unit", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["classes"]) != 5 \
			or int(c["transitions"]) != 6 \
			or int(c["rows"]) != 30 \
			or int(c["applicable_rows"]) != 26 \
			or int(c["impossible_rows"]) != 4 \
			or int(c["pooling_rows"]) != 4 \
			or int(c["stacking_rows"]) != 3 \
			or int(c["itemised_rows"]) != 5 \
			or int(c["partial_removal_rows"]) != 5 \
			or int(c["de_pooling_rows"]) != 4 \
			or int(c["capacity_rows"]) != 5 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 4:
		errs.append("census " + str(c))
	# Every row prints the full 70.26 tuple, the
	# contents representation, pooling field fate,
	# de-pool selection rule and capacity unit;
	# nothing is ever sampled by aggregation.
	for klass in CLASSES:
		for transition in TRANSITIONS:
			var r := contents_row(klass, transition)
			if str(r["grain"]).is_empty() \
					or str(r["cadence_tier"]).is_empty() \
					or str(r["materialisation_trigger"]).is_empty() \
					or str(r["dematerialisation_trigger"]).is_empty() \
					or str(r["loss_ledger"]).is_empty() \
					or str(r["count_versus_individual_boundary"]).is_empty() \
					or str(r["conservation_equation"]).is_empty() \
					or str(r["contents_representation"]).is_empty() \
					or str(r["fields_lost_or_kept_on_pooling"]).is_empty() \
					or str(r["de_pool_selection_rule"]).is_empty() \
					or str(r["capacity_accounting_unit"]).is_empty() \
					or str(r["remainder_fate"]).is_empty() \
					or str(r["observable_surface"]).is_empty() \
					or not str(r["fields_sampled_at"]).begins_with("none"):
				errs.append("tuple " + klass + transition)
	# Samples: heterogeneous bin contents pool with
	# identity retained and de-pool to the same
	# individuals, the workshop queue cannot pool,
	# other buildings cannot stack, and capacity
	# units differ per class and never merge.
	var bin_pool := contents_row("bin_and_container",
		"pooling")
	if str(bin_pool["outcome"]) \
			!= "pooled_aggregate_identity_retained" \
			or not str(bin_pool["fields_lost_or_kept_on_pooling"]) \
				.contains("all kept"):
		errs.append("bin pooling")
	var bin_depool := contents_row("bin_and_container",
		"de_pooling")
	if str(bin_depool["outcome"]) \
			!= "depool_same_individuals_selection_row" \
			or not str(bin_depool["de_pool_selection_rule"]) \
				.contains("oldest contained"):
		errs.append("bin de-pooling")
	if str(contents_row("workshop_queue",
			"pooling")["outcome"]) != "impossible_printed" \
			or str(contents_row("workshop_queue",
				"stacking")["outcome"]) != "impossible_printed" \
			or str(contents_row("workshop_queue",
				"de_pooling")["outcome"]) != "impossible_printed" \
			or str(contents_row(
				"other_contents_holding_buildings",
				"stacking")["outcome"]) != "impossible_printed":
		errs.append("impossible rows")
	var units := {}
	for klass in CLASSES:
		units[str(contents_row(klass,
			"capacity_accounting")["capacity_accounting_unit"])] = true
	if units.size() != 5:
		errs.append("capacity units " + str(units.size()))
	if str(contents_row("nope", "pooling")["outcome"]) \
			!= "rejected_unknown_class" \
			or str(contents_row("stockpile", "nope")["outcome"]) \
				!= "rejected_unknown_transition":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
