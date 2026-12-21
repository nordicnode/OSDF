extends SceneTree
## Discharge batch 28F gate PASS PARTIAL: FB trigger boundary/cadence,
## megabeast scheduling-vs-delivery. Genuine evidence: scenario
## forgotten-beast-trigger-boundary (PASS 7/0, 10 seasons) + fb*-probe logs.
## >= vs > at exactly 50000, cavern-discovery requirement, exact cadence
## probability and megabeast delivery AND-vs-OR remain UNKNOWN.
const R19 = preload("res://scripts/r19_pinned_constants.gd")
const R18 = preload("res://scripts/r18_pinned_constants.gd")
func _init() -> void:
	var fails: Array = []
	if R19.FB_TRIGGER != [0, 0, 50000] or not R19.fb_gate(50000) or R19.fb_gate(49999) or not R19.fb_gate(60000): fails.append("fb gate")
	if R19.fb_boundary_exact_known() or R19.fb_cavern_discovery_known() or R19.fb_cadence_known() or R19.fb_announce_on_spawn(): fails.append("fb unknowns")
	if R18.BEAST_TRIGGERS["megabeast"] != [80, 10000, 100000]: fails.append("megabeast magnitudes")
	if R18.megabeast_and_or_known() or R18.megabeast_scheduling_gated() or R18.megabeast_delivery_and_or_known(): fails.append("megabeast unknowns")
	var sim := FileAccess.get_file_as_string("res://scripts/simulation.gd")
	if "R19Owner.fb_gate" not in sim: fails.append("live wiring")
	if "NOT on visibility" in sim: fails.append("announce drift")
	var cases := FileAccess.get_file_as_string("res://scripts/osdf_scenario_cases.gd")
	if "forgotten-beast-trigger-boundary" not in cases: fails.append("scenario case")
	if fails.is_empty(): print("verify_discharge_batch28f_gate PASS PARTIAL fb boundary cadence megabeast scheduling"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
