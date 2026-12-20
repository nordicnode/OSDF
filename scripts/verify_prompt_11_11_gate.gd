extends SceneTree
## Prompt 11.11 gate PASS PARTIAL.
const Owner := preload("res://scripts/chrome_indicator_sources.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 24: fails.append("census")
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or not str(r["tuple"]).contains("70.34") \
				or not str(r["hazards"]).contains("repaired-interim") \
				or not str(r["source"]).contains("player-known") \
				or str(r["surface"]) == "" \
				or str(r["precision"]) == "":
			fails.append("row " + str(r.get("indicator", "?")))
	if not Owner.GENUINE["pop_wealth_date_on_status_not_chrome"] \
			or not Owner.GENUINE["wealth_withheld_without_appraisal_broker"] \
			or not Owner.GENUINE["food_stores_rounded_with_question_mark"] \
			or Owner.GENUINE["unwitnessed_movement_evidenced"]:
		fails.append("genuine pin")
	# impossible combinations printed, not inherited
	if not Owner.table_row("date", "unwitnessed_death")["impossible"]:
		fails.append("date impossible")
	if Owner.table_row("population", "unwitnessed_death")["impossible"]:
		fails.append("population possible")
	# unwitnessed truth moves nothing: identical entitled, wild truth
	var entitled := {"population": 26, "wealth": 5000, "food": 1040,
		"date": "4th Hematite, 1053", "alert": "SIEGE",
		"idlers": 17, "appraisal": false}
	var truth_a := {"population": 26, "wealth": 5000, "food": 1040}
	var truth_b := {"population": 99, "wealth": 999999, "food": 1,
		"alert": "", "idlers": 0}
	for ind in Owner.INDICATORS:
		if Owner.surface(ind, entitled, truth_a)["text"] \
				!= Owner.surface(ind, entitled, truth_b)["text"]:
			fails.append("truth leaked " + ind)
	# genuine forms
	if Owner.surface("population", entitled, {})["text"] \
			!= "Population: 26":
		fails.append("population form")
	if not Owner.surface("created_wealth", entitled, {})["text"] \
			.contains("broker with the appraisal skill"):
		fails.append("wealth withheld")
	var appraised := entitled.duplicate()
	appraised["appraisal"] = true
	if Owner.surface("created_wealth", appraised, {})["text"] \
			!= "Created Wealth: 5000":
		fails.append("wealth appraised")
	if Owner.surface("food_stores", entitled, {})["text"] \
			!= "Food Stores: 1000?":
		fails.append("food rounded")
	# rounding bound never exact: neighbours share a form
	if Owner.round_bound(1040) != Owner.round_bound(960):
		fails.append("rounding bound")
	# refusals
	if Owner.table_row("bogus", "unwitnessed_death")["ok"]:
		fails.append("unknown indicator")
	if Owner.table_row("population", "bogus")["ok"]:
		fails.append("unknown change")
	if Owner.surface("bogus", entitled, {})["ok"]:
		fails.append("unknown surface")
	if fails.is_empty():
		print("verify_prompt_11_11_gate PASS PARTIAL census 24")
		quit(0)
	else:
		push_error("verify_prompt_11_11_gate FAIL " + str(fails))
		quit(1)
