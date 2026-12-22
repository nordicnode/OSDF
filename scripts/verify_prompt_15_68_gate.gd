extends SceneTree
## Prompt 15.68 gate PARTIAL: look-panel
## reciprocity forms census 5 surfaces x 9
## reciprocity forms x 3 transitions
## (unreciprocated/reciprocated/imbalance)
## = 135 rowed + 0 impossible, full 70.85 tuple
## per row; reciprocated subjects only a rowed
## individual looked-at object, detail row,
## description entry, selection state or status
## line, counterparts only the counterpart
## object, paired detail row, panel designation,
## selection category or readout state,
## reciprocal trigger, return kind, return
## amount or value, return timing and imbalance
## tolerance named in words, case offered,
## accepted, reciprocated, imbalanced, deferred,
## refused or waived only under rowed trigger,
## kind, amount, timing and tolerance rules,
## reciprocating only by rowed rule, imbalanced
## never merely deferred, refused never
## no-reciprocity, settled return displayed for
## an imbalanced case while a second case
## shares that return never occurs, refused
## return never returns as no-reciprocity on
## reload where no no-reciprocity state was
## rowed, no-reciprocity never unreciprocated,
## persistence exact. Earlier reciprocity owners
## report and scheduler re-validated preserved;
## distinct file/class, no collision.
## VERIFY-90-01-F21-15-68-reciprocity.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reciprocity_table_forms.gd")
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
	for v in ["unreciprocated", "offered", "accepted", "reciprocated", "imbalanced", "deferred", "refused", "waived", "no_reciprocity"]:
		if L.reciprocity({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["imbalanced_settled_second_case_shares",
			"refused_no_reciprocity_no_no_reciprocity_reload",
			"reciprocated_unrowed_counterpart",
			"accepted_beyond_unrowed_trigger",
			"return_amount_outcome_invented_contrary_rows",
			"imbalanced_presented_deferred",
			"refused_presented_no_reciprocity",
			"no_reciprocity_presented_unreciprocated",
			"reciprocity_invented_none_made",
			"return_display_accident",
			"offered_presented_unreciprocated",
			"reciprocated_presented_accepted"]:
		if L.reciprocity({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.reciprocity(
			{"unknown_reciprocity": true})[
			"unknown_assumed_unreciprocated"] \
			or L.reciprocity({"no_reciprocity": true})[
			"pool"] != "no reciprocity" \
			or L.reciprocity({"offered": true})[
			"offered_unreciprocated_same"] \
			or L.reciprocity({"imbalanced": true})[
			"imbalanced_deferred_presented_same"] \
			or L.reciprocity({"refused": true})[
			"refused_no_reciprocity_presented_same"] \
			or L.reciprocity({"no_reciprocity": true})[
			"no_reciprocity_unreciprocated_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-reciprocity/variant distinct")
	if L.reciprocity_event("offering")[
			"verdict"] != "offered" \
			or L.reciprocity_event("accepting")[
			"verdict"] != "accepted" \
			or L.reciprocity_event("returning")[
			"verdict"] != "reciprocated" \
			or L.reciprocity_event("imbalancing")[
			"verdict"] != "imbalanced" \
			or L.reciprocity_event("deferring")[
			"verdict"] != "deferred" \
			or L.reciprocity_event("refusing")[
			"verdict"] != "refused" \
			or L.reciprocity_event("waiving")[
			"verdict"] != "waived" \
			or L.reciprocity_event("displaying")[
			"verdict"] != "displayed" \
			or L.reciprocity_event("withholding")[
			"verdict"] != "unreciprocated":
		fails += 1; lines.append("events")
	if L.reciprocity_boundary("refused",
			"save_load")["refused_no_reciprocity_by_boundary"] \
			or L.reciprocity_boundary("unknown",
			"transfer")["unknown_assumed_unreciprocated_by_boundary"] \
			or L.reciprocity_boundary("imbalanced",
			"transform")["imbalanced_settled_by_boundary"] \
			or L.reciprocity_boundary("no_reciprocity",
			"transfer")["no_reciprocity_unreciprocated_by_boundary"] \
			or L.reciprocity_boundary("offered",
			"save_load")["reciprocity_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reward_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.67 neighbour")
	var B = load(
		"res://scripts/look_panel_sanction_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.66 neighbour")
	var C = load(
		"res://scripts/look_panel_exemption_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.65 neighbour")
	var D = load(
		"res://scripts/report_reciprocity_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report reciprocity owner preserved")
	var E = load(
		"res://scripts/scheduler_reciprocity_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reciprocity owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-90-01-F21-15-68-reciprocity") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_68_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
