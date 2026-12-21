extends SceneTree
## Discharge batch 28 slice B gate PASS PARTIAL: training XP rates measured
## genuine 0.47.05 (scenario training-xp-rates, 2026-12-21). Exact
## per-action formula remains UNKNOWN; ranges are measured, not derived.
const R = preload("res://scripts/r18_pinned_constants.gd")
func _init() -> void:
	var fails: Array = []
	if R.SPARRING_MIN_WEAPON_SKILL != 1 or not R.sparring_gate(1, 2) or R.sparring_gate(0, 2): fails.append("sparring gate Novice")
	if not R.training_xp_rates_known() or R.training_xp_formula_known(): fails.append("rates measured, formula unknown")
	if R.TRAINING_EVENT_COUNTDOWN != 3000 or R.DEMONSTRATION_ROUNDS != 15: fails.append("event countdowns")
	if R.ARCHERY_XP_PER_SHOT != 6 or R.archery_xp_per() != "shot_not_hit": fails.append("archery 6/shot")
	if R.DRILL_XP_PER_1000["weapon"] != R.DRILL_XP_PER_1000["melee_combat"]: fails.append("drill weapon==melee")
	# Measured ordering: sparring >> demonstration student > teacher > drill.
	if not (R.SPARRING_XP_PER_1000["weapon"][0] > R.DEMONSTRATION_XP_PER_1000["student"][1]
			and R.DEMONSTRATION_XP_PER_1000["student"][0] > R.DEMONSTRATION_XP_PER_1000["teacher"][1]
			and R.DEMONSTRATION_XP_PER_1000["teacher"][0] > R.DRILL_XP_PER_1000["weapon"][1]):
		fails.append("rate ordering spar>demo-student>teacher>drill")
	var sim := FileAccess.get_file_as_string("res://scripts/simulation.gd")
	if "func training_xp_per_1000" not in sim or "R18Owner.SPARRING_XP_PER_1000" not in sim \
			or "R18Owner.ARCHERY_XP_PER_SHOT" not in sim: fails.append("live wiring")
	if fails.is_empty(): print("verify_discharge_batch28b_gate PASS PARTIAL training xp drill demo sparring archery"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
