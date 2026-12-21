extends SceneTree
## Prompt 14.61 gate PASS PARTIAL VERIFY-234-01-F18-14-61-cost
const Owner = preload("res://scripts/scheduler_cost_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["worker_time_price_evidenced", "travel_charge_evidenced", "opportunity_cost_assignment_evidenced", "paid_credited_labour_evidenced", "affordability_test_evidenced", "cancelled_sunk_cost_record_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["no_fortress_wages_or_rent_evidenced", "item_value_base_material_quality_evidenced", "quality_multipliers_1_2_3_4_5_12_artifact_120_evidenced", "wear_value_percent_100_75_50_25_evidenced", "traffic_path_cost_1_2_5_25_evidenced", "cancel_job_announcements_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["cost_census", "cost_tuple", "creation_and_assignment", "hauling_workshop_cancellation", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 48 or c["reachable"] != 46 or c["impossible"] != 2: fails.append("cost census")
	if Owner.reachable("cancellations", "discount_premium") or Owner.reachable("cancellations", "affordability"): fails.append("scoped impossible")
	if not Owner.reachable("hauling", "sunk_opportunity_cost") or not Owner.reachable("workshop_jobs", "value_appraisal") or not Owner.reachable("cancellations", "cost_recording"): fails.append("reachable forms")
	if Owner.reachable("lottery", "what_it_costs") or Owner.reachable("hauling", "sideways"): fails.append("unknown refused reachable")
	if Owner.labour_settlement("no_cost") != "no_cost_labour_stated_worker_time_still_counted": fails.append("no cost labour genuine")
	for k in ["paid", "credited", "debited", "unpaid"]:
		if Owner.labour_settlement(k) != "refused_no_fortress_wages_evidenced": fails.append("wages refused " + k)
	if Owner.labour_settlement("unknown") != "unknown_not_free" or Owner.labour_settlement("sideways") != "refused": fails.append("labour refused interim")
	if Owner.traffic_cost("high") != 1 or Owner.traffic_cost("normal") != 2 or Owner.traffic_cost("low") != 5 or Owner.traffic_cost("restricted") != 25 or Owner.traffic_cost("sideways") != -1: fails.append("traffic cost genuine")
	if Owner.travel_cost(10, "normal") != 20 or Owner.travel_cost(4, "restricted") != 100 or Owner.travel_cost(0, "high") != 0: fails.append("travel cost interim")
	if Owner.travel_cost(-1, "normal") != -1 or Owner.travel_cost(1, "sideways") != -1: fails.append("travel refused interim")
	if Owner.job_time_cost(100, 10, "normal") != 120 or Owner.job_time_cost(-1, 0, "high") != -1: fails.append("job time interim")
	if Owner.opportunity_cost(true, true, 30, 50) != "opportunity_cost_20": fails.append("opportunity interim")
	if Owner.opportunity_cost(true, true, 50, 30) != "opportunity_cost_0": fails.append("opportunity floor interim")
	if Owner.opportunity_cost(false, true, 0, 50) != "refused_unassignable_worker": fails.append("opportunity unassignable interim")
	if Owner.opportunity_cost(true, false, 0, 50) != "refused_unnamed_alternative" or Owner.opportunity_cost(true, true, -1, 5) != "refused": fails.append("opportunity refused interim")
	if Owner.delay_debit(true, 100) != "delay_recorded_against_named_bearer" or Owner.delay_debit(false, 100) != "refused_no_bearer": fails.append("delay bearer interim")
	if Owner.delay_debit(false, 0) != "no_delay_no_debit" or Owner.delay_debit(true, -1) != "refused": fails.append("delay refused interim")
	if Owner.quality_multiplier("plain") != 1 or Owner.quality_multiplier("well_crafted") != 2 or Owner.quality_multiplier("finely_crafted") != 3 or Owner.quality_multiplier("superior") != 4 or Owner.quality_multiplier("exceptional") != 5 or Owner.quality_multiplier("masterful") != 12 or Owner.quality_multiplier("artifact") != 120 or Owner.quality_multiplier("sideways") != -1: fails.append("quality genuine")
	if Owner.appraised_value(10, 5, "finely_crafted", 7) != 157 or Owner.appraised_value(10, 1, "artifact", 0) != 1200: fails.append("appraisal genuine")
	if Owner.appraised_value(-1, 1, "plain", 0) != -1 or Owner.appraised_value(1, 1, "sideways", 0) != -1: fails.append("appraisal refused interim")
	if Owner.worn_value(200, 0) != 200 or Owner.worn_value(200, 1) != 150 or Owner.worn_value(200, 2) != 100 or Owner.worn_value(200, 3) != 50 or Owner.worn_value(333, 1) != 249: fails.append("wear value genuine")
	if Owner.worn_value(200, 4) != -1 or Owner.worn_value(-1, 0) != -1: fails.append("wear refused interim")
	if Owner.sunk_cost(true, 450, false) != "sunk_recorded_450_against_cancelled_job": fails.append("sunk interim")
	if Owner.sunk_cost(true, 450, true) != "refused_sunk_never_credited_completed": fails.append("sunk never credited interim")
	if Owner.sunk_cost(false, 0, false) != "no_sunk_cost_stated" or Owner.sunk_cost(true, 0, false) != "no_sunk_cost_stated" or Owner.sunk_cost(true, -1, false) != "refused": fails.append("sunk refused interim")
	if Owner.settlement_state(true, true, false) != "paid" or Owner.settlement_state(true, false, false) != "priced_unpaid": fails.append("settlement interim")
	if Owner.settlement_state(false, false, false) != "unpriced_not_free" or Owner.settlement_state(false, false, true) != "no_cost": fails.append("unpriced distinct interim")
	if Owner.settlement_state(true, false, true) != "refused_no_cost_carries_no_price": fails.append("no cost price refused interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "cost_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("hauling", "cost")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean cost")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_61_gate PASS PARTIAL census combinations 48 reachable 46 VERIFY-234-01-F18-14-61-cost"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
