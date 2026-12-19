extends SceneTree
## Prompt 19.47 gate PARTIAL naming
## VERIFY-40.01-19-47-knowledge (and template owner
## 70.34). Stock change after the last count, each
## consumer before/after recount and after failed
## search, absent/undiscovered/discovered items and
## stale/false belief records as negative controls.
func _init() -> void:
	var fails := 0
	var O = load(
		"res://scripts/stock_knowledge_consumers.gd")
	var rows: Array = O.census()
	if rows.size() != 60:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	for r in rows:
		for k in ["subject_host", "consumer", "source",
				"record_state", "assigned_source",
				"knower_set", "per_knower_state",
				"learning_channel", "discovery_moment",
				"ceiling_per_surface", "leakage_verdict",
				"inference_bound", "propagation_rule",
				"persistence_decay_forgetting",
				"correction_channel", "stale_false_action",
				"record_as_of", "discrepancy_form",
				"save_load_mode_transfer",
				"feedback_surface", "verify_id",
				"interim_label"]:
			if str(r.get(k, "")) == "":
				fails += 1
				print("FAIL tuple ", k)
		if str(r["impossible"]) != "":
			impossible += 1
	if impossible == 0:
		fails += 1
		print("FAIL no impossible rows")
	if O.HAZARDS.size() != 3:
		fails += 1
		print("FAIL hazards")
	if not O.validate().is_empty():
		fails += 1
		print("FAIL validate ", O.validate())
	# Rounded-up displayed figure: live 95 at level 1
	# displays 100?; manager offers for need 100, dwarf
	# choice and cancellation read live truth and refuse.
	var s: Dictionary = O.new_state(95, 1, 100)
	if str(O.decide(s, "player_display")["display"]) \
			!= "100?":
		fails += 1
		print("FAIL display ", O.decide(s,
			"player_display"))
	if not bool(O.decide(s, "job_offer", 100)["offered"]):
		fails += 1
		print("FAIL rounded-up offer")
	if bool(O.decide(s, "dwarf_choice", 100)["chosen"]):
		fails += 1
		print("FAIL dwarf chose on displayed figure")
	if not bool(O.decide(s, "cancellation", 100) \
			["cancelled"]):
		fails += 1
		print("FAIL cancellation on live truth")
	if int(O.decide(s, "trade_valuation")["valued_qty"]) \
			!= 95:
		fails += 1
		print("FAIL trade valued displayed figure")
	# Failed search corrects belief to live truth, that
	# knower only; no consumer ever consulted belief.
	var fs: Dictionary = O.apply_event(s, "failed_search")
	if int(fs["state"]["belief"]) != 95:
		fails += 1
		print("FAIL failed search correction ", fs)
	for c in O.CONSUMERS:
		if bool(O.decide(s, c, 1)["belief_consulted"]):
			fails += 1
			print("FAIL belief consulted ", c)
	# Genuine noble-screen examples (binary strings, 2026-12-19):
	# 77->80/77/77/77, 777->800/780/777/777, 7777->8000/7800/7780/7777,
	# 77777->80000/78000/77800/77780 at levels 1-4; level 5 exact.
	var genuine_examples := [[77, ["80?","77","77","77"]], [777, ["800?","780?","777","777"]], [7777, ["8000?","7800?","7780?","7777"]], [77777, ["80000?","78000?","77800?","77780?"]]]
	for ex in genuine_examples:
		for lv in range(1, 5):
			if O.displayed(O.new_state(int(ex[0]), lv)) != str(ex[1][lv - 1]):
				fails += 1
				print("FAIL genuine precision example ", ex[0], " level ", lv, " got ", O.displayed(O.new_state(int(ex[0]), lv)))
		if O.displayed(O.new_state(int(ex[0]), 5)) != str(ex[0]):
			fails += 1
			print("FAIL genuine precision level5 ", ex[0])
	# Rounded-down figure: live 149 displays 100?;
	# manager refuses need 120 though stock is present,
	# dwarf choice proceeds; recount to level 5 corrects
	# the offer without moving the count.
	var s2: Dictionary = O.new_state(149, 1, 0)
	if bool(O.decide(s2, "job_offer", 120)["offered"]):
		fails += 1
		print("FAIL rounded-down refusal")
	if not bool(O.decide(s2, "dwarf_choice", 120) \
			["chosen"]):
		fails += 1
		print("FAIL dwarf refused present stock")
	var rec: Dictionary = s2
	for i in range(4):
		rec = O.apply_event(rec, "records_work")["state"]
	if int(rec["level"]) != 5 or int(rec["live"]) != 149 \
			or not bool(O.decide(rec, "job_offer", 120) \
				["offered"]):
		fails += 1
		print("FAIL recount correction ", rec)
	# Stock change after the last count moves live truth
	# and display at once; belief stays stale and governs
	# nothing.
	var s3: Dictionary = O.new_state(50, 5, 50)
	s3 = O.apply_event(s3, "stock_change", -50)["state"]
	if int(s3["live"]) != 0 or int(s3["belief"]) != 50 \
			or str(O.decide(s3, "player_display") \
				["display"]) != "None" \
			or bool(O.decide(s3, "dwarf_choice", 1) \
				["chosen"]):
		fails += 1
		print("FAIL live change ", s3)
	# Undiscovered stock: no consumer sees it, belief
	# cannot resurrect it; discovery admits it whole.
	var s4: Dictionary = O.new_state(10, 5, 10, false)
	if str(O.decide(s4, "player_display")["display"]) \
			!= "None" \
			or bool(O.decide(s4, "job_offer", 1) \
				["offered"]) \
			or bool(O.decide(s4, "dwarf_choice", 1) \
				["chosen"]) \
			or int(O.decide(s4, "trade_valuation") \
				["valued_qty"]) != 0:
		fails += 1
		print("FAIL undiscovered leaked")
	s4 = O.apply_event(s4, "discover")["state"]
	if not bool(O.decide(s4, "dwarf_choice", 1)["chosen"]) \
			or int(O.decide(s4, "trade_valuation") \
				["valued_qty"]) != 10:
		fails += 1
		print("FAIL discovery admission")
	# Absent stock and unknown consumer/event refused.
	var s5: Dictionary = O.new_state(0, 5, 5)
	if bool(O.decide(s5, "job_offer", 1)["offered"]) \
			or bool(O.decide(s5, "dwarf_choice", 1) \
				["chosen"]):
		fails += 1
		print("FAIL absent stock acted on")
	if bool(O.decide(s5, "magic", 1)["ok"]) \
			or bool(O.apply_event(s5, "magic")["ok"]):
		fails += 1
		print("FAIL unknown accepted")
	# Save/load preserves live, precision and belief
	# separately, never collapsed.
	var loaded: Dictionary = O.load_state(
		O.save_state(s2))
	if int(loaded["live"]) != 149 \
			or int(loaded["level"]) != 1 \
			or int(loaded["belief"]) != 0:
		fails += 1
		print("FAIL save/load ", loaded)
	# Wiring through status stocks anatomy.
	var A = load("res://scripts/status_anatomy_stocks.gd")
	var wiring: Dictionary = \
		A.knowledge_consumers_census()
	if int(wiring.get("rows", 0)) != 60 \
			or str(wiring.get("verify_row", "")) \
				!= "VERIFY-40.01-19-47-knowledge":
		fails += 1
		print("FAIL wiring ", wiring)
	var via: Dictionary = A.knowledge_decide(s, "job_offer",
		100)
	if not bool(via.get("offered", false)):
		fails += 1
		print("FAIL wiring decide ", via)
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-40.01-19-47-knowledge") != 1:
		fails += 1
		print("FAIL register row")
	print("verify_prompt_19_47_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " census=", rows.size())
	quit(1 if fails > 0 else 0)
