extends SceneTree
## Prompt 12.67 gate. PASS PARTIAL naming
## VERIFY-46.18-12-67-aggregation, 70.41.
const Owner = preload("res://scripts/combat_aggregation.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"ambush_family_token",
			"megabeast_arrival_token",
			"citizen_death_token",
			"exhaustion_token", "pain_ko_token",
			"martial_trance_token",
			"military_bind", "create_squad_bind",
			"disband_squad_bind", "add_armor_bind",
			"new_squad_bind",
			"remove_from_squad_bind",
			"armorlevel_coverage_raw"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["squad_strength_form_evidenced",
			"threat_total_form_evidenced",
			"wound_composition_evidenced",
			"armour_composition_evidenced",
			"kill_credit_counting_evidenced",
			"shared_member_rule_evidenced",
			"decomposition_loss_evidenced",
			"display_rounding_evidenced",
			"aggregation_persistence_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 40 or c["reachable"] != 25 \
			or c["impossible"] != 15 \
			or c["hazards"] != 4:
		fails.append("census 40/25/15/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			for fld in ["whole_member_classes",
					"aggregation_form",
					"member_set_exclusions",
					"shared_member_double_counting",
					"part_whole_attribution",
					"emergent_divergence_derivation",
					"decomposition_loss_recomposition",
					"aggregate_display_rounding",
					"persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.41") < 0:
				fails.append("template cited")
			if r["impossible"] and r["aggregation_form"].find(
					"impossible combination") < 0:
				fails.append("impossible printed " + s + f)
	# Check legs: compose/decompose/recompose,
	# one whole, shared, no whole.
	var sq: Dictionary = Owner.squad_strength(
		[10, 20, 30])
	if sq["sum"] != 60 or sq["average"] != 20 \
			or sq["emergent"] != 66 \
			or sq["divergence"] != 6 \
			or sq["count"] != 3:
		fails.append("squad compose")
	var sq2: Dictionary = Owner.squad_strength(
		[10, 20])
	if sq2["emergent"] != sq2["sum"] \
			or sq2["divergence"] != 0:
		fails.append("emergent collapses below 3")
	var sq0: Dictionary = Owner.squad_strength([])
	if sq0["sum"] != 0 or sq0["count"] != 0:
		fails.append("no-whole empty")
	if Owner.squad_strength([-1])["ok"]:
		fails.append("negative member refused")
	# Shared combatant in two squads: threat
	# total deduplicates by identity.
	var th: Dictionary = Owner.threat_total(
		[["a", 10], ["b", 20], ["a", 10]])
	if th["sum"] != 30 or th["count"] != 2 \
			or th["maximum"] != 20 \
			or th["divergence"] != 0:
		fails.append("threat shared dedup")
	# Mortal part wound never averaged away.
	var w: Dictionary = Owner.wound_severity(
		[100, 0, 0, 0])
	if w["severity"] < 100 or not w["mortal"] \
			or w["worst_part"] != 100:
		fails.append("mortal part preserved")
	var w2: Dictionary = Owner.wound_severity(
		[50, 30, 20])
	if w2["severity"] != 55 or w2["mortal"]:
		fails.append("wound weighted minor")
	if Owner.wound_severity([-5])["ok"]:
		fails.append("negative wound refused")
	# Shared/assisted kill counted once.
	var kc: Dictionary = Owner.kill_credit_total(
		["k1", "k1", "k2"])
	if kc["fortress_total"] != 2 \
			or kc["double_counted"] != 1:
		fails.append("kill credit dedup")
	# Armour: uncovered part named, no
	# fictitious whole-body average.
	var ac: Dictionary = Owner.armour_coverage(
		{"head": true, "torso": true,
		"left_leg": false})
	if ac["covered_parts"] != 2 \
			or ac["denominator"] != 3 \
			or ac["uncovered"] != ["left_leg"] \
			or ac["whole_body_average"]:
		fails.append("armour uncovered named")
	if Owner.row("squad_strength",
			"whole_part_relation")[
			"aggregation_form"].find(
			"three distinct rows") < 0:
		fails.append("one/shared/no whole distinct")
	if Owner.row("armour_coverage",
			"average")["reachable"]:
		fails.append("armour average impossible")
	if Owner.row("wound_severity",
			"average")["reachable"]:
		fails.append("wound average impossible")
	for h in ["strength_sum_for_emergent",
			"mortal_wound_averaged",
			"armour_coverage_hidden",
			"kill_credit_double_counted"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "sum")["ok"]:
		fails.append("unknown surface")
	if Owner.row("kill_credit", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_67_gate PASS PARTIAL census 40 VERIFY-46.18-12-67-aggregation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
