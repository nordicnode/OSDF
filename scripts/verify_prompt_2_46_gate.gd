extends SceneTree
## Prompt 2.46 gate: tile naming forms.
## Self-test plus staged in-memory unlabelled/
## labelled/proper/generic/descriptive/numeric/
## renamed/colliding/no-label legs, PARTIAL naming
## VERIFY-74-01-F16-2-46-naming and Prompt 70.69.
## No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_naming_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func def(s: Dictionary, pid: String,
		surface: String, kind: String,
		source: String, contents: String,
		handling: String) -> Dictionary:
	var rule := "source_assignment"
	match source:
		"player_entered_name":
			rule = "player_assignment"
		"generated_descriptor":
			rule = "generated_assignment"
		"numeric_identifier":
			rule = "numeric_assignment"
	return Owner.define(s, pid, surface, kind,
		source, pid + " subject", "tile_entry",
		contents, rule, "player_rename",
		handling, "label_only")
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
	# Every surface: unlabelled, labelled, proper.
	for surface in Owner.SURFACES:
		var pid: String = "surf_" + surface
		check(def(s, pid, surface, "proper",
			"player_entered_name",
			"contents " + surface,
			"distinguished")["ok"],
			"define " + surface)
		check(s["namings"][pid]["variant"]
			== "unlabelled",
			"unlabelled " + surface)
		var r = Owner.assign(s, pid,
			"Name " + surface,
			"player_entered_name",
			"player_assignment")
		check(r["ok"]
			and r["outcome"] == "labelled",
			"labelled " + surface)
		check(Owner.classify(s, pid,
			"proper")["outcome"] == "proper",
			"proper " + surface)
	# Hazards: unrowed source, invented kind.
	def(s, "hz1", "tile_descriptions", "generic",
		"fixed_interface_string", "rock",
		"distinguished")
	check(not Owner.assign(s, "hz1", "Rock",
		"player_entered_name",
		"source_assignment")["ok"],
		"unrowed source refused")
	check(not Owner.assign(s, "hz1", "Rock",
		"fixed_interface_string",
		"player_assignment")["ok"],
		"unrowed assignment rule refused")
	Owner.assign(s, "hz1", "Rock",
		"fixed_interface_string",
		"source_assignment")
	check(not Owner.classify(s, "hz1",
		"descriptive")["ok"],
		"descriptive invented refused")
	check(Owner.classify(s, "hz1",
		"generic")["outcome"] == "generic",
		"generic exact")
	check(not Owner.present_as(s, "hz1",
		"proper")["ok"],
		"generic as proper refused")
	# Descriptive only from generated descriptor.
	check(not def(s, "bad_desc",
		"terrain_labels", "descriptive",
		"player_entered_name", "hill",
		"held")["ok"],
		"descriptive from player refused")
	def(s, "desc1", "terrain_labels",
		"descriptive", "generated_descriptor",
		"hill", "distinguished")
	Owner.assign(s, "desc1", "windy hill",
		"generated_descriptor",
		"generated_assignment")
	check(Owner.classify(s, "desc1",
		"descriptive")["outcome"]
		== "descriptive", "descriptive exact")
	# Numeric only digits from numeric source.
	def(s, "num1", "cursor_readouts", "numeric",
		"numeric_identifier", "tile 7",
		"distinguished")
	check(not Owner.assign(s, "num1", "seven",
		"numeric_identifier",
		"numeric_assignment")["ok"],
		"numeric non-digit refused")
	Owner.assign(s, "num1", "7",
		"numeric_identifier",
		"numeric_assignment")
	check(Owner.classify(s, "num1",
		"numeric")["outcome"] == "numeric",
		"numeric exact")
	# Rename only on rowed trigger; renamed
	# distinct proper, previous kept.
	check(not Owner.rename(s,
		"surf_zone_tile_labels", "New Zone",
		"whenever", "player_entered_name")["ok"],
		"unrowed rename trigger refused")
	var rr = Owner.rename(s,
		"surf_zone_tile_labels", "New Zone",
		"player_rename", "player_entered_name")
	check(rr["ok"] and rr["outcome"] == "renamed"
		and rr["previous_label"]
			== "Name zone_tile_labels",
		"renamed exact")
	check(not Owner.present_as(s,
		"surf_zone_tile_labels", "proper")["ok"],
		"renamed as proper refused")
	# Hazard 1: shared label, differing contents,
	# distinguished display, colliding distinct
	# unlabelled.
	def(s, "col_a", "stockpile_tile_labels",
		"proper", "player_entered_name",
		"food stockpile", "distinguished")
	def(s, "col_b", "stockpile_tile_labels",
		"proper", "player_entered_name",
		"weapon stockpile", "distinguished")
	Owner.assign(s, "col_a", "Stores",
		"player_entered_name",
		"player_assignment")
	Owner.classify(s, "col_a", "proper")
	var rc = Owner.assign(s, "col_b", "Stores",
		"player_entered_name",
		"player_assignment")
	check(rc["ok"]
		and rc["outcome"] == "colliding"
		and rc["collision_with"] == "col_a",
		"colliding exact")
	var disp = Owner.display(s, "col_b")
	check(disp["text"] != "Stores"
		and disp["text"].contains("col_b"),
		"shared label distinguished")
	check(not Owner.present_as(s, "col_b",
		"unlabelled")["ok"],
		"colliding as unlabelled refused")
	# Returned handling refuses the second label.
	def(s, "ret_a", "designation_labels",
		"generic", "fixed_interface_string",
		"dig", "returned")
	def(s, "ret_b", "designation_labels",
		"generic", "fixed_interface_string",
		"channel", "returned")
	Owner.assign(s, "ret_a", "Dig",
		"fixed_interface_string",
		"source_assignment")
	check(not Owner.assign(s, "ret_b", "Dig",
		"fixed_interface_string",
		"source_assignment")["ok"],
		"collision returned refused")
	check(s["namings"]["ret_b"]["variant"]
		== "unlabelled",
		"returned stays unlabelled")
	# Left-unlabelled handling: colliding variant,
	# no label held.
	def(s, "left_b", "designation_labels",
		"generic", "fixed_interface_string",
		"stairs", "left_unlabelled")
	var rl = Owner.assign(s, "left_b", "Dig",
		"fixed_interface_string",
		"source_assignment")
	check(rl["ok"]
		and rl["outcome"] == "colliding"
		and s["namings"]["left_b"]["label"] == "",
		"left unlabelled colliding exact")
	# No-label explicit, distinct unlabelled.
	check(Owner.define_no_label(s, "none1",
		"tile_descriptions")["ok"],
		"no-label define")
	check(not Owner.assign(s, "none1", "Rock",
		"fixed_interface_string",
		"source_assignment")["ok"],
		"no-label assign refused")
	check(not Owner.present_as(s, "none1",
		"unlabelled")["ok"],
		"no-label as unlabelled refused")
	# Definition refusals.
	check(not def(s, "bad1", "nowhere", "proper",
		"player_entered_name", "x",
		"held")["ok"], "unrowed surface refused")
	check(not def(s, "bad2", "tile_descriptions",
		"blended", "player_entered_name", "x",
		"held")["ok"], "unrowed kind refused")
	check(not Owner.define(s, "bad3",
		"tile_descriptions", "proper",
		"invented_source", "x subject",
		"tile_entry", "x", "player_assignment",
		"player_rename", "held",
		"label_only")["ok"],
		"unrowed source define refused")
	# Roundtrip verbatim, renamed proper kept.
	var loaded = Owner.load_state(
		Owner.save_state(s))
	check(loaded["ok"]
		and loaded["state"]["namings"]
			["surf_zone_tile_labels"]["variant"]
			== "renamed"
		and loaded["state"]["namings"]
			["surf_zone_tile_labels"]["kind"]
			== "proper"
		and loaded["state"]["namings"]["col_b"]
			["variant"] == "colliding",
		"roundtrip preserving variants")
	# Forged saves refused.
	var forged = Owner.save_state(s)
	forged["namings"]["none1"]["label"] = "Rock"
	check(not Owner.load_state(forged)["ok"],
		"forged no-label carrying refused")
	forged = Owner.save_state(s)
	forged["namings"]["surf_zone_tile_labels"] \
		["display_kind"] = "generic"
	check(not Owner.load_state(forged)["ok"],
		"forged renamed reverting generic refused")
	forged = Owner.save_state(s)
	forged["namings"]["col_b"]["collision_with"] \
		= ""
	check(not Owner.load_state(forged)["ok"],
		"forged colliding dropped refused")
	forged = Owner.save_state(s)
	forged["namings"]["desc1"]["source"] = \
		"player_entered_name"
	check(not Owner.load_state(forged)["ok"],
		"forged descriptive source refused")
	forged = Owner.save_state(s)
	forged["namings"]["num1"]["label"] = "seven"
	check(not Owner.load_state(forged)["ok"],
		"forged numeric label refused")
	forged = Owner.save_state(s)
	forged["namings"]["hz1"]["variant"] = \
		"proper"
	check(not Owner.load_state(forged)["ok"],
		"forged generic as proper refused")
	# Register row exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(
		"ID: VERIFY-74-01-F16-2-46-naming")
		== 1, "register row exactly once")
	if fails == 0:
		print("verify_prompt_2_46_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_46_gate FAIL ",
			fails)
	quit(1 if fails > 0 else 0)
