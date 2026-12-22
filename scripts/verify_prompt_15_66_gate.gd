extends SceneTree
## Prompt 15.66 gate PARTIAL: look-panel sanction
## forms census 5 surfaces x 9 sanction forms x 3
## transitions (unsanctioned/sanctioned/remission)
## = 135 rowed + 0 impossible, full 70.83 tuple
## per row; sanctioned subjects only a rowed look
## entry, tile listing, unit or item entry,
## building entry or detail line, authorities only
## the sanctioning look designation, a panel
## category, a listing state or a detail state,
## sanction trigger, sanction kind, severity or
## amount, sanction duration and remission rule
## named in words, case charged, sanctioned,
## serving, remitted, expired, escalated or
## dismissed only under rowed trigger, kind,
## severity and duration rules, sanctioning only
## by rowed rule, remitted never merely expired,
## dismissed never no-sanction, live sanction
## displayed for a remitted case while a second
## case shares that sanction never occurs,
## dismissed sanction never returns as no-sanction
## on reload where no no-sanction state was rowed,
## no-sanction never unsanctioned, persistence
## exact. Earlier sanction owners report and
## scheduler re-validated preserved; distinct
## file/class, no collision.
## VERIFY-88-01-F21-15-66-sanction.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_sanction_table_forms.gd")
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
	if rowed != 135 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unsanctioned", "charged", "sanctioned", "serving", "remitted", "expired", "escalated", "dismissed", "no_sanction"]:
		if L.sanction({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["remitted_live_second_case_shares",
			"dismissed_no_sanction_no_no_sanction_reload",
			"sanctioned_unrowed_authority",
			"accepted_beyond_unrowed_trigger",
			"severity_outcome_invented_contrary_rows",
			"remitted_presented_expired",
			"dismissed_presented_no_sanction",
			"no_sanction_presented_unsanctioned",
			"sanction_invented_none_imposed",
			"sanction_display_accident",
			"charged_presented_unsanctioned",
			"serving_presented_sanctioned"]:
		if L.sanction({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.sanction(
			{"unknown_sanction": true})[
			"unknown_assumed_unsanctioned"] \
			or L.sanction({"no_sanction": true})[
			"pool"] != "no sanction" \
			or L.sanction({"charged": true})[
			"charged_unsanctioned_same"] \
			or L.sanction({"remitted": true})[
			"remitted_expired_presented_same"] \
			or L.sanction({"dismissed": true})[
			"dismissed_no_sanction_presented_same"] \
			or L.sanction({"no_sanction": true})[
			"no_sanction_unsanctioned_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-sanction/variant distinct")
	if L.sanction_event("charging")[
			"verdict"] != "charged" \
			or L.sanction_event("sanctioning")[
			"verdict"] != "sanctioned" \
			or L.sanction_event("serving")[
			"verdict"] != "serving" \
			or L.sanction_event("remitting")[
			"verdict"] != "remitted" \
			or L.sanction_event("expiring")[
			"verdict"] != "expired" \
			or L.sanction_event("escalating")[
			"verdict"] != "escalated" \
			or L.sanction_event("dismissing")[
			"verdict"] != "dismissed" \
			or L.sanction_event("displaying")[
			"verdict"] != "displayed" \
			or L.sanction_event("withholding")[
			"verdict"] != "unsanctioned":
		fails += 1; lines.append("events")
	if L.sanction_boundary("dismissed",
			"save_load")["dismissed_no_sanction_by_boundary"] \
			or L.sanction_boundary("unknown",
			"transfer")["unknown_assumed_unsanctioned_by_boundary"] \
			or L.sanction_boundary("remitted",
			"transform")["remitted_live_by_boundary"] \
			or L.sanction_boundary("no_sanction",
			"transfer")["no_sanction_unsanctioned_by_boundary"] \
			or L.sanction_boundary("charged",
			"save_load")["sanction_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_exemption_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.65 neighbour")
	var B = load(
		"res://scripts/look_panel_appeal_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.64 neighbour")
	var C = load(
		"res://scripts/look_panel_inheritance_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.63 neighbour")
	var D = load(
		"res://scripts/report_sanction_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report sanction owner preserved")
	var E = load(
		"res://scripts/scheduler_sanction_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler sanction owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-88-01-F21-15-66-sanction") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_66_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
