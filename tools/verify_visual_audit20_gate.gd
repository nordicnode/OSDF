extends SceneTree
## Visual audit #20 fix batch A gate (PARTIAL): air rendering.
## Defects viewed in compare-34/35/39 (genuine top / OSDF bottom,
## same 1600x900 scale): +1 solid teal blob, +2 rectangular canopy
## blocks vs genuine irregular crowns, +6 dense green tops vs
## genuine sparse dark/red. Root causes fixed: (1) crown model was
## a near-full 7x7 square (lobe radius unconditional 3, occupancy
## 96-99% to corners, lvl5/6 tops equally filled) -- now sector
## lobes + notched ring + cut corners + thinning tops, with a
## second-candidate union so notches fall through to the next
## tree; (2) grassland census5-variant -1 relief share was a broad
## rank band = one contiguous dry basin (103 solid stipple cells
## at surface+1 in the camp viewport) -- now carved as fine
## depression patches, hist shares unchanged. Colour: spring
## green tops are genuine (staged forest +6 59/2 26.1%, 249/2
## 14.9%); autumn red comes from tree_print season raws, asserted
## below. PARTIAL: biome/season of the genuine audit20 capture
## (autumn/evil red-purple) differs from the default spring
## grassland embark, crown shape is still a hash model not real
## branch topology, no visual match claimed.
const Renderer = preload("res://scripts/fortress_renderer.gd")
const Glyph = preload("res://scripts/glyph_table.gd")

func _init() -> void:
	CP437.init_palette(); InitConfig.init_config()
	var fails: Array[String] = []
	# Crown shape census over synthetic trees: area, corner fill,
	# straight full-width edge rows, top thinning.
	for lvl in [1, 2, 6]:
		var area := 0.0
		var corner_fill := 0.0
		var full_edge := 0
		var n := 0
		for ty in range(0, 400, 7):
			for tx in range(0, 400, 7):
				n += 1
				var edge_cells := 0
				for dy in range(-3, 4):
					for dx in range(-3, 4):
						var occ: int = Renderer._crown_occ(tx, ty, dx, dy, lvl)
						var h: int = SimWorld._hash2d(tx * 16 + dx + 8, ty * 16 + dy + 8, 9203) % 100
						if occ > 0 and h < occ:
							area += 1.0
							if absi(dx) == 3 and absi(dy) == 3:
								corner_fill += 1.0
							if dy == -3:
								edge_cells += 1
				if edge_cells >= 7:
					full_edge += 1
		area /= n
		corner_fill /= (4.0 * n)
		print("AUDIT20 crown lvl", lvl, " area=", snappedf(area, 0.1),
			" corner_fill=", snappedf(corner_fill, 0.01),
			" full_edge_rows=", full_edge, "/", n)
		if lvl <= 2 and (area < 30.0 or area > 44.0):
			fails.append("crown lvl%d area vs irregular ~38: %s" % [lvl, area])
		if lvl == 6 and area > 26.0:
			fails.append("crown lvl6 top not sparse: " + str(area))
		if corner_fill > 0.35:
			fails.append("crown lvl%d corners squared: %s" % [lvl, corner_fill])
		if full_edge > n / 20:
			fails.append("crown lvl%d straight edge rows: %d/%d" % [lvl, full_edge, n])
	# Season colour: autumn deciduous red, spring green (raws).
	if int(Glyph.tree_print(1, 250000)["fg"]) != CP437.LIGHT_RED:
		fails.append("oak autumn leaves bright red")
	if int(Glyph.tree_print(1, 270001)["fg"]) != CP437.RED:
		fails.append("oak late-autumn leaves red")
	if int(Glyph.tree_print(1, 16800)["fg"]) != CP437.GREEN:
		fails.append("oak spring leaves green")
	# Teal blob: largest connected stipple component at
	# surface+1 in the camp viewport (was 103 cells, one blob).
	var sim = Simulation.new(1337, {"primary_biome": "temperate_grassland",
		"embark_blocks_x": 4, "embark_blocks_y": 4})
	var w = sim.world
	var r = FortressRenderer.new()
	sim.camera.x = w.camp_x - 60; sim.camera.y = w.camp_y - 40
	sim.camera.z = w.surface_z + 1
	var stip: Dictionary = {}
	for y in range(w.camp_y - 40, w.camp_y + 40):
		for x in range(w.camp_x - 60, w.camp_x + 60):
			var c: Array = r._sample_tile_glyph(sim, x, y, w.surface_z + 1, false)
			if int(c[0]) == CP437.G_SHADE_DARK and int(c[1]) == CP437.CYAN:
				stip[Vector2i(x, y)] = true
	var largest := 0
	var seen: Dictionary = {}
	for p in stip:
		if seen.has(p):
			continue
		var stack: Array = [p]
		seen[p] = true
		var size := 0
		while not stack.is_empty():
			var q: Vector2i = stack.pop_back()
			size += 1
			for d in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
				var nb: Vector2i = q + d
				if stip.has(nb) and not seen.has(nb):
					seen[nb] = true
					stack.append(nb)
		largest = maxi(largest, size)
	print("AUDIT20 stipple surface+1 viewport cells=", stip.size(),
		" largest_component=", largest)
	if largest > 40:
		fails.append("solid teal blob remains: largest stipple component " + str(largest))
	# Relief hist preserved after depression carve (census5 shares).
	var hist: Dictionary = {}
	for y2 in w.height:
		for x2 in w.width:
			var gz: int = w.surface_z
			for z2 in range(w.depth - 1, w.surface_z - 8, -1):
				var sh2: int = w.shape[w.idx(x2, y2, z2)]
				if sh2 == SimWorld.SHAPE_FLOOR or sh2 == SimWorld.SHAPE_RAMP:
					gz = z2; break
			hist[gz - w.surface_z] = int(hist.get(gz - w.surface_z, 0)) + 1
	var cols: float = float(w.width * w.height)
	var hp := func(l: int) -> float: return 100.0 * float(hist.get(l, 0)) / cols
	print("AUDIT20 grassland hist -1/0/+1/+2=",
		snappedf(hp.call(-1), 0.01), "/", snappedf(hp.call(0), 0.01), "/",
		snappedf(hp.call(1), 0.01), "/", snappedf(hp.call(2), 0.01))
	if hp.call(-1) < 0.5 or hp.call(-1) > 1.4:
		fails.append("grassland hist-1 vs census5 0.91: " + str(hp.call(-1)))
	if hp.call(0) < 66.0 or hp.call(0) > 73.0:
		fails.append("grassland hist0 vs census5 69.36: " + str(hp.call(0)))
	if fails.is_empty():
		print("verify_visual_audit20_gate PASS PARTIAL")
	else:
		for f in fails:
			print("FAIL ", f)
		print("verify_visual_audit20_gate FAIL")
	quit(0 if fails.is_empty() else 1)
