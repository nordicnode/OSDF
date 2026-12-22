extends SceneTree
## Prompt 15.82 gate PARTIAL: look-panel reciprocity custody veto
## forms census 6 surfaces x 9 veto forms x 3 transitions
## (unvetoed/vetoed/overridden) = 162 rowed + 0 impossible, full
## 70.99 tuple per row; veto subjects only a rowed individual
## look-panel entry, look-panel category figure, standing look-panel
## list or look-panel total, vetoer only the look-panel designation,
## look-panel list or look-panel category, beneficiary only the
## look-panel designation, look-panel state or original look-panel
## category, veto trigger, veto scope, override rule and veto
## duration named in words, case proposed, vetoed, conditional,
## suspended, overridden, expired, void or withdrawn only under
## rowed trigger, scope, override rule and duration rules, blocking
## only by rowed rule, void never merely conditional, expired never
## no-veto, overridden never never-vetoed, an unvetoed case displayed
## whose rowed veto was void while a second case shares that vetoer
## never occurs, expired veto never returns as merely unvetoed on
## reload where no unvetoed state was rowed, no-veto never unvetoed,
## persistence exact. Earlier veto owners combat, report and
## scheduler and earlier look-panel reciprocity delegation owner
## (15.72), ratification owner (15.73), waiver owner (15.74), custody
## owner (15.75), custody attestation owner (15.76), custody
## registration owner (15.77), custody nomination owner (15.78),
## custody summons owner (15.79), custody adjournment owner (15.80)
## and custody quorum owner (15.81) re-validated preserved; distinct
## file/class, no collision.
## VERIFY-104-01-F21-15-82-veto.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_custody_veto_table_forms.gd")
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
	if rowed != 162 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unvetoed", "proposed", "vetoed", "conditional", "suspended", "overridden", "expired", "void", "withdrawn", "no_veto"]:
		if L.veto({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_unvetoed_second_case_shares_vetoer",
			"expired_unvetoed_no_unvetoed_reload",
			"vetoed_unrowed_vetoer",
			"vetoed_unrowed_beneficiary",
			"vetoed_beyond_unrowed_scope",
			"vetoed_beyond_unrowed_override_rule",
			"vetoed_beyond_unrowed_duration",
			"veto_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_veto",
			"overridden_presented_never_vetoed",
			"no_veto_presented_unvetoed",
			"veto_invented_none_declared",
			"veto_display_accident",
			"proposed_presented_unvetoed",
			"vetoed_presented_proposed",
			"rows_invented_host_silent"]:
		if L.veto({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.veto(
			{"unknown_veto": true})[
			"unknown_assumed_unvetoed"] \
			or L.veto({"no_veto": true})[
			"pool"] != "no veto" \
			or L.veto({"proposed": true})[
			"proposed_unvetoed_same"] \
			or L.veto({"void": true})[
			"void_conditional_presented_same"] \
			or L.veto({"expired": true})[
			"expired_no_veto_presented_same"] \
			or L.veto({"no_veto": true})[
			"no_veto_unvetoed_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-veto/variant distinct")
	if L.veto_event("proposing")[
			"verdict"] != "proposed" \
			or L.veto_event("blocking")[
			"verdict"] != "vetoed" \
			or L.veto_event("conditioning")[
			"verdict"] != "conditional" \
			or L.veto_event("suspending")[
			"verdict"] != "suspended" \
			or L.veto_event("overriding")[
			"verdict"] != "overridden" \
			or L.veto_event("expiring")[
			"verdict"] != "expired" \
			or L.veto_event("voiding")[
			"verdict"] != "void" \
			or L.veto_event("withdrawing")[
			"verdict"] != "withdrawn" \
			or L.veto_event("displaying")[
			"verdict"] != "displayed" \
			or L.veto_event("withholding")[
			"verdict"] != "unvetoed":
		fails += 1; lines.append("events")
	if L.veto_boundary("expired",
			"save_load")["expired_unvetoed_by_boundary"] \
			or L.veto_boundary("unknown",
			"transfer")["unknown_assumed_unvetoed_by_boundary"] \
			or L.veto_boundary("void",
			"transform")["void_unvetoed_by_boundary"] \
			or L.veto_boundary("no_veto",
			"transfer")["no_veto_unvetoed_by_boundary"] \
			or L.veto_boundary("proposed",
			"save_load")["veto_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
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
		"res://scripts/combat_veto_forms.gd")
	if int(K.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier combat veto owner preserved")
	var M = load(
		"res://scripts/report_veto_forms.gd")
	if int(M.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report veto owner preserved")
	var N = load(
		"res://scripts/scheduler_reciprocity_veto_forms.gd")
	if int(N.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reciprocity veto owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-104-01-F21-15-82-veto") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_82_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
