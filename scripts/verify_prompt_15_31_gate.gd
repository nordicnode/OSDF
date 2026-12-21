extends SceneTree
## Prompt 15.31 gate PARTIAL: look-panel obligation
## forms census 3 surfaces x 11 obligation forms x
## 3 boundaries = 87 rowed + 12 impossible, full
## 70.48 tuple per row; panel disclosure duty owed
## to the player, known/forbidden/unreachable
## contents listed, undiscovered withheld under
## excuse worded nothing known, fulfilled/
## discharged, pending/overdue, breached/excused,
## transferred/discharged and no-obligation/
## excused distinct, persistence exact.
## VERIFY-53.21-15-31-obligation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_obligation_forms.gd")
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
	if rowed != 87 or impossible != 12:
		fails += 1; lines.append("census")
	if L.disclosure({"shown_accurately": true})[
			"verdict"] != "fulfilled" \
			or L.disclosure({"discharged": true})[
			"verdict"] != "discharged" \
			or L.disclosure({})["verdict"] \
			!= "pending" \
			or L.disclosure(
			{"deadline_passed": true})["verdict"] \
			!= "overdue":
		fails += 1; lines.append("fulfilled/discharged/pending/overdue")
	if L.disclosure({"presented_complete": true})[
			"verdict"] != "breached" \
			or L.disclosure(
			{"known_to_fortress": false})[
			"verdict"] != "excused" \
			or L.disclosure(
			{"duty_exists": false})["verdict"] \
			!= "no_obligation" \
			or L.disclosure(
			{"transferred": true})["verdict"] \
			!= "transferred":
		fails += 1; lines.append("breached/excused/no-obligation/transferred")
	if L.disclosure({"known_to_fortress": false,
			"shown_accurately": true})["verdict"] \
			!= "breached" \
			or L.disclosure(
			{"known_to_fortress": false,
			"presented_complete": true})[
			"verdict"] != "breached" \
			or L.disclosure(
			{"unknown_obligation": true})[
			"unknown_binding"]:
		fails += 1; lines.append("hazard controls")
	if L.obligation_event("transfer_death")[
			"verdict"] != "transferred" \
			or L.obligation_event("conflict_resolve")[
			"verdict"] != "excused" \
			or L.obligation_event("delegate")[
			"verdict"] != "pending":
		fails += 1; lines.append("events")
	if L.obligation_boundary("excused",
			"transfer")[
			"excused_or_breached_by_boundary"] \
			or L.obligation_boundary("unknown",
			"save_load")["unknown_made_binding"]:
		fails += 1; lines.append("persistence exact")
	var A = load("res://scripts/look_panel_authority_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.30 neighbour")
	var B = load("res://scripts/look_panel_topology_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.29 neighbour")
	var C = load("res://scripts/look_panel_selection_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.28 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-53.21-15-31-obligation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_31_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
