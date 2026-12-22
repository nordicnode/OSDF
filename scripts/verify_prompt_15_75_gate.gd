extends SceneTree
## Prompt 15.75 gate PARTIAL: look-panel
## reciprocity custody forms census 5 surfaces
## x 9 custody forms x 3 transitions
## (unwaived/waived/refused)
## = 135 rowed + 0 impossible, full 70.92 tuple
## per row; held subjects only a rowed
## look-panel entry, unit or item description,
## terrain text figure, navigation entry or
## standing look list, custodian only the
## look-panel designation, cursor state,
## inspection category or navigation category,
## depositor only the original look-panel owner,
## cursor designation, inspection state or
## description category, custody trigger, custody
## scope, release condition and custody duration
## named in words, case offered, held,
## conditional, active, refused, released,
## reclaimed or void only under rowed trigger,
## scope, release and duration rules, deposit
## only by rowed rule, void never merely
## conditional, released never no-custody,
## active custody displayed for a void case
## while a second case shares that custody
## never occurs, released custody never returns
## as merely unheld on reload where no unheld
## state was rowed, no-custody never unheld,
## persistence exact. Earlier custody owners
## look-panel, report-escrow and scheduler and
## earlier look-panel delegation owners (15.61,
## 15.72), ratification owner (15.73) and waiver
## owner (15.74) re-validated preserved; distinct
## file/class, no collision.
## VERIFY-97-02-F21-15-75-custody.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_custody_table_forms.gd")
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
	for v in ["unheld", "offered", "held", "conditional", "active", "refused", "released", "reclaimed", "void", "no_custody"]:
		if L.custody({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_active_second_case_shares",
			"released_unheld_no_unheld_reload",
			"held_unrowed_custodian",
			"held_unrowed_depositor",
			"held_beyond_unrowed_scope",
			"held_beyond_unrowed_duration",
			"custody_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"released_presented_no_custody",
			"no_custody_presented_unheld",
			"custody_invented_none_made",
			"custody_display_accident",
			"offered_presented_unheld",
			"held_presented_offered",
			"rows_invented_host_silent"]:
		if L.custody({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.custody(
			{"unknown_custody": true})[
			"unknown_assumed_unheld"] \
			or L.custody({"no_custody": true})[
			"pool"] != "no custody" \
			or L.custody({"offered": true})[
			"offered_unheld_same"] \
			or L.custody({"void": true})[
			"void_conditional_presented_same"] \
			or L.custody({"released": true})[
			"released_no_custody_presented_same"] \
			or L.custody({"no_custody": true})[
			"no_custody_unheld_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-custody/variant distinct")
	if L.custody_event("offering")[
			"verdict"] != "offered" \
			or L.custody_event("depositing")[
			"verdict"] != "held" \
			or L.custody_event("conditioning")[
			"verdict"] != "conditional" \
			or L.custody_event("activating")[
			"verdict"] != "active" \
			or L.custody_event("refusing")[
			"verdict"] != "refused" \
			or L.custody_event("releasing")[
			"verdict"] != "released" \
			or L.custody_event("reclaiming")[
			"verdict"] != "reclaimed" \
			or L.custody_event("voiding")[
			"verdict"] != "void" \
			or L.custody_event("displaying")[
			"verdict"] != "displayed" \
			or L.custody_event("withholding")[
			"verdict"] != "unheld":
		fails += 1; lines.append("events")
	if L.custody_boundary("released",
			"save_load")["released_unheld_by_boundary"] \
			or L.custody_boundary("unknown",
			"transfer")["unknown_assumed_unheld_by_boundary"] \
			or L.custody_boundary("void",
			"transform")["void_active_by_boundary"] \
			or L.custody_boundary("no_custody",
			"transfer")["no_custody_unheld_by_boundary"] \
			or L.custody_boundary("offered",
			"save_load")["custody_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reciprocity_waiver_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.74 neighbour")
	var B = load(
		"res://scripts/look_panel_reciprocity_ratification_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.73 neighbour")
	var C = load(
		"res://scripts/look_panel_reciprocity_delegation_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.72 neighbour")
	var D = load(
		"res://scripts/look_panel_delegation_table_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("earlier look-panel delegation owner preserved")
	var E = load(
		"res://scripts/look_panel_custody_forms.gd")
	if not E.validate().is_empty():
		fails += 1; lines.append("earlier look-panel custody owner preserved")
	var F = load(
		"res://scripts/report_custody_escrow_forms.gd")
	if int(F.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report custody escrow owner preserved")
	var G = load(
		"res://scripts/scheduler_reciprocity_custody_forms.gd")
	if int(G.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reciprocity custody owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-97-02-F21-15-75-custody") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_75_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
