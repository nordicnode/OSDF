extends SceneTree
## Prompt 4.12 gate PASS PARTIAL: minimap masking census
## complete, aggregation and readout hidden-invariant,
## transitions same beat, live renderer underground
## grey mass with single yellow X.
const Owner := preload("res://scripts/minimap_masking.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 8, "class census 8")
	for r in rows:
		for k in ["entity", "knower", "surface", "timing", "grade",
				"as_of", "staleness", "naming", "verdict", "form"]:
			check(r.has(k) and str(r[k]) != "", "predicate field " + k)
		check("VRF-4.12-minimap-masking" in r["verify"], "verify row")
		check("interim" in r["label"] and "non-classic" in r["label"], "interim")
		check("light grey" in r["genuine_pins"], "genuine pin")
	# Withholding rows never draw the hidden thing.
	check(Owner.cell("unrevealed_terrain")["verdict"] == "masked_grey", "unrevealed grey")
	check(Owner.cell("fluid_unrevealed")["verdict"] == "masked_grey", "fluid unrevealed grey")
	for c in ["undiscovered_creature", "discovered_creature", "designation"]:
		check(Owner.cell(c)["verdict"] == "not_drawn", c)
	check(Owner.cell("revealed_terrain")["verdict"] == "drawn", "revealed drawn")
	check(Owner.cell("overlay")["verdict"] == "marker_only", "overlay marker only")
	check(Owner.cell("nonsense").is_empty(), "unknown class refused")
	# Aggregation: hidden minority changes nothing.
	for hidden in [[0, 0], [1, 0], [0, 1], [99, 99]]:
		check(Owner.aggregate(true, "grass", hidden[0], hidden[1]) == "grass",
			"aggregate revealed hidden-invariant " + str(hidden))
		check(Owner.aggregate(false, "grass", hidden[0], hidden[1]) == "masked_grey",
			"aggregate unrevealed grey " + str(hidden))
	# Readout: masked contents never named.
	check(Owner.readout(false, "known", "hidden ambusher") == "", "masked readout empty")
	check(Owner.readout(true, "known", "hidden ambusher") == "known", "known readout only")
	# Transitions flip exactly at event tick, same beat.
	for t in range(90, 111):
		var expect := "revealed_form" if t >= 100 else "masked_grey"
		check(Owner.cell_at(t, 100, "masked_grey", "revealed_form") == expect,
			"flip tick " + str(t))
	check(Owner.hazards().size() == 4, "hazards 4")
	# Live renderer leg: underground minimap is grey mass,
	# exactly one yellow X, at 200x75.
	var sim = Simulation.new(1337)
	var r = FortressRenderer.new()
	var grid = TerminalGrid.new()
	grid.size = Vector2(200 * TerminalGrid.BASE_CELL_W, 75 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	sim.camera.z = clampi(sim.world.surface_z - 3, 0, sim.world.depth - 1)
	r.render(grid, sim, {"mode": "main", "paused": true})
	var rect: Rect2i = r.minimap_rect
	var lgray := 0
	var xs := 0
	var total := 0
	for y in range(rect.position.y, rect.position.y + rect.size.y):
		for x in range(rect.position.x, rect.position.x + rect.size.x):
			var i: int = y * grid.cols + x
			total += 1
			if grid._bgs[i] == CP437.LGRAY:
				lgray += 1
			if grid._glyphs[i] == CP437.G_X_UPPER and grid._fgs[i] == CP437.YELLOW:
				xs += 1
	print("underground minimap lgray ", lgray, "/", total, " X ", xs)
	check(total > 0 and lgray > total / 2, "underground grey mass")
	check(xs == 1, "single yellow X")
	if fails == 0:
		print("verify_prompt_4_12_gate PASS PARTIAL VRF-4.12-minimap-masking")
	else:
		print("verify_prompt_4_12_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
