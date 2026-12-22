extends SceneTree
## Prompt 15.77 gate PARTIAL: look-panel
## reciprocity custody registration forms census
## 5 surfaces x 10 registration forms x 3
## transitions (unattested/attested/refused)
## = 150 rowed + 0 impossible, full 70.94 tuple
## per row; registered subjects only a rowed
## individual look entry, unit or item entry,
## tile-content figure, description line or
## standing look list, registrar only the look
## cursor or panel entry, unit or item list or
## description category, beneficiary only the
## inspected unit or item, panel state or cursor
## or navigation state, registration trigger,
## registration scope, registration identifier,
## registration duration and deregistration rule
## named in words, case offered, registered,
## conditional, active, refused, expired,
## deregistered or void only under rowed trigger,
## scope, identifier, duration and deregistration
## rules, registration only by rowed rule, void
## never merely conditional, expired never
## no-registration, deregistered never
## never-registered, active registration displayed
## for a void case while a second case shares that
## registration never occurs, expired registration
## never returns as merely unregistered on reload
## where no unregistered state was rowed,
## no-registration never unregistered, persistence
## exact. Earlier registration owners report and
## scheduler and earlier look-panel reciprocity
## delegation owner (15.72), ratification owner
## (15.73), waiver owner (15.74), custody owner
## (15.75) and custody attestation owner (15.76)
## re-validated preserved; distinct file/class,
## no collision.
## VERIFY-99-01-F21-15-77-registration.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_custody_registration_table_forms.gd")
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
	if rowed != 150 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unregistered", "offered", "registered", "conditional", "active", "refused", "expired", "deregistered", "void", "no_registration"]:
		if L.registration({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["void_active_second_case_shares",
			"expired_unregistered_no_unregistered_reload",
			"registered_unrowed_registrar",
			"registered_unrowed_beneficiary",
			"registered_beyond_unrowed_scope",
			"registered_beyond_unrowed_identifier",
			"registered_beyond_unrowed_duration",
			"registration_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_registration",
			"deregistered_presented_never_registered",
			"no_registration_presented_unregistered",
			"registration_invented_none_made",
			"registration_display_accident",
			"offered_presented_unregistered",
			"registered_presented_offered",
			"rows_invented_host_silent"]:
		if L.registration({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.registration(
			{"unknown_registration": true})[
			"unknown_assumed_unregistered"] \
			or L.registration({"no_registration": true})[
			"pool"] != "no registration" \
			or L.registration({"offered": true})[
			"offered_unregistered_same"] \
			or L.registration({"void": true})[
			"void_conditional_presented_same"] \
			or L.registration({"expired": true})[
			"expired_no_registration_presented_same"] \
			or L.registration({"no_registration": true})[
			"no_registration_unregistered_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-registration/variant distinct")
	if L.registration_event("offering")[
			"verdict"] != "offered" \
			or L.registration_event("registering")[
			"verdict"] != "registered" \
			or L.registration_event("conditioning")[
			"verdict"] != "conditional" \
			or L.registration_event("activating")[
			"verdict"] != "active" \
			or L.registration_event("refusing")[
			"verdict"] != "refused" \
			or L.registration_event("expiring")[
			"verdict"] != "expired" \
			or L.registration_event("deregistering")[
			"verdict"] != "deregistered" \
			or L.registration_event("voiding")[
			"verdict"] != "void" \
			or L.registration_event("displaying")[
			"verdict"] != "displayed" \
			or L.registration_event("withholding")[
			"verdict"] != "unregistered":
		fails += 1; lines.append("events")
	if L.registration_boundary("expired",
			"save_load")["expired_unregistered_by_boundary"] \
			or L.registration_boundary("unknown",
			"transfer")["unknown_assumed_unregistered_by_boundary"] \
			or L.registration_boundary("void",
			"transform")["void_active_by_boundary"] \
			or L.registration_boundary("no_registration",
			"transfer")["no_registration_unregistered_by_boundary"] \
			or L.registration_boundary("offered",
			"save_load")["registration_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reciprocity_custody_attestation_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.76 neighbour")
	var B = load(
		"res://scripts/look_panel_reciprocity_custody_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.75 neighbour")
	var C = load(
		"res://scripts/look_panel_reciprocity_waiver_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.74 neighbour")
	var D = load(
		"res://scripts/look_panel_reciprocity_ratification_table_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("15.73 neighbour")
	var E = load(
		"res://scripts/look_panel_reciprocity_delegation_table_forms.gd")
	if not E.validate().is_empty():
		fails += 1; lines.append("15.72 neighbour")
	var F = load(
		"res://scripts/report_registration_forms.gd")
	if int(F.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report registration owner preserved")
	var G = load(
		"res://scripts/scheduler_reciprocity_registration_forms.gd")
	if int(G.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reciprocity registration owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-99-01-F21-15-77-registration") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_77_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
