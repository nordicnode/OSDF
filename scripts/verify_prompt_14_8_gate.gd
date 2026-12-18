extends SceneTree
const IQ = preload("res://scripts/input_quantisation.gd")
func _init() -> void:
	var fails := 0
	# Burst: camera scrolls + 50 designations + orders + pause, issue order
	var q = IQ.new()
	for i in 20: q.enqueue({"type": "camera", "x": i, "y": 0, "z": 0})
	for i in 50: q.enqueue({"type": "designate_mine", "x": i, "y": 1, "z": 0, "tick": 7})
	q.enqueue({"type": "lever_pull", "x": 3, "y": 3, "z": 0, "tick": 7})
	q.enqueue({"type": "pause", "tick": 7})
	var batch: Array = q.drain_boundary()
	var cams := 0
	var desig: Array[int] = []
	for e in batch:
		if str(e["type"]) == "camera": cams += 1
		if str(e["type"]) == "designate_mine": desig.append(int(e["x"]))
	if cams != 1: fails += 1; print("camera coalesce ", cams)
	if desig.size() != 50: fails += 1
	for i in 50:
		if desig[i] != i: fails += 1; print("order ", i)
	if str(batch[batch.size() - 1]["type"]) != "pause": fails += 1
	# Bound: 10000 pending, 10001st refused visibly, macro suspends, pause/step accepted
	var q2 = IQ.new()
	for i in 10000:
		if q2.enqueue({"type": "designate_mine", "x": i, "y": 0, "z": 0}) != "accepted": fails += 1; break
	if q2.enqueue({"type": "designate_mine", "x": 1, "y": 0, "z": 0}) != "refused_visible": fails += 1; print("bound refuse")
	if not q2.queue_full_visible: fails += 1
	if q2.enqueue({"type": "designate_mine", "x": 1, "y": 0, "z": 0, "source": "macro"}) != "macro_suspended": fails += 1; print("macro suspend")
	if q2.enqueue({"type": "pause"}) != "accepted": fails += 1
	if q2.enqueue({"type": "step"}) != "accepted": fails += 1
	if q2.errorlog_rows.is_empty(): fails += 1
	var drained: Array = q2.drain_boundary()
	if drained.size() != 10002: fails += 1; print("drain size ", drained.size())
	for i in 10000:
		if int(drained[i]["x"]) != i: fails += 1; print("drain order ", i); break
	# Flood pause tick bound
	if IQ.pause_effect_tick(500) != 501: fails += 1
	# Macro caps 20/100/0 identical landing + burst hash manual vs macro
	for cap in [20, 100, 0]:
		if IQ.macro_landing_tick(42, cap, 2.0) != 42: fails += 1
	var manual: Array = []
	var macro: Array = []
	for i in 50:
		manual.append({"tick": 7, "type": "designate_mine", "x": i, "y": 1, "z": 0})
		macro.append({"tick": 7, "type": "designate_mine", "x": i, "y": 1, "z": 0, "source": "macro"})
	if IQ.burst_hash(manual) != IQ.burst_hash(macro): fails += 1; print("hash twin")
	# Fate table shape + lethal rows + flush
	if IQ.FATE_TABLE.size() != 9: fails += 1
	for row in IQ.FATE_TABLE:
		if IQ.FATE_TABLE[row].size() != 5: fails += 1
		for cell in IQ.FATE_TABLE[row]:
			if str(cell) not in ["executed", "dropped", "retained"]: fails += 1
	if IQ.fate("lethal_dig_magma_flood", "box_opening") != "retained": fails += 1
	if IQ.fate("military_order", "save_load") != "retained": fails += 1
	if IQ.fate("designation", "mode_end") != "dropped": fails += 1
	if IQ.FLUSH_RULE != "no flush exists": fails += 1
	# Recenter key exactly once
	var q3 = IQ.new()
	q3.note_recenter()
	if q3.deliver_key_after_recenter() != 1: fails += 1
	# Negative census
	var src := FileAccess.get_file_as_string("res://scripts/input_quantisation.gd")
	for bad in ["mouse_first_input", "toolbar"]:
		if bad in src: fails += 1; print("census ", bad)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-14.8-input-queue-bound", "VRF-14.8-camera-coalescing-limit", "VRF-14.8-input-flood", "VRF-14.8-queued-order-fate", "VRF-14.8-macro-interruption", "VRF-14.8-flush-recovery", "VRF-14.8-drag-atomicity"]:
		if reg.count("ID: " + id) != 1: fails += 1; print("reg ", id)
	print("14.8 gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
