extends SceneTree
## Prompt 14.40 gate PASS PARTIAL VERIFY-206-01-F18-14-40-iteration
const Owner = preload("res://scripts/iteration_order_precedence.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["tile_claim_breaker_evidenced", "item_claim_breaker_evidenced", "target_claim_breaker_evidenced", "container_claim_breaker_evidenced", "permutation_invariance_evidenced", "save_load_invariance_evidenced", "loser_fate_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["job_auction_evidenced", "job_heap_cap_2000_evidenced", "job_highest_value_wins_evidenced", "job_equal_tie_heap_mechanics_evidenced", "assignment_application_100_tick_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["claimant_census", "precedence_tuple", "collection_resolution", "permutation_invariance", "loser_fate", "runner_up_promotion", "hazard_labelling", "feedback_surface", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 52 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 2: fails.append("census")
	for s in Owner.SURFACES:
		if Owner.breaker(s) == "": fails.append("breaker printed interim " + s)
	if Owner.breaker("retired_claim") != "": fails.append("unknown claim refused breaker")
	if Owner.JOB_HEAP_CAP != 2000: fails.append("job heap cap evidenced")
	if Owner.JOB_LOOP_TICKS != 100: fails.append("job loop ticks evidenced")
	var claims := [{"id": 7, "value": 10, "distance": 3}, {"id": 3, "value": 10, "distance": 3}, {"id": 5, "value": 9, "distance": 1}]
	if Owner.resolve(claims) != 3: fails.append("equal value distance stable id interim")
	var shuffled := [claims[2], claims[0], claims[1]]
	if Owner.resolve(shuffled) != 3: fails.append("permutation invariance interim")
	var reversed_claims := [claims[1], claims[2], claims[0]]
	if Owner.resolve(reversed_claims) != 3: fails.append("permutation invariance reversed interim")
	if Owner.resolve([{"id": 9, "value": 1, "distance": 0}, {"id": 2, "value": 5, "distance": 9}]) != 2: fails.append("highest value wins evidenced shape")
	if Owner.resolve([]) != -1: fails.append("empty collection refused")
	if Owner.resolve([{"value": 1}]) != -1: fails.append("malformed claim refused")
	for s in ["tile_occupancy", "item_claim", "job_assignment", "target_selection"]:
		if not Owner.runner_up_promoted(s): fails.append("runner-up promoted interim " + s)
	for s in ["container_space", "workshop_claim"]:
		if Owner.runner_up_promoted(s): fails.append("runner-up voids interim " + s)
		if Owner.row(s, "runner_up_promotion")["reachable"]: fails.append("runner-up impossible interim " + s)
	if Owner.row("job_assignment", "permutation_invariance")["behaviour"] == Owner.row("job_assignment", "collection_resolution")["behaviour"]: fails.append("invariance distinct from collection")
	if Owner.row("retired_claim", "claimant_census")["ok"]: fails.append("unknown claim refused")
	if Owner.row("tile_occupancy", "hash_order")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean iteration order")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_40_gate PASS PARTIAL census rows 54 reachable 52 VERIFY-206-01-F18-14-40-iteration"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
