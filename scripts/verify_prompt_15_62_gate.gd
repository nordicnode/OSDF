extends SceneTree
## Prompt 15.62 gate PARTIAL: look-panel
## attestation forms census 5 surfaces x 9
## attestation forms x 3 transitions
## (unattested/attested/revocation)
## = 135 rowed + 0 impossible, full 70.79 tuple
## per row; attested subjects only a rowed
## panel entry, described tile, listed unit,
## building entry or standing look list,
## attestors only the panel definition, a
## cursor state, a description category or a
## selection state, attestation kind, evidence
## basis, verification method and dispute
## handling named in words, case attesting,
## attested, verified, disputed, revoking,
## revoked or expired only under rowed evidence,
## verification, expiry/revocation and dispute
## rules, attesting only by rowed rule, verified
## never merely attested, revoked never
## no-attestation, verified displayed for a case
## whose rowed attestation was revoked while a
## second case shares that verification never
## occurs, revoked attestation never returns as
## no-attestation on reload where no
## no-attestation state was rowed,
## no-attestation never unattested, persistence
## exact.
## Earlier attestation owners report and
## scheduler re-validated preserved; distinct
## file/class, no collision.
## VERIFY-84-01-F21-15-62-attestation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_attestation_table_forms.gd")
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
	for v in ["unattested", "attesting", "attested", "verified", "disputed", "revoking", "revoked", "expired", "no_attestation"]:
		if L.attestation({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["revoked_verified_second_case_shares",
			"revoked_no_attestation_no_no_attestation_reload",
			"attested_unrowed_attestor",
			"accepted_beyond_unrowed_evidence_basis",
			"dispute_handling_invented_contrary_rows",
			"verified_presented_attested",
			"revoked_presented_no_attestation",
			"no_attestation_presented_unattested",
			"attestation_invented_none_made",
			"attestation_display_accident",
			"attested_presented_unattested",
			"disputed_presented_verified"]:
		if L.attestation({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.attestation(
			{"unknown_attestation": true})[
			"unknown_assumed_unattested"] \
			or L.attestation({"no_attestation": true})[
			"pool"] != "no attestation" \
			or L.attestation({"attested": true})[
			"attested_unattested_same"] \
			or L.attestation({"verified": true})[
			"verified_attested_presented_same"] \
			or L.attestation({"revoked": true})[
			"revoked_no_attestation_presented_same"] \
			or L.attestation({"no_attestation": true})[
			"no_attestation_unattested_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-attestation/variant distinct")
	if L.attestation_event("attesting")[
			"verdict"] != "attesting" \
			or L.attestation_event("accepting")[
			"verdict"] != "attested" \
			or L.attestation_event("verifying")[
			"verdict"] != "verified" \
			or L.attestation_event("disputing")[
			"verdict"] != "disputed" \
			or L.attestation_event("revoking")[
			"verdict"] != "revoking" \
			or L.attestation_event("revoked")[
			"verdict"] != "revoked" \
			or L.attestation_event("expiring")[
			"verdict"] != "expired" \
			or L.attestation_event("displaying")[
			"verdict"] != "displayed" \
			or L.attestation_event("withholding")[
			"verdict"] != "unattested":
		fails += 1; lines.append("events")
	if L.attestation_boundary("revoked",
			"save_load")["revoked_no_attestation_by_boundary"] \
			or L.attestation_boundary("unknown",
			"transfer")["unknown_assumed_unattested_by_boundary"] \
			or L.attestation_boundary("revoked",
			"transform")["revoked_verified_by_boundary"] \
			or L.attestation_boundary("no_attestation",
			"transfer")["no_attestation_unattested_by_boundary"] \
			or L.attestation_boundary("attested",
			"save_load")["attestation_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_delegation_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.61 neighbour")
	var B = load(
		"res://scripts/look_panel_substitution_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.60 neighbour")
	var C = load(
		"res://scripts/look_panel_saturation_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.59 neighbour")
	var D = load(
		"res://scripts/report_attestation_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report attestation owner preserved")
	var E = load(
		"res://scripts/scheduler_attestation_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler attestation owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-84-01-F21-15-62-attestation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_62_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
