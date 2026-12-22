class_name UnitRecordAttribution
extends RefCounted

## Prompt 16.22 sole owner: unit-record
## attribution -- kill, work, discovery,
## crime and grudge inclusion and decay,
## the causality layer only. Distinct
## file/class from Prompt 16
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
## (view_screen_knowledge_ceilings.gd) and
## Prompt 16.21 BuildingLifecycleTransitions
## (building_lifecycle_transitions.gd), whose
## owners stay untouched and are re-validated
## preserved in the gate; no earlier
## unit-record attribution owner existed.
## Cited never restated: host Prompt 16.21,
## neighbours 16.7, 16.15, 16.19 and 16.20,
## the single causality record template
## 70.37 (a-N36: effect class, direct cause,
## indirect/orderer/builder/handler causes,
## environmental cause, intervening agents
## and chain-break rules, chain length and
## cutoff, counterfactual and
## multi-cause/shared-credit forms, explicit
## no-cause/unknown marking,
## credit/blame/liability recipients and
## split, attribution persistence, correction
## and decay, save/load/retire/mode-transfer
## survival, VERIFY ID and interim label),
## subordinate registers 140.22 and 444.19
## by label only, and fixture contract 6.14.
## This insert mints no rival causal-form,
## cutoff or credit/blame vocabulary and
## prints only its own rows instantiating
## the 70.37 template; built before 70.37
## lands, its rows print labelled interim
## and the build reports PARTIAL naming
## 70.37. No faithful quirk -- last-toucher
## credit, owner-blamed environmental harm
## or immortal attribution -- is silently
## preserved or fixed; each is ruled
## repaired interim below. PARTIAL naming
## the 1 open row
## VERIFY-42.22-16-22-causality (owner Prompt
## 16.22, type EVIDENCE, deadline before
## consumers rely on this insert): classic
## 0.47.05 causal form, chain cutoff,
## credit/blame recipient, liability and
## attribution persistence/decay rules for
## every row below are unpinned, no
## remembered classic attribution behaviour
## is baked in, every interim row is
## interim, project-chosen and non-classic,
## and while the row is open this prompt
## and its consumers report PARTIAL naming
## it, never pass. Owner not yet wired into
## any live unit-record system.

const PROMPT_OWNER := "16.22"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-42.22-16-22-causality"
const VRF_IDS: Array[String] = [VRF_ID]
# Record classes crossed with causal forms
# crossed with decay boundaries interim.
# No row inherits another row's fields.
const RECORD_CLASSES: Array[String] = [
	"kill", "notable_work", "discovery",
	"crime", "grudge"]
const CAUSAL_FORMS: Array[String] = [
	"direct", "indirect", "ordered",
	"trap_or_animal", "shared", "environmental"]
const DECAY_BOUNDARIES: Array[String] = [
	"fresh", "at_boundary", "after_decay"]
# Standing per record class and causal form
# interim, identical at every decay
# boundary: decay moves blame, never the
# inclusion standing of the underlying
# record. Impossible combinations print as
# impossible: a trap or animal makes no
# discovery, and environmental harm raises
# no grudge against a unit.
const MATRIX := {
	"kill": {
		"direct": "included",
		"indirect": "included_indirect",
		"ordered": "included_indirect",
		"trap_or_animal": "included_indirect",
		"shared": "split",
		"environmental": "excluded"},
	"notable_work": {
		"direct": "included",
		"indirect": "included_indirect",
		"ordered": "included",
		"trap_or_animal": "included",
		"shared": "split",
		"environmental": "excluded"},
	"discovery": {
		"direct": "included",
		"indirect": "included_indirect",
		"ordered": "included",
		"trap_or_animal": "impossible",
		"shared": "split",
		"environmental": "excluded"},
	"crime": {
		"direct": "included",
		"indirect": "included_indirect",
		"ordered": "included_indirect",
		"trap_or_animal": "included_indirect",
		"shared": "split",
		"environmental": "excluded"},
	"grudge": {
		"direct": "included",
		"indirect": "included_indirect",
		"ordered": "included_indirect",
		"trap_or_animal": "included_indirect",
		"shared": "split",
		"environmental": "impossible"}}
