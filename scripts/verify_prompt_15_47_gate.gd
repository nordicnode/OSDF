extends SceneTree
## Prompt 15.47 gate PARTIAL: look-panel
## contention forms census 6 surfaces
## x 9 contention forms x 5 transitions
## (claim/contest/arbitrate/preempt/release)
## = 270 rowed + 0 impossible, full 70.64
## tuple per row; contending subjects only a
## rowed cursor position, listed unit, item
## or building, description panel, paging
## command or zoom command, kind exclusive/
## shared/queued/preemptive/none as rowed,
## contender counted only with rowed claim
## strength, winner only by rowed arbitration
## rule, queued never lost, starved never
## deadlocked, first occupant never seizes
## panel, paging never starved by unreleased
## description claim, no-contention never
## uncontested, persistence exact.
## VERIFY-69-01-F21-15-47-contention.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_contention_forms.gd")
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
	if rowed != 270 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["uncontested", "contested",
			"won", "lost",
			"queued", "preempted",
			"starved", "deadlocked",
			"no_contention"]:
		if L.contention({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["first_occupant_seizes_panel",
			"paging_starved_description_never_released",
			"winner_unrowed_arbitration_rule",
			"contender_without_claim_strength",
			"preemption_invented",
			"arrival_order_alone_not_rowed",
			"queued_presented_lost",
			"starved_presented_deadlocked",
			"no_contention_presented_uncontested",
			"contest_invented_none_rowed",
			"priority_assumed_neighbour",
			"loser_compensation_invented"]:
		if L.contention({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.contention(
			{"unknown_contention": true})[
			"unknown_assumed_uncontested"] \
			or L.contention({"no_contention": true})[
			"contest"] != "no contention" \
			or L.contention({"queued": true})[
			"queued_lost_same"] \
			or L.contention({"starved": true})[
			"starved_deadlocked_same"] \
			or L.contention({"deadlocked": true})[
			"deadlocked_no_contention_same"] \
			or L.contention({"queued": true})[
			"queued_starved_same"]:
		fails += 1; lines.append(
			"unknown/no-contention/variant distinct")
	if L.contention_event("claiming")[
			"verdict"] != "contested" \
			or L.contention_event("arbitrating")[
			"verdict"] != "won" \
			or L.contention_event("queueing")[
			"verdict"] != "queued" \
			or L.contention_event("preempting")[
			"verdict"] != "preempted" \
			or L.contention_event("starving")[
			"verdict"] != "starved" \
			or L.contention_event("deadlocking")[
			"verdict"] != "deadlocked" \
			or L.contention_event("releasing")[
			"verdict"] != "uncontested" \
			or L.contention_event("losing")[
			"verdict"] != "lost":
		fails += 1; lines.append("events")
	if L.contention_boundary("queued",
			"save_load")["queued_lost_by_boundary"] \
			or L.contention_boundary("unknown",
			"transfer")["unknown_assumed_uncontested_by_boundary"] \
			or L.contention_boundary("starved",
			"transform")["starved_deadlocked_by_boundary"] \
			or L.contention_boundary("no_contention",
			"transfer")["no_contention_uncontested_by_boundary"] \
			or L.contention_boundary("contested",
			"save_load")["winner_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_synchronisation_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.46 neighbour")
	var B = load(
		"res://scripts/look_panel_redundancy_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.45 neighbour")
	var C = load(
		"res://scripts/look_panel_propagation_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.44 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-69-01-F21-15-47-contention") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_47_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
