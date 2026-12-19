extends SceneTree
## Prompt 2.44 gate: tile partitioning forms.
## Self-test plus staged in-memory unpartitioned/
## partitioned/disjoint/overlapping/nested/remainder/
## merged/split/no-partition legs, PARTIAL naming
## VERIFY-72-01-F16-2-44-partitioning and Prompt
## 70.67. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_partitioning_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func def(s: Dictionary, pid: String,
		surface: String, kind: String,
		capacity: int) -> Dictionary:
	return Owner.define(s, pid, surface, kind,
		"tile subject", "tile", "tiles",
		"grid_block", "coordinate_block", "held",
		"merge_adjacent", "over_capacity",
		capacity)
func fill(s: Dictionary, pid: String,
		count: int) -> void:
	for i in range(count):
		Owner.add_element(s, pid, "t" + str(i))
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 225, "225 rows")
	check(int(v["impossible"]) == 45,
		"45 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Every surface: unpartitioned, then disjoint.
	for surface in Owner.SURFACES:
		var pid: String = "surf_" + surface
		check(def(s, pid, surface, "disjoint",
			2)["ok"], "define " + surface)
		check(s["partitions"][pid]["variant"]
			== "unpartitioned",
			"unpartitioned " + surface)
		fill(s, pid, 4)
		var r = Owner.partition(s, pid,
			"grid_block")
		check(r["ok"] and r["outcome"] == "disjoint"
			and int(r["segments"]) == 2,
			"disjoint " + surface)
	# Hazard 1: disjoint tile never in two segments.
	check(Owner.add_segment(s,
		"surf_designation_areas", "extra", "")["ok"],
		"extra segment rowed")
	check(not Owner.assign(s,
		"surf_designation_areas", "t0", "extra",
		"coordinate_block")["ok"],
		"disjoint double assignment refused")
	check(not Owner.assign(s,
		"surf_designation_areas", "t0", "extra",
		"segment_index")["ok"],
		"unrowed assignment rule refused")
	check(not Owner.partition(s,
		"surf_tile_grids", "z_slice")["ok"],
		"unrowed boundary rule refused")
	# Flat kind presents partitioned, distinct disjoint.
	def(s, "flat1", "tile_grids", "flat", 2)
	fill(s, "flat1", 2)
	check(Owner.partition(s, "flat1",
		"grid_block")["outcome"] == "partitioned",
		"flat partitioned exact")
	check(not Owner.present_as(s, "flat1",
		"disjoint")["ok"],
		"partitioned as disjoint refused")
	# Overlapping only where rowed.
	def(s, "over1", "designation_areas",
		"overlapping", 2)
	fill(s, "over1", 4)
	Owner.partition(s, "over1", "grid_block")
	Owner.add_segment(s, "over1", "overlap", "")
	var ro = Owner.assign(s, "over1", "t0",
		"overlap", "coordinate_block")
	check(ro["ok"] and ro["assignments"].size() == 2,
		"overlapping assignment exact")
	# Nested: child assignment needs parent assignment.
	def(s, "nest1", "terrain_segments",
		"nested", 2)
	fill(s, "nest1", 4)
	Owner.partition(s, "nest1", "grid_block")
	Owner.add_segment(s, "nest1", "child",
		"seg_0")
	check(Owner.assign(s, "nest1", "t0", "child",
		"coordinate_block")["ok"],
		"nested child assignment exact")
	Owner.add_segment(s, "nest1", "orphan_child",
		"seg_1")
	check(not Owner.assign(s, "nest1", "t0",
		"orphan_child", "coordinate_block")["ok"],
		"nested without parent refused")
	# Hazard 2: edge remainder retained, never dropped
	# or presented no-partition/unpartitioned.
	def(s, "rem1", "map_block_divisions",
		"disjoint", 2)
	fill(s, "rem1", 5)
	var rp = Owner.partition(s, "rem1",
		"grid_block")
	check(rp["pending_remainder"] == ["t4"],
		"edge remainder pending exact")
	check(not Owner.remainder(s, "rem1",
		"released")["ok"],
		"unrowed remainder handling refused")
	var rr = Owner.remainder(s, "rem1", "held")
	check(rr["ok"] and rr["outcome"] == "remainder"
		and rr["remainder_elements"] == ["t4"]
		and s["partitions"]["rem1"]["elements"]
			.has("t4"),
		"remainder held and retained exact")
	check(not Owner.present_as(s, "rem1",
		"unpartitioned")["ok"],
		"remainder as unpartitioned refused")
	check(not Owner.present_as(s, "rem1",
		"no_partition")["ok"],
		"remainder as no-partition refused")
	# Merge then split, strictly distinct.
	def(s, "ms1", "z_level_slices", "disjoint", 2)
	fill(s, "ms1", 4)
	Owner.partition(s, "ms1", "grid_block")
	check(not Owner.merge(s, "ms1", "seg_0",
		"seg_1", "merge_anything")["ok"],
		"unrowed merge rule refused")
	var rm = Owner.merge(s, "ms1", "seg_0",
		"seg_1", "merge_adjacent")
	check(rm["ok"] and rm["outcome"] == "merged"
		and rm["elements"].size() == 4,
		"merged union exact")
	check(not Owner.present_as(s, "ms1",
		"split")["ok"],
		"merged as split refused")
	check(not Owner.split(s, "ms1",
		"merged_seg_0_seg_1", "whenever",
		"half_b")["ok"],
		"unrowed split trigger refused")
	var rs = Owner.split(s, "ms1",
		"merged_seg_0_seg_1", "over_capacity",
		"half_b")
	check(rs["ok"] and rs["outcome"] == "split"
		and rs["moved"].size() == 2,
		"split exact")
	check(not Owner.present_as(s, "ms1",
		"merged")["ok"],
		"split as merged refused")
	# No-partition explicit, distinct unpartitioned.
	check(Owner.define_no_partition(s, "none1",
		"tile_grids")["ok"], "no-partition define")
	check(not Owner.add_element(s, "none1",
		"x")["ok"], "no-partition element refused")
	check(not Owner.present_as(s, "none1",
		"unpartitioned")["ok"],
		"no-partition as unpartitioned refused")
	# Definition refusals.
	check(not def(s, "bad1", "nowhere",
		"disjoint", 2)["ok"],
		"unrowed surface refused")
	check(not def(s, "bad2", "tile_grids",
		"blended", 2)["ok"],
		"unrowed kind refused")
	check(not def(s, "bad3", "tile_grids",
		"disjoint", 0)["ok"],
		"invented capacity refused")
	# Roundtrip verbatim.
	var loaded = Owner.load_state(
		Owner.save_state(s))
	check(loaded["ok"]
		and loaded["state"]["partitions"]["rem1"]
			["variant"] == "remainder"
		and loaded["state"]["partitions"]["ms1"]
			["variant"] == "split",
		"roundtrip preserving variants")
	# Forged saves refused.
	var forged = Owner.save_state(s)
	forged["partitions"]["none1"]["elements"] = \
		{"x": true}
	check(not Owner.load_state(forged)["ok"],
		"forged no-partition carrying refused")
	forged = Owner.save_state(s)
	forged["partitions"]["rem1"][
		"remainder_elements"] = []
	check(not Owner.load_state(forged)["ok"],
		"forged remainder dropped refused")
	forged = Owner.save_state(s)
	forged["partitions"]["surf_tile_grids"][
		"assignments"]["t0"] = ["seg_0", "seg_1"]
	check(not Owner.load_state(forged)["ok"],
		"forged disjoint two segments refused")
	forged = Owner.save_state(s)
	forged["partitions"]["flat1"]["variant"] = \
		"unpartitioned"
	check(not Owner.load_state(forged)["ok"],
		"forged unpartitioned segments refused")
	# Register row exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(
		"ID: VERIFY-72-01-F16-2-44-partitioning")
		== 1, "register row exactly once")
	if fails == 0:
		print("verify_prompt_2_44_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_44_gate FAIL ",
			fails)
	quit(1 if fails > 0 else 0)