const CLASS_ROWS := {
	"kill": {
		"effect": "a death entered on a unit record as a kill interim",
		"credit": "kill credit to the rowed killer class only interim",
		"blame": "relationship blame to the rowed killer class, decaying on the printed schedule interim",
		"liability": "no liability from the kill record alone interim; liability exists only where a crime row separately rows it",
		"persistence": "the kill count persists interim and is corrected only by supersession; decayed blame never erases it"},
	"notable_work": {
		"effect": "a notable work entered on its creator record interim",
		"credit": "work credit to the rowed creator class only interim; an orderer of the work receives no credit in words",
		"blame": "no blame interim in words for a notable work",
		"liability": "no liability interim in words for a notable work",
		"persistence": "the work record persists interim and is corrected only by supersession; no decay of work credit is rowed"},
	"discovery": {
		"effect": "a discovery entered on its discoverer record interim",
		"credit": "discovery credit to the rowed discoverer class, never to the orderer of the expedition by default interim",
		"blame": "no blame interim in words for a discovery",
		"liability": "no liability interim in words for a discovery",
		"persistence": "the discovery record persists interim and is corrected only by supersession; no decay of discovery credit is rowed"},
	"crime": {
		"effect": "a crime entered on a unit record under the same causal forms as a kill interim",
		"credit": "no credit interim in words for a crime",
		"blame": "relationship blame to the rowed perpetrator class, decaying on the printed schedule interim",
		"liability": "liability to the rowed perpetrator class interim, neither hidden nor upgraded to direct where the form is indirect or ordered",
		"persistence": "the crime record and its liability persists interim and are corrected only by supersession; decayed blame never erases either"},
	"grudge": {
		"effect": "a grudge held by 1 unit against a rowed target class interim",
		"credit": "no credit interim in words for a grudge",
		"blame": "blame to the rowed target class at the strength its decay boundary prints interim",
		"liability": "no liability from the grudge alone interim in words; liability exists only where a crime row separately rows it",
		"persistence": "the underlying deed record persists interim independently of the grudge; the grudge itself decays on the printed schedule and a persistent record never keeps blame at full strength forever"}}
