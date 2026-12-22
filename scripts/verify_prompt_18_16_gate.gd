extends SceneTree
## Prompt 18.16 gate PARTIAL: claim precedence against
## forbidden and foreign claims. 8 claim classes crossed
## pairwise gives 64 rows with the full Prompt 70.27 tuple
## cited and host Prompt 18.14 cited, never restated.
## Genuine anchors: a forbidden item is never handled,
## forbidding a hauled item drops it and clears hauling,
## mood items must be reclaimed first, depot goods belong
## to the caravan until moved out, an item tasked for
## hauling cannot be used from job creation, hospital
## containers earmark medical supplies, equipment
## checkmark means assigned not picked up. Engine legs
## contest one item with vetoes and every live rank,
## stacking, expiry, forbid applied and lifted mid-claim,
## and save and reload. The full hierarchy and emergency
## exemption are interim behind the 1 open verification
## row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/claim_precedence.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["classes"]) != 8 or int(c["rows"]) != 64 \
			or int(c["hazards"]) != 3 or int(c["surfaces"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8 \
			or str(c["host_owner"]) != "18.14" \
			or str(c["template_owner"]) != "70.27" \
			or str(c["tie_break_owner"]) != "14.5" \
			or int(c["veto_classes"]) != 2 \
			or int(c["live_classes"]) != 6 \
			or int(c["stacking_ceiling"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var classes := ["player_forbid", "foreign_ownership",
		"emergency_medical", "mood_gathering",
		"military_equipment", "personal_ownership",
		"workshop_input", "hauling"]
	for a in classes:
		for b in classes:
			var r: Dictionary = M.row(a, b)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-35.11-precedence"] \
					or str(r["host_cited"]) != "18.14" \
					or str(r["template_cited"]) != "70.27" \
					or int(r["stacking_ceiling"]) != 1:
				fails += 1; lines.append("row " + a + "/" + b)
	if str(M.row("player_forbid", "mood_gathering")["winner"]) != "player_forbid" \
			or str(M.row("player_forbid", "emergency_medical")["winner"]) != "player_forbid" \
			or str(M.row("foreign_ownership", "hauling")["winner"]) != "foreign_ownership" \
			or str(M.row("player_forbid", "foreign_ownership")["winner"]) != "both_veto" \
			or str(M.row("emergency_medical", "mood_gathering")["winner"]) != "emergency_medical" \
			or str(M.row("mood_gathering", "military_equipment")["winner"]) != "mood_gathering" \
			or str(M.row("military_equipment", "personal_ownership")["winner"]) != "military_equipment" \
			or str(M.row("personal_ownership", "workshop_input")["winner"]) != "personal_ownership" \
			or str(M.row("workshop_input", "hauling")["winner"]) != "workshop_input" \
			or str(M.row("hauling", "hauling")["winner"]) != "tie_break":
		fails += 1; lines.append("pairwise winners")
	if not M.row("unknown", "hauling").is_empty():
		fails += 1; lines.append("unknown row")
	var hazards: Array = M.hazard_rows()
	if hazards.size() != 3:
		fails += 1; lines.append("hazards size")
	for h in hazards:
		if str(h["ruling"]) != "repaired" or not bool(h["interim"]):
			fails += 1; lines.append("hazard " + str(h["hazard"]))
	# Engine: unknown and stacking refusals.
	var o = M.new()
	if str(o.place("gem", "unknown", "x").get("standing", "")) != "rejected_unknown_class":
		fails += 1; lines.append("unknown class refusal")
	o.place("gem", "hauling", "hauler-1")
	if str(o.place("gem", "hauling", "hauler-2").get("standing", "")) != "rejected_stacking_ceiling":
		fails += 1; lines.append("stacking ceiling")
	# Forbid applied mid-claim blocks hauling, mood and
	# emergency medical alike; every loser keeps a fate.
	o.place("gem", "mood_gathering", "moody-1")
	o.place("gem", "emergency_medical", "doctor-1")
	var forbid: Dictionary = o.place("gem", "player_forbid", "player")
	var blocked: Dictionary = o.resolve("gem")
	if str(blocked.get("standing", "")) != "blocked_by_veto" \
			or int(blocked.get("losers", -1)) != 3:
		fails += 1; lines.append("forbid veto %s" % str(blocked))
	var obs: Dictionary = o.observe("gem")
	if (obs["claims"] as Array).size() != 4:
		fails += 1; lines.append("observe %s" % str(obs))
	# Lift forbid; a fresh contest resolves by rank, not
	# arrival: hauling placed first still loses to mood.
	o.release(int(forbid["id"]), "player reclaimed the item")
	o.place("gem", "hauling", "hauler-1")
	o.place("gem", "workshop_input", "smith-1")
	o.place("gem", "mood_gathering", "moody-1")
	var won: Dictionary = o.resolve("gem")
	if str(won.get("winner", "")) != "moody-1" \
			or str(won.get("winner_class", "")) != "mood_gathering" \
			or int(won.get("losers", -1)) != 2:
		fails += 1; lines.append("rank contest %s" % str(won))
	# Foreign title blocks a military claim on depot goods.
	o.place("depot-sword", "military_equipment", "soldier-1")
	o.place("depot-sword", "foreign_ownership", "caravan")
	var foreign: Dictionary = o.resolve("depot-sword")
	if str(foreign.get("standing", "")) != "blocked_by_veto":
		fails += 1; lines.append("foreign veto")
	# Emergency medical beats mood on a clean item, then
	# its timed claim expires back to the pool.
	var med: Dictionary = o.place("cloth", "emergency_medical", "doctor-1")
	o.place("cloth", "mood_gathering", "moody-2")
	var med_won: Dictionary = o.resolve("cloth")
	if str(med_won.get("winner_class", "")) != "emergency_medical":
		fails += 1; lines.append("medical contest")
	o.release(int(med["id"]), "treatment finished")
	var timed: Dictionary = o.place("bar", "workshop_input", "smith-2")
	var adv: Dictionary = o.advance(601)
	if int(timed["id"]) not in adv["expired"] \
			or str(o.claim_state(int(timed["id"]))["fate"]) != "released_to_pool":
		fails += 1; lines.append("expiry %s" % str(adv))
	if str(o.resolve("nothing").get("standing", "")) != "no_claims":
		fails += 1; lines.append("empty resolve")
	# Save and reload preserve claims, tick and id counter.
	var restored = M.new()
	restored.load_state(o.save_state())
	if int(restored.tick) != 601 \
			or str(restored.claim_state(int(timed["id"]))["state"]) != "expired":
		fails += 1; lines.append("save reload")
	var again: Dictionary = restored.place("bar", "hauling", "hauler-9")
	if int(again.get("id", -1)) <= int(timed["id"]):
		fails += 1; lines.append("id reuse after reload")
	var legs: Array = M.fixture_legs()
	if legs.size() != 8:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 8:
			fails += 1; lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/claim_precedence.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("VERIFY-35.11-precedence"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: host 18.14 and previous 18.15.
	if not load("res://scripts/claim_stealing.gd").validate().is_empty():
		fails += 1; lines.append("host 18.14 validate")
	if not load("res://scripts/aggregate_work_accounting.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.15 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-35.11-precedence") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-35.11-precedence"))
	if fails == 0:
		print("Prompt 18.16 gate PASS PARTIAL fails=0 classes=8 rows=64 hazards=3 surfaces=4 vetoes=forbid+foreign rank=medical>mood>military>personal>workshop>hauling")
	else:
		print("Prompt 18.16 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
