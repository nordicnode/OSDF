class_name ObservableIntent
extends RefCounted

## Prompt 16.11 sole owner: observable intent fields
## and their precision on unit panels -- current
## action, decision owner, target, blocker and
## blocked-next intent, per unit class.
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
## (profile_identity_continuity.gd), Prompt 16.9
## ThoughtPanelProvenance
## (thought_panel_provenance.gd) and Prompt 16.10
## BuildingMaterialPartitions
## (building_material_partitions.gd), whose owners stay
## untouched and are re-validated preserved in the
## gate; no earlier observable-intent owner existed
## (IntentTieBreaking in intent_tie_breaking.gd rules
## tie-breaking between intents, not panel fields).
## Cited never restated: panel ignorance rules 16.5,
## thought provenance and alias interaction 16.9,
## list-indicator precedence 17.10 (must agree with
## these fields, never invent a second intent model),
## timing/cadence/tie-breaking/deferral/order
## acceptance 14.29-14.33, agency register and
## preemption 140.12 and 88.8, arbitration matrix
## 177.12, ladder and register 218.47 and 284.33,
## cadence register 286.14, intent record and ladder
## 379.5 and 373.8, waiting state 18.11, fixture
## contract 6.14.
## PARTIAL naming the 1 open row
## VERIFY-31.9-observable-intent (owner Prompt 16.11,
## type EVIDENCE, deadline before consumers rely on
## this insert): classic unit-panel intent wording
## and precision are unpinned, no quoted genuine
## 0.47.05 pin per row yet, every interim field,
## precision and string below is candidate, interim,
## project-chosen and non-classic, and while the row
## is open this prompt and its consumers report
## PARTIAL naming it, never pass. No interim string
## is presented as classic wording. Owner not yet
## wired into any live unit panel.

const PROMPT_OWNER := "16.11"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-31.9-observable-intent"
const VRF_IDS: Array[String] = [VRF_ID]
const UNIT_CLASSES: Array[String] = [
	"citizen", "resident_visitor",
	"invader_or_hostile", "animal"]
const FIELDS: Array[String] = [
	"current_action", "decision_owner", "target",
	"blocker", "blocked_next"]
# Decision-owner distinction, interim: citizen intent
# with no owner distinction is forbidden. These 6
# owners match the stacks that produced the intent.
const DECISION_OWNERS: Array[String] = [
	"player_order", "need", "mood", "military_order",
	"threat_response", "autonomous_choice"]
# Intent-field table by unit class, interim. Each
# field cell is shown, shown in reduced form, or
# hidden, with precision exact, banded or qualitative,
# or hidden. Hiding follows the ignorance rules
# cited from 16.5; alias interaction cites 16.9.
# Citizen: every field exact, blocker names the exact
# missing material, blocked-next names the exact next
# job. Resident visitor: current action exact, the
# rest reduced -- owner qualitative, target category,
# blocker category only, blocked-next job class only.
# Invader or hostile: only what is observable --
# current action exact, target reduced to the visible
# target category; decision owner, blocker and
# blocked-next hidden, so orders never leak. Animal:
# current action exact, owner qualitative (need,
# threat response or autonomous choice), target and
# blocker reduced to category, blocked-next reduced
# to its class. No field is silently absent for a
# class: every cell below is ruled.
const FIELD_ROWS := {
	"citizen": {
		"current_action": ["shown", "exact"],
		"decision_owner": ["shown", "exact"],
		"target": ["shown", "exact"],
		"blocker": ["shown", "exact"],
		"blocked_next": ["shown", "exact"],
		"ignorance_cited": "16.5",
		"alias_cited": "16.9"},
	"resident_visitor": {
		"current_action": ["shown", "exact"],
		"decision_owner": ["reduced", "qualitative"],
		"target": ["reduced", "banded"],
		"blocker": ["reduced", "banded"],
		"blocked_next": ["reduced", "banded"],
		"ignorance_cited": "16.5",
		"alias_cited": "16.9"},
	"invader_or_hostile": {
		"current_action": ["shown", "exact"],
		"decision_owner": ["hidden", "hidden"],
		"target": ["reduced", "banded"],
		"blocker": ["hidden", "hidden"],
		"blocked_next": ["hidden", "hidden"],
		"ignorance_cited": "16.5",
		"alias_cited": "16.9"},
	"animal": {
		"current_action": ["shown", "exact"],
		"decision_owner": ["reduced", "qualitative"],
		"target": ["reduced", "banded"],
		"blocker": ["reduced", "banded"],
		"blocked_next": ["reduced", "banded"],
		"ignorance_cited": "16.5",
		"alias_cited": "16.9"},
}
# Blocked-next semantics, interim, 1 definition used
# by every consumer: the fallback intent already
# chosen by its owning stack, read from the decision
# record cited at 379.5 -- never the current action
# repeated, never a guess computed by the panel.
# Recomputed at the unit's next decision point,
# cadence cited from 14.30. When no fallback exists
# the panel prints an explicit none, idle, or a
# waiting state under 18.11, never a blank.
const BLOCKED_NEXT := {
	"definition": "fallback_already_chosen_by_owning_stack",
	"source": "decision_record_citing_379.5",
	"panel_computes": false,
	"recomputed": "at_next_decision_point_citing_14.30",
	"no_fallback_forms": ["none", "idle",
		"waiting_citing_18.11"],
	"blank_allowed": false,
	"current_action_repeat_allowed": false}
