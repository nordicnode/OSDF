extends SceneTree
## Prompt 15.79 gate PARTIAL: look-panel
## reciprocity custody summons forms census
## 5 surfaces x 10 summons forms x 3
## transitions (unsummoned/summoned/refused)
## = 150 rowed + 0 impossible, full 70.96 tuple
## per row; summoned subjects only a rowed
## individual look entry, tile readout, description
## figure, panel record or standing look list,
## summoner only the look cursor designation,
## description or panel list or readout category,
## summoned party named separately from the
## summoned subject where rowed, beneficiary only
## the original tile, look designation or cursor
## state, summons trigger, summons scope,
## summons deadline and excuse rule named in
## words, case issued, summoned, conditional,
## acknowledged, refused, expired, excused or void
## only under rowed trigger, scope, deadline and
## excuse rules, summons only by rowed rule,
## void never merely conditional, expired never
## no-summons, excused never never-summoned,
## acknowledged summons displayed for a void case
## while a second case shares that summoned party
## never occurs, expired summons never returns as
## merely unsummoned on reload where no
## unsummoned state was rowed, no-summons never
## unsummoned, persistence exact. Earlier summons
## owners report and scheduler and earlier
## look-panel reciprocity delegation owner
## (15.72), ratification owner (15.73), waiver
## owner (15.74), custody owner (15.75), custody
## attestation owner (15.76), custody registration
## owner (15.77) and custody nomination owner
## (15.78) re-validated preserved; distinct
## file/class, no collision.
## VERIFY-101-01-F21-15-79-summons.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_custody_summons_table_forms.gd")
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
	for v in ["unsummoned", "issued", "summoned", "conditional", "acknowledged", "refused", "expired", "excused", "void", "no_summons"]:
		if L.summons({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_acknowledged_second_case_shares_summoned_party",
			"expired_unsummoned_no_unsummoned_reload",
			"summoned_unrowed_summoner",
			"summoned_unrowed_summoned_party",
			"summoned_unrowed_beneficiary",
			"summoned_beyond_unrowed_scope",
			"summoned_beyond_unrowed_deadline",
			"summons_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_summons",
			"excused_presented_never_summoned",
			"no_summons_presented_unsummoned",
			"summons_invented_none_issued",
			"summons_display_accident",
			"issued_presented_unsummoned",
			"summoned_presented_issued",
			"rows_invented_host_silent"]:
		if L.summons({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.summons(
			{"unknown_summons": true})[
			"unknown_assumed_unsummoned"] \
			or L.summons({"no_summons": true})[
			"pool"] != "no summons" \
			or L.summons({"issued": true})[
			"issued_unsummoned_same"] \
			or L.summons({"void": true})[
			"void_conditional_presented_same"] \
			or L.summons({"expired": true})[
			"expired_no_summons_presented_same"] \
			or L.summons({"no_summons": true})[
			"no_summons_unsummoned_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-summons/variant distinct")
	if L.summons_event("issuing")[
			"verdict"] != "issued" \
			or L.summons_event("summoning")[
			"verdict"] != "summoned" \
			or L.summons_event("conditioning")[
			"verdict"] != "conditional" \
			or L.summons_event("acknowledging")[
			"verdict"] != "acknowledged" \
			or L.summons_event("refusing")[
			"verdict"] != "refused" \
			or L.summons_event("expiring")[
			"verdict"] != "expired" \
			or L.summons_event("excusing")[
			"verdict"] != "excused" \
			or L.summons_event("voiding")[
			"verdict"] != "void" \
			or L.summons_event("displaying")[
			"verdict"] != "displayed" \
			or L.summons_event("withholding")[
			"verdict"] != "unsummoned":
		fails += 1; lines.append("events")
	if L.summons_boundary("expired",
			"save_load")["expired_unsummoned_by_boundary"] \
			or L.summons_boundary("unknown",
			"transfer")["unknown_assumed_unsummoned_by_boundary"] \
			or L.summons_boundary("void",
			"transform")["void_acknowledged_by_boundary"] \
			or L.summons_boundary("no_summons",
			"transfer")["no_summons_unsummoned_by_boundary"] \
			or L.summons_boundary("issued",
			"save_load")["summons_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reciprocity_custody_nomination_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.78 neighbour")
	var B = load(
		"res://scripts/look_panel_reciprocity_custody_registration_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.77 neighbour")
	var C = load(
		"res://scripts/look_panel_reciprocity_custody_attestation_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.76 neighbour")
	var D = load(
		"res://scripts/look_panel_reciprocity_custody_table_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("15.75 neighbour")
	var E = load(
		"res://scripts/look_panel_reciprocity_waiver_table_forms.gd")
	if not E.validate().is_empty():
		fails += 1; lines.append("15.74 neighbour")
	var F = load(
		"res://scripts/look_panel_reciprocity_ratification_table_forms.gd")
	if not F.validate().is_empty():
		fails += 1; lines.append("15.73 neighbour")
	var G = load(
		"res://scripts/look_panel_reciprocity_delegation_table_forms.gd")
	if not G.validate().is_empty():
		fails += 1; lines.append("15.72 neighbour")
	var H = load(
		"res://scripts/report_summons_forms.gd")
	if int(H.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report summons owner preserved")
	var I = load(
		"res://scripts/scheduler_reciprocity_summons_forms.gd")
	if int(I.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reciprocity summons owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-101-01-F21-15-79-summons") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_79_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
