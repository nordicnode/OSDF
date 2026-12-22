extends SceneTree
## Prompt 15.70 gate PARTIAL: look-panel
## commitment forms census 5 surfaces x 9
## commitment forms x 3 transitions
## (uncommitted/committed/breach)
## = 135 rowed + 0 impossible, full 70.87 tuple
## per row; committed subjects only a rowed
## look cursor entry, tile contents entry, unit
## or item look row, building look entry or look
## panel detail display, committing parties only
## the committing look designation, cursor state,
## contents category or panel state, commitment
## trigger, commitment scope, commitment
## duration, release rule and breach consequence
## named in words, case offered, committed,
## conditional, active, fulfilled, expired,
## released or breached only under rowed trigger,
## scope and duration rules, committing only by
## rowed rule, breached never merely conditional,
## released never no-commitment, fulfilled
## commitment displayed for a breached case while
## a second case shares that commitment never
## occurs, released commitment never returns as
## merely uncommitted on reload where no
## uncommitted state was rowed, no-commitment
## never uncommitted, persistence exact. Earlier
## commitment owners report and scheduler
## re-validated preserved; distinct file/class,
## no collision.
## VERIFY-92-01-F21-15-70-commitment.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_commitment_table_forms.gd")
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
	for v in ["uncommitted", "offered", "committed", "conditional", "active", "fulfilled", "expired", "released", "breached", "no_commitment"]:
		if L.commitment({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["breached_fulfilled_second_case_shares",
			"released_uncommitted_no_uncommitted_reload",
			"committed_unrowed_party",
			"accepted_beyond_unrowed_scope",
			"commitment_outcome_invented_contrary_rows",
			"breached_presented_conditional",
			"released_presented_no_commitment",
			"no_commitment_presented_uncommitted",
			"commitment_invented_none_made",
			"commitment_display_accident",
			"offered_presented_uncommitted",
			"committed_presented_offered"]:
		if L.commitment({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.commitment(
			{"unknown_commitment": true})[
			"unknown_assumed_uncommitted"] \
			or L.commitment({"no_commitment": true})[
			"pool"] != "no commitment" \
			or L.commitment({"offered": true})[
			"offered_uncommitted_same"] \
			or L.commitment({"breached": true})[
			"breached_conditional_presented_same"] \
			or L.commitment({"released": true})[
			"released_no_commitment_presented_same"] \
			or L.commitment({"no_commitment": true})[
			"no_commitment_uncommitted_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-commitment/variant distinct")
	if L.commitment_event("offering")[
			"verdict"] != "offered" \
			or L.commitment_event("committing")[
			"verdict"] != "committed" \
			or L.commitment_event("conditioning")[
			"verdict"] != "conditional" \
			or L.commitment_event("activating")[
			"verdict"] != "active" \
			or L.commitment_event("fulfilling")[
			"verdict"] != "fulfilled" \
			or L.commitment_event("expiring")[
			"verdict"] != "expired" \
			or L.commitment_event("releasing")[
			"verdict"] != "released" \
			or L.commitment_event("breaching")[
			"verdict"] != "breached" \
			or L.commitment_event("displaying")[
			"verdict"] != "displayed" \
			or L.commitment_event("withholding")[
			"verdict"] != "uncommitted":
		fails += 1; lines.append("events")
	if L.commitment_boundary("released",
			"save_load")["released_uncommitted_by_boundary"] \
			or L.commitment_boundary("unknown",
			"transfer")["unknown_assumed_uncommitted_by_boundary"] \
			or L.commitment_boundary("breached",
			"transform")["breached_fulfilled_by_boundary"] \
			or L.commitment_boundary("no_commitment",
			"transfer")["no_commitment_uncommitted_by_boundary"] \
			or L.commitment_boundary("offered",
			"save_load")["commitment_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_consent_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.69 neighbour")
	var B = load(
		"res://scripts/look_panel_reciprocity_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.68 neighbour")
	var C = load(
		"res://scripts/look_panel_reward_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.67 neighbour")
	var D = load(
		"res://scripts/report_commitment_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report commitment owner preserved")
	var E = load(
		"res://scripts/scheduler_commitment_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler commitment owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-92-01-F21-15-70-commitment") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_70_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
