extends SceneTree
## Prompt 15.61 gate PARTIAL: look-panel
## delegation forms census 5 surfaces x 9
## delegation forms x 3 transitions
## (direct/delegated/revocation)
## = 135 rowed + 0 impossible, full 70.78 tuple
## per row; delegated subjects only a rowed
## panel entry, described tile, listed unit,
## building entry or standing look list,
## delegators only the panel definition, a
## cursor state, a selection state or a
## description category, delegate or proxy,
## delegation kind and scope of delegated power
## named in words, case delegated, proxied,
## shared, revoking, revoked, refused or expired
## only under rowed scope, revocation and
## accountability rules, delegating only by
## rowed rule, proxied never direct, revoked
## never no-delegation, delegate displayed for a
## case whose rowed delegation was revoked while
## a second case shares that delegate never
## occurs, revoked delegation never returns as
## direct on reload where no direct state was
## rowed, no-delegation never direct,
## persistence exact.
## Earlier delegation owners report and
## scheduler re-validated preserved; distinct
## file/class, no collision.
## VERIFY-83-01-F21-15-61-delegation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_delegation_table_forms.gd")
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
	for v in ["direct", "delegated", "proxied", "shared", "revoking", "revoked", "refused", "expired", "no_delegation"]:
		if L.delegation({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["revoked_delegate_second_case_shares",
			"revoked_direct_no_direct_reload",
			"delegated_unrowed_delegator",
			"accepted_beyond_unrowed_scope",
			"accountability_invented_contrary_rows",
			"proxied_presented_direct",
			"revoked_presented_no_delegation",
			"no_delegation_presented_direct",
			"delegation_invented_none_granted",
			"delegation_display_accident",
			"delegated_presented_direct",
			"refused_presented_delegated"]:
		if L.delegation({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.delegation(
			{"unknown_delegation": true})[
			"unknown_assumed_direct"] \
			or L.delegation({"no_delegation": true})[
			"pool"] != "no delegation" \
			or L.delegation({"delegated": true})[
			"delegated_direct_same"] \
			or L.delegation({"proxied": true})[
			"proxied_direct_presented_same"] \
			or L.delegation({"revoked": true})[
			"revoked_no_delegation_presented_same"] \
			or L.delegation({"no_delegation": true})[
			"no_delegation_direct_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-delegation/variant distinct")
	if L.delegation_event("delegating")[
			"verdict"] != "delegated" \
			or L.delegation_event("proxying")[
			"verdict"] != "proxied" \
			or L.delegation_event("sharing")[
			"verdict"] != "shared" \
			or L.delegation_event("revoking")[
			"verdict"] != "revoking" \
			or L.delegation_event("revoked")[
			"verdict"] != "revoked" \
			or L.delegation_event("refusing")[
			"verdict"] != "refused" \
			or L.delegation_event("expiring")[
			"verdict"] != "expired" \
			or L.delegation_event("displaying")[
			"verdict"] != "displayed" \
			or L.delegation_event("withholding")[
			"verdict"] != "direct":
		fails += 1; lines.append("events")
	if L.delegation_boundary("revoked",
			"save_load")["revoked_direct_by_boundary"] \
			or L.delegation_boundary("unknown",
			"transfer")["unknown_assumed_direct_by_boundary"] \
			or L.delegation_boundary("revoked",
			"transform")["revoked_delegate_by_boundary"] \
			or L.delegation_boundary("no_delegation",
			"transfer")["no_delegation_direct_by_boundary"] \
			or L.delegation_boundary("delegated",
			"save_load")["delegation_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_substitution_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.60 neighbour")
	var B = load(
		"res://scripts/look_panel_saturation_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.59 neighbour")
	var C = load(
		"res://scripts/look_panel_escalation_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.58 neighbour")
	var D = load(
		"res://scripts/report_delegation_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report delegation owner preserved")
	var E = load(
		"res://scripts/scheduler_delegation_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler delegation owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-83-01-F21-15-61-delegation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_61_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
