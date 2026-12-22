extends SceneTree
## Prompt 15.73 gate PARTIAL: look-panel
## reciprocity ratification forms census 5 surfaces
## x 9 ratification forms x 3 transitions
## (undelegated/delegated/exercised)
## = 135 rowed + 0 impossible, full 70.90 tuple
## per row; ratified subjects only a rowed
## look entry, tile contents figure, unit or item
## entry, building entry or standing description
## list, ratifier and original actor each only the
## confirming look designation, cursor or contents
## state, unit category or building category,
## ratification trigger, ratification scope,
## effective date and refusal rule named in words,
## case offered, ratified, conditional, active,
## refused, expired, revoked or void only under
## rowed trigger, scope and effective-date rules,
## ratifying only by rowed rule, void never
## merely conditional, expired never no-ratification,
## active ratification displayed for a void case
## while a second case shares that ratification
## never occurs, expired ratification never returns
## as merely unratified on reload where no
## unratified state was rowed, no-ratification
## never unratified, persistence exact. Earlier
## ratification owners report and scheduler and
## earlier look-panel delegation owners (15.61,
## 15.72) re-validated preserved; distinct
## file/class, no collision.
## VERIFY-95-01-F21-15-73-ratification.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_ratification_table_forms.gd")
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
	for v in ["unratified", "offered", "ratified", "conditional", "active", "refused", "expired", "revoked", "void", "no_ratification"]:
		if L.ratification({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_active_second_case_shares",
			"expired_unratified_no_unratified_reload",
			"ratified_unrowed_ratifier",
			"ratified_unrowed_original_actor",
			"confirmed_beyond_unrowed_scope",
			"confirmed_beyond_unrowed_effective_date",
			"ratification_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_ratification",
			"no_ratification_presented_unratified",
			"ratification_invented_none_made",
			"ratification_display_accident",
			"offered_presented_unratified",
			"ratified_presented_offered"]:
		if L.ratification({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.ratification(
			{"unknown_ratification": true})[
			"unknown_assumed_unratified"] \
			or L.ratification({"no_ratification": true})[
			"pool"] != "no ratification" \
			or L.ratification({"offered": true})[
			"offered_unratified_same"] \
			or L.ratification({"void": true})[
			"void_conditional_presented_same"] \
			or L.ratification({"expired": true})[
			"expired_no_ratification_presented_same"] \
			or L.ratification({"no_ratification": true})[
			"no_ratification_unratified_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-ratification/variant distinct")
	if L.ratification_event("offering")[
			"verdict"] != "offered" \
			or L.ratification_event("ratifying")[
			"verdict"] != "ratified" \
			or L.ratification_event("conditioning")[
			"verdict"] != "conditional" \
			or L.ratification_event("activating")[
			"verdict"] != "active" \
			or L.ratification_event("refusing")[
			"verdict"] != "refused" \
			or L.ratification_event("expiring")[
			"verdict"] != "expired" \
			or L.ratification_event("revoking")[
			"verdict"] != "revoked" \
			or L.ratification_event("voiding")[
			"verdict"] != "void" \
			or L.ratification_event("displaying")[
			"verdict"] != "displayed" \
			or L.ratification_event("withholding")[
			"verdict"] != "unratified":
		fails += 1; lines.append("events")
	if L.ratification_boundary("expired",
			"save_load")["expired_unratified_by_boundary"] \
			or L.ratification_boundary("unknown",
			"transfer")["unknown_assumed_unratified_by_boundary"] \
			or L.ratification_boundary("void",
			"transform")["void_active_by_boundary"] \
			or L.ratification_boundary("no_ratification",
			"transfer")["no_ratification_unratified_by_boundary"] \
			or L.ratification_boundary("offered",
			"save_load")["ratification_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reciprocity_delegation_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.72 neighbour")
	var B = load(
		"res://scripts/look_panel_guarantee_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.71 neighbour")
	var C = load(
		"res://scripts/look_panel_commitment_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.70 neighbour")
	var D = load(
		"res://scripts/look_panel_delegation_table_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("earlier look-panel delegation owner preserved")
	var E = load(
		"res://scripts/report_ratification_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report ratification owner preserved")
	var F = load(
		"res://scripts/scheduler_reciprocity_ratification_forms.gd")
	if int(F.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler ratification owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-95-01-F21-15-73-ratification") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_73_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
