extends SceneTree
## Prompt 15.35 gate PARTIAL: look-panel
## reversibility forms census 4 surfaces x
## 10 reversibility forms x 3 boundaries =
## 120 rowed + 0 impossible, full 70.52
## tuple per row; selection and page undo
## exactly while panel open and subject
## unchanged, moved/dead/gone subject
## approximate or compensated and named,
## panel close or mode change point of no
## return, window the open panel session
## with no invented classic deadline,
## revealed information retained and never
## un-revealed, stale values marked stale,
## filter/sort setting-by-setting with
## recomputed result set, re-applying a
## reversed filter is redo, partial names
## unrecoverable entries, reversible/
## irreversible/partially-reversible/
## compensated/restored/redo/expired-
## window/no-reversal distinct, persistence
## exact.
## VERIFY-57-01-F21-15-35-reversibility.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reversibility_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append(
			"validate " + str(L.validate()))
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
	if rowed != 120 or impossible != 0:
		fails += 1; lines.append("census")
	if L.reversibility({})["verdict"] \
			!= "reversible" \
			or L.reversibility(
			{"irreversible": true})["verdict"] \
			!= "irreversible" \
			or L.reversibility(
			{"partially_reversible": true})[
			"verdict"] != "partially_reversible" \
			or L.reversibility(
			{"compensated": true})["verdict"] \
			!= "compensated":
		fails += 1; lines.append(
			"reversible/irreversible/partial/compensated")
	if L.reversibility({"restored": true})[
			"verdict"] != "restored" \
			or L.reversibility({"redo": true})[
			"verdict"] != "redo" \
			or L.reversibility(
			{"expired_window": true})["verdict"] \
			!= "expired_window" \
			or L.reversibility(
			{"no_reversal": true})["verdict"] \
			!= "no_reversal":
		fails += 1; lines.append(
			"restored/redo/expired/no-reversal")
	if L.reversibility(
			{"revealed_unrevealed": true})[
			"verdict"] != "unrowed" \
			or L.reversibility(
			{"silent_substitute": true})[
			"verdict"] != "unrowed" \
			or L.reversibility(
			{"stale_as_current": true})[
			"verdict"] != "unrowed" \
			or L.reversibility(
			{"discarded_history_restored": true})[
			"verdict"] != "unrowed" \
			or L.reversibility(
			{"unknown_reversibility": true})[
			"unknown_general_undo"]:
		fails += 1; lines.append("hazard controls")
	if L.reversibility({"no_reversal": true})[
			"mode"] != "no mode" \
			or L.reversibility(
			{"compensated": true})[
			"compensated_exact"]:
		fails += 1; lines.append(
			"no-reversal/compensated distinct")
	if L.reversibility_event("restoring")[
			"verdict"] != "restored" \
			or L.reversibility_event("refusing")[
			"verdict"] != "refused" \
			or L.reversibility_event("redoing")[
			"verdict"] != "redo" \
			or L.reversibility_event("expiring")[
			"verdict"] != "expired_window":
		fails += 1; lines.append("events")
	if L.reversibility_boundary("restored",
			"transfer")[
			"revealed_unrevealed_by_boundary"] \
			or L.reversibility_boundary("unknown",
			"save_load")[
			"unknown_made_general_undo"] \
			or L.reversibility_boundary(
			"expired_window", "transform")[
			"discarded_history_restored_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_capacity_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.34 neighbour")
	var B = load("res://scripts/look_panel_cost_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.33 neighbour")
	var C = load("res://scripts/look_panel_risk_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.32 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-57-01-F21-15-35-reversibility") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_35_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
