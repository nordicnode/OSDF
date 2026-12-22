extends SceneTree
## Prompt 15.78 gate PARTIAL: look-panel
## reciprocity custody nomination forms census
## 5 surfaces x 10 nomination forms x 3
## transitions (unnominated/nominated/refused)
## = 150 rowed + 0 impossible, full 70.95 tuple
## per row; nominated subjects only a rowed
## individual look entry, unit description, item
## figure, contents listing or standing look list,
## nominator only the look panel designation,
## contents list or description category, nominee
## named separately from the nominated subject
## where rowed, beneficiary only the original unit
## or item, panel designation or cursor state,
## nomination trigger, nomination scope,
## nomination term and withdrawal rule named in
## words, case proposed, nominated, conditional,
## confirmed, refused, expired, withdrawn or void
## only under rowed trigger, scope, term and
## withdrawal rules, nomination only by rowed rule,
## void never merely conditional, expired never
## no-nomination, withdrawn never
## never-nominated, confirmed nomination displayed
## for a void case while a second case shares that
## nominee never occurs, expired nomination never
## returns as merely unnominated on reload where
## no unnominated state was rowed, no-nomination
## never unnominated, persistence exact. Earlier
## nomination owners report and scheduler and
## earlier look-panel reciprocity delegation owner
## (15.72), ratification owner (15.73), waiver
## owner (15.74), custody owner (15.75), custody
## attestation owner (15.76) and custody
## registration owner (15.77) re-validated
## preserved; distinct file/class, no collision.
## VERIFY-100-01-F21-15-78-nomination.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_custody_nomination_table_forms.gd")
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
	for v in ["unnominated", "proposed", "nominated", "conditional", "confirmed", "refused", "expired", "withdrawn", "void", "no_nomination"]:
		if L.nomination({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_confirmed_second_case_shares_nominee",
			"expired_unnominated_no_unnominated_reload",
			"nominated_unrowed_nominator",
			"nominated_unrowed_nominee",
			"nominated_unrowed_beneficiary",
			"nominated_beyond_unrowed_scope",
			"nominated_beyond_unrowed_term",
			"nomination_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_nomination",
			"withdrawn_presented_never_nominated",
			"no_nomination_presented_unnominated",
			"nomination_invented_none_made",
			"nomination_display_accident",
			"proposed_presented_unnominated",
			"nominated_presented_proposed",
			"rows_invented_host_silent"]:
		if L.nomination({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.nomination(
			{"unknown_nomination": true})[
			"unknown_assumed_unnominated"] \
			or L.nomination({"no_nomination": true})[
			"pool"] != "no nomination" \
			or L.nomination({"proposed": true})[
			"proposed_unnominated_same"] \
			or L.nomination({"void": true})[
			"void_conditional_presented_same"] \
			or L.nomination({"expired": true})[
			"expired_no_nomination_presented_same"] \
			or L.nomination({"no_nomination": true})[
			"no_nomination_unnominated_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-nomination/variant distinct")
	if L.nomination_event("proposing")[
			"verdict"] != "proposed" \
			or L.nomination_event("nominating")[
			"verdict"] != "nominated" \
			or L.nomination_event("conditioning")[
			"verdict"] != "conditional" \
			or L.nomination_event("confirming")[
			"verdict"] != "confirmed" \
			or L.nomination_event("refusing")[
			"verdict"] != "refused" \
			or L.nomination_event("expiring")[
			"verdict"] != "expired" \
			or L.nomination_event("withdrawing")[
			"verdict"] != "withdrawn" \
			or L.nomination_event("voiding")[
			"verdict"] != "void" \
			or L.nomination_event("displaying")[
			"verdict"] != "displayed" \
			or L.nomination_event("withholding")[
			"verdict"] != "unnominated":
		fails += 1; lines.append("events")
	if L.nomination_boundary("expired",
			"save_load")["expired_unnominated_by_boundary"] \
			or L.nomination_boundary("unknown",
			"transfer")["unknown_assumed_unnominated_by_boundary"] \
			or L.nomination_boundary("void",
			"transform")["void_confirmed_by_boundary"] \
			or L.nomination_boundary("no_nomination",
			"transfer")["no_nomination_unnominated_by_boundary"] \
			or L.nomination_boundary("proposed",
			"save_load")["nomination_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reciprocity_custody_registration_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.77 neighbour")
	var B = load(
		"res://scripts/look_panel_reciprocity_custody_attestation_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.76 neighbour")
	var C = load(
		"res://scripts/look_panel_reciprocity_custody_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.75 neighbour")
	var D = load(
		"res://scripts/look_panel_reciprocity_waiver_table_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("15.74 neighbour")
	var E = load(
		"res://scripts/look_panel_reciprocity_ratification_table_forms.gd")
	if not E.validate().is_empty():
		fails += 1; lines.append("15.73 neighbour")
	var F = load(
		"res://scripts/look_panel_reciprocity_delegation_table_forms.gd")
	if not F.validate().is_empty():
		fails += 1; lines.append("15.72 neighbour")
	var G = load(
		"res://scripts/report_nomination_forms.gd")
	if int(G.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report nomination owner preserved")
	var H = load(
		"res://scripts/scheduler_reciprocity_nomination_forms.gd")
	if int(H.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reciprocity nomination owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-100-01-F21-15-78-nomination") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_78_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
