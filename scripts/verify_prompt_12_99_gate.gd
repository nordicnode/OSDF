extends SceneTree
## Prompt 12.99 gate. PASS PARTIAL naming
## VERIFY-78-01-F18-12-99-retention, 70.73.
const Owner = preload("res://scripts/combat_retention.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "quota_filled_token", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["retained_subject_evidenced", "retention_source_evidenced", "retention_kind_evidenced", "duration_rule_evidenced", "refresh_trigger_evidenced", "forgetting_trigger_evidenced", "stale_handling_evidenced", "display_rule_evidenced", "recording_evidenced"]:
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
			for fld in ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.73") < 0:
				fails.append("template cited")
	var un: Dictionary = Owner.evaluate({"variant": "unretained", "surface": "battle_announcement_archives"})
	if un["retained"] or un["stale"] or un["no_retention"]: fails.append("unretained")
	var re2: Dictionary = Owner.evaluate({"variant": "retained", "surface": "combat_sparring_reports"})
	if not re2["source_rowed"] or re2["refreshed"]: fails.append("retained")
	var rf: Dictionary = Owner.evaluate({"variant": "refreshed", "surface": "squad_equipment_readiness"})
	if not rf["trigger_rowed"] or rf["stale"] or rf["expired"]: fails.append("refreshed")
	var st: Dictionary = Owner.evaluate({"variant": "stale", "surface": "squad_equipment_readiness"})
	if st["current"] or st["archived"] or not st["handling_named"]: fails.append("stale")
	var dc: Dictionary = Owner.evaluate({"variant": "decaying", "surface": "wound_injury_lists"})
	if dc["forgotten"] or not dc["handling_named"]: fails.append("decaying")
	var fo: Dictionary = Owner.evaluate({"variant": "forgotten", "surface": "combat_sparring_reports"})
	if fo["archived"] or not fo["handling_named"]: fails.append("forgotten")
	var ex: Dictionary = Owner.evaluate({"variant": "expired", "surface": "hostile_casualty_totals"})
	if ex["refreshed"] or not ex["rule_rowed"]: fails.append("expired")
	var ar: Dictionary = Owner.evaluate({"variant": "archived", "surface": "battle_announcement_archives"})
	if ar["forgotten"] or ar["no_retention"] or not ar["handling_named"]: fails.append("archived")
	var nr: Dictionary = Owner.evaluate({"variant": "no_retention", "surface": "battle_announcement_archives"})
	if nr["unretained"] or not nr["row_printed_explicitly"]: fails.append("no_retention")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "battle_announcement_archives"})
	if uk["state"] != "unknown" or uk["assumed_retained"]: fails.append("unknown")
	var sh: Dictionary = Owner.evaluate({"variant": "stale_presented_current_hazard", "surface": "squad_equipment_readiness"})
	if not sh["stale"] or sh["current"] or sh["second_combatant_silent"]: fails.append("stale_presented_current_hazard")
	var ah: Dictionary = Owner.evaluate({"variant": "stale_arrives_archived_hazard", "surface": "battle_announcement_archives"})
	if not ah["stale"] or ah["archived"]: fails.append("stale_arrives_archived_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_source_refresh_hazard", "surface": "wound_injury_lists"})
	if not uh["source_rowed"] or not uh["trigger_rowed"] or uh["retained"]: fails.append("unrowed_source_refresh_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_expiry_hazard", "surface": "hostile_casualty_totals"})
	if ih["expired"] or not ih["state_preserved"]: fails.append("invented_expiry_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "battle_announcement_archives"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unretained", "retained", "refreshed", "stale", "decaying", "forgotten", "expired", "archived", "no_retention", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_retained"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unretained")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["stale_presented_current", "stale_arrives_archived", "unrowed_source_refresh", "invented_expiry"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "retained_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("battle_announcement_archives", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "battle_announcement_archives"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_99_gate PASS PARTIAL census 45 VERIFY-78-01-F18-12-99-retention")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
