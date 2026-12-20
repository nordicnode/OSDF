extends SceneTree
## Prompt 12.48 gate. PASS PARTIAL naming
## VERIFY-32.2-mood-exit while open.
const Owner = preload("res://scripts/mood_exit_cleanup.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["strange_mood_pause_recenter",
			"made_artifact_box",
			"named_artifact_box",
			"mood_building_claimed_pause_recenter",
			"artifact_begun_pause_recenter",
			"berserk_citizen_pause_recenter",
			"citizen_snatched_display",
			"building_destroyed_display",
			"no_mood_failure_token"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["claim_release_evidenced",
			"gathered_item_fate_evidenced",
			"terminal_state_evidenced",
			"terminal_expiry_evidenced",
			"snatch_reaches_moody_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var rows: Array = Owner.census()
	if rows.size() != 7:
		fails.append("census 7 got %d" % rows.size())
	var terminals := {}
	for r in rows:
		if not r["ok"]: fails.append("row ok")
		for f in ["trigger", "terminal_state",
				"cleanup", "prior_refs",
				"observable"]:
			if String(r[f]).is_empty():
				fails.append("tuple " + f)
		if r["cleanup"].find("18.12") < 0:
			fails.append("cleanup 18.12 cited")
		if r["terminal_state"].find("permanent") < 0 \
				and r["terminal_state"].find("expires") < 0 \
				and r["terminal_state"].find("no terminal") < 0 \
				and r["terminal_state"].find("permanence") < 0:
			fails.append("expiry verdict " + r["key"])
		terminals[r["terminal_state"]] = true
	if terminals.size() < 6:
		fails.append("no inherited terminal state")
	# Check legs: each exit with items claimed,
	# hauled, in-shop, consumed, queued job.
	var items := {"claimed_at_source": true,
		"being_hauled": true, "inside_shop": true,
		"consumed": true}
	for k in ["success", "failure_berserk",
			"failure_stark_raving",
			"failure_melancholy", "death_mid_mood",
			"workshop_destroyed"]:
		var t: Dictionary = Owner.exit_cleanup(k, items)
		if not t["exited"]:
			fails.append("exited " + k)
		if t["workshop_claimed"]:
			fails.append("claim released " + k)
		if t["mood_record_reused"]:
			fails.append("record never reused " + k)
		if t["item_fates"].size() != 4:
			fails.append("item fates " + k)
	if not Owner.exit_cleanup("success", items)["shop_reusable"]:
		fails.append("shop reusable success")
	if not Owner.exit_cleanup("success", items)["returned_to_pool"]:
		fails.append("success returns pool")
	for k in ["failure_berserk", "failure_stark_raving",
			"failure_melancholy", "death_mid_mood"]:
		if Owner.exit_cleanup(k, items)["returned_to_pool"]:
			fails.append("no pool return " + k)
		if not Owner.exit_cleanup(k, items)["shop_reusable"]:
			fails.append("shop reusable " + k)
	var sn: Dictionary = Owner.exit_cleanup("snatched", items)
	if sn["exited"]:
		fails.append("snatched no-such-exit")
	if Owner.row("snatched")["trigger"].find(
			"no-such-exit") < 0:
		fails.append("snatch verdict printed")
	if Owner.item_fate("inside_shop")["fate"].find(
			"unclaimed") < 0:
		fails.append("in-shop unclaimed")
	if Owner.item_fate("consumed")["fate"].find(
			"never duplicated") < 0:
		fails.append("consumed never duplicated")
	if Owner.row("success")["observable"].find(
			"MADE_ARTIFACT") < 0:
		fails.append("success surface genuine")
	if Owner.row("failure_stark_raving")["observable"].find(
			"absence printed") < 0:
		fails.append("failure absence printed")
	for h in ["failed_mood_locks_workshop",
			"gathered_items_vanish",
			"terminal_state_never_expires"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus")["ok"]:
		fails.append("unknown key")
	if Owner.exit_cleanup("bogus", items)["ok"]:
		fails.append("unknown exit")
	if Owner.item_fate("bogus")["ok"]:
		fails.append("unknown item state")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_48_gate PASS PARTIAL census 7 VERIFY-32.2-mood-exit")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
