extends SceneTree
## Prompt 15.65 gate PARTIAL: look-panel exemption
## forms census 5 surfaces x 9 exemption forms x 3
## transitions (unexempted/exempted/revocation)
## = 135 rowed + 0 impossible, full 70.82 tuple
## per row; exempted subjects only a rowed
## look-cursor entry, tile-contents item, unit
## description, building detail or navigation
## state, grantors only a prior cursor designation,
## a contents category, a description state or a
## navigation category, exemption kind,
## eligibility condition, exemption scope, duration
## or expiry rule and revocation trigger named in
## words, case applying, exempt, partially-exempt,
## expired, revoked, denied or lapsed only under
## rowed eligibility, scope and duration rules,
## exempting only by rowed rule, partial never
## read as full, revoked never merely expired,
## denied never no-exemption, live exemption
## displayed for a revoked case while a second
## case shares that grant never occurs, denied
## exemption never returns as no-exemption on
## reload where no no-exemption state was rowed,
## no-exemption never unexempted, persistence
## exact. Earlier exemption owners report and
## scheduler re-validated preserved; distinct
## file/class, no collision.
## VERIFY-87-01-F21-15-65-exemption.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_exemption_table_forms.gd")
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
	for v in ["unexempted", "applying", "exempt", "partially_exempt", "expired", "revoked", "denied", "lapsed", "no_exemption"]:
		if L.exemption({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["revoked_live_second_case_shares",
			"denied_no_exemption_no_no_exemption_reload",
			"exempted_unrowed_grantor",
			"accepted_beyond_unrowed_eligibility",
			"scope_outcome_invented_contrary_rows",
			"revoked_presented_expired",
			"denied_presented_no_exemption",
			"no_exemption_presented_unexempted",
			"exemption_invented_none_granted",
			"exemption_display_accident",
			"applying_presented_unexempted",
			"partially_exempt_presented_exempt"]:
		if L.exemption({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.exemption(
			{"unknown_exemption": true})[
			"unknown_assumed_unexempted"] \
			or L.exemption({"no_exemption": true})[
			"pool"] != "no exemption" \
			or L.exemption({"applying": true})[
			"applying_unexempted_same"] \
			or L.exemption({"revoked": true})[
			"revoked_expired_presented_same"] \
			or L.exemption({"denied": true})[
			"denied_no_exemption_presented_same"] \
			or L.exemption({"no_exemption": true})[
			"no_exemption_unexempted_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-exemption/variant distinct")
	if L.exemption_event("applying")[
			"verdict"] != "applying" \
			or L.exemption_event("granting")[
			"verdict"] != "exempt" \
			or L.exemption_event("partially_granting")[
			"verdict"] != "partially_exempt" \
			or L.exemption_event("expiring")[
			"verdict"] != "expired" \
			or L.exemption_event("revoking")[
			"verdict"] != "revoked" \
			or L.exemption_event("denying")[
			"verdict"] != "denied" \
			or L.exemption_event("lapsing")[
			"verdict"] != "lapsed" \
			or L.exemption_event("displaying")[
			"verdict"] != "displayed" \
			or L.exemption_event("withholding")[
			"verdict"] != "unexempted":
		fails += 1; lines.append("events")
	if L.exemption_boundary("denied",
			"save_load")["denied_no_exemption_by_boundary"] \
			or L.exemption_boundary("unknown",
			"transfer")["unknown_assumed_unexempted_by_boundary"] \
			or L.exemption_boundary("revoked",
			"transform")["revoked_live_by_boundary"] \
			or L.exemption_boundary("no_exemption",
			"transfer")["no_exemption_unexempted_by_boundary"] \
			or L.exemption_boundary("applying",
			"save_load")["exemption_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_appeal_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.64 neighbour")
	var B = load(
		"res://scripts/look_panel_inheritance_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.63 neighbour")
	var C = load(
		"res://scripts/look_panel_attestation_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.62 neighbour")
	var D = load(
		"res://scripts/report_exemption_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report exemption owner preserved")
	var E = load(
		"res://scripts/scheduler_exemption_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler exemption owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-87-01-F21-15-65-exemption") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_65_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
