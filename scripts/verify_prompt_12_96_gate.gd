extends SceneTree
## Prompt 12.96 gate. PASS PARTIAL naming
## VERIFY-75-01-F18-12-96-classification, 70.70.
const Owner = preload("res://scripts/combat_classification.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["classified_subject_evidenced", "class_source_evidenced", "class_kind_evidenced", "assignment_rule_evidenced", "reclassification_trigger_evidenced", "overlapping_handling_evidenced", "display_rule_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 48 or c["reachable"] != 48 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 48/48/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.70") < 0:
				fails.append("template cited")
	var un: Dictionary = Owner.evaluate({"variant": "unclassified", "surface": "combat_participant_entries"})
	if un["classified"] or un["overlapping"] or un["no_class"]: fails.append("unclassified")
	var cl: Dictionary = Owner.evaluate({"variant": "classified", "surface": "attack_entries"})
	if not cl["source_rowed"] or not cl["assignment_rowed"]: fails.append("classified")
	var si: Dictionary = Owner.evaluate({"variant": "single", "surface": "weapon_entries"})
	if si["kind"] != "single" or si["multiple"] or si["reclassified"]: fails.append("single")
	var mu: Dictionary = Owner.evaluate({"variant": "multiple", "surface": "combat_participant_entries"})
	if mu["kind"] != "multiple" or mu["single"] or mu["overlapping"]: fails.append("multiple")
	var ov: Dictionary = Owner.evaluate({"variant": "overlapping", "surface": "wound_entries"})
	if ov["kind"] != "overlapping" or ov["unclassified"] or not ov["handling_named"]: fails.append("overlapping")
	var re: Dictionary = Owner.evaluate({"variant": "reclassified", "surface": "armour_entries"})
	if not re["trigger_named"] or re["single"] or re["excluded"]: fails.append("reclassified")
	var ex: Dictionary = Owner.evaluate({"variant": "excluded", "surface": "combat_report_entries"})
	if ex["kind"] != "excluded" or ex["assigned"] or ex["ambiguous"]: fails.append("excluded")
	var am: Dictionary = Owner.evaluate({"variant": "ambiguous", "surface": "attack_entries"})
	if am["excluded"] or am["no_class"] or not am["handling_named"]: fails.append("ambiguous")
	var nc: Dictionary = Owner.evaluate({"variant": "no_class", "surface": "weapon_entries"})
	if nc["unclassified"] or not nc["row_printed_explicitly"]: fails.append("no_class")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combat_participant_entries"})
	if uk["state"] != "unknown" or uk["assumed_classified"]: fails.append("unknown")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_single_multiple_overlap_hazard", "surface": "combat_participant_entries"})
	if ih["kind"] != "multiple" or ih["single"] or ih["overlap_silent"]: fails.append("invented_single_multiple_overlap_hazard")
	var rr: Dictionary = Owner.evaluate({"variant": "reclassified_reverts_former_hazard", "surface": "armour_entries"})
	if not rr["reclassified"] or rr["single"] or rr["reverted"]: fails.append("reclassified_reverts_former_hazard")
	var us: Dictionary = Owner.evaluate({"variant": "unrowed_source_reclassify_hazard", "surface": "wound_entries"})
	if not us["source_rowed"] or not us["trigger_rowed"] or us["assigned"]: fails.append("unrowed_source_reclassify_hazard")
	var ie: Dictionary = Owner.evaluate({"variant": "invented_excluded_hazard", "surface": "combat_report_entries"})
	if ie["excluded"] or not ie["kind_preserved"]: fails.append("invented_excluded_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combat_participant_entries"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unclassified", "classified", "single", "multiple", "overlapping", "reclassified", "excluded", "ambiguous", "no_class", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_classified"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unclassified")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["invented_single_multiple_overlap", "reclassified_reverts_former", "unrowed_source_reclassify", "invented_excluded"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "classified_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("weapon_entries", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "weapon_entries"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_96_gate PASS PARTIAL census 48 VERIFY-75-01-F18-12-96-classification")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
