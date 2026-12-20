extends SceneTree
## Prompt 14.35 gate PASS PARTIAL VERIFY-201-01-F18-14-35-catchup
const Owner = preload("res://scripts/exempt_catchup_ordering.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["exempt_tier_evidenced", "deferred_transition_evidenced", "catchup_replay_evidenced", "replay_order_evidenced", "claim_expiry_evidenced", "sealed_ageing_death_rot_evidenced", "off_map_ageing_death_rot_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["mischief_cage_announcement_evidenced", "mischief_chain_announcement_evidenced", "population_cap_200_evidenced", "strict_population_cap_220_stops_births_evidenced", "baby_child_cap_100_1000_prevents_pregnancies_evidenced", "birth_announcement_classes_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["tier_transition_census", "replay_order", "mid_replay_cleanup", "identity_resurrection", "birth_gates", "terminal_fate", "observable_surface", "hazard_labelling", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 48 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 6: fails.append("census")
	if Owner.TIERS.size() != 5: fails.append("five tiers interim")
	for cls in ["maturation", "ageing_death", "rot_stage", "schedule_expiry", "cap_gated_birth"]:
		if Owner.replay_verdict(cls) != "fire_in_date_order": fails.append("replay verdict interim " + cls)
	if Owner.replay_verdict("claim_expiry") != "": fails.append("claim expiry no-evidence refused verdict")
	if Owner.replay_verdict("retired_transition") != "": fails.append("unknown transition refused verdict")
	if Owner.tie_priority("claim_expiry") != -1: fails.append("claim expiry refused priority")
	# Date order: maturation, birth, death, rot; later birth cancelled.
	var r1: Array = Owner.replay([{"class": "rot_stage", "date": 40}, {"class": "ageing_death", "date": 30}, {"class": "cap_gated_birth", "date": 20}, {"class": "maturation", "date": 10}, {"class": "cap_gated_birth", "date": 50}])
	if r1 != ["maturation", "cap_gated_birth", "ageing_death", "rot_stage"]: fails.append("date order interim " + str(r1))
	# Same moment: maturation, birth, schedule, death, rot by priority.
	var r2: Array = Owner.replay([{"class": "rot_stage", "date": 10}, {"class": "ageing_death", "date": 10}, {"class": "schedule_expiry", "date": 10}, {"class": "cap_gated_birth", "date": 10}, {"class": "maturation", "date": 10}])
	if r2 != ["maturation", "cap_gated_birth", "schedule_expiry", "ageing_death", "rot_stage"]: fails.append("tie priority interim " + str(r2))
	# Death first cancels maturation and birth; rot while alive never fires.
	var r3: Array = Owner.replay([{"class": "ageing_death", "date": 5}, {"class": "maturation", "date": 10}, {"class": "cap_gated_birth", "date": 15}])
	if r3 != ["ageing_death"]: fails.append("death cancels later interim " + str(r3))
	var r4: Array = Owner.replay([{"class": "rot_stage", "date": 5}, {"class": "claim_expiry", "date": 6}, {"class": "unknown_thing", "date": 7}])
	if not r4.is_empty(): fails.append("rot while alive and no-evidence never fire interim " + str(r4))
	# Deterministic across input order.
	var r5: Array = Owner.replay([{"class": "maturation", "date": 10}, {"class": "cap_gated_birth", "date": 20}, {"class": "ageing_death", "date": 30}, {"class": "rot_stage", "date": 40}])
	if r5 != ["maturation", "cap_gated_birth", "ageing_death", "rot_stage"]: fails.append("deterministic interim")
	if not Owner.birth_gate_open(199, 220, 99, 100): fails.append("birth gate open below caps")
	if Owner.birth_gate_open(220, 220, 0, 100): fails.append("strict cap stops births")
	if Owner.birth_gate_open(100, 220, 100, 100): fails.append("baby child cap prevents pregnancies")
	if Owner.died_return_state() != "corpse": fails.append("died returns corpse interim")
	if Owner.resurrects_past_death(): fails.append("never resurrects past death interim")
	if Owner.id_reused(): fails.append("id tombstoned never reused interim")
	for rc in ["jobs", "claims", "lists", "relationships", "inventories", "schedules", "ownership", "pasture_cage_assignment"]:
		if not Owner.cleanup_ordered(rc): fails.append("cleanup ordered interim " + rc)
	if Owner.cleanup_ordered("iteration_order"): fails.append("unknown reference class refused")
	if Owner.row("claim_expiry", "replay_order")["reachable"]: fails.append("no-evidence replay impossible printed")
	if Owner.row("claim_expiry", "birth_gates")["reachable"]: fails.append("no-evidence birth gates impossible printed")
	if Owner.row("maturation", "tier_transition_census")["behaviour"] == Owner.row("maturation", "replay_order")["behaviour"]: fails.append("census distinct from replay")
	if Owner.row("retired_transition", "tier_transition_census")["ok"]: fails.append("unknown transition refused")
	if Owner.row("maturation", "private_replay")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean catchup")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_35_gate PASS PARTIAL census rows 54 reachable 48 VERIFY-201-01-F18-14-35-catchup"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