const FORM_ROWS := {
	"direct": {
		"direct_cause": "the acting unit itself is the direct cause interim",
		"indirect_causes": "no indirect, orderer, builder or handler cause interim in words",
		"environmental_cause": "no environmental cause interim in words",
		"intervening": "no intervening agent interim; an intervening agent re-forms the deed under its own row, never silently",
		"chain": "chain length 1 interim, cutoff 3 causal links; a longer chain stops at the cutoff and attributes no further",
		"counterfactual": "counterfactual form interim: but for the acting unit the effect does not occur as rowed; multi-cause deeds leave this row for the shared row",
		"split": "whole: 1 direct credit, blame or liability share to the acting unit interim, never split and never duplicated",
		"inclusion": "included as a direct deed interim exactly where its class row includes it"},
	"indirect": {
		"direct_cause": "the immediate actor or instrument is the direct cause interim",
		"indirect_causes": "the indirect unit whose act set the chain in motion is named interim, distinct from the direct cause",
		"environmental_cause": "no environmental cause interim in words unless separately rowed, which re-forms the deed",
		"intervening": "an intervening agent breaks attribution interim where it acts independently, shares it where it acts jointly, and passes it only where it is a mere instrument, exactly as rowed and never by reconstruction afterwards",
		"chain": "chain length 2 or 3 interim, cutoff 3 causal links; attribution stops at the cutoff and a chain exceeding it attributes no further",
		"counterfactual": "counterfactual form interim: but for the indirect act the chain does not start; multi-cause forms name every recipient and split rather than collapsing to the last toucher",
		"split": "indirect share interim: the direct actor keeps the direct share and the indirect unit receives a separate indirect share, never upgraded to direct and never a second whole deed",
		"inclusion": "included as indirect interim, never counted as a direct deed and never hidden"},
	"ordered": {
		"direct_cause": "the executing unit is the direct cause interim",
		"indirect_causes": "the orderer is the named indirect cause interim, distinct from the executor",
		"environmental_cause": "no environmental cause interim in words",
		"intervening": "the executor is an intervening agent interim who shares attribution for kill, crime and grudge rows and breaks work and discovery credit away from the orderer, exactly as each class row states",
		"chain": "chain length 2 interim (orderer, executor), cutoff 3 causal links; an order relayed beyond the cutoff attributes no further",
		"counterfactual": "counterfactual form interim: but for the order the executor does not act as rowed, and but for the executor the order alone does nothing; both recipients are named",
		"split": "split interim by class row: executor direct share, orderer indirect share for kill, crime and grudge, and no credit in words to the orderer for notable work or discovery; never 2 whole direct deeds",
		"inclusion": "included exactly as its class row states interim: an ordered crime or kill is neither hidden nor upgraded to direct for the orderer, and ordered work or discovery credits creator or discoverer, not the orderer by default"},
	"trap_or_animal": {
		"direct_cause": "the trap or animal is the direct cause interim and holds no unit record",
		"indirect_causes": "the trap builder or animal handler is the named indirect cause interim",
		"environmental_cause": "no environmental cause interim in words; a trap triggered by environment alone is re-formed under the environmental row",
		"intervening": "the trap or animal is an intervening instrument interim: it passes attribution to builder or handler where rowed and breaks it where the animal acted outside handler control as rowed",
		"chain": "chain length 2 interim (builder or handler, trap or animal), cutoff 3 causal links; attribution stops at the cutoff",
		"counterfactual": "counterfactual form interim: but for the built trap or handled animal the effect does not occur as rowed; multi-cause forms name builder, handler and any direct actor with their split",
		"split": "indirect share interim to builder or handler where the class row includes it, no unit-record share to the trap or animal itself, and never a whole direct deed for the builder or handler",
		"inclusion": "included for builder or handler only where its class row includes it and in the printed split interim; impossible for discovery, where a trap or animal discovers nothing"},
	"shared": {
		"direct_cause": "every participating unit is a named direct cause interim; no participant is the sole cause",
		"indirect_causes": "any orderer, builder or handler behind a participant is named separately interim and takes no participant share by default",
		"environmental_cause": "no environmental cause interim in words unless a named environmental share is separately rowed, which reduces no unit share silently",
		"intervening": "each participant is an intervening agent for the others interim and shares attribution; none breaks the others' shares contrary to this row",
		"chain": "chain length 1 per participant interim, cutoff 3 causal links for any indirect leg; attribution stops at the cutoff",
		"counterfactual": "counterfactual and multi-cause form interim: the effect is jointly caused, every recipient and split is named, and removing 1 participant re-forms the split by supersession, never by silent reallocation",
		"split": "equal split interim: 1 share divided by the number of participants, summing to 1, never double-counted as a whole deed for every participant",
		"inclusion": "included as a shared deed interim in the printed split only"},
	"environmental": {
		"direct_cause": "no unit direct cause interim in words; presence, ownership of the place and last touch are none of them a direct cause",
		"indirect_causes": "no indirect, orderer, builder or handler cause interim in words",
		"environmental_cause": "the named environmental cause interim (collapse, flood, fire, beast or other rowed hazard) is the cause of record",
		"intervening": "no intervening agent interim; a unit intervening in the chain re-forms the deed under its own causal row",
		"chain": "chain length 0 unit links interim, cutoff 3 causal links; no unit chain is constructed backwards from an environmental outcome",
		"counterfactual": "counterfactual form interim: the outcome occurs without any unit deed as rowed; multi-cause forms with a genuine unit leg leave this row for the shared or indirect row",
		"split": "no credit, no blame and no liability to any unit interim in words; the environmental cause carries the whole attribution",
		"inclusion": "excluded from every unit record interim, or impossible where its class row so prints; never entered as a unit deed merely because the unit was present, owned the place or touched the victim last"}}
