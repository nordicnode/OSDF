extends SceneTree
## Prompt 12.64 gate. PASS PARTIAL naming
## VERIFY-43.18-12-64-absence, 70.38.
const Owner = preload("res://scripts/threat_announcement_absence.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"ambush_family_token",
			"megabeast_arrival_token",
			"night_attack_tokens",
			"undead_attack_token",
			"alert_binds_evidenced",
			"burrow_binds_evidenced",
			"civilian_alert_player_set",
			"inactive_absence_wording",
			"siege_header_word"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["siege_announcement_class_evidenced",
			"absence_class_evidenced",
			"empty_queue_class_evidenced",
			"negation_wording_evidenced",
			"siege_header_clearing_evidenced",
			"empty_log_form_evidenced",
			"witnessless_alert_fate_evidenced",
			"absence_persistence_evidenced",
			"alert_auto_clear_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 20 or c["reachable"] != 11 \
			or c["impossible"] != 9 \
			or c["hazards"] != 4:
		fails.append("census 20/11/9/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			for fld in ["absence_form",
					"empty_behaviour",
					"no_target_forms",
					"missing_reference",
					"behaviour",
					"empty_text_count",
					"negation_wording",
					"persistence", "alert_fate",
					"announcement", "auto_clear"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.38") < 0:
				fails.append("template cited")
			if r["impossible"] and r["absence_form"].find(
					"impossible combination") < 0:
				fails.append("impossible printed " + s + f)
	# Check legs: zero, empty, witnessless
	# beside withheld; negative controls.
	for pair in [["threat_state", "none_active"],
			["threat_state", "zero_remaining"],
			["force_roster", "zero_remaining"],
			["announcement_log", "empty_queue"],
			["alert_condition", "no_witness_target"],
			["threat_state", "unknown_withheld"]]:
		var e: Dictionary = Owner.evaluate(pair[0], pair[1])
		if not e["ok"] or e["siege_header"] \
				or not e["civilian_alert_unchanged"] \
				or e["civilian_alert_auto_clears"] \
				or e["renders_safety"] \
				or e["stale_replay"] \
				or e["invented_witness"] \
				or e["all_clear_announced"]:
			fails.append("evaluate " + pair[0] + pair[1])
	var unk: Dictionary = Owner.evaluate(
		"threat_state", "unknown_withheld")
	if unk["claims_none"] or unk["known_empty"] \
			or not unk["unknown"]:
		fails.append("unknown not none")
	var zero: Dictionary = Owner.evaluate(
		"threat_state", "zero_remaining")
	if not zero["known_empty"] or zero["unknown"]:
		fails.append("zero known-empty distinct")
	if Owner.row("threat_state", "zero_remaining")[
			"auto_clear"].find("civilian alert never") < 0:
		fails.append("alert never auto-clears words")
	if Owner.row("alert_condition", "none_active")[
			"empty_text_count"].find(
			"Inactive: no squads") < 0:
		fails.append("evidenced wording")
	if Owner.row("announcement_log", "empty_queue")[
			"empty_text_count"].find("no-evidence") < 0:
		fails.append("empty log no-evidence")
	for h in ["zero_force_retains_siege",
			"empty_queue_stale",
			"unknown_renders_none",
			"witnessless_alert_invents_witness"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "none_active")["ok"]:
		fails.append("unknown surface")
	if Owner.row("threat_state", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate("announcement_log",
			"zero_remaining")["ok"]:
		fails.append("impossible evaluate refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_64_gate PASS PARTIAL census 20 VERIFY-43.18-12-64-absence")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
