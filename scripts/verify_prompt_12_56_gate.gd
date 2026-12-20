extends SceneTree
## Prompt 12.56 gate. PASS PARTIAL naming
## VERIFY-35.1-precedence.
const Owner = preload("res://scripts/announcement_precedence.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["tokens_339", "box_tokens_26",
			"dd_without_box_207",
			"box_pauses_header",
			"dd_bottom_header",
			"dig_cancel_pause_recenter",
			"ambush_hero_box",
			"strange_mood_pause_recenter",
			"made_artifact_box",
			"megabeast_arrival_box",
			"berserk_pause_recenter",
			"cancel_job_plain_dd",
			"citizen_death_plain_dd"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["siege_token",
			"rank_table_evidenced",
			"exemption_evidenced",
			"alert_letter_evidenced",
			"ticker_evidenced",
			"loser_fate_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 25 or c["hazards"] != 3:
		fails.append("census 25/3")
	if c["impossible"] != 10:
		fails.append("impossible 10")
	var ranks := {}
	for claimant_class in Owner.CLASSES:
		for transition in Owner.TRANSITIONS:
			var r: Dictionary = Owner.row(
				claimant_class, transition)
			if not r["ok"]:
				fails.append("row ok " + claimant_class
					+ " " + transition)
				continue
			for f in ["claimant_classes",
					"rank_composition",
					"exemption_scope_duration",
					"stacking_ceiling",
					"lawful_tie_break",
					"loser_fate",
					"evaluation_order",
					"feedback_surface",
					"transition_rule"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			ranks[r["rank_composition"]] = true
			if r["template"].find("70.27") < 0:
				fails.append("template cited")
			if r["lawful_tie_break"].find(
					"severity, then age, then stable identifier") < 0:
				fails.append("tie order")
			if r["loser_fate"].find("log-only") < 0 \
					or r["loser_fate"].find(
					"dropped-with-count") < 0:
				fails.append("loser fates")
			if r["feedback_surface"].find(
					"alert letter absent") < 0:
				fails.append("letter absent")
			if r["impossible"] and \
					r["rank_composition"].find(
					"absent claimant class") < 0:
				fails.append("absent printed " + r["key"])
			var res: Dictionary = Owner.resolve(
				claimant_class, transition)
			if res["routine_displaces_exempt"] \
					or res["loser_vanishes"] \
					or res["insertion_order_decides"] \
					or res["private_letter_ordering"] \
					or res["display_suppression_changes_state"]:
				fails.append("hazard fired " + r["key"])
	if ranks.size() != 5:
		fails.append("no inherited rank")
	# Check legs: one line of every class in
	# shuffled orders, acknowledge and expire
	# mid-flood, identical survivors.
	var box: Dictionary = Owner.row(
		"box_modal", "same_tick_flood")
	if box["rank_composition"].find(
			"does not compete for bottom lines") < 0:
		fails.append("box exempt")
	var ack: Dictionary = Owner.row(
		"pause_recenter_dd", "acknowledge")
	if ack["transition_rule"].find(
			"acknowledgement event itself") < 0:
		fails.append("ack ends exemption")
	var exp: Dictionary = Owner.row(
		"pause_recenter_dd", "expire")
	if exp["transition_rule"].find(
			"before ranking new arrivals") < 0:
		fails.append("expiry order")
	var plain: Dictionary = Owner.row(
		"plain_dd", "displace")
	if plain["rank_composition"].find(
			"never displaces an exempt class") < 0:
		fails.append("routine never displaces")
	var siege: Dictionary = Owner.row(
		"siege_line", "same_tick_flood")
	if not siege["impossible"]:
		fails.append("siege absent class")
	var nodd: Dictionary = Owner.row(
		"no_dd_token", "displace")
	if not nodd["impossible"]:
		fails.append("no-dd absent class")
	for h in ["routine_buries_modal_safety",
			"exempt_deletes_loser_log",
			"insertion_order_survivors"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "displace")["ok"]:
		fails.append("unknown class")
	if Owner.row("plain_dd", "bogus")["ok"]:
		fails.append("unknown transition")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_56_gate PASS PARTIAL census 25 VERIFY-35.1-precedence")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
