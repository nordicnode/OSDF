extends SceneTree
## Prompt 12.95 gate. PASS PARTIAL naming
## VERIFY-74-01-F18-12-95-naming, 70.69.
const Owner = preload("res://scripts/combat_naming.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["labelled_subject_evidenced", "label_source_evidenced", "label_kind_evidenced", "assignment_rule_evidenced", "renaming_trigger_evidenced", "collision_handling_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.69") < 0:
				fails.append("template cited")
	var un: Dictionary = Owner.evaluate({"variant": "unlabelled", "surface": "combatant_labels"})
	if un["labelled"] or un["colliding"] or un["no_label"]: fails.append("unlabelled")
	var la: Dictionary = Owner.evaluate({"variant": "labelled", "surface": "squad_labels"})
	if not la["source_rowed"] or not la["assignment_rowed"]: fails.append("labelled")
	var pr: Dictionary = Owner.evaluate({"variant": "proper", "surface": "combatant_labels"})
	if pr["kind"] != "proper" or pr["generic"] or pr["renamed"]: fails.append("proper")
	var ge: Dictionary = Owner.evaluate({"variant": "generic", "surface": "wound_labels"})
	if ge["kind"] != "generic" or ge["proper"] or ge["descriptive"]: fails.append("generic")
	var de: Dictionary = Owner.evaluate({"variant": "descriptive", "surface": "attack_descriptions"})
	if de["kind"] != "descriptive" or not de["rowed"] or de["numeric"]: fails.append("descriptive")
	var nu: Dictionary = Owner.evaluate({"variant": "numeric", "surface": "battle_report_headings"})
	if nu["kind"] != "numeric" or nu["renamed"] or not nu["basis_named"]: fails.append("numeric")
	var re: Dictionary = Owner.evaluate({"variant": "renamed", "surface": "squad_labels"})
	if not re["trigger_named"] or re["proper"] or re["colliding"]: fails.append("renamed")
	var co: Dictionary = Owner.evaluate({"variant": "colliding", "surface": "combatant_labels"})
	if co["unlabelled"] or not co["handling_named"] or co["no_label"]: fails.append("colliding")
	var nl: Dictionary = Owner.evaluate({"variant": "no_label", "surface": "sparring_labels"})
	if nl["unlabelled"] or not nl["row_printed_explicitly"]: fails.append("no_label")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combatant_labels"})
	if uk["state"] != "unknown" or uk["assumed_labelled"]: fails.append("unknown")
	var sh: Dictionary = Owner.evaluate({"variant": "shared_label_report_hazard", "surface": "combatant_labels"})
	if not sh["identities_distinct"] or sh["merged"] or not sh["report_names_bearer"]: fails.append("shared_label_report_hazard")
	var rr: Dictionary = Owner.evaluate({"variant": "renamed_reverts_generic_hazard", "surface": "combatant_labels"})
	if rr["kind"] != "proper" or rr["generic"] or rr["reverted"]: fails.append("renamed_reverts_generic_hazard")
	var us: Dictionary = Owner.evaluate({"variant": "unrowed_source_rename_hazard", "surface": "wound_labels"})
	if not us["source_rowed"] or not us["trigger_rowed"] or us["assigned"]: fails.append("unrowed_source_rename_hazard")
	var id2: Dictionary = Owner.evaluate({"variant": "invented_descriptive_hazard", "surface": "attack_descriptions"})
	if id2["descriptive"] or not id2["kind_preserved"]: fails.append("invented_descriptive_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combatant_labels"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unlabelled", "labelled", "proper", "generic", "descriptive", "numeric", "renamed", "colliding", "no_label", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_labelled"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unlabelled")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["shared_label_report", "renamed_reverts_generic", "unrowed_source_rename", "invented_descriptive"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "labelled_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combatant_labels", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combatant_labels"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_95_gate PASS PARTIAL census 48 VERIFY-74-01-F18-12-95-naming")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
