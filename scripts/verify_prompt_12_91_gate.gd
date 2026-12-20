extends SceneTree
## Prompt 12.91 gate. PASS PARTIAL naming
## VERIFY-70-01-F18-12-91-allocation, 70.65.
const Owner = preload("res://scripts/combat_allocation.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_equip_bind", "military_ammunition_bind", "military_add_armor_bind", "military_add_shield_bind", "military_add_weapon_bind", "squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["allocated_subject_evidenced", "recipient_pool_evidenced", "share_quota_evidenced", "allocation_rule_evidenced", "reallocation_evidenced", "remainder_evidenced", "over_allocation_evidenced", "recording_evidenced"]:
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
			for fld in ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.65") < 0:
				fails.append("template cited")
	var un: Dictionary = Owner.evaluate({"variant": "unallocated", "surface": "attack_defence_resolution"})
	if un["allocated"] or un["remainder"] or un["no_allocation"]: fails.append("unallocated")
	var al: Dictionary = Owner.evaluate({"variant": "allocated", "surface": "ammunition_equipment_issue"})
	if not al["rule_rowed"] or not al["quota_rowed"]: fails.append("allocated")
	var sh: Dictionary = Owner.evaluate({"variant": "shared", "surface": "squad_order_station_assignment"})
	if sh["over_allocated"]: fails.append("shared")
	var ro: Dictionary = Owner.evaluate({"variant": "rotated", "surface": "attack_defence_resolution"})
	if not ro["rotation_rowed"] or not ro["period_named"]: fails.append("rotated")
	var re: Dictionary = Owner.evaluate({"variant": "reallocated", "surface": "squad_order_station_assignment"})
	if not re["trigger_named"] or not re["old_quota_release_named"]: fails.append("reallocated")
	var rm: Dictionary = Owner.evaluate({"variant": "remainder", "surface": "ammunition_equipment_issue"})
	if rm["unallocated"] or not rm["handling_named"]: fails.append("remainder")
	var oa: Dictionary = Owner.evaluate({"variant": "over_allocated", "surface": "ammunition_equipment_issue"})
	if oa["shared"] or not oa["excess_fate_named"] or oa["silently_withdrawn"]: fails.append("over_allocated")
	var wd: Dictionary = Owner.evaluate({"variant": "withdrawn", "surface": "wound_bleeding_application"})
	if not wd["released_share_destination_named"]: fails.append("withdrawn")
	var na: Dictionary = Owner.evaluate({"variant": "no_allocation", "surface": "combat_report_generation"})
	if na["unallocated"] or not na["row_printed_explicitly"]: fails.append("no_allocation")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "attack_defence_resolution"})
	if uk["state"] != "unknown" or uk["assumed_allocated"]: fails.append("unknown")
	var ao: Dictionary = Owner.evaluate({"variant": "all_shares_one", "surface": "attack_defence_resolution"})
	if ao["all_to_one"] or not ao["rotation_where_rowed"]: fails.append("all_shares_one")
	var am: Dictionary = Owner.evaluate({"variant": "ammo_over_allocated", "surface": "ammunition_equipment_issue"})
	if am["silently_withdrawn"] or not am["excess_fate_named"]: fails.append("ammo_over_allocated")
	var ur: Dictionary = Owner.evaluate({"variant": "unrowed_recipient", "surface": "squad_order_station_assignment"})
	if ur["declared_unrowed"]: fails.append("unrowed_recipient")
	var ir: Dictionary = Owner.evaluate({"variant": "invented_rotation", "surface": "attack_defence_resolution"})
	if ir["rotated_unrowed"]: fails.append("invented_rotation")
	var aa: Dictionary = Owner.evaluate({"variant": "arrival_accident", "surface": "attack_defence_resolution"})
	if aa["decided_by_arrival_accident"] or not aa["rule_named"]: fails.append("arrival_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unallocated", "allocated", "shared", "rotated", "reallocated", "remainder", "over_allocated", "withdrawn", "no_allocation", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_allocated"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unallocated")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["all_shares_one_combatant", "ammunition_over_allocated", "unrowed_allocation_recipient", "invented_rotation"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "allocated_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("attack_defence_resolution", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "attack_defence_resolution"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_91_gate PASS PARTIAL census 45 VERIFY-70-01-F18-12-91-allocation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
