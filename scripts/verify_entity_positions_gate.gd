extends SceneTree
## Entity positions/assignments gate. Genuine 0.47.05 values from
## DFHack staged scenarios nobles-positions / bookkeeper-records /
## monarch-succession (2026-12-21): group 13 positions / 12
## assignments / 1 filled at embark, 6 room-requiring, MANAGER
## prec 160 office 1, BOOKKEEPER id 13 prec 180 office 1, MAYOR
## prec 60 mandate 1 pop 50, civ 9 positions MONARCH prec 1
## mandate 5. Live behaviour: appointment + population gate,
## precedence title, vacancy on death, mayor replaces leader,
## bookkeeper precision follows desired only while filled,
## serialize/deserialize round-trip. PARTIAL: civ assignments
## beyond monarch, responsibilities derivation, room
## satisfaction, nobles-screen fill UI not simulated.

const Owner = preload("res://scripts/entity_positions.gd")

func _init() -> void:
	var fails: Array = []
	var sim := Simulation.new(1337)
	var dwarves: Array = []
	for c in sim.creatures:
		if str(c.get("species", "")) == "dwarf" \
				and str(c.get("faction", "")) == "fortress":
			dwarves.append(c)
	if dwarves.size() != 7:
		fails.append("founders=%d want 7" % dwarves.size())
	var st: Dictionary = sim.entity_positions_state
	var grp: Dictionary = st.get("group", {})
	if (grp.get("positions", []) as Array).size() != 13:
		fails.append("group positions != 13")
	if (grp.get("assignments", []) as Array).size() != 12:
		fails.append("group assignments != 12")
	if int(grp.get("next_position_id", 0)) != 23:
		fails.append("next_position_id != 23")
	if int(grp.get("next_assignment_id", 0)) != 12:
		fails.append("next_assignment_id != 12")
	if Owner.filled_count(st, "group") != 1:
		fails.append("filled at embark != 1")
	if Owner.positions_requiring_rooms(st, "group") != 6:
		fails.append("room-requiring != 6")
	var leader: Dictionary = sim.position_holder("EXPEDITION_LEADER")
	if leader.is_empty():
		fails.append("expedition leader vacant at embark")
	elif str(leader.get("noble_title", "")) != "Expedition Leader":
		fails.append("leader title=%s" % str(leader.get("noble_title", "")))
	if not sim.position_holder("MANAGER").is_empty():
		fails.append("manager filled at embark (genuine vacant)")
	# Exact genuine rows.
	var bk: Dictionary = Owner.position_by_code(st, "group", "BOOKKEEPER")
	if int(bk.get("id", -1)) != 13 or int(bk.get("precedence", -1)) != 180 \
			or int(bk.get("required_office", -1)) != 1:
		fails.append("bookkeeper row drift %s" % str(bk))
	var mayor: Dictionary = Owner.position_by_code(st, "group", "MAYOR")
	if int(mayor.get("precedence", -1)) != 60 \
			or int(mayor.get("mandate_max", -1)) != 1 \
			or int(mayor.get("requires_population", -1)) != 50 \
			or int(mayor.get("required_bedroom", -1)) != 500:
		fails.append("mayor row drift %s" % str(mayor))
	var sheriff: Dictionary = Owner.position_by_code(st, "group", "SHERIFF")
	if int(sheriff.get("required_bedroom", -1)) != 100 \
			or int(sheriff.get("required_office", -1)) != 100:
		fails.append("sheriff row drift %s" % str(sheriff))
	var civ: Dictionary = st.get("civ", {})
	if (civ.get("positions", []) as Array).size() != 9:
		fails.append("civ positions != 9")
	var ordered: Array = Owner.positions_by_precedence(st, "civ")
	if str(ordered[0].get("code", "")) != "MONARCH" \
			or int(ordered[0].get("mandate_max", -1)) != 5:
		fails.append("monarch not top/mandate 5")
	var masg: Dictionary = Owner.assignment_for_code(st, "civ", "MONARCH")
	if str(masg.get("histfig_name", "")) == "":
		fails.append("monarch assignment vacant")
	# Population gate live.
	var gated: Dictionary = sim.appoint_position("MAYOR", int(dwarves[1]["id"]))
	if bool(gated.get("ok", true)):
		fails.append("mayor appointed below pop 50")
	# Appointment + title + mandate cap.
	var mgr: Dictionary = dwarves[2]
	var res: Dictionary = sim.appoint_position("MANAGER", int(mgr["id"]))
	if not bool(res.get("ok", false)) or int(res.get("assignment_id", -1)) != 6:
		fails.append("manager appoint %s" % str(res))
	if str(mgr.get("noble_title", "")) != "Manager":
		fails.append("manager title=%s" % str(mgr.get("noble_title", "")))
	if Owner.filled_count(st, "group") != 2:
		fails.append("filled after manager != 2")
	# Bookkeeper precision only rises while filled.
	sim.set_bookkeeper_desired_precision(3)
	for i in 1300:
		sim.step_tick()
	if sim.bookkeeper_current_precision() != 1:
		fails.append("precision rose with vacant bookkeeper: %d"
			% sim.bookkeeper_current_precision())
	var keeper: Dictionary = dwarves[3]
	sim.appoint_position("BOOKKEEPER", int(keeper["id"]))
	for i in 1300:
		sim.step_tick()
	if sim.bookkeeper_current_precision() < 3:
		fails.append("precision did not reach desired: %d"
			% sim.bookkeeper_current_precision())
	# Death vacates.
	keeper["alive"] = false
	sim.step_tick()
	if not sim.position_holder("BOOKKEEPER").is_empty():
		fails.append("dead bookkeeper still holds office")
	# Mayor election replaces expedition leader assignment.
	var new_mayor: Dictionary = dwarves[4]
	sim.trigger_mayor_election(int(new_mayor["id"]))
	if sim.position_holder("MAYOR").is_empty() \
			or int(sim.position_holder("MAYOR")["id"]) != int(new_mayor["id"]):
		fails.append("mayor assignment not written")
	if not sim.position_holder("EXPEDITION_LEADER").is_empty():
		fails.append("expedition leader not vacated by mayor")
	if Owner.mandate_cap(st, int(new_mayor["id"])) != 1:
		fails.append("mayor mandate cap != 1")
	# Serialize round-trip keeps assignments + precision.
	var data: Dictionary = sim.serialize(true)
	var sim2 := Simulation.deserialize(data)
	var st2: Dictionary = sim2.entity_positions_state
	if Owner.filled_count(st2, "group") != Owner.filled_count(st, "group"):
		fails.append("round-trip filled count drift")
	if sim2.bookkeeper_desired_precision() != 3:
		fails.append("round-trip desired precision drift")
	if sim2.position_holder("MAYOR").is_empty():
		fails.append("round-trip mayor lost")
	if fails.is_empty():
		print("verify_entity_positions_gate PASS PARTIAL group=13/12 civ=9 filled=%d precision=%d" % [
			Owner.filled_count(st, "group"), sim.bookkeeper_current_precision()])
		quit(0)
	else:
		for f in fails:
			print("FAIL ", f)
		quit(1)
