extends SceneTree
const ET = preload("res://scripts/exempt_tiers.gd")
func _init() -> void:
	var fails := 0
	# 100 caged incl pregnant (birth tick 12345) + bleeding (death 777), sealed cavern
	var o = ET.new()
	for i in 100: o.add_entity(i, "restrained", "caged")
	o.schedule(0, 12345, "birth"); o.schedule(1, 777, "death"); o.schedule(2, 5000, "transformation")
	for i in range(100, 110): o.add_entity(i, "sealed", "sealed_cavern")
	o.schedule(100, 20000, "death") # dying dwarf sealed
	o.add_entity(200, "off_map", "army"); o.schedule(200, 30000, "death")
	o.add_entity(201, "dormant", "plant", "plant")
	o.add_entity(202, "settled", "fluid_at_rest", "fluid")
	# Cadence due rules
	if not ET.cadence_due("restrained", 10) or ET.cadence_due("restrained", 11): fails += 1
	if not ET.cadence_due("sealed", 50) or ET.cadence_due("sealed", 51): fails += 1
	if not ET.cadence_due("off_map", 100) or not ET.cadence_due("dormant", 150) or ET.cadence_due("dormant", 100): fails += 1
	if ET.cadence_due("settled", 0) or ET.cadence_due("settled", 100): fails += 1
	# Discovery table complete 4x3, sealed death missing_first
	for t in ET.DISCOVERY_TABLE:
		if ET.DISCOVERY_TABLE[t].size() != 3: fails += 1
		for c in ET.DISCOVERY_TABLE[t]: if str(c) not in ["announced_at_event", "at_discovery", "missing_first"]: fails += 1
	if ET.discovery("sealed", "death") != "missing_first": fails += 1
	if ET.ACTIVATION_ROWS.size() != 3: fails += 1
	if not ET.UNRETIRE_CITATION.contains("VRF-60.31-441.2-unretire"): fails += 1
	# Run year-ish 40320 ticks (counters/events; full year event ticks asserted by schedule)
	for tick in range(0, 40320): o.advance_tick(tick)
	var kinds: Array = []
	for f in o.fired: kinds.append("%d:%s:%d" % [int(f["id"]), str(f["kind"]), int(f["tick"])])
	for want in ["1:death:777", "2:transformation:5000", "0:birth:12345", "100:death:20000", "200:death:30000"]:
		if want not in kinds: fails += 1; print("missing event ", want, kinds)
	if o.fired.size() != 5: fails += 1; print("fired count ", o.fired.size())
	# Sealed death discovery missing_first, ghost start death
	for f in o.fired: if int(f["id"]) == 100 and str(f["discovery"]) != "missing_first": fails += 1
	if ET.GHOST_TIMER_START != "death": fails += 1
	# Counters: restrained checks only cadence ticks: 4032 ticks *100
	if int(o.check_counters.get("restrained", 0)) != 403200: fails += 1; print("restrained counter ", o.check_counters)
	if int(o.check_counters.get("settled", 0)) != 0: fails += 1
	# Settled wake on neighbour change tick
	if not o.wake_settled(202, 40320): fails += 1
	if str(o.entities[202]["tier"]) != "full": fails += 1
	# Save/load straddling release: identical tiers/events, no re-fire
	var snap: Dictionary = o.serialize()
	var o2 = ET.deserialize(snap)
	if o2.entities.size() != o.entities.size() or o2.fired.size() != 5: fails += 1
	if str(o2.entities[100]["tier"]) != "sealed": fails += 1
	# Release 100 caged + sealed: budget spread, no one-tick spike, twin order
	var ids: Array = []
	for i in 110: ids.append(i)
	o.queue_release(ids); o2.queue_release(ids)
	var ticks := 0
	while not o.reactivation_queue.is_empty() and ticks < 100:
		o.advance_tick(50000 + ticks); o2.advance_tick(50000 + ticks); ticks += 1
	if ticks < 5: fails += 1; print("release too fast ticks ", ticks) # 110/20=6
	if o.worst_tick_work > ET.REACTIVATION_BUDGET: fails += 1
	for i in 110: if str(o.entities[i]["tier"]) != "full" or str(o2.entities[i]["tier"]) != "full": fails += 1; break
	if o.fired.size() != 5 or o2.fired.size() != 5: fails += 1; print("double fire")
	# Register rows once each + negative census owner
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ET.OPEN_IDS:
		if reg.count("ID: " + id) != 1: fails += 1; print("register ", id, reg.count("ID: " + id))
	var src := FileAccess.get_file_as_string("res://scripts/exempt_tiers.gd")
	if src.contains("var performance_overlay"): fails += 1
	print("verify_prompt_14_9_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails, " fired=", o.fired.size(), " release_ticks=", ticks, " worst_work=", o.worst_tick_work, " open=", ET.OPEN_IDS.size())
	quit(1 if fails else 0)
