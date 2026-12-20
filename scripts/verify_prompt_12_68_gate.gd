extends SceneTree
## Prompt 12.68 gate. PASS PARTIAL naming
## VERIFY-47.18-12-68-failure, 70.42.
const Owner = preload("res://scripts/combat_failure.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"ambush_family_token",
			"megabeast_arrival_token",
			"citizen_death_token",
			"exhaustion_token", "pain_ko_token",
			"martial_trance_token",
			"night_attack_tokens",
			"undead_attack_token",
			"combat_attack_bind",
			"combat_dodge_bind",
			"chargedef_bind",
			"charge_attack_bind",
			"military_bind",
			"cancel_orders_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["partial_attack_form_evidenced",
			"atomicity_unit_evidenced",
			"rollback_forward_repair_evidenced",
			"retry_idempotence_evidenced",
			"degraded_operation_evidenced",
			"corruption_detection_evidenced",
			"silent_swallow_evidenced",
			"death_recovery_evidenced",
			"failure_persistence_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 40 or c["reachable"] != 35 \
			or c["impossible"] != 5 \
			or c["hazards"] != 4:
		fails.append("census 40/35/5/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			for fld in [
					"operation_failure_classes",
					"atomicity_observable_intermediates",
					"persisted_versus_undone",
					"rollback_forward_repair",
					"retry_idempotence_bound",
					"degraded_mode_bounds",
					"corruption_detection",
					"error_surfacing_swallow",
					"recovery_invariants",
					"persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.42") < 0:
				fails.append("template cited")
			if r["impossible"] and (
					r["retry_idempotence_bound"].find(
					"impossible") < 0 and
					r["degraded_mode_bounds"].find(
					"impossible") < 0):
				fails.append("impossible printed " + s + f)
	# Check legs: interruption before,
	# during and after the atomicity unit.
	var b: Dictionary = Owner.interrupt_attack(
		"before")
	if not b["persisted"].is_empty() \
			or b["undone"].size() != 6:
		fails.append("before nothing persisted")
	var d: Dictionary = Owner.interrupt_attack(
		"during")
	if d["persisted"] != ["wound", "bleeding",
			"pain"] \
			or d["undone"] != ["item_drop",
			"position_change", "kill_credit"]:
		fails.append("during persisted set")
	var a: Dictionary = Owner.interrupt_attack(
		"after")
	if a["persisted"].size() != 6 \
			or not a["undone"].is_empty():
		fails.append("after all persisted")
	if Owner.interrupt_attack("bogus")["ok"]:
		fails.append("unknown point refused")
	# Idempotent wound retry: same key
	# applies once, loop detected past bound.
	var ledger := {}
	var w1: Dictionary = Owner.apply_wound(
		ledger, "atk1", "torso", 40)
	var w2: Dictionary = Owner.apply_wound(
		ledger, "atk1", "torso", 40)
	if not w1["applied"] or w2["applied"] \
			or not w2["duplicate_refused"] \
			or w2["total"] != 40:
		fails.append("wound idempotent")
	var w3: Dictionary = Owner.apply_wound(
		ledger, "atk1", "arm", 10)
	if not w3["applied"]:
		fails.append("different part applies")
	Owner.apply_wound(ledger, "atk1", "torso", 40)
	var w5: Dictionary = Owner.apply_wound(
		ledger, "atk1", "torso", 40)
	if w5["ok"] or not w5["loop_detected"]:
		fails.append("retry loop detected")
	if Owner.apply_wound({}, "", "torso", 1)["ok"]:
		fails.append("empty attack refused")
	if Owner.apply_wound({}, "a", "t", -1)["ok"]:
		fails.append("negative wound refused")
	# Breakage before/after commit.
	var bc: Dictionary = Owner.breakage_mid_attack(
		true)
	if not bc["strike_completes"] or bc["silent"] \
			or not bc["contents_dropped"]:
		fails.append("committed strike completes")
	var bu: Dictionary = Owner.breakage_mid_attack(
		false)
	if bu["strike_completes"] \
			or not bu["strike_cancelled"] \
			or bu["silent"]:
		fails.append("uncommitted strike cancels")
	# Half-resolved death recovery and
	# already-recovered negative control.
	var half: Dictionary = Owner.recover_death({
		"corpses": 0, "inventory_drops": 0,
		"cleanups": 0, "credits": 0,
		"alive_for_orders": true,
		"dead_for_cleanup": true})
	if half["corpses"] != 1 \
			or half["inventory_drops"] != 1 \
			or half["cleanups"] != 1 \
			or half["credits"] != 1 \
			or half["alive_for_orders"] \
			or not half["corruption_detected"]:
		fails.append("half death recovered")
	var done: Dictionary = Owner.recover_death({
		"corpses": 1, "inventory_drops": 1,
		"cleanups": 1, "credits": 1,
		"alive_for_orders": false,
		"dead_for_cleanup": true})
	if done["corpses"] != 1 \
			or done["credits"] != 1 \
			or done["corruption_detected"]:
		fails.append("already recovered unchanged")
	var dup: Dictionary = Owner.recover_death({
		"corpses": 2, "credits": 2,
		"alive_for_orders": false,
		"dead_for_cleanup": true})
	if dup["corpses"] != 1 or dup["credits"] != 1 \
			or not dup["corruption_detected"]:
		fails.append("duplicate corpse repaired")
	# Degraded squad orders.
	if Owner.degraded_order(false, true,
			true)["mode"] != "cancelled":
		fails.append("dead target cancels")
	if Owner.degraded_order(true, false,
			true)["mode"] != "persists_bounded":
		fails.append("unreachable persists bounded")
	if Owner.degraded_order(true, true,
			false)["mode"] != "suspended":
		fails.append("incapacitated suspends")
	var norm: Dictionary = Owner.degraded_order(
		true, true, true)
	if norm["mode"] != "normal" \
			or norm["retargeted"]:
		fails.append("normal order undisturbed")
	if Owner.row("death_corpse_creation",
			"retry_idempotence")["reachable"]:
		fails.append("death retry impossible")
	if Owner.row("wound_application",
			"degraded_operation")["reachable"]:
		fails.append("wound degraded impossible")
	for h in ["wound_applied_twice_on_retry",
			"half_resolved_death_duplicates",
			"breakage_cancels_committed_strike",
			"credit_assigned_more_than_once"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "partial_failure")["ok"]:
		fails.append("unknown surface")
	if Owner.row("squad_orders", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_68_gate PASS PARTIAL census 40 VERIFY-47.18-12-68-failure")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