const DECAY_ROWS := {
	"fresh": "fresh interim: relationship blame at full rowed strength, before the decay boundary; the underlying record stands exactly as included",
	"at_boundary": "at the decay boundary interim: relationship blame reduced to half its rowed strength; the underlying record, credit and liability stand unchanged and nothing is erased at the boundary",
	"after_decay": "after decay interim: relationship blame expired, no blame in words from this deed; the underlying record persists, a decayed grudge does not erase the kill count or crime record, and expired blame is never revived by load, retire or mode transfer"}
const HAZARDS := {
	"indirect_or_shared_deeds_counted_contrary_to_rows": "repaired",
	"panel_and_legends_disagreeing_on_the_same_deed": "repaired",
	"decayed_grudges_erasing_the_underlying_record": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"direct_indirect_shared_and_environmental_deeds",
	"trap_animal_and_ordered_kills_and_crimes",
	"discovery_credit_vs_expedition_orderer",
	"grudge_decay_vs_record_persistence",
	"panel_legends_consistency_correction_and_save_load"]
const NO_CAUSE := "explicit no-cause/unknown marking interim: a deed with a rowed environmental cause prints that cause and no unit cause in words, a deed whose cause is not yet known prints unknown, and neither marking is missing data; unknown cause never displays as explicit no-cause or the reverse, and no surface discloses beyond its row"
const CONSISTENCY := "panel and legends read 1 record interim and cannot disagree about the same deed; identical causal shapes attribute identically in every consumer and present identical surfaces, and correction is by supersession of the 1 record, never by editing 1 consumer"
const SAVE_LOAD := "save, load, retire and mode transfer preserve attribution as of the saved moment interim, with its causal form, split, decay position and no-cause or unknown marking, without extending a chain past its cutoff, reviving decayed blame, dropping a no-cause marking or re-splitting a shared deed"


