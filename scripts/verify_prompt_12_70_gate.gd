extends SceneTree
## Prompt 12.70 gate. PASS PARTIAL naming
## VERIFY-49.18-12-70-equivalence, 70.44.
const Owner = preload("res://scripts/combat_equivalence.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"ambush_family_token",
			"made_artifact_token",
			"named_artifact_token",
			"megabeast_arrival_token",
			"citizen_death_token",
			"exhaustion_token", "pain_ko_token",
			"martial_trance_token",
			"night_attack_tokens",
			"undead_attack_token",
			"combat_attack_bind",
			"charge_attack_bind",
			"add_armor_bind", "add_shield_bind",
			"add_weapon_bind",
			"squads_kill_bind",
			"raw_weapon_values",
			"raw_armor_values",
			"raw_material_values"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["equivalence_class_evidenced",
			"fungibility_evidenced",
			"counts_as_evidenced",
			"substitution_loss_evidenced",
			"near_equivalence_evidenced",
			"breaking_event_evidenced",
			"persistence_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 30 or c["reachable"] != 28 \
			or c["impossible"] != 2 \
			or c["hazards"] != 4:
		fails.append("census 30/28/2/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			for fld in [
					"thing_equivalence_classes",
					"counts_as_scope_purpose",
					"fungible_vs_individual",
					"exact_vs_near",
					"substitution_cost_loss",
					"symmetry_transitivity",
					"breaking_events_detection",
					"persistence",
					"non_equivalence_unknown"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.44") < 0:
				fails.append("template cited")
			if r["impossible"] and r[
					"substitution_cost_loss"].find(
					"impossible") < 0:
				fails.append("impossible printed " + s + f)
	# Check legs: exact, near-material,
	# damaged/broken/grasp/stance,
	# substitute, persistence boundaries.
	var exact: Dictionary = Owner.classify(
		[], true)
	if exact["class"] != "exact" \
			or not exact["counts_as"] \
			or exact["effectiveness_loss_pct"] != 0:
		fails.append("exact equivalent counts")
	var near: Dictionary = Owner.classify(
		["material"], true)
	if near["class"] != "near_equivalent" \
			or near["counts_as"] \
			or near["effectiveness_loss_pct"] != 10:
		fails.append("near material loss stated")
	var far: Dictionary = Owner.classify(
		["material", "quality"], true)
	if far["class"] != "non_equivalent":
		fails.append("two differing non-equivalent")
	var wrong_purpose: Dictionary = \
		Owner.classify([], false)
	if wrong_purpose["class"] \
			!= "non_equivalent" \
			or wrong_purpose["counts_as"]:
		fails.append("purpose scope counts-as")
	var sub_exact: Dictionary = \
		Owner.substitute(0)
	if not sub_exact["accepted"] \
			or not sub_exact["presented_as_exact"]:
		fails.append("exact substitute accepted")
	var sub_near: Dictionary = \
		Owner.substitute(10)
	if not sub_near["accepted"] \
			or sub_near["presented_as_exact"]:
		fails.append("near substitute not exact")
	var sub_refused: Dictionary = \
		Owner.substitute(30)
	if sub_refused["accepted"]:
		fails.append("loss past bound refused")
	if Owner.substitute(-1)["ok"]:
		fails.append("negative loss refused")
	for e in ["wear", "damage", "breakage",
			"grasp_loss", "stance_change",
			"equipment_drop"]:
		var b: Dictionary = Owner.breaking(e)
		if not b["leaves_former_class"] \
				or b["retains_effectiveness"]:
			fails.append("breaking leaves class " + e)
	if Owner.breaking("bogus")["ok"]:
		fails.append("unknown breaking refused")
	var wound_same: Dictionary = \
		Owner.wound_equivalence(true, true, true)
	if wound_same["class"] != "exact":
		fails.append("same wound exact")
	var wound_diff: Dictionary = \
		Owner.wound_equivalence(false, true, true)
	if wound_diff["class"] != "non_equivalent" \
			or wound_diff["merged_for_credit"] \
			or wound_diff["merged_for_treatment"]:
		fails.append("differing wound not merged")
	var member: Dictionary = \
		Owner.combatant_substitute(2, 1, 1)
	if member["class"] != "near_equivalent" \
			or member["total_loss"] != 4 \
			or member["identical_to_replaced"]:
		fails.append("substitute member loss")
	var member_exact: Dictionary = \
		Owner.combatant_substitute(0, 0, 0)
	if not member_exact["identical_to_replaced"]:
		fails.append("zero-loss member exact")
	if Owner.combatant_substitute(-1, 0, 0)["ok"]:
		fails.append("negative member loss refused")
	if not Owner.fungible("ammunition")["fungible"]:
		fails.append("ammunition fungible")
	if Owner.fungible("artifact")["fungible"] \
			or not Owner.fungible(
			"combatant")["individual"]:
		fails.append("artifact/combatant individual")
	if Owner.fungible("bogus")["ok"]:
		fails.append("unknown fungible refused")
	var rel_exact: Dictionary = \
		Owner.relation("exact")
	if not rel_exact["transitive"] \
			or rel_exact["extends_without_row"]:
		fails.append("exact transitive scoped")
	var rel_near: Dictionary = \
		Owner.relation("near_equivalent")
	if rel_near["transitive"]:
		fails.append("near never transitive")
	for b in ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"]:
		var p: Dictionary = Owner.persist(b, false)
		if not p["preserved"] \
				or p["represented_as"] \
				!= "equivalence":
			fails.append("equivalence preserved " + b)
	var broken: Dictionary = \
		Owner.persist("transform", true)
	if broken["represented_as"] != "broken" \
			or broken["unknown_backfilled"]:
		fails.append("broken represented broken")
	if Owner.persist("bogus", false)["ok"]:
		fails.append("unknown boundary refused")
	if Owner.row("wound_application",
			"substitution_cost_loss")["reachable"]:
		fails.append("wound substitution impossible")
	if Owner.row("death_corpse_creation",
			"substitution_cost_loss")["reachable"]:
		fails.append("death substitution impossible")
	for h in ["near_equivalent_fights_as_exact",
			"broken_equipment_keeps_class",
			"non_equivalent_wounds_merged",
			"substitute_combatant_identical"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "counts_as")["ok"]:
		fails.append("unknown surface")
	if Owner.row("squad_orders", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_70_gate PASS PARTIAL census 30 VERIFY-49.18-12-70-equivalence")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
