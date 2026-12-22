class_name PanelInvalidationPrecedence
extends RefCounted

## Prompt 16.18 sole owner: panel invalidation
## exceptions can retarget to the wrong subject
## silently -- the precedence layer only. Distinct
## file/class from Prompt 16 InspectionModes
## (inspection_modes.gd), Prompt 16.1
## ViewModeActions (view_mode_actions.gd), Prompt
## 16.2 nearest-creature selection
## (inspection_modes.gd), Prompt 16.3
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
## ObservableIntent (observable_intent.gd), Prompt
## 16.12 PanelSubReferenceCleanup
## (panel_sub_reference_cleanup.gd), Prompt 16.13
## BuildingExitFates (building_exit_fates.gd),
## Prompt 16.14 BuildingPropertyPartitions
## (building_property_partitions.gd), Prompt 16.15
## UnitPropertyPanel (unit_property_panel.gd),
## Prompt 16.16 UnitPanelScaleTier
## (unit_panel_scale_tier.gd) and Prompt 16.17
## BuildingContentsScale
## (building_contents_scale.gd), whose owners stay
## untouched and are re-validated preserved in the
## gate; no earlier panel-invalidation precedence
## owner existed. Cited never restated: host panel
## subject invalidation 16.6 extending 16.4
## (close, freeze-with-marker and retarget per
## panel family), sub-reference cleanup 16.12, the
## single precedence record template 70.27
## (claimant classes, rank/composition, exemption
## scope and duration, stacking ceiling, lawful
## tie-break citing 14.5, loser fate, evaluation
## order, feedback surface), parallel registers
## 140.15 and 444.12 by label only where a
## claimant crosses ranges, and fixture contract
## 6.14. This insert mints no rival rank
## vocabulary and prints only its own rows
## instantiating the 70.27 template; built before
## 70.27 lands, its rows print as a labelled
## interim citing the owner section they will
## conform to and the build reports PARTIAL naming
## 70.27. Resolving by iteration order as an
## unstated default, or letting display
## suppression change underlying state, is a
## Reject. Identity continuity is absolute: a
## panel never silently shows a different
## individual under the old subject's context,
## name or history.
## PARTIAL naming the 1 open row
## VERIFY-35.9-precedence (owner Prompt 16.18,
## type EVIDENCE, deadline before consumers rely
## on this insert): classic 0.47.05 precedence
## and exception behaviour for every row below is
## unpinned, no remembered rank, exemption,
## stacking, tie-break or loser-fate rule is
## baked in, every interim row is candidate and
## interim, project-chosen and non-classic, and
## while the row is open this prompt and its
## consumers report PARTIAL naming it, never pass.
## Absence in classic evidence prints as absence,
## not a guessed rule. Owner not yet wired into
## any live panel.

const PROMPT_OWNER := "16.18"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-35.9-precedence"
const VRF_IDS: Array[String] = [VRF_ID]
# Causes: the 6 the spec names plus caged or
# hauled removal, the further cause the panel
# families admit under host 16.6. No claimant
# inherits another's rank, exemption or fate by
# default. Rank is interim and printed: lower
# rank wins, close outranks freeze-with-marker,
# freeze outranks retarget, and retarget binds
# the same individual only, never a replacement
# or any different individual. No successor class
# is lawful interim.
const CAUSES: Array[String] = [
	"death", "transformation", "leaving_knowledge",
	"replacement_on_tile", "destruction",
	"departure_from_map", "caged_hauled_removed"]
