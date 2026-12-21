extends SceneTree
## Prompt 15.33 gate PARTIAL: look-panel cost
## forms census 3 surfaces x 12 cost forms x
## 3 boundaries = 96 rowed + 12 impossible,
## full 70.50 tuple per row; inspection
## strictly no-cost with no affordability gate,
## unit unpriced never priced by an item-only
## row, appraisal stated basis and inspection
## time or not shown, stale marked stale never
## current, depreciation/appreciation named
## drivers distinct from discount/premium,
## looking creates no payment, settlement,
## credit or debt, priced/unpriced/paid/
## unpaid/credited/debited/depreciated/
## appreciated/no-cost distinct, persistence
## exact. VERIFY-55.21-15-33-cost.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_cost_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append("validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			for b in L.BOUNDARIES:
				var v = L.resolve(s, f, b)["verdict"]
				if v == "rowed":
					rowed += 1
				elif v == "impossible":
					impossible += 1
	lines.append("surfaces=%d forms=%d boundaries=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), L.BOUNDARIES.size(), rowed, impossible])
	if rowed != 96 or impossible != 12:
		fails += 1; lines.append("census")
	if L.cost({})["verdict"] != "priced" \
			or L.cost({"unpriced": true})[
			"verdict"] != "unpriced" \
			or L.cost({"paid": true})[
			"verdict"] != "paid" \
			or L.cost({"unpaid": true})[
			"verdict"] != "unpaid":
		fails += 1; lines.append("priced/unpriced/paid/unpaid")
	if L.cost({"credited": true})["verdict"] \
			!= "credited" \
			or L.cost({"debited": true})[
			"verdict"] != "debited" \
			or L.cost({"depreciated": true})[
			"verdict"] != "depreciated" \
			or L.cost({"appreciated": true})[
			"verdict"] != "appreciated" \
			or L.cost({"no_cost": true})[
			"verdict"] != "no_cost":
		fails += 1; lines.append("credited/debited/depreciated/appreciated/no-cost")
	if L.cost({"charged_under_no_cost": true})[
			"verdict"] != "unrowed" \
			or L.cost({"unstated_basis": true})[
			"verdict"] != "unrowed" \
			or L.cost({"stale_as_current": true})[
			"verdict"] != "unrowed" \
			or L.cost({"unit_item_priced": true})[
			"verdict"] != "unrowed" \
			or L.cost({"unknown_cost": true})[
			"unknown_free"]:
		fails += 1; lines.append("hazard controls")
	if L.cost_event("discounting")["verdict"] \
			!= "discounted" \
			or L.cost_event("depreciating")[
			"verdict"] != "depreciated" \
			or L.cost_event("writing_off")[
			"verdict"] != "written_off" \
			or L.cost_event("waiving")[
			"verdict"] != "no_cost":
		fails += 1; lines.append("events")
	if L.cost_boundary("no_cost",
			"transfer")["charged_by_boundary"] \
			or L.cost_boundary("unknown",
			"save_load")["unknown_made_free"] \
			or L.cost_boundary("priced",
			"transform")["stale_made_current"]:
		fails += 1; lines.append("persistence exact")
	var A = load("res://scripts/look_panel_risk_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.32 neighbour")
	var B = load("res://scripts/look_panel_obligation_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.31 neighbour")
	var C = load("res://scripts/look_panel_authority_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.30 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-55.21-15-33-cost") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_33_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
