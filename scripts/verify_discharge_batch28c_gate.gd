extends SceneTree
## Discharge batch 28 slice C gate PASS PARTIAL: manager/work-order
## UNKNOWNs measured in staged genuine scene
## manager-validation-frequency-idlers (DF 0.47.05 + DFHack r8).
## PARTIAL: office-visit validation path at/above threshold was not
## observed in staging (no ManageWorkOrders job generated); instant-
## validation eligibility, condition-add frequency and idler counting
## are measured.
const R = preload("res://scripts/r16_pinned_constants.gd")
const P = preload("res://scripts/unit_list_precedence.gd")
func _init() -> void:
	var fails: Array = []
	# Condition-add auto-frequency: OneTime -> Daily (restarts if
	# completed, conditions checked daily), others unchanged.
	if not R.condition_add_frequency_known(): fails.append("condition-add known")
	if R.condition_add_frequency(0) != 1: fails.append("condition-add OneTime->Daily")
	for f in [1, 2, 3, 4]:
		if R.condition_add_frequency(f) != f: fails.append("condition-add keeps %d" % f)
	# Five-state frequency enum, not v50 nine; +/- cycle wraps.
	if R.FREQUENCY_STATES != 5: fails.append("frequency states 5")
	if R.FREQUENCY_NAMES != ["OneTime", "Daily", "Monthly", "Seasonally", "Yearly"]:
		fails.append("frequency names")
	if R.frequency_cycle(0, 1) != 1 or R.frequency_cycle(4, 1) != 0 \
			or R.frequency_cycle(0, -1) != 4 or R.frequency_cycle(1, -1) != 0:
		fails.append("frequency cycle")
	if R.frequency_label(0, false) != "One-time order": fails.append("label onetime")
	if R.frequency_label(0, true) != "One-time order, conditions checked daily":
		fails.append("label onetime cond")
	if R.frequency_label(1, true) != "Restarts if completed, conditions checked daily":
		fails.append("label daily cond")
	if R.frequency_label(1, false) != "Restarts if completed, checked daily":
		fails.append("label daily no cond")
	if R.frequency_label(4, true) != "Restarts if completed, conditions checked yearly":
		fails.append("label yearly")
	# Validation threshold/cycle measured at pop 7 and 19.
	if R.MANAGER_VALIDATION_THRESHOLD != 20: fails.append("threshold 20")
	if not R.manager_instant_validation(7) or not R.manager_instant_validation(19) \
			or R.manager_instant_validation(20):
		fails.append("instant validation threshold")
	if R.MANAGER_VALIDATION_CYCLE_TICKS_APPROX < 1500 \
			or R.MANAGER_VALIDATION_CYCLE_TICKS_APPROX > 1800:
		fails.append("validation cycle approx")
	# Idler counting: adult citizens No Job only.
	if not R.idler_count_rule_known(): fails.append("idler rule known")
	var crew := [
		{"species": "dwarf", "faction": "fortress", "state": "Idle"},
		{"species": "human", "faction": "fortress", "state": "Idle"},
		{"species": "dwarf", "faction": "fortress", "state": "Idle", "child": true},
		{"species": "dwarf", "faction": "fortress", "state": "Idle", "baby": true},
		{"species": "dwarf", "faction": "visitor", "state": "Idle"},
		{"species": "cat", "faction": "fortress", "state": "Idle"},
		{"species": "dwarf", "faction": "fortress", "state": "Drink", "job_id": 3},
		{"species": "dwarf", "faction": "fortress", "state": "Sleep", "job_id": 4},
	]
	if P.idle_count(crew) != 2:
		fails.append("idler count adult citizens only got %d" % P.idle_count(crew))
	# Live wiring in simulation.
	var sim := FileAccess.get_file_as_string("res://scripts/simulation.gd")
	if "R16Owner.condition_add_frequency" not in sim \
			or "add_work_order_condition" not in sim:
		fails.append("live wiring condition-add")
	if fails.is_empty():
		print("verify_discharge_batch28c_gate PASS PARTIAL manager frequency idlers")
		quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