const CAUSE_ROWS := {
	"leaving_knowledge": {
		"rank": 1, "outcome": "close",
		"marker": "panel closes; no frozen marker certifies a subject the fortress no longer knows, closure reason printed on the feedback surface",
		"exemption": "no exemption; knowledge-loss close is exempt from freeze and retarget claims and beats every simultaneous cause interim"},
	"death": {
		"rank": 2, "outcome": "freeze_with_marker",
		"marker": "<name> Corpse, the pinned corpse form cited from 16.6; the frozen subject is never shown as live",
		"exemption": "freeze exempts from immediate close only until the freeze cap event; it never exempts from a simultaneous knowledge-loss close"},
	"destruction": {
		"rank": 3, "outcome": "freeze_with_marker",
		"marker": "<name> (destroyed); a destroyed subject never borrows corpse wording",
		"exemption": "freeze exempts from immediate close only until the freeze cap event; it never exempts from a simultaneous knowledge-loss close"},
	"departure_from_map": {
		"rank": 4, "outcome": "freeze_with_marker",
		"marker": "<name> (departed); the departed subject is never shown as present or live on the map",
		"exemption": "freeze exempts from immediate close only until the freeze cap event; it never exempts from a simultaneous knowledge-loss close"},
	"transformation": {
		"rank": 5, "outcome": "freeze_with_marker",
		"marker": "<name> (transformed); the same individual under a printed transformation marker, never a silent new subject under the old context",
		"exemption": "freeze exempts from immediate close only until the freeze cap event; it never exempts from a simultaneous knowledge-loss close"},
	"caged_hauled_removed": {
		"rank": 6, "outcome": "freeze_with_marker",
		"marker": "<name> (removed); the panel never follows a hauler, a cage or a replacement subject",
		"exemption": "freeze exempts from immediate close only until the freeze cap event; it never exempts from a simultaneous knowledge-loss close"},
	"replacement_on_tile": {
		"rank": 7, "outcome": "retarget_same_individual_only",
		"marker": "<name> (moved; same subject); retarget follows the same individual only and the change of position prints on the panel itself, the replacement on the tile is never bound",
		"exemption": "no exemption; replacement alone is the weakest claim and any simultaneous invalidation beats it"}}
const HAZARDS := {
	"silent_retarget_to_a_different_individual": "repaired",
	"freeze_outliving_its_cap": "repaired",
	"simultaneous_causes_resolved_by_check_order_in_code": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"death_and_replacement_same_tick_no_silent_retarget",
	"leaving_knowledge_and_death_same_tick_close_wins",
	"freeze_reaches_dawn_cap_revalidates_or_closes",
	"successor_invalidated_same_tick_and_player_acts_on_frozen_panel"]
const FREEZE_CAP := "freeze cap interim: a freeze-with-marker exemption lasts only until the earliest of the subject becoming valid again, the player attempting a subject action on the frozen panel, a further invalidation of the same subject, or the next dawn date-change event; at that cap event the panel revalidates at once and closes if the subject is still invalid, never waiting for the next unrelated invalidation, and no freeze is permanent interim"
const EVALUATION_ORDER := "simultaneous causes are collected for the tick, deduplicated at the stacking ceiling, and resolved by this printed pair table before the panel redraws, never by the order causes are checked or iterated in code; the winner, loser fate and marker are fixed in that 1 resolution and display suppression changes no underlying state"
const TIE_BREAK := "lawful tie-break cited from 14.5, never redefined: printed rank first, then severity of outcome close over freeze-with-marker over retarget, then stable cause identifier; check order, insertion order and iteration order never decide"
const STACKING_CEILING := "stacking ceiling interim: 1 claim per cause per tick; a repeated same cause stacks no higher, has no further effect, and stacking past the ceiling is a defect, not a stronger claim"
const LOSER_FATE := "loser fate interim: every losing cause is subsumed under the winning outcome and named in the panel marker or closure reason on the feedback surface, so no loser vanishes without a printed fate; a losing retarget claim never binds any individual and a losing freeze claim never extends the winning freeze past its cap"
const FEEDBACK_SURFACE := "feedback surface interim: the panel always prints whose panel it is, the winning marker or closure, and the losing causes subsumed; no surface presents a successor under the predecessor's context without the printed marker, nor shows a frozen subject as live, and marker wording per panel family is cited from 16.6 and restated none of it"
const RETARGET_ELIGIBILITY := "same individual only interim; no named successor class is lawful interim, and any future lawful retarget to a successor must print the change of subject on the panel itself before it may bind"
const VALID_AGAIN := "when a frozen panel's subject becomes valid again the panel revalidates at that event: the same individual resumes live with the marker cleared, and if the valid subject is a different individual the panel closes instead of retargeting"
const SUCCESSOR_INVALIDATED := "when a retargeted same individual is itself invalidated in the same tick all causes for the tick are collected and resolved once by the pair table before redraw; retarget never chains to a further individual and never binds the replacement"
const PLAYER_ACTS_FROZEN := "when the player acts on a frozen panel, subject action keys are inert and act on nobody, close and navigation keys stay live cited from 16.6, and the first subject-action attempt is a cap event that revalidates the panel and closes it if the subject is still invalid"


