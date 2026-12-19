extends SceneTree
## Prompt 2.45 gate: tile ordering forms.
## Self-test plus staged in-memory unordered/
## ordered/ascending/descending/tied/reordered/
## stable/unstable/no-order legs, PARTIAL naming
## VERIFY-73-01-F16-2-45-ordering and Prompt
## 70.68. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_ordering_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func def(s: Dictionary, pid: String,
		surface: String, kind: String,
		direction: String, tie_break: String,
		insertion: String) -> Dictionary:
	return Owner.define(s, pid, surface, kind,
		direction, "tile subject",
		"individual_tile", "coordinate",
		"numeric_key", tie_break, insertion,
		"key_changed")
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 180, "180 rows")
	check(int(v["impossible"]) == 30,
		"30 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Every surface: unordered, then ascending.
	for surface in Owner.SURFACES:
		var pid: String = "surf_" + surface
		check(def(s, pid, surface, "total",
			"ascending", "stable_arrival",
			"sorted_position")["ok"],
			"define " + surface)
		check(s["orderings"][pid]["variant"]
			== "unordered",
			"unordered " + surface)
		Owner.add_element(s, pid, "t2", 2)
		Owner.add_element(s, pid, "t1", 1)
		Owner.add_element(s, pid, "t3", 3)
		var r = Owner.order(s, pid,
			"coordinate", "ascending")
		check(r["ok"]
			and r["outcome"] == "ascending"
			and r["sequence"]
				== ["t1", "t2", "t3"],
			"ascending " + surface)
	# Hazards: unrowed key, invented descending.
	check(not Owner.order(s,
		"surf_tile_draw_update_rows",
		"tile_type", "ascending")["ok"],
		"unrowed key refused")
	check(not Owner.order(s,
		"surf_tile_draw_update_rows",
		"coordinate", "descending")["ok"],
		"descending invented refused")
	# Descending only where rowed.
	def(s, "desc1", "z_level_viewport_sequences",
		"total", "descending", "stable_arrival",
		"sorted_position")
	Owner.add_element(s, "desc1", "z1", 1)
	Owner.add_element(s, "desc1", "z3", 3)
	var rd = Owner.order(s, "desc1",
		"coordinate", "descending")
	check(rd["ok"] and rd["outcome"] == "descending"
		and rd["sequence"] == ["z3", "z1"],
		"descending exact")
	# Partial kind presents ordered, distinct asc.
	def(s, "part1", "fluid_growth_updates",
		"partial", "ascending", "stable_arrival",
		"sorted_position")
	Owner.add_element(s, "part1", "f2", 2)
	Owner.add_element(s, "part1", "f1", 1)
	check(Owner.order(s, "part1", "coordinate",
		"ascending")["outcome"] == "ordered",
		"partial ordered exact")
	check(not Owner.present_as(s, "part1",
		"ascending")["ok"],
		"ordered as ascending refused")
	# Hazard 1: tied never unordered, held tied.
	def(s, "tie1",
		"designation_stockpile_overlays",
		"total", "ascending", "held_tied",
		"sorted_position")
	Owner.add_element(s, "tie1", "a", 5)
	Owner.add_element(s, "tie1", "b", 5)
	Owner.add_element(s, "tie1", "c", 9)
	var rt = Owner.order(s, "tie1",
		"coordinate", "ascending")
	check(rt["ok"] and rt["outcome"] == "tied"
		and rt["tied"].size() == 2,
		"tied exact")
	check(not Owner.present_as(s, "tie1",
		"unordered")["ok"],
		"tied as unordered refused")
	check(not Owner.resolve_tie(s, "tie1",
		"subject_id")["ok"],
		"tie broken unrowed refused")
	check(Owner.resolve_tie(s, "tie1",
		"held_tied")["outcome"] == "tied",
		"held tied exact")
	# Tie-break by subject id where rowed.
	def(s, "tie2", "tile_draw_update_rows",
		"total", "ascending", "subject_id",
		"after_equals")
	Owner.add_element(s, "tie2", "b", 5)
	Owner.add_element(s, "tie2", "a", 5)
	var rt2 = Owner.order(s, "tie2",
		"coordinate", "ascending")
	check(rt2["sequence"] == ["a", "b"],
		"subject-id tie-break exact")
	# Hazard 2: insertion contrary to rowed position.
	check(not Owner.insert(s, "tie2", "c", 5,
		"front")["ok"],
		"insertion at wrong end refused")
	var ri = Owner.insert(s, "tie2", "c", 1,
		"after_equals")
	check(ri["ok"] and ri["position"] == 0
		and ri["sequence"] == ["c", "a", "b"],
		"insertion sorted exact")
	# Reorder past rowed trigger only; reordered
	# distinct stable.
	check(not Owner.reorder(s, "tie2",
		"whenever", {"c": 9})["ok"],
		"unrowed reorder trigger refused")
	var rr = Owner.reorder(s, "tie2",
		"key_changed", {"c": 9})
	check(rr["ok"] and rr["outcome"] == "reordered"
		and rr["sequence"] == ["a", "b", "c"],
		"reordered exact")
	check(not Owner.present_as(s, "tie2",
		"stable")["ok"],
		"reordered as stable refused")
	# Stable kind: equal order preserved, stable.
	def(s, "stab1", "look_cursor_traversal",
		"stable", "ascending", "stable_arrival",
		"sorted_position")
	Owner.add_element(s, "stab1", "x", 1)
	Owner.add_element(s, "stab1", "y", 1)
	Owner.add_element(s, "stab1", "z", 0)
	Owner.order(s, "stab1", "coordinate",
		"ascending")
	var rs = Owner.reorder(s, "stab1",
		"key_changed", {"z": 2})
	check(rs["ok"] and rs["outcome"] == "stable"
		and rs["sequence"] == ["x", "y", "z"],
		"stable exact")
	# Unstable kind distinct stable.
	def(s, "unst1", "fluid_growth_updates",
		"unstable", "ascending", "subject_id",
		"sorted_position")
	Owner.add_element(s, "unst1", "m", 1)
	Owner.add_element(s, "unst1", "n", 2)
	Owner.order(s, "unst1", "coordinate",
		"ascending")
	var ru = Owner.reorder(s, "unst1",
		"key_changed", {"m": 3})
	check(ru["ok"] and ru["outcome"] == "unstable"
		and ru["sequence"] == ["n", "m"],
		"unstable exact")
	check(not Owner.present_as(s, "unst1",
		"stable")["ok"],
		"unstable as stable refused")
	# No-order explicit, distinct unordered.
	check(Owner.define_no_order(s, "none1",
		"tile_draw_update_rows")["ok"],
		"no-order define")
	check(not Owner.add_element(s, "none1",
		"x", 1)["ok"], "no-order element refused")
	check(not Owner.present_as(s, "none1",
		"unordered")["ok"],
		"no-order as unordered refused")
	# Definition refusals.
	check(not def(s, "bad1", "nowhere", "total",
		"ascending", "stable_arrival",
		"sorted_position")["ok"],
		"unrowed surface refused")
	check(not def(s, "bad2",
		"tile_draw_update_rows", "blended",
		"ascending", "stable_arrival",
		"sorted_position")["ok"],
		"unrowed kind refused")
	check(not Owner.define(s, "bad3",
		"tile_draw_update_rows", "total",
		"ascending", "tile subject",
		"individual_tile", "invented_key",
		"numeric_key", "stable_arrival",
		"sorted_position", "key_changed")["ok"],
		"unrowed key define refused")
	# Roundtrip verbatim.
	var loaded = Owner.load_state(
		Owner.save_state(s))
	check(loaded["ok"]
		and loaded["state"]["orderings"]["tie1"]
			["variant"] == "tied"
		and loaded["state"]["orderings"]["stab1"]
			["variant"] == "stable",
		"roundtrip preserving variants")
	# Forged saves refused.
	var forged = Owner.save_state(s)
	forged["orderings"]["none1"]["elements"] = \
		{"x": 1}
	check(not Owner.load_state(forged)["ok"],
		"forged no-order carrying refused")
	forged = Owner.save_state(s)
	forged["orderings"]["tie1"]["tied"] = []
	check(not Owner.load_state(forged)["ok"],
		"forged tied dropped refused")
	forged = Owner.save_state(s)
	forged["orderings"]["tie2"]["variant"] = \
		"stable"
	check(not Owner.load_state(forged)["ok"],
		"forged reordered as stable refused")
	forged = Owner.save_state(s)
	forged["orderings"]["desc1"]["sequence"] = \
		["z1", "z3"]
	check(not Owner.load_state(forged)["ok"],
		"forged descending refused")
	forged = Owner.save_state(s)
	forged["orderings"]["part1"]["sequence"] = \
		["f1"]
	check(not Owner.load_state(forged)["ok"],
		"forged dropped element refused")
	# Register row exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(
		"ID: VERIFY-73-01-F16-2-45-ordering")
		== 1, "register row exactly once")
	if fails == 0:
		print("verify_prompt_2_45_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_45_gate FAIL ",
			fails)
	quit(1 if fails > 0 else 0)
