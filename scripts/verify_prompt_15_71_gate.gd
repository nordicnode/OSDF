extends SceneTree
## Prompt 15.71 gate PARTIAL: look-panel
## guarantee forms census 5 surfaces x 9
## guarantee forms x 3 transitions
## (unguaranteed/guaranteed/claim)
## = 135 rowed + 0 impossible, full 70.88 tuple
## per row; guaranteed subjects only a rowed
## look entry, tile description, unit listing,
## item row or status entry, guarantors only
## the guaranteeing look-panel owner, cursor
## designation, description assignment, listing
## category or status state, guarantee trigger,
## guarantee scope, guarantee coverage,
## guarantee duration and claim rule named in
## words, case offered, guaranteed, conditional,
## active, claimed, honoured, expired or void
## only under rowed trigger, scope, coverage and
## duration rules, guaranteeing only by rowed
## rule, void never merely conditional, expired
## never no-guarantee, honoured guarantee
## displayed for a void case while a second case
## shares that guarantee never occurs, expired
## guarantee never returns as merely
## unguaranteed on reload where no unguaranteed
## state was rowed, no-guarantee never
## unguaranteed, persistence exact. Earlier
## guarantee owners report and scheduler
## re-validated preserved; distinct file/class,
## no collision.
## VERIFY-93-01-F21-15-71-guarantee.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_guarantee_table_forms.gd")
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
	for v in ["unguaranteed", "offered", "guaranteed", "conditional", "active", "claimed", "honoured", "expired", "void", "no_guarantee"]:
		if L.guarantee({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_honoured_second_case_shares",
			"expired_unguaranteed_no_unguaranteed_reload",
			"guaranteed_unrowed_guarantor",
			"claimed_beyond_unrowed_scope_coverage",
			"guarantee_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_guarantee",
			"no_guarantee_presented_unguaranteed",
			"guarantee_invented_none_given",
			"guarantee_display_accident",
			"offered_presented_unguaranteed",
			"guaranteed_presented_offered"]:
		if L.guarantee({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.guarantee(
			{"unknown_guarantee": true})[
			"unknown_assumed_unguaranteed"] \
			or L.guarantee({"no_guarantee": true})[
			"pool"] != "no guarantee" \
			or L.guarantee({"offered": true})[
			"offered_unguaranteed_same"] \
			or L.guarantee({"void": true})[
			"void_conditional_presented_same"] \
			or L.guarantee({"expired": true})[
			"expired_no_guarantee_presented_same"] \
			or L.guarantee({"no_guarantee": true})[
			"no_guarantee_unguaranteed_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-guarantee/variant distinct")
	if L.guarantee_event("offering")[
			"verdict"] != "offered" \
			or L.guarantee_event("guaranteeing")[
			"verdict"] != "guaranteed" \
			or L.guarantee_event("conditioning")[
			"verdict"] != "conditional" \
			or L.guarantee_event("activating")[
			"verdict"] != "active" \
			or L.guarantee_event("claiming")[
			"verdict"] != "claimed" \
			or L.guarantee_event("honouring")[
			"verdict"] != "honoured" \
			or L.guarantee_event("expiring")[
			"verdict"] != "expired" \
			or L.guarantee_event("voiding")[
			"verdict"] != "void" \
			or L.guarantee_event("displaying")[
			"verdict"] != "displayed" \
			or L.guarantee_event("withholding")[
			"verdict"] != "unguaranteed":
		fails += 1; lines.append("events")
	if L.guarantee_boundary("expired",
			"save_load")["expired_unguaranteed_by_boundary"] \
			or L.guarantee_boundary("unknown",
			"transfer")["unknown_assumed_unguaranteed_by_boundary"] \
			or L.guarantee_boundary("void",
			"transform")["void_honoured_by_boundary"] \
			or L.guarantee_boundary("no_guarantee",
			"transfer")["no_guarantee_unguaranteed_by_boundary"] \
			or L.guarantee_boundary("offered",
			"save_load")["guarantee_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_commitment_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.70 neighbour")
	var B = load(
		"res://scripts/look_panel_consent_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.69 neighbour")
	var C = load(
		"res://scripts/look_panel_reciprocity_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.68 neighbour")
	var D = load(
		"res://scripts/report_guarantee_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report guarantee owner preserved")
	var E = load(
		"res://scripts/scheduler_guarantee_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler guarantee owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-93-01-F21-15-71-guarantee") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_71_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
