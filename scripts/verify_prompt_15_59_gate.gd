extends SceneTree
## Prompt 15.59 gate PARTIAL: look-panel
## saturation forms census 5 surfaces x 10
## saturation forms x 4 transitions
## (load/onset/cap/relief)
## = 200 rowed + 0 impossible, full 70.76 tuple
## per row; saturated subjects only a rowed
## look-panel entry, unit or item entry,
## description entry, occupant entry or detail
## entry, saturation sources only panel category,
## cursor state, inspection designation or a
## content category, kind, onset threshold,
## marginal-effect rule and hard cap named in
## words, case approaching, onset, diminishing,
## saturated, overflow, relieving or relieved
## only under rowed onset, marginal-effect, cap,
## overflow and relief rules, saturation only by
## rowed rule, overflow never diminishing,
## relieved never unsaturated, saturated
## saturation for a relieved case while a second
## case shares that saturation never occurs,
## overflow saturation never returns as
## diminishing on reload where no diminishing was
## rowed, no-saturation never unsaturated,
## persistence exact.
## Earlier saturation owners report and scheduler
## re-validated preserved; distinct file/class,
## no collision.
## VERIFY-81-01-F21-15-59-saturation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_saturation_table_forms.gd")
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
	if rowed != 200 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unsaturated", "approaching", "onset", "diminishing", "saturated", "overflow", "relieving", "relieved", "no_saturation"]:
		if L.saturation({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["relieved_saturated_second_case_shares",
			"overflow_diminishing_no_diminishing_reload",
			"saturated_unrowed_source",
			"capped_unrowed_onset",
			"marginal_effect_invented_contrary_rows",
			"overflow_presented_diminishing",
			"relieved_presented_unsaturated",
			"no_saturation_presented_unsaturated",
			"saturation_invented_none_reached",
			"saturation_display_accident",
			"onset_presented_unsaturated",
			"overflow_presented_saturated"]:
		if L.saturation({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.saturation(
			{"unknown_saturation": true})[
			"unknown_assumed_unsaturated"] \
			or L.saturation({"no_saturation": true})[
			"pool"] != "no saturation" \
			or L.saturation({"onset": true})[
			"onset_unsaturated_same"] \
			or L.saturation({"overflow": true})[
			"overflow_diminishing_presented_same"] \
			or L.saturation({"relieved": true})[
			"relieved_unsaturated_presented_same"] \
			or L.saturation({"no_saturation": true})[
			"no_saturation_unsaturated_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-saturation/variant distinct")
	if L.saturation_event("loading")[
			"verdict"] != "approaching" \
			or L.saturation_event("onsetting")[
			"verdict"] != "onset" \
			or L.saturation_event("diminishing")[
			"verdict"] != "diminishing" \
			or L.saturation_event("saturating")[
			"verdict"] != "saturated" \
			or L.saturation_event("capping")[
			"verdict"] != "saturated" \
			or L.saturation_event("overflowing")[
			"verdict"] != "overflow" \
			or L.saturation_event("relieving")[
			"verdict"] != "relieving" \
			or L.saturation_event("relieved")[
			"verdict"] != "relieved" \
			or L.saturation_event("displaying")[
			"verdict"] != "displayed" \
			or L.saturation_event("withholding")[
			"verdict"] != "unsaturated":
		fails += 1; lines.append("events")
	if L.saturation_boundary("overflow",
			"save_load")["overflow_diminishing_by_boundary"] \
			or L.saturation_boundary("unknown",
			"transfer")["unknown_assumed_unsaturated_by_boundary"] \
			or L.saturation_boundary("relieved",
			"transform")["relieved_saturated_by_boundary"] \
			or L.saturation_boundary("no_saturation",
			"transfer")["no_saturation_unsaturated_by_boundary"] \
			or L.saturation_boundary("saturated",
			"save_load")["saturation_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_escalation_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.58 neighbour")
	var B = load(
		"res://scripts/look_panel_exception_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.57 neighbour")
	var C = load(
		"res://scripts/look_panel_retention_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.56 neighbour")
	var D = load(
		"res://scripts/report_saturation_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report saturation owner preserved")
	var E = load(
		"res://scripts/scheduler_saturation_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler saturation owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-81-01-F21-15-59-saturation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_59_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
