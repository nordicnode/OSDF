extends SceneTree
## Prompt 12.80 gate. PASS PARTIAL naming
## VERIFY-59-01-F18-12-80-representation, 70.54.
const Owner = preload("res://scripts/combat_representation.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ucr_sparring_reports",
			"ambush_family_token",
			"megabeast_arrival_token", "berserk_citizen_token",
			"citizen_death_token", "exhaustion_token",
			"pain_ko_token", "martial_trance_token",
			"night_attack_tokens", "undead_attack_token",
			"citizen_tantrum_token",
			"combat_attack_bind", "combat_dodge_bind",
			"combat_chargedef_bind", "attack_bind",
			"charge_attack_bind", "combat_bind",
			"reports_bind", "unitview_gen_combat_bind",
			"palette_rgb"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["glyph_colour_form_evidenced",
			"report_notation_evidenced",
			"wound_encoding_evidenced",
			"abbreviation_evidenced",
			"legacy_decoding_evidenced",
			"fidelity_evidenced",
			"parsing_evidenced",
			"display_stored_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 40 or c["reachable"] != 39 \
			or c["impossible"] != 1 \
			or c["hazards"] != 4:
		fails.append("census 40/39/1/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				if s != "attack_and_defence_resolution" \
						or f != "notation_syntax":
					fails.append("impossible only resolution notation")
				continue
			for fld in ["represented_subject",
					"representation_medium_form",
					"encoding_scheme",
					"notation_syntax",
					"canonical_form",
					"fidelity_loss_ambiguity",
					"parsing_decoding",
					"display_vs_stored_divergence",
					"format_versioning_migration",
					"representation_recording",
					"computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.54") < 0:
				fails.append("template cited")
	for s in Owner.SURFACES:
		var ex: Dictionary = Owner.evaluate(
			{"variant": "exact", "surface": s})
		if not ex["presented_exact"] or ex["lossy"]:
			fails.append("exact " + s)
		for v in ["approximate", "lossy"]:
			var ap: Dictionary = Owner.evaluate(
				{"variant": v, "surface": s})
			if ap["presented_exact"]:
				fails.append(v + " never exact " + s)
		var am: Dictionary = Owner.evaluate(
			{"variant": "ambiguous", "surface": s})
		if am["silently_resolved"]:
			fails.append("ambiguous unresolved " + s)
		var un: Dictionary = Owner.evaluate(
			{"variant": "unparseable", "surface": s})
		if un["accepted"]:
			fails.append("unparseable refused " + s)
		var dp: Dictionary = Owner.evaluate(
			{"variant": "display_only", "surface": s})
		if dp["written_to_stored"] or not dp["displayed"]:
			fails.append("display-only not stored " + s)
		var st: Dictionary = Owner.evaluate(
			{"variant": "stored_only", "surface": s})
		if st["displayed"] or not st["stored"]:
			fails.append("stored-only not displayed " + s)
		var mg: Dictionary = Owner.evaluate(
			{"variant": "migrated", "surface": s})
		if mg["read_under_legacy"]:
			fails.append("migrated not legacy-read " + s)
		var lg: Dictionary = Owner.evaluate(
			{"variant": "legacy", "surface": s})
		if lg["silently_upgraded"] or lg["dropped"]:
			fails.append("legacy kept legacy " + s)
		var nr: Dictionary = Owner.evaluate(
			{"variant": "no_representation", "surface": s})
		if nr["glyph"] != "" or nr["text"] != "" \
				or nr["colour"] != "" or nr["record"] != "":
			fails.append("no-representation no fields " + s)
		var uk: Dictionary = Owner.evaluate(
			{"variant": "unknown", "surface": s})
		if uk["state"] != "unknown" \
				or uk["silently_resolved"] \
				or uk["presented_exact"]:
			fails.append("unknown never resolved " + s)
	var ab: Dictionary = Owner.evaluate(
		{"variant": "abbreviated_severity",
		"surface": "combat_report_generation"})
	if ab["render_identical"] or not ab["marked_lossy"]:
		fails.append("abbreviated severity identical")
	var sl: Dictionary = Owner.evaluate(
		{"variant": "sparring_live",
		"surface": "sparring_and_live_combat_display"})
	if sl["ambiguous"]:
		fails.append("sparring live ambiguous")
	var dd: Dictionary = Owner.evaluate(
		{"variant": "display_diverge",
		"surface": "wound_infliction"})
	if dd["diverges"] or dd["written_to_stored"]:
		fails.append("display diverges stored")
	var lw: Dictionary = Owner.evaluate(
		{"variant": "legacy_wrong",
		"surface": "combat_report_generation"})
	if lw["wrong_combatant"] or lw["silently_upgraded"]:
		fails.append("legacy wrong combatant")
	for b in ["encode", "render", "parse",
			"save", "load", "migrate"]:
		for st2 in ["exact", "approximate", "lossy",
				"ambiguous", "unparseable",
				"display_only", "stored_only",
				"migrated", "legacy",
				"no_representation", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_silently_resolved"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "exact")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["abbreviated_severity_identical",
			"sparring_live_ambiguous",
			"display_stored_diverge",
			"legacy_wrong_combatant"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "represented_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("wound_infliction", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "wound_infliction"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_80_gate PASS PARTIAL census 40 VERIFY-59-01-F18-12-80-representation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
