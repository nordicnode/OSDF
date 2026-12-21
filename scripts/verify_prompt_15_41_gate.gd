extends SceneTree
## Prompt 15.41 gate PARTIAL: look-panel
## granularity forms census 6 surfaces
## x 10 granularity forms x 5 transitions
## (coarsen/refine/quantise/promote/demote)
## = 300 rowed + 0 impossible, full 70.58
## tuple per row; modelled, counted and
## shown levels agree or stated mixed,
## crowded tile fine lines under one coarse
## glyph, units one tile/listed object/
## line/page with smallest quantum stated,
## quantisation floor/ceil/nearest/truncate
## with remainder never both kept and
## spent and rounded never re-read exact,
## threshold collapse stated omitted with
## hidden entries still counted and tile
## never fully described while hidden,
## promotion/demotion only rowed triggers,
## loss recoverable only from retained fine
## record else lossy, invented detail
## seeded stable never contradicting
## coarse, persistence exact.
## VERIFY-63-01-F21-15-41-granularity.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_granularity_forms.gd")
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
	if rowed != 300 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["fine", "coarse", "mixed",
			"promoted", "demoted", "quantised",
			"rounded", "truncated", "lossy",
			"no_granularity"]:
		if L.granularity({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["omits_below_threshold_fully_described",
			"rounded_reread_exact",
			"paging_hides_counted_entries",
			"count_excludes_paged_entries",
			"refined_contradicts_coarse",
			"invented_detail_rerolled",
			"promotion_unrowed_trigger",
			"demotion_unrowed_trigger",
			"promised_recoverable_detail_lost",
			"contradictory_levels",
			"remainder_kept_and_spent",
			"threshold_collapses_unrowed"]:
		if L.granularity({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.granularity(
			{"unknown_granularity": true})[
			"unknown_assumed_fine"] \
			or L.granularity({"no_granularity": true})[
			"level"] != "no level" \
			or L.granularity({"fine": true})[
			"fine_coarse_same"] \
			or L.granularity({"mixed": true})[
			"mixed_promoted_same"] \
			or L.granularity({"demoted": true})[
			"demoted_lossy_same"] \
			or L.granularity({"quantised": true})[
			"quantised_rounded_same"] \
			or L.granularity({"truncated": true})[
			"truncated_rounded_same"] \
			or L.granularity({"rounded": true})[
			"rounded_exact"] \
			or not L.granularity({})[
			"hidden_in_count"]:
		fails += 1; lines.append(
			"unknown/no-granularity/variant distinct")
	if L.granularity_event("refining")[
			"verdict"] != "refined" \
			or L.granularity_event("quantising")[
			"verdict"] != "quantised" \
			or L.granularity_event("promoting")[
			"verdict"] != "promoted" \
			or L.granularity_event("demoting")[
			"verdict"] != "demoted" \
			or L.granularity_event("splitting_back")[
			"verdict"] != "split_back":
		fails += 1; lines.append("events")
	if L.granularity_boundary("coarse",
			"save_load")["coarse_fine_by_boundary"] \
			or L.granularity_boundary("unknown",
			"transfer")["unknown_assumed_fine_by_boundary"] \
			or L.granularity_boundary("lossy",
			"transform")["lossy_lossless_by_boundary"] \
			or L.granularity_boundary("mixed",
			"transfer")["hidden_dropped_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_correspondence_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.40 neighbour")
	var B = load(
		"res://scripts/look_panel_custody_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.39 neighbour")
	var C = load(
		"res://scripts/look_panel_dependency_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.38 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-63-01-F21-15-41-granularity") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_41_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
