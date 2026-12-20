extends SceneTree
## Prompt 12.71 gate. PASS PARTIAL naming
## VERIFY-50.18-12-71-selection, 70.45.
const Owner = preload("res://scripts/combat_selection.gd")

func _cand(id: String, threat: int,
		distance: int, eligible: bool = true,
		excluded: bool = false,
		unknown: bool = false) -> Dictionary:
	return {"id": id, "threat": threat,
		"distance": distance,
		"eligible": eligible,
		"excluded": excluded,
		"unknown": unknown}

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"ambush_family_token",
			"megabeast_arrival_token",
			"citizen_death_token",
			"exhaustion_token", "pain_ko_token",
			"martial_trance_token",
			"night_attack_tokens",
			"undead_attack_token",
			"combat_attack_bind", "attack_bind",
			"charge_attack_bind",
			"add_weapon_bind",
			"squads_kill_bind",
			"squads_kill_list_bind",
			"squads_kill_rect_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["candidate_pool_evidenced",
			"eligibility_filter_evidenced",
			"ranking_criteria_evidenced",
			"tie_breaking_evidenced",
			"exclusion_kind_evidenced",
			"selection_persistence_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 24 or c["reachable"] != 24 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 24/24/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			for fld in [
					"selection_site_chooser",
					"candidate_pool_timing",
					"eligibility_filters_order",
					"ranking_criteria_weights",
					"tie_breaking",
					"exclusion_kinds_release",
					"empty_pool_outcome",
					"persistence_invalidation",
					"unknown_unrankable"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.45") < 0:
				fails.append("template cited")
	# Check legs: empty, single,
	# clear-winner, exact-tie,
	# ineligible-top, excluded/reserved,
	# unknown, invalidation.
	var empty: Dictionary = Owner.select([])
	if not empty["empty_pool"] \
			or empty["selected"] != "" \
			or empty["invented"]:
		fails.append("empty pool no invented")
	var all_inelig: Dictionary = Owner.select([
		_cand("a", 90, 1, false)])
	if not all_inelig["empty_pool"]:
		fails.append("all ineligible empty")
	var single: Dictionary = Owner.select([
		_cand("a", 10, 5)])
	if single["selected"] != "a" \
			or not single["single"] \
			or single["empty_pool"]:
		fails.append("single candidate")
	var clear: Dictionary = Owner.select([
		_cand("weak", 10, 1),
		_cand("threat", 90, 9)])
	if clear["selected"] != "threat" \
			or not clear["clear_winner"] \
			or clear["tied"]:
		fails.append("clear winner threat first")
	var nearer: Dictionary = Owner.select([
		_cand("far", 50, 9),
		_cand("near", 50, 2)])
	if nearer["selected"] != "near":
		fails.append("distance second")
	var tie1: Dictionary = Owner.select([
		_cand("b", 50, 3),
		_cand("a", 50, 3)])
	var tie2: Dictionary = Owner.select([
		_cand("a", 50, 3),
		_cand("b", 50, 3)])
	if tie1["selected"] != "a" \
			or tie2["selected"] != "a" \
			or not tie1["tied"] \
			or tie1["clear_winner"]:
		fails.append("exact tie deterministic identity")
	var inelig_top: Dictionary = Owner.select([
		_cand("top", 99, 1, false),
		_cand("next", 10, 5)])
	if inelig_top["selected"] != "next":
		fails.append("ineligible top passed over")
	var excluded: Dictionary = Owner.select([
		_cand("reserved", 99, 1, true, true),
		_cand("free", 10, 5)])
	if excluded["selected"] != "free":
		fails.append("excluded reserved skipped")
	var unknown: Dictionary = Owner.select([
		_cand("ghost", 99, 1, true, false, true),
		_cand("known", 10, 5)])
	if unknown["selected"] != "known" \
			or not unknown["unrankable"].has(
			"ghost"):
		fails.append("unknown unrankable")
	for f in ["ally", "non_combatant",
			"invisible", "unreachable",
			"out_of_range", "unwieldable",
			"missing_part"]:
		var e: Dictionary = Owner.eligibility(
			{f: true})
		if e["eligible"] \
				or e["failed_filter"] != f:
			fails.append("hard filter " + f)
	var soft: Dictionary = Owner.eligibility(
		{"already_engaged": true,
		"armoured": true})
	if not soft["eligible"] \
			or not soft["soft_deprioritised"]:
		fails.append("soft filters deprioritise only")
	var order: Dictionary = Owner.eligibility(
		{"invisible": true, "ally": true})
	if order["failed_filter"] != "ally":
		fails.append("filter order ally first")
	for k in ["deferred", "reserved",
			"claimed", "permanent"]:
		var x: Dictionary = Owner.exclusion(k)
		if x["available"] \
				or String(x["release"]).is_empty():
			fails.append("exclusion " + k)
	if not Owner.exclusion("available")[
			"available"]:
		fails.append("available distinct")
	if Owner.exclusion("bogus")["ok"]:
		fails.append("unknown exclusion refused")
	for ev in ["death", "flight",
			"out_of_range",
			"higher_threat_entrant"]:
		var p: Dictionary = Owner.persistence(
			"target1", ev)
		if not p["invalidated"] \
				or not p["reselect"] \
				or p["churn_bound"] != 1:
			fails.append("invalidation " + ev)
	var sticky: Dictionary = Owner.persistence(
		"target1", "none")
	if sticky["reselect"] \
			or not sticky["sticky"]:
		fails.append("sticky without trigger")
	if Owner.persistence("", "death")["ok"]:
		fails.append("empty current refused")
	if Owner.persistence("t", "bogus")["ok"]:
		fails.append("unknown event refused")
	for b in ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"]:
		var p2: Dictionary = \
			Owner.persist_boundary(b, false)
		if not p2["preserved"] \
				or p2["represented_as"] \
				!= "selection" \
				or p2["unknown_ranked"]:
			fails.append("selection preserved " + b)
	var inv: Dictionary = \
		Owner.persist_boundary("load", true)
	if inv["represented_as"] != "invalidated":
		fails.append("invalidated represented")
	if Owner.persist_boundary("bogus",
			false)["ok"]:
		fails.append("unknown boundary refused")
	for h in [
			"ally_noncombatant_invisible_targeted",
			"unwieldable_unreachable_chosen",
			"tie_breaks_by_iteration",
			"target_churns_unruled"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "tie_breaking")["ok"]:
		fails.append("unknown surface")
	if Owner.row("target_acquisition",
			"bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_71_gate PASS PARTIAL census 24 VERIFY-50.18-12-71-selection")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
