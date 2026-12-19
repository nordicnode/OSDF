extends SceneTree
## Prompt 2.34 gate: tile correspondence forms.
## Self-test plus staged in-memory mapped/
## unmapped/partially-mapped/colliding/
## ambiguous/drifted/desynced/reconciled/
## orphaned/no-mapping legs, PARTIAL naming
## VERIFY-62-01-F16-2-34-correspondence and
## Prompt 70.57. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_correspondence_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 2160, "2160 rows")
	check(int(v["impossible"]) == 144,
		"144 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Mapped one-to-one, inverse agrees.
	var d = Owner.define(s, "m1",
		"tile_rendering", "tile:12,40,13",
		"glyph:granite_wall", "one_to_one",
		"position", "total")
	check(d["ok"] and d["outcome"] == "mapped",
		"mapped tile to glyph")
	check(Owner.forward(s, "tile:12,40,13")
		== ["glyph:granite_wall"],
		"forward lookup")
	check(Owner.inverse(s, "glyph:granite_wall")
		== ["tile:12,40,13"], "inverse lookup")
	check(Owner.inverse_agrees(s),
		"inverse agrees with forward")
	# Collision: source to two targets and
	# target claimed twice, contrary to rows.
	check(not Owner.define(s, "m2",
		"tile_rendering", "tile:12,40,13",
		"glyph:other", "one_to_one",
		"position", "total")["ok"],
		"source two targets refused")
	check(s["mappings"]["m1"]["variant"]
		== "colliding",
		"collision recorded, not resolved")
	check(not Owner.define(s, "m3",
		"look_cursor_inspection", "tile:1,1,13",
		"glyph:granite_wall", "one_to_one",
		"position", "optional")["ok"],
		"target claimed twice refused")
	# Reconcile only granted actor, rowed scope.
	check(not Owner.reconcile(s, "m1",
		"passerby", ["m1"])["ok"],
		"repair ungranted actor refused")
	check(not Owner.reconcile(s, "m1",
		"granted_repairer", ["m9"])["ok"],
		"repair beyond rowed sides refused")
	check(Owner.reconcile(s, "m1",
		"granted_repairer", ["m1"])["ok"]
		and s["mappings"]["m1"]["variant"]
			== "reconciled",
		"colliding reconciled by granted")
	# One-to-many and many-to-one allowed.
	check(Owner.define(s, "m4",
		"digging_construction", "tile:5,5,13",
		"item:stone1", "one_to_many", "id",
		"optional")["ok"], "one-to-many a")
	check(Owner.define(s, "m5",
		"digging_construction", "tile:5,5,13",
		"item:stone2", "one_to_many", "id",
		"optional")["ok"], "one-to-many b")
	check(Owner.forward(s, "tile:5,5,13").size()
		== 2, "one source two targets rowed")
	check(Owner.define(s, "m6",
		"fluid_vegetation_change", "grass:a",
		"glyph:grass", "many_to_one", "name",
		"optional")["ok"], "many-to-one a")
	check(Owner.define(s, "m7",
		"fluid_vegetation_change", "grass:b",
		"glyph:grass", "many_to_one", "name",
		"optional")["ok"], "many-to-one b")
	check(Owner.inverse(s, "glyph:grass").size()
		== 2, "inverse many sources")
	# Partial never total; coverage honest.
	check(Owner.define(s, "m8",
		"look_cursor_inspection", "tile:9,9,13",
		"contents:partial", "partial", "index",
		"partial_coverage")["outcome"]
		== "partially_mapped", "partial mapped")
	check(not Owner.present_as_total(s,
		["tile:12,40,13", "tile:404,404,13"])["ok"],
		"partial presented total refused")
	check(Owner.present_as_total(s,
		["tile:12,40,13"])["ok"],
		"total where coverage total")
	# Unmap: total-rowed refused, optional ok.
	check(not Owner.unmap(s, "m1")["ok"],
		"unmap total-rowed refused")
	check(Owner.unmap(s, "m4")["ok"]
		and s["mappings"]["m4"]["variant"]
			== "unmapped", "unmapped distinct")
	# No-mapping explicit, carries nothing.
	check(Owner.define_no_mapping(s, "m9",
		"z_level_movement", "tile:0,0,99")["ok"],
		"no-mapping explicit")
	check(s["mappings"]["m9"]["target"] == ""
		and s["mappings"]["m9"]["kind"] == "",
		"no-mapping carries no target/kind")
	check(not Owner.drift(s, "m9", "move")["ok"],
		"no-mapping cannot drift")
	# Drift/desync triggers and detection.
	check(Owner.drift(s, "m6", "rename")["outcome"]
		== "drifted", "rename drifts")
	check(Owner.drift(s, "m7", "split")["outcome"]
		== "desynced", "split desyncs")
	check("m6" in Owner.detect_drift(s)
		and "m7" in Owner.detect_drift(s),
		"drift detected, not undetected")
	check(not Owner.drift(s, "m6",
		"invented_trigger")["ok"],
		"unrowed drift trigger refused")
	check(Owner.reconcile(s, "m6",
		"granted_repairer", ["m6"],
		"glyph:grass_renamed")["ok"],
		"drift reconciled with new target")
	# Destroyed side orphans; orphan remap
	# refused, reconcile distinct.
	check(Owner.define(s, "m10",
		"designation_placement_removal",
		"designation:dig@3,3,13", "tile:3,3,13",
		"one_to_one", "designation",
		"optional")["ok"], "designation mapped")
	check(not Owner.define(s, "m11",
		"designation_placement_removal",
		"designation:channel@3,3,13",
		"tile:3,3,13", "one_to_one",
		"designation", "optional")["ok"],
		"two designations one tile refused")
	check(Owner.drift(s, "m10",
		"terrain_changed")["outcome"]
		== "desynced",
		"designation survives terrain: desynced")
	check(Owner.reconcile(s, "m10",
		"granted_repairer", ["m10"])["ok"],
		"desynced designation reconciled")
	check(Owner.drift(s, "m10", "destroy")[
		"outcome"] == "orphaned",
		"destroyed side orphaned")
	check(not Owner.remap(s, "m10",
		"tile:4,4,13")["ok"],
		"orphaned remap refused")
	check(s["mappings"]["m10"]["variant"]
		== "orphaned",
		"orphaned distinct unmapped/no-mapping")
	# Remap live mapping.
	check(Owner.remap(s, "m5", "item:stone3")["ok"]
		and Owner.forward(s, "tile:5,5,13")
			== ["item:stone3"], "remap exact")
	# Occupancy many-to-many: stacked unit,
	# item, building; glyph picks precedence,
	# others retained; departed occupant never
	# advertised (first hazard).
	Owner.set_contents(s, "tile:7,7,13", [
		{"kind": "building", "name": "bed"},
		{"kind": "item", "name": "sock"},
		{"kind": "unit", "name": "Urist"}])
	check(s["display"]["tile:7,7,13"] == "Urist",
		"display precedence unit first")
	check(s["contents"]["tile:7,7,13"].size()
		== 3, "contents not deleted by display")
	var mv = Owner.move_occupant_off(s,
		"tile:7,7,13", "Urist")
	check(mv["display"] == "sock"
		and mv["remaining"] == 2,
		"glyph never advertises departed unit")
	# Boundary: edge/corner, empty designated,
	# same x/y adjacent z distinct.
	check(Owner.define(s, "edge",
		"tile_rendering", "tile:0,0,13",
		"glyph:corner", "one_to_one",
		"position", "optional")["ok"],
		"corner tile mapped")
	check(Owner.define(s, "zabove",
		"z_level_movement", "tile:7,7,14",
		"glyph:air", "one_to_one", "position",
		"optional")["ok"], "adjacent z mapped")
	check(Owner.forward(s, "tile:7,7,14")
		== ["glyph:air"]
		and Owner.forward(s, "tile:7,7,13")
			.is_empty(),
		"same xy adjacent z not conflated")
	Owner.set_contents(s, "tile:8,8,13", [])
	check(s["display"]["tile:8,8,13"] == "",
		"empty designated tile shows nothing")
	# Definition refusals.
	check(not Owner.define(s, "bad1",
		"invented_surface", "a", "b",
		"one_to_one", "id", "total")["ok"],
		"unrowed surface refused")
	check(not Owner.define(s, "bad2",
		"tile_rendering", "a", "b",
		"invented_kind", "id", "total")["ok"],
		"unrowed kind refused")
	check(not Owner.define(s, "bad3",
		"tile_rendering", "a", "b",
		"one_to_one", "invented_key",
		"total")["ok"], "unrowed key refused")
	# Hazards refused.
	for claim in [
			"glyph_advertises_departed_occupant",
			"two_designations_one_tile_silent",
			"orphaned_designation_as_mapped",
			"source_two_targets_contrary_rows",
			"source_none_where_rowed",
			"inverse_disagrees_forward",
			"drift_undetected",
			"repair_beyond_rowed_sides",
			"repair_ungranted_actor",
			"partial_as_total",
			"colliding_as_resolved",
			"ambiguous_as_resolved",
			"drifted_as_reconciled",
			"desynced_as_reconciled",
			"unmapped_as_mapped",
			"no_mapping_as_mapped",
			"contents_deleted_by_display",
			"same_xy_adjacent_z_conflated"]:
		check(not Owner.hazard_claim(claim)["ok"],
			"hazard refused " + claim)
	# Roundtrip; forged saves refused.
	var exported: Dictionary = \
		Owner.export_state(s)
	var imported: Dictionary = \
		Owner.import_state(exported)
	check(imported["ok"]
		and imported["state"]["mappings"].size()
			== s["mappings"].size(),
		"roundtrip verbatim")
	var f1: Dictionary = exported.duplicate(true)
	f1["mappings"]["m9"]["target"] = "glyph:x"
	check(not Owner.import_state(f1)["ok"],
		"forged no-mapping target refused")
	var f2: Dictionary = exported.duplicate(true)
	f2["mappings"]["m8"]["totality"] = "total"
	check(not Owner.import_state(f2)["ok"],
		"forged partial-as-total refused")
	var f3: Dictionary = exported.duplicate(true)
	f3["mappings"]["forged"] = {
		"surface": "tile_rendering",
		"source": "tile:12,40,13",
		"target": "glyph:second",
		"kind": "one_to_one", "key": "position",
		"totality": "total", "variant": "mapped",
		"repairers": []}
	check(not Owner.import_state(f3)["ok"],
		"forged two-target save refused")
	var f4: Dictionary = exported.duplicate(true)
	f4["mappings"]["m1"]["target"] = ""
	check(not Owner.import_state(f4)["ok"],
		"forged mapped no target refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-62-01-F16-2-34-correspondence"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_34_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_34_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
