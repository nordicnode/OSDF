extends SceneTree
## Prompt 16.6 gate PARTIAL: panel subject invalidation
## while open, cross-panel table only. Interim rulings are
## candidate, project-chosen, non-classic behind the 1 open
## row VRF-16.6-panel-invalidation; corpse-as-subject leg
## pinned from capture 41, transition unevidenced.
## Neighbours 16, 16.1, 16.2, 16.3, 16.4, 16.5 preserved.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_subject_invalidation.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 10 families x 5 classes, 1 ruling each,
	# 31 reachable, 19 defensive, 0 retarget cells.
	var cells := 0
	for family in M.FAMILIES:
		for cls in M.CLASSES:
			cells += 1
			if M.ruling(family, cls) not in M.RULINGS:
				fails += 1
				lines.append("ruling " + family + "/" + cls)
	if cells != 50:
		fails += 1; lines.append("cells %d" % cells)
	var c: Dictionary = M.census()
	if int(c["reachable_cells"]) != 31 \
			or int(c["defensive_cells"]) != 19 \
			or int(c["freeze_cells"]) != 21 \
			or int(c["close_cells"]) != 29 \
			or int(c["retarget_cells"]) != 0:
		fails += 1; lines.append("census %s" % str(c))
	# Reachability spot checks: creature death/cage/knowledge
	# reach, building death and creature building-loss do not.
	if not M.reachable("view_creature_g", "subject_dies") \
			or M.reachable("building_panel", "subject_dies") \
			or M.reachable("view_creature_i",
				"item_consumed_destroyed_hauled") \
			or not M.reachable("item_panel",
				"building_deconstructed_destroyed") \
			or not M.reachable("look_panel",
				"item_consumed_destroyed_hauled"):
		fails += 1; lines.append("reachability")
	# Transitions: identity preserved, trigger stated, marker
	# shown, never live-actionable, never follows hauler.
	for family in M.FAMILIES:
		for cls in M.CLASSES:
			var t: Dictionary = M.transition(family, cls,
				"subject 7", 4242)
			if str(t["subject_identity"]) != "subject 7" \
					or int(t["trigger_tick"]) != 4242 \
					or str(t["trigger_moment"]).is_empty() \
					or bool(t["retargeted"]) \
					or bool(t["follows_hauler_or_cage"]) \
					or bool(t["presents_live_actionable"]) \
					or t["verify"] != [
						"VRF-16.6-panel-invalidation"] \
					or not bool(t["interim"]):
				fails += 1
				lines.append("transition " + family + "/" + cls)
			if M.reachable(family, cls) \
					and cls != "leaves_knowledge" \
					and str(t["marker_shown"]).is_empty():
				fails += 1
				lines.append("marker " + family + "/" + cls)
	# Knowledge loss closes all 10 families, no field leaks.
	for family in M.FAMILIES:
		var t: Dictionary = M.transition(family,
			"leaves_knowledge", "subject 7", 99)
		if str(t["ruling"]) != "close" \
				or str(t["state"]) \
					!= "no_longer_known_closed" \
				or not str(t["marker_shown"]).is_empty():
			fails += 1; lines.append("knowledge " + family)
	# Pinned corpse form exact; removed/destroyed distinct.
	if str(M.CORPSE_FORM["header_example"]) \
			!= "Human Maceman Corpse" \
			or str(M.CORPSE_FORM["g_body"]) != "empty" \
			or str(M.CORPSE_FORM["footer_1"]) \
				!= "g:Gen i:Inv p:Prf w:Wnd z:St" \
			or str(M.CORPSE_FORM["footer_2"]) \
				!= "ESC: Done f: Follow" \
			or bool(M.CORPSE_FORM["v_next_shown"]) \
			or bool(M.CORPSE_FORM["transition_evidenced"]):
		fails += 1; lines.append("corpse pin")
	if str(M.MARKERS["removed"]) != "<name> (removed)" \
			or str(M.MARKERS["destroyed"]) \
				!= "<name> (destroyed)" \
			or str(M.MARKERS["dead_corpse"]) \
				!= "<name> Corpse":
		fails += 1; lines.append("marker forms")
	# Field fate: agency blank, identity frozen, none updating.
	for state in ["dead_corpse", "removed", "destroyed"]:
		var fate: Dictionary = M.FIELD_FATE[state]
		if (fate["frozen"] as Array).is_empty() \
				or (fate["blank_or_unavailable"] as Array) \
					.is_empty() \
				or not (fate["updating"] as Array).is_empty():
			fails += 1; lines.append("field fate " + state)
	# Key fate: Escape live in all 5 states, unavailable keys
	# refuse with reason, queue nothing, hints live-only.
	for state in M.STATES:
		if not bool(M.press_key(state, "ESC")["accepted"]):
			fails += 1; lines.append("escape " + state)
		for key in M.UNAVAILABLE_KEYS[state]:
			var p: Dictionary = M.press_key(state, str(key))
			if bool(p["accepted"]) \
					or bool(p["order_queued"]) \
					or str(p["reason"]).is_empty():
				fails += 1
				lines.append("refusal " + state + "/" + str(key))
		for hint in M.hints(state):
			var hk := str(hint).split(":")[0]
			if hk not in M.LIVE_KEYS[state]:
				fails += 1; lines.append("hint " + state)
	if not bool(M.press_key("dead_corpse", "f")["accepted"]) \
			or bool(M.press_key("removed", "f")["accepted"]) \
			or bool(M.press_key("dead_corpse", "v")["accepted"]) \
			or bool(M.press_key("dead_corpse",
				"Enter")["accepted"]):
		fails += 1; lines.append("follow/next/enter fate")
	# Zoom cited 17.5, reports cited 13.9, hints cited 8.8.
	if not bool(M.zoom("dead_corpse")["available"]) \
			or str(M.zoom("dead_corpse")["presents"]) \
				!= "corpse tile" \
			or bool(M.zoom("removed")["available"]) \
			or bool(M.zoom("no_longer_known_closed")[
				"available"]):
		fails += 1; lines.append("zoom")
	var r: Dictionary = M.report_effect()
	if bool(r["generates_report"]) \
			or bool(r["suppresses_report"]) \
			or bool(r["duplicates_report"]) \
			or bool(r["panel_is_sole_death_record"]):
		fails += 1; lines.append("reports")
	# Cascade and reopen: corpse hauled becomes removed,
	# frozen leaving knowledge closes, reopen never revives.
	if M.cascade("dead_corpse", "caged_hauled_removed") \
			!= "removed" \
			or M.cascade("destroyed", "leaves_knowledge") \
				!= "no_longer_known_closed" \
			or bool(M.reopen("removed")[
				"presents_live_actionable"]) \
			or str(M.reopen("dead_corpse")["subject"]) \
				!= "corpse form" \
			or str(M.reopen("no_longer_known_closed")[
				"subject"]) != "no subject":
		fails += 1; lines.append("cascade/reopen")
	# Fixture legs: 6 legs, 6.14 descriptors, negative
	# assertions, cleanup, PARTIAL-until-staged-genuine.
	var legs: Array = M.fixture_legs()
	if legs.size() != 6:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array) \
					.is_empty():
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	# Persistence exact: transition survives duplicate.
	var t0: Dictionary = M.transition("view_creature_g",
		"subject_dies", "subject 7", 4242)
	if t0.duplicate(true) != t0:
		fails += 1; lines.append("persistence exact")
	# Negative controls: no classic transition claim, no rival
	# panel/chrome/report register, interim labelled.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_subject_invalidation.gd")
	for tok in ["classic transition", "hover_card",
			"click_to_inspect", "debug_panel",
			"silent_retarget"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen, non-classic"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 16.5, 16.4, 16.3, 16/16.2, 16.1.
	var n165 = load("res://scripts/view_unit_disclosure.gd")
	if not n165.validate().is_empty():
		fails += 1; lines.append("16.5 neighbour")
	var n164 = load("res://scripts/view_creature_subviews.gd")
	if not n164.validate().is_empty():
		fails += 1; lines.append("16.4 neighbour")
	var n163 = load("res://scripts/building_contents.gd")
	if not n163.validate().is_empty():
		fails += 1; lines.append("16.3 neighbour")
	var n162 = load("res://scripts/inspection_modes.gd")
	if not n162.validate().is_empty():
		fails += 1; lines.append("16/16.2 neighbour")
	var n161 = load("res://scripts/view_mode_actions.gd")
	if not n161.validate().is_empty():
		fails += 1; lines.append("16.1 neighbour")
	# Register: 1 VRF row once, owner 16.6 (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-16.6-panel-invalidation") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_6_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
