extends SceneTree
## Prompt 14.38 gate PASS PARTIAL VERIFY-204-01-F18-14-38-ledger
const Owner = preload("res://scripts/fidelity_loss_ledger.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["exempt_tier_evidenced", "freeze_regime_evidenced", "catch_up_regime_evidenced", "field_fate_evidenced", "resampling_evidenced", "loss_ledger_evidenced", "discontinuity_allowance_evidenced", "observation_invariance_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["mischief_cage_announcement_evidenced", "mischief_chain_announcement_evidenced", "population_caps_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["class_transition_census", "scale_tier_tuple", "field_fate_ledger", "boundary_remainder", "discontinuity_allowance", "conservation_equation", "hazard_labelling", "observable_surface", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 63 or reachable != 63 or Owner.census()["rows"] != 63 or Owner.census()["impossible"] != 0: fails.append("census")
	var want_fate := {"age": "aged_by_elapsed", "wounds": "preserved", "needs": "aged_capped", "skills": "preserved", "relationships": "preserved", "inventory_condition": "aged_by_elapsed", "timer_fields": "aged_by_elapsed"}
	for cls in want_fate:
		if Owner.return_fate(cls) != want_fate[cls]: fails.append("fate interim " + cls)
		if Owner.rerolled_on_return(cls): fails.append("never re-rolled interim " + cls)
		if Owner.cadence_tier(cls) != "unit": fails.append("cadence tier cited interim " + cls)
	if Owner.return_fate("retired_class") != "": fails.append("unknown class refused fate")
	if not Owner.rerolled_on_return("retired_class"): fails.append("unknown class refused no-reroll claim")
	if Owner.cadence_tier("retired_class") != "": fails.append("unknown class refused cadence tier")
	if Owner.allowance_ticks("needs") != 1200: fails.append("needs allowance interim")
	if Owner.allowance_ticks("wounds") != 0: fails.append("preserved allowance zero interim")
	if Owner.allowance_ticks("age") != 33600: fails.append("age allowance interim")
	if Owner.allowance_ticks("retired_class") != -1: fails.append("unknown allowance refused")
	if not Owner.conserves(100, 30, 65, 5): fails.append("conservation holds interim")
	if Owner.conserves(100, 30, 65, 4): fails.append("conservation leak flagged interim")
	if Owner.conserves(100, 101, 0, 0): fails.append("conservation duplication flagged interim")
	if Owner.observation_changes_tuple(): fails.append("observation never changes tuple interim")
	if Owner.row("age", "field_fate_ledger")["behaviour"] == Owner.row("age", "discontinuity_allowance")["behaviour"]: fails.append("ledger distinct from allowance")
	if Owner.row("retired_class", "field_fate_ledger")["ok"]: fails.append("unknown class refused")
	if Owner.row("age", "private_ledger")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean ledger")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_38_gate PASS PARTIAL census rows 63 reachable 63 VERIFY-204-01-F18-14-38-ledger"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
