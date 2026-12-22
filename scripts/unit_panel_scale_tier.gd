class_name UnitPanelScaleTier
extends RefCounted

## Prompt 16.16 sole owner: unit panels present
## abstract-tier fields as if fully simulated --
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
## (building_property_partitions.gd) and Prompt
## 16.15 UnitPropertyPanel
## (unit_property_panel.gd), whose owners stay
## untouched and are re-validated preserved in the
## gate; no earlier unit-panel scale-tier owner
## existed. Cited never restated: host ignorance
## panels 16.5 (what the player may know), panel
## provenance and historical-figure promotion and
## culling legs 16.7, sub-views 16.4, profile
## identity 16.8, the single scale-tier record
## template 70.26 (grain, cadence tier,
## materialisation and dematerialisation trigger,
## loss ledger, count-versus-individual boundary,
## conservation equation) and fixture contract
## 6.14. This insert mints no rival tier
## vocabulary, grain label or loss ledger and
## prints only its own rows instantiating the
## 70.26 template; no update rate is claimed here
## beyond the cadence-tier field cited from it.
## PARTIAL naming the 1 open row
## VERIFY-34.8-scale (owner Prompt 16.16, type
## EVIDENCE, deadline before consumers rely on
## this insert): classic 0.47.05 scale and
## abstraction behaviour for every row below is
## unpinned, remembered materialisation,
## aggregation, cadence, pooling or off-screen
## rules are not baked in, every interim row is
## candidate, interim, project-chosen and non-classic, and while the row is open this
## prompt and its consumers report PARTIAL naming
## it, never pass. Absence in classic evidence
## prints as absence, not a guessed rule. Owner
## not yet wired into any live unit panel,
## legends, visitor or materialisation engine.

const PROMPT_OWNER := "16.16"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-34.8-scale"
const VRF_IDS: Array[String] = [VRF_ID]
# Classes: the 4 the spec names. No class
# inherits another class's grain by default.
const CLASSES: Array[String] = [
	"full_units", "historical_figures",
	"abstract_pool_members",
	"culled_or_unknown_subjects"]
const TRANSITIONS: Array[String] = [
	"panel_opening", "repeated_opening",
	"field_sampling", "save", "load",
	"later_materialisation"]
# Representation per class, interim, instantiating
# the 70.26 template: grain, field fidelity shown,
# count-versus-individual boundary, conservation
# equation and observable detail ceiling. A
# count-resolved subject shows counts and bands
# only; no surface prints detail finer than the
# grain that produced it.
const CLASS_ROWS := {
	"full_units": {
		"grain": "full_individual",
		"representation": "full_individuals",
		"field_fidelity_shown": "full_individual_fields_as_simulated",
		"count_versus_individual_boundary": "individual_resolved; each member is 1 full individual, no pooled remainder exists",
		"conservation_equation": "full individuals after = full individuals before; materialised 0 + remainder 0 + losses 0, the starting count is conserved as individuals",
		"observable_surface": "unit panel fields at full individual fidelity on the surfaces cited from 16.4 and 16.5, restated none of them; opening shows existing fields and mints none",
		"loss_ledger": "no field destroyed or degraded by panel opening, repeated opening, save or load; dematerialisation loss, if a host transition ever dematerialises a full unit, is named on that host row cited from 70.26, never silently here"},
	"historical_figures": {
		"grain": "named_individual_abstract_fields",
		"representation": "named_individuals",
		"field_fidelity_shown": "named identity and recorded history at recorded fidelity, abstract fields as bands or explicit absence, never full-simulation precision",
		"count_versus_individual_boundary": "named-individual-resolved for identity and history, abstract for unrecorded fields; a named figure is never expanded into a pooled count and a pool is never named by opening a panel",
		"conservation_equation": "materialised named figures + un-materialised named remainder + losses = starting named count; no figure is created or destroyed by viewing",
		"observable_surface": "profile and legends surfaces cited from 16.5 and 16.8 show named identity, recorded history, bands for abstract fields and explicit absence where no field exists; no sampled value is presented as recorded fact",
		"loss_ledger": "materialisation degrades abstract bands into sampled full fields and destroys the band itself; fields never recorded stay absent and are not back-filled by viewing; dematerialisation loss is named on the host row cited from 70.26"},
	"abstract_pool_members": {
		"grain": "pooled_count",
		"representation": "pooled_quantity",
		"field_fidelity_shown": "counts and bands only; no individual name, age, wound, thought or inventory line exists to show",
		"count_versus_individual_boundary": "count-resolved; members exist only inside the pooled quantity until a printed materialisation row expands a stated number of them, and opening a panel expands none",
		"conservation_equation": "materialised individuals + retained pooled remainder + losses = starting pooled count, at every stage including partial materialisation",
		"observable_surface": "count and band lines only on the citing surfaces; no individual panel form, name list or per-member field is presented for a pool member",
		"loss_ledger": "partial materialisation destroys pooled granularity for the expanded members and degrades un-sampled abstract fields to the bands they were shown as; the retained remainder keeps count fidelity and loses nothing by being viewed"},
	"culled_or_unknown_subjects": {
		"grain": "explicitly_absent",
		"representation": "explicitly_absent",
		"field_fidelity_shown": "explicit absence only; no field, band or count is presented for a subject that does not exist in the record",
		"count_versus_individual_boundary": "neither count nor individual; absence is printed as absence and never resolved into a guessed individual or a zero-count pool",
		"conservation_equation": "materialised 0 + remainder 0 + losses = starting count already accounted as culled or unknown on the citing culling leg from 16.7; viewing conserves absence",
		"observable_surface": "an explicit absence or not-known line where the citing surface requires one, with no stale marker, no retained panel and no invented fields",
		"loss_ledger": "every field was already destroyed or never existed before this insert's rows; panel opening, save and load destroy and create nothing further"}}
