extends SceneTree
## Prompt 15.80 gate PARTIAL: look-panel
## reciprocity custody adjournment forms census
## 5 surfaces x 9 adjournment forms x 3
## transitions (unadjourned/adjourned/resumed)
## = 135 rowed + 0 impossible, full 70.97 tuple
## per row; adjourned subjects only a rowed
## look-panel entry, description entry, selection
## figure, scrolling figure or standing look-panel
## list, adjourner only the look panel, description
## list or look-panel category, beneficiary only
## the inspected unit or item, panel designation or
## selection state, adjournment trigger, adjournment
## scope, resumption condition and adjournment
## duration named in words, case proposed,
## adjourned, conditional, suspended, resumed,
## expired, void or recessed only under rowed
## trigger, scope, resumption condition and duration
## rules, adjournment only by rowed rule, void never
## merely conditional, expired never no-adjournment,
## resumed never never-adjourned, resumed adjournment
## displayed for a void case while a second case
## shares that adjourner never occurs, expired
## adjournment never returns as merely unadjourned
## on reload where no unadjourned state was rowed,
## no-adjournment never unadjourned, persistence
## exact. Earlier adjournment owners report and
## scheduler and earlier look-panel reciprocity
## delegation owner (15.72), ratification owner
## (15.73), waiver owner (15.74), custody owner
## (15.75), custody attestation owner (15.76),
## custody registration owner (15.77), custody
## nomination owner (15.78) and custody summons
## owner (15.79) re-validated preserved; distinct
## file/class, no collision.
## VERIFY-102-01-F21-15-80-adjournment.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_custody_adjournment_table_forms.gd")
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
	for v in ["unadjourned", "proposed", "adjourned", "conditional", "suspended", "resumed", "expired", "void", "recessed", "no_adjournment"]:
		if L.adjournment({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_resumed_second_case_shares_adjourner",
			"expired_unadjourned_no_unadjourned_reload",
			"adjourned_unrowed_adjourner",
			"adjourned_unrowed_beneficiary",
			"adjourned_beyond_unrowed_scope",
			"adjourned_beyond_unrowed_duration",
			"adjournment_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_adjournment",
			"resumed_presented_never_adjourned",
			"no_adjournment_presented_unadjourned",
			"adjournment_invented_none_declared",
			"adjournment_display_accident",
			"proposed_presented_unadjourned",
			"adjourned_presented_proposed",
			"rows_invented_host_silent"]:
		if L.adjournment({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.adjournment(
			{"unknown_adjournment": true})[
			"unknown_assumed_unadjourned"] \
			or L.adjournment({"no_adjournment": true})[
			"pool"] != "no adjournment" \
			or L.adjournment({"proposed": true})[
			"proposed_unadjourned_same"] \
			or L.adjournment({"void": true})[
			"void_conditional_presented_same"] \
			or L.adjournment({"expired": true})[
			"expired_no_adjournment_presented_same"] \
			or L.adjournment({"no_adjournment": true})[
			"no_adjournment_unadjourned_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-adjournment/variant distinct")
	if L.adjournment_event("proposing")[
			"verdict"] != "proposed" \
			or L.adjournment_event("adjourning")[
			"verdict"] != "adjourned" \
			or L.adjournment_event("conditioning")[
			"verdict"] != "conditional" \
			or L.adjournment_event("suspending")[
			"verdict"] != "suspended" \
			or L.adjournment_event("resuming")[
			"verdict"] != "resumed" \
			or L.adjournment_event("expiring")[
			"verdict"] != "expired" \
			or L.adjournment_event("voiding")[
			"verdict"] != "void" \
			or L.adjournment_event("recessing")[
			"verdict"] != "recessed" \
			or L.adjournment_event("displaying")[
			"verdict"] != "displayed" \
			or L.adjournment_event("withholding")[
			"verdict"] != "unadjourned":
		fails += 1; lines.append("events")
	if L.adjournment_boundary("expired",
			"save_load")["expired_unadjourned_by_boundary"] \
			or L.adjournment_boundary("unknown",
			"transfer")["unknown_assumed_unadjourned_by_boundary"] \
			or L.adjournment_boundary("void",
			"transform")["void_resumed_by_boundary"] \
			or L.adjournment_boundary("no_adjournment",
			"transfer")["no_adjournment_unadjourned_by_boundary"] \
			or L.adjournment_boundary("proposed",
			"save_load")["adjournment_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reciprocity_custody_summons_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.79 neighbour")
	var B = load(
		"res://scripts/look_panel_reciprocity_custody_nomination_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.78 neighbour")
	var C = load(
		"res://scripts/look_panel_reciprocity_custody_registration_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.77 neighbour")
	var D = load(
		"res://scripts/look_panel_reciprocity_custody_attestation_table_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("15.76 neighbour")
	var E = load(
		"res://scripts/look_panel_reciprocity_custody_table_forms.gd")
	if not E.validate().is_empty():
		fails += 1; lines.append("15.75 neighbour")
	var F = load(
		"res://scripts/look_panel_reciprocity_waiver_table_forms.gd")
	if not F.validate().is_empty():
		fails += 1; lines.append("15.74 neighbour")
	var G = load(
		"res://scripts/look_panel_reciprocity_ratification_table_forms.gd")
	if not G.validate().is_empty():
		fails += 1; lines.append("15.73 neighbour")
	var H = load(
		"res://scripts/look_panel_reciprocity_delegation_table_forms.gd")
	if not H.validate().is_empty():
		fails += 1; lines.append("15.72 neighbour")
	var I = load(
		"res://scripts/report_adjournment_forms.gd")
	if int(I.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report adjournment owner preserved")
	var J = load(
		"res://scripts/scheduler_reciprocity_adjournment_forms.gd")
	if int(J.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reciprocity adjournment owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-102-01-F21-15-80-adjournment") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_80_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
