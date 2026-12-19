extends SceneTree

## Prompt 2.5 gate: revealed-content freshness.
## Self-test plus staged in-memory reveal-seal-change
## legs, PARTIAL naming VRF-2.5-revealed-freshness.
## No fixture files are written and no player save,
## gamelog, legends or records are touched.

const Owner := preload(
	"res://scripts/revealed_content_freshness.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func cell_key(c: Dictionary) -> String:
	return "%d/%d/%d" % [int(c["glyph"]), int(c["fg"]),
		int(c["bg"])]


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census classes=", v["classes"],
		" channels=", v["channels"])
	var census: Dictionary = Owner.census()
	for row in census["classes"]:
		var src := FileAccess.get_file_as_string(
			"res://" + String(row[8]))
		check(src.contains(String(row[9])),
			"class code path exists " + String(row[0]))
		check(Owner.freshness_of(String(row[1])) == "live",
			"class live " + String(row[1]))
		check(Owner.freeze_refused(String(row[1])),
			"freeze refused " + String(row[1]))
	check(Owner.freshness_of("unrowed-class") == "",
		"unrowed class inherits nothing")
	check(Owner.freeze_refused("unrowed-class"),
		"unrowed class freeze refused")
	for ch in ["direct sight", "adjacency",
			"designation work", "announcement",
			"save and reload", "unentitled channel"]:
		check(Owner.snapshot_refresh_refused(ch),
			"snapshot refresh refused " + ch)
	check(Owner.second_revealed_state_refused(),
		"second revealed state refused")
	check(Owner.load_refresh_refused(),
		"load refresh/resurrect refused")

	# Staged legs: revealed tile, sealed by fiat (no
	# re-observation event exists in this harness),
	# changed unseen per class, rendered live.
	CP437.init_palette()
	InitConfig.init_config()
	var sim = Simulation.new(1337)
	var rend = FortressRenderer.new()
	var w = sim.world
	var x: int = w.camp_x + 6
	var y: int = w.camp_y
	var z: int = w.surface_z
	var ti: int = w.idx(x, y, z)
	w.reveal_tile(x, y, z)
	w.shape[ti] = SimWorld.SHAPE_FLOOR
	w.material[ti] = SimWorld.M_GRANITE
	w.flora[ti] = SimWorld.FLORA_NONE
	w.fluid_type[ti] = SimWorld.F_NONE
	w.fluid_depth[ti] = 0
	w.designation[ti] = SimWorld.DF_NONE
	w.tile_items.erase(ti)
	w.tile_creatures.erase(ti)
	w.tile_buildings.erase(ti)
	w.tile_vapors.erase(ti)
	var ui := {}
	var base: Dictionary = rend.resolve_map_tile_visual(
		sim, x, y, z, ui)
	# Terrain changed unseen renders live.
	w.shape[ti] = SimWorld.SHAPE_WALL
	var wall: Dictionary = rend.resolve_map_tile_visual(
		sim, x, y, z, ui)
	check(cell_key(wall) != cell_key(base),
		"terrain change live on revealed tile")
	w.shape[ti] = SimWorld.SHAPE_FLOOR
	check(cell_key(rend.resolve_map_tile_visual(
		sim, x, y, z, ui)) == cell_key(base),
		"terrain revert live, no frozen wall")
	# Fluid changed unseen renders live, level by level.
	w.fluid_type[ti] = SimWorld.F_WATER
	w.fluid_depth[ti] = 3
	var wet: Dictionary = rend.resolve_map_tile_visual(
		sim, x, y, z, ui, false, false)
	w.fluid_type[ti] = SimWorld.F_MAGMA
	var magma: Dictionary = rend.resolve_map_tile_visual(
		sim, x, y, z, ui, false, false)
	check(cell_key(wet) != cell_key(base)
		and cell_key(magma) != cell_key(wet),
		"fluid type/depth live on revealed tile")
	w.fluid_type[ti] = SimWorld.F_NONE
	w.fluid_depth[ti] = 0
	check(cell_key(rend.resolve_map_tile_visual(
		sim, x, y, z, ui)) == cell_key(base),
		"fluid drained live, no frozen level")
	# Item arriving/leaving unseen renders live.
	var item: Dictionary = sim.spawn_item("boulder",
		"gate boulder", SimWorld.M_GRANITE, x, y, z)
	var with_item: Dictionary = rend.resolve_map_tile_visual(
		sim, x, y, z, ui)
	check(cell_key(with_item) != cell_key(base),
		"item arrival live on revealed tile")
	w.remove_item_occupant(x, y, z, int(item["id"]))
	check(cell_key(rend.resolve_map_tile_visual(
		sim, x, y, z, ui)) == cell_key(base),
		"item departure live, no frozen item")
	# Designation set/cleared renders live in
	# designation view.
	w.designation[ti] = SimWorld.DF_DIG
	var desig: Dictionary = rend.resolve_map_tile_visual(
		sim, x, y, z, ui, false, true)
	check(cell_key(desig) != cell_key(base),
		"designation live on revealed tile")
	w.designation[ti] = SimWorld.DF_NONE
	check(cell_key(rend.resolve_map_tile_visual(
		sim, x, y, z, ui, false, true)) == cell_key(base),
		"designation cleared live, no frozen overlay")
	# Creature entering/leaving revealed-but-sealed
	# tile renders live.
	var creature: Dictionary = sim.spawn_creature(
		"dwarf", "Gate Dwarf", "Miner", "fortress",
		"citizen", Vector3i(x, y, z))
	var with_creature: Dictionary = \
		rend.resolve_map_tile_visual(sim, x, y, z, ui)
	check(cell_key(with_creature) != cell_key(base),
		"creature entry live on revealed tile")
	w.remove_creature_occupant(x, y, z,
		int(creature["id"]))
	check(cell_key(rend.resolve_map_tile_visual(
		sim, x, y, z, ui)) == cell_key(base),
		"creature departure live, no frozen creature")

	# Negative assertion: an unrevealed tile changed
	# unseen leaks nothing; noise is content-blind.
	var uz: int = w.surface_z - 3
	var ux := 13
	var uy := 13
	var ui2: int = w.idx(ux, uy, uz)
	w.shape[ui2] = SimWorld.SHAPE_FLOOR
	w.material[ui2] = SimWorld.M_GRANITE
	w.tile_flags[ui2] = w.tile_flags[ui2] \
		& ~SimWorld.FLAG_REVEALED
	var hidden1: Dictionary = rend.resolve_map_tile_visual(
		sim, ux, uy, uz, ui)
	w.material[ui2] = SimWorld.M_GOLD_ORE
	w.fluid_type[ui2] = SimWorld.F_MAGMA
	w.fluid_depth[ui2] = 7
	var hidden2: Dictionary = rend.resolve_map_tile_visual(
		sim, ux, uy, uz, ui)
	check(cell_key(hidden1) == cell_key(hidden2),
		"unrevealed change leaks nothing")
	var rec: Dictionary = w.get_inspected_tile_record(
		ux, uy, uz)
	check(bool(rec.get("hidden", false))
		and not str(rec).contains("Gold"),
		"negative assertion: no ore string unrevealed")

	# Save/load: no snapshot field exists to refresh
	# or vanish; flag and contents restore as saved.
	w.fluid_type[ti] = SimWorld.F_WATER
	w.fluid_depth[ti] = 5
	w.designation[ti] = SimWorld.DF_DIG
	var data: Dictionary = w.serialize()
	for key in data.keys():
		var k := String(key).to_lower()
		check(not k.contains("snapshot")
			and not k.contains("last_seen")
			and not k.contains("remembered"),
			"no snapshot save field " + k)
	var w2 = SimWorld.deserialize(data)
	check(w2 != null and w2.is_revealed(x, y, z)
		and w2.fluid_type[w2.idx(x, y, z)] == SimWorld.F_WATER
		and w2.fluid_depth[w2.idx(x, y, z)] == 5
		and w2.designation[w2.idx(x, y, z)] == SimWorld.DF_DIG,
		"load restores flag and live contents as saved")
	check(w2 != null and not w2.is_revealed(ux, uy, uz),
		"load resurrects no never-seen tile")

	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("\nID: VRF-2.5-revealed-freshness\n") == 1,
		"register row once")

	if fails == 0:
		print("PROMPT_2_5_GATE PASS PARTIAL ",
			"VRF-2.5-revealed-freshness")
	else:
		print("PROMPT_2_5_GATE FAIL fails=", fails)
	quit(0 if fails == 0 else 1)
