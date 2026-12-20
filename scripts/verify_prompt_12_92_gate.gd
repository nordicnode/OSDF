extends SceneTree
## Prompt 12.92 gate. PASS PARTIAL naming
## VERIFY-71-01-F18-12-92-aggregation, 70.66.
const Owner = preload("res://scripts/combat_aggregation_forms.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_equip_bind", "military_ammunition_bind", "squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["aggregated_subject_evidenced", "member_set_evidenced", "aggregation_kind_evidenced", "grouping_key_evidenced", "inclusion_evidenced", "weighting_evidenced", "empty_group_evidenced", "overflow_rounding_evidenced", "disaggregation_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 60 or c["reachable"] != 60 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 60/60/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_rounding_handling", "disaggregation_rule", "aggregation_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.66") < 0:
				fails.append("template cited")
	var un: Dictionary = Owner.evaluate({"variant": "unaggregated", "surface": "squad_creature_counts"})
	if un["aggregated"] or un["empty_group"] or un["no_aggregation"]: fails.append("unaggregated")
	var ag: Dictionary = Owner.evaluate({"variant": "aggregated", "surface": "ammunition_totals"})
	if not ag["kind_rowed"] or not ag["member_set_rowed"]: fails.append("aggregated")
	var gr: Dictionary = Owner.evaluate({"variant": "grouped", "surface": "combat_report_groupings"})
	if not gr["grouping_key_named"] or gr["weighted"]: fails.append("grouped")
	var we: Dictionary = Owner.evaluate({"variant": "weighted", "surface": "wound_kill_tallies"})
	if not we["weighting_named"] or we["grouped_only"]: fails.append("weighted")
	var eg: Dictionary = Owner.evaluate({"variant": "empty_group", "surface": "casualty_readouts"})
	if eg["unaggregated"] or not eg["handling_named"]: fails.append("empty_group")
	var ov: Dictionary = Owner.evaluate({"variant": "overflowed", "surface": "ammunition_totals"})
	if not ov["bound_named"] or ov["silently_overflowed"]: fails.append("overflowed")
	var rd: Dictionary = Owner.evaluate({"variant": "rounded", "surface": "casualty_readouts"})
	if not rd["rounding_named"] or rd["silently_rounded"]: fails.append("rounded")
	var di: Dictionary = Owner.evaluate({"variant": "disaggregated", "surface": "armour_weapon_summaries"})
	if not di["member_set_restored"] or di["no_aggregation"]: fails.append("disaggregated")
	var na: Dictionary = Owner.evaluate({"variant": "no_aggregation", "surface": "combat_report_groupings"})
	if na["unaggregated"] or not na["row_printed_explicitly"]: fails.append("no_aggregation")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "squad_creature_counts"})
	if uk["state"] != "unknown" or uk["assumed_aggregated"]: fails.append("unknown")
	var cs: Dictionary = Owner.evaluate({"variant": "count_summed_hazard", "surface": "squad_creature_counts"})
	if not cs["kind_preserved"] or cs["summed_where_count"]: fails.append("count_summed_hazard")
	var aw: Dictionary = Owner.evaluate({"variant": "average_wrong_members_hazard", "surface": "casualty_readouts"})
	if not aw["member_set_respected"] or aw["wrong_members_averaged"]: fails.append("average_wrong_members_hazard")
	var sr: Dictionary = Owner.evaluate({"variant": "silent_rounding_hazard", "surface": "wound_kill_tallies"})
	if not sr["rounding_reported"] or not sr["overflow_reported"]: fails.append("silent_rounding_hazard")
	var nd: Dictionary = Owner.evaluate({"variant": "no_disaggregation_hazard", "surface": "armour_weapon_summaries"})
	if not nd["disaggregates_where_rowed"] or not nd["member_set_restored"]: fails.append("no_disaggregation_hazard")
	var aa: Dictionary = Owner.evaluate({"variant": "arrival_accident", "surface": "squad_creature_counts"})
	if aa["decided_by_arrival_accident"] or not aa["rule_named"]: fails.append("arrival_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unaggregated", "aggregated", "grouped", "weighted", "empty_group", "overflowed", "rounded", "disaggregated", "no_aggregation", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_aggregated"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unaggregated")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["count_summed", "average_wrong_members", "silent_rounding_overflow", "no_disaggregation"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "aggregated_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("squad_creature_counts", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "squad_creature_counts"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_92_gate PASS PARTIAL census 60 VERIFY-71-01-F18-12-92-aggregation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