# Update cadence and staleness, interim: intent is
# updated at the decision phase owned by 14.29 and
# the panel re-reads the decision record on open.
# The permitted lag is 0 completed decision phases:
# a panel still showing a job the unit abandoned to
# flee is a defect, not candidate behaviour. Opening
# the panel never triggers a re-decision; observation
# does not change the simulation.
const CADENCE := {
	"updated": "at_decision_phase_citing_14.29",
	"panel_open": "re_reads_decision_record",
	"max_lag_decision_phases": 0,
	"panel_open_triggers_redecision": false}
# Refusal, deferral and non-receipt, interim: the 3
# states players confuse display as 3 distinct field
# combinations, each citing the stack or acceptance
# row that produced it. No conflation is printed as
# a limitation because none is needed: the
# order_state field distinguishes all 3.
const ORDER_STATES := {
	"refused": {
		"order_state": "refused",
		"decision_owner": "owning_stack_that_refused",
		"current_action": "prior_intent_continues",
		"blocker": "refusal_reason",
		"blocked_next": "fallback_from_decision_record",
		"cited": "owning_stack"},
	"deferred": {
		"order_state": "deferred",
		"decision_owner": "player_order",
		"current_action": "prior_intent_continues",
		"blocker": "deferred_to_later_decision_point",
		"blocked_next": "the_deferred_order",
		"cited": "14.29_14.30"},
	"not_received": {
		"order_state": "not_yet_binding",
		"decision_owner": "not_player_order",
		"current_action": "prior_intent_continues",
		"blocker": "none",
		"blocked_next": "not_the_unreceived_order",
		"cited": "14.33"},
}
const FIXTURE_LEGS: Array[String] = [
	"citizen_player_order_blocked",
	"citizen_need_blocked",
	"citizen_mood_blocked",
	"citizen_military_order_blocked",
	"citizen_autonomous_blocked",
	"resident_visitor_blocked",
	"invader_or_hostile_blocked",
	"animal_blocked"]


