extends SceneTree
## Prompt 12.83 gate. PASS PARTIAL naming
## VERIFY-62-01-F18-12-83-correspondence, 70.57.
const Owner = preload("res://scripts/combat_correspondence.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"ambush_family_token",
			"megabeast_arrival_token", "berserk_citizen_token",
			"citizen_death_token", "exhaustion_token",
			"pain_ko_token", "martial_trance_token",
			"night_attack_tokens", "undead_attack_token",
			"citizen_tantrum_token",
			"charge_collision_is_physical",
			"combat_attack_bind", "status_wrestle_bind",
			"attack_bind", "charge_attack_bind",
			"draw_weapon_bind", "inv_drop_bind",
			"throw_bind", "reports_bind",
			"military_equip_bind",
			"squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["mapped_pair_evidenced",
			"mapping_kind_evidenced",
			"mapping_key_evidenced",
			"totality_evidenced",
			"collision_ambiguity_evidenced",
			"inverse_lookup_evidenced",
			"drift_desync_evidenced",
			"reconciliation_evidenced",
			"recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 54 or c["reachable"] != 54 \
			or c["impossible"] != 0 \
			or c["hazards"] != 6:
		fails.append("census 54/54/0/6")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["mapped_pair",
					"mapping_kind",
					"mapping_key",
					"totality_coverage",
					"collision_ambiguity",
					"inverse_lookup",
					"drift_desync",
					"reconciliation_repair",
					"mapping_recording",
					"computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.57") < 0:
				fails.append("template cited")
	for s in Owner.SURFACES:
		var mp: Dictionary = Owner.evaluate(
			{"variant": "mapped", "surface": s})
		if mp["target"] != "rowed_target" \
				or not mp["inverse_agrees"]:
			fails.append("mapped inverse agrees " + s)
		var pm: Dictionary = Owner.evaluate(
			{"variant": "partially_mapped", "surface": s})
		if pm["presented_total"] \
				or not pm["unmapped_named"]:
			fails.append("partial never total " + s)
		var co: Dictionary = Owner.evaluate(
			{"variant": "colliding", "surface": s})
		if co["resolved"] or co["ambiguous"]:
			fails.append("colliding distinct " + s)
		var am: Dictionary = Owner.evaluate(
			{"variant": "ambiguous", "surface": s})
		if am["resolved"] or am["colliding"]:
			fails.append("ambiguous distinct " + s)
		var dr: Dictionary = Owner.evaluate(
			{"variant": "drifted", "surface": s})
		if dr["reconciled"] or dr["desynced"] \
				or not dr["detected"]:
			fails.append("drifted detected " + s)
		var ds: Dictionary = Owner.evaluate(
			{"variant": "desynced", "surface": s})
		if ds["reconciled"] or ds["drifted"] \
				or not ds["detected"]:
			fails.append("desynced detected " + s)
		var rc: Dictionary = Owner.evaluate(
			{"variant": "reconciled", "surface": s})
		if not rc["inverse_agrees"] \
				or not rc["within_rowed_sides"]:
			fails.append("reconciled rowed " + s)
		var orp: Dictionary = Owner.evaluate(
			{"variant": "orphaned", "surface": s})
		if orp["target"] != "" or orp["still_mapped"] \
				or not orp["named"]:
			fails.append("orphaned named " + s)
		var um: Dictionary = Owner.evaluate(
			{"variant": "unmapped", "surface": s})
		if um["target"] != "" or um["no_mapping"]:
			fails.append("unmapped distinct " + s)
		var nm: Dictionary = Owner.evaluate(
			{"variant": "no_mapping", "surface": s})
		if nm["target"] != "" or nm["unmapped"]:
			fails.append("no-mapping distinct " + s)
		var uk: Dictionary = Owner.evaluate(
			{"variant": "unknown", "surface": s})
		if uk["state"] != "unknown" \
				or uk["assumed_mapped"]:
			fails.append("unknown never mapped " + s)
	var wa: Dictionary = Owner.evaluate(
		{"variant": "wrong_attacker",
		"surface": "wound_injury_application"})
	if wa["blamed_non_striker"]:
		fails.append("wound chain true striker")
	var ur: Dictionary = Owner.evaluate(
		{"variant": "untraceable_report",
		"surface": "combat_report_generation"})
	if ur["contradictory_mappings"] != 0:
		fails.append("report traces one blow")
	var tt: Dictionary = Owner.evaluate(
		{"variant": "two_targets",
		"surface": "attack_declaration"})
	if tt["targets"] != 1:
		fails.append("two targets resolved one")
	var id2: Dictionary = Owner.evaluate(
		{"variant": "inverse_disagrees",
		"surface": "blow_resolution"})
	if id2["silently_returned"]:
		fails.append("inverse disagreement refused")
	var dd: Dictionary = Owner.evaluate(
		{"variant": "drift_detected",
		"surface": "death_incapacitation"})
	if dd["repair_beyond_sides"]:
		fails.append("repair within rowed sides")
	var mb: Dictionary = Owner.evaluate(
		{"variant": "missed_blow",
		"surface": "blow_resolution"})
	if mb["wound_invented"]:
		fails.append("missed blow no wound")
	var sp: Dictionary = Owner.evaluate(
		{"variant": "severed_part",
		"surface": "wound_injury_application"})
	if sp["orphaned"]:
		fails.append("severed part mapped owner")
	var fd: Dictionary = Owner.evaluate(
		{"variant": "firer_dead",
		"surface": "weapon_projectile_flight"})
	if fd["attribution_lost"]:
		fails.append("dead firer chain kept")
	var sb: Dictionary = Owner.evaluate(
		{"variant": "simultaneous_blows",
		"surface": "blow_resolution"})
	if sb["merged"] or sb["mappings"] != 2:
		fails.append("simultaneous separate")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["mapped", "unmapped",
				"partially_mapped", "colliding",
				"ambiguous", "drifted",
				"desynced", "reconciled",
				"orphaned", "no_mapping",
				"unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_mapped"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "mapped")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["wound_wrong_attacker",
			"untraceable_report_line",
			"source_two_targets",
			"inverse_disagrees",
			"drift_undetected",
			"partial_presented_total"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "mapped_pair")["ok"]:
		fails.append("unknown surface")
	if Owner.row("attack_declaration", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "attack_declaration"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_83_gate PASS PARTIAL census 54 VERIFY-62-01-F18-12-83-correspondence")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
