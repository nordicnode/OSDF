extends SceneTree
## Prompt 12.84 gate. PASS PARTIAL naming
## VERIFY-63-01-F18-12-84-granularity, 70.58.
const Owner = preload("res://scripts/combat_granularity.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in [
			"token_count_339",
			"ambush_family_token",
			"megabeast_arrival_token",
			"berserk_citizen_token",
			"citizen_death_token",
			"exhaustion_token", "pain_ko_token",
			"martial_trance_token",
			"night_attack_tokens",
			"undead_attack_token",
			"citizen_tantrum_token",
			"zoom_binds_display_only",
			"combat_attack_bind",
			"status_wrestle_bind", "attack_bind",
			"charge_attack_bind", "look_bind",
			"draw_weapon_bind", "reports_bind",
			"military_equip_bind",
			"squads_kill_bind", "unitlist_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in [
			"granular_subject_evidenced",
			"level_evidenced",
			"unit_of_account_evidenced",
			"quantisation_evidenced",
			"threshold_evidenced",
			"promotion_demotion_evidenced",
			"detail_loss_evidenced",
			"detail_invention_evidenced",
			"cross_scale_evidenced",
			"recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 60 or c["reachable"] != 60 \
			or c["impossible"] != 0 \
			or c["hazards"] != 6:
		fails.append("census 60/60/0/6")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["granular_subject",
					"granularity_level",
					"unit_of_account",
					"quantisation_rounding",
					"aggregation_threshold",
					"promotion_demotion_trigger",
					"detail_loss_coarsening",
					"detail_invention_refinement",
					"cross_scale_consistency",
					"granularity_recording",
					"computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.58") < 0:
				fails.append("template cited")
	for s in Owner.SURFACES:
		var fi: Dictionary = Owner.evaluate(
			{"variant": "fine", "surface": s})
		if fi["coarse"] or not fi["exact"]:
			fails.append("fine distinct " + s)
		var co: Dictionary = Owner.evaluate(
			{"variant": "coarse", "surface": s})
		if co["fine"] or co["presented_fine"]:
			fails.append("coarse never fine " + s)
		var mx: Dictionary = Owner.evaluate(
			{"variant": "mixed", "surface": s})
		if mx["promoted"] or not mx["levels_named"]:
			fails.append("mixed distinct " + s)
		var pr: Dictionary = Owner.evaluate(
			{"variant": "promoted", "surface": s})
		if pr["demoted"] or not pr["trigger_rowed"]:
			fails.append("promoted rowed " + s)
		var de: Dictionary = Owner.evaluate(
			{"variant": "demoted", "surface": s})
		if de["promoted"] or de["lossy"]:
			fails.append("demoted distinct " + s)
		var qu: Dictionary = Owner.evaluate(
			{"variant": "quantised", "surface": s})
		if qu["rounded"] or qu["exact"] \
				or qu["remainder_kept_and_spent"]:
			fails.append("quantised distinct " + s)
		var ro: Dictionary = Owner.evaluate(
			{"variant": "rounded", "surface": s})
		if ro["truncated"] or ro["exact"]:
			fails.append("rounded distinct " + s)
		var tr: Dictionary = Owner.evaluate(
			{"variant": "truncated", "surface": s})
		if tr["rounded"] or tr["exact"]:
			fails.append("truncated distinct " + s)
		var lo: Dictionary = Owner.evaluate(
			{"variant": "lossy", "surface": s})
		if lo["lossless"] or lo["demoted"] \
				or not lo["recoverability_named"]:
			fails.append("lossy named " + s)
		var ng: Dictionary = Owner.evaluate(
			{"variant": "no_granularity", "surface": s})
		if ng["coarse"]:
			fails.append("no-granularity distinct " + s)
		var uk: Dictionary = Owner.evaluate(
			{"variant": "unknown", "surface": s})
		if uk["state"] != "unknown" \
				or uk["assumed_fine"]:
			fails.append("unknown never fine " + s)
	var sd: Dictionary = Owner.evaluate(
		{"variant": "squad_double_count",
		"surface": "squad_orders_stationing"})
	if sd["double_counted"]:
		fails.append("member counted once")
	var wr: Dictionary = Owner.evaluate(
		{"variant": "wound_rounded_away",
		"surface": "wound_body_part_damage"})
	if wr["failed_without_warning"]:
		fails.append("wound remainder carried")
	var gk: Dictionary = Owner.evaluate(
		{"variant": "grouped_killing_blow",
		"surface": "combat_reports"})
	if gk["hidden"]:
		fails.append("killing blow traceable")
	var rc: Dictionary = Owner.evaluate(
		{"variant": "refined_contradicts",
		"surface": "engagement_attack_resolution"})
	if rc["silently_presented"]:
		fails.append("contradiction detected")
	var rr: Dictionary = Owner.evaluate(
		{"variant": "rerolled_detail",
		"surface": "armour_weapon_interaction"})
	if rr["rerolled"]:
		fails.append("detail seeded stable")
	var ut: Dictionary = Owner.evaluate(
		{"variant": "unrowed_trigger",
		"surface": "death_incapacitation"})
	if ut["transition_applied"]:
		fails.append("unrowed trigger refused")
	var sw: Dictionary = Owner.evaluate(
		{"variant": "squad_whole_members",
		"surface": "squad_orders_stationing"})
	if not sw["reconciles"]:
		fails.append("squad whole reconciles")
	var pw: Dictionary = Owner.evaluate(
		{"variant": "part_reported_whole",
		"surface": "wound_body_part_damage"})
	if not pw["levels_named"]:
		fails.append("part whole levels named")
	var gr: Dictionary = Owner.evaluate(
		{"variant": "grouped_report",
		"surface": "combat_reports"})
	if gr["killing_blow_hidden"]:
		fails.append("grouped report traceable")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["fine", "coarse", "mixed",
				"promoted", "demoted", "quantised",
				"rounded", "truncated", "lossy",
				"no_granularity", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_fine"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "fine")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["squad_double_count",
			"wound_rounded_away",
			"grouped_killing_blow_hidden",
			"refined_contradicts_coarse",
			"rerolled_detail",
			"unrowed_trigger_loss"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "granular_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combat_reports", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_reports"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_84_gate PASS PARTIAL census 60 VERIFY-63-01-F18-12-84-granularity")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
