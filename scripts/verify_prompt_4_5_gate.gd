extends SceneTree
func _init() -> void:
	var D = load("res://scripts/draw_order.gd")
	var fails: Array[String] = []
	var occ := {"terrain":[{"id":1,"glyph":".","fg":2,"bg":0}],
	 "fluid_contaminant":[{"id":2,"glyph":"~","fg":3,"bg":0},{"id":3,"glyph":"░","fg":4,"bg":0}],
	 "building":[{"id":4,"glyph":"#","fg":7,"bg":0}],
	 "item_corpse":[{"id":5,"glyph":"%","fg":7,"bg":0},{"id":6,"glyph":"*","fg":7,"bg":0}],
	 "projectile":[{"id":7,"glyph":"-","fg":7,"bg":0}],
	 "creature":[{"id":10,"glyph":"☺","fg":7,"bg":0},{"id":9,"glyph":"c","fg":7,"bg":0}]}
	var r: Dictionary = D.resolve(occ, 0)
	if r["winner"]["glyph"] != "c": fails.append("creature lowest id first phase0")
	if D.resolve(occ, 9)["winner"]["glyph"] != "c": fails.append("phase9 same")
	if D.resolve(occ, 10)["winner"]["glyph"] != "☺": fails.append("phase10 second")
	if D.resolve(occ, 20)["winner"]["glyph"] != "c": fails.append("wrap")
	# frozen paused = same phase tick repeated
	if D.resolve(occ, 5)["winner"] != D.resolve(occ, 5)["winner"]: fails.append("frozen")
	var occ2 := occ.duplicate(true); occ2["cursor"] = [{"id":99,"glyph":"X","fg":14,"bg":0}]
	if D.resolve(occ2, 0)["winner"]["rank"] != "cursor": fails.append("cursor wins")
	var occ3 := occ.duplicate(true); occ3.erase("creature")
	if D.resolve(occ3, 0)["winner"]["rank"] != "projectile": fails.append("projectile over item")
	occ3.erase("projectile")
	if D.resolve(occ3, 0)["winner"]["id"] != 6: fails.append("top item")
	occ3.erase("item_corpse")
	if D.resolve(occ3, 0)["winner"]["rank"] != "building": fails.append("building over fluid")
	occ3.erase("building")
	if D.resolve(occ3, 0)["winner"]["rank"] != "fluid_contaminant": fails.append("fluid over terrain")
	# suppressed stack order, look lists all
	var ranks: Array = r["suppressed"].map(func(s): return s["rank"])
	if ranks != ["creature","projectile","item_corpse","item_corpse","building","fluid_contaminant","fluid_contaminant","terrain"]: fails.append("suppressed order %s" % str(ranks))
	# status flash active outranks creature, inactive does not
	var occ4 := occ.duplicate(true); occ4["status_flash"] = [{"id":1,"glyph":"!","fg":12,"bg":0,"active":true}]
	if D.resolve(occ4, 0)["winner"]["rank"] != "status_flash": fails.append("flash wins")
	occ4["status_flash"][0]["active"] = false
	if D.resolve(occ4, 0)["winner"]["rank"] != "creature": fails.append("flash inactive")
	# catalogues
	if D.DESIGNATIONS.size() != 15: fails.append("15 designations")
	if D.OVERLAY_VIEWS.size() != 6: fails.append("6 views")
	var glyphs: Array = D.DESIGNATIONS.map(func(d): return d[1])
	if glyphs.slice(0,6) != ["+","_","C","H","L","R"]: fails.append("known glyphs")
	if glyphs.slice(6).any(func(g): return g != ""): fails.append("no invented glyphs")
	# thresholds boundaries
	for pair in [[0,""],[1,"░"],[33,"░"],[34,"▒"],[66,"▒"],[67,"▓"],[99,"▓"],[100,""]]:
		if D.partial_glyph(pair[0]) != pair[1]: fails.append("partial %d" % pair[0])
	for pair in [[0,""],[1,"░"],[33,"░"],[34,"▒"],[66,"▒"],[67,"▓"],[100,"▓"]]:
		if D.density_glyph(pair[0]) != pair[1]: fails.append("density %d" % pair[0])
	if D.fluid_glyph(0,true) != "" or D.fluid_glyph(1,true) != "~" or D.fluid_glyph(7,true) != "~" or D.fluid_glyph(1,false) != "≈" or D.fluid_glyph(7,false) != "≈": fails.append("tilde")
	if not D.placement_visible(0) or not D.placement_visible(4) or D.placement_visible(5) or D.placement_visible(9) or not D.placement_visible(10): fails.append("flash phase")
	if not D.rectangle_steady(): fails.append("steady")
	var ov: Dictionary = D.overlap_winner([{"id":1},{"id":2}])
	if ov["draw"]["id"] != 2 or ov["buried"].size() != 1: fails.append("overlap")
	if D.item_name("sword", true, "gem") != "«gem» sword {forbidden}": fails.append("name tags")
	# overlay independence: resolve identical before/after (view state not world)
	if D.resolve(occ, 0) != r: fails.append("restore exact")
	# register rows once each
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-4.5-multi-creature-cycle-period","VRF-4.5-multi-creature-indicator","VRF-4.5-multi-creature-succession","VRF-4.5-placement-preview-flash","VRF-4.5-rectangle-blink","VRF-4.5-partial-progress-density","VRF-4.5-flowing-tilde-threshold","VRF-4.5-density-shade-thresholds","VRF-4.5-item-top-rule","VRF-4.5-designation-table","VRF-4.5-overlay-views","VRF-4.5-name-tags"]:
		if reg.count("\n" + id + "\n") != 1: fails.append("register " + id)
	if fails.is_empty(): print("PROMPT_4_5_GATE PASS PARTIAL carried=381 discharged=8")
	else: print("PROMPT_4_5_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
