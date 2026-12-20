extends SceneTree
## Prompt 12.65 gate. PASS PARTIAL naming
## VERIFY-44.18-12-65-symmetry, 70.39.
const Owner = preload("res://scripts/combat_symmetry.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"ambush_family_token",
			"combat_attack_bind",
			"combat_dodge_bind",
			"charge_defence_bind",
			"charge_attack_bind",
			"draw_weapon_bind",
			"add_shield_bind",
			"add_weapon_bind",
			"squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["sight_reciprocity_evidenced",
			"fire_reciprocity_evidenced",
			"shield_side_evidenced",
			"handedness_evidenced",
			"pursuit_flight_cost_evidenced",
			"projectile_retrace_evidenced",
			"sign_convention_evidenced",
			"symmetry_persistence_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 36 or c["reachable"] != 13 \
			or c["impossible"] != 23 \
			or c["hazards"] != 4:
		fails.append("census 36/13/23/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			for fld in ["direction_form",
					"forward_rule", "reverse_rule",
					"back_reference",
					"reciprocal_obligation",
					"rendering_per_side",
					"sign_convention",
					"persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.39") < 0:
				fails.append("template cited")
			if r["impossible"] and r["direction_form"].find(
					"impossible combination") < 0:
				fails.append("impossible printed " + s + f)
	# Check legs: both directions, mirrored
	# sides; negative controls.
	for s in Owner.SURFACES:
		var e: Dictionary = Owner.evaluate(s)
		if not e["ok"] \
				or not e["sight_geometry_reciprocal"] \
				or e["sight_permission_reciprocal"] \
				or e["fire_reciprocal"] \
				or e["seeing_implies_shooting"] \
				or not e["melee_roles_distinct"] \
				or e["reverse_exact_undo"] \
				or not e["mirrored_identical"] \
				or e["handedness"] \
				or e["pursuit_flight_same_cost"] \
				or e["path_retraces_identically"]:
			fails.append("evaluate " + s)
	if Owner.row("line_of_fire", "one_way")[
			"forward_rule"].find(
			"seeing never implies shooting") < 0:
		fails.append("fire apart from sight")
	if Owner.row("shield_weapon_side",
			"mirrored_side_equivalent")[
			"reverse_rule"].find(
			"no handedness") < 0:
		fails.append("mirrored identical words")
	if Owner.row("pursuit_flight_pair",
			"asymmetric_cost")[
			"reverse_rule"].find(
			"never pursuer cost reused") < 0:
		fails.append("pursuit flight separate")
	for h in ["sight_fire_reciprocate",
			"mirrored_shield_differs",
			"pursuit_flight_one_cost",
			"roles_collapse"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "reciprocal")["ok"]:
		fails.append("unknown surface")
	if Owner.row("melee_pair", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate("bogus")["ok"]:
		fails.append("unknown evaluate")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_65_gate PASS PARTIAL census 36 VERIFY-44.18-12-65-symmetry")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
