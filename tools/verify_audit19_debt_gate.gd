extends SceneTree
## Audit19 PARTIAL debt gate PASS PARTIAL.
## Welcome wrap exact; fruit prints exact shipped raws.
## Audit19d broad undulating relief vs staged genuine hist
## (modal=surface_z): forest -1/0/+1 4.9/58.5/36.6 slope1
## 12.34 ramp 4.46; grassland 3.6/88.8/7.6 slope 3.02 ramp
## 3.46; desert 28.0/45.2/26.8 slope 2.12 ramp 3.69 saguaro
## tree 0.06; tundra flat. Slope dz only 0/+-1. Flora % vs
## staged. PARTIAL: one staged site per biome (census4
## pending), heightfield/crown shape interim.
const Intro = preload("res://scripts/fortress_intro.gd")
const Glyph = preload("res://scripts/glyph_table.gd")

func _init() -> void:
	var fails: Array = []
	var lines := Intro.body_lines("Tosid Tishis", "hyenas", "Nishthosbut", "Tradedrilled", 190, 196)
	if lines.size() != 5: fails.append("welcome 5 lines")
	if lines.size() > 0 and not lines[0].ends_with("glory of"): fails.append("welcome para1 break")
	if lines.size() > 2 and not lines[2].ends_with("before winter"): fails.append("welcome para2 break")
	if lines.size() > 3 and not lines[3].begins_with("entombs"): fails.append("welcome para2 line2")
	# Fruit prints: plum magenta % 120k-200k, apple bright red,
	# flowers 60k-119999, leaves yellow 210k / bright red 240k.
	var plum: Dictionary = Glyph.tree_print(31, 150000)
	if int(plum["glyph"]) != 37 or int(plum["fg"]) != CP437.MAGENTA: fails.append("plum fruit magenta %")
	var apple: Dictionary = Glyph.tree_print(32, 150000)
	if int(apple["glyph"]) != 37 or int(apple["fg"]) != CP437.LIGHT_RED: fails.append("apple fruit bright red %")
	var flower: Dictionary = Glyph.tree_print(31, 90000)
	if int(flower["glyph"]) != 5 or int(flower["fg"]) != CP437.WHITE: fails.append("plum flower white")
	if int(Glyph.tree_print(31, 220000)["fg"]) != CP437.YELLOW: fails.append("fruit leaves yellow autumn")
	if int(Glyph.tree_print(31, 250000)["fg"]) != CP437.LIGHT_RED: fails.append("fruit leaves bright red autumn")
	var straw: Dictionary = Glyph.tree_print(2, 150000)
	if int(straw["glyph"]) != 37 or int(straw["fg"]) != CP437.LIGHT_RED: fails.append("strawberry fruit")
	# Relief + ponds census on default embark world.
	var sim = Simulation.new(1337, {"primary_biome": "temperate_grassland", "embark_blocks_x": 4, "embark_blocks_y": 4})
	var w = sim.world
	var hill_top := 0
	var hill_wall2 := 0
	var pond := 0
	var rim := 0
	var fruit_trees := 0
	for y in range(w.height):
		for x in range(w.width):
			var i2: int = w.idx(x, y, w.surface_z + 2)
			if w.shape[i2] == SimWorld.SHAPE_FLOOR or w.shape[i2] == SimWorld.SHAPE_RAMP: hill_top += 1
			if w.shape[i2] == SimWorld.SHAPE_WALL: hill_wall2 += 1
			var i0: int = w.idx(x, y, w.surface_z)
			if w.fluid_type[i0] == SimWorld.F_WATER and w.biome_id[i0] != SimWorld.BIOME_RIVERBANK: pond += 1
			if w.material[i0] == SimWorld.M_SOIL or w.material[i0] == SimWorld.M_YELLOW_SAND: rim += 1
			if w.flora[i0] >= 31 and w.flora[i0] <= 36: fruit_trees += 1
	# Relief: genuine staged range 3 levels total, mostly one step.
	var max_ground := 0
	var trees_n := 0
	var species_n := {}
	for y2 in range(w.height):
		for x2 in range(w.width):
			for z2 in range(w.depth - 1, w.surface_z - 1, -1):
				var ii: int = w.idx(x2, y2, z2)
				if w.shape[ii] == SimWorld.SHAPE_FLOOR or w.shape[ii] == SimWorld.SHAPE_RAMP:
					max_ground = maxi(max_ground, z2 - w.surface_z); break
			var fl2: int = w.flora[w.idx(x2, y2, w.surface_z)]
			if GlyphTable.is_flora_tree(fl2):
				trees_n += 1; species_n[fl2] = int(species_n.get(fl2, 0)) + 1
	print("CENSUS max_ground=", max_ground, " trees=", trees_n, " species=", species_n)
	if max_ground > 2: fails.append("relief exceeds 3 levels")
	# Species shares near-equal (staged 117-141 of 982, willow 59).
	for sp in species_n:
		if int(sp) != 8 and trees_n > 0 and float(species_n[sp]) / float(trees_n) > 0.22:
			fails.append("species share too high " + str(sp))
	# Native surnames, no English compounds.
	for sn in Simulation.SURNAMES:
		for eng in ["Iron", "Stone", "Deep", "Copper", "Granite", "Oak", "Amber", "Slate", "Gold", "Coal", "pick", "beard", "delve", "vein", "helm", "hall", "cask", "hammer", "forge", "hearth"]:
			if str(sn).contains(eng): fails.append("english surname " + str(sn))
	# Relief hist/slope/ramp + flora vs staged genuine (audit19d).
	for biome in ["dense_forest", "desert", "temperate_grassland", "tundra"]:
		var sim2 = Simulation.new(1337, {"primary_biome": biome, "embark_blocks_x": 4, "embark_blocks_y": 4})
		var w2 = sim2.world
		var cols2: float = float(w2.width * w2.height)
		var tr2 := 0; var sap2 := 0; var sh2 := 0; var ramps2 := 0; var adj_trunks := 0; var grass2 := 0
		var grounds2 := {}
		var hist2 := {}
		for y3 in range(w2.height):
			for x3 in range(w2.width):
				var gz3: int = w2.surface_z
				for z3 in range(w2.depth - 1, w2.surface_z - 10, -1):
					var ii3: int = w2.idx(x3, y3, z3)
					if w2.shape[ii3] == SimWorld.SHAPE_FLOOR or w2.shape[ii3] == SimWorld.SHAPE_RAMP:
						gz3 = z3; break
				grounds2[y3 * w2.width + x3] = gz3
				hist2[gz3 - w2.surface_z] = int(hist2.get(gz3 - w2.surface_z, 0)) + 1
				if w2.shape[w2.idx(x3, y3, gz3)] == SimWorld.SHAPE_RAMP: ramps2 += 1
				if w2.material[w2.idx(x3, y3, gz3)] == SimWorld.M_GRASS: grass2 += 1
				var fl3: int = w2.flora[w2.idx(x3, y3, gz3)]
				if GlyphTable.is_flora_tree(fl3):
					tr2 += 1
					if x3 + 1 < w2.width and GlyphTable.is_flora_tree(w2.flora[w2.idx(x3 + 1, y3, gz3)]): adj_trunks += 1
				elif fl3 == SimWorld.FLORA_SAPLING: sap2 += 1
				elif fl3 != SimWorld.FLORA_NONE: sh2 += 1
		var slope1 := 0; var slope2 := 0; var pairs := 0
		for y4 in range(w2.height):
			for x4 in range(w2.width):
				for d4 in [[1, 0], [0, 1]]:
					var nx4: int = x4 + d4[0]; var ny4: int = y4 + d4[1]
					if nx4 >= w2.width or ny4 >= w2.height: continue
					pairs += 1
					var dz4: int = absi(int(grounds2[ny4 * w2.width + nx4]) - int(grounds2[y4 * w2.width + x4]))
					if dz4 == 1: slope1 += 1
					elif dz4 >= 2: slope2 += 1
		var hp := func(lvl: int) -> float: return 100.0 * float(hist2.get(lvl, 0)) / cols2
		var slope_pct: float = 100.0 * slope1 / pairs
		var ramp_pct: float = 100.0 * ramps2 / cols2
		var tp: float = 100.0 * tr2 / cols2; var sp: float = 100.0 * sap2 / cols2; var shp: float = 100.0 * sh2 / cols2
		print("CENSUS ", biome, " hist-1/0/+1/+2=", snappedf(hp.call(-1), 0.1), "/", snappedf(hp.call(0), 0.1), "/",
			snappedf(hp.call(1), 0.1), "/", snappedf(hp.call(2), 0.1), " slope1%=", snappedf(slope_pct, 0.01),
			" ramp%=", snappedf(ramp_pct, 0.01), " tree%=", snappedf(tp, 0.01), " sap%=", snappedf(sp, 0.01),
			" shrub%=", snappedf(shp, 0.01), " grass%=", snappedf(100.0 * grass2 / cols2, 0.01), " adj_trunks=", adj_trunks)
		if slope2 > 0: fails.append(biome + " slope dz>=2 (genuine none)")
		if biome == "dense_forest":
			var f_levels: int = hist2.size()
			if f_levels <= 3 and hp.call(0) > 70.0:
				if hp.call(0) > 90.0: fails.append("forest census5 modal 84.27: " + str(hp.call(0)))
			elif f_levels <= 3:
				if hp.call(-1) < 3.5 or hp.call(-1) > 6.5: fails.append("forest hist-1 vs staged 4.9: " + str(hp.call(-1)))
				if hp.call(0) < 54.0 or hp.call(0) > 63.0: fails.append("forest hist0 vs staged 58.5: " + str(hp.call(0)))
				if hp.call(1) < 32.0 or hp.call(1) > 41.0: fails.append("forest hist+1 vs staged 36.6: " + str(hp.call(1)))
			elif f_levels < 5 or hp.call(0) < 40.0:
				fails.append("forest range7 variant modal=surface: levels=" + str(f_levels) + " hist0=" + str(hp.call(0)))
			if slope_pct < 10.5 or slope_pct > 14.0: fails.append("forest slope1% vs staged 11.40-12.34: " + str(slope_pct))
			if ramp_pct < 3.0 or ramp_pct > 6.5: fails.append("forest ramp% vs staged 4.46/5.73: " + str(ramp_pct))
			if tp < 2.6 or tp > 3.5: fails.append("forest tree% vs staged 3.04: " + str(tp))
			if sp < 3.8 or sp > 5.6: fails.append("forest sapling% vs staged 4.63: " + str(sp))
			if shp < 7.2 or shp > 9.8: fails.append("forest shrub% vs staged 8.54: " + str(shp))
			if adj_trunks > 0: fails.append("adjacent trunks (spacing): " + str(adj_trunks))
		elif biome == "desert":
			if hist2.size() <= 3 and hp.call(0) < 60.0:
				if hp.call(-1) < 24.0 or hp.call(-1) > 32.0: fails.append("desert hist-1 vs staged 28.0: " + str(hp.call(-1)))
				if hp.call(0) < 41.0 or hp.call(0) > 50.0: fails.append("desert hist0 vs staged 45.2: " + str(hp.call(0)))
				if hp.call(1) < 22.0 or hp.call(1) > 31.0: fails.append("desert hist+1 vs staged 26.8: " + str(hp.call(1)))
			elif hist2.size() <= 3 and (hp.call(0) < 80.0 or hp.call(0) > 93.0):
				fails.append("desert census5 modal 87.27: " + str(hp.call(0)))
			elif hist2.size() < 4 and hp.call(0) < 60.0: fails.append("desert range5 variant levels=" + str(hist2.size()))
			if slope_pct < 1.4 or slope_pct > 4.0: fails.append("desert slope1% vs staged 1.50-3.49: " + str(slope_pct))
			if tr2 <= 0: fails.append("desert saguaro must exist (staged 0.06% cols)")
			if tp > 0.25: fails.append("desert tree% vs staged 0.06: " + str(tp))
			if shp < 0.35 or shp > 0.85: fails.append("desert shrub% vs staged 0.59: " + str(shp)) # audit19h scale fix
			var dgrass: float = 100.0 * grass2 / cols2
			if dgrass < 24.0 or dgrass > 38.0: fails.append("desert Hot grass% vs staged 31.2-31.5: " + str(dgrass))
		elif biome == "temperate_grassland":
			if hist2.size() <= 3:
				if hp.call(-1) < 2.0 or hp.call(-1) > 5.5: fails.append("grassland hist-1 vs staged 3.6: " + str(hp.call(-1)))
				if hp.call(0) < 84.0 or hp.call(0) > 93.0: fails.append("grassland hist0 vs staged 88.8: " + str(hp.call(0)))
				if hp.call(1) < 4.5 or hp.call(1) > 11.0: fails.append("grassland hist+1 vs staged 7.6: " + str(hp.call(1)))
			elif hist2.size() < 4: fails.append("grassland range5 variant levels=" + str(hist2.size()))
			if slope_pct < 2.4 or slope_pct > 4.2: fails.append("grassland slope1% vs staged 2.79-3.68: " + str(slope_pct))
			if tp < 0.35 or tp > 0.8: fails.append("grassland tree% vs staged 0.54: " + str(tp))
			if shp < 0.8 or shp > 1.7: fails.append("grassland shrub% vs staged 1.15: " + str(shp))
		else: # tundra staged flat, zero trees
			if hp.call(0) < 99.9: fails.append("tundra relief must be flat 1 level, hist0=" + str(hp.call(0)))
			if tr2 != 0: fails.append("tundra trees must be zero, staged")
	# Site distribution: forest relief range varies by seed
	# (staged 3 and 7), pstdev in census band, slope dz<=1.
	var ranges_seen := {}
	for sd in [1, 2, 3, 4, 5, 6, 7, 8]:
		var sim3 = Simulation.new(sd, {"primary_biome": "dense_forest", "embark_blocks_x": 2, "embark_blocks_y": 2})
		var w3 = sim3.world
		var lo3 := 99; var hi3 := -99; var sum3 := 0.0; var sq3 := 0.0; var n3 := 0
		for y5 in range(w3.height):
			for x5 in range(w3.width):
				for z5 in range(w3.depth - 1, w3.surface_z - 10, -1):
					var sh5: int = w3.shape[w3.idx(x5, y5, z5)]
					if sh5 == SimWorld.SHAPE_FLOOR or sh5 == SimWorld.SHAPE_RAMP:
						var g5: int = z5 - w3.surface_z
						lo3 = mini(lo3, g5); hi3 = maxi(hi3, g5)
						sum3 += g5; sq3 += g5 * g5; n3 += 1; break
		var mean3: float = sum3 / maxi(n3, 1)
		var pstdev3: float = sqrt(maxf(sq3 / maxi(n3, 1) - mean3 * mean3, 0.0))
		ranges_seen[hi3 - lo3 + 1] = true
		print("CENSUS forest seed=", sd, " range=", hi3 - lo3 + 1, " pstdev=", snappedf(pstdev3, 0.01))
		if pstdev3 < 0.3 or pstdev3 > 1.35: fails.append("forest pstdev out of census band seed " + str(sd) + ": " + str(pstdev3))
	if ranges_seen.size() < 2: fails.append("forest relief range must vary by site: " + str(ranges_seen))
	# Contour wall cell: forest soil wall face = 177 fg12 bg6
	# (audit20 batch B genuine orange-brown material contour,
	# bright-red on brown; supersedes audit19 177 fg4 bg6).
	var sim4 = Simulation.new(1337, {"primary_biome": "dense_forest", "embark_blocks_x": 4, "embark_blocks_y": 4})
	var w4 = sim4.world
	var r4 = FortressRenderer.new()
	var contour_ok := 0; var contour_bad := 0
	for y6 in range(w4.height):
		for x6 in range(w4.width):
			for z6 in [w4.surface_z, w4.surface_z - 1]:
				var i6: int = w4.idx(x6, y6, z6)
				if w4.shape[i6] == SimWorld.SHAPE_WALL and w4.material[i6] == SimWorld.M_SOIL and w4.is_revealed_idx(i6):
					var c6: Array = r4._sample_tile_glyph(sim4, x6, y6, z6, false)
					if int(c6[0]) == 177 and int(c6[1]) == CP437.LIGHT_RED and int(c6[2]) == CP437.BROWN: contour_ok += 1
					elif int(c6[2]) == CP437.BLACK: contour_bad += 1
	print("CENSUS contour forest ok=", contour_ok, " olive_black=", contour_bad)
	if contour_ok <= 0: fails.append("forest contour 177/12/6 cells present")
	if contour_bad > 0: fails.append("olive-on-black contour remains: " + str(contour_bad))
	# Desert Warm flora collapse (census5 temp59: grass 11.79,
	# shrub 0.25) vs Hot (census3/4: grass ~31, shrub ~0.6).
	for pair in [[18.0, "warm"], [36.0, "hot"]]:
		var dp := {"embark_blocks_x": 4, "embark_blocks_y": 4, "world_seed": 1337,
			"primary_biome": "desert",
			"local_map": {"primary_biome_id": 11, "secondary_biome_id": 12,
				"temp_c": float(pair[0]), "river_kind": "none", "flora_scale": 1.0,
				"hill_fraction": 0.2, "alignment": "neutral"}}
		var dw = SimWorld.new(dp); dw.generate(SeededRng.new(1337, 1))
		var dcols: float = float(dw.width * dw.height)
		var dgr := 0; var dsh := 0; var dtr := 0
		for dy7 in range(dw.height):
			for dx7 in range(dw.width):
				var gz7: int = dw.surface_z
				for z7 in range(dw.depth - 1, dw.surface_z - 10, -1):
					var sh7: int = dw.shape[dw.idx(dx7, dy7, z7)]
					if sh7 == SimWorld.SHAPE_FLOOR or sh7 == SimWorld.SHAPE_RAMP:
						gz7 = z7; break
				if dw.material[dw.idx(dx7, dy7, gz7)] == SimWorld.M_GRASS: dgr += 1
				var fl7: int = dw.flora[dw.idx(dx7, dy7, gz7)]
				if GlyphTable.is_flora_tree(fl7): dtr += 1
				elif fl7 != SimWorld.FLORA_NONE: dsh += 1
		print("CENSUS desert ", pair[1], " grass%=", snappedf(100.0 * dgr / dcols, 0.01),
			" shrub%=", snappedf(100.0 * dsh / dcols, 0.01), " tree%=", snappedf(100.0 * dtr / dcols, 0.01))
		if pair[1] == "warm":
			if 100.0 * dgr / dcols < 9.0 or 100.0 * dgr / dcols > 15.0: fails.append("desert Warm grass% vs staged 11.79: " + str(100.0 * dgr / dcols))
			if 100.0 * dsh / dcols < 0.1 or 100.0 * dsh / dcols > 0.45: fails.append("desert Warm shrub% vs staged 0.25: " + str(100.0 * dsh / dcols))
		else:
			if 100.0 * dgr / dcols < 27.0 or 100.0 * dgr / dcols > 36.0: fails.append("desert Hot grass% vs staged ~31: " + str(100.0 * dgr / dcols))
			if 100.0 * dsh / dcols < 0.35 or 100.0 * dsh / dcols > 0.8: fails.append("desert Hot shrub% vs staged ~0.6: " + str(100.0 * dsh / dcols))
	# Modal view black plateau interior share (genuine census2
	# forest modal cell 32/0/1/0 = 30.35% cols; lower ground
	# beside it dots, contour band separate).
	var black_modal := 0
	for y8 in range(w4.height):
		for x8 in range(w4.width):
			var c8: Array = r4._sample_tile_glyph(sim4, x8, y8, w4.surface_z, false)
			if int(c8[0]) == CP437.G_SPACE and int(c8[2]) == CP437.BLACK: black_modal += 1
	var black_pct: float = 100.0 * black_modal / float(w4.width * w4.height)
	# Black at surface_z = plateau interior share (columns with
	# ground above surface, minus contour faces). Genuine census2
	# modal view black 30.35% at hist+1 36.6%; seed1337 forest is
	# the 7-level variant (most ground above surface_z), so the
	# invariant is black ~= above-surface share, pure blank.
	var above4 := 0
	for y9 in range(w4.height):
		for x9 in range(w4.width):
			for z9 in range(w4.depth - 1, w4.surface_z, -1):
				var sh9: int = w4.shape[w4.idx(x9, y9, z9)]
				if sh9 == SimWorld.SHAPE_FLOOR or sh9 == SimWorld.SHAPE_RAMP:
					above4 += 1; break
	var above_pct: float = 100.0 * above4 / float(w4.width * w4.height)
	print("CENSUS forest surface black%=", snappedf(black_pct, 0.01), " above%=", snappedf(above_pct, 0.01))
	if black_pct > above_pct + 2.0 or black_pct < above_pct - 14.0:
		fails.append("forest plateau black% vs above-share: " + str(black_pct) + "/" + str(above_pct))
	# Rect position relief input wired embark->profile (staged
	# controls same tile rect moved range 2->9, repeat identical).
	var main_src: String = FileAccess.get_file_as_string("res://scripts/main.gd")
	if not main_src.contains('"rect_x": int(embark_site_state.get("loc_x"'):
		fails.append("embark rect_x not passed to local map profile")
	var lm_src: String = FileAccess.get_file_as_string("res://scripts/local_map_fields.gd")
	if not lm_src.contains('rect_x * 2246822519'):
		fails.append("rect position not in relief draw seed")
	# World-field relief honoured: drawn range/pstdev must
	# reach generated terrain (audit19h; template shares used
	# to ignore both). Desert range7/pstdev1.10, forest
	# range5/pstdev0.89 via local_map.
	for rp in [[11, 7, 1.10, "desert"], [9, 5, 0.89, "forest"]]:
		var rparams := {"embark_blocks_x": 4, "embark_blocks_y": 4,
			"world_seed": 1337, "primary_biome": str(rp[3]),
			"local_map": {"primary_biome_id": int(rp[0]),
				"secondary_biome_id": 12 if int(rp[0]) == 11 else 1,
				"temp_c": 20.0, "river_kind": "none", "flora_scale": 1.0,
				"hill_fraction": 0.2, "alignment": "neutral",
				"relief_range": int(rp[1]), "relief_pstdev": float(rp[2])}}
		var rw = SimWorld.new(rparams); rw.generate(SeededRng.new(1337, 1))
		var rlo := 99; var rhi := -99; var rsum := 0.0; var rsq := 0.0; var rn := 0
		for ry10 in range(rw.height):
			for rx10 in range(rw.width):
				for rz10 in range(rw.depth - 1, rw.surface_z - 10, -1):
					var rsh: int = rw.shape[rw.idx(rx10, ry10, rz10)]
					if rsh == SimWorld.SHAPE_FLOOR or rsh == SimWorld.SHAPE_RAMP:
						var rg: int = rz10 - rw.surface_z
						rlo = mini(rlo, rg); rhi = maxi(rhi, rg)
						rsum += rg; rsq += rg * rg; rn += 1; break
		var rmean: float = rsum / maxi(rn, 1)
		var rpst: float = sqrt(maxf(rsq / maxi(rn, 1) - rmean * rmean, 0.0))
		print("CENSUS relief honoured ", rp[3], " range=", rhi - rlo + 1,
			" want=", rp[1], " pstdev=", snappedf(rpst, 0.01), " want=", rp[2])
		if rhi - rlo + 1 < int(rp[1]) - 1:
			fails.append("relief range not honoured " + str(rp[3]) + ": " + str(rhi - rlo + 1))
		if absf(rpst - float(rp[2])) > 0.3:
			fails.append("relief pstdev not honoured " + str(rp[3]) + ": " + str(rpst))
	# Camp/river forced modal shrunk to wagon+channel.
	var sw_src: String = FileAccess.get_file_as_string("res://scripts/sim_world.gd")
	if sw_src.contains("absi(fx - camp_x) + absi(fy - camp_y) <= 13"):
		fails.append("camp forced-modal radius 13 remains")
	if not sw_src.contains("absi(fx - camp_x) + absi(fy - camp_y) <= 5"):
		fails.append("camp forced-modal radius 5 missing")
	print("CENSUS hill_top2=", hill_top, " hill_wall2=", hill_wall2, " pond=", pond, " soil_sand=", rim, " fruit_trees=", fruit_trees)
	if pond <= 0: fails.append("murky ponds present")
	if rim <= 0: fails.append("soil/sand rims present")
	if fails.is_empty():
		print("PASS PARTIAL audit19 debt gate")
		quit(0)
	else:
		for f in fails: print("FAIL ", f)
		quit(1)
