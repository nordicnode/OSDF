extends SceneTree
## Prompt 16.11 gate PARTIAL: observable intent,
## current action, decision owner and blocked-next on
## unit panels, intent-field table only. Interim
## rulings are candidate, project-chosen, non-classic
## behind the 1 open row
## VERIFY-31.9-observable-intent; citizen intent
## always names its decision owner, hidden and
## aliased intent never leaks, blocked-next is read
## from the decision record never computed by the
## panel. Neighbours 16, 16.1, 16.2, 16.3, 16.4,
## 16.5, 16.6, 16.7, 16.8, 16.9, 16.10 kept.
func _sample(unit_class: String, owner: String) -> Dictionary:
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

func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/observable_intent.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 4 unit classes, 5 fields, 20
	# cells (8 shown, 9 reduced, 3 hidden), 6 decision
	# owners, 3 order states, 8 fixture legs.
	var c: Dictionary = M.census()
	if int(c["unit_classes"]) != 4 \
			or int(c["fields"]) != 5 \
			or int(c["cells"]) != 20 \
			or int(c["shown_cells"]) != 8 \
			or int(c["reduced_cells"]) != 9 \
			or int(c["hidden_cells"]) != 3 \
			or int(c["decision_owners"]) != 6 \
			or int(c["order_states"]) != 3 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for unit_class in M.UNIT_CLASSES:
		for field in M.FIELDS:
			var cell: Array = M.FIELD_ROWS[unit_class][field]
			if str(cell[0]) not in ["shown", "reduced",
					"hidden"] \
					or str(cell[1]) not in ["exact",
						"banded", "qualitative",
						"hidden"]:
				fails += 1
				lines.append("cell " + unit_class + field)
		if str(M.FIELD_ROWS[unit_class]["ignorance_cited"]) \
				!= "16.5" \
				or str(M.FIELD_ROWS[unit_class][
					"alias_cited"]) != "16.9":
			fails += 1; lines.append("cites " + unit_class)
	# The spec Check in table form: 1 seeded citizen
	# per decision-owner class, each staged blocked;
	# all 5 fields exact, owner distinct per stack.
	for owner in ["player_order", "need", "mood",
			"military_order", "autonomous_choice",
			"threat_response"]:
		var panel: Dictionary = M.render_panel(
			_sample("citizen", owner))
		if str(panel["outcome"]) != "rendered" \
				or panel["fields"].size() != 5 \
				or str(panel["fields"]["decision_owner"][
					"value"]) != owner \
				or str(panel["fields"]["decision_owner"][
					"precision"]) != "exact" \
				or str(panel["fields"]["blocker"][
					"value"]) != \
					"no path to granite block 42" \
				or str(panel["fields"]["blocked_next"][
					"value"]) != "drink from well" \
				or panel["verify"] != [
					"VERIFY-31.9-observable-intent"] \
				or not bool(panel["interim"]):
			fails += 1; lines.append("citizen " + owner)
	# Visitor, hostile and animal, each staged blocked:
	# reduced forms only where reduced, hostile owner,
	# blocker and blocked-next absent entirely.
	var visitor: Dictionary = M.render_panel(
		_sample("resident_visitor", "autonomous_choice"))
	if visitor["fields"].size() != 5 \
			or str(visitor["fields"]["blocker"]["value"]) \
				!= "blocked" \
			or str(visitor["fields"]["blocked_next"][
				"value"]) != "a need" \
			or str(visitor["fields"]["decision_owner"][
				"precision"]) != "qualitative":
		fails += 1; lines.append("visitor precision")
	var hostile: Dictionary = M.render_panel(
		_sample("invader_or_hostile", "military_order"))
	if hostile["fields"].size() != 2 \
			or hostile["fields"].has("decision_owner") \
			or hostile["fields"].has("blocker") \
			or hostile["fields"].has("blocked_next"):
		fails += 1; lines.append("hostile leak")
	var animal: Dictionary = M.render_panel(
		_sample("animal", "need"))
	if animal["fields"].size() != 5 \
			or str(animal["fields"]["target"]["value"]) \
				!= "a block":
		fails += 1; lines.append("animal fields")
	# Nothing hidden leaks: hidden unit shows no field,
	# aliased identity hides owner and blocked-next.
	var hidden_unit := _sample("citizen", "player_order")
	hidden_unit["hidden"] = true
	if not M.render_panel(hidden_unit)["fields"].is_empty():
		fails += 1; lines.append("hidden leak")
	var aliased_unit := _sample("citizen", "player_order")
	aliased_unit["aliased"] = true
	var aliased: Dictionary = M.render_panel(aliased_unit)
	if aliased["fields"].size() != 3 \
			or aliased["fields"].has("decision_owner") \
			or aliased["fields"].has("blocked_next"):
		fails += 1; lines.append("alias leak")
	# Blocked-next semantics: 1 definition, read from
	# the decision record citing 379.5, recomputed at
	# the next decision point citing 14.30, explicit
	# none with no fallback, never blank, never the
	# current action repeated, never panel-computed.
	if str(M.BLOCKED_NEXT["definition"]) != \
			"fallback_already_chosen_by_owning_stack" \
			or bool(M.BLOCKED_NEXT["panel_computes"]) \
			or bool(M.BLOCKED_NEXT["blank_allowed"]) \
			or bool(M.BLOCKED_NEXT[
				"current_action_repeat_allowed"]):
		fails += 1; lines.append("blocked-next definition")
	var no_fallback := _sample("citizen", "need")
	no_fallback["decision_record"]["blocked_next"] = ""
	no_fallback["decision_record"]["blocked_next_reduced"] = ""
	if str(M.render_panel(no_fallback)["fields"][
			"blocked_next"]["value"]) != "none":
		fails += 1; lines.append("blocked-next none")
	var repeat := _sample("citizen", "need")
	repeat["decision_record"]["blocked_next"] = \
		"haul granite block"
	if str(M.render_panel(repeat)["outcome"]) != \
			"rejected_blocked_next_repeats_current":
		fails += 1; lines.append("blocked-next repeat")
	var guess := _sample("citizen", "need")
	guess["decision_record"]["source"] = "panel"
	if str(M.render_panel(guess)["outcome"]) != \
			"rejected_no_decision_record":
		fails += 1; lines.append("panel computed")
	# Cadence and staleness: updated at the decision
	# phase citing 14.29, 0 phases of lag permitted,
	# panel open re-reads and never re-decides.
	if int(M.CADENCE["max_lag_decision_phases"]) != 0 \
			or bool(M.CADENCE[
				"panel_open_triggers_redecision"]):
		fails += 1; lines.append("cadence")
	var stale := _sample("citizen", "need")
	stale["stale_decision_phases"] = 1
	if str(M.render_panel(stale)["outcome"]) != \
			"rejected_stale_intent":
		fails += 1; lines.append("stale intent")
	# Refusal, deferral and non-receipt display as 3
	# distinct combinations, each cited.
	var combos := {}
	for state in ["refused", "deferred", "not_received"]:
		var row: Dictionary = M.ORDER_STATES[state]
		var combo := str(row["order_state"]) + "|" \
			+ str(row["decision_owner"]) + "|" \
			+ str(row["blocker"]) + "|" \
			+ str(row["blocked_next"])
		if combos.has(combo) or str(row["cited"]).is_empty():
			fails += 1; lines.append("order state " + state)
		combos[combo] = state
	if combos.size() != 3:
		fails += 1; lines.append("order state count")
	# Fixture legs: 8 legs, 6.14 descriptors, negative
	# assertions, cleanup, PARTIAL-until-staged-genuine.
	var legs: Array = M.fixture_legs()
	if legs.size() != 8:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or not bool(leg["staged_blocked"]) \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array) \
					.is_empty():
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	# Negative controls: no classic wording claim, no
	# second intent model, interim labelled.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/observable_intent.gd")
	for tok in ["classic wording is", "second_intent_model",
			"debug_panel"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 16.10 down to 16/16.1.
	var neighbours := {
		"16.10": "res://scripts/building_material_partitions.gd",
		"16.9": "res://scripts/thought_panel_provenance.gd",
		"16.8": "res://scripts/profile_identity_continuity.gd",
		"16.7": "res://scripts/panel_fact_provenance.gd",
		"16.6": "res://scripts/panel_subject_invalidation.gd",
		"16.5": "res://scripts/view_unit_disclosure.gd",
		"16.4": "res://scripts/view_creature_subviews.gd",
		"16.3": "res://scripts/building_contents.gd",
		"16/16.2": "res://scripts/inspection_modes.gd",
		"16.1": "res://scripts/view_mode_actions.gd"}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	# Register: 1 VERIFY row once, owner 16.11 (never
	# published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-31.9-observable-intent") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_11_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
