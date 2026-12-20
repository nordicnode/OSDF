extends SceneTree
## Prompt 12.47 gate. PASS PARTIAL naming
## VERIFY-32.1-threat-terminals while open.
const Owner = preload("res://scripts/threat_terminal_states.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["ambush_family_pause_recenter",
			"megabeast_arrival_box",
			"no_siege_announcement_class",
			"no_departed_announcement_class",
			"no_captured_announcement_class",
			"no_surrendered_announcement_class",
			"cage_binds_evidenced",
			"siege_header_word_evidenced"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["exit_fate_evidenced",
			"loot_fate_evidenced",
			"prisoner_retention_evidenced",
			"reentry_identity_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var rows: Array = Owner.census()
	if rows.size() != 7:
		fails.append("census 7 got %d" % rows.size())
	var fates := {}
	for r in rows:
		if not r["ok"]: fails.append("row ok")
		for f in ["trigger", "terminal_fate",
				"cleanup", "reentry",
				"observable"]:
			if String(r[f]).is_empty():
				fails.append("tuple " + f)
		if r["cleanup"].find("18.12") < 0:
			fails.append("cleanup 18.12 cited")
		if r["cleanup"].find("never dangling") < 0:
			fails.append("kill order cleared")
		fates[r["terminal_fate"]] = true
	if fates.size() < 5:
		fails.append("no global removal flag")
	# Check legs: one invader per exit state,
	# equipment, squad, kill order, hauling job.
	var refs := {"equipment": true, "squad": true,
		"leader": true, "kill_order": true,
		"hauling_job": true}
	for k in ["fled_off_map", "departed_unseen",
			"captured_caged", "killed_on_map",
			"killed_off_map"]:
		var t: Dictionary = Owner.terminal(k, refs)
		if not t["exited"]:
			fails.append("exited " + k)
		if t["list_row_live"]:
			fails.append("no live row " + k)
		if t["id_reused"]:
			fails.append("id never reused " + k)
		if String(t["kill_order"]).find(
				"cleared") < 0:
			fails.append("kill cleared " + k)
	for k in ["surrendered", "despawned_at_edge"]:
		var t: Dictionary = Owner.terminal(k, refs)
		if t["exited"]:
			fails.append("no-such-exit " + k)
		if Owner.row(k)["trigger"].find(
				"no-such-exit") < 0:
			fails.append("verdict printed " + k)
	if Owner.row("captured_caged")["reentry"].find(
			"same entity") < 0:
		fails.append("prisoner identity")
	if Owner.row("killed_on_map")["reentry"].find(
			"never re-enters") < 0:
		fails.append("dead never re-enters")
	if Owner.row("fled_off_map")["terminal_fate"].find(
			"loot carried out") < 0:
		fails.append("loot fate printed")
	for h in ["departed_loot_leaves_economy",
			"prisoners_retained_indefinitely",
			"kill_orders_dangle_on_departed"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus")["ok"]:
		fails.append("unknown key")
	if Owner.terminal("bogus", refs)["ok"]:
		fails.append("unknown terminal")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_47_gate PASS PARTIAL census 7 VERIFY-32.1-threat-terminals")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
