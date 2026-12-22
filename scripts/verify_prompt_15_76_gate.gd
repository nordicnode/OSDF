extends SceneTree
## Prompt 15.76 gate PARTIAL: look-panel
## reciprocity custody attestation forms census
## 5 surfaces x 9 attestation forms x 3
## transitions (unheld/held/refused)
## = 135 rowed + 0 impossible, full 70.93 tuple
## per row; attested subjects only a rowed
## individual look-panel entry, inspected object,
## tile description, unit description or standing
## panel state, attester only the look-panel
## entry, inspected object or panel state,
## beneficiary only the original look-panel
## entry, panel state or description category,
## attestation trigger, attestation scope,
## attestation validity period and revocation
## rule named in words, case offered, attested,
## conditional, active, refused, expired, revoked
## or void only under rowed trigger, scope,
## validity and revocation rules, attestation
## only by rowed rule, void never merely
## conditional, expired never no-attestation,
## revoked never never-attested, active
## attestation displayed for a void case while a
## second case shares that attestation never
## occurs, expired attestation never returns as
## merely unattested on reload where no
## unattested state was rowed, no-attestation
## never unattested, persistence exact. Earlier
## attestation owners look-panel, report and
## scheduler and earlier look-panel reciprocity
## delegation owner (15.72), ratification owner
## (15.73), waiver owner (15.74) and custody
## owner (15.75) re-validated preserved; distinct
## file/class, no collision.
## VERIFY-98-01-F21-15-76-attestation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_custody_attestation_table_forms.gd")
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
	for v in ["unattested", "offered", "attested", "conditional", "active", "refused", "expired", "revoked", "void", "no_attestation"]:
		if L.attestation({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_active_second_case_shares",
			"expired_unattested_no_unattested_reload",
			"attested_unrowed_attester",
			"attested_unrowed_beneficiary",
			"attested_beyond_unrowed_scope",
			"attested_beyond_unrowed_validity_period",
			"attestation_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_attestation",
			"revoked_presented_never_attested",
			"no_attestation_presented_unattested",
			"attestation_invented_none_made",
			"attestation_display_accident",
			"offered_presented_unattested",
			"attested_presented_offered",
			"rows_invented_host_silent"]:
		if L.attestation({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.attestation(
			{"unknown_attestation": true})[
			"unknown_assumed_unattested"] \
			or L.attestation({"no_attestation": true})[
			"pool"] != "no attestation" \
			or L.attestation({"offered": true})[
			"offered_unattested_same"] \
			or L.attestation({"void": true})[
			"void_conditional_presented_same"] \
			or L.attestation({"expired": true})[
			"expired_no_attestation_presented_same"] \
			or L.attestation({"no_attestation": true})[
			"no_attestation_unattested_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-attestation/variant distinct")
	if L.attestation_event("offering")[
			"verdict"] != "offered" \
			or L.attestation_event("attesting")[
			"verdict"] != "attested" \
			or L.attestation_event("conditioning")[
			"verdict"] != "conditional" \
			or L.attestation_event("activating")[
			"verdict"] != "active" \
			or L.attestation_event("refusing")[
			"verdict"] != "refused" \
			or L.attestation_event("expiring")[
			"verdict"] != "expired" \
			or L.attestation_event("revoking")[
			"verdict"] != "revoked" \
			or L.attestation_event("voiding")[
			"verdict"] != "void" \
			or L.attestation_event("displaying")[
			"verdict"] != "displayed" \
			or L.attestation_event("withholding")[
			"verdict"] != "unattested":
		fails += 1; lines.append("events")
	if L.attestation_boundary("expired",
			"save_load")["expired_unattested_by_boundary"] \
			or L.attestation_boundary("unknown",
			"transfer")["unknown_assumed_unattested_by_boundary"] \
			or L.attestation_boundary("void",
			"transform")["void_active_by_boundary"] \
			or L.attestation_boundary("no_attestation",
			"transfer")["no_attestation_unattested_by_boundary"] \
			or L.attestation_boundary("offered",
			"save_load")["attestation_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reciprocity_custody_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.75 neighbour")
	var B = load(
		"res://scripts/look_panel_reciprocity_waiver_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.74 neighbour")
	var C = load(
		"res://scripts/look_panel_reciprocity_ratification_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.73 neighbour")
	var D = load(
		"res://scripts/look_panel_reciprocity_delegation_table_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("15.72 neighbour")
	var E = load(
		"res://scripts/look_panel_attestation_table_forms.gd")
	if not E.validate().is_empty():
		fails += 1; lines.append("earlier look-panel attestation owner preserved")
	var F = load(
		"res://scripts/report_attestation_certification_forms.gd")
	if int(F.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report attestation owner preserved")
	var G = load(
		"res://scripts/scheduler_reciprocity_attestation_forms.gd")
	if int(G.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reciprocity attestation owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-98-01-F21-15-76-attestation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_76_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
