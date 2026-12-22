extends SceneTree
## Prompt 15.81 gate PARTIAL: look-panel reciprocity custody quorum
## forms census 6 surfaces x 9 quorum forms x 3 transitions
## (unquorate/quorate/lapsed) = 162 rowed + 0 impossible, full 70.98
## tuple per row; quorum subjects only a rowed looked-at entry,
## contents entry, cursor figure, scroll figure or standing look
## list, quorum counter only the cursor designation, panel state or
## contents category, beneficiary only the original entry, look
## designation or panel state, quorum trigger, quorum scope, quorum
## threshold and quorum duration named in words, case proposed,
## quorate, conditional, suspended, lapsed, expired, void or
## recessed only under rowed trigger, scope, threshold and duration
## rules, quorum counting only by rowed rule, void never merely
## conditional, expired never no-quorum, lapsed never never-quorate,
## a quorate case displayed whose rowed quorum was void while a
## second case shares that quorum counter never occurs, expired
## quorum never returns as merely unquorate on reload where no
## unquorate state was rowed, no-quorum never unquorate, persistence
## exact. Earlier quorum owners report and scheduler and earlier
## look-panel reciprocity delegation owner (15.72), ratification
## owner (15.73), waiver owner (15.74), custody owner (15.75),
## custody attestation owner (15.76), custody registration owner
## (15.77), custody nomination owner (15.78), custody summons owner
## (15.79) and custody adjournment owner (15.80) re-validated
## preserved; distinct file/class, no collision.
## VERIFY-103-01-F21-15-81-quorum.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_custody_quorum_table_forms.gd")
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
	if rowed != 162 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unquorate", "proposed", "quorate", "conditional", "suspended", "lapsed", "expired", "void", "recessed", "no_quorum"]:
		if L.quorum({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_quorate_second_case_shares_counter",
			"expired_unquorate_no_unquorate_reload",
			"quorate_unrowed_counter",
			"quorate_unrowed_beneficiary",
			"quorate_beyond_unrowed_scope",
			"quorate_beyond_unrowed_threshold",
			"quorate_beyond_unrowed_duration",
			"quorum_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_quorum",
			"lapsed_presented_never_quorate",
			"no_quorum_presented_unquorate",
			"quorum_invented_none_declared",
			"quorum_display_accident",
			"proposed_presented_unquorate",
			"quorate_presented_proposed",
			"rows_invented_host_silent"]:
		if L.quorum({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.quorum(
			{"unknown_quorum": true})[
			"unknown_assumed_unquorate"] \
			or L.quorum({"no_quorum": true})[
			"pool"] != "no quorum" \
			or L.quorum({"proposed": true})[
			"proposed_unquorate_same"] \
			or L.quorum({"void": true})[
			"void_conditional_presented_same"] \
			or L.quorum({"expired": true})[
			"expired_no_quorum_presented_same"] \
			or L.quorum({"no_quorum": true})[
			"no_quorum_unquorate_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-quorum/variant distinct")
	if L.quorum_event("proposing")[
			"verdict"] != "proposed" \
			or L.quorum_event("counting")[
			"verdict"] != "quorate" \
			or L.quorum_event("conditioning")[
			"verdict"] != "conditional" \
			or L.quorum_event("suspending")[
			"verdict"] != "suspended" \
			or L.quorum_event("lapsing")[
			"verdict"] != "lapsed" \
			or L.quorum_event("expiring")[
			"verdict"] != "expired" \
			or L.quorum_event("voiding")[
			"verdict"] != "void" \
			or L.quorum_event("recessing")[
			"verdict"] != "recessed" \
			or L.quorum_event("displaying")[
			"verdict"] != "displayed" \
			or L.quorum_event("withholding")[
			"verdict"] != "unquorate":
		fails += 1; lines.append("events")
	if L.quorum_boundary("expired",
			"save_load")["expired_unquorate_by_boundary"] \
			or L.quorum_boundary("unknown",
			"transfer")["unknown_assumed_unquorate_by_boundary"] \
			or L.quorum_boundary("void",
			"transform")["void_quorate_by_boundary"] \
			or L.quorum_boundary("no_quorum",
			"transfer")["no_quorum_unquorate_by_boundary"] \
			or L.quorum_boundary("proposed",
			"save_load")["quorum_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reciprocity_custody_adjournment_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.80 neighbour")
	var B = load(
		"res://scripts/look_panel_reciprocity_custody_summons_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.79 neighbour")
	var C = load(
		"res://scripts/look_panel_reciprocity_custody_nomination_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.78 neighbour")
	var D = load(
		"res://scripts/look_panel_reciprocity_custody_registration_table_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("15.77 neighbour")
	var E = load(
		"res://scripts/look_panel_reciprocity_custody_attestation_table_forms.gd")
	if not E.validate().is_empty():
		fails += 1; lines.append("15.76 neighbour")
	var F = load(
		"res://scripts/look_panel_reciprocity_custody_table_forms.gd")
	if not F.validate().is_empty():
		fails += 1; lines.append("15.75 neighbour")
	var G = load(
		"res://scripts/look_panel_reciprocity_waiver_table_forms.gd")
	if not G.validate().is_empty():
		fails += 1; lines.append("15.74 neighbour")
	var H = load(
		"res://scripts/look_panel_reciprocity_ratification_table_forms.gd")
	if not H.validate().is_empty():
		fails += 1; lines.append("15.73 neighbour")
	var I = load(
		"res://scripts/look_panel_reciprocity_delegation_table_forms.gd")
	if not I.validate().is_empty():
		fails += 1; lines.append("15.72 neighbour")
	var J = load(
		"res://scripts/report_quorum_forms.gd")
	if int(J.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report quorum owner preserved")
	var K = load(
		"res://scripts/scheduler_reciprocity_quorum_forms.gd")
	if int(K.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reciprocity quorum owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-103-01-F21-15-81-quorum") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_81_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
