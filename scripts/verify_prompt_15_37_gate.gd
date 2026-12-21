extends SceneTree
## Prompt 15.37 gate PARTIAL: look-panel
## representation forms census 4 surfaces
## x 10 representation forms x 3
## boundaries = 120 rowed + 0 impossible,
## full 70.54 tuple per row; a row
## represents the inspected unit, item or
## tile itself, a grouping row states how
## many subjects it covers and a
## truncation mark states omitted text,
## quantity is the exact stored amount
## where stored exact and derived,
## rounded, abbreviated, truncated or
## grouped forms state their loss and are
## never presented as exact, the
## selection marker is bound to subject
## identity and moves with its subject,
## refresh re-renders arrivals,
## departures and state changes from
## stored state with stale rendering
## stated and departed subjects never
## present, display-only never parsed or
## written as stored, stored-only never
## displayed, ambiguous never silently
## resolved, migrated read under new
## rules only, legacy stated and never
## silently upgraded or dropped, close
## records the inspection representation
## and reopening regenerates rows from
## stored state, persistence exact.
## VERIFY-59-01-F21-15-37-representation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_representation_forms.gd")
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
	if L.representation({})["verdict"] != "exact" \
			or L.representation(
			{"approximate": true})["verdict"] \
			!= "approximate" \
			or L.representation(
			{"lossy": true})["verdict"] != "lossy" \
			or L.representation(
			{"ambiguous": true})["verdict"] \
			!= "ambiguous":
		fails += 1; lines.append(
			"exact/approximate/lossy/ambiguous")
	if L.representation(
			{"unparseable": true})["verdict"] \
			!= "unparseable" \
			or L.representation(
			{"display_only": true})["verdict"] \
			!= "display_only" \
			or L.representation(
			{"stored_only": true})["verdict"] \
			!= "stored_only" \
			or L.representation(
			{"migrated": true})["verdict"] \
			!= "migrated" \
			or L.representation(
			{"legacy": true})["verdict"] \
			!= "legacy" \
			or L.representation(
			{"no_representation": true})["verdict"] \
			!= "no_representation":
		fails += 1; lines.append(
			"unparseable/display-only/stored-only/migrated/legacy/no-representation")
	for flag in ["ambiguous_grouped_as_one",
			"selection_marker_subject_changed",
			"stale_departed_present",
			"quantity_rounding_unmarked",
			"display_only_as_stored",
			"stored_only_displayed",
			"migrated_read_legacy",
			"legacy_silently_upgraded"]:
		if L.representation({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.representation(
			{"unknown_representation": true})[
			"unknown_assumed_exact"] \
			or L.representation(
			{"no_representation": true})["glyph"] \
			!= "no glyph" \
			or L.representation(
			{"approximate": true})[
			"approximate_exact"] \
			or L.representation(
			{"ambiguous": true})[
			"ambiguous_resolved"]:
		fails += 1; lines.append(
			"unknown/no-representation/approx/ambiguous distinct")
	if L.representation_event("rendering")[
			"verdict"] != "rendered" \
			or L.representation_event("rounding")[
			"verdict"] != "rounded" \
			or L.representation_event("migrating")[
			"verdict"] != "migrated" \
			or L.representation_event("parsing")[
			"verdict"] != "parsed":
		fails += 1; lines.append("events")
	if L.representation_boundary("exact",
			"save_migrate")[
			"ambiguous_grouped_as_one_by_boundary"] \
			or L.representation_boundary("unknown",
			"save_load")[
			"unknown_assumed_exact_by_boundary"] \
			or L.representation_boundary("lossy",
			"encode_render")[
			"quantity_rounding_unmarked_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_identity_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.36 neighbour")
	var B = load(
		"res://scripts/look_panel_reversibility_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.35 neighbour")
	var C = load(
		"res://scripts/look_panel_capacity_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.34 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-59-01-F21-15-37-representation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_37_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
