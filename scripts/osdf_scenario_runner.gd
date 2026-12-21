extends SceneTree
## OSDF counterpart of the genuine DFHack scenario library
## (~/workspace/df-recreation/scenarios). Same scenario ids, equivalent
## staging/assertions/readbacks against OSDF's own Simulation, stage
## screenshots paired by tag with the genuine sequence
## (01-loaded/02-setup/03-mid-advance/04-advanced/05-verify).
## Honesty: PASS = the equivalent assertions held in OSDF. It is not
## a FULL parity claim; visual/mechanical diff vs genuine stays
## PARTIAL per scenario page. BLOCKED = no equivalent OSDF surface
## yet, stated, never faked.
## Usage: godot --headless --path . --script scripts/osdf_scenario_runner.gd -- <id> <outdir> [advance_ticks]

var sim: Simulation
var sid: String = ""
var outdir: String = ""
var checks_pass: int = 0
var checks_fail: int = 0
var blocked_reason: String = ""
var focus := Vector3i(-1, -1, -1)

func check(name: String, ok: bool, detail: String = "") -> void:
	if ok:
		checks_pass += 1
		print("OSDF-SCENARIO PASS ", name, (" :: " + detail) if detail != "" else "")
	else:
		checks_fail += 1
		print("OSDF-SCENARIO FAIL ", name, (" :: " + detail) if detail != "" else "")

func eq(name: String, got: Variant, want: Variant) -> void:
	check(name, got == want, "got=%s want=%s" % [str(got), str(want)])

func ge(name: String, got: int, want: int) -> void:
	check(name, got >= want, "got=%d want>=%d" % [got, want])

func note(text: String) -> void:
	print("OSDF-SCENARIO NOTE ", text)

func citizens() -> Array:
	var out: Array = []
	for c in sim.creatures:
		if str(c.get("faction", "")) in ["citizen", "fortress"] and bool(c.get("alive", true)):
			out.append(c)
	return out

func advance(ticks: int) -> void:
	for i in ticks:
		sim.step_tick()

func shot(tag: String) -> void:
	if outdir == "":
		return
	CP437.init_palette()
	InitConfig.init_config()
	if focus.x >= 0:
		sim.camera.x = clampi(focus.x - 38, 0, maxi(0, sim.world.width - 76))
		sim.camera.y = clampi(focus.y - 11, 0, maxi(0, sim.world.height - 22))
		sim.camera.z = clampi(focus.z, 0, sim.world.depth - 1)
	var grid = TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	grid.set_font_atlas(TerminalGrid.ATLAS_PATH, false)
	var r = FortressRenderer.new()
	sim.camera.menu_arrangement = CameraState.ARRANGEMENT_MAP_ONLY
	r.render(grid, sim, {"mode": "main", "paused": true, "cursor_x": focus.x, "cursor_y": focus.y, "cursor_active": focus.x >= 0})
	var img := Image.create_empty(80 * TerminalGrid.BASE_CELL_W,
		25 * TerminalGrid.BASE_CELL_H, false, Image.FORMAT_RGBA8)
	img.fill(Color.BLACK)
	for y in 25:
		for x in 80:
			var cell: Dictionary = grid.get_resolved_cell(x, y)
			grid.blit_cell_to_image(img, x, y, int(cell.get("glyph", 32)),
				int(cell.get("fg", 7)), int(cell.get("bg", 0)))
	img.resize(img.get_width() * 2, img.get_height() * 2, Image.INTERPOLATE_NEAREST)
	var path := outdir.path_join("%s-osdf-%s.png" % [sid, tag])
	var err := img.save_png(path)
	note("shot %s err=%d" % [tag, err])
	grid.free()

func _init() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() < 2:
		printerr("usage: <id> <outdir> [advance_ticks] | --batch <listfile> <outdir>")
		quit(2)
		return
	CP437.init_palette()
	InitConfig.init_config()
	if args[0] == "--batch":
		outdir = args[2]
		var worst := 0
		for line in FileAccess.get_file_as_string(args[1]).split("\n"):
			var parts := line.strip_edges().split(" ")
			if parts.size() < 1 or parts[0] == "":
				continue
			var code := _run_one(parts[0], int(parts[1]) if parts.size() > 1 else 600)
			if code != 0 and worst == 0:
				worst = code
		quit(worst)
		return
	outdir = args[1]
	quit(_run_one(args[0], int(args[2]) if args.size() > 2 else 600))

func _run_one(p_sid: String, advance_ticks: int) -> int:
	sid = p_sid
	checks_pass = 0
	checks_fail = 0
	blocked_reason = ""
	focus = Vector3i(-1, -1, -1)
	sim = Simulation.new(1337)
	var cits := citizens()
	if not cits.is_empty():
		focus = Vector3i(int(cits[0].get("x", 96)), int(cits[0].get("y", 96)),
			int(cits[0].get("z", sim.world.surface_z)))
	shot("01-loaded")
	var handled := _dispatch(advance_ticks)
	if not handled:
		blocked_reason = "no OSDF equivalent mapping yet for " + sid
	if blocked_reason != "":
		print("OSDF-SCENARIO BLOCKED ", sid, " :: ", blocked_reason)
		print("OSDF-SCENARIO RESULT id=%s verdict=BLOCKED checks=%d failures=%d tick=%d" % [sid, checks_pass + checks_fail, checks_fail, sim.tick])
		return 3
	shot("05-verify")
	var verdict := "PASS" if checks_fail == 0 and checks_pass > 0 else "FAIL"
	print("OSDF-SCENARIO RESULT id=%s verdict=%s checks=%d failures=%d tick=%d" % [sid, verdict, checks_pass + checks_fail, checks_fail, sim.tick])
	return 0 if verdict == "PASS" else 1

## Returns true when a mapping exists. Mappings live in
## osdf_scenario_cases.gd so this core stays small.
func _dispatch(advance_ticks: int) -> bool:
	var cases = load("res://scripts/osdf_scenario_cases.gd").new()
	cases.runner = self
	return cases.run(sid, advance_ticks)
