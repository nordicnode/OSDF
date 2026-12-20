extends SceneTree
## Prompt 14.39 gate PASS PARTIAL VERIFY-205-01-F18-14-39-precedence
const Owner = preload("res://scripts/rule_exception_precedence.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["precedence_order_evidenced", "exempt_tier_evidenced", "pause_preemption_evidenced", "deferral_evidenced", "stacking_ceiling_evidenced", "loser_fate_evidenced", "multi_claim_composition_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["orders_exceptions_bind_evidenced", "pause_on_load_evidenced", "fps_caps_evidenced", "mischief_cage_chain_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["claimant_census", "precedence_tuple", "evaluation_order", "loser_fate", "exempt_skip_side_effects", "multi_claim_composition", "hazard_labelling", "feedback_surface", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 63 or reachable != 59 or Owner.census()["rows"] != 63 or Owner.census()["impossible"] != 4: fails.append("census")
	var want_winner := {"base_rule_vs_exempt_tier": "exempt_tier", "budget_deferral_vs_terminal_cleanup": "terminal_cleanup", "pause_preemption_vs_commit": "pause_preemption", "cleanup_vs_announcement": "terminal_cleanup", "exempt_tier_vs_terminal_cleanup": "terminal_cleanup", "pause_preemption_vs_exempt_tier": "pause_preemption", "budget_deferral_vs_announcement": "announcement"}
	for pair in want_winner:
		if Owner.winner(pair) != want_winner[pair]: fails.append("winner interim " + pair)
		if Owner.loser_fate(pair) == "": fails.append("loser fate printed interim " + pair)
	if Owner.loser_fate("budget_deferral_vs_terminal_cleanup") != "cancelled": fails.append("cleanup cancels deferral interim")
	if Owner.loser_fate("cleanup_vs_announcement") != "recorded_only": fails.append("announcement recorded-only interim")
	if Owner.winner("retired_pair") != "": fails.append("unknown pair refused winner")
	if Owner.loser_fate("retired_pair") != "": fails.append("unknown pair refused fate")
	if Owner.rank("pause_preemption") <= Owner.rank("terminal_cleanup"): fails.append("rank pause over cleanup interim")
	if Owner.rank("terminal_cleanup") <= Owner.rank("exempt_tier"): fails.append("rank cleanup over exempt interim")
	if Owner.rank("exempt_tier") <= Owner.rank("base_rule"): fails.append("rank exempt over base interim")
	if Owner.rank("retired_claimant") != -1: fails.append("unknown claimant refused rank")
	if Owner.STACKING_CEILING != 1: fails.append("stacking ceiling interim")
	var side: Dictionary = Owner.exempt_side_effects_on_skip()
	for k in ["timers_fire", "announcements_fire", "claim_releases_fire"]:
		if side[k]: fails.append("exempt skip side effect suppressed interim " + k)
	if Owner.compose(["base_rule", "exempt_tier", "terminal_cleanup"]) != "terminal_cleanup": fails.append("triple compose interim")
	if Owner.compose(["terminal_cleanup", "pause_preemption", "announcement"]) != "pause_preemption": fails.append("triple compose pause interim")
	if Owner.compose(["base_rule", "retired_claimant"]) != "": fails.append("unknown claimant refused compose")
	if Owner.new_claim_same_phase_reenters(): fails.append("new claim queues next phase interim")
	if Owner.row("base_rule_vs_exempt_tier", "exempt_skip_side_effects")["behaviour"] == Owner.row("base_rule_vs_exempt_tier", "evaluation_order")["behaviour"]: fails.append("skip side effects distinct from evaluation order")
	if Owner.row("cleanup_vs_announcement", "exempt_skip_side_effects")["reachable"]: fails.append("skip side effects impossible without exemption")
	if Owner.row("retired_pair", "claimant_census")["ok"]: fails.append("unknown pair refused")
	if Owner.row("base_rule_vs_exempt_tier", "private_rank")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean precedence")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_39_gate PASS PARTIAL census rows 63 reachable 59 VERIFY-205-01-F18-14-39-precedence"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
