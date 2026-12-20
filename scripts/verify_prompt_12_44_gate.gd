extends SceneTree
## Prompt 12.44 gate. PASS PARTIAL naming
## VERIFY-31.1-threat-arbitration while open.
const Owner = preload("res://scripts/threat_response_arbitration.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	if not g["ambush_family_pause_recenter"]:
		fails.append("ambush pin")
	if not g["ambush_hero_also_box"]:
		fails.append("ambush hero pin")
	if not g["megabeast_undead_box_pause_recenter"]:
		fails.append("megabeast pin")
	if not g["night_attack_box_only"]:
		fails.append("night attack pin")
	if g["siege_announcement_class"]:
		fails.append("no siege class")
	if not g["invaders_toggle"]: fails.append("invaders pin")
	if not g["burrow_workshop_limit_bind"]:
		fails.append("burrow pin")
	if not g["squad_move_kill_alert_binds"]:
		fails.append("squad pin")
	if g["per_class_response_evidenced"]:
		fails.append("response unevidenced")
	if g["override_order_evidenced"]:
		fails.append("override unevidenced")
	# Census: 7 classes x 5 transitions, full tuple.
	var rows: Array = Owner.census()
	if rows.size() != 35:
		fails.append("census 35 got %d" % rows.size())
	var verdicts := {}
	for r in rows:
		if not r["ok"]: fails.append("row ok")
		for f in ["verdict", "decision_owner",
				"job_need_fate", "surface",
				"flight_nature"]:
			if String(r[f]).is_empty():
				fails.append("tuple " + f)
		verdicts[r["agent_class"] + "/" +
			r["transition"]] = r["verdict"]
	# No global flee flag: classes differ on arrival.
	if verdicts["civilian_job/arrival"] == \
			verdicts["on_duty_military/arrival"]:
		fails.append("civilian vs military differ")
	if verdicts["animal/arrival"] == \
			verdicts["visitor/arrival"]:
		fails.append("animal vs visitor differ")
	if verdicts["child/arrival"] == \
			verdicts["idle_civilian/arrival"]:
		fails.append("child vs idle differ")
	# Check legs: seeded siege arrival, one agent of
	# each class mid-task plus player alert order.
	var civ: Dictionary = Owner.cell("civilian_job",
		"arrival")
	if civ["job_need_fate"].find("12.46") < 0:
		fails.append("haul cancelled to 12.46")
	var mil: Dictionary = Owner.cell(
		"on_duty_military", "arrival")
	if mil["decision_owner"].find("player") < 0:
		fails.append("military player-owned")
	if mil["job_need_fate"].find("refusal surfaced") < 0:
		fails.append("flee refusal surfaced")
	# Override pairs: all 15, exactly one winner,
	# loser verdict stated, never silent.
	var pairs := 0
	for i in Owner.INTENTS.size():
		for j in range(i + 1, Owner.INTENTS.size()):
			var o: Dictionary = Owner.override(
				Owner.INTENTS[i], Owner.INTENTS[j])
			pairs += 1
			if not o["ok"]: fails.append("pair ok")
			if o["winner"] != Owner.INTENTS[i]:
				fails.append("stack order winner")
			if String(o["loser_verdict"]).is_empty():
				fails.append("loser verdict")
			if o["silent"]: fails.append("never silent")
	if pairs != 15: fails.append("pairs 15")
	# Player order never loses to flight; flight
	# never loses to routine job.
	var o1: Dictionary = Owner.override(
		"autonomous_fleeing", "player_military_order")
	if o1["winner"] != "player_military_order":
		fails.append("order beats flight")
	var o2: Dictionary = Owner.override("current_job",
		"autonomous_fleeing")
	if o2["winner"] != "autonomous_fleeing":
		fails.append("flight beats job")
	var o3: Dictionary = Owner.override(
		"player_military_order", "player_alert_burrow")
	if o3["winner"] != "player_alert_burrow":
		fails.append("alert beats military order")
	# Flight nature per class, all three kinds used.
	var natures := {}
	for agent_class in Owner.CLASSES:
		var f: Dictionary = Owner.flight(agent_class)
		if not f["ok"]: fails.append("flight ok")
		natures[f["nature"]] = true
	for kind in ["decision", "imposed_state",
			"cancellation"]:
		if not natures.has(kind):
			fails.append("flight kind " + kind)
	# Hazard rows printed and labelled repaired with
	# faithful candidates VERIFY-flagged.
	for h in ["civilian_finishes_haul_through_siege",
			"soldier_flees_player_kill_order"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard faithful " + h)
	# Surface distinguishes refusal/deferral/imposed.
	var seen := {}
	for v in ["refusal", "deferral", "imposed_flight"]:
		var d: Dictionary = Owner.distinguish(v)
		if not d["ok"]: fails.append("distinguish ok")
		seen[d["surface"]] = true
	if seen.size() != 3:
		fails.append("surface rows distinct")
	# Refusals.
	if Owner.cell("bogus", "arrival")["ok"]:
		fails.append("unknown class")
	if Owner.cell("visitor", "bogus")["ok"]:
		fails.append("unknown transition")
	if Owner.override("current_job", "current_job")["ok"]:
		fails.append("same intent refused")
	if Owner.override("bogus", "current_job")["ok"]:
		fails.append("unknown intent")
	if Owner.flight("bogus")["ok"]:
		fails.append("unknown flight class")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_44_gate PASS PARTIAL census 35 pairs 15 VERIFY-31.1-threat-arbitration")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
