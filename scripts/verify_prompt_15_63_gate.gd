extends SceneTree
## Prompt 15.63 gate PARTIAL: look-panel
## inheritance forms census 5 surfaces x 9
## inheritance forms x 3 transitions
## (unclaimed/inherited/revocation)
## = 135 rowed + 0 impossible, full 70.80 tuple
## per row; inherited subjects only a rowed
## look-panel entry, tile or terrain
## description, unit or item description,
## building description or detail page,
## predecessors only a previous look-panel
## entry, an earlier description page, a
## superseded detail entry or a prior cursor
## target, successors only a succeeding
## look-panel entry, a replacement description
## page, a later detail entry or a retained
## cursor target, inheritance kind, succession
## trigger, share or division rule and contest
## handling named in words, case claiming,
## inherited, succeeded, contested, revoking,
## revoked or lapsed only under rowed trigger,
## share and contest rules, claiming only by
## rowed rule, succeeded never merely
## inherited, revoked never no-succession,
## succeeded claim displayed for a case whose
## rowed inheritance was revoked while a
## second case shares that succession never
## occurs, revoked inheritance never returns
## as no-succession on reload where no
## no-succession state was rowed,
## no-succession never unclaimed, persistence
## exact.
## Earlier inheritance owners report and
## scheduler re-validated preserved; distinct
## file/class, no collision.
## VERIFY-85-01-F21-15-63-inheritance.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_inheritance_table_forms.gd")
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
	for v in ["unclaimed", "claiming", "inherited", "succeeded", "contested", "revoking", "revoked", "lapsed", "no_succession"]:
		if L.inheritance({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["revoked_succeeded_second_case_shares",
			"revoked_no_succession_no_no_succession_reload",
			"inherited_unrowed_successor",
			"accepted_beyond_unrowed_share_or_division_rule",
			"contest_handling_invented_contrary_rows",
			"succeeded_presented_inherited",
			"revoked_presented_no_succession",
			"no_succession_presented_unclaimed",
			"inheritance_invented_none_made",
			"inheritance_display_accident",
			"inherited_presented_unclaimed",
			"contested_presented_succeeded"]:
		if L.inheritance({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.inheritance(
			{"unknown_inheritance": true})[
			"unknown_assumed_unclaimed"] \
			or L.inheritance({"no_succession": true})[
			"pool"] != "no succession" \
			or L.inheritance({"inherited": true})[
			"inherited_unclaimed_same"] \
			or L.inheritance({"succeeded": true})[
			"succeeded_inherited_presented_same"] \
			or L.inheritance({"revoked": true})[
			"revoked_no_succession_presented_same"] \
			or L.inheritance({"no_succession": true})[
			"no_succession_unclaimed_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-succession/variant distinct")
	if L.inheritance_event("claiming")[
			"verdict"] != "claiming" \
			or L.inheritance_event("inheriting")[
			"verdict"] != "inherited" \
			or L.inheritance_event("succeeding")[
			"verdict"] != "succeeded" \
			or L.inheritance_event("contesting")[
			"verdict"] != "contested" \
			or L.inheritance_event("revoking")[
			"verdict"] != "revoking" \
			or L.inheritance_event("revoked")[
			"verdict"] != "revoked" \
			or L.inheritance_event("lapsing")[
			"verdict"] != "lapsed" \
			or L.inheritance_event("displaying")[
			"verdict"] != "displayed" \
			or L.inheritance_event("withholding")[
			"verdict"] != "unclaimed":
		fails += 1; lines.append("events")
	if L.inheritance_boundary("revoked",
			"save_load")["revoked_no_succession_by_boundary"] \
			or L.inheritance_boundary("unknown",
			"transfer")["unknown_assumed_unclaimed_by_boundary"] \
			or L.inheritance_boundary("revoked",
			"transform")["revoked_succeeded_by_boundary"] \
			or L.inheritance_boundary("no_succession",
			"transfer")["no_succession_unclaimed_by_boundary"] \
			or L.inheritance_boundary("inherited",
			"save_load")["inheritance_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_attestation_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.62 neighbour")
	var B = load(
		"res://scripts/look_panel_delegation_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.61 neighbour")
	var C = load(
		"res://scripts/look_panel_substitution_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.60 neighbour")
	var D = load(
		"res://scripts/report_inheritance_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report inheritance owner preserved")
	var E = load(
		"res://scripts/scheduler_inheritance_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler inheritance owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-85-01-F21-15-63-inheritance") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_63_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