static func attribution_row(record_class: String,
		causal_form: String,
		decay_boundary: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.37 causality tuple for 1 record class
	# crossed with 1 causal form crossed with
	# 1 decay boundary. Host Prompt 16.21
	# cited, restated none.
	if record_class not in RECORD_CLASSES:
		return {"standing": "rejected_unknown_record_class",
			"interim": true, "verify": [VRF_ID]}
	if causal_form not in CAUSAL_FORMS:
		return {"standing": "rejected_unknown_causal_form",
			"interim": true, "verify": [VRF_ID]}
	if decay_boundary not in DECAY_BOUNDARIES:
		return {"standing": "rejected_unknown_decay_boundary",
			"interim": true, "verify": [VRF_ID]}
	var c: Dictionary = CLASS_ROWS[record_class]
	var f: Dictionary = FORM_ROWS[causal_form]
	var standing := str(MATRIX[record_class][causal_form])
	var impossible: bool = standing == "impossible"
	var excluded: bool = standing == "excluded"
	var inclusion := str(f["inclusion"])
	var split := str(f["split"])
	var credit := str(c["credit"])
	var blame := str(c["blame"])
	var liability := str(c["liability"])
	var decay := str(DECAY_ROWS[decay_boundary])
	if impossible:
		inclusion = "impossible combination, printed as impossible interim: " \
			+ ("a trap or animal makes no discovery and no discoverer record arises" \
				if record_class == "discovery" else \
				"environmental harm raises no grudge against a unit and no grudge record arises") \
			+ "; the underlying outcome is recorded under its own causal row, never forced into this one"
		split = "none: impossible row interim, no credit, no blame and no liability arise from an impossible row"
		credit = "no credit interim in words: impossible row"
		blame = "no blame interim in words: impossible row"
		liability = "no liability interim in words: impossible row"
		decay = "no decay interim in words: an impossible row has no attribution to decay at any boundary, and its impossible marking persists"
	elif excluded:
		credit = "no credit interim in words: excluded row, " + str(c["credit"])
		blame = "no blame interim in words: excluded row"
		liability = "no liability interim in words: excluded row"
		decay = "no decay interim in words: an excluded row has no unit attribution to decay, and its environmental cause marking persists at every boundary"
	elif record_class == "grudge":
		decay = str(DECAY_ROWS[decay_boundary]) \
			+ "; for the grudge itself this is the whole schedule interim: full, then half at the boundary, then expired, while the underlying deed record persists independently"
	return {"record_class": record_class,
		"causal_form": causal_form,
		"decay_boundary": decay_boundary,
		"effect_class": str(c["effect"]) \
			+ (" (impossible combination, printed as impossible)" if impossible else ""),
		"standing": standing,
		"direct_cause": str(f["direct_cause"]),
		"indirect_orderer_builder_handler_causes": str(f["indirect_causes"]),
		"environmental_cause": str(f["environmental_cause"]),
		"intervening_agents_chain_break": str(f["intervening"]),
		"chain_length_and_cutoff": str(f["chain"]),
		"counterfactual_multi_cause_shared_credit": str(f["counterfactual"]),
		"no_cause_unknown_marking": NO_CAUSE,
		"inclusion": inclusion,
		"shared_credit_split": split,
		"credit_recipients": credit,
		"blame_recipients": blame,
		"liability_recipients": liability,
		"relationship_blame_decay": decay,
		"attribution_persistence_correction": str(c["persistence"]) \
			+ "; correction is by supersession interim, naming the superseded attribution, never by silent edit",
		"panel_legends_consistency": CONSISTENCY,
		"feedback_surface": "surface shows which " + record_class \
			+ " deeds this record includes under the " + causal_form \
			+ " form, in what split, and how relationship blame stands at the " \
			+ decay_boundary + " boundary interim; identical causal shapes present identical surfaces and no surface presents interim as classic",
		"save_load_retire_mode_fate": SAVE_LOAD,
		"template_cited": "70.37",
		"host_cited": "16.21",
		"neighbours_cited": "16.7, 16.15, 16.19 and 16.20 cited, not re-audited",
		"parallel_registers_cited": "140.22 and 444.19 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# staged dwarves with direct, indirect,
	# shared and environmental deeds and
	# crimes, trap, animal, ordered,
	# double-count and decay forms as negative
	# controls, never a single undisturbed
	# happy path alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged dwarves given direct, indirect, ordered, trap, animal, shared and environmental deeds and crimes, with discoveries, grudges and decay boundaries staged",
			"negative_assertions": [
				"an indirect or shared deed is counted contrary to its row, or double-counted as a whole deed for every participant",
				"panel and legends disagree about the same deed",
				"a decayed grudge erases the underlying kill, crime or work record, or a persistent record keeps blame at full strength forever",
				"credit, blame or liability lands on a non-rowed recipient, the last toucher or the owner of the place",
				"a chain exceeds its cutoff, or an intervening agent breaks, shares or passes attribution contrary to its row",
				"explicit no-cause or unknown marking is indistinguishable from missing data, or either displays as the other",
				"an interim attribution rule is presented as classic"],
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
	for record_class in RECORD_CLASSES:
		for causal_form in CAUSAL_FORMS:
			for decay_boundary in DECAY_BOUNDARIES:
				var standing := str(attribution_row(
					record_class, causal_form,
					decay_boundary)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	return {"record_classes": RECORD_CLASSES.size(),
		"causal_forms": CAUSAL_FORMS.size(),
		"decay_boundaries": DECAY_BOUNDARIES.size(),
		"rows": RECORD_CLASSES.size() * CAUSAL_FORMS.size() \
			* DECAY_BOUNDARIES.size(),
		"included_rows": int(counts.get("included", 0)),
		"included_indirect_rows": int(counts.get("included_indirect", 0)),
		"split_rows": int(counts.get("split", 0)),
		"excluded_rows": int(counts.get("excluded", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["record_classes"]) != 5 \
			or int(c["causal_forms"]) != 6 \
			or int(c["decay_boundaries"]) != 3 \
			or int(c["rows"]) != 90 \
			or int(c["included_rows"]) != 24 \
			or int(c["included_indirect_rows"]) != 33 \
			or int(c["split_rows"]) != 15 \
			or int(c["excluded_rows"]) != 12 \
			or int(c["impossible_rows"]) != 6 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		errs.append("census " + str(c))
	# Every row prints the full 70.37 tuple:
	# effect, direct, indirect and
	# environmental causes, intervening
	# agents, chain cutoff, counterfactual
	# and shared forms, no-cause marking,
	# recipients and split, persistence,
	# correction and decay, citations exact.
	for record_class in RECORD_CLASSES:
		for causal_form in CAUSAL_FORMS:
			for decay_boundary in DECAY_BOUNDARIES:
				var r := attribution_row(
					record_class, causal_form, decay_boundary)
				if str(r["effect_class"]).is_empty() \
						or str(r["direct_cause"]).is_empty() \
						or str(r["indirect_orderer_builder_handler_causes"]).is_empty() \
						or str(r["environmental_cause"]).is_empty() \
						or str(r["intervening_agents_chain_break"]).is_empty() \
						or not str(r["chain_length_and_cutoff"]).contains("cutoff 3") \
						or str(r["counterfactual_multi_cause_shared_credit"]).is_empty() \
						or not str(r["no_cause_unknown_marking"]).contains("never displays as explicit no-cause") \
						or str(r["inclusion"]).is_empty() \
						or str(r["shared_credit_split"]).is_empty() \
						or str(r["credit_recipients"]).is_empty() \
						or str(r["blame_recipients"]).is_empty() \
						or str(r["liability_recipients"]).is_empty() \
						or str(r["relationship_blame_decay"]).is_empty() \
						or not str(r["attribution_persistence_correction"]).contains("supersession") \
						or not str(r["panel_legends_consistency"]).contains("cannot disagree") \
						or str(r["feedback_surface"]).is_empty() \
						or str(r["save_load_retire_mode_fate"]).is_empty() \
						or str(r["template_cited"]) != "70.37" \
						or str(r["host_cited"]) != "16.21" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + record_class
						+ causal_form + decay_boundary)
	# Samples: direct kill included whole,
	# trap kill indirect for builder, shared
	# crime split never whole each,
	# environmental kill excluded with no
	# last-toucher credit, ordered discovery
	# credits discoverer not orderer, decayed
	# grudge leaves the record standing, and
	# the 2 impossible combinations print
	# impossible at every decay boundary.
	if str(attribution_row("kill", "direct", "fresh")["standing"]) != "included" \
			or not str(attribution_row("kill", "direct", "fresh")["shared_credit_split"]).contains("whole: 1"):
		errs.append("direct kill")
	var trap := attribution_row("kill", "trap_or_animal", "fresh")
	if str(trap["standing"]) != "included_indirect" \
			or not str(trap["shared_credit_split"]).contains("never a whole direct deed"):
		errs.append("trap kill")
	var shared := attribution_row("crime", "shared", "fresh")
	if str(shared["standing"]) != "split" \
			or not str(shared["shared_credit_split"]).contains("never double-counted"):
		errs.append("shared crime")
	var env := attribution_row("kill", "environmental", "fresh")
	if str(env["standing"]) != "excluded" \
			or not str(env["inclusion"]).contains("touched the victim last") \
			or not str(env["credit_recipients"]).begins_with("no credit"):
		errs.append("environmental kill")
	if not str(attribution_row("discovery", "ordered", "fresh")["credit_recipients"]).contains("never to the orderer") \
			or not str(attribution_row("crime", "ordered", "fresh")["liability_recipients"]).contains("neither hidden nor upgraded"):
		errs.append("ordered recipients")
	var decayed := attribution_row("grudge", "direct", "after_decay")
	if not str(decayed["relationship_blame_decay"]).contains("does not erase the kill count") \
			or not str(decayed["attribution_persistence_correction"]).contains("persists"):
		errs.append("decayed grudge")
	if str(attribution_row("discovery", "trap_or_animal", "fresh")["standing"]) != "impossible" \
			or str(attribution_row("grudge", "environmental", "after_decay")["standing"]) != "impossible":
		errs.append("impossible rows")
	if str(attribution_row("nope", "direct", "fresh")["standing"]) \
			!= "rejected_unknown_record_class" \
			or str(attribution_row("kill", "nope", "fresh")["standing"]) \
			!= "rejected_unknown_causal_form" \
			or str(attribution_row("kill", "direct", "nope")["standing"]) \
			!= "rejected_unknown_decay_boundary":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
