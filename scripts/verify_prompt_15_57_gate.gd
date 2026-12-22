extends SceneTree
## Prompt 15.57 gate PARTIAL: look-panel
## exception forms census 5 surfaces x 9
## exception forms x 4 transitions
## (grant/apply/expire/revoke)
## = 180 rowed + 0 impossible, full 70.74 tuple
## per row; excepted subjects only a rowed
## looked-at entry, panel line, inspected case
## or cursor case, exception sources only a
## rowed look-panel definition, rowed inspection
## category, rowed cursor state or rowed panel
## category, kind, condition and precedence
## named in words, case excepted, exempt,
## conditional, overridden, suspended, expired
## or revoked only under rowed condition,
## precedence, expiry/revocation and conflict
## rules, excepting only by rowed rule, expired
## never live, revoked never suspended, live
## exemption for an expired case while a second
## case shares that exception never occurs,
## revoked exception never returns as suspended
## on reload where no suspension was rowed,
## no-exception never general, persistence exact.
## Earlier exception owners report and scheduler
## re-validated preserved; distinct file/class,
## no collision.
## VERIFY-79-01-F21-15-57-exception.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_exception_table_forms.gd")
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
	if rowed != 180 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["general", "excepted", "exempt", "conditional", "overridden", "suspended", "expired", "revoked", "no_exception"]:
		if L.exception({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["expired_live_second_case_shares",
			"revoked_suspended_no_suspension_reload",
			"excepted_unrowed_source",
			"overridden_unrowed_trigger",
			"precedence_invented_contrary_rows",
			"expired_presented_live",
			"revoked_presented_suspended",
			"no_exception_presented_general",
			"exception_invented_none_granted",
			"exception_display_accident",
			"conditional_presented_general",
			"suspended_presented_revoked"]:
		if L.exception({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.exception(
			{"unknown_exception": true})[
			"unknown_assumed_general"] \
			or L.exception({"no_exception": true})[
			"pool"] != "no exception" \
			or L.exception({"conditional": true})[
			"conditional_general_same"] \
			or L.exception({"expired": true})[
			"expired_live_presented_same"] \
			or L.exception({"revoked": true})[
			"revoked_suspended_presented_same"] \
			or L.exception({"no_exception": true})[
			"no_exception_general_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-exception/variant distinct")
	if L.exception_event("granting")[
			"verdict"] != "granted" \
			or L.exception_event("applying")[
			"verdict"] != "excepted" \
			or L.exception_event("exempting")[
			"verdict"] != "exempt" \
			or L.exception_event("conditioning")[
			"verdict"] != "conditional" \
			or L.exception_event("overriding")[
			"verdict"] != "overridden" \
			or L.exception_event("suspending")[
			"verdict"] != "suspended" \
			or L.exception_event("expiring")[
			"verdict"] != "expired" \
			or L.exception_event("revoking")[
			"verdict"] != "revoked" \
			or L.exception_event("displaying")[
			"verdict"] != "displayed" \
			or L.exception_event("withholding")[
			"verdict"] != "general":
		fails += 1; lines.append("events")
	if L.exception_boundary("revoked",
			"save_load")["revoked_suspended_by_boundary"] \
			or L.exception_boundary("unknown",
			"transfer")["unknown_assumed_general_by_boundary"] \
			or L.exception_boundary("expired",
			"transform")["expired_live_by_boundary"] \
			or L.exception_boundary("no_exception",
			"transfer")["no_exception_general_by_boundary"] \
			or L.exception_boundary("excepted",
			"save_load")["exception_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_retention_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.56 neighbour")
	var B = load(
		"res://scripts/look_panel_signalling_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.55 neighbour")
	var C = load(
		"res://scripts/look_panel_scope_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.54 neighbour")
	var D = load(
		"res://scripts/report_exception_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report exception owner preserved")
	var E = load(
		"res://scripts/scheduler_exception_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler exception owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-79-01-F21-15-57-exception") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_57_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
