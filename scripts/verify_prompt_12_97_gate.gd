extends SceneTree
## Prompt 12.97 gate. PASS PARTIAL naming
## VERIFY-76-01-F18-12-97-scope, 70.71.
const Owner = preload("res://scripts/combat_scope.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "setup_local_cursor_binds_only"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["scoped_subject_evidenced", "scope_source_evidenced", "scope_kind_evidenced", "inclusion_rule_evidenced", "exclusion_rule_evidenced", "scope_change_trigger_evidenced", "nested_handling_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.71") < 0:
				fails.append("template cited")
	var un: Dictionary = Owner.evaluate({"variant": "unscoped", "surface": "combatant_listings"})
	if un["global"] or un["nested"] or un["no_scope"]: fails.append("unscoped")
	var gl: Dictionary = Owner.evaluate({"variant": "global", "surface": "attack_defence_listings"})
	if gl["kind"] != "global" or gl["local"] or gl["conditional"]: fails.append("global")
	var lo: Dictionary = Owner.evaluate({"variant": "local", "surface": "wound_listings"})
	if lo["kind"] != "local" or lo["global"] or lo["conditional"]: fails.append("local")
	var co: Dictionary = Owner.evaluate({"variant": "conditional", "surface": "squad_order_entries"})
	if co["kind"] != "conditional" or co["global"] or co["included"]: fails.append("conditional")
	var inc: Dictionary = Owner.evaluate({"variant": "included", "surface": "combat_report_entries"})
	if inc["excluded"] or not inc["inclusion_rowed"]: fails.append("included")
	var ex: Dictionary = Owner.evaluate({"variant": "excluded", "surface": "combat_report_entries"})
	if ex["kind"] != "excluded" or ex["included"] or ex["ambiguous"]: fails.append("excluded")
	var ne: Dictionary = Owner.evaluate({"variant": "nested", "surface": "squad_order_entries"})
	if ne["unscoped"] or not ne["handling_named"]: fails.append("nested")
	var am: Dictionary = Owner.evaluate({"variant": "ambiguous", "surface": "attack_defence_listings"})
	if am["excluded"] or am["no_scope"] or not am["handling_named"]: fails.append("ambiguous")
	var ns: Dictionary = Owner.evaluate({"variant": "no_scope", "surface": "combatant_listings"})
	if ns["unscoped"] or not ns["row_printed_explicitly"]: fails.append("no_scope")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combatant_listings"})
	if uk["state"] != "unknown" or uk["assumed_global"]: fails.append("unknown")
	var gh: Dictionary = Owner.evaluate({"variant": "global_local_inherit_hazard", "surface": "attack_defence_listings"})
	if gh["kind"] != "local" or gh["global"] or gh["inherited"]: fails.append("global_local_inherit_hazard")
	var sr: Dictionary = Owner.evaluate({"variant": "scope_changed_reverts_hazard", "surface": "squad_order_entries"})
	if not sr["changed"] or sr["reverted"]: fails.append("scope_changed_reverts_hazard")
	var us: Dictionary = Owner.evaluate({"variant": "unrowed_source_trigger_hazard", "surface": "wound_listings"})
	if not us["source_rowed"] or not us["trigger_rowed"] or us["scoped"]: fails.append("unrowed_source_trigger_hazard")
	var ie: Dictionary = Owner.evaluate({"variant": "invented_excluded_hazard", "surface": "combat_report_entries"})
	if ie["excluded"] or not ie["kind_preserved"]: fails.append("invented_excluded_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combatant_listings"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unscoped", "global", "local", "conditional", "included", "excluded", "nested", "ambiguous", "no_scope", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_global"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unscoped")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["global_local_inherit", "scope_changed_reverts", "unrowed_source_trigger", "invented_excluded"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "scoped_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combatant_listings", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combatant_listings"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_97_gate PASS PARTIAL census 45 VERIFY-76-01-F18-12-97-scope")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
