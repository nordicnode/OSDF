extends SceneTree
## Prompt 12.93 gate. PASS PARTIAL naming
## VERIFY-72-01-F18-12-93-partitioning, 70.67.
const Owner = preload("res://scripts/combat_partitioning.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_equip_bind", "military_ammunition_bind", "squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["partitioned_subject_evidenced", "partition_set_evidenced", "partition_kind_evidenced", "boundary_evidenced", "segment_assignment_evidenced", "remainder_evidenced", "merge_evidenced", "split_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 45 or c["reachable"] != 45 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 45/45/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.67") < 0:
				fails.append("template cited")
	var un: Dictionary = Owner.evaluate({"variant": "unpartitioned", "surface": "attacker_defender_groups"})
	if un["partitioned"] or un["remainder"] or un["no_partition"]: fails.append("unpartitioned")
	var pa: Dictionary = Owner.evaluate({"variant": "partitioned", "surface": "squad_combat_lists"})
	if not pa["kind_rowed"] or not pa["partition_set_rowed"]: fails.append("partitioned")
	var di: Dictionary = Owner.evaluate({"variant": "disjoint", "surface": "attacker_defender_groups"})
	if di["kind"] != "disjoint" or di["overlapping"]: fails.append("disjoint")
	var ov: Dictionary = Owner.evaluate({"variant": "overlapping", "surface": "wound_body_part_segments"})
	if ov["kind"] != "overlapping" or not ov["rowed"] or ov["nested"]: fails.append("overlapping")
	var ne: Dictionary = Owner.evaluate({"variant": "nested", "surface": "battle_phases"})
	if ne["kind"] != "nested" or not ne["rowed"] or ne["remainder"]: fails.append("nested")
	var re: Dictionary = Owner.evaluate({"variant": "remainder", "surface": "combat_report_segments"})
	if re["unpartitioned"] or not re["handling_named"]: fails.append("remainder")
	var me: Dictionary = Owner.evaluate({"variant": "merged", "surface": "squad_combat_lists"})
	if not me["merge_rule_named"] or me["split"] or me["silently_merged"]: fails.append("merged")
	var sp: Dictionary = Owner.evaluate({"variant": "split", "surface": "battle_phases"})
	if not sp["split_trigger_named"] or sp["merged"] or sp["no_partition"]: fails.append("split")
	var np: Dictionary = Owner.evaluate({"variant": "no_partition", "surface": "combat_report_segments"})
	if np["unpartitioned"] or not np["row_printed_explicitly"]: fails.append("no_partition")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "attacker_defender_groups"})
	if uk["state"] != "unknown" or uk["assumed_partitioned"]: fails.append("unknown")
	var ba: Dictionary = Owner.evaluate({"variant": "both_attacker_defender_hazard", "surface": "attacker_defender_groups"})
	if not ba["single_segment"] or ba["fights_itself"]: fails.append("both_attacker_defender_hazard")
	var rd: Dictionary = Owner.evaluate({"variant": "remainder_dropped_hazard", "surface": "combat_report_segments"})
	if not rd["remainder_segment"] or rd["dropped"] or rd["no_partition"]: fails.append("remainder_dropped_hazard")
	var ub: Dictionary = Owner.evaluate({"variant": "unrowed_boundary_hazard", "surface": "wound_body_part_segments"})
	if not ub["boundary_rowed"] or not ub["partition_set_rowed"] or ub["declared"]: fails.append("unrowed_boundary_hazard")
	var io: Dictionary = Owner.evaluate({"variant": "invented_overlapping_hazard", "surface": "squad_combat_lists"})
	if io["overlapping"] or not io["kind_preserved"]: fails.append("invented_overlapping_hazard")
	var aa: Dictionary = Owner.evaluate({"variant": "arrival_accident", "surface": "attacker_defender_groups"})
	if aa["decided_by_arrival_accident"] or not aa["rule_named"]: fails.append("arrival_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unpartitioned", "partitioned", "disjoint", "overlapping", "nested", "remainder", "merged", "split", "no_partition", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_partitioned"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unpartitioned")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["both_attacker_defender", "remainder_dropped", "unrowed_boundary", "invented_overlapping"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "partitioned_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("attacker_defender_groups", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "attacker_defender_groups"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_93_gate PASS PARTIAL census 45 VERIFY-72-01-F18-12-93-partitioning")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
