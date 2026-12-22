extends SceneTree
## Prompt 15.74 gate PARTIAL: look-panel
## reciprocity waiver forms census 5 surfaces
## x 9 waiver forms x 3 transitions
## (unratified/ratified/refused)
## = 135 rowed + 0 impossible, full 70.91 tuple
## per row; waived subjects only a rowed
## look entry, tile contents figure, unit or item
## entry, building entry or standing description
## list, waiving party only the waiving look
## designation, cursor or contents state, unit
## category or building category, waiver trigger,
## waiver scope, waiver duration, reinstatement
## rule and waiver consequence named in words,
## case offered, waived, conditional, active,
## refused, expired, reinstated or void only under
## rowed trigger, scope and duration rules,
## waiving only by rowed rule, void never
## merely conditional, expired never no-waiver,
## active waiver displayed for a void case
## while a second case shares that waiver
## never occurs, expired waiver never returns
## as merely unwaived on reload where no
## unwaived state was rowed, no-waiver
## never unwaived, persistence exact. Earlier
## waiver owners report and scheduler and
## earlier look-panel delegation owners (15.61,
## 15.72) and ratification owner (15.73)
## re-validated preserved; distinct
## file/class, no collision.
## VERIFY-96-01-F21-15-74-waiver.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_waiver_table_forms.gd")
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
	for v in ["unwaived", "offered", "waived", "conditional", "active", "refused", "expired", "reinstated", "void", "no_waiver"]:
		if L.waiver({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_active_second_case_shares",
			"expired_unwaived_no_unwaived_reload",
			"waived_unrowed_waiving_party",
			"held_beyond_unrowed_scope",
			"held_beyond_unrowed_duration",
			"waiver_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_waiver",
			"no_waiver_presented_unwaived",
			"waiver_invented_none_made",
			"waiver_display_accident",
			"offered_presented_unwaived",
			"waived_presented_offered",
			"rows_invented_host_silent"]:
		if L.waiver({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.waiver(
			{"unknown_waiver": true})[
			"unknown_assumed_unwaived"] \
			or L.waiver({"no_waiver": true})[
			"pool"] != "no waiver" \
			or L.waiver({"offered": true})[
			"offered_unwaived_same"] \
			or L.waiver({"void": true})[
			"void_conditional_presented_same"] \
			or L.waiver({"expired": true})[
			"expired_no_waiver_presented_same"] \
			or L.waiver({"no_waiver": true})[
			"no_waiver_unwaived_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-waiver/variant distinct")
	if L.waiver_event("offering")[
			"verdict"] != "offered" \
			or L.waiver_event("waiving")[
			"verdict"] != "waived" \
			or L.waiver_event("conditioning")[
			"verdict"] != "conditional" \
			or L.waiver_event("activating")[
			"verdict"] != "active" \
			or L.waiver_event("refusing")[
			"verdict"] != "refused" \
			or L.waiver_event("expiring")[
			"verdict"] != "expired" \
			or L.waiver_event("reinstating")[
			"verdict"] != "reinstated" \
			or L.waiver_event("voiding")[
			"verdict"] != "void" \
			or L.waiver_event("displaying")[
			"verdict"] != "displayed" \
			or L.waiver_event("withholding")[
			"verdict"] != "unwaived":
		fails += 1; lines.append("events")
	if L.waiver_boundary("expired",
			"save_load")["expired_unwaived_by_boundary"] \
			or L.waiver_boundary("unknown",
			"transfer")["unknown_assumed_unwaived_by_boundary"] \
			or L.waiver_boundary("void",
			"transform")["void_active_by_boundary"] \
			or L.waiver_boundary("no_waiver",
			"transfer")["no_waiver_unwaived_by_boundary"] \
			or L.waiver_boundary("offered",
			"save_load")["waiver_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reciprocity_ratification_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.73 neighbour")
	var B = load(
		"res://scripts/look_panel_reciprocity_delegation_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.72 neighbour")
	var C = load(
		"res://scripts/look_panel_guarantee_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.71 neighbour")
	var D = load(
		"res://scripts/look_panel_delegation_table_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("earlier look-panel delegation owner preserved")
	var E = load(
		"res://scripts/report_waiver_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report waiver owner preserved")
	var F = load(
		"res://scripts/scheduler_reciprocity_waiver_forms.gd")
	if int(F.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler waiver owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-96-01-F21-15-74-waiver") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_74_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
