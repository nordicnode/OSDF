extends SceneTree
## Prompt 12.62 gate. PASS PARTIAL naming
## VERIFY-41.18-12-62-lifecycle.
const Owner = preload("res://scripts/threat_terminal_branches.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["civ_mission_free_captives_bind",
			"civ_mission_demand_surrender_bind",
			"surrender_captives_civ_mission_only",
			"token_count_339",
			"no_siege_announcement_class",
			"no_surrender_announcement_class",
			"no_captured_announcement_class",
			"no_fled_departed_announcement_class",
			"siege_banner_header_state",
			"ambush_family_token",
			"megabeast_arrival_box_token",
			"night_attack_box_only",
			"undead_attack_box_token"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["on_map_surrender_evidenced",
			"on_map_capture_settlement_evidenced",
			"absorbing_partition_evidenced",
			"residue_ledger_evidenced",
			"interrupted_departure_evidenced",
			"return_eligibility_evidenced",
			"predicate_clearing_moment_evidenced",
			"claims_grudges_classic_objects_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 18 or c["impossible"] != 9 \
			or c["interruptions"] != 5 \
			or c["hazards"] != 3:
		fails.append("census 18/9/5/3")
	for cls in Owner.CLASSES:
		for br in Owner.BRANCHES:
			var r: Dictionary = Owner.row(cls, br)
			if not r["ok"]:
				fails.append("row ok " + cls + " " + br)
				continue
			for f in ["entity_state_census",
					"entry_guard", "exit_guard",
					"partition", "interrupted_fate",
					"residue_ledger", "save_load_fate",
					"surface"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			if r["template"].find("70.36") < 0:
				fails.append("template cited")
			if (br in Owner.IMPOSSIBLE) != bool(r["impossible"]):
				fails.append("impossible " + cls + " " + br)
			var o: Dictionary = Owner.observe(cls, br)
			if o["predicate_holds"]:
				fails.append("predicate cleared " + cls + " " + br)
			if br == "annihilation" and (not o["absorbing"] \
					or o["return_eligible"]):
				fails.append("annihilation absorbing " + cls)
			if br == "flight" and not o["return_eligible"]:
				fails.append("flight return eligible " + cls)
			if br in Owner.IMPOSSIBLE and o["residue_created"]:
				fails.append("impossible no residue " + cls + " " + br)
	# Check legs: interrupted departure successors.
	var lk: Dictionary = Owner.interrupt("leader_killed_mid_flight")
	if not lk["ok"] or lk["impossible"] \
			or lk["successor"].find("flight_continues") < 0:
		fails.append("leader killed successor")
	for n in ["surrender_interrupted", "capture_broken_off"]:
		var it: Dictionary = Owner.interrupt(n)
		if not it["ok"] or not it["impossible"]:
			fails.append("impossible interruption " + n)
	var db: Dictionary = Owner.interrupt("departure_blocked")
	if db["successor"].find("flight_suspended") < 0:
		fails.append("departure blocked successor")
	if Owner.row("siege_force", "annihilation")["exit_guard"] \
			.find("no reversal route") < 0:
		fails.append("annihilation no reversal words")
	if Owner.row("siege_force", "surrender")["partition"] \
			.find("CIV_MISSION_DEMAND_SURRENDER") < 0:
		fails.append("surrender civ mission only")
	if Owner.row("siege_force", "flight")["residue_ledger"] \
			.find("unpinned internal state") < 0:
		fails.append("predicate unpinned printed")
	for h in ["departed_holds_siege_predicate",
			"surrender_capture_residue_vanishes",
			"annihilated_force_returns"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "flight")["ok"]:
		fails.append("unknown class")
	if Owner.row("siege_force", "bogus")["ok"]:
		fails.append("unknown branch")
	if Owner.observe("bogus", "flight")["ok"]:
		fails.append("unknown observe")
	if Owner.interrupt("bogus")["ok"]:
		fails.append("unknown interruption")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_62_gate PASS PARTIAL census 18 VERIFY-41.18-12-62-lifecycle")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
