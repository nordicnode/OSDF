extends SceneTree
## Prompt 15.60 gate PARTIAL: look-panel
## substitution forms census 5 surfaces x 9
## substitution forms x 3 transitions
## (original/substitute/reversion)
## = 135 rowed + 0 impossible, full 70.77 tuple
## per row; substituted subjects only a rowed
## look-panel entry, unit entry, item entry, tile
## description or selection entry, substitution
## sources only look-panel designation, cursor
## state, selection category or a description
## state, kind, eligibility condition and
## equivalence basis named in words, case
## eligible, substituting, substituted, degraded,
## reverting, reverted or refused only under
## rowed eligibility, equivalence, loss and
## reversion rules, substituting only by rowed
## rule, degraded never substituted, reverted
## never original, substitute entry for an object
## whose rowed substitution was reverted while a
## second object shares that substitute never
## occurs, reverted substitution never returns
## as original on reload where no original state
## was rowed, no-substitution never original,
## persistence exact.
## Earlier substitution owners report and
## scheduler re-validated preserved; distinct
## file/class, no collision.
## VERIFY-82-01-F21-15-60-substitution.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_substitution_table_forms.gd")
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
	for v in ["original", "eligible", "substituting", "substituted", "degraded", "reverting", "reverted", "refused", "no_substitution"]:
		if L.substitution({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["reverted_substitute_second_object_shares",
			"reverted_original_no_original_reload",
			"substituted_unrowed_source",
			"accepted_unrowed_eligibility",
			"loss_invented_contrary_rows",
			"degraded_presented_substituted",
			"reverted_presented_original",
			"no_substitution_presented_original",
			"substitution_invented_none_made",
			"substitution_display_accident",
			"substituted_presented_original",
			"refused_presented_substituted"]:
		if L.substitution({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.substitution(
			{"unknown_substitution": true})[
			"unknown_assumed_original"] \
			or L.substitution({"no_substitution": true})[
			"pool"] != "no substitution" \
			or L.substitution({"substituted": true})[
			"substituted_original_same"] \
			or L.substitution({"degraded": true})[
			"degraded_substituted_presented_same"] \
			or L.substitution({"reverted": true})[
			"reverted_original_presented_same"] \
			or L.substitution({"no_substitution": true})[
			"no_substitution_original_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-substitution/variant distinct")
	if L.substitution_event("checking")[
			"verdict"] != "eligible" \
			or L.substitution_event("substituting")[
			"verdict"] != "substituting" \
			or L.substitution_event("substituted")[
			"verdict"] != "substituted" \
			or L.substitution_event("degrading")[
			"verdict"] != "degraded" \
			or L.substitution_event("reverting")[
			"verdict"] != "reverting" \
			or L.substitution_event("reverted")[
			"verdict"] != "reverted" \
			or L.substitution_event("refusing")[
			"verdict"] != "refused" \
			or L.substitution_event("displaying")[
			"verdict"] != "displayed" \
			or L.substitution_event("withholding")[
			"verdict"] != "original":
		fails += 1; lines.append("events")
	if L.substitution_boundary("reverted",
			"save_load")["reverted_original_by_boundary"] \
			or L.substitution_boundary("unknown",
			"transfer")["unknown_assumed_original_by_boundary"] \
			or L.substitution_boundary("reverted",
			"transform")["reverted_substitute_by_boundary"] \
			or L.substitution_boundary("no_substitution",
			"transfer")["no_substitution_original_by_boundary"] \
			or L.substitution_boundary("substituted",
			"save_load")["substitution_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_saturation_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.59 neighbour")
	var B = load(
		"res://scripts/look_panel_escalation_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.58 neighbour")
	var C = load(
		"res://scripts/look_panel_exception_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.57 neighbour")
	var D = load(
		"res://scripts/report_substitution_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report substitution owner preserved")
	var E = load(
		"res://scripts/scheduler_substitution_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler substitution owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-82-01-F21-15-60-substitution") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_60_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
