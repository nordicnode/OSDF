extends SceneTree
## Prompt 12.55 gate. PASS PARTIAL naming
## VERIFY-34.2-scale.
const Owner = preload("res://scripts/cascade_offscreen_fidelity.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["temperature_toggle",
			"weather_toggle",
			"caveins_toggle",
			"walking_spreads_spatter_dwf_no",
			"walking_spreads_spatter_adv_yes",
			"show_flow_amounts_no",
			"cave_collapse_pause_recenter",
			"caught_in_flames_combat_report",
			"strange_rain_snow_announcement",
			"flounder_in_liquid_announcement",
			"current_weather_announcement",
			"weather_becomes_announcements"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["smoke_cascade_class_evidenced",
			"contaminant_cascade_class_evidenced",
			"camera_fidelity_rule_evidenced",
			"reveal_catchup_burst_evidenced",
			"unloaded_tile_grain_evidenced",
			"aggregation_pooling_evidenced",
			"conservation_equation_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 35 or c["hazards"] != 3:
		fails.append("census 35/3")
	if c["impossible"] != 10:
		fails.append("impossible 10")
	var befores := {}
	for cascade_class in Owner.CLASSES:
		for transition in Owner.TRANSITIONS:
			var r: Dictionary = Owner.row(
				cascade_class, transition)
			if not r["ok"]:
				fails.append("row ok " + cascade_class
					+ " " + transition)
				continue
			for f in ["grain_before", "grain_after",
					"cadence_tier",
					"materialisation_trigger",
					"dematerialisation_trigger",
					"loss_ledger",
					"count_individual_boundary",
					"conservation_equation",
					"fields", "observable"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			befores[r["grain_before"]] = true
			if r["template"].find("70.26") < 0:
				fails.append("template cited")
			if r["cadence_tier"].find("14.37") < 0:
				fails.append("cadence cited")
			if r["conservation_equation"].find(
					"total heat") < 0 \
					or r["conservation_equation"].find(
					"total fluid volume") < 0:
				fails.append("conserved quantities")
			if r["impossible"] and \
					r["grain_after"].find(
					"absent cascade class") < 0:
				fails.append("absent printed "
					+ r["key"])
			var res: Dictionary = Owner.resolve(
				cascade_class, transition)
			if res["two_representations_one_member"] \
					or res["observation_changes_tuple"]:
				fails.append("dual grain/observation")
			if res["outcome_depends_on_camera"] \
					or res["reveal_catchup_burst"] \
					or res["mass_heat_appears_at_boundary"]:
				fails.append("hazard fired " + r["key"])
	if befores.size() != 7:
		fails.append("no inherited grain rule")
	# Check legs: identical seeded fire and
	# flood fixtures camera on, away and
	# unrevealed, staged across a grain
	# boundary with marked tiles.
	var on: Dictionary = Owner.row(
		"temperature", "camera_on")
	var away: Dictionary = Owner.row(
		"temperature", "camera_away")
	if away["grain_after"].find(
			"identical outcomes to camera on") < 0:
		fails.append("camera invariant fire")
	if on["grain_after"].find(
			"identical grain to camera away") < 0:
		fails.append("camera invariant grain")
	var flood: Dictionary = Owner.row(
		"fluids_flow_display", "unrevealed")
	if flood["grain_after"].find(
			"simulated identically while unrevealed") < 0:
		fails.append("unrevealed flood identical")
	var reveal: Dictionary = Owner.row(
		"cave_ins", "reveal")
	if reveal["materialisation_trigger"].find(
			"catch-up burst refused") < 0:
		fails.append("no reveal catch-up")
	var boundary: Dictionary = Owner.row(
		"temperature", "grain_boundary_crossing")
	if boundary["dematerialisation_trigger"].find(
			"mass or heat appearing at a grain boundary refused") < 0:
		fails.append("boundary conservation")
	var smoke: Dictionary = Owner.row(
		"smoke", "camera_on")
	if not smoke["impossible"]:
		fails.append("smoke absent class")
	var contam: Dictionary = Owner.row(
		"contaminant", "reveal")
	if not contam["impossible"]:
		fails.append("contaminant absent")
	for h in ["outcome_depends_on_camera_position",
			"reveal_catchup_burst",
			"mass_heat_appears_at_boundary"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "camera_on")["ok"]:
		fails.append("unknown class")
	if Owner.row("weather", "bogus")["ok"]:
		fails.append("unknown transition")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_55_gate PASS PARTIAL census 35 VERIFY-34.2-scale")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
