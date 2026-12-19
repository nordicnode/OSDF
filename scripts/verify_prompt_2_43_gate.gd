extends SceneTree
## Prompt 2.43 gate: tile aggregation forms.
## Self-test plus staged in-memory unaggregated/
## aggregated/grouped/weighted/empty-group/
## overflowed/rounded/disaggregated/no-aggregation
## legs, PARTIAL naming
## VERIFY-71-01-F16-2-43-aggregation and Prompt
## 70.66. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_aggregation_composition_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func def(s: Dictionary, aid: String,
		surface: String, kind: String,
		grouping: String, inclusion: String,
		weighting: String, bound: float,
		over: String) -> Dictionary:
	return Owner.define(s, aid, surface, kind,
		"tile subject", "tile_count", "tiles",
		grouping, inclusion, weighting,
		"explicit_marker", bound, over, 1.0,
		"nearest", "presentation",
		"return_members")
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 270, "270 rows")
	check(int(v["impossible"]) == 48,
		"48 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Every surface: unaggregated then aggregated.
	for surface in Owner.SURFACES:
		var aid: String = "surf_" + surface
		check(def(s, aid, surface, "count",
			"none", "all_members", "unweighted",
			1000.0, "refuse")["ok"],
			"define " + surface)
		check(s["aggregations"][aid]["variant"]
			== "unaggregated",
			"unaggregated " + surface)
		Owner.add_member(s, aid, "t1", "", 1.0,
			1.0, true, true, true)
		Owner.add_member(s, aid, "t2", "", 1.0,
			1.0, true, true, true)
		var r = Owner.aggregate(s, aid, "count")
		check(r["ok"]
			and r["outcome"] == "aggregated"
			and float(r["groups"]["all"]) == 2.0,
			"aggregated " + surface)
	# Unrowed rule and memberless total refused.
	check(not Owner.aggregate(s,
		"surf_tile_designation_counts",
		"sum")["ok"],
		"aggregate by unrowed rule refused")
	def(s, "memberless", "map_readouts", "sum",
		"none", "all_members", "unweighted",
		100.0, "refuse")
	check(not Owner.aggregate(s, "memberless",
		"sum")["ok"],
		"total without member set refused")
	# Hazard 1: fluid depths across z-levels the
	# grouping key separates never sum together.
	def(s, "fluidz", "fluid_depth_totals", "sum",
		"z_level", "all_members", "unweighted",
		100.0, "refuse")
	Owner.add_member(s, "fluidz", "a", "z0", 6.0,
		1.0, true, true, false)
	Owner.add_member(s, "fluidz", "b", "z0", 1.0,
		1.0, true, true, false)
	Owner.add_member(s, "fluidz", "c", "z-1", 7.0,
		1.0, true, true, false)
	var rz = Owner.aggregate(s, "fluidz", "sum")
	check(rz["ok"] and rz["outcome"] == "grouped"
		and float(rz["groups"]["z0"]) == 7.0
		and float(rz["groups"]["z-1"]) == 7.0,
		"grouped per z-level exact")
	check(not Owner.combined_total(s,
		"fluidz")["ok"],
		"cross-z combined total refused")
	# Weighted average, weighting invented refused.
	def(s, "wavg",
		"temperature_material_summaries",
		"average", "none", "all_members",
		"by_area", 10000.0, "refuse")
	Owner.add_member(s, "wavg", "hot", "", 100.0,
		1.0, true, true, false)
	Owner.add_member(s, "wavg", "cold", "", 0.0,
		3.0, true, true, false)
	var rw = Owner.aggregate(s, "wavg", "average")
	check(rw["ok"] and rw["outcome"] == "weighted"
		and float(rw["groups"]["all"]) == 25.0,
		"weighted average exact")
	check(not Owner.weight(s, "wavg",
		"by_depth")["ok"],
		"weighting invented refused")
	check(not Owner.add_member(s,
		"surf_map_readouts", "heavy", "", 1.0,
		2.0, true, true, true)["ok"],
		"weight under unweighted refused")
	# Empty group: inclusion excludes every member.
	def(s, "empty1", "tile_designation_counts",
		"count", "designation_kind",
		"designated_only", "unweighted", 100.0,
		"refuse")
	Owner.add_member(s, "empty1", "t1", "dig",
		1.0, 1.0, true, true, false)
	var re = Owner.aggregate(s, "empty1", "count")
	check(re["ok"]
		and re["outcome"] == "empty_group"
		and str(re["presented"])
			== "(empty group)",
		"empty group explicit marker")
	check(not Owner.present_as(s, "empty1",
		"unaggregated")["ok"],
		"empty-group as unaggregated refused")
	check(not Owner.weight(s, "empty1",
		"unweighted")["ok"],
		"weighting empty group refused")
	# Overflow saturate and refuse, never rounded.
	def(s, "over1", "fluid_depth_totals", "sum",
		"none", "all_members", "unweighted",
		10.0, "saturate")
	Owner.add_member(s, "over1", "a", "", 7.0,
		1.0, true, true, false)
	Owner.add_member(s, "over1", "b", "", 6.0,
		1.0, true, true, false)
	var ro = Owner.aggregate(s, "over1", "sum")
	check(ro["ok"]
		and ro["outcome"] == "overflowed"
		and float(ro["groups"]["all"]) == 10.0,
		"overflow saturates at bound")
	check(not Owner.round_aggregate(s,
		"over1")["ok"],
		"overflowed as rounded refused")
	def(s, "over2", "fluid_depth_totals", "sum",
		"none", "all_members", "unweighted",
		10.0, "refuse")
	Owner.add_member(s, "over2", "a", "", 11.0,
		1.0, true, true, false)
	check(not Owner.aggregate(s, "over2",
		"sum")["ok"]
		and s["aggregations"]["over2"]["variant"]
			== "overflowed",
		"overflow refuse handling exact")
	# Rounded: exact retained, presentation rounds.
	def(s, "round1", "map_readouts", "average",
		"none", "all_members", "unweighted",
		1000.0, "refuse")
	Owner.add_member(s, "round1", "a", "", 1.0,
		1.0, true, true, false)
	Owner.add_member(s, "round1", "b", "", 2.0,
		1.0, true, true, false)
	Owner.aggregate(s, "round1", "average")
	var rr = Owner.round_aggregate(s, "round1")
	check(rr["ok"] and rr["outcome"] == "rounded"
		and float(rr["value"]) == 2.0
		and float(rr["exact_value"]) == 1.5,
		"rounded distinct exact retained")
	# Maximum, minimum, concatenation kinds.
	def(s, "max1", "map_readouts", "maximum",
		"none", "all_members", "unweighted",
		1000.0, "refuse")
	Owner.add_member(s, "max1", "a", "", 3.0,
		1.0, true, true, false)
	Owner.add_member(s, "max1", "b", "", 9.0,
		1.0, true, true, false)
	check(float(Owner.aggregate(s, "max1",
		"maximum")["groups"]["all"]) == 9.0,
		"maximum exact")
	def(s, "cat1", "map_readouts",
		"concatenation", "none", "all_members",
		"unweighted", 1000.0, "refuse")
	Owner.add_member(s, "cat1", "a", "", 3.0,
		1.0, true, true, false)
	Owner.add_member(s, "cat1", "b", "", 9.0,
		1.0, true, true, false)
	check(str(Owner.aggregate(s, "cat1",
		"concatenation")["groups"]["all"])
		== "3,9", "concatenation exact")
	# Disaggregate returns surviving members.
	var rd = Owner.disaggregate(s, "fluidz",
		"return_members")
	check(rd["ok"]
		and rd["outcome"] == "disaggregated"
		and float(rd["members"]["c"]) == 7.0
		and bool(rd["member_values_survive"]),
		"disaggregated members survive")
	check(not Owner.disaggregate(s, "fluidz",
		"return_members")["ok"],
		"double disaggregate refused")
	# No-aggregation explicit, distinct unaggregated.
	check(Owner.define_no_aggregation(s, "none1",
		"map_readouts")["ok"],
		"no-aggregation define")
	check(not Owner.add_member(s, "none1", "x",
		"", 1.0, 1.0, true, true, true)["ok"],
		"no-aggregation member refused")
	check(not Owner.present_as(s, "none1",
		"unaggregated")["ok"],
		"no-aggregation as unaggregated refused")
	# Definition refusals.
	check(not def(s, "bad1", "nowhere", "sum",
		"none", "all_members", "unweighted",
		10.0, "refuse")["ok"],
		"unrowed surface refused")
	check(not def(s, "bad2", "map_readouts",
		"median", "none", "all_members",
		"unweighted", 10.0, "refuse")["ok"],
		"unrowed kind refused")
	check(not def(s, "bad3", "map_readouts",
		"sum", "none", "all_members",
		"unweighted", 0.0, "refuse")["ok"],
		"invented overflow bound refused")
	# Roundtrip verbatim.
	var loaded = Owner.load_state(
		Owner.save_state(s))
	check(loaded["ok"]
		and loaded["state"]["aggregations"]
			["over1"]["variant"] == "overflowed"
		and loaded["state"]["aggregations"]
			["empty1"]["variant"] == "empty_group",
		"roundtrip preserving variants")
	# Forged saves refused.
	var forged = Owner.save_state(s)
	forged["aggregations"]["none1"]["members"] = {
		"x": {"group": "", "value": 1.0,
			"weight": 1.0, "present": true,
			"revealed": true, "designated": true}}
	check(not Owner.load_state(forged)["ok"],
		"forged no-aggregation members refused")
	forged = Owner.save_state(s)
	forged["aggregations"]["empty1"]["included"] = 1
	check(not Owner.load_state(forged)["ok"],
		"forged empty-group included refused")
	forged = Owner.save_state(s)
	forged["aggregations"]["over1"][
		"overflow_excess"] = 0.0
	check(not Owner.load_state(forged)["ok"],
		"forged overflowed in bound refused")
	forged = Owner.save_state(s)
	forged["aggregations"]["round1"]["value"] = 1.0
	check(not Owner.load_state(forged)["ok"],
		"forged rounded contradicting exact refused")
	forged = Owner.save_state(s)
	forged["aggregations"]["wavg"]["weighting"] = \
		"unweighted"
	check(not Owner.load_state(forged)["ok"],
		"forged weighted unweighted refused")
	# Register row exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(
		"ID: VERIFY-71-01-F16-2-43-aggregation")
		== 1, "register row exactly once")
	if fails == 0:
		print("verify_prompt_2_43_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_43_gate FAIL ",
			fails)
	quit(1 if fails > 0 else 0)