static func render_panel(unit: Dictionary) -> Dictionary:
	# Prompt 6.14 assertable surface: render the intent
	# fields for 1 unit from its decision record,
	# applying the field table. A hidden unit shows no
	# intent field at all (16.5 cited); an aliased
	# identity shows intent under the alias only, with
	# decision owner and blocked-next hidden so the
	# true intent never leaks (16.9 cited). Reduced
	# fields print the record's reduced form, never
	# the exact value. Blocked-next is read from the
	# record, never computed here; a record with no
	# fallback prints the explicit none form, and a
	# blocked-next repeating the current action is
	# rejected as a defect. Stale intent beyond the
	# 0-phase bound is rejected, never shown as current.
	var unit_class := str(unit.get("unit_class", ""))
	if unit_class not in UNIT_CLASSES:
		return {"outcome": "rejected_unknown_unit_class",
			"interim": true, "verify": [VRF_ID]}
	if bool(unit.get("hidden", false)):
		return {"unit_class": unit_class,
			"outcome": "hidden_no_intent_fields",
			"fields": {},
			"ignorance_cited": "16.5",
			"interim": true, "verify": [VRF_ID]}
	if int(unit.get("stale_decision_phases", 0)) > \
			int(CADENCE["max_lag_decision_phases"]):
		return {"unit_class": unit_class,
			"outcome": "rejected_stale_intent",
			"fields": {},
			"cadence_cited": "14.29",
			"interim": true, "verify": [VRF_ID]}
	var record: Dictionary = unit.get("decision_record", {})
	if str(record.get("source", "")) != "decision_record":
		return {"unit_class": unit_class,
			"outcome": "rejected_no_decision_record",
			"fields": {},
			"intent_record_cited": "379.5",
			"interim": true, "verify": [VRF_ID]}
	var blocked_next := str(record.get("blocked_next", ""))
	if blocked_next == str(record.get("current_action", "")) \
			and not blocked_next.is_empty():
		return {"unit_class": unit_class,
			"outcome": "rejected_blocked_next_repeats_current",
			"fields": {},
			"interim": true, "verify": [VRF_ID]}
	var aliased := bool(unit.get("aliased", false))
	var fields := {}
	for field in FIELDS:
		var cell: Array = FIELD_ROWS[unit_class][field]
		var visibility := str(cell[0])
		var precision := str(cell[1])
		if aliased and field in ["decision_owner",
				"blocked_next"]:
			visibility = "hidden"
			precision = "hidden"
		if visibility == "hidden":
			continue
		var value := ""
		if visibility == "shown":
			value = str(record.get(field, ""))
		else:
			value = str(record.get(field + "_reduced", ""))
		if field == "blocked_next" and value.is_empty():
			value = "none"
		if field == "blocker" and value.is_empty():
			value = "none"
		fields[field] = {"value": value,
			"visibility": visibility,
			"precision": precision}
	var order_state := str(unit.get("order_state", ""))
	return {"unit_class": unit_class,
		"outcome": "rendered",
		"fields": fields,
		"order_state": order_state,
		"order_state_cited": str(ORDER_STATES[order_state][
			"cited"]) if ORDER_STATES.has(order_state)
			else "",
		"panel_open_triggers_redecision": false,
		"ignorance_cited": "16.5", "alias_cited": "16.9",
		"list_indicator_cited": "17.10",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check: 1 seeded
	# unit per decision-owner class (player order,
	# need, mood, military, autonomous) plus a visitor,
	# a hostile and an animal, each also staged blocked.
	# Descriptors only; negative assertions name what
	# must not leak.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"staged_blocked": true,
			"negative_assertions": [
				"hidden unit orders revealed",
				"aliased identity true intent revealed",
				"citizen intent with no decision owner",
				"blocked-next computed by the panel",
				"blocked-next blank or repeating current",
				"stale intent presented as current",
				"panel open triggering a re-decision",
				"second intent model in a list or screen"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, " \
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var shown := 0
	var reduced := 0
	var hidden := 0
	for unit_class in UNIT_CLASSES:
		for field in FIELDS:
			var visibility := str(
				FIELD_ROWS[unit_class][field][0])
			if visibility == "shown":
				shown += 1
			elif visibility == "reduced":
				reduced += 1
			else:
				hidden += 1
	return {"unit_classes": UNIT_CLASSES.size(),
		"fields": FIELDS.size(),
		"cells": UNIT_CLASSES.size() * FIELDS.size(),
		"shown_cells": shown, "reduced_cells": reduced,
		"hidden_cells": hidden,
		"decision_owners": DECISION_OWNERS.size(),
		"order_states": ORDER_STATES.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func _sample_unit(unit_class: String,
		owner: String) -> Dictionary:
	return {"unit_class": unit_class,
		"decision_record": {
			"source": "decision_record",
			"current_action": "haul granite block",
			"current_action_reduced": "hauling",
			"decision_owner": owner,
			"decision_owner_reduced": "own choice",
			"target": "granite block 42",
			"target_reduced": "a block",
			"blocker": "no path to granite block 42",
			"blocker_reduced": "blocked",
			"blocked_next": "drink from well",
			"blocked_next_reduced": "a need"}}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["unit_classes"]) != 4 \
			or int(c["fields"]) != 5 \
			or int(c["cells"]) != 20 \
			or int(c["shown_cells"]) != 8 \
			or int(c["reduced_cells"]) != 9 \
			or int(c["hidden_cells"]) != 3 \
			or int(c["decision_owners"]) != 6 \
			or int(c["order_states"]) != 3:
		errs.append("census " + str(c))
	# Every cell ruled, visibility and precision in
	# agreement: shown is exact, reduced is banded or
	# qualitative, hidden is hidden.
	for unit_class in UNIT_CLASSES:
		for field in FIELDS:
			var cell: Array = FIELD_ROWS[unit_class][field]
			var visibility := str(cell[0])
			var precision := str(cell[1])
			if visibility == "shown" \
					and precision != "exact":
				errs.append("cell " + unit_class + field)
			if visibility == "reduced" and precision \
					not in ["banded", "qualitative"]:
				errs.append("cell " + unit_class + field)
			if visibility == "hidden" \
					and precision != "hidden":
				errs.append("cell " + unit_class + field)
	# Citizen: all 5 fields shown exact, and every one
	# of the 6 decision owners renders distinctly.
	for owner in DECISION_OWNERS:
		var panel := render_panel(_sample_unit(
			"citizen", owner))
		if str(panel["outcome"]) != "rendered" \
				or panel["fields"].size() != 5 \
				or str(panel["fields"]["decision_owner"][
					"value"]) != owner \
				or str(panel["fields"]["blocker"][
					"value"]) != \
					"no path to granite block 42" \
				or str(panel["fields"]["blocked_next"][
					"value"]) != "drink from well":
			errs.append("citizen owner " + owner)
	# Non-citizens: reduced fields print the reduced
	# form only, hidden fields are absent entirely.
	var visitor := render_panel(_sample_unit(
		"resident_visitor", "autonomous_choice"))
	if str(visitor["fields"]["blocker"]["value"]) != \
			"blocked" \
			or str(visitor["fields"]["blocked_next"][
				"value"]) != "a need" \
			or str(visitor["fields"]["target"][
				"value"]) != "a block":
		errs.append("visitor precision")
	var hostile := render_panel(_sample_unit(
		"invader_or_hostile", "military_order"))
	if hostile["fields"].has("decision_owner") \
			or hostile["fields"].has("blocker") \
			or hostile["fields"].has("blocked_next") \
			or hostile["fields"].size() != 2:
		errs.append("hostile leak")
	var animal := render_panel(_sample_unit(
		"animal", "need"))
	if animal["fields"].size() != 5 \
			or str(animal["fields"]["decision_owner"][
				"precision"]) != "qualitative":
		errs.append("animal fields")
	# Hidden unit: no intent field at all. Aliased:
	# owner and blocked-next suppressed, rest under
	# the alias only.
	var hidden_unit := _sample_unit("citizen",
		"player_order")
	hidden_unit["hidden"] = true
	if not render_panel(hidden_unit)["fields"].is_empty():
		errs.append("hidden leak")
	var aliased_unit := _sample_unit("citizen",
		"player_order")
	aliased_unit["aliased"] = true
	var aliased := render_panel(aliased_unit)
	if aliased["fields"].has("decision_owner") \
			or aliased["fields"].has("blocked_next") \
			or aliased["fields"].size() != 3:
		errs.append("alias leak")
	# Blocked-next: explicit none when no fallback,
	# never blank, never the current action repeated,
	# never panel-computed (no decision record rejects).
	var no_fallback := _sample_unit("citizen", "need")
	no_fallback["decision_record"]["blocked_next"] = ""
	no_fallback["decision_record"][
		"blocked_next_reduced"] = ""
	if str(render_panel(no_fallback)["fields"][
			"blocked_next"]["value"]) != "none":
		errs.append("blocked-next none")
	var repeat := _sample_unit("citizen", "need")
	repeat["decision_record"]["blocked_next"] = \
		"haul granite block"
	if str(render_panel(repeat)["outcome"]) != \
			"rejected_blocked_next_repeats_current":
		errs.append("blocked-next repeat")
	var panel_guess := _sample_unit("citizen", "need")
	panel_guess["decision_record"]["source"] = "panel"
	if str(render_panel(panel_guess)["outcome"]) != \
			"rejected_no_decision_record":
		errs.append("panel computed")
	# Staleness: 1 phase of lag rejects; panel open
	# never triggers a re-decision.
	var stale := _sample_unit("citizen", "need")
	stale["stale_decision_phases"] = 1
	if str(render_panel(stale)["outcome"]) != \
			"rejected_stale_intent":
		errs.append("stale intent")
	if bool(CADENCE["panel_open_triggers_redecision"]) \
			or int(CADENCE["max_lag_decision_phases"]) != 0:
		errs.append("cadence")
	# Refusal, deferral and non-receipt: 3 distinct
	# field combinations, each cited.
	var combos := {}
	for state in ORDER_STATES:
		var row: Dictionary = ORDER_STATES[state]
		var combo := str(row["order_state"]) + "|" \
			+ str(row["decision_owner"]) + "|" \
			+ str(row["blocker"]) + "|" \
			+ str(row["blocked_next"])
		if combos.has(combo) \
				or str(row["cited"]).is_empty():
			errs.append("order state " + state)
		combos[combo] = state
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
