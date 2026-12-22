extends SceneTree
## Prompt 15.64 gate PARTIAL: look-panel appeal
## forms census 5 surfaces x 10 appeal forms x 3
## transitions (unappealed/appealed/withdrawal)
## = 150 rowed + 0 impossible, full 70.81 tuple
## per row; appealed subjects only a rowed
## look-panel entry, tile detail, unit listing,
## item listing or description line, appellants
## only the looking entry, a panel category, a
## detail party, a navigation request or a status
## line, reviewers only a reviewing panel
## category, a detail list, a navigation surface,
## a description entry or a look record, appeal
## kind, appeal grounds, review method, stay or
## suspension rule and appeal outcome named in
## words, case appealing, under-review, upheld,
## overturned, remanded, withdrawn or lapsed only
## under rowed grounds, review and stay rules,
## appealing only by rowed rule, overturned never
## merely under-review, withdrawn never
## no-appeal, overturned outcome displayed for a
## case whose rowed appeal was withdrawn while a
## second case shares that review never occurs,
## withdrawn appeal never returns as no-appeal on
## reload where no no-appeal state was rowed,
## no-appeal never unappealed, persistence exact.
## Earlier appeal owners report and scheduler
## re-validated preserved; distinct file/class,
## no collision.
## VERIFY-86-01-F21-15-64-appeal.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_appeal_table_forms.gd")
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
	if rowed != 150 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unappealed", "appealing", "under_review", "upheld", "overturned", "remanded", "withdrawn", "lapsed", "no_appeal"]:
		if L.appeal({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["withdrawn_overturned_second_case_shares",
			"withdrawn_no_appeal_no_no_appeal_reload",
			"appealed_unrowed_appellant",
			"accepted_beyond_unrowed_grounds",
			"stay_outcome_invented_contrary_rows",
			"overturned_presented_under_review",
			"withdrawn_presented_no_appeal",
			"no_appeal_presented_unappealed",
			"appeal_invented_none_lodged",
			"appeal_display_accident",
			"under_review_presented_unappealed",
			"remanded_presented_overturned"]:
		if L.appeal({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.appeal(
			{"unknown_appeal": true})[
			"unknown_assumed_unappealed"] \
			or L.appeal({"no_appeal": true})[
			"pool"] != "no appeal" \
			or L.appeal({"under_review": true})[
			"under_review_unappealed_same"] \
			or L.appeal({"overturned": true})[
			"overturned_under_review_presented_same"] \
			or L.appeal({"withdrawn": true})[
			"withdrawn_no_appeal_presented_same"] \
			or L.appeal({"no_appeal": true})[
			"no_appeal_unappealed_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-appeal/variant distinct")
	if L.appeal_event("appealing")[
			"verdict"] != "appealing" \
			or L.appeal_event("reviewing")[
			"verdict"] != "under_review" \
			or L.appeal_event("upholding")[
			"verdict"] != "upheld" \
			or L.appeal_event("overturning")[
			"verdict"] != "overturned" \
			or L.appeal_event("remanding")[
			"verdict"] != "remanded" \
			or L.appeal_event("withdrawing")[
			"verdict"] != "withdrawn" \
			or L.appeal_event("lapsing")[
			"verdict"] != "lapsed" \
			or L.appeal_event("displaying")[
			"verdict"] != "displayed" \
			or L.appeal_event("withholding")[
			"verdict"] != "unappealed":
		fails += 1; lines.append("events")
	if L.appeal_boundary("withdrawn",
			"save_load")["withdrawn_no_appeal_by_boundary"] \
			or L.appeal_boundary("unknown",
			"transfer")["unknown_assumed_unappealed_by_boundary"] \
			or L.appeal_boundary("withdrawn",
			"transform")["withdrawn_overturned_by_boundary"] \
			or L.appeal_boundary("no_appeal",
			"transfer")["no_appeal_unappealed_by_boundary"] \
			or L.appeal_boundary("under_review",
			"save_load")["appeal_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_inheritance_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.63 neighbour")
	var B = load(
		"res://scripts/look_panel_attestation_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.62 neighbour")
	var C = load(
		"res://scripts/look_panel_delegation_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.61 neighbour")
	var D = load(
		"res://scripts/report_appeal_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report appeal owner preserved")
	var E = load(
		"res://scripts/scheduler_appeal_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler appeal owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-86-01-F21-15-64-appeal") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_64_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
