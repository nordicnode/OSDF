extends SceneTree
## Prompt 13.38 gate PASS PARTIAL VERIFY-135-01-F18-13-38-cost
const Owner = preload("res://scripts/report_cost_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["cost_amount_evidenced", "who_pays_bears_evidenced", "price_basis_evidenced", "exchange_medium_rate_evidenced", "value_appraisal_evidenced", "depreciation_appreciation_evidenced", "affordability_evidenced", "payment_settlement_evidenced", "credit_debt_evidenced", "discount_premium_evidenced", "sunk_opportunity_cost_evidenced", "cost_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "announcement_box_pause_recenter_evidenced", "cancel_job_announcement_evidenced", "announcement_repeat_collapse_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["cost_amount", "who_pays_bears", "price_basis", "exchange_medium_rate", "value_appraisal", "depreciation_appreciation", "affordability", "payment_settlement", "credit_debt", "discount_premium", "sunk_opportunity_cost", "cost_recording", "persistence", "unknown_representation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 48 or reachable != 45 or Owner.census()["rows"] != 48 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_reports", "exchange_medium_rate")["reachable"]: fails.append("impossible combination")
	if Owner.row("job_cancellation_reports", "discount_premium")["reachable"]: fails.append("cancellation discount impossible")
	if Owner.row("report_display_zoom", "credit_debt")["reachable"]: fails.append("zoom credit impossible")
	if Owner.row("announcements", "credit_debt")["reachable"] != true: fails.append("announcement credit reachable")
	if Owner.row("announcements", "depreciation_appreciation")["behaviour"] == Owner.row("announcements", "discount_premium")["behaviour"]: fails.append("depreciated distinct from discounted")
	if Owner.row("announcements", "cost_amount")["behaviour"] == Owner.row("announcements", "payment_settlement")["behaviour"]: fails.append("priced distinct from paid")
	if Owner.row("siege_list", "cost_amount")["ok"]: fails.append("unknown surface refused")
	if Owner.row("combat_reports", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean cost")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_38_gate PASS PARTIAL census rows 48 reachable 45 VERIFY-135-01-F18-13-38-cost"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
