extends SceneTree
## Prompt 12.63 gate. PASS PARTIAL naming
## VERIFY-42.18-12-63-causality, 70.37.
const Owner = preload("res://scripts/kill_attribution.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"cave_collapse_token",
			"citizen_death_token",
			"pet_death_token",
			"adv_creature_death_token",
			"caught_in_flames_token",
			"flounder_in_liquid_token",
			"trap_binds_evidenced",
			"animal_training_binds_evidenced"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["kill_credit_class_evidenced",
			"grudge_class_evidenced",
			"friendly_fire_class_evidenced",
			"trap_builder_credit_evidenced",
			"animal_handler_credit_evidenced",
			"chain_cutoff_evidenced",
			"liability_recipient_evidenced",
			"attribution_persistence_evidenced",
			"one_attribution_record_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 14 or c["cutoff"] != 3 \
			or c["hazards"] != 4:
		fails.append("census 14/3/4")
	for e in Owner.EFFECTS:
		for d in Owner.DEALERS:
			var r: Dictionary = Owner.row(e, d)
			if not r["ok"]:
				fails.append("row ok " + e + " " + d)
				continue
			for f in ["direct_cause",
					"indirect_causes",
					"environmental_cause",
					"intervening_agents",
					"chain_cutoff",
					"counterfactual_shared",
					"no_cause_marking",
					"credit_blame_liability",
					"persistence",
					"save_load_fate", "surface"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			if r["template"].find("70.37") < 0:
				fails.append("template cited")
			if r["no_cause_marking"].find(
					"distinct from missing") < 0:
				fails.append("no-cause distinct")
	# Check legs: one siege, every dealer.
	var inv: Dictionary = Owner.attribute(
		"invader", "defender", 1)
	if inv["credit_recipient"] != "invader" \
			or not inv["enemy_kill"] \
			or inv["friendly_fire"]:
		fails.append("invader credit")
	var ff: Dictionary = Owner.attribute(
		"defender", "defender", 1)
	if not ff["friendly_fire"] \
			or ff["enemy_kill"] \
			or ff["credit_recipient"] != "defender":
		fails.append("friendly fire form")
	for d in ["trap", "war_animal"]:
		var a: Dictionary = Owner.attribute(
			d, "invader", 1)
		if a["credit_recipient"] != "no_evidence" \
				or a["builder_handler_credit"] \
				!= "no_evidence":
			fails.append("builder handler " + d)
	for d in ["fall", "fire",
			"other_environment"]:
		var a: Dictionary = Owner.attribute(
			d, "defender", 1)
		if a["credit_recipient"] \
				!= "environmental_no_agent":
			fails.append("environmental " + d)
	# Cascade within cutoff keeps indirect;
	# beyond cutoff explicit no-agent.
	var cas: Dictionary = Owner.attribute(
		"fire", "invader", 3)
	if cas["beyond_cutoff"]:
		fails.append("cascade within cutoff")
	var bey: Dictionary = Owner.attribute(
		"fire", "invader", 4)
	if not bey["beyond_cutoff"] \
			or bey["no_cause_marking"] \
			!= "explicit_no_agent":
		fails.append("beyond cutoff marking")
	if Owner.row("death", "trap")[
			"credit_blame_liability"].find(
			"no split asserted") < 0:
		fails.append("trap no split words")
	if Owner.row("death", "defender")[
			"direct_cause"].find(
			"never enemy kill") < 0:
		fails.append("friendly fire words")
	for h in ["trap_animal_credit_contrary",
			"friendly_fire_enemy_kill",
			"cascade_links_dropped",
			"immortal_attribution"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "invader")["ok"]:
		fails.append("unknown effect")
	if Owner.row("death", "bogus")["ok"]:
		fails.append("unknown dealer")
	if Owner.attribute("bogus", "defender", 1)["ok"]:
		fails.append("unknown attribute")
	if Owner.attribute("invader", "bogus", 1)["ok"]:
		fails.append("unknown victim")
	if Owner.attribute("invader", "defender", -1)["ok"]:
		fails.append("negative chain")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_63_gate PASS PARTIAL census 14 VERIFY-42.18-12-63-causality")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
