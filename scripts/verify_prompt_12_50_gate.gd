extends SceneTree
## Prompt 12.50 gate. PASS PARTIAL naming
## VERIFY-32.14-cascade-cleanup while open.
const Owner = preload("res://scripts/cascade_entity_cleanup.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["cave_collapse_pause_recenter",
			"magma_defaces_engraving_display",
			"engraving_melts_display",
			"citizen_death_ucr",
			"caught_in_flames_ucr_only",
			"flounder_in_liquid_adventure_only",
			"building_destroyed_display",
			"temperature_default_yes",
			"caveins_default_yes",
			"stone_melt_11500", "metal_melt_12768",
			"wood_ignite_10508_heatdam_10250"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["waterlogged_surface_evidenced",
			"drowned_recovered_surface_evidenced",
			"entity_fate_evidenced",
			"cleanup_order_evidenced",
			"damaged_expiry_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 15 or c["damaged"] != 5 \
			or c["hazards"] != 4:
		fails.append("census 15/5/4")
	var fates := {}
	for entity_class in Owner.CLASSES:
		for cascade in Owner.CASCADES:
			var r: Dictionary = Owner.row(
				entity_class, cascade)
			if not r["ok"]:
				fails.append("row ok " + entity_class
					+ " " + cascade)
				continue
			for f in ["entry_state", "terminal_fate",
					"cleanup", "cleanup_owner",
					"id_verdict", "observable"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			fates[r["terminal_fate"]] = true
			for ref in ["jobs", "claims", "lists",
					"relationships", "inventories",
					"schedules"]:
				if r["cleanup"].find(ref) < 0:
					fails.append("cleanup class "
						+ ref + " " + r["key"])
			if r["id_verdict"].find("20.21") < 0:
				fails.append("id cited " + r["key"])
			var res: Dictionary = Owner.resolve(
				entity_class, cascade)
			if res["residue_inherits_reference"]:
				fails.append("residue inherits")
			if res["id_reused"]:
				fails.append("id reused")
			if res["silent_resurrection"]:
				fails.append("silent resurrection")
			if res["destroyed"] \
					and res["original_live_claimable"]:
				fails.append("duplication " + r["key"])
	if fates.size() < 12:
		fails.append("no inherited fate rule")
	# Fluid rows: schedule and room classes
	# not applicable with reason printed.
	for cascade in Owner.CASCADES:
		var r: Dictionary = Owner.row(
			"fluid_contaminant", cascade)
		if r["cleanup"].find(
				"schedules: not applicable") < 0:
			fails.append("fluid schedule n/a")
		if r["cleanup"].find(
				"room and zone assignments: not applicable") < 0:
			fails.append("fluid room n/a")
	# Occupant rows separate death,
	# incapacitation and escape.
	for cascade in Owner.CASCADES:
		var r: Dictionary = Owner.row(
			"occupant", cascade)
		for fate in ["death", "incapacitation",
				"escape"]:
			if r["terminal_fate"].find(fate) < 0:
				fails.append("occupant fate " + fate)
	# Residue rows cease live claimable.
	for key in [["construction", "fire"],
			["item", "fire"], ["plant", "fire"]]:
		var r: Dictionary = Owner.row(key[0], key[1])
		if r["terminal_fate"].find(
				"ceases to exist as a live") < 0:
			fails.append("ceases claimable " + r["key"])
	# Damaged lifecycle.
	for k in Owner.DAMAGED.keys():
		var d: Dictionary = Owner.damaged_row(k)
		for f in ["entry_trigger", "expiry",
				"lawful_references", "observable"]:
			if String(d[f]).is_empty():
				fails.append("damaged tuple " + f)
	for k in ["waterlogged", "drowned_recovered"]:
		if Owner.damaged_row(k)["expiry"].find(
				"absence") < 0:
			fails.append("absence expiry " + k)
	if Owner.damaged_row("heatdam")["expiry"].find(
			"14.34") < 0:
		fails.append("heatdam degradation cited")
	# Check legs: occupant outcomes.
	var death: Dictionary = Owner.resolve_occupant(
		"death")
	if death["assignment_retained"] \
			or death["job_retained"]:
		fails.append("death releases all")
	for outcome in ["incapacitated", "escaped"]:
		var o: Dictionary = Owner.resolve_occupant(
			outcome)
		if not o["assignment_retained"] \
				or o["job_retained"]:
			fails.append("survivor refs " + outcome)
	for h in ["duplication_by_cleanup_omission",
			"residue_inherits_claim",
			"job_targets_ash",
			"damaged_state_no_expiry"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "fire")["ok"]:
		fails.append("unknown class")
	if Owner.row("item", "bogus")["ok"]:
		fails.append("unknown cascade")
	if Owner.damaged_row("bogus")["ok"]:
		fails.append("unknown damaged")
	if Owner.resolve_occupant("bogus")["ok"]:
		fails.append("unknown outcome")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_50_gate PASS PARTIAL census 15 VERIFY-32.14-cascade-cleanup")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
