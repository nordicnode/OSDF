extends SceneTree
## Prompt 19.49 gate PARTIAL naming
## VERIFY-40.03-19-49-knowledge (template 70.34).
## Hidden/escaped/unobserved-state animals, unseen
## kill and recovery, absent/undiscovered/discovered
## negative controls, bulk-order ceiling.
func _init() -> void:
	var fails := 0
	var O = load(
		"res://scripts/animal_knowledge_ceiling.gd")
	var rows: Array = O.census()
	if rows.size() != 96:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	for r in rows:
		for k in ["subject_host", "animal_state",
				"knowledge_source", "surface",
				"knower_set", "per_knower_state",
				"learning_channel",
				"discovery_moment",
				"ceiling_per_surface",
				"row_visibility",
				"count_visibility",
				"order_visibility",
				"missing_vs_dead_belief",
				"resolution_channel",
				"stale_state_refresh",
				"leakage_verdict", "inference_bound",
				"propagation_rule",
				"persistence_decay_forgetting",
				"correction_channel",
				"stale_false_action",
				"save_load_mode_transfer",
				"feedback_surface", "verify_id",
				"interim_label"]:
			if str(r.get(k, "")) == "":
				fails += 1
				print("FAIL tuple ", k)
		if str(r["impossible"]) != "":
			impossible += 1
	# undiscovered 3 sources x3 surfaces=9;
	# owned-family 4 states x2 sources x3=24;
	# escaped/missing/believed_dead 3x2x3=18.
	if impossible != 51:
		fails += 1
		print("FAIL impossible ", impossible)
	if O.HAZARDS.size() != 3:
		fails += 1
		print("FAIL hazards")
	if not O.validate().is_empty():
		fails += 1
		print("FAIL validate ", O.validate())
	# Undiscovered wild animal vs absent control:
	# identical surface, totals and order refusal.
	var hidden: Dictionary = O.new_state(41, "wolf",
		false)
	var absent: Dictionary = O.new_state(99, "wolf",
		false)
	if O.surface(hidden) != O.surface(absent):
		fails += 1
		print("FAIL undiscovered surface differs")
	var cow: Dictionary = O.new_state(7, "cow", true)
	var base: Dictionary = O.totals([cow])
	if O.totals([cow, hidden]) != base:
		fails += 1
		print("FAIL undiscovered changed totals")
	if O.bulk_order(hidden, "slaughter")["wording"] != \
			O.bulk_order(absent, "slaughter")["wording"]:
		fails += 1
		print("FAIL refusal confirms/denies")
	# Rumour alone entitles nothing.
	var rum: Dictionary = O.apply_event(hidden,
		"rumour")["state"]
	if O.surface(rum) != O.surface(absent) or \
			O.totals([cow, rum]) != base:
		fails += 1
		print("FAIL rumour leaked")
	# Discovery: sighting lists/counts/orders it.
	var seen: Dictionary = hidden.duplicate(true)
	seen["truth_present"] = true
	seen = O.apply_event(seen, "sighting")["state"]
	if not bool(O.surface(seen)["listed"]) or \
			int(O.totals([cow, seen])["listed"]) != 2:
		fails += 1
		print("FAIL discovered not listed")
	# Escaped unseen: belief unchanged until report;
	# missing belief survives unseen death; only
	# corpse discovery resolves it.
	var esc: Dictionary = O.apply_event(cow,
		"escape_unseen")["state"]
	if O.surface(esc) != O.surface(cow):
		fails += 1
		print("FAIL unseen escape moved belief")
	esc = O.apply_event(esc, "missing_report")["state"]
	if str(O.surface(esc)["belief_state"]) != \
			"missing" or \
			bool(O.surface(esc)["orderable"]):
		fails += 1
		print("FAIL missing surface")
	var dead: Dictionary = O.apply_event(esc,
		"die_unseen")["state"]
	if O.surface(dead) != O.surface(esc) or \
			O.totals([dead]) != O.totals([esc]):
		fails += 1
		print("FAIL unseen death leaked")
	# Bulk order against missing animal pends,
	# executes nothing; corpse discovery cancels it.
	var ord: Dictionary = O.bulk_order(dead,
		"slaughter")
	if not bool(ord["pending"]) or \
			bool(ord["executed"]):
		fails += 1
		print("FAIL missing order not pending")
	var found: Dictionary = O.apply_event(
		ord["state"], "corpse_discovery")
	if str(found["state"]["belief_state"]) != \
			"dead_known" or \
			found["cancelled_orders"].size() != 1 or \
			bool(O.surface(found["state"])["listed"]):
		fails += 1
		print("FAIL corpse resolution")
	# Recovery unseen then sighting: pending order
	# executes, belief corrected to owned.
	var back: Dictionary = O.apply_event(esc,
		"sighting")
	if bool(back["ok"]):
		fails += 1
		print("FAIL sighting of absent animal")
	var home: Dictionary = esc.duplicate(true)
	home["truth_present"] = true
	var ord2: Dictionary = O.bulk_order(home, "geld")
	home = O.apply_event(ord2["state"],
		"sighting")["state"]
	if str(home["belief_state"]) != "owned":
		fails += 1
		print("FAIL recovery correction")
	# Unobserved pregnancy/decay/gelding never
	# refresh surface until observation moment.
	var st: Dictionary = cow
	for ev in ["pregnancy_onset_unobserved",
			"training_decay_unobserved",
			"geld_unobserved"]:
		st = O.apply_event(st, ev)["state"]
	var sf: Dictionary = O.surface(st)
	if bool(sf["known_pregnant"]) or \
			str(sf["known_training"]) != "trained" or \
			bool(sf["known_gelded"]):
		fails += 1
		print("FAIL unobserved state leaked ", sf)
	st = O.apply_event(st, "observe_state")["state"]
	sf = O.surface(st)
	if not bool(sf["known_pregnant"]) or \
			str(sf["known_training"]) != "decayed" or \
			not bool(sf["known_gelded"]):
		fails += 1
		print("FAIL observation refresh")
	# Believed-dead via named report only; sighting
	# of the living animal corrects it.
	var bd: Dictionary = O.apply_event(cow,
		"death_report")["state"]
	if str(bd["belief_state"]) != "believed_dead":
		fails += 1
		print("FAIL death report belief")
	bd = O.apply_event(bd, "sighting")["state"]
	if str(bd["belief_state"]) != "owned":
		fails += 1
		print("FAIL believed-dead correction")
	# Save/load: truth and belief separately kept.
	var rt: Dictionary = JSON.parse_string(
		JSON.stringify(dead))
	if bool(rt["truth_alive"]) or \
			str(rt["belief_state"]) != "missing":
		fails += 1
		print("FAIL save/load")
	# Unknown event refused without mutation.
	var u: Dictionary = O.apply_event(cow, "telepathy")
	if bool(u["ok"]) or u["state"] != cow:
		fails += 1
		print("FAIL unknown event")
	# Wiring via animals screen.
	var A = load("res://scripts/animals_screen.gd")
	var c: Dictionary = A.animal_knowledge_census()
	if int(c["rows"]) != 96 or \
			str(c["verify_row"]) != O.VERIFY_ID:
		fails += 1
		print("FAIL wiring ", c)
	# Register row exactly once.
	var f := FileAccess.open(
		"res://data/init/verify_register.txt",
		FileAccess.READ)
	var n := 0
	while not f.eof_reached():
		if f.get_line().strip_edges() == \
				"ID: " + O.VERIFY_ID:
			n += 1
	if n != 1:
		fails += 1
		print("FAIL register rows ", n)
	print("PROMPT19.49 ", "PASS" if fails == 0 else "FAIL",
		" PARTIAL fails=", fails, " census=", rows.size())
	quit(1 if fails else 0)
