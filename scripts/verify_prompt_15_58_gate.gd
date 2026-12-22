extends SceneTree
## Prompt 15.58 gate PARTIAL: look-panel
## escalation forms census 5 surfaces x 9
## escalation forms x 4 transitions
## (trigger/step/peak/de_escalate)
## = 180 rowed + 0 impossible, full 70.75 tuple
## per row; escalated subjects only a rowed
## cursor entry, detail entry, description line,
## status line or navigation entry, escalation
## sources only cursor designation, panel
## category, detail state or a navigation
## category, kind, threshold and step named in
## words, case watching, triggered, escalating,
## peak, de-escalating, resolved or suppressed
## only under rowed threshold, step, ceiling
## and de-escalation rules, escalating only by
## rowed rule, resolved never peak, suppressed
## never dormant, peak escalation for a resolved
## cursor entry while a second case shares that
## escalation never occurs, suppressed escalation
## never returns as dormant on reload where no
## dormancy was rowed, no-escalation never
## dormant, persistence exact.
## Earlier escalation owners report and scheduler
## re-validated preserved; distinct file/class,
## no collision.
## VERIFY-80-01-F21-15-58-escalation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_escalation_table_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append(
			"validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			for t in L.TRANSITIONS:
				var v = L.resolve(s, f, t)["verdict"]
				if v == "rowed":
					rowed += 1
				elif v == "impossible":
					impossible += 1
	lines.append("surfaces=%d forms=%d transitions=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), L.TRANSITIONS.size(), rowed, impossible])
	if rowed != 180 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["dormant", "watching", "triggered", "escalating", "peak", "de_escalating", "resolved", "suppressed", "no_escalation"]:
		if L.escalation({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["resolved_peak_second_case_shares",
			"suppressed_dormant_no_dormancy_reload",
			"escalated_unrowed_source",
			"stepped_unrowed_trigger",
			"ceiling_invented_contrary_rows",
			"resolved_presented_peak",
			"suppressed_presented_dormant",
			"no_escalation_presented_dormant",
			"escalation_invented_none_triggered",
			"escalation_display_accident",
			"triggered_presented_dormant",
			"suppressed_presented_resolved"]:
		if L.escalation({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.escalation(
			{"unknown_escalation": true})[
			"unknown_assumed_dormant"] \
			or L.escalation({"no_escalation": true})[
			"pool"] != "no escalation" \
			or L.escalation({"triggered": true})[
			"triggered_dormant_same"] \
			or L.escalation({"resolved": true})[
			"resolved_peak_presented_same"] \
			or L.escalation({"suppressed": true})[
			"suppressed_dormant_presented_same"] \
			or L.escalation({"no_escalation": true})[
			"no_escalation_dormant_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-escalation/variant distinct")
	if L.escalation_event("watching")[
			"verdict"] != "watching" \
			or L.escalation_event("triggering")[
			"verdict"] != "triggered" \
			or L.escalation_event("escalating")[
			"verdict"] != "escalating" \
			or L.escalation_event("stepping")[
			"verdict"] != "escalating" \
			or L.escalation_event("peaking")[
			"verdict"] != "peak" \
			or L.escalation_event("de_escalating")[
			"verdict"] != "de_escalating" \
			or L.escalation_event("resolving")[
			"verdict"] != "resolved" \
			or L.escalation_event("suppressing")[
			"verdict"] != "suppressed" \
			or L.escalation_event("displaying")[
			"verdict"] != "displayed" \
			or L.escalation_event("withholding")[
			"verdict"] != "dormant":
		fails += 1; lines.append("events")
	if L.escalation_boundary("suppressed",
			"save_load")["suppressed_dormant_by_boundary"] \
			or L.escalation_boundary("unknown",
			"transfer")["unknown_assumed_dormant_by_boundary"] \
			or L.escalation_boundary("resolved",
			"transform")["resolved_peak_by_boundary"] \
			or L.escalation_boundary("no_escalation",
			"transfer")["no_escalation_dormant_by_boundary"] \
			or L.escalation_boundary("escalating",
			"save_load")["escalation_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_exception_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.57 neighbour")
	var B = load(
		"res://scripts/look_panel_retention_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.56 neighbour")
	var C = load(
		"res://scripts/look_panel_signalling_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.55 neighbour")
	var D = load(
		"res://scripts/report_escalation_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report escalation owner preserved")
	var E = load(
		"res://scripts/scheduler_escalation_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler escalation owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-80-01-F21-15-58-escalation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_58_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
