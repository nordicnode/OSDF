extends SceneTree
## Prompt 15.39 gate PARTIAL: look-panel
## custody forms census 6 surfaces
## x 9 custody forms x 7 transitions
## (acquire/hold/transfer/lose/seize/
## contest/reclaim) = 378 rowed + 0
## impossible, full 70.56 tuple per row;
## panel and viewing session hold only
## claimed focus and description custody
## by assignment, looking never owns,
## carries, buys, captures or seizes the
## inspected creature, item or tile,
## exactly one subject holds panel focus,
## transfer atomic with description and
## subject focus together and refusal
## leaving prior holder, subject moving,
## dying or removed loses focus stated
## and never reclaims the description,
## closing releases focus unheld without
## abandoning the subject, stacked
## contest ordered explicit selection
## then listing order with loser recorded
## deferred, reclaim by player reselection
## of a present eligible subject on its
## surviving claim with no substitute as
## original, container and contents and
## subject and successor separate rows,
## custody re-judged on load, persistence
## exact.
## VERIFY-61-01-F21-15-39-custody.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_custody_forms.gd")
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
	if rowed != 378 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["owned", "possessed", "carried",
			"stored", "claimed", "contested",
			"seized", "abandoned", "unheld",
			"no_custody", "worn",
			"held_in_trust"]:
		if L.custody({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["two_holders",
			"focus_none_panel_open",
			"removed_reclaims",
			"transfer_drops",
			"transfer_duplicates",
			"transfer_silent_reassign",
			"loss_no_consequence",
			"loss_excess_consequence",
			"contest_unfavoured",
			"contest_never_resolved",
			"reclaim_no_claim",
			"reclaim_refused_rowed"]:
		if L.custody({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.custody(
			{"unknown_custody": true})[
			"unknown_assumed_owned"] \
			or L.custody({"no_custody": true})[
			"holder"] != "no holder" \
			or L.custody({"possessed": true})[
			"possessed_owned"] \
			or L.custody({"claimed": true})[
			"claimed_settled"] \
			or L.custody({"contested": true})[
			"contested_resolved"] \
			or L.custody({"seized": true})[
			"seized_voluntary"] \
			or L.custody({})[
			"looking_acquires_subject"]:
		fails += 1; lines.append(
			"unknown/no-custody/variant distinct")
	if L.custody_event("transferring")[
			"verdict"] != "transferred" \
			or L.custody_event("contesting")[
			"verdict"] != "contested" \
			or L.custody_event("reclaiming")[
			"verdict"] != "reclaimed" \
			or L.custody_event("seizing")[
			"verdict"] != "seized":
		fails += 1; lines.append("events")
	if L.custody_boundary("claimed",
			"save_load")[
			"two_holders_by_boundary"] \
			or L.custody_boundary("unknown",
			"transfer")[
			"unknown_assumed_owned_by_boundary"] \
			or L.custody_boundary("contested",
			"transform")[
			"contest_unfavoured_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_dependency_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.38 neighbour")
	var B = load(
		"res://scripts/look_panel_representation_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.37 neighbour")
	var C = load(
		"res://scripts/look_panel_identity_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.36 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-61-01-F21-15-39-custody") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_39_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
