extends SceneTree
## Prompt 12.54 gate. PASS PARTIAL naming
## VERIFY-34.1-scale.
const Owner = preload("res://scripts/invading_force_materialisation.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["ambush_announcement_family",
			"ambush_hero_box",
			"caravan_arrival_announcement",
			"megabeast_arrival_box",
			"night_attack_box_only",
			"undead_attack_box",
			"invaders_toggle",
			"invasion_soldier_cap_120",
			"invasion_monster_cap_40",
			"smaller_raids_mounts_ambushers_ignore_cap",
			"cap_zero_ignored"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["siege_announcement_class_evidenced",
			"raid_force_class_evidenced",
			"caravan_guard_force_class_evidenced",
			"off_map_pooling_evidenced",
			"count_representation_evidenced",
			"partial_entry_remainder_evidenced",
			"sampling_moment_stream_evidenced",
			"conservation_equation_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 30 or c["hazards"] != 3:
		fails.append("census 30/3")
	if c["impossible"] != 10:
		fails.append("impossible 10")
	if c["soldier_cap"] != 120 \
			or c["monster_cap"] != 40:
		fails.append("caps 120/40")
	var befores := {}
	for force_class in Owner.CLASSES:
		for transition in Owner.TRANSITIONS:
			var r: Dictionary = Owner.row(
				force_class, transition)
			if not r["ok"]:
				fails.append("row ok " + force_class
					+ " " + transition)
				continue
			for f in ["grain_before", "grain_after",
					"cadence_tier",
					"materialisation_trigger",
					"dematerialisation_trigger",
					"loss_ledger",
					"count_individual_boundary",
					"conservation_equation",
					"fields", "observable"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			befores[r["grain_before"]] = true
			if r["template"].find("70.26") < 0:
				fails.append("template cited")
			if r["cadence_tier"].find("14.37") < 0:
				fails.append("cadence cited")
			if r["conservation_equation"].find(
					"120") < 0 \
					or r["conservation_equation"].find(
					"40") < 0:
				fails.append("caps in conservation")
			if r["impossible"] and \
					r["grain_after"].find(
					"absent force class") < 0:
				fails.append("absent printed "
					+ r["key"])
			var res: Dictionary = Owner.resolve(
				force_class, transition)
			if res["two_representations_one_member"] \
					or res["observation_changes_tuple"]:
				fails.append("dual grain/observation")
			if res["whole_force_spawn_at_announcement"] \
					or res["equipment_wounds_rerolled"] \
					or res["reinforcements_silently_lost"] \
					or res["cap_truncation_silent"]:
				fails.append("hazard fired " + r["key"])
	if befores.size() != 6:
		fails.append("no inherited grain rule")
	# Check legs: force larger than entry
	# frontage, admit part, repel it, marked
	# individuals, counted remainder.
	var partial: Dictionary = Owner.row(
		"siege_state", "partial_entry")
	if partial["grain_after"].find(
			"remainder absent printed") < 0:
		fails.append("partial remainder fate")
	var ambush: Dictionary = Owner.row(
		"ambush", "entry")
	if ambush["materialisation_trigger"].find(
			"whole-force spawn at announcement refused") < 0:
		fails.append("no whole-force spawn")
	if ambush["fields"].find(
			"never re-rolled on re-entry") < 0:
		fails.append("stable equipment wounds")
	var reinf: Dictionary = Owner.row(
		"siege_state", "reinforcement_entry")
	if reinf["grain_after"].find(
			"never silently lost") < 0:
		fails.append("reinforcements not lost")
	var retreat: Dictionary = Owner.row(
		"ambush", "retreat_dematerialise")
	if retreat["grain_after"].find(
			"never re-rolled") < 0:
		fails.append("retreat stable fields")
	var raid: Dictionary = Owner.row(
		"raid", "entry")
	if not raid["impossible"]:
		fails.append("raid absent class")
	var guard: Dictionary = Owner.row(
		"caravan_guard", "entry")
	if not guard["impossible"]:
		fails.append("caravan guard absent")
	for h in ["whole_force_spawn_at_announcement",
			"equipment_wounds_rerolled_on_entry",
			"reinforcements_never_crossed_silently_lost"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "entry")["ok"]:
		fails.append("unknown class")
	if Owner.row("ambush", "bogus")["ok"]:
		fails.append("unknown transition")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_54_gate PASS PARTIAL census 30 VERIFY-34.1-scale")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
