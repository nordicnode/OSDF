extends SceneTree
## Prompt 14.44 gate PASS PARTIAL VERIFY-213-01-F18-14-44-identity
const Owner = preload("res://scripts/substream_identity.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["per_entity_stream_evidenced", "heir_fate_evidenced", "fork_correlation_evidenced", "resurrection_source_evidenced", "cull_renumber_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["one_current_buffer_evidenced", "buffer_stack_10_evidenced", "overflow_clamp_9_evidenced", "overload_errorlog_evidenced", "basic_random_lcg_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for t in Owner.TRANSITIONS:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(t, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + t + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["identity_census", "identity_tuple", "heir_rule", "continuity", "stale_reference", "correlation_guarantee", "hazard_labelling", "feedback_surface", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + t + " " + f + " " + fld)
	if n != 63 or reachable != 52 or Owner.census()["rows"] != 63 or Owner.census()["impossible"] != 11: fails.append("census")
	# Classic topology bound pinned.
	if Owner.BUFFER_NUM != 10 or Owner.MAX_BUFFER_INDEX != 9: fails.append("buffer stack pinned")
	if Owner.classic_buffer_index(0) != 0 or Owner.classic_buffer_index(9) != 9 or Owner.classic_buffer_index(25) != 9: fails.append("overflow clamp 9 pinned")
	if Owner.classic_overload(9) or not Owner.classic_overload(10): fails.append("overload threshold pinned")
	if Owner.classic_buffer_index(-1) != -1: fails.append("negative depth refused")
	if Owner.BASIC_MOD != 1073741824: fails.append("basic_random mod pinned")
	# Merge: lowest id inherits, rest retire, one live stream.
	var m: Dictionary = Owner.merge_heir([7, 3, 5])
	if m["heir_id"] != 3 or m["retired_ids"] != [5, 7] or m["live_streams_after"] != 1: fails.append("merge heir interim")
	if Owner.merge_heir([])["ok"] or Owner.merge_heir([-1])["ok"]: fails.append("merge unknown refused")
	# Split: heirs decorrelated, predecessor retired.
	var s: Dictionary = Owner.split_heirs(3, [10, 11], 0)
	if s["heir_keys"][0] == s["heir_keys"][1] or not s["predecessor_retired"]: fails.append("split decorrelated interim")
	if s["heir_keys"].has(Owner.stream_key(3, 0, 0, 0)): fails.append("split heir not predecessor interim")
	if Owner.split_heirs(3, [10, 10], 0)["ok"]: fails.append("duplicate heir refused")
	# Fork: salt decorrelates, zero salt refused.
	if Owner.fork_key(3, 0, 1) == Owner.fork_key(3, 0, 2): fails.append("fork decorrelated interim")
	if Owner.fork_key(3, 0, 0) != "": fails.append("unsalted fork refused")
	# Resurrection: epoch+1, never corpse key.
	if Owner.resurrection_key(3, 0, 0) == Owner.stream_key(3, 0, 0, 0): fails.append("resurrection rederived interim")
	if Owner.resurrection_key(3, 0, -1) != "": fails.append("negative epoch refused")
	# Cull: survivors unrenumbered.
	var c: Dictionary = Owner.cull_survivor_keys([4, 9], 0)
	if c["renumbered"] or c["survivor_keys"][0] != Owner.stream_key(4, 0, 0, 0): fails.append("cull survivors interim")
	if Owner.stream_key(-1, 0, 0, 0) != "": fails.append("negative id refused")
	# Reachability shape.
	if Owner.row("copy_save_fork", "heir_rule")["reachable"]: fails.append("copy heir impossible")
	if not Owner.row("merge", "heir_rule")["reachable"]: fails.append("merge heir reachable")
	if Owner.row("transformation", "correlation_guarantee")["reachable"]: fails.append("transform correlation impossible")
	if not Owner.row("split", "correlation_guarantee")["reachable"]: fails.append("split correlation reachable")
	if Owner.row("resurrection", "stale_reference")["reachable"]: fails.append("resurrection stale impossible")
	if not Owner.row("cull_promote", "stale_reference")["reachable"]: fails.append("cull stale reachable")
	if Owner.row("teleport", "identity_census")["ok"]: fails.append("unknown transition refused")
	if Owner.row("merge", "queue_order")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean identity")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_44_gate PASS PARTIAL census rows 63 reachable 52 VERIFY-213-01-F18-14-44-identity"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
