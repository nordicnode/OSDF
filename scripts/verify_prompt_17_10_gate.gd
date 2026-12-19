extends SceneTree
## Prompt 17.10 gate PARTIAL VERIFY-31.10-list-precedence open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var P = load("res://scripts/unit_list_precedence.gd")
	if not P.validate().is_empty():
		fails += 1; lines.append("validate " + str(P.validate()))
	# Co-occurring pairs from the Check.
	var cases := [
		[{"strange_mood": "fey", "unmet_need": true}, "strange_mood"],
		[{"distressed": true, "blocked": true}, "distress"],
		[{"blocked": true, "state": "Idle", "job_id": 0}, "blocked_intent"],
		[{"military_duty": true, "distressed": true}, "distress"],
		[{"fleeing": true, "strange_mood": "fey"}, "threat_response"],
		[{"unmet_need": true, "state": "Idle"}, "unmet_need"],
		[{"state": "Idle", "job_id": 0}, "idle"],
		[{"state": "Mining", "job_id": 3}, "working"],
	]
	for cs in cases:
		if P.displayed_state(cs[0]) != cs[1]:
			fails += 1; lines.append("pair %s -> %s" % [str(cs[0]), P.displayed_state(cs[0])])
	# Every pair/triple resolves by printed order, never check order.
	for i in P.ORDER.size():
		for j in P.ORDER.size():
			if i == j: continue
			var hi: String = P.ORDER[mini(i, j)]
			var lo: String = P.ORDER[maxi(i, j)]
			var rec := _record_for(hi)
			for k in _record_for(lo): rec[k] = _record_for(lo)[k]
			# Re-assert hi fields after merge where keys collide.
			for k in _record_for(hi): rec[k] = _record_for(hi)[k]
			if P.displayed_state(rec) != hi and not (hi == "idle" and lo == "working"):
				# idle+working cannot co-hold by definition.
				fails += 1; lines.append("order %s over %s got %s" % [hi, lo, P.displayed_state(rec)])
	# No glyph exact, any tab/state.
	for tab in 4:
		if P.indicator_glyph({"strange_mood": "fey"}, tab) != "":
			fails += 1; lines.append("glyph tab " + str(tab))
	# Idle definition: blocked/stationed/child/job never idle.
	for rec in [{"blocked": true, "state": "Idle"},
			{"military_duty": true, "state": "Idle"},
			{"child": true, "state": "Idle"},
			{"job_id": 2, "state": "Idle"},
			{"intent": "haul", "state": "Idle"},
			{"strange_mood": "fey", "state": "Idle"}]:
		if P.is_idle(rec):
			fails += 1; lines.append("false idle " + str(rec))
	var crew := [
		{"species": "dwarf", "faction": "fortress", "state": "Idle"},
		{"species": "dwarf", "faction": "fortress", "state": "Idle", "blocked": true},
		{"species": "dwarf", "faction": "fortress", "state": "Mining", "job_id": 1},
		{"species": "cat", "faction": "fortress", "state": "Idle"},
	]
	if P.idle_count(crew) != 1:
		fails += 1; lines.append("idle count " + str(P.idle_count(crew)))
	# Panel agreement (16.11 fields).
	if not P.panel_agrees({"strange_mood": "fey"}, {"decision_owner": "mood"}):
		fails += 1; lines.append("panel mood agree")
	if P.panel_agrees({"strange_mood": "fey"}, {"decision_owner": "job"}):
		fails += 1; lines.append("panel mood disagree missed")
	if P.panel_agrees({"state": "Idle"}, {"intent": "haul"}):
		fails += 1; lines.append("panel idle disagree missed")
	# Category drop-outs: dead/missing show nothing, pets no mood.
	if P.displayed_state({"strange_mood": "fey"}, 3) != "":
		fails += 1; lines.append("dead tab state")
	if P.displayed_state({"strange_mood": "fey"}, 1) == "strange_mood":
		fails += 1; lines.append("pet mood dropout")
	var src: String = FileAccess.get_file_as_string("res://scripts/unit_list_precedence.gd")
	for tok in ["hover_card", "mood_glyph_char", "private_idle"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: " + P.VRF) != 1:
		fails += 1; lines.append("register once")
	print("verify_prompt_17_10_gate %s fails=%d VERIFY-31.10-list-precedence open" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)

func _record_for(state: String) -> Dictionary:
	match state:
		"threat_response": return {"fleeing": true}
		"strange_mood": return {"strange_mood": "fey"}
		"distress": return {"distressed": true}
		"military_duty": return {"military_duty": true}
		"blocked_intent": return {"blocked": true}
		"unmet_need": return {"unmet_need": true}
		"idle": return {"state": "Idle", "job_id": 0}
		_: return {"state": "Mining", "job_id": 3}
