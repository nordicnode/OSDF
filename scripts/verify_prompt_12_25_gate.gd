extends SceneTree
## Prompt 12.25 gate PASS PARTIAL.
const Owner := preload("res://scripts/announcement_flood.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 18: fails.append("census")
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or not str(r["verify"]).contains("VRF-12.25") \
				or not str(r["hazards"]).contains("repaired-interim"):
			fails.append("row " + str(r.get("class", "?")))
	if not Owner.GENUINE["cancel_job_no_pause"] \
			or not Owner.GENUINE["berserk_pause_recenter"] \
			or not Owner.GENUINE["siege_word_capture"] \
			or Owner.GENUINE["siege_token"] \
			or Owner.GENUINE["starvation_token"] \
			or Owner.GENUINE["displacement_evidenced"]:
		fails.append("genuine pin")
	# spiral: tantrum, death, cancellation flood, berserk, capacity 3
	var lines := [
		{"class": "tantrum", "tick": 0, "seq": 0, "id": "t1"},
		{"class": "death", "tick": 10, "seq": 1, "id": "d1"},
	]
	for i in 50:
		lines.append({"class": "cancellation", "tick": 20, "seq": 2 + i,
			"id": "c%d" % i})
	lines.append({"class": "berserk", "tick": 30, "seq": 99, "id": "b1"})
	var v := Owner.visible(lines, 3)
	var ids := []
	for l in v["visible"]: ids.append(l["id"])
	if ids != ["t1", "d1", "b1"]: fails.append("spiral survivors " + str(ids))
	if v["displaced"] != 50: fails.append("displaced count")
	# cancellations undeduplicated: all 50 retained when capacity allows
	var all := Owner.visible(lines, 100)
	if all["visible"].size() != 53: fails.append("dedup invented")
	# simultaneous tick: rank wins regardless of input order
	var sim := [
		{"class": "cancellation", "tick": 5, "seq": 0, "id": "c"},
		{"class": "season", "tick": 5, "seq": 1, "id": "s"},
		{"class": "siege", "tick": 5, "seq": 2, "id": "g"},
	]
	var sv := Owner.visible(sim, 1)
	if sv["visible"][0]["id"] != "g": fails.append("simultaneous rank")
	sim.reverse()
	if Owner.visible(sim, 1)["visible"][0]["id"] != "g":
		fails.append("order dependence")
	# letters: assigned, letterless, unknown
	if Owner.alert_letter("berserk")["letter"] != "B": fails.append("berserk letter")
	if Owner.alert_letter("tantrum")["letter"] != "T": fails.append("tantrum letter")
	if Owner.alert_letter("starvation")["letter"] != "": fails.append("starvation letterless")
	if Owner.alert_letter("fire")["letter"] != "": fails.append("fire letterless")
	if Owner.alert_letter("bogus")["ok"]: fails.append("unknown alert")
	# alert overflow drops lowest priority only; duplicates collapse
	var act := {"siege": 1, "berserk": 3, "tantrum": 2, "weather": 1,
		"starvation": 5}
	var va := Owner.visible_alerts(act, 3)
	if va["letters"] != ["SIEGE", "B", "T"]: fails.append("alert overflow " + str(va["letters"]))
	# recovery: state ends -> letter gone next evaluation (11.7 clear)
	act["berserk"] = 0
	if Owner.visible_alerts(act, 3)["letters"] != ["SIEGE", "T", "W"]:
		fails.append("recovery clear")
	# refusals
	if Owner.visible([{"class": "bogus", "tick": 0, "seq": 0, "id": "x"}], 3)["ok"]:
		fails.append("unknown class")
	if Owner.visible([], -1)["ok"]: fails.append("negative capacity")
	if fails.is_empty():
		print("verify_prompt_12_25_gate PASS PARTIAL census 18 spiral survivors t1/d1/b1 cancellations undeduplicated letters B/T starvation letterless overflow lowest-only")
	else:
		print("verify_prompt_12_25_gate FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
