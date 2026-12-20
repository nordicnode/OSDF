extends SceneTree
## Prompt 12.66 gate. PASS PARTIAL naming
## VERIFY-45.18-12-66-boundary, 70.40.
const Owner = preload("res://scripts/combat_boundary.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"exhaustion_token", "pain_ko_token",
			"ambush_family_token",
			"arena_morale_bind",
			"arena_conflict_state_binds",
			"add_armor_bind", "add_shield_bind",
			"add_weapon_bind",
			"stone_impact_yield_120000",
			"stone_tensile_yield_15000"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["penetration_cliff_evidenced",
			"penetration_gradient_evidenced",
			"morale_break_threshold_evidenced",
			"morale_rally_threshold_evidenced",
			"morale_dead_band_evidenced",
			"stamina_floor_evidenced",
			"exact_lethal_evidenced",
			"threat_trigger_inclusion_evidenced",
			"boundary_persistence_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 30 or c["reachable"] != 12 \
			or c["impossible"] != 18 \
			or c["hazards"] != 4:
		fails.append("census 30/12/18/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			for fld in ["subject_value_class",
					"boundary_form",
					"threshold_value_unit", "below",
					"exactly_at", "above",
					"approach_from_below",
					"approach_from_above",
					"boundary_ownership",
					"overflow_fate", "rounding",
					"persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.40") < 0:
				fails.append("template cited")
			if r["impossible"] and r["boundary_form"].find(
					"impossible combination") < 0:
				fails.append("impossible printed " + s + f)
	# Check legs: threshold-1, threshold,
	# threshold+1, both approach directions.
	var legs := [
		["armour_penetration", 99, "rallied",
			"does_not_penetrate"],
		["armour_penetration", 100, "rallied",
			"penetrates"],
		["armour_penetration", 101, "rallied",
			"penetrates"],
		["morale_break_rally", 24, "rallied",
			"broken"],
		["morale_break_rally", 25, "rallied",
			"broken"],
		["morale_break_rally", 26, "broken",
			"broken"],
		["morale_break_rally", 26, "rallied",
			"rallied"],
		["morale_break_rally", 39, "broken",
			"broken"],
		["morale_break_rally", 40, "broken",
			"rallied"],
		["morale_break_rally", 41, "broken",
			"rallied"],
		["stamina_exhaustion", -1, "rallied",
			"exertion_refused_at_floor"],
		["stamina_exhaustion", 0, "rallied",
			"exertion_refused_at_floor"],
		["stamina_exhaustion", 1, "rallied",
			"exertion_permitted"],
		["lethal_damage", 99, "rallied",
			"survives"],
		["lethal_damage", 100, "rallied",
			"kills"],
		["lethal_damage", 101, "rallied",
			"kills"],
		["lethal_damage", 100000, "rallied",
			"kills"],
		["threat_trigger", 49, "rallied",
			"trigger_silent"],
		["threat_trigger", 50, "rallied",
			"trigger_fires"],
		["threat_trigger", 51, "rallied",
			"trigger_fires"],
	]
	for leg in legs:
		var e: Dictionary = Owner.evaluate(
			leg[0], leg[1], leg[2])
		if not e["ok"] or e["verdict"] != leg[3] \
				or e["wraparound"]:
			fails.append("leg " + str(leg))
	# Dead band: same value, history decides;
	# rally at break value refused.
	if Owner.evaluate("morale_break_rally",
			30, "broken")["verdict"] != "broken":
		fails.append("dead band keeps broken")
	if Owner.evaluate("morale_break_rally",
			30, "rallied")["verdict"] != "rallied":
		fails.append("dead band keeps rallied")
	if Owner.evaluate("morale_break_rally",
			30, "bogus")["ok"]:
		fails.append("dead band needs history")
	if Owner.row("morale_break_rally",
			"hysteresis_dead_band")[
			"threshold_value_unit"].find(
			"dead band 26 to 39") < 0:
		fails.append("dead band printed")
	if Owner.row("lethal_damage", "cliff")[
			"approach_from_above"].find(
			"healing back to exactly lethal") < 0:
		fails.append("healing approach printed")
	if Owner.row("armour_penetration",
			"cliff")["rounding"].find(
			"rounds down") < 0:
		fails.append("rounding printed")
	for h in ["penetration_flips_unrowed",
			"rally_at_break_value",
			"exact_lethal_survives",
			"stamina_below_floor"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "cliff")["ok"]:
		fails.append("unknown surface")
	if Owner.row("lethal_damage", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate("bogus", 1, "rallied")["ok"]:
		fails.append("unknown evaluate")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_66_gate PASS PARTIAL census 30 VERIFY-45.18-12-66-boundary")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
