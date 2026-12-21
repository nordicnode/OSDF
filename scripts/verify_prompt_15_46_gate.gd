extends SceneTree
## Prompt 15.46 gate PARTIAL: look-panel
## synchronisation forms census 6 surfaces
## x 9 synchronisation forms x 4 transitions
## (wait/release/skew/desynchronise) = 216
## rowed + 0 impossible, full 70.63 tuple
## per row; coordinating subjects only a rowed
## look cursor, inspected tile, listed unit,
## panel page, description block or none, kind
## barrier/rendezvous/simultaneous-start/
## simultaneous-finish/phase-lock/none as rowed,
## readiness counted only under the rowed
## condition, wait/hold exactly as rowed,
## release only on the rowed trigger, skew
## outside tolerance never synchronised,
## missing never late, contents never ahead
## of cursor, paging never before listing
## settles, desynchronised never
## no-synchronisation, persistence exact.
## VERIFY-68-01-F21-15-46-synchronisation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_synchronisation_forms.gd")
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
	if rowed != 216 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["synchronised", "waiting_at_barrier",
			"released", "skewed",
			"late", "early",
			"missing_participant", "desynchronised",
			"no_synchronisation"]:
		if L.synchronisation({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["contents_ahead_of_cursor",
			"paging_released_before_listing_settles",
			"missing_entry_treated_late",
			"release_unrowed_trigger",
			"ready_without_readiness_condition",
			"wait_hold_invented",
			"wait_forever_missing_participant",
			"skewed_presented_synchronised",
			"missing_presented_late_flag",
			"desynchronised_presented_no_synchronisation",
			"early_release_contrary_rows",
			"barrier_invented_none_rowed"]:
		if L.synchronisation({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.synchronisation(
			{"unknown_synchronisation": true})[
			"unknown_assumed_synchronised"] \
			or L.synchronisation({"no_synchronisation": true})[
			"coordination"] != "no synchronisation" \
			or L.synchronisation({"missing_participant": true})[
			"missing_presented_late"] \
			or L.synchronisation({"skewed": true})[
			"skewed_synchronised_same"] \
			or L.synchronisation({"desynchronised": true})[
			"desynchronised_no_synchronisation_same"] \
			or L.synchronisation({"waiting_at_barrier": true})[
			"waiting_at_barrier_desynchronised_same"]:
		fails += 1; lines.append(
			"unknown/no-sync/variant distinct")
	if L.synchronisation_event("waiting")[
			"verdict"] != "waiting_at_barrier" \
			or L.synchronisation_event("becoming_ready")[
			"verdict"] != "ready" \
			or L.synchronisation_event("releasing")[
			"verdict"] != "released" \
			or L.synchronisation_event("skewing")[
			"verdict"] != "skewed" \
			or L.synchronisation_event("arriving_late")[
			"verdict"] != "late" \
			or L.synchronisation_event("arriving_early")[
			"verdict"] != "early" \
			or L.synchronisation_event("going_missing")[
			"verdict"] != "missing_participant" \
			or L.synchronisation_event("desynchronising")[
			"verdict"] != "desynchronised":
		fails += 1; lines.append("events")
	if L.synchronisation_boundary("skewed",
			"save_load")["skewed_synchronised_by_boundary"] \
			or L.synchronisation_boundary("unknown",
			"transfer")["unknown_assumed_synchronised_by_boundary"] \
			or L.synchronisation_boundary("missing_participant",
			"transform")["missing_late_by_boundary"] \
			or L.synchronisation_boundary("desynchronised",
			"transfer")["desynchronised_no_synchronisation_by_boundary"] \
			or L.synchronisation_boundary("waiting_at_barrier",
			"save_load")["released_early_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_redundancy_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.45 neighbour")
	var B = load(
		"res://scripts/look_panel_propagation_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.44 neighbour")
	var C = load(
		"res://scripts/look_panel_feedback_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.43 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-68-01-F21-15-46-synchronisation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_46_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
