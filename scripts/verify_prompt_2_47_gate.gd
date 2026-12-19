extends SceneTree
## Prompt 2.47 gate: tile classification forms.
## Self-test plus staged in-memory unclassified/
## classified/single/multiple/overlapping/
## reclassified/excluded/ambiguous/no-class legs,
## PARTIAL naming
## VERIFY-75-01-F16-2-47-classification and
## Prompt 70.70. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_classification_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func def(s: Dictionary, pid: String,
		surface: String, kind: String,
		source: String, contents: String,
		handling: String) -> Dictionary:
	var rule := "terrain_assignment"
	match source:
		"material":
			rule = "material_assignment"
		"designation_state":
			rule = "designation_assignment"
		"construction_state":
			rule = "construction_assignment"
		"generated_feature":
			rule = "generated_assignment"
	return Owner.define(s, pid, surface, kind,
		source, pid + " subject", "map_tile",
		contents, rule, "terrain_changed",
		handling, "class_only")
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 216, "216 rows")
	check(int(v["impossible"]) == 36,
		"36 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Every surface: unclassified, classified,
	# single.
	for surface in Owner.SURFACES:
		var pid: String = "surf_" + surface
		check(def(s, pid, surface, "single",
			"terrain_definition",
			"contents " + surface,
			"held")["ok"],
			"define " + surface)
		check(s["classifications"][pid]["variant"]
			== "unclassified",
			"unclassified " + surface)
		var r = Owner.assign(s, pid,
			["class " + surface],
			"terrain_definition",
			"terrain_assignment")
		check(r["ok"]
			and r["outcome"] == "classified",
			"classified " + surface)
		check(Owner.classify(s, pid,
			"single")["outcome"] == "single",
			"single " + surface)
	# Hazards: unrowed source, invented kind,
	# single carrying multiple.
	def(s, "hz1", "map_tile", "single",
		"material", "rock", "held")
	check(not Owner.assign(s, "hz1", ["stone"],
		"terrain_definition",
		"material_assignment")["ok"],
		"unrowed source refused")
	check(not Owner.assign(s, "hz1", ["stone"],
		"material",
		"terrain_assignment")["ok"],
		"unrowed assignment rule refused")
	check(not Owner.assign(s, "hz1",
		["stone", "ore"], "material",
		"material_assignment")["ok"],
		"single carrying multiple refused")
	Owner.assign(s, "hz1", ["stone"], "material",
		"material_assignment")
	check(not Owner.classify(s, "hz1",
		"excluded")["ok"],
		"excluded invented refused")
	check(Owner.classify(s, "hz1",
		"single")["outcome"] == "single",
		"single exact")
	# Multiple: every class displayed, never an
	# invented single (hazard 1).
	def(s, "multi1", "terrain_tile", "multiple",
		"terrain_definition", "hill", "held")
	check(not Owner.assign(s, "multi1", ["grass"],
		"terrain_definition",
		"terrain_assignment")["ok"],
		"multiple carrying single refused")
	Owner.assign(s, "multi1",
		["grass", "soil"], "terrain_definition",
		"terrain_assignment")
	check(Owner.classify(s, "multi1",
		"multiple")["outcome"] == "multiple",
		"multiple exact")
	var mdisp = Owner.display(s, "multi1")
	check(mdisp["text"].contains("grass")
		and mdisp["text"].contains("soil"),
		"multiple display shows every class")
	check(not Owner.present_as(s, "multi1",
		"single")["ok"],
		"multiple as single refused")
	# Overlapping kind where rowed.
	def(s, "over_kind", "tile_detail",
		"overlapping", "generated_feature",
		"feature", "merged")
	Owner.assign(s, "over_kind",
		["warm", "wet"], "generated_feature",
		"generated_assignment")
	check(Owner.classify(s, "over_kind",
		"overlapping")["outcome"]
		== "overlapping", "overlapping kind exact")
	# Excluded only where rowed.
	def(s, "excl1", "designation_tile",
		"excluded", "designation_state",
		"dig site", "held")
	var re = Owner.assign(s, "excl1", ["mining"],
		"designation_state",
		"designation_assignment")
	check(re["ok"] and re["outcome"] == "excluded",
		"excluded exact")
	check(not Owner.present_as(s, "excl1",
		"unclassified")["ok"],
		"excluded as unclassified refused")
	# Reclassify only on rowed trigger;
	# reclassified distinct single, previous kept.
	check(not Owner.reclassify(s,
		"surf_terrain_tile", ["sand"],
		"whenever", "terrain_definition")["ok"],
		"unrowed reclassify trigger refused")
	var rr = Owner.reclassify(s,
		"surf_terrain_tile", ["sand"],
		"terrain_changed", "terrain_definition")
	check(rr["ok"]
		and rr["outcome"] == "reclassified"
		and rr["previous_classes"]
			== ["class terrain_tile"],
		"reclassified exact")
	check(not Owner.present_as(s,
		"surf_terrain_tile", "single")["ok"],
		"reclassified as single refused")
	# Hazard 1: shared class, differing contents,
	# held ambiguous, distinguished display,
	# never silently shared.
	def(s, "ov_a", "construction_tile", "single",
		"construction_state", "wall", "held")
	def(s, "ov_b", "construction_tile", "single",
		"construction_state", "floor", "held")
	Owner.assign(s, "ov_a", ["built"],
		"construction_state",
		"construction_assignment")
	Owner.classify(s, "ov_a", "single")
	var ro = Owner.assign(s, "ov_b", ["built"],
		"construction_state",
		"construction_assignment")
	check(ro["ok"]
		and ro["outcome"] == "ambiguous"
		and ro["overlap_with"] == "ov_a",
		"held overlap ambiguous exact")
	var disp = Owner.display(s, "ov_b")
	check(disp["text"] != "built"
		and disp["text"].contains("ov_b"),
		"shared class distinguished")
	check(not Owner.present_as(s, "ov_b",
		"unclassified")["ok"],
		"ambiguous as unclassified refused")
	# Merged handling: overlapping variant.
	def(s, "mg_b", "construction_tile", "single",
		"construction_state", "bridge", "merged")
	var rm = Owner.assign(s, "mg_b", ["built"],
		"construction_state",
		"construction_assignment")
	check(rm["ok"]
		and rm["outcome"] == "overlapping"
		and s["classifications"]["mg_b"] \
			["merged_into"] == "ov_a",
		"merged overlapping exact")
	check(not Owner.present_as(s, "mg_b",
		"unclassified")["ok"],
		"overlapping as unclassified refused")
	# Returned handling refuses the second class.
	def(s, "ret_b", "construction_tile", "single",
		"construction_state", "ramp", "returned")
	check(not Owner.assign(s, "ret_b", ["built"],
		"construction_state",
		"construction_assignment")["ok"],
		"overlap returned refused")
	check(s["classifications"]["ret_b"]["variant"]
		== "unclassified",
		"returned stays unclassified")
	# Left-unclassified handling: overlapping
	# variant, no class held, never presented
	# unclassified.
	def(s, "left_b", "construction_tile",
		"single", "construction_state",
		"stairs", "left_unclassified")
	var rl = Owner.assign(s, "left_b", ["built"],
		"construction_state",
		"construction_assignment")
	check(rl["ok"]
		and rl["outcome"] == "overlapping"
		and s["classifications"]["left_b"] \
			["classes"].is_empty(),
		"left unclassified overlapping exact")
	# Excluded handling on overlap.
	def(s, "ex_b", "construction_tile", "single",
		"construction_state", "support",
		"excluded")
	var rx = Owner.assign(s, "ex_b", ["built"],
		"construction_state",
		"construction_assignment")
	check(rx["ok"] and rx["outcome"] == "excluded",
		"overlap excluded exact")
	# No-class explicit, distinct unclassified.
	check(Owner.define_no_class(s, "none1",
		"map_tile")["ok"], "no-class define")
	check(not Owner.assign(s, "none1", ["stone"],
		"material", "material_assignment")["ok"],
		"no-class assign refused")
	check(not Owner.present_as(s, "none1",
		"unclassified")["ok"],
		"no-class as unclassified refused")
	# Definition refusals.
	check(not def(s, "bad1", "nowhere", "single",
		"material", "x", "held")["ok"],
		"unrowed surface refused")
	check(not def(s, "bad2", "map_tile",
		"blended", "material", "x",
		"held")["ok"], "unrowed kind refused")
	check(not Owner.define(s, "bad3", "map_tile",
		"single", "invented_source",
		"x subject", "map_tile", "x",
		"material_assignment", "terrain_changed",
		"held", "class_only")["ok"],
		"unrowed source define refused")
	# Roundtrip verbatim, reclassified and
	# overlapping kept.
	var loaded = Owner.load_state(
		Owner.save_state(s))
	check(loaded["ok"]
		and loaded["state"]["classifications"] \
			["surf_terrain_tile"]["variant"]
			== "reclassified"
		and loaded["state"]["classifications"] \
			["mg_b"]["variant"] == "overlapping"
		and loaded["state"]["classifications"] \
			["multi1"]["variant"] == "multiple",
		"roundtrip preserving variants")
	# Forged saves refused.
	var forged = Owner.save_state(s)
	forged["classifications"]["none1"]["classes"] \
		= ["stone"]
	check(not Owner.load_state(forged)["ok"],
		"forged no-class carrying refused")
	forged = Owner.save_state(s)
	forged["classifications"]["multi1"] \
		["display_kind"] = "single"
	check(not Owner.load_state(forged)["ok"],
		"forged multiple displayed single refused")
	forged = Owner.save_state(s)
	forged["classifications"] \
		["surf_terrain_tile"]["classes"] = \
		["class terrain_tile"]
	check(not Owner.load_state(forged)["ok"],
		"forged reclassified reverting refused")
	forged = Owner.save_state(s)
	forged["classifications"]["mg_b"] \
		["overlap_with"] = ""
	check(not Owner.load_state(forged)["ok"],
		"forged overlapping dropped refused")
	forged = Owner.save_state(s)
	forged["classifications"]["hz1"]["variant"] \
		= "excluded"
	check(not Owner.load_state(forged)["ok"],
		"forged excluded invented refused")
	forged = Owner.save_state(s)
	forged["classifications"]["multi1"] \
		["classes"] = ["grass"]
	check(not Owner.load_state(forged)["ok"],
		"forged multiple as single refused")
	# Register row exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(
		"ID: VERIFY-75-01-F16-2-47-classification")
		== 1, "register row exactly once")
	if fails == 0:
		print("verify_prompt_2_47_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_47_gate FAIL ",
			fails)
	quit(1 if fails > 0 else 0)
