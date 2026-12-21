extends SceneTree
## Discharge batch 28 slice D gate PASS PARTIAL: well draw ticks,
## soap per-wash draw, rot/wither timers, pressure-plate defaults/
## fluid band edges measured in staged genuine scenes
## well-draw-timing (6/0), soap-wash-draw (7/0),
## pressure-plate-fluid-bands (29/0), rot-wither-timers.
## PARTIAL: soap scaling formula and rot/wither onset cadence remain
## UNKNOWN; measured values below are staged-scene facts, not formulae.
const R10 = preload("res://scripts/r10_pinned_constants.gd")
const R16 = preload("res://scripts/r16_pinned_constants.gd")
const R17 = preload("res://scripts/r17_pinned_constants.gd")
func _init() -> void:
	var fails: Array = []
	# Well: descent 10/z, ascent 110/z, travel 120/z (149 vs 749).
	if R10.WELL_BUCKET_DESCENT_TICKS_PER_Z != 10: fails.append("well descent")
	if R10.WELL_BUCKET_ASCENT_TICKS_PER_Z != 110: fails.append("well ascent")
	if R10.well_draw_ticks(1) != 120 or R10.well_draw_ticks(6) != 720: fails.append("well draw ticks")
	if R10.well_draw_ticks(6) - R10.well_draw_ticks(1) != 600: fails.append("well draw diff")
	# Soap: dimension 150, measured wash draw 54, formula unknown.
	if R17.SOAP_DIMENSION != 150: fails.append("soap dimension")
	if R17.SOAP_WASH_DRAW_MEASURED != 54: fails.append("soap wash draw")
	if R17.soap_per_wash_known(): fails.append("soap formula must stay unknown")
	# Plate defaults + inclusive fluid edges.
	if R17.PLATE_DEFAULT_UNIT != [50000, 200000]: fails.append("plate unit default")
	if R17.PLATE_DEFAULT_WATER != [1, 7] or R17.PLATE_DEFAULT_MAGMA != [1, 7]: fails.append("plate fluid defaults")
	if R17.PLATE_DEFAULT_TRACK != [1, 2000]: fails.append("plate track default")
	var flags := R17.plate_default_flags()
	if flags["units"] or flags["citizens"] or flags["water"] or flags["magma"] or flags["track"] or not flags["resets"]:
		fails.append("plate default flags")
	if R17.PLATE_STATE_IDLE != 0 or R17.PLATE_STATE_TRIGGERED != 101: fails.append("plate states")
	if R17.plate_fluid_triggers(2, 3, 5) or not R17.plate_fluid_triggers(3, 3, 5) \
			or not R17.plate_fluid_triggers(5, 3, 5) or R17.plate_fluid_triggers(6, 3, 5):
		fails.append("water band inclusive")
	if R17.plate_fluid_triggers(1, 2, 4) or not R17.plate_fluid_triggers(2, 2, 4) \
			or not R17.plate_fluid_triggers(4, 2, 4) or R17.plate_fluid_triggers(5, 2, 4):
		fails.append("magma band inclusive")
	if R17.PLATE_RESETTING_OPEN_DELAY != 0 or R17.PLATE_RESETTING_CLOSE_DELAY != 99:
		fails.append("plate reset delays")
	# Rot/wither: age rate pinned, onset still unknown.
	if R16.ITEM_AGE_TICKS_PER_UNIT != 10: fails.append("item age rate")
	if R16.GROUND_FOOD_ROT_SWEEP_BOUND_TICKS != 19981: fails.append("rot sweep bound")
	if not R16.barrel_protects_from_rot(): fails.append("barrel rot protection")
	if R16.wither_rot_timers_known(): fails.append("rot/wither period must stay unknown")
	var sim := FileAccess.get_file_as_string("res://scripts/simulation.gd")
	if "R10Owner.well_draw_ticks" not in sim or "R17Owner.plate_fluid_triggers" not in sim \
			or "R17Owner.SOAP_WASH_DRAW_MEASURED" not in sim or "plate_units" not in sim:
		fails.append("live wiring")
	if fails.is_empty(): print("verify_discharge_batch28d_gate PASS PARTIAL well soap rot wither plate"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
