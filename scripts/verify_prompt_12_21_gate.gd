extends SceneTree
func _init() -> void:
	var fails := 0
	var DP = load("res://scripts/discharge_protocols.gd")
	if DP.PROTOCOL.size() != 6: fails += 1
	var ids := ["VRF-2.2-diagonal-multiplier","VRF-12.18-retention-cap","VRF-12.18-food-warning-threshold","VRF-13.5-retention-list-cap","VRF-13.5-retention-detail-horizon","VRF-13.5-retention-inactivity-window"]
	for i in 6:
		var r: Dictionary = DP.PROTOCOL[i]
		if r["vrf_id"] != ids[i]: fails += 1
		for c in DP.COLUMNS:
			if not r.has(c) or str(r[c]).is_empty(): fails += 1
		if not str(r["interim"]).contains("non-classic"): fails += 1
	# staging floors in text
	if not str(DP.PROTOCOL[1]["staging"]).contains("150"): fails += 1
	if not str(DP.PROTOCOL[3]["staging"]).contains("250"): fails += 1
	for f in ["19","20","39","40"]:
		if not str(DP.PROTOCOL[2]["staging"]).contains(f): fails += 1
	# cascade timers four, ownerless zero
	if DP.CASCADE_TIMERS.size() != 4: fails += 1
	for t in DP.CASCADE_TIMERS:
		if str(t["owner"]).is_empty() or str(t["interim"]).is_empty() or str(t["deadline"]).is_empty(): fails += 1
	# diagonal corner: sealed, one-wall, open
	if DP.diagonal_lawful(false, false): fails += 1
	if DP.diagonal_lawful(true, false): fails += 1
	if not DP.diagonal_lawful(true, true): fails += 1
	if DP.diagonal_lawful(true, true, false): fails += 1
	if not DP.diagonal_z_lawful(true, true) or DP.diagonal_z_lawful(true, false): fails += 1
	if DP.diagonal_cost(5) != 5 or DP.diagonal_cost(25) != 25: fails += 1
	# forbidden discharge
	for k in ["wiki","paraphrase","memory","v50","arithmetic"]:
		if DP.verdict(true, k) != "still-open": fails += 1
	if DP.verdict(true, "genuine-0.47.05-capture") != "replicate": fails += 1
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ids + ["VRF-12.21-diagonal-corner","VRF-12.21-cascade-citizen-missing-week","VRF-12.21-cascade-mood-failure-window","VRF-12.21-cascade-food-warning-rearm","VRF-12.21-cascade-cancellation-retry-backoff"]:
		if reg.count("ID: " + id + "\n") != 1: fails += 1; print("reg count ", id, " ", reg.count("ID: " + id + "\n"))
	print("PROMPT_12_21_GATE %s fails=%d rows=6 cascade=4 open=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails, DP.open_ids().size()])
	quit(1 if fails else 0)
