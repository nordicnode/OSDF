extends SceneTree
## Prompt 15.25 gate PARTIAL: look-panel failure
## forms census 4 surfaces x 8 failure forms x 3
## failure points = 81 rowed + 15 impossible, full
## 70.42 tuple per row; snapshot atomicity, stale
## marking, no phantom items, idempotent bounded
## refresh with rollback, corruption surfaced.
## VERIFY-47.21-15-25-failure.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_failure_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append("validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			for p in L.FAILURE_POINTS:
				var v = L.resolve(s, f, p)["verdict"]
				if v == "rowed":
					rowed += 1
				elif v == "impossible":
					impossible += 1
	lines.append("surfaces=%d forms=%d points=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), L.FAILURE_POINTS.size(), rowed, impossible])
	if rowed != 81 or impossible != 15:
		fails += 1; lines.append("census")
	var snap = L.snapshot_listing([
		{"id": "a", "qty": 3},
		{"id": "b", "qty": 1, "removed": true}], 7)
	if snap["current"] != ["a"] \
			or snap["removed_marked"] != ["b"] \
			or snap["phantom_current"] != 0:
		fails += 1; lines.append("snapshot phantom")
	if L.detect_stale(7, 8)["state"] != "stale" \
			or L.detect_stale(7, 7)["state"] != "current":
		fails += 1; lines.append("stale detection")
	var view := {"tile": "t1", "key": "t1@7",
		"state": "current", "current": ["a"]}
	var entries := [{"id": "a", "qty": 3},
		{"id": "c", "qty": 2}, {"id": "c", "qty": 2}]
	var once = L.apply_refresh(view, entries, 8, "none", 1)
	if once["current"] != ["a", "c"] \
			or once["duplicated"] != 0:
		fails += 1; lines.append("refresh dedupe")
	var failed = L.apply_refresh(view, entries, 8,
		"during", 1)
	if failed["verdict"] != "rolled_back" \
			or failed["partial_persisted"] \
			or failed["standing"]["current"] != ["a"]:
		fails += 1; lines.append("refresh rollback")
	if L.apply_refresh(view, entries, 8, "during",
			L.RETRY_BOUND + 1)["verdict"] \
			!= "refused_loop_detected":
		fails += 1; lines.append("retry bound")
	if L.inspect_entity("died")["state"] != "last_known" \
			or L.inspect_entity("corrupt")["invented_fields"] != 0:
		fails += 1; lines.append("inspection degraded")
	var corrupt = L.validate_contents([
		{"id": "x", "qty": 1, "tile": "t1"},
		{"id": "x", "qty": 1, "tile": "t2"}], 2)
	if corrupt["verdict"] != "corrupt" \
			or not corrupt["surfaced"] \
			or corrupt["silently_swallowed"]:
		fails += 1; lines.append("corruption surfaced")
	if L.stack_divergence(10, 0)["verdict"] != "consumed" \
			or L.stack_divergence(10, 0)["phantom_counted"] != 0:
		fails += 1; lines.append("stack consumed")
	var A = load("res://scripts/look_panel_aggregation_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.24 neighbour")
	var B = load("res://scripts/look_panel_boundary_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.23 neighbour")
	var C = load("res://scripts/look_panel_symmetry_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.22 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-47.21-15-25-failure") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_25_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
