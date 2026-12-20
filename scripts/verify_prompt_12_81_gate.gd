extends SceneTree
## Prompt 12.81 gate. PASS PARTIAL naming
## VERIFY-60-01-F18-12-81-dependency, 70.55.
const Owner = preload("res://scripts/combat_dependency.gd")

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
			"combat_attack_bind", "combat_dodge_bind",
			"combat_chargedef_bind", "status_wrestle_bind",
			"attack_bind", "charge_attack_bind",
			"combat_bind", "reports_bind",
			"military_bind", "squads_kill_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["prerequisite_evidenced",
			"dependency_kind_evidenced",
			"satisfaction_evidenced",
			"blocking_evidenced",
			"cascade_evidenced",
			"cycle_evidenced",
			"waiver_evidenced",
			"recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 50 or c["reachable"] != 49 \
			or c["impossible"] != 1 \
			or c["hazards"] != 5:
		fails.append("census 50/49/1/5")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				if s != "combat_report_record_dependents" \
						or f != "dependency_cycle":
					fails.append("impossible only report cycle")
				continue
			for fld in ["dependent_subject",
					"prerequisite_requirement",
					"dependency_kind",
					"satisfaction_state",
					"blocking_waiting",
					"unblocking_trigger",
					"cascade_on_prerequisite_loss",
					"dependency_cycle",
					"waiver_substitution",
					"dependency_recording",
					"computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.55") < 0:
				fails.append("template cited")
	for s in Owner.SURFACES:
		var sat: Dictionary = Owner.evaluate(
			{"variant": "satisfied", "surface": s})
		if not sat["proceeds"] or sat["waived"]:
			fails.append("satisfied " + s)
		var un: Dictionary = Owner.evaluate(
			{"variant": "unsatisfied", "surface": s})
		if un["proceeds"] or not un["blocked"]:
			fails.append("unsatisfied blocks " + s)
		var pa: Dictionary = Owner.evaluate(
			{"variant": "partially_satisfied", "surface": s})
		if pa["proceeds"] or pa["presented_satisfied"]:
			fails.append("partial never satisfied " + s)
		var bl: Dictionary = Owner.evaluate(
			{"variant": "blocked", "surface": s})
		if bl["proceeds"]:
			fails.append("blocked never proceeds " + s)
		for v in ["waived", "substituted"]:
			var wv: Dictionary = Owner.evaluate(
				{"variant": v, "surface": s})
			if not wv["proceeds"] \
					or wv["originally_satisfied"]:
				fails.append(v + " not original " + s)
		var cy: Dictionary = Owner.evaluate(
			{"variant": "cyclic", "surface": s})
		if cy["proceeds"] or cy["merely_waiting"] \
				or not cy["detected"]:
			fails.append("cyclic detected " + s)
		var br: Dictionary = Owner.evaluate(
			{"variant": "broken", "surface": s})
		if br["proceeds"] or br["merely_waiting"] \
				or not br["cascade_recorded"]:
			fails.append("broken cascade " + s)
		var nd: Dictionary = Owner.evaluate(
			{"variant": "no_dependency", "surface": s})
		if nd["prerequisite"] != "" or nd["blocked"] \
				or not nd["proceeds"]:
			fails.append("no-dependency distinct " + s)
		var uk: Dictionary = Owner.evaluate(
			{"variant": "unknown", "surface": s})
		if uk["state"] != "unknown" \
				or uk["assumed_satisfied"] \
				or uk["proceeds"]:
			fails.append("unknown never satisfied " + s)
	var se: Dictionary = Owner.evaluate(
		{"variant": "strike_early",
		"surface": "attack_initiation"})
	if se["strike_lands"] or se["proceeds"]:
		fails.append("strike before prerequisites")
	var bc: Dictionary = Owner.evaluate(
		{"variant": "blocked_clears",
		"surface": "follow_up_grapple_incapacitation"})
	if not bc["proceeds"] \
			or bc["unblocked_without_trigger"]:
		fails.append("blocked clears on trigger")
	var dm: Dictionary = Owner.evaluate(
		{"variant": "death_mid_exchange",
		"surface": "combat_report_record_dependents"})
	if not dm["cascade"] \
			or dm["dependents_broken_silently"]:
		fails.append("death cascade")
	var mw: Dictionary = Owner.evaluate(
		{"variant": "mutual_wait",
		"surface": "combat_persistence_and_transfer"})
	if mw["silent_deadlock"] or not mw["detected"]:
		fails.append("mutual wait deadlock")
	var wu: Dictionary = Owner.evaluate(
		{"variant": "waiver_ungranted",
		"surface": "attack_initiation"})
	if wu["waiver_accepted"] \
			or not wu["prerequisite_stands"]:
		fails.append("waiver ungranted refused")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["satisfied", "unsatisfied",
				"partially_satisfied", "blocked",
				"waived", "substituted",
				"cyclic", "broken",
				"no_dependency", "unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not p["preserved"] \
					or p["represented_as"] != st2 \
					or p["unknown_assumed_satisfied"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "satisfied")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["strike_before_prerequisites",
			"blocked_never_unblocks",
			"death_mid_exchange_no_cascade",
			"mutual_wait_deadlock",
			"waiver_ungranted_actor"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "dependent_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("attack_initiation", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "attack_initiation"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_81_gate PASS PARTIAL census 50 VERIFY-60-01-F18-12-81-dependency")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
