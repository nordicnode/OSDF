extends SceneTree
## Prompt 19.9 gate PARTIAL: register diffed both directions against the
## deferred clauses transcribed from Prompts 19.1-19.8; six D19 items open
## naming dischargers, parent 19 PARTIAL, discharge rehearsed on a copy.
const Owner = preload("res://scripts/deferred_check_register_19.gd")
# Deferred clauses as transcribed from the 19.1-19.8 Checks (both-direction diff).
const CLAUSES := ["D19.1-1", "D19.2-1", "D19.2-2", "D19.3-1", "D19.4-1",
	"D19.5-1", "D19.6-0", "D19.7-0", "D19.8-0"]
const DISCHARGERS := {"D19.1-1": "252.2", "D19.2-1": "222", "D19.2-2": "238.1",
	"D19.3-1": "319", "D19.4-1": "173.11", "D19.5-1": "366+52.2+215.3+252.3"}
func _init() -> void:
	var fails := 0
	if not Owner.validate().is_empty():
		fails += 1; print("validate ", Owner.validate())
	var reg: Array = Owner.items()
	if reg.size() != 9 or Owner.open_ids().size() != 6:
		fails += 1; print("counts ", reg.size(), " ", Owner.open_ids())
	# Both directions: every clause has an item, every item has a clause.
	var ids := []
	for it in reg:
		ids.append(str(it["id"]))
		for field in ["id", "source_prompt", "scenario", "discharging_prompt", "deadline", "status"]:
			if str(it.get(field, "")).strip_edges().is_empty():
				fails += 1; print("field ", it["id"], " ", field)
	for c in CLAUSES:
		if ids.count(c) != 1:
			fails += 1; print("clause without item ", c)
	for id in ids:
		if id not in CLAUSES:
			fails += 1; print("item without clause ", id)
	for id in DISCHARGERS:
		for it in reg:
			if str(it["id"]) == id and str(it["discharging_prompt"]) != DISCHARGERS[id]:
				fails += 1; print("discharger ", id, " ", it["discharging_prompt"])
	# One item blocking its source pass, ID named; parent PARTIAL naming all six.
	var s1: Dictionary = Owner.source_status("19.1")
	if str(s1["status"]) != "PARTIAL" or s1["open_ids"] != ["D19.1-1"]:
		fails += 1; print("blocking ", s1)
	var parent: Dictionary = Owner.parent_status()
	if str(parent["status"]) != "PARTIAL" or parent["open_ids"].size() != 6:
		fails += 1; print("parent ", parent)
	# Discharge rehearsal end-to-end on a copy; original stays open.
	var rehearsal: Dictionary = Owner.discharge(reg, "D19.1-1", "252.2", "D19.1-1",
		"seed 1337 season re-run: seeds accumulated, figures asserted")
	if not bool(rehearsal["ok"]) or not bool(rehearsal["discharged"]):
		fails += 1; print("rehearsal ", rehearsal)
	if Owner.open_ids(rehearsal["register"]).size() != 5 or Owner.open_ids().size() != 6:
		fails += 1; print("rehearsal mutated original")
	# Refusals: no verbatim citation, no evidence, wrong discharger,
	# system merely existing (empty citation) discharges nothing.
	if bool(Owner.discharge(reg, "D19.1-1", "252.2", "the kitchen item", "evidence")["ok"]):
		fails += 1; print("non-verbatim citation accepted")
	if bool(Owner.discharge(reg, "D19.1-1", "252.2", "D19.1-1", "")["ok"]):
		fails += 1; print("evidence-free discharge accepted")
	if bool(Owner.discharge(reg, "D19.1-1", "19.1", "D19.1-1", "evidence")["ok"]):
		fails += 1; print("wrong discharger accepted")
	# Joint item: three legs cited still open, fourth discharges.
	var joint: Array = reg
	for leg in ["366", "52.2", "215.3"]:
		var step: Dictionary = Owner.discharge(joint, "D19.5-1", leg, "D19.5-1", "leg evidence")
		if not bool(step["ok"]) or bool(step["discharged"]):
			fails += 1; print("joint leg ", leg, " ", step)
		joint = step["register"]
	if "D19.5-1" not in Owner.open_ids(joint):
		fails += 1; print("joint discharged early")
	var final: Dictionary = Owner.discharge(joint, "D19.5-1", "252.3", "D19.5-1", "leg evidence")
	if not bool(final["discharged"]):
		fails += 1; print("joint final ", final)
	# Blocked: needs reason + replacement, keeps blocking, never deleted.
	if bool(Owner.block(reg, "D19.3-1", "", "replacement")["ok"]):
		fails += 1; print("reason-free block accepted")
	var blocked: Dictionary = Owner.block(reg, "D19.3-1", "scenario impossible as stated",
		"equal-strength replacement scenario")
	if not bool(blocked["ok"]) or "D19.3-1" not in Owner.sweep(blocked["register"])["open_ids"]:
		fails += 1; print("blocked ", blocked)
	# Sweep: PARTIAL with open list in plain sight, zero defects, never silent pass.
	var sweep: Dictionary = Owner.sweep()
	if str(sweep["status"]) != "PARTIAL" or sweep["open_ids"].size() != 6 \
			or not sweep["defects"].is_empty():
		fails += 1; print("sweep ", sweep)
	# Plain-text register mirrors owner both directions.
	var text := FileAccess.get_file_as_string("res://data/deferred_check_register_19.txt")
	if not text.contains("# ITEM_COUNT: 9 (6 open, 3 records-none)"):
		fails += 1; print("register count line")
	for id in CLAUSES:
		if text.count("ID: " + id) != 1:
			fails += 1; print("register text ", id)
	if not text.contains(Owner.STANDING_RULE):
		fails += 1; print("standing rule verbatim")
	# VRF aliases once each in the 12.14 register; no rival screen tokens.
	var vreg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for alias in ["VRF-19.9-d19-1-1", "VRF-19.9-d19-2-1", "VRF-19.9-d19-2-2",
			"VRF-19.9-d19-3-1", "VRF-19.9-d19-4-1", "VRF-19.9-d19-5-1"]:
		if vreg.count("ID: " + alias) != 1:
			fails += 1; print("alias ", alias)
	var src := FileAccess.get_file_as_string("res://scripts/deferred_check_register_19.gd")
	for bad in ["dashboard", "tracker_panel", "progress_ui"]:
		if bad in src:
			fails += 1; print("token ", bad)
	print("verify_prompt_19_9_gate ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " items=", reg.size(), " open=", Owner.open_ids())
	quit(1 if fails else 0)
