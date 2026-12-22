extends SceneTree
## Prompt 15.84 gate PARTIAL: look-panel reciprocity custody protest
## forms census 5 surfaces x 9 protest forms x 3 transitions
## (unprotested/protested/sustained) = 135 rowed + 0 impossible, full
## 70.101 tuple per row; protest subjects only a rowed individual
## look-panel entry, look-panel category figure, standing look-panel
## list or look-panel total, protester only the look-panel designation,
## look-panel list or look-panel category, beneficiary only the
## look-panel designation, look-panel state or original look-panel
## category, protest trigger, protest scope, sustaining rule and protest
## duration named in words, case proposed, protested, conditional,
## suspended, sustained, expired, void or withdrawn only under
## rowed trigger, scope, sustaining rule and duration rules, protesting
## only by rowed rule, void never merely conditional, expired never
## no-protest, sustained never never-protested, a protested case displayed
## whose rowed protest was void while a second case shares that protester
## never occurs, expired protest never returns as merely unprotested on
## reload where no unprotested state was rowed, no-protest never unprotested,
## persistence exact. Earlier protest owners combat, report and
## scheduler and earlier look-panel reciprocity delegation owner
## (15.72), ratification owner (15.73), waiver owner (15.74), custody
## owner (15.75), custody attestation owner (15.76), custody
## registration owner (15.77), custody nomination owner (15.78),
## custody summons owner (15.79), custody adjournment owner (15.80)
## custody quorum owner (15.81), custody veto owner (15.82) and custody
## petition owner (15.83) re-validated preserved; distinct
## file/class, no collision.
## VERIFY-106-01-F21-15-84-protest.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_custody_protest_table_forms.gd")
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
	for v in ["unprotested", "proposed", "protested", "conditional", "suspended", "sustained", "expired", "void", "withdrawn", "no_protest"]:
		if L.protest({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_protested_second_case_shares_protester",
			"expired_unprotested_no_unprotested_reload",
			"protested_unrowed_protester",
			"protested_unrowed_beneficiary",
			"protested_beyond_unrowed_scope",
			"protested_beyond_unrowed_sustaining_rule",
			"protested_beyond_unrowed_duration",
			"protest_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_protest",
			"sustained_presented_never_protested",
			"no_protest_presented_unprotested",
			"protest_invented_none_declared",
			"protest_display_accident",
			"proposed_presented_unprotested",
			"protested_presented_proposed",
			"rows_invented_host_silent"]:
		if L.protest({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.protest(
			{"unknown_protest": true})[
			"unknown_assumed_unprotested"] \
			or L.protest({"no_protest": true})[
			"pool"] != "no protest" \
			or L.protest({"proposed": true})[
			"proposed_unprotested_same"] \
			or L.protest({"void": true})[
			"void_conditional_presented_same"] \
			or L.protest({"expired": true})[
			"expired_no_protest_presented_same"] \
			or L.protest({"no_protest": true})[
			"no_protest_unprotested_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-protest/variant distinct")
	if L.protest_event("proposing")[
			"verdict"] != "proposed" \
			or L.protest_event("protesting")[
			"verdict"] != "protested" \
			or L.protest_event("conditioning")[
			"verdict"] != "conditional" \
			or L.protest_event("suspending")[
			"verdict"] != "suspended" \
			or L.protest_event("sustaining")[
			"verdict"] != "sustained" \
			or L.protest_event("expiring")[
			"verdict"] != "expired" \
			or L.protest_event("voiding")[
			"verdict"] != "void" \
			or L.protest_event("withdrawing")[
			"verdict"] != "withdrawn" \
			or L.protest_event("displaying")[
			"verdict"] != "displayed" \
			or L.protest_event("withholding")[
			"verdict"] != "unprotested":
		fails += 1; lines.append("events")
	if L.protest_boundary("expired",
			"save_load")["expired_unprotested_by_boundary"] \
			or L.protest_boundary("unknown",
			"transfer")["unknown_assumed_unprotested_by_boundary"] \
			or L.protest_boundary("void",
			"transform")["void_protested_by_boundary"] \
			or L.protest_boundary("no_protest",
			"transfer")["no_protest_unprotested_by_boundary"] \
			or L.protest_boundary("proposed",
			"save_load")["protest_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var P = load(
		"res://scripts/look_panel_reciprocity_custody_petition_table_forms.gd")
	if not P.validate().is_empty():
		fails += 1; lines.append("15.83 neighbour")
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
		"res://scripts/combat_protest_forms.gd")
	if int(K.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier combat protest owner preserved")
	var M = load(
		"res://scripts/report_protest_forms.gd")
	if int(M.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report protest owner preserved")
	var N = load(
		"res://scripts/scheduler_reciprocity_protest_forms.gd")
	if int(N.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reciprocity protest owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-106-01-F21-15-84-protest") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_84_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