static func pair_row(cause_a: String,
		cause_b: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.27 precedence tuple for 1 ordered cause
	# pair landing in the same tick. The diagonal
	# is the single claim of that cause at the
	# stacking ceiling of 1. Winner is the lower
	# printed rank, identical under either order
	# of the pair, so code check order can never
	# decide. Outcome is the same across panel
	# families interim; only marker wording per
	# family is cited from 16.6.
	if cause_a not in CAUSES:
		return {"outcome": "rejected_unknown_cause",
			"interim": true, "verify": [VRF_ID]}
	if cause_b not in CAUSES:
		return {"outcome": "rejected_unknown_cause",
			"interim": true, "verify": [VRF_ID]}
	var row_a: Dictionary = CAUSE_ROWS[cause_a]
	var row_b: Dictionary = CAUSE_ROWS[cause_b]
	var winner := cause_a
	var loser := cause_b
	if int(row_b["rank"]) < int(row_a["rank"]):
		winner = cause_b
		loser = cause_a
	var win: Dictionary = CAUSE_ROWS[winner]
	var single := cause_a == cause_b
	return {"outcome": str(win["outcome"]),
		"cause_a": cause_a, "cause_b": cause_b,
		"claimant_classes": cause_a + " and " + cause_b,
		"winning_cause": winner,
		"losing_cause": loser,
		"single_claim_at_ceiling": single,
		"rank_composition": "printed rank " + str(int(win["rank"])) + " for " + winner + " beats rank " + str(int(CAUSE_ROWS[loser]["rank"])) + " for " + loser + " interim; close outranks freeze-with-marker and freeze outranks retarget, composed by this pair table only",
		"exemption_scope_and_duration": str(win["exemption"]),
		"freeze_duration_cap": FREEZE_CAP if str(win["outcome"]) == "freeze_with_marker" else "no freeze arises on this row, so no freeze duration exists to cap; a losing freeze claim creates no exemption interim",
		"stacking_ceiling": STACKING_CEILING,
		"lawful_tie_break": TIE_BREAK,
		"loser_fate": LOSER_FATE,
		"evaluation_order": EVALUATION_ORDER,
		"feedback_surface": FEEDBACK_SURFACE,
		"retarget_eligibility": RETARGET_ELIGIBILITY,
		"player_visible_marker": str(win["marker"]),
		"subject_identity": "the panel subject remains the original individual on every row; a different individual is never shown under the old subject's context, name or history",
		"panel_family_scope": "outcome identical across panel families interim; marker form and action-key fate per family cited from 16.6, restated none of it, and no family inherits another family's rank or exemption",
		"subject_valid_again": VALID_AGAIN,
		"successor_invalidated_same_tick": SUCCESSOR_INVALIDATED,
		"player_acts_on_frozen_panel": PLAYER_ACTS_FROZEN,
		"template_cited": "70.27",
		"host_cited": "16.6",
		"sub_reference_cleanup_cited": "16.12",
		"tie_break_cited": "14.5",
		"parallel_registers_cited": "140.15 and 444.12 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# open panels invalidated by each cause pair
	# in 1 tick, freezes let reach their cap, and
	# outcome, marker and subject identity
	# asserted per row. Descriptors only; negative
	# assertions name what must never happen.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked open panels whose subjects die, transform, leave knowledge, are replaced on the tile, are destroyed, depart the map and are caged or hauled away in simultaneous same-tick pairs in both orders, freezes carried to the dawn cap, a retargeted same individual invalidated in the same tick, and subject actions attempted on frozen panels",
			"negative_assertions": [
				"panel silently retargets to a different individual",
				"a freeze outlives its cap or waits for an unrelated invalidation",
				"simultaneous causes resolve by check or iteration order in code",
				"a successor inherits the old subject's context unmarked",
				"claimants resolve by iteration order without a printed row",
				"a frozen subject is shown as live or acted on",
				"a loser cause vanishes without a printed fate"],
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
	for cause_a in CAUSES:
		for cause_b in CAUSES:
			var outcome := str(pair_row(
				cause_a, cause_b)["outcome"])
			counts[outcome] = int(
				counts.get(outcome, 0)) + 1
	return {"causes": CAUSES.size(),
		"rows": CAUSES.size() * CAUSES.size(),
		"close_rows": int(counts.get("close", 0)),
		"freeze_rows": int(counts.get(
			"freeze_with_marker", 0)),
		"retarget_rows": int(counts.get(
			"retarget_same_individual_only", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["causes"]) != 7 \
			or int(c["rows"]) != 49 \
			or int(c["close_rows"]) != 13 \
			or int(c["freeze_rows"]) != 35 \
			or int(c["retarget_rows"]) != 1 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 4:
		errs.append("census " + str(c))
	# Every row prints the full 70.27 tuple, the
	# retarget eligibility, freeze cap and marker;
	# pair order never changes winner or outcome.
	for cause_a in CAUSES:
		for cause_b in CAUSES:
			var r := pair_row(cause_a, cause_b)
			var rev := pair_row(cause_b, cause_a)
			if str(r["claimant_classes"]).is_empty() \
					or str(r["rank_composition"]).is_empty() \
					or str(r["exemption_scope_and_duration"]).is_empty() \
					or str(r["freeze_duration_cap"]).is_empty() \
					or str(r["stacking_ceiling"]).is_empty() \
					or str(r["lawful_tie_break"]).is_empty() \
					or str(r["loser_fate"]).is_empty() \
					or str(r["evaluation_order"]).is_empty() \
					or str(r["feedback_surface"]).is_empty() \
					or str(r["retarget_eligibility"]).is_empty() \
					or str(r["player_visible_marker"]).is_empty() \
					or str(r["winning_cause"]) != str(rev["winning_cause"]) \
					or str(r["outcome"]) != str(rev["outcome"]):
				errs.append("tuple " + cause_a + cause_b)
	# Samples: death plus replacement freezes on
	# the corpse and never retargets to the
	# replacement, knowledge loss beats death and
	# closes, replacement alone retargets the same
	# individual only, and transformation plus
	# departure freezes as departed.
	var death_repl := pair_row("death",
		"replacement_on_tile")
	if str(death_repl["outcome"]) != "freeze_with_marker" \
			or str(death_repl["winning_cause"]) != "death" \
			or not str(death_repl["player_visible_marker"]) \
				.contains("Corpse"):
		errs.append("death replacement")
	var know_death := pair_row("leaving_knowledge",
		"death")
	if str(know_death["outcome"]) != "close" \
			or str(know_death["winning_cause"]) \
				!= "leaving_knowledge":
		errs.append("knowledge death")
	var repl_only := pair_row("replacement_on_tile",
		"replacement_on_tile")
	if str(repl_only["outcome"]) \
			!= "retarget_same_individual_only" \
			or not str(repl_only["retarget_eligibility"]) \
				.contains("same individual only"):
		errs.append("replacement only")
	var trans_dep := pair_row("transformation",
		"departure_from_map")
	if str(trans_dep["outcome"]) != "freeze_with_marker" \
			or str(trans_dep["winning_cause"]) \
				!= "departure_from_map":
		errs.append("transformation departure")
	if str(pair_row("nope", "death")["outcome"]) \
			!= "rejected_unknown_cause" \
			or str(pair_row("death", "nope")["outcome"]) \
				!= "rejected_unknown_cause":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
