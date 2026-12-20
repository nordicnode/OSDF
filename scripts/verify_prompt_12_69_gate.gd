extends SceneTree
## Prompt 12.69 gate. PASS PARTIAL naming
## VERIFY-48.18-12-69-provenance, 70.43.
const Owner = preload("res://scripts/combat_provenance.gd")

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
			"military_bind",
			"squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["origin_form_evidenced",
			"derivation_chain_evidenced",
			"source_attribution_evidenced",
			"copied_vs_original_evidenced",
			"inherited_vs_acquired_evidenced",
			"loss_forgery_evidenced",
			"lineage_persistence_evidenced"]:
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
					"thing_provenance_classes",
					"origin_originator",
					"derivation_chain",
					"copied_vs_original",
					"inherited_vs_acquired",
					"loss_forgery_detection",
					"lineage_persistence",
					"unknown_unattributable"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.43") < 0:
				fails.append("template cited")
			if r["impossible"] and r[
					"copied_vs_original"].find(
					"impossible") < 0:
				fails.append("impossible printed " + s + f)
	# Check legs: original, copied,
	# inherited, acquired, forged, lost.
	var blow: Dictionary = Owner.attribute_blow(
		"kill_order", "Urist", "axe", "Maker")
	if blow["chain"] != ["kill_order", "Urist",
			"axe", "Maker"] \
			or blow["unattributed"]:
		fails.append("blow chain attributed")
	var no_order: Dictionary = \
		Owner.attribute_blow("", "Urist",
		"axe", "")
	if no_order["order"] != "unknown" \
			or no_order["maker"] != "unknown":
		fails.append("missing steps explicit unknown")
	if Owner.attribute_blow("o", "", "axe",
			"m")["ok"]:
		fails.append("empty attacker refused")
	var wound: Dictionary = \
		Owner.wound_derivation("atk1",
		"infection")
	if wound["merged"] \
			or wound["acquired"] != "infection":
		fails.append("wound inherited vs acquired")
	if Owner.wound_derivation("", "")["ok"]:
		fails.append("empty attack refused")
	var dmg: Dictionary = \
		Owner.equipment_damage("Maker",
		"Owner", "Breaker")
	if dmg["maker"] != "Maker" \
			or dmg["maker_overwritten"]:
		fails.append("maker not overwritten")
	var death: Dictionary = Owner.death_record(
		"", "", "")
	if death["killer"] != "unknown" \
			or not death["explicit_unknown"]:
		fails.append("death explicit unknown")
	var inh: Dictionary = Owner.enmity(
		"inherited", "grandfather_grudge", 2)
	if inh["generation"] != 2 or inh["merged"]:
		fails.append("inherited enmity sourced")
	if Owner.enmity("inherited", "", 2)["ok"]:
		fails.append("sourceless inheritance refused")
	if Owner.enmity("inherited", "g", 0)["ok"]:
		fails.append("generation zero refused")
	var acq: Dictionary = Owner.enmity(
		"acquired", "witnessed_kill", 0)
	if acq["generation"] != 0 or acq["merged"]:
		fails.append("acquired enmity distinct")
	if Owner.enmity("bogus", "x", 1)["ok"]:
		fails.append("unknown enmity kind refused")
	var orig: Dictionary = Owner.report_status(
		true, 0, false)
	if not orig["presented_as_original"] \
			or orig["copy"]:
		fails.append("original presents original")
	var copy: Dictionary = Owner.report_status(
		false, 2, false)
	if copy["presented_as_original"] \
			or copy["generation"] != 2:
		fails.append("copy never original")
	if Owner.report_status(false, 0, false)["ok"]:
		fails.append("generationless copy refused")
	var forged: Dictionary = \
		Owner.report_status(true, 0, true)
	if forged["credited"] \
			or not forged["detected"]:
		fails.append("forged claim not credited")
	for b in ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer", "legends"]:
		var p: Dictionary = \
			Owner.persist_lineage(b, false)
		if not p["preserved"] \
				or p["represented_as"] != "lineage":
			fails.append("lineage preserved " + b)
	var lost: Dictionary = \
		Owner.persist_lineage("legends", true)
	if lost["represented_as"] != "loss" \
			or lost["unknown"] \
			or lost["silent_continuity"]:
		fails.append("loss represented as loss")
	if Owner.persist_lineage("bogus", false)["ok"]:
		fails.append("unknown boundary refused")
	if Owner.row("wound_application",
			"copied_vs_original")["reachable"]:
		fails.append("wound copy impossible")
	if Owner.row("equipment_breakage",
			"copied_vs_original")["reachable"]:
		fails.append("equipment copy impossible")
	for h in ["forged_kill_claim_accepted",
			"copied_report_as_original",
			"inherited_enmity_conflated",
			"attribution_lost_across_save_legends"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "origin_derivation")["ok"]:
		fails.append("unknown surface")
	if Owner.row("squad_orders", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_69_gate PASS PARTIAL census 30 VERIFY-48.18-12-69-provenance")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
