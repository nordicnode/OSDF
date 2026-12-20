extends SceneTree
## Prompt 14.37 gate PASS PARTIAL VERIFY-203-01-F18-14-37-tiers
const Owner = preload("res://scripts/simulation_tier_map.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["tier_map_evidenced", "cadence_by_class_evidenced", "promotion_trigger_evidenced", "demotion_trigger_evidenced", "remainder_fate_evidenced", "loss_ledger_evidenced", "observation_invariance_evidenced", "coincident_tier_order_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["fps_cap_evidenced", "g_fps_cap_evidenced", "population_caps_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["class_transition_census", "scale_tier_tuple", "cadence_assignment", "boundary_trigger_remainder", "loss_ledger", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 54 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 0: fails.append("census")
	var want_ticks := {"tile": 1, "unit": 1, "travelling_party": 100, "site_population": 1200, "civilisation": 33600, "world_field": 0}
	for cls in want_ticks:
		if Owner.cadence_ticks(cls) != want_ticks[cls]: fails.append("cadence interim " + cls)
	if Owner.cadence_ticks("retired_class") != -1: fails.append("unknown class refused cadence")
	if Owner.representation("unit") != "full_individuals": fails.append("unit representation interim")
	if Owner.representation("site_population") != "count": fails.append("site representation interim")
	if Owner.representation("retired_class") != "": fails.append("unknown representation refused")
	# Coincident order deterministic across input order, unknowns refused.
	var c1: Array = Owner.coincident_order(["world_field", "civilisation", "site_population", "travelling_party", "unit", "tile"])
	if c1 != ["tile", "unit", "travelling_party", "site_population", "civilisation", "world_field"]: fails.append("coincident order interim " + str(c1))
	var c2: Array = Owner.coincident_order(["unit", "tile", "unit", "private_tier"])
	if c2 != ["tile", "unit"]: fails.append("coincident dedup and unknown refused interim " + str(c2))
	if Owner.tier_priority("private_tier") != -1: fails.append("unknown tier refused position")
	if not Owner.conserves(100, 30, 65, 5): fails.append("conservation holds interim")
	if Owner.conserves(100, 30, 65, 4): fails.append("conservation leak flagged interim")
	if Owner.conserves(100, 101, 0, 0): fails.append("conservation duplication flagged interim")
	if Owner.observation_changes_tuple(): fails.append("observation never changes tuple interim")
	if Owner.promotion_trigger("unit") != "already_full_individual": fails.append("unit promotion interim")
	if Owner.promotion_trigger("site_population") != "enters_loaded_locus_or_named_by_order": fails.append("site promotion interim")
	if Owner.promotion_trigger("retired_class") != "": fails.append("unknown promotion refused")
	if Owner.row("tile", "class_transition_census")["behaviour"] == Owner.row("tile", "cadence_assignment")["behaviour"]: fails.append("census distinct from cadence")
	if Owner.row("retired_class", "class_transition_census")["ok"]: fails.append("unknown class refused")
	if Owner.row("tile", "private_tier")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean tiers")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_37_gate PASS PARTIAL census rows 54 reachable 54 VERIFY-203-01-F18-14-37-tiers"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
