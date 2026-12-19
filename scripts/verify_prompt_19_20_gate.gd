extends SceneTree
## Prompt 19.20 gate PARTIAL: VERIFY-29.17-bookkeeper-
## precision open. Fixture staged in-memory only (6.14):
## never written to data/save/, gamelog, legends or records;
## cleanup is dropping the state dicts. Negative assertions:
## no age/confidence/tier stamp may render, undiscovered
## theft must not leave a stale exact count, appointment
## alone must not refresh precision.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stock_knowledge_channel.gd")
	var Anat = load("res://scripts/status_anatomy_stocks.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	# Check scenario: counted stocks, remove bookkeeper,
	# move/forbid/steal, successor appointed.
	var s: Dictionary = O.new_state(5, 5, true, true)
	var r: Dictionary = O.apply_event(s, "create_workshop", 37)
	s = r["state"]
	if int(s["white"]) != 37 or str(r["white_display"]) != "37" \
			or str(r["form"]) != "exact":
		fails += 1; print("create exact L5 ", r)
	r = O.apply_event(s, "haul_move", 37)
	s = r["state"]
	if int(s["white"]) != 37:
		fails += 1; print("haul moves no count ", r)
	r = O.apply_event(s, "remove_bookkeeper")
	s = r["state"]
	if bool(s["bookkeeper"]) or int(s["level"]) != 5 \
			or int(s["white"]) != 37:
		fails += 1; print("removal fate ", r)
	# Records work refused with no bookkeeper.
	r = O.apply_event(s, "records_work")
	if bool(r["ok"]) or str(r["reason"]) != "no_bookkeeper":
		fails += 1; print("records refused ", r)
	# Forbid: white->red at once, total conserved.
	r = O.apply_event(s, "forbid", 7)
	s = r["state"]
	if int(s["white"]) != 30 or int(s["red"]) != 7:
		fails += 1; print("forbid ", r)
	r = O.apply_event(s, "unforbid", 7)
	s = r["state"]
	if int(s["white"]) != 37 or int(s["red"]) != 0:
		fails += 1; print("unforbid ", r)
	# Undiscovered theft: live count drops immediately;
	# no stale exact 37 may survive (faithful omniscience).
	r = O.apply_event(s, "steal_undiscovered", 5)
	s = r["state"]
	if int(s["white"]) != 32 or str(r["white_display"]) != "32":
		fails += 1; print("steal live ", r)
	# Off-map/unseen: scope gate, no count movement.
	r = O.apply_event(s, "off_map_unseen", 100)
	s = r["state"]
	if int(s["white"]) != 32:
		fails += 1; print("unseen scope ", r)
	# Successor: appointment alone refreshes nothing;
	# precision inherited, counts unchanged.
	r = O.apply_event(s, "appoint_bookkeeper")
	s = r["state"]
	if not bool(s["bookkeeper"]) or int(s["level"]) != 5 \
			or int(s["white"]) != 32:
		fails += 1; print("successor appointment ", r)
	# Deterioration then records-work restore, office gate.
	var s2: Dictionary = O.new_state(3, 5, true, false)
	r = O.apply_event(s2, "create_workshop", 150)
	s2 = r["state"]
	r = O.apply_event(s2, "deteriorate")
	s2 = r["state"]
	if int(s2["level"]) != 2:
		fails += 1; print("deteriorate step ", r)
	r = O.apply_event(s2, "records_work")
	if bool(r["ok"]) or str(r["reason"]) != "office_required":
		fails += 1; print("office gate ", r)
	s2["office"] = true
	r = O.apply_event(s2, "records_work")
	s2 = r["state"]
	if not bool(r["ok"]) or int(s2["level"]) != 3 \
			or int(s2["white"]) != 150:
		fails += 1; print("records restore ", r)
	# Low precision form: ? only, no age/confidence/tier.
	var s3: Dictionary = O.new_state(1, 1, false, false)
	r = O.apply_event(s3, "create_workshop", 37)
	if str(r["white_display"]) != "40?" \
			or str(r["form"]) != "rounded_question" \
			or str(r["age"]) != "" or str(r["confidence"]) != "" \
			or str(r["tier_on_stocks"]) != "":
		fails += 1; print("low precision form ", r)
	# Desired lowered falls at once (interim); raised waits.
	r = O.apply_event(O.new_state(5, 5, true, true),
		"set_desired", 2)
	if int(r["state"]["level"]) != 2:
		fails += 1; print("desired lowered ", r)
	r = O.apply_event(O.new_state(1, 1, true, true),
		"set_desired", 5)
	if int(r["state"]["level"]) != 1:
		fails += 1; print("desired raised waits ", r)
	# Tuple completeness + hazard/display rulings printed.
	for ev in ["create_workshop", "haul_move",
			"consume_trade_out", "destroy_rot",
			"forbid_unforbid", "steal_undiscovered",
			"off_map_unseen", "records_work"]:
		if O.channel_row(ev).size() != 8:
			fails += 1; print("tuple ", ev)
	if not str(O.HAZARD_ROW["ruling"]).contains("faithful"):
		fails += 1; print("hazard ruling")
	# Wired surface delegates to this owner.
	var w: Dictionary = Anat.stock_channel(
		O.new_state(1, 1), "create_workshop", 37)
	if str(w["white_display"]) != "40?":
		fails += 1; print("wired channel ", w)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in O.REGISTER_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id, " ",
				reg.count("ID: " + id))
	if O.consumer_status()["status"] != "PARTIAL":
		fails += 1; print("consumer status")
	print("verify_prompt_19_20_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
