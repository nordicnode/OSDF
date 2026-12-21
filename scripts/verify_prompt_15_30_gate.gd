extends SceneTree
## Prompt 15.30 gate PARTIAL: look-panel authority
## forms census 3 surfaces x 7 authority forms x 3
## boundaries = 48 rowed + 15 impossible, full
## 70.47 tuple per row; inspection not an
## authority act and grants no control, forbid/
## claim/dump/melt/assign authority acts identical
## from panel and elsewhere, another's property
## no-authority without consent, personal dump
## refused without consent or override, revoked/
## expired/contested/refused/no-authority distinct,
## transfer and persistence exact.
## VERIFY-52.21-15-30-authority.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_authority_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append("validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			for b in L.BOUNDARIES:
				var v = L.resolve(s, f, b)["verdict"]
				if v == "rowed":
					rowed += 1
				elif v == "impossible":
					impossible += 1
	lines.append("surfaces=%d forms=%d boundaries=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), L.BOUNDARIES.size(), rowed, impossible])
	if rowed != 48 or impossible != 15:
		fails += 1; lines.append("census")
	var insp = L.panel_action("inspect",
		{"target_owner": "other_civilisation",
		"authority_state": "contested"})
	if not insp["allowed"] or insp["authority_act"] \
			or insp["inspection_grants_authority"]:
		fails += 1; lines.append("inspection grants nothing")
	if L.panel_action("forbid", {})["verdict"] \
			!= "granted" \
			or L.panel_action("forbid",
			{"via_panel": false})["verdict"] \
			!= "granted":
		fails += 1; lines.append("panel same as elsewhere")
	if L.panel_action("forbid",
			{"target_owner": "visitor"})["verdict"] \
			!= "no_authority" \
			or L.panel_action("dump",
			{"target_owner": "personal"})["verdict"] \
			!= "refused" \
			or L.panel_action("dump",
			{"target_owner": "personal",
			"override": true})["verdict"] \
			!= "overridden":
		fails += 1; lines.append("another/personal property")
	for st in ["revoked", "expired", "contested",
			"refused", "no_authority"]:
		var r = L.panel_action("melt",
			{"authority_state": st})
		if r["verdict"] != st or r["allowed"]:
			fails += 1; lines.append("state " + st)
	if L.panel_action("claim",
			{"actor_kind": "delegate",
			"authority_state": "delegated"})["verdict"] \
			!= "delegated" \
			or L.authority_event("transfer_death")[
			"verdict"] != "transferred" \
			or L.authority_event("mid_act_revoke")[
			"verdict"] != "revoked":
		fails += 1; lines.append("delegation/transfer")
	if L.authority_boundary("contested",
			"transfer")["contest_resolved_by_boundary"] \
			or L.authority_boundary("unknown",
			"save_load")["unknown_made_authorised"]:
		fails += 1; lines.append("persistence exact")
	var A = load("res://scripts/look_panel_topology_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.29 neighbour")
	var B = load("res://scripts/look_panel_selection_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.28 neighbour")
	var C = load("res://scripts/look_panel_equivalence_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.27 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-52.21-15-30-authority") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_30_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
