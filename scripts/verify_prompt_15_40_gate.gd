extends SceneTree
## Prompt 15.40 gate PARTIAL: look-panel
## correspondence forms census 6 surfaces
## x 9 correspondence forms x 4 transitions
## (map/remap/unmap/reconcile) = 216 rowed
## + 0 impossible, full 70.57 tuple per row;
## cursor tile one-to-many to listed
## contents, each entry and description
## one-to-one to its subject, key subject
## identity never name or list index,
## selection keyed by identity so a reorder
## never shows a different subject than the
## line named, totality stated with empty
## tile unmapped and overflow partial,
## colliding and ambiguous distinct and
## ordered with loser deferred, inverse
## lookup agreeing or desynced, drift
## detected and repaired only on rowed
## sides by the panel, orphaned stated
## gone with no successor substituted,
## persistence exact.
## VERIFY-62-01-F21-15-40-correspondence.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_correspondence_forms.gd")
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
	for v in ["mapped", "unmapped",
			"partially_mapped", "colliding",
			"ambiguous", "drifted", "desynced",
			"reconciled", "orphaned",
			"no_mapping"]:
		if L.correspondence({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["index_rebinds_selection",
			"lists_departed_contents",
			"omits_present_occupant",
			"source_two_targets",
			"source_no_target_rowed",
			"inverse_disagrees",
			"drift_undetected",
			"repair_beyond_sides",
			"repair_ungranted_actor",
			"partial_as_total",
			"collision_resolved_against_rows",
			"successor_substituted"]:
		if L.correspondence({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.correspondence(
			{"unknown_coverage": true})[
			"unknown_assumed_total"] \
			or L.correspondence({"no_mapping": true})[
			"key"] != "no key" \
			or L.correspondence({"mapped": true})[
			"selection_keyed_by_index"] \
			or L.correspondence(
			{"partially_mapped": true})[
			"partial_total"] \
			or L.correspondence({"colliding": true})[
			"colliding_ambiguous_same"] \
			or L.correspondence({"drifted": true})[
			"drifted_desynced_same"] \
			or not L.correspondence({})[
			"inverse_agrees"]:
		fails += 1; lines.append(
			"unknown/no-mapping/variant distinct")
	if L.correspondence_event("remapping")[
			"verdict"] != "remapped" \
			or L.correspondence_event("drifting")[
			"verdict"] != "drifted" \
			or L.correspondence_event("reconciling")[
			"verdict"] != "reconciled" \
			or L.correspondence_event("desyncing")[
			"verdict"] != "desynced":
		fails += 1; lines.append("events")
	if L.correspondence_boundary("mapped",
			"save_load")[
			"index_rebinds_by_boundary"] \
			or L.correspondence_boundary("unknown",
			"transfer")[
			"unknown_assumed_total_by_boundary"] \
			or L.correspondence_boundary("orphaned",
			"transform")[
			"orphan_revived_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_custody_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.39 neighbour")
	var B = load(
		"res://scripts/look_panel_dependency_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.38 neighbour")
	var C = load(
		"res://scripts/look_panel_representation_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.37 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-62-01-F21-15-40-correspondence") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_40_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
