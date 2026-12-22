extends SceneTree
## Prompt 15.72 gate PARTIAL: look-panel
## reciprocity delegation forms census 5 surfaces
## x 9 delegation forms x 3 transitions
## (unguaranteed/guaranteed/claim)
## = 135 rowed + 0 impossible, full 70.89 tuple
## per row; delegated subjects only a rowed
## cursor description, unit entry, item entry,
## contents listing or follow prompt, delegators
## only the delegating look context, cursor state,
## description category or follow designation,
## delegates only the receiving panel, description
## category, contents context or follow context,
## delegation trigger, delegation scope, delegation
## duration and revocation rule named in words,
## case offered, delegated, conditional, active,
## exercised, expired, revoked or void only under
## rowed trigger, scope and duration rules,
## delegating only by rowed rule, void never
## merely conditional, expired never no-delegation,
## exercised delegation displayed for a void case
## while a second case shares that delegation
## never occurs, expired delegation never returns
## as merely undelegated on reload where no
## undelegated state was rowed, no-delegation
## never undelegated, persistence exact. Earlier
## delegation owners look-panel (15.61), report
## and scheduler re-validated preserved; distinct
## file/class, no collision.
## VERIFY-94-01-F21-15-72-delegation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_delegation_table_forms.gd")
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
	for v in ["undelegated", "offered", "delegated", "conditional", "active", "exercised", "expired", "revoked", "void", "no_delegation"]:
		if L.delegation({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_exercised_second_case_shares",
			"expired_undelegated_no_undelegated_reload",
			"delegated_unrowed_delegator",
			"delegated_unrowed_delegate",
			"exercised_beyond_unrowed_scope",
			"delegation_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_delegation",
			"no_delegation_presented_undelegated",
			"delegation_invented_none_made",
			"delegation_display_accident",
			"offered_presented_undelegated",
			"delegated_presented_offered"]:
		if L.delegation({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.delegation(
			{"unknown_delegation": true})[
			"unknown_assumed_undelegated"] \
			or L.delegation({"no_delegation": true})[
			"pool"] != "no delegation" \
			or L.delegation({"offered": true})[
			"offered_undelegated_same"] \
			or L.delegation({"void": true})[
			"void_conditional_presented_same"] \
			or L.delegation({"expired": true})[
			"expired_no_delegation_presented_same"] \
			or L.delegation({"no_delegation": true})[
			"no_delegation_undelegated_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-delegation/variant distinct")
	if L.delegation_event("offering")[
			"verdict"] != "offered" \
			or L.delegation_event("delegating")[
			"verdict"] != "delegated" \
			or L.delegation_event("conditioning")[
			"verdict"] != "conditional" \
			or L.delegation_event("activating")[
			"verdict"] != "active" \
			or L.delegation_event("exercising")[
			"verdict"] != "exercised" \
			or L.delegation_event("expiring")[
			"verdict"] != "expired" \
			or L.delegation_event("revoking")[
			"verdict"] != "revoked" \
			or L.delegation_event("voiding")[
			"verdict"] != "void" \
			or L.delegation_event("displaying")[
			"verdict"] != "displayed" \
			or L.delegation_event("withholding")[
			"verdict"] != "undelegated":
		fails += 1; lines.append("events")
	if L.delegation_boundary("expired",
			"save_load")["expired_undelegated_by_boundary"] \
			or L.delegation_boundary("unknown",
			"transfer")["unknown_assumed_undelegated_by_boundary"] \
			or L.delegation_boundary("void",
			"transform")["void_exercised_by_boundary"] \
			or L.delegation_boundary("no_delegation",
			"transfer")["no_delegation_undelegated_by_boundary"] \
			or L.delegation_boundary("offered",
			"save_load")["delegation_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_guarantee_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.71 neighbour")
	var B = load(
		"res://scripts/look_panel_commitment_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.70 neighbour")
	var C = load(
		"res://scripts/look_panel_consent_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.69 neighbour")
	var D = load(
		"res://scripts/look_panel_delegation_table_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("earlier look-panel delegation owner preserved")
	var E = load(
		"res://scripts/report_delegation_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report delegation owner preserved")
	var F = load(
		"res://scripts/scheduler_delegation_forms.gd")
	if int(F.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler delegation owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-94-01-F21-15-72-delegation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_72_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