# Applicable transitions per class, interim.
# Field sampling by panel opening is impossible
# for every class: sampling occurs only at a
# printed materialisation commit, never because
# the player looked. A full unit cannot later
# materialise and a culled or unknown subject
# cannot materialise at all; those rows print
# impossible, never omitted. 18 applicable rows
# and 6 impossible rows of 24.
const APPLICABLE := {
	"full_units": ["panel_opening",
		"repeated_opening", "save", "load"],
	"historical_figures": ["panel_opening",
		"repeated_opening", "save", "load",
		"later_materialisation"],
	"abstract_pool_members": ["panel_opening",
		"repeated_opening", "save", "load",
		"later_materialisation"],
	"culled_or_unknown_subjects": ["panel_opening",
		"repeated_opening", "save", "load"]}
const HAZARDS := {
	"panel_values_changing_between_opens": "repaired",
	"viewing_creating_permanent_facts_with_no_row": "repaired",
	"abstract_subjects_shown_with_full_simulation_precision": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"marked_full_unit_repeated_open_save_load",
	"marked_historical_figure_bands_repeated_open",
	"counted_pool_remainder_partial_materialisation",
	"culled_or_unknown_absence_save_load"]


static func scale_row(klass: String,
		transition: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.26 scale-tier tuple for 1 class and 1
	# transition. Observation alone never changes
	# the tuple: panel opening and repeated opening
	# materialise nothing, sample nothing and fix
	# no value permanently, so values and bands are
	# identical between opens and across save and
	# load. Sampling happens only at the later
	# materialisation commit, from the stream cited
	# from the materialisation owner, never from a
	# panel-opening stream. The un-materialised
	# remainder is retained as a count or as named
	# figures, aged only by the cadence tier cited
	# from 70.26, never re-sampled, frozen by
	# viewing or discarded. Two representations of
	# 1 member at once is a defect.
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
	var sampling_moment := "none; no sampling on this row"
	var remainder_fate := "no remainder created or changed by this row"
	var fields_fixed_before := "fields fixed before the transition stay exactly as recorded"
	var fields_sampled_at := "none sampled at this transition"
	var fields_carried_through := "recorded fields, bands, counts and absences carried through unchanged"
	var fields_discarded_by := "none discarded by this transition"
	if transition not in APPLICABLE[klass]:
		outcome = "impossible_printed"
		if transition == "field_sampling":
			trigger = "panel opening never samples fields for any class; sampling occurs only at a printed materialisation commit"
		elif klass == "full_units":
			trigger = "a full unit is already materialised; later materialisation cannot reach it"
		else:
			trigger = "a culled or unknown subject cannot materialise; absence is not a reservoir of individuals"
		moment = "never"
		remainder_fate = "remainder, where one exists, is untouched by an impossible transition"
	elif transition in ["panel_opening",
			"repeated_opening"]:
		moment = "at panel opening, relative to the host transitions cited from 16.5"
		trigger = "observation only; representation does not change, nothing materialises and no value is fixed permanently"
		if klass == "full_units":
			outcome = "full_fields_shown_no_mint"
		elif klass == "historical_figures":
			outcome = "abstract_bands_shown_no_mint"
		elif klass == "abstract_pool_members":
			outcome = "counts_bands_only_no_individual"
		else:
			outcome = "explicit_absence_printed"
		if klass == "abstract_pool_members":
			remainder_fate = "whole pool retained as a pooled count, aged only by the cadence tier cited from 70.26, never re-sampled or expanded by viewing"
		elif klass == "historical_figures":
			remainder_fate = "un-materialised named figures retained as named figures with abstract fields, never sampled by viewing"
	elif transition == "save":
		outcome = "representation_saved_unchanged"
		trigger = "save persists the representation exactly as it stands; panel-minted values do not exist and so none are saved"
		moment = "at the save commit cited from the host"
		if klass == "abstract_pool_members":
			remainder_fate = "pooled remainder saved as a count with its bands, never as sampled individuals"
		elif klass == "historical_figures":
			remainder_fate = "un-materialised named remainder saved as named figures with abstract fields"
	elif transition == "load":
		outcome = "representation_loaded_unchanged"
		trigger = "load restores the saved representation exactly; loading samples nothing and re-rolls no band or count"
		moment = "at the load commit cited from the host"
		if klass == "abstract_pool_members":
			remainder_fate = "pooled remainder loaded as the saved count, identical bands on the next opening"
		elif klass == "historical_figures":
			remainder_fate = "un-materialised named remainder loaded as saved, identical bands on the next opening"
	else:
		# later_materialisation, historical figures
		# and abstract pool members only.
		representation_after = "full_individuals"
		trigger = "the printed materialisation trigger cited from 70.26 and the promotion leg cited from 16.7, never panel opening"
		moment = "at the materialisation commit, after the host transition cited from 16.5"
		sampling_moment = "at the materialisation commit only, from the stream cited from the materialisation owner, never a panel-opening stream"
		fields_sampled_at = "abstract fields sampled once at materialisation and thereafter recorded as full fields"
		fields_discarded_by = "the abstract band or pooled granularity for each materialised member, named in the loss ledger"
		if klass == "historical_figures":
			outcome = "named_to_full_at_materialisation"
			remainder_fate = "other named figures retained un-materialised as named figures; the materialised figure exists in exactly 1 representation"
		else:
			outcome = "count_to_individuals_remainder_retained"
			remainder_fate = "un-expanded remainder retained as a pooled count, aged only by the cadence tier cited from 70.26, never re-sampled, frozen by viewing or discarded; materialised members exist in exactly 1 representation"
	return {"outcome": outcome, "class": klass,
		"transition": transition,
		"grain": str(base["grain"]),
		"cadence_tier": "cited_from_70.26_no_rate_claimed_here",
		"materialisation_trigger": trigger,
		"dematerialisation_trigger": "cited from 70.26 and the host transition; no dematerialisation is triggered by panel opening, repeated opening, save or load",
		"loss_ledger": str(base["loss_ledger"]),
		"count_versus_individual_boundary": str(
			base["count_versus_individual_boundary"]),
		"conservation_equation": str(
			base["conservation_equation"]),
		"representation_before": str(base["representation"]),
		"representation_after": representation_after,
		"field_fidelity_shown": str(
			base["field_fidelity_shown"]),
		"sampling_moment": sampling_moment,
		"viewing_fixes_value_permanently": false,
		"save_fate_of_panel_minted_values": "none exist; viewing mints no value, so save and load carry no panel-minted value",
		"boundary_trigger": trigger,
		"boundary_moment": moment,
		"remainder_fate": remainder_fate,
		"fields_fixed_before": fields_fixed_before,
		"fields_sampled_at": fields_sampled_at,
		"fields_carried_through": fields_carried_through,
		"fields_discarded_by": fields_discarded_by,
		"observable_surface": str(base["observable_surface"]),
		"template_cited": "70.26",
		"host_cited": "16.5",
		"provenance_cited": "16.7",
		"subviews_cited": "16.4",
		"identity_cited": "16.8",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# panels opened repeatedly across save and load
	# for each tier, marked abstract subjects and
	# counted pool remainders. Descriptors only;
	# negative assertions name what must never
	# happen.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked full unit, marked historical figure with abstract fields, counted abstract pool with a stated remainder, culled or unknown subject",
			"negative_assertions": [
				"panel values or bands change between opens with no printed row",
				"viewing creates a permanent fact with no printed row",
				"abstract subject shown with full-simulation precision",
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
			var outcome := str(scale_row(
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
		"full_shown_rows": int(counts.get(
			"full_fields_shown_no_mint", 0)),
		"band_rows": int(counts.get(
			"abstract_bands_shown_no_mint", 0)),
		"count_band_rows": int(counts.get(
			"counts_bands_only_no_individual", 0)),
		"absence_rows": int(counts.get(
			"explicit_absence_printed", 0)),
		"save_rows": int(counts.get(
			"representation_saved_unchanged", 0)),
		"load_rows": int(counts.get(
			"representation_loaded_unchanged", 0)),
		"materialisation_rows": int(counts.get(
			"named_to_full_at_materialisation", 0))
			+ int(counts.get(
				"count_to_individuals_remainder_retained", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["classes"]) != 4 \
			or int(c["transitions"]) != 6 \
			or int(c["rows"]) != 24 \
			or int(c["applicable_rows"]) != 18 \
			or int(c["impossible_rows"]) != 6 \
			or int(c["full_shown_rows"]) != 2 \
			or int(c["band_rows"]) != 2 \
			or int(c["count_band_rows"]) != 2 \
			or int(c["absence_rows"]) != 2 \
			or int(c["save_rows"]) != 4 \
			or int(c["load_rows"]) != 4 \
			or int(c["materialisation_rows"]) != 2 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 4:
		errs.append("census " + str(c))
	# Every row prints the full 70.26 tuple;
	# viewing never fixes a value, and only the 2
	# materialisation rows sample anything.
	for klass in CLASSES:
		for transition in TRANSITIONS:
			var r := scale_row(klass, transition)
			if str(r["grain"]).is_empty() \
					or str(r["cadence_tier"]).is_empty() \
					or str(r["materialisation_trigger"]).is_empty() \
					or str(r["dematerialisation_trigger"]).is_empty() \
					or str(r["loss_ledger"]).is_empty() \
					or str(r["count_versus_individual_boundary"]).is_empty() \
					or str(r["conservation_equation"]).is_empty() \
					or str(r["remainder_fate"]).is_empty() \
					or str(r["observable_surface"]).is_empty() \
					or bool(r["viewing_fixes_value_permanently"]):
				errs.append("tuple " + klass + transition)
			var samples := not str(
				r["sampling_moment"]).begins_with("none")
			if samples != (transition \
					== "later_materialisation" \
					and str(r["outcome"]) \
						!= "impossible_printed"):
				errs.append("sampling " + klass + transition)
	# Samples: a pool shows counts and bands and
	# expands nobody by viewing, a historical
	# figure shows bands, absence stays absence,
	# and partial materialisation retains the
	# counted remainder.
	var pool := scale_row("abstract_pool_members",
		"panel_opening")
	if str(pool["outcome"]) \
			!= "counts_bands_only_no_individual" \
			or str(pool["representation_after"]) \
				!= "pooled_quantity":
		errs.append("pool opening")
	var pool_mat := scale_row("abstract_pool_members",
		"later_materialisation")
	if str(pool_mat["outcome"]) \
			!= "count_to_individuals_remainder_retained" \
			or not str(pool_mat["conservation_equation"]) \
				.contains("retained pooled remainder"):
		errs.append("pool materialisation")
	var hist := scale_row("historical_figures",
		"repeated_opening")
	if str(hist["outcome"]) \
			!= "abstract_bands_shown_no_mint" \
			or bool(hist["viewing_fixes_value_permanently"]):
		errs.append("historical repeated opening")
	var culled := scale_row(
		"culled_or_unknown_subjects",
		"later_materialisation")
	if str(culled["outcome"]) != "impossible_printed":
		errs.append("culled materialisation")
	if str(scale_row("nope", "save")["outcome"]) \
			!= "rejected_unknown_class" \
			or str(scale_row("full_units", "nope")["outcome"]) \
				!= "rejected_unknown_transition":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
