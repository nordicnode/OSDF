extends SceneTree
## Prompt 15.19 gate PARTIAL: inspected-target transitions
## census 5 transitions x 4 panel successors x 6 actions =
## 30 rowed + 90 impossible, death/transformation follow the
## named successor, removal/rotting/carried-away blank, freeze
## and panel-close impossible, stale actions never retargeted.
## VERIFY-41.21-15-19-lifecycle.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_target_transitions.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append("validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for t in L.TRANSITIONS:
		for s in L.SUCCESSORS:
			for a in L.ACTIONS:
				var v: String = L.resolve(t, s, a)["verdict"]
				if v == "rowed": rowed += 1
				elif v == "impossible": impossible += 1
	lines.append("transitions=%d successors=%d actions=%d rowed=%d impossible=%d" % [L.TRANSITIONS.size(), L.SUCCESSORS.size(), L.ACTIONS.size(), rowed, impossible])
	if rowed != 30 or impossible != 90:
		fails += 1; lines.append("census")
	var live := {"target_id": 7, "target_kind": "creature",
		"state": "live"}
	var d: Dictionary = L.apply_transition(live, "death", 8, "item", "panel")
	if d["panel"]["state"] != "corpse":
		fails += 1; lines.append("death not corpse")
	if L.act(d["panel"], "follow", 8)["verdict"] == "acted":
		fails += 1; lines.append("follow dead acted")
	var c: Dictionary = L.apply_transition(live, "carried_away", 7,
		"creature", "map")
	if L.act(c["panel"], "forbid", 7)["verdict"] == "acted":
		fails += 1; lines.append("stale reached carried item")
	var N = load("res://scripts/look_knowledge_ceiling.gd")
	if not N.validate().is_empty():
		fails += 1; lines.append("15.18 neighbour")
	var F = load("res://scripts/look_panel_freshness.gd")
	if not F.validate().is_empty():
		fails += 1; lines.append("15.17 neighbour")
	var I = load("res://scripts/look_selection_invalidation.gd")
	if not I.validate().is_empty():
		fails += 1; lines.append("15.10 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-41.21-15-19-lifecycle") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_19_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
