extends SceneTree
## Prompt 15.29 gate PARTIAL: look-panel topology
## forms census 3 surfaces x 7 topology forms x 3
## boundaries = 45 rowed + 18 impossible, full
## 70.46 tuple per row; containment graph
## components, directed containment with
## transitivity only through open portals,
## enclosure/interior/exterior test, barrier and
## portal states, split/merge events, disconnected
## handling, persistence exact.
## VERIFY-51.21-15-29-topology.
func _node(id: String, kind: String,
		extra: Dictionary = {}) -> Dictionary:
	var n := {"id": id, "kind": kind}
	for k in extra:
		n[k] = extra[k]
	return n
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_topology_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append("validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			for b in L.BOUNDARIES:
				var v = L.resolve(s, f, b)["verdict"]
				if v == "rowed":
					rowed += 1
				elif v == "impossible":
					impossible += 1
	lines.append("surfaces=%d forms=%d boundaries=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), L.BOUNDARIES.size(), rowed, impossible])
	if rowed != 45 or impossible != 18:
		fails += 1; lines.append("census")
	var connected = L.build_components([
		_node("floor", "floor"),
		_node("u1", "creature", {"parent": "floor"}),
		_node("mug", "item", {"parent": "u1"}),
		_node("bin", "container", {"parent": "floor"}),
		_node("gem", "item", {"parent": "bin",
			"enclosure": "interior",
			"portal": "open"})])
	if connected["component_count"] != 1 \
			or connected["components"][0]["kind"] \
			!= "connected":
		fails += 1; lines.append("connected")
	var solo = L.build_components([_node("mug", "item")])
	if solo["components"][0]["kind"] \
			!= "isolated_singleton":
		fails += 1; lines.append("isolated singleton")
	var closed = L.build_components([
		_node("floor", "floor"),
		_node("bin", "container", {"parent": "floor"}),
		_node("gem", "item", {"parent": "bin",
			"enclosure": "interior",
			"portal": "closed"})])
	if closed["component_count"] != 2 \
			or closed["entries"][-1]["classification"] \
			!= "barrier_closed" \
			or closed["entries"][-1]["inspectable"]:
		fails += 1; lines.append("barrier closed")
	var sealed = L.build_components([
		_node("floor", "floor"),
		_node("vault", "building", {"parent": "floor"}),
		_node("gold", "item", {"parent": "vault",
			"enclosure": "interior",
			"portal": "none"})])
	for en in sealed["entries"]:
		if en["id"] == "gold":
			fails += 1; lines.append("sealed listed")
	var walled = L.build_components([
		_node("floor", "floor"),
		_node("u1", "creature", {"parent": "floor"}),
		_node("corpse", "creature",
			{"behind_wall": true})])
	if walled["component_count"] != 2 \
			or walled["entries"][-1]["classification"] \
			!= "disconnected" \
			or walled["entries"][-1]["inspectable"]:
		fails += 1; lines.append("disconnected")
	if L.topology_event("open_lid")["verdict"] \
			!= "merge_event" \
			or L.topology_event("close_lid")["verdict"] \
			!= "split_event" \
			or L.topology_event("move_container")["split"]:
		fails += 1; lines.append("split merge")
	if L.topology_boundary("enclosed_no_portal",
			"transfer")["enclosed_made_inspectable"] \
			or L.topology_boundary("disconnected",
			"save_load")[
			"disconnected_merged_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load("res://scripts/look_panel_selection_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.28 neighbour")
	var B = load("res://scripts/look_panel_equivalence_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.27 neighbour")
	var C = load("res://scripts/look_panel_provenance_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.26 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-51.21-15-29-topology") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_29_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
