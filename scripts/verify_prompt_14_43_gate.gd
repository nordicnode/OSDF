extends SceneTree
## Prompt 14.43 gate PASS PARTIAL VERIFY-212-01-F18-14-43-remainder
const Owner = preload("res://scripts/cross_mode_remainder.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["remainder_fate_evidenced", "inactive_clock_evidenced", "stored_remainder_field_evidenced", "retire_quantisation_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["fortress_day_1200_evidenced", "adventure_day_172800_evidenced", "factor_144_evidenced", "d_onestep_1_tick_evidenced", "a_short_wait_1_tick_evidenced", "a_wait_10_ticks_evidenced", "legends_no_advance_bind_evidenced", "two_week_activation_advance_evidenced", "syndrome_tick_144_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["quantity_census", "measurement_tuple", "conversion_arithmetic", "remainder_fate", "advance_quantum", "evaluation_order", "cycle_bound", "hazard_labelling", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 135 or reachable != 99 or Owner.census()["rows"] != 135 or Owner.census()["impossible"] != 36: fails.append("census")
	# Pinned calendar arithmetic: factor 144 exact both directions.
	if Owner.FACTOR != 144 or Owner.ADVENTURE_DAY_TICKS != Owner.FORTRESS_DAY_TICKS * 144: fails.append("factor 144 pinned")
	if Owner.ADVENTURE_YEAR_TICKS != Owner.FORTRESS_YEAR_TICKS * 144: fails.append("year factor pinned")
	# Step quanta pinned, legends none, unknown refused.
	if Owner.step_ticks("fortress", ".") != 1: fails.append("D_ONESTEP 1 pinned")
	if Owner.step_ticks("adventure", ",") != 1: fails.append("A_SHORT_WAIT 1 pinned")
	if Owner.step_ticks("adventure", ".") != 10: fails.append("A_WAIT 10 pinned")
	if Owner.step_ticks("legends", ".") != 0 or Owner.step_ticks("legends", ",") != 0: fails.append("legends no advance pinned")
	if Owner.step_ticks("arena", ".") != -1 or Owner.step_ticks("fortress", ",") != -1: fails.append("unknown step refused")
	# Remainder carried at boundaries 0, 1, 143, whole threshold.
	var a: Dictionary = Owner.adventure_to_fortress(144)
	if a["fortress_ticks"] != 1 or a[Owner.REMAINDER_FIELD] != 0 or a["loss_adventure_ticks"] != 0: fails.append("exact boundary remainder 0 interim")
	var b: Dictionary = Owner.adventure_to_fortress(145)
	if b["fortress_ticks"] != 1 or b[Owner.REMAINDER_FIELD] != 1: fails.append("remainder 1 carried interim")
	var c: Dictionary = Owner.adventure_to_fortress(287)
	if c["fortress_ticks"] != 1 or c[Owner.REMAINDER_FIELD] != 143: fails.append("remainder 143 carried interim")
	var d: Dictionary = Owner.fortress_to_adventure(1, 143)
	if d["adventure_ticks"] != 287 or d["loss_adventure_ticks"] != 0: fails.append("round trip exact interim")
	if Owner.fortress_to_adventure(1, 144)["ok"]: fails.append("remainder out of range refused")
	if Owner.adventure_to_fortress(-1)["ok"]: fails.append("negative ticks refused")
	# Cycle-count independence: many passages equal one, zero loss.
	var e: Dictionary = Owner.repeated_cycles(100000, 50)
	var f1: Dictionary = Owner.adventure_to_fortress(100000)
	if e["fortress_ticks"] != f1["fortress_ticks"] or e[Owner.REMAINDER_FIELD] != f1[Owner.REMAINDER_FIELD]: fails.append("cycle independence interim")
	if e["carried_loss_adventure_ticks"] != 0 or e["floored_loss_bound_adventure_ticks_per_passage"] != 143: fails.append("cycle loss bound printed interim")
	if Owner.repeated_cycles(100, 0)["ok"]: fails.append("zero cycles refused")
	# Two-week activation advance pinned, legends zero.
	if Owner.activation_skip_ticks("fortress") != 16800: fails.append("two weeks fortress pinned")
	if Owner.activation_skip_ticks("adventure") != 2419200: fails.append("two weeks adventure pinned")
	if Owner.activation_skip_ticks("legends") != 0 or Owner.activation_skip_ticks("arena") != -1: fails.append("activation legends unknown")
	# Reachability: legends converts/advances nothing.
	if Owner.row("legends_no_conversion_advance_key", "advance_quantum")["reachable"]: fails.append("legends quantum impossible")
	if Owner.row("legends_no_conversion_mid_unit", "remainder_fate")["reachable"]: fails.append("legends remainder impossible")
	if not Owner.row("legends_no_conversion_mid_unit", "quantity_census")["reachable"]: fails.append("legends census reachable")
	if Owner.row("fortress_to_adventure_mid_unit", "advance_quantum")["reachable"]: fails.append("quantum only advance key")
	if not Owner.row("adventure_to_fortress_advance_key", "advance_quantum")["reachable"]: fails.append("quantum reachable advance key")
	if Owner.row("adventure_to_fortress_mid_unit", "cycle_bound")["reachable"]: fails.append("cycle bound only repeated")
	if Owner.row("retired_mode", "quantity_census")["ok"]: fails.append("unknown surface refused")
	if Owner.row("fortress_to_adventure_mid_unit", "queue_order")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean remainder")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_43_gate PASS PARTIAL census rows 135 reachable 99 VERIFY-212-01-F18-14-43-remainder"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
