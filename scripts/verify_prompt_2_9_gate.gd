extends SceneTree

## Prompt 2.9 gate: tile identity through digging,
## construction, collapse and fluid occupation.
## Self-test plus staged in-memory sequence/pool legs,
## PARTIAL naming VERIFY-37.15-identity. No fixture
## files written; no player save touched.

const Owner := preload(
	"res://scripts/tile_identity_continuity.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _ref(ref_class: String, coord: Array,
		epoch: int = 0) -> Dictionary:
	return {"class": ref_class, "coord": coord,
		"epoch": epoch}


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"], " impossible=",
		v["impossible"], " transitions=",
		v["transitions"], " reference_classes=",
		v["reference_classes"])
	var c: Dictionary = Owner.census()
	check(c["template"] == "70.29", "template cite 70.29")
	check(c["host_cite"] == "2", "host cite 2")
	check(c["registers_cite"] == "140.17/444.14",
		"registers cite")
	check(int(v["rows"]) == 42, "42 rows 7x6")
	check(int(v["impossible"]) == 1,
		"1 impossible printed (fluid_pool x "
		+ "smooth_engrave)")

	# Code-token diffs against shipped tile flags.
	var world_src := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	for token in ["const FLAG_REVEALED := 1 << 0",
			"const FLAG_CONSTRUCTED := 1 << 3"]:
		check(world_src.contains(token),
			"world token exists " + token)

	var tile := [10, 10, 5]

	# Denotations printed per class, never assumed from
	# storage shape.
	check(Owner.row_for("mine", "designation")
		["denotation"] == "material_anchored",
		"designation material-anchored")
	check(Owner.row_for("mine", "note")
		["denotation"] == "coordinate_anchored",
		"note coordinate-anchored")
	check(Owner.row_for("mine", "fluid_pool")
		["denotation"] == "lineage_following",
		"pool lineage-following")
	check(Owner.row_for("mine", "path_cache")
		["denotation"] == "lineage_following",
		"path cache lineage-following")

	# Hazard 1: designation never executes on
	# replacement material.
	var d := Owner.resolve(_ref("designation", tile),
		"construct", tile)
	check(bool(d["ok"])
		and d["fate"] == "drop_with_notice",
		"construct over designation drops with notice")
	check(Owner.can_execute_designation(0, 0),
		"designation executes in its own epoch")
	check(not Owner.can_execute_designation(0, 1),
		"replacement construction epoch refuses "
		+ "designation execution")
	check(Owner.resolve(_ref("designation", tile),
		"mine", tile)["fate"] == "tombstone",
		"mining the designated tile tombstones it")
	check(Owner.resolve(_ref("designation", tile),
		"flood_drain", tile)["fate"] == "follow",
		"flooding follows, blocked not retargeted")
	check(Owner.resolve(_ref("designation", tile),
		"collapse", tile)["fate"] == "drop_with_notice",
		"collapse drops designation with notice")

	# Negative control: neighbouring identical material
	# inherits nothing.
	var neighbour := [11, 10, 5]
	check(not bool(Owner.resolve(
		_ref("designation", neighbour), "mine",
		tile)["ok"]),
		"neighbour designation does not resolve here")
	check(not bool(Owner.resolve(
		_ref("note", neighbour), "mine", tile)["ok"]),
		"neighbour note does not resolve here")

	# Note/zone/waypoint coordinate fates.
	for t in Owner.TRANSITIONS:
		check(Owner.resolve(_ref("note", tile), t,
			tile)["fate"] == "follow",
			"note follows " + t)
	check(Owner.resolve(_ref("zone_stockpile", tile),
		"construct", tile)["fate"]
		== "drop_with_notice",
		"zone tile built over drops as shown "
		+ "membership change")
	check(Owner.resolve(_ref("zone_stockpile", tile),
		"mine", tile)["fate"] == "follow",
		"zone membership follows mining")
	check(Owner.resolve(_ref("patrol_waypoint", tile),
		"collapse", tile)["fate"]
		== "drop_with_notice",
		"collapsed waypoint drops, never moves")
	check(Owner.resolve(_ref("patrol_waypoint", tile),
		"flood_drain", tile)["fate"] == "follow",
		"flooded waypoint stands, route revalidates")

	# Hazard 3: path cache tombstones on every
	# passability transition, follows smoothing.
	for t in ["mine", "construct", "deconstruct",
			"collapse", "flood_drain", "freeze_thaw"]:
		check(Owner.resolve(_ref("path_cache", tile),
			t, tile)["fate"] == "tombstone",
			"path cache tombstones on " + t)
	check(Owner.resolve(_ref("path_cache", tile),
		"smooth_engrave", tile)["fate"] == "follow",
		"path cache follows smoothing")
	check(Owner.path_cache_valid(3, 3),
		"cache valid at its passability epoch")
	check(not Owner.path_cache_valid(3, 4),
		"cache invalid after passability epoch change")

	# Unrowed and impossible refusals.
	check(not bool(Owner.resolve(
		_ref("bogus_class", tile), "mine", tile)["ok"]),
		"unrowed reference class refused")
	check(not bool(Owner.resolve(
		_ref("note", tile), "bogus_transition",
		tile)["ok"]),
		"unrowed transition refused")
	check(not bool(Owner.resolve(
		_ref("fluid_pool", tile), "smooth_engrave",
		tile)["ok"]),
		"impossible pool x smooth refused")

	# Sequence composition: designated, noted, zoned
	# tile mined, constructed over, collapsed, flooded.
	var seq := ["mine", "construct", "collapse",
		"flood_drain"]
	var sd := Owner.apply_sequence(
		_ref("designation", tile), seq, tile)
	check(bool(sd["ok"]) and sd["fate"] == "tombstone"
		and bool(sd["terminal"]),
		"designation sequence ends tombstoned, "
		+ "never resurrects")
	var sn := Owner.apply_sequence(
		_ref("note", tile), seq, tile)
	check(bool(sn["ok"]) and sn["fate"] == "follow"
		and int(sn["epoch"]) == 3,
		"note follows whole sequence, epoch 3 after "
		+ "mine/construct/collapse")
	var sz := Owner.apply_sequence(
		_ref("zone_stockpile", tile), seq, tile)
	check(bool(sz["ok"])
		and sz["fate"] == "drop_with_notice",
		"zone membership drops at construct and stands")
	var sp := Owner.apply_sequence(
		_ref("path_cache", tile), seq, tile)
	check(bool(sp["ok"]) and sp["fate"] == "tombstone",
		"path cache tombstones at first transition")

	# Hazard 2: pool merge survivor both orders, tie,
	# attachments.
	var pool_a := {"id": 7, "volume": 30,
		"contaminant_amount": 6, "temperature": 10000,
		"flow": 2}
	var pool_b := {"id": 9, "volume": 50,
		"contaminant_amount": 5, "temperature": 10180,
		"flow": 3}
	var m1 := Owner.merge_pools(pool_a, pool_b)
	var m2 := Owner.merge_pools(pool_b, pool_a)
	check(bool(m1["ok"]) and int(m1["survivor_id"]) == 9
		and int(m1["tombstoned_id"]) == 7,
		"larger pool survives merge")
	check(m1["survivor_id"] == m2["survivor_id"]
		and m1["tombstoned_id"] == m2["tombstoned_id"],
		"merge survivor order-independent")
	check(int(m1["volume"]) == 80
		and int(m1["contaminant_amount"]) == 11
		and int(m1["flow"]) == 5
		and int(m1["temperature_weighted_total"])
			== 10000 * 30 + 10180 * 50,
		"merge attachments sum/volume-weight exact")
	var tie := Owner.merge_pools(
		{"id": 9, "volume": 40}, {"id": 7, "volume": 40})
	check(int(tie["survivor_id"]) == 7
		and int(tie["tombstoned_id"]) == 9,
		"merge tie to lower pool id")
	check(not bool(Owner.merge_pools(
		{"id": 1, "volume": 0}, pool_b)["ok"]),
		"zero-volume merge refused")

	# Pool split: heir keeps id, anchor re-points,
	# attachments copy by concentration, volume conserved.
	var merged := {"id": 9, "volume": 80,
		"contaminant_amount": 11, "temperature": 10090,
		"flow": 5}
	var split := Owner.split_pool(merged, [
		{"volume": 50, "contains_anchor": false},
		{"volume": 30, "contains_anchor": true}], 20)
	check(bool(split["ok"])
		and int(split["heir_index"]) == 0,
		"largest fragment is split heir")
	check(int(split["fragments"][0]["id"]) == 9
		and int(split["fragments"][1]["id"]) == 20,
		"heir keeps pool id, other fragment forks "
		+ "fresh id")
	check(int(split["anchor_pool_id"]) == 20,
		"reference re-points to anchor fragment, "
		+ "not whichever pool was kept")
	check(int(split["fragments"][1]
		["contaminant_numerator"]) == 11 * 30
		and int(split["fragments"][1]
			["contaminant_denominator"]) == 80,
		"split attachments copy by concentration exact")
	check(not bool(Owner.split_pool(merged, [
		{"volume": 50}, {"volume": 20}], 20)["ok"]),
		"split not conserving volume refused")
	# Merge then split returns the reference to the pool
	# the rows name: anchor fragment of the survivor.
	var split2 := Owner.split_pool(merged, [
		{"volume": 30, "contains_anchor": true},
		{"volume": 50, "contains_anchor": false}], 30)
	check(int(split2["anchor_pool_id"]) == 30
		and int(split2["fragments"][1]["id"]) == 9,
		"merge-then-split anchor follows its fragment")

	# Freeze/thaw keeps pool identity.
	check(Owner.resolve(_ref("fluid_pool", tile),
		"freeze_thaw", tile)["fate"] == "follow",
		"pool identity persists through ice phase")

	# Staged save/load: constructed flag (successor
	# occupant) survives verbatim in stored form.
	var w = SimWorld.new({"embark_blocks_x": 1,
		"embark_blocks_y": 1})
	var z: int = w.surface_z
	var ti: int = w.idx(10, 10, z)
	w.tile_flags[ti] = w.tile_flags[ti] \
		| SimWorld.FLAG_CONSTRUCTED
	var w2 = SimWorld.deserialize(w.serialize())
	check(w2 != null, "deserialize")
	if w2 != null:
		check((w2.tile_flags[ti]
			& SimWorld.FLAG_CONSTRUCTED) != 0,
			"constructed successor flag verbatim "
			+ "after load")

	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("\nID: VERIFY-37.15-identity\n") == 1,
		"register row once")

	if fails == 0:
		print("PROMPT_2_9_GATE PASS PARTIAL ",
			"VERIFY-37.15-identity")
	else:
		print("PROMPT_2_9_GATE FAIL fails=", fails)
	quit(0 if fails == 0 else 1)
