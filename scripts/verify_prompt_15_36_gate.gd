extends SceneTree
## Prompt 15.36 gate PARTIAL: look-panel
## identity forms census 4 surfaces x
## 8 identity forms x 3 boundaries =
## 96 rowed + 0 impossible, full 70.53
## tuple per row; selection denotes the
## bearer unit, item or tile, never row
## position, page or index, identical
## rows distinguished by known marks and
## identical marks stated indistinguishable
## while bearers stay distinct, selection
## and inspection follow the bearer
## through movement, paging, re-filter,
## re-sort and transformation, death or
## removal recognised gone and shown
## gone, filtered-out selection held and
## named unlisted, duplicate/copy distinct
## from same, mistaken marked and never
## silently rebound, recognised/
## unrecognised/transferred/lost/
## no-identity distinct, transfer only by
## explicit player successor choice,
## history denotes original bearer and
## never reopens onto a replacement,
## persistence exact.
## VERIFY-58-01-F21-15-36-identity.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_identity_forms.gd")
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
	if rowed != 96 or impossible != 0:
		fails += 1; lines.append("census")
	if L.identity({})["verdict"] != "same" \
			or L.identity(
			{"duplicate": true})["verdict"] \
			!= "duplicate" \
			or L.identity(
			{"copy": true})["verdict"] != "copy" \
			or L.identity(
			{"mistaken": true})["verdict"] \
			!= "mistaken":
		fails += 1; lines.append(
			"same/duplicate/copy/mistaken")
	if L.identity({"recognised": true})[
			"verdict"] != "recognised" \
			or L.identity(
			{"unrecognised": true})["verdict"] \
			!= "unrecognised" \
			or L.identity(
			{"transferred": true})["verdict"] \
			!= "transferred" \
			or L.identity(
			{"lost": true})["verdict"] != "lost" \
			or L.identity(
			{"no_identity": true})["verdict"] \
			!= "no_identity":
		fails += 1; lines.append(
			"recognised/unrecognised/transferred/lost/no-identity")
	if L.identity({"silent_rebind": true})[
			"verdict"] != "unrowed" \
			or L.identity(
			{"position_identity": true})[
			"verdict"] != "unrowed" \
			or L.identity(
			{"gone_as_present": true})[
			"verdict"] != "unrowed" \
			or L.identity(
			{"history_replacement": true})[
			"verdict"] != "unrowed" \
			or L.identity(
			{"unknown_identity": true})[
			"unknown_assumed_same"]:
		fails += 1; lines.append("hazard controls")
	if L.identity({"no_identity": true})[
			"bearer"] != "no bearer" \
			or L.identity(
			{"duplicate": true})["duplicate_same"] \
			or L.identity(
			{"mistaken": true})[
			"mistaken_recognised"]:
		fails += 1; lines.append(
			"no-identity/duplicate/mistaken distinct")
	if L.identity_event("continuing")[
			"verdict"] != "same" \
			or L.identity_event("mistaking")[
			"verdict"] != "mistaken" \
			or L.identity_event("transferring")[
			"verdict"] != "transferred" \
			or L.identity_event("losing")[
			"verdict"] != "lost":
		fails += 1; lines.append("events")
	if L.identity_boundary("same",
			"transfer")[
			"rebound_to_lookalike_by_boundary"] \
			or L.identity_boundary("unknown",
			"save_load")[
			"unknown_assumed_same_by_boundary"] \
			or L.identity_boundary("lost",
			"transform")[
			"gone_shown_present_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reversibility_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.35 neighbour")
	var B = load(
		"res://scripts/look_panel_capacity_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.34 neighbour")
	var C = load("res://scripts/look_panel_cost_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.33 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-58-01-F21-15-36-identity") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_36_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
