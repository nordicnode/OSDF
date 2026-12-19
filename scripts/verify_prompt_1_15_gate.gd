extends SceneTree

## Prompt 1.15 gate: core topology record. PARTIAL
## naming VERIFY-51.15-1-15-topology, template 70.46.

const Owner := preload("res://scripts/core_topology_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _reg():
	var reg = Owner.new()
	for n in ["a", "b", "c", "d", "iso"]:
		reg.register_node(n, "entities", true)
	reg.register_node("mystery", "entities", false)
	return reg


func _graph(reg, gid: String, relations: Dictionary,
		persists: Array = ["save", "load", "transfer"]):
	return reg.define_graph(gid, "entities", relations,
		"dwarf_on_foot", ["fortress"], persists)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 336, "census 6x7x8=336 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s/%s" % [r["surface"],
			r["topology_form"], r["variant"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof", "component_definition",
				"adjacency_edges", "reachability_predicate",
				"enclosure_test", "barrier_portal_states",
				"split_merge_events", "disconnected_handling",
				"crossing_persistence", "unknown_unmapped",
				"distinction", "verify_row",
				"template_owner", "label"]:
			check(String(r[f]) != "", "blank %s %s" % [key, f])
	check(impossible == 16, "impossible printed %d" % impossible)

	# Undisturbed connected negative control, every surface.
	for surface in Owner.SURFACES:
		var reg = Owner.new()
		reg.register_node("x", surface, true)
		reg.register_node("y", surface, true)
		check(reg.define_graph("g", surface,
			{"spatial": {"directed": false, "symmetric": true,
				"transitive": true}},
			"dwarf_on_foot", ["fortress"], ["save"])["ok"],
			"graph defined " + surface)
		check(reg.add_edge("g", "x", "y", "spatial", "open")["ok"],
			"edge added " + surface)
		check(reg.reachable("g", "x", "y")["reachable"],
			"connected reachable " + surface)
		check(reg.reachable("g", "y", "x")["reachable"],
			"symmetric reachable back " + surface)
		check(reg.component_of("g", "x")["state"] == "connected",
			"connected state " + surface)

	# Definition refusals.
	var reg = _reg()
	check(not reg.define_graph("bad1", "entities", {},
		"m", ["o"], [])["ok"], "no relations refused")
	check(not reg.define_graph("bad2", "entities",
		{"spatial": {"directed": true, "symmetric": true,
			"transitive": true}}, "m", ["o"], [])["ok"],
		"directed and symmetric refused")
	check(not reg.define_graph("bad3", "entities",
		{"spatial": {"directed": false, "symmetric": true}},
		"m", ["o"], [])["ok"], "unrowed transitivity refused")
	check(not reg.define_graph("bad4", "entities",
		{"telepathy": {"directed": false, "symmetric": true,
			"transitive": true}}, "m", ["o"], [])["ok"],
		"unrowed relation kind refused")
	check(not reg.define_graph("bad5", "entities",
		{"spatial": {"directed": false, "symmetric": true,
			"transitive": true}}, "", ["o"], [])["ok"],
		"no mover refused")

	# Directed containment: component joins, reachability
	# does not reverse; transitive closure rowed.
	_graph(reg, "dir", {"containment": {"directed": true,
		"symmetric": false, "transitive": true}})
	reg.add_edge("dir", "a", "b", "containment", "open")
	reg.add_edge("dir", "b", "c", "containment", "open")
	check(reg.reachable("dir", "a", "c")["reachable"],
		"directed transitive reaches")
	check(not reg.reachable("dir", "c", "a")["reachable"],
		"directed never assumed symmetric")
	check(reg.component_of("dir", "c")["members"].size() == 3,
		"weak component joins directed chain")
	check(not reg.add_edge("dir", "a", "b", "spatial",
		"open")["ok"], "unrowed kind edge refused")
	check(not reg.add_edge("dir", "a", "mystery",
		"containment", "open")["ok"],
		"unknown never silently connected")
	check(reg.component_of("dir", "mystery")["state"]
		== "unknown", "unknown component explicit")
	check(not reg.reachable("dir", "a", "mystery")["reachable"],
		"unknown never reachable")
	check(reg.component_of("dir", "iso")["state"]
		== "isolated_singleton", "isolated singleton distinct")
	check(reg.component_of("dir", "d")["state"]
		== "isolated_singleton", "disconnected node singleton")

	# Non-transitive reference: direct only.
	_graph(reg, "ref", {"reference": {"directed": true,
		"symmetric": false, "transitive": false}})
	reg.add_edge("ref", "a", "b", "reference", "open")
	reg.add_edge("ref", "b", "c", "reference", "open")
	check(reg.reachable("ref", "a", "b")["reachable"],
		"non-transitive direct reaches")
	check(not reg.reachable("ref", "a", "c")["reachable"],
		"transitivity never assumed without a row")

	# Barrier/portal states distinct in effect.
	_graph(reg, "bar", {"spatial": {"directed": false,
		"symmetric": true, "transitive": true}})
	reg.add_edge("bar", "a", "b", "spatial", "barrier_closed")
	check(not reg.reachable("bar", "a", "b")["reachable"],
		"barrier-closed blocks")
	check(reg.component_of("bar", "a")["state"] == "connected",
		"barrier-closed still one component")
	reg.set_barrier_state("bar", "a", "b", "spatial",
		"portal_open")
	check(reg.reachable("bar", "a", "b")["reachable"],
		"portal-open passes")
	reg.set_barrier_state("bar", "a", "b", "spatial",
		"enclosed_no_portal")
	check(not reg.reachable("bar", "a", "b")["reachable"],
		"enclosed-no-portal blocks, distinct from portal-open")
	check(not reg.set_barrier_state("bar", "a", "b",
		"spatial", "ajar")["ok"], "unrowed barrier state refused")

	# Enclosure interior/exterior, unknown explicit.
	check(reg.define_enclosure("vault", ["a", "b"],
		"enclosed_no_portal")["ok"], "enclosure defined")
	check(reg.classify_enclosure("vault", "a")["classification"]
		== "interior", "interior classified")
	check(reg.classify_enclosure("vault", "c")["classification"]
		== "exterior", "exterior never counted interior")
	check(reg.classify_enclosure("vault", "mystery")["classification"]
		== "unknown", "unknown enclosure explicit")
	check(reg.classify_enclosure("vault", "a")["barrier_state"]
		== "enclosed_no_portal", "enclosure state kept distinct")

	# Split/merge events fire exactly on count change.
	var reg2 = _reg()
	_graph(reg2, "ev", {"spatial": {"directed": false,
		"symmetric": true, "transitive": true}})
	var m1 = reg2.add_edge("ev", "a", "b", "spatial", "open")
	check(m1["merged"], "merge on joining components")
	var m2 = reg2.add_edge("ev", "b", "a", "spatial", "open")
	check(not m2["merged"], "no merge inside one component")
	reg2.add_edge("ev", "c", "d", "spatial", "open")
	reg2.add_edge("ev", "b", "c", "spatial", "open")
	var merges := 0
	for e in reg2.events():
		if e["event"] == "merge_event":
			merges += 1
			check(e["observers"].has("fortress"),
				"merge observers named")
	check(merges == 3, "three merges fired got %d" % merges)
	var s1 = reg2.remove_edge("ev", "b", "c", "spatial")
	check(s1["split"], "split on severing bridge edge")
	var splits := 0
	for e in reg2.events():
		if e["event"] == "split_event":
			splits += 1
	check(splits == 1, "one split fired got %d" % splits)
	check(not reg2.reachable("ev", "a", "d")["reachable"],
		"split halves disconnected")
	check(not reg2.remove_edge("ev", "a", "d",
		"spatial")["ok"], "removing absent edge refused")

	# Crossing persistence rowed versus invalidation.
	var kept = reg2.cross_point("ev", "transfer")
	check(kept["persisted"], "rowed transfer persists")
	check(reg2.reachable("ev", "a", "b")["reachable"],
		"persisted edges intact")
	var dropped = reg2.cross_point("ev", "mode_transfer")
	check(not dropped["persisted"]
		and dropped["invalidation_point"] == "mode_transfer",
		"unrowed crossing prints invalidation point")
	check(not reg2.reachable("ev", "a", "b")["reachable"],
		"disconnected never silently reconnected")

	# Save/load roundtrip and forged refusal.
	var reg3 = _reg()
	_graph(reg3, "sv", {"spatial": {"directed": false,
		"symmetric": true, "transitive": true},
		"dependency": {"directed": true, "symmetric": false,
			"transitive": true}})
	reg3.add_edge("sv", "a", "b", "spatial", "portal_open")
	reg3.add_edge("sv", "b", "c", "dependency", "open")
	reg3.define_enclosure("vault", ["a"],
		"enclosed_no_portal")
	var data = reg3.serialize()
	var reg4 = Owner.new()
	check(reg4.deserialize(data)["ok"], "roundtrip loads")
	check(reg4.reachable("sv", "a", "b")["reachable"],
		"roundtrip portal-open kept")
	check(reg4.reachable("sv", "b", "c")["reachable"]
		and not reg4.reachable("sv", "c", "b")["reachable"],
		"roundtrip direction kept")
	check(reg4.component_of("sv", "mystery")["state"]
		== "unknown", "roundtrip unknown kept unknown")
	var bad1 = reg3.serialize()
	bad1["graphs"]["sv"]["edges"].append({"from": "a",
		"to": "mystery", "kind": "spatial",
		"barrier_state": "open"})
	check(not Owner.new().deserialize(bad1)["ok"],
		"unknown reconnected in save refused")
	var bad2 = reg3.serialize()
	bad2["graphs"]["sv"]["edges"][0]["barrier_state"] = ""
	check(not Owner.new().deserialize(bad2)["ok"],
		"dropped barrier state refused")
	var bad3 = reg3.serialize()
	bad3["nodes"].erase("b")
	check(not Owner.new().deserialize(bad3)["ok"],
		"truncated node set refused")
	var bad4 = reg3.serialize()
	bad4["graphs"]["sv"]["relations"]["spatial"]["directed"] = true
	check(not Owner.new().deserialize(bad4)["ok"],
		"directed-and-symmetric forged refused")
	var bad5 = reg3.serialize()
	bad5.erase("events")
	check(not Owner.new().deserialize(bad5)["ok"],
		"truncated record refused")

	if fails == 0:
		print("PASS PARTIAL verify_prompt_1_15_gate census=336 impossible=16")
	else:
		print("FAIL verify_prompt_1_15_gate fails=", fails)
	quit(1 if fails > 0 else 0)
