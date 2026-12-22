extends SceneTree
## Prompt 15.83 gate PARTIAL: look-panel reciprocity custody petition
## forms census 5 surfaces x 9 petition forms x 3 transitions
## (unpetitioned/petitioned/granted) = 135 rowed + 0 impossible, full
## 70.100 tuple per row; petition subjects only a rowed individual
## look-panel entry, look-panel category figure, standing look-panel
## list or look-panel total, petitioner only the look-panel designation,
## look-panel list or look-panel category, beneficiary only the
## look-panel designation, look-panel state or original look-panel
## category, petition trigger, petition scope, grant rule and petition
## duration named in words, case proposed, petitioned, conditional,
## suspended, granted, expired, void or withdrawn only under
## rowed trigger, scope, grant rule and duration rules, petitioning
## only by rowed rule, void never merely conditional, expired never
## no-petition, granted never never-petitioned, a granted case displayed
## whose rowed petition was void while a second case shares that petitioner
## never occurs, expired petition never returns as merely unpetitioned on
## reload where no unpetitioned state was rowed, no-petition never unpetitioned,
## persistence exact. Earlier petition owners combat, report and
## scheduler and earlier look-panel reciprocity delegation owner
## (15.72), ratification owner (15.73), waiver owner (15.74), custody
## owner (15.75), custody attestation owner (15.76), custody
## registration owner (15.77), custody nomination owner (15.78),
## custody summons owner (15.79), custody adjournment owner (15.80)
## custody quorum owner (15.81) and custody veto owner (15.82) re-validated preserved; distinct
## file/class, no collision.
## VERIFY-105-01-F21-15-83-petition.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_custody_petition_table_forms.gd")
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
	for v in ["unpetitioned", "proposed", "petitioned", "conditional", "suspended", "granted", "expired", "void", "withdrawn", "no_petition"]:
		if L.petition({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_granted_second_case_shares_petitioner",
			"expired_unpetitioned_no_unpetitioned_reload",
			"petitioned_unrowed_petitioner",
			"petitioned_unrowed_beneficiary",
			"petitioned_beyond_unrowed_scope",
			"petitioned_beyond_unrowed_grant_rule",
			"petitioned_beyond_unrowed_duration",
			"petition_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_petition",
			"granted_presented_never_petitioned",
			"no_petition_presented_unpetitioned",
			"petition_invented_none_declared",
			"petition_display_accident",
			"proposed_presented_unpetitioned",
			"petitioned_presented_proposed",
			"rows_invented_host_silent"]:
		if L.petition({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.petition(
			{"unknown_petition": true})[
			"unknown_assumed_unpetitioned"] \
			or L.petition({"no_petition": true})[
			"pool"] != "no petition" \
			or L.petition({"proposed": true})[
			"proposed_unpetitioned_same"] \
			or L.petition({"void": true})[
			"void_conditional_presented_same"] \
			or L.petition({"expired": true})[
			"expired_no_petition_presented_same"] \
			or L.petition({"no_petition": true})[
			"no_petition_unpetitioned_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-petition/variant distinct")
	if L.petition_event("proposing")[
			"verdict"] != "proposed" \
			or L.petition_event("petitioning")[
			"verdict"] != "petitioned" \
			or L.petition_event("conditioning")[
			"verdict"] != "conditional" \
			or L.petition_event("suspending")[
			"verdict"] != "suspended" \
			or L.petition_event("granting")[
			"verdict"] != "granted" \
			or L.petition_event("expiring")[
			"verdict"] != "expired" \
			or L.petition_event("voiding")[
			"verdict"] != "void" \
			or L.petition_event("withdrawing")[
			"verdict"] != "withdrawn" \
			or L.petition_event("displaying")[
			"verdict"] != "displayed" \
			or L.petition_event("withholding")[
			"verdict"] != "unpetitioned":
		fails += 1; lines.append("events")
	if L.petition_boundary("expired",
			"save_load")["expired_unpetitioned_by_boundary"] \
			or L.petition_boundary("unknown",
			"transfer")["unknown_assumed_unpetitioned_by_boundary"] \
			or L.petition_boundary("void",
			"transform")["void_granted_by_boundary"] \
			or L.petition_boundary("no_petition",
			"transfer")["no_petition_unpetitioned_by_boundary"] \
			or L.petition_boundary("proposed",
			"save_load")["petition_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var Z = load(
		"res://scripts/look_panel_reciprocity_custody_veto_table_forms.gd")
	if not Z.validate().is_empty():
		fails += 1; lines.append("15.82 neighbour")
	var A = load(
		"res://scripts/look_panel_reciprocity_custody_quorum_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.81 neighbour")
	var B = load(
		"res://scripts/look_panel_reciprocity_custody_adjournment_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.80 neighbour")
	var C = load(
		"res://scripts/look_panel_reciprocity_custody_summons_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.79 neighbour")
	var D = load(
		"res://scripts/look_panel_reciprocity_custody_nomination_table_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("15.78 neighbour")
	var E = load(
		"res://scripts/look_panel_reciprocity_custody_registration_table_forms.gd")
	if not E.validate().is_empty():
		fails += 1; lines.append("15.77 neighbour")
	var F = load(
		"res://scripts/look_panel_reciprocity_custody_attestation_table_forms.gd")
	if not F.validate().is_empty():
		fails += 1; lines.append("15.76 neighbour")
	var G = load(
		"res://scripts/look_panel_reciprocity_custody_table_forms.gd")
	if not G.validate().is_empty():
		fails += 1; lines.append("15.75 neighbour")
	var H = load(
		"res://scripts/look_panel_reciprocity_waiver_table_forms.gd")
	if not H.validate().is_empty():
		fails += 1; lines.append("15.74 neighbour")
	var I = load(
		"res://scripts/look_panel_reciprocity_ratification_table_forms.gd")
	if not I.validate().is_empty():
		fails += 1; lines.append("15.73 neighbour")
	var J = load(
		"res://scripts/look_panel_reciprocity_delegation_table_forms.gd")
	if not J.validate().is_empty():
		fails += 1; lines.append("15.72 neighbour")
	var K = load(
		"res://scripts/combat_petition_forms.gd")
	if int(K.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier combat petition owner preserved")
	var M = load(
		"res://scripts/report_petition_forms.gd")
	if int(M.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report petition owner preserved")
	var N = load(
		"res://scripts/scheduler_reciprocity_petition_forms.gd")
	if int(N.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reciprocity petition owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-105-01-F21-15-83-petition") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_83_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
