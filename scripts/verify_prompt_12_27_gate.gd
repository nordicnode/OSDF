extends SceneTree
## Prompt 12.27 gate PASS PARTIAL.
const Owner := preload("res://scripts/ghost_lifecycle.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 13: fails.append("census %d" % rows.size())
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or not str(r["verify"]).contains("VRF-12.27") \
				or not str(r["hazards"]).contains("repaired-interim"):
			fails.append("row " + str(r.get("class", "?")))
	if not Owner.GENUINE["ghost_attack_token"] \
			or Owner.GENUINE["ghost_attack_pause"] \
			or Owner.GENUINE["appearance_token"] \
			or Owner.GENUINE["laid_to_rest_token"] \
			or Owner.GENUINE["timer_evidenced"]:
		fails.append("genuine pin")
	# appearance: silent, timer gates rising
	var early := Owner.evaluate({"transition": "appearance",
		"death_tick": 0, "now_tick": Owner.TIMER_TICKS - 1})
	if early["risen"] or not early["rows"].is_empty():
		fails.append("early appearance")
	var risen := Owner.evaluate({"transition": "appearance",
		"death_tick": 0, "now_tick": Owner.TIMER_TICKS})
	if not risen["risen"] or not risen["rows"].is_empty() \
			or not risen["haunting"]:
		fails.append("appearance silence")
	# attack and topple announce every time, haunting continues
	for tr in ["attack", "building_toppled"]:
		var a := Owner.evaluate({"transition": tr})
		if a["rows"].size() != 1 or not a["haunting"]:
			fails.append(tr)
	# laid to rest: ruled silence both routes, haunting stops
	for tr in ["laid_to_rest_burial", "laid_to_rest_memorial",
			"ceasing_other"]:
		var l := Owner.evaluate({"transition": tr})
		if not l["rows"].is_empty() or l["haunting"]:
			fails.append(tr + " silence")
	# recovery failures
	var wrong := Owner.evaluate({"recovery_case": "wrong_dwarf_slab"})
	if not wrong["haunting"] or not wrong["rows"].is_empty():
		fails.append("wrong slab")
	var destroyed := Owner.evaluate(
		{"recovery_case": "memorial_destroyed_after_placement"})
	if not destroyed["haunting"]: fails.append("memorial destroyed")
	var during := Owner.evaluate(
		{"recovery_case": "attack_during_recovery"})
	if during["rows"] != ["GHOST_ATTACK"] or not during["haunting"]:
		fails.append("attack during recovery")
	var unrec := Owner.evaluate({"recovery_case": "body_unrecoverable"})
	if unrec["fate"] != "memorial_slab_route":
		fails.append("unrecoverable route")
	# refusals
	if Owner.evaluate({"transition": "bogus"})["ok"]:
		fails.append("unknown transition")
	if Owner.evaluate({"recovery_case": "bogus"})["ok"]:
		fails.append("unknown recovery")
	if Owner.evaluate({"transition": "appearance", "death_tick": 10,
			"now_tick": 1})["ok"]:
		fails.append("time travel")
	if fails.is_empty():
		print("verify_prompt_12_27_gate PASS PARTIAL census 13 appearance/laid-to-rest silence attack/topple announce timer 100800 recovery ruled")
	else:
		print("verify_prompt_12_27_gate FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
