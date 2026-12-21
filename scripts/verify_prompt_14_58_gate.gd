extends SceneTree
## Prompt 14.58 gate PASS PARTIAL VERIFY-231-01-F18-14-58-authority
const Owner = preload("res://scripts/scheduler_authority_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["authority_holder_evidenced", "delegation_revocation_evidenced", "contested_control_evidenced", "override_refusal_evidenced", "transfer_on_death_evidenced", "forbidden_toggle_authority_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["manager_validates_orders_evidenced", "workshop_profile_restricts_evidenced", "profile_persists_manager_death_evidenced", "labour_hard_gate_evidenced", "worker_cancels_for_needs_evidenced", "buildjob_cancel_promote_now_repeat_suspend_binds_evidenced", "cancel_job_mandate_announcements_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["authority_census", "authority_tuple", "creation_and_hauling", "workshop_and_cancellation", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 28 or c["reachable"] != 26 or c["impossible"] != 2: fails.append("authority census")
	if Owner.reachable("cancellations", "forbidden_allowed_toggles") or Owner.reachable("cancellations", "transfer_death_appointment_absence"): fails.append("scoped impossible")
	if not Owner.reachable("hauling", "forbidden_allowed_toggles") or not Owner.reachable("workshop_jobs", "contested_control") or not Owner.reachable("cancellations", "override_refusal"): fails.append("reachable forms")
	if Owner.reachable("lottery", "contested_control") or Owner.reachable("hauling", "sideways"): fails.append("unknown refused reachable")
	if Owner.creation_authority("player_designation") != "granted_player_scope" or Owner.creation_authority("manager_order") != "granted_manager_scope" or Owner.creation_authority("simulation_generated") != "granted_simulation_scope": fails.append("distinct sources interim")
	if Owner.creation_authority("none") != "no_authority" or Owner.creation_authority("unknown") != "unknown_holder_not_authorised": fails.append("no authority interim")
	if Owner.creation_authority("goblin") != "refused_unrowed_actor": fails.append("unrowed actor interim")
	if Owner.act_permission("granted", "cancel") != "act_allowed_granted" or Owner.act_permission("delegated", "reprioritise") != "act_allowed_delegated": fails.append("act allowed interim")
	if Owner.act_permission("revoked", "create") != "act_refused_revoked" or Owner.act_permission("expired", "create") != "act_refused_expired" or Owner.act_permission("no_authority", "create") != "act_refused_no_authority": fails.append("act refused distinct interim")
	if Owner.act_permission("contested", "suspend") != "act_held_contested" or Owner.act_permission("overridden", "repeat") != "act_refused_overridden" or Owner.act_permission("unknown", "create") != "unknown_not_authorised": fails.append("contested overridden unknown interim")
	if Owner.act_permission("granted", "sideways") != "refused" or Owner.act_permission("sideways", "create") != "refused": fails.append("act refused interim")
	if Owner.delegation_state(false, 99, 100) != "delegated_active" or Owner.delegation_state(false, 100, 100) != "expired" or Owner.delegation_state(false, 101, 100) != "expired": fails.append("delegation expiry boundary interim")
	if Owner.delegation_state(true, 0, 100) != "revoked" or Owner.delegation_state(true, 200, 100) != "revoked": fails.append("revoked distinct expired interim")
	if Owner.delegation_state(false, -1, 100) != "refused": fails.append("delegation refused interim")
	if Owner.contested_control("player_designation", "manager_order") != "contested_player_designation_wins" or Owner.contested_control("manager_order", "player_designation") != "contested_player_designation_wins": fails.append("player precedence interim")
	if Owner.contested_control("manager_order", "simulation_generated") != "contested_manager_order_wins": fails.append("manager precedence interim")
	if Owner.contested_control("manager_order", "manager_order") != "contested_held_equal_rank": fails.append("equal rank held interim")
	if Owner.contested_control("goblin", "manager_order") != "refused": fails.append("contest refused interim")
	for r in ["hunger", "thirst", "drowsiness", "strange_mood", "incapacitated", "tantrum"]:
		if Owner.worker_refusal(r) != "refusal_surfaced_not_overridden": fails.append("refusal stands " + r)
		if Owner.override_attempt("player_designation", r) != "override_refused_refusal_stands": fails.append("override refused " + r)
	if Owner.worker_refusal("preference") != "no_refusal_right_job_continues" or Owner.override_attempt("manager_order", "preference") != "no_override_needed": fails.append("preference distinct interim")
	if Owner.worker_refusal("unknown") != "unknown_refusal_surfaced" or Owner.worker_refusal("sideways") != "refused": fails.append("refusal unknown interim")
	if Owner.transfer("manager_order", "death") != "transfers_to_successor_office" or Owner.transfer("manager_order", "absence") != "transfers_to_successor_office" or Owner.transfer("manager_order", "none") != "held_by_office": fails.append("manager transfer interim")
	if Owner.transfer("player_designation", "death") != "player_authority_never_transfers" or Owner.transfer("simulation_generated", "appointment") != "simulation_authority_never_transfers": fails.append("no transfer interim")
	if Owner.transfer("delegated_personal", "death") != "delegation_ends_with_holder" or Owner.transfer("unknown", "death") != "unknown_holder_not_authorised": fails.append("delegation ends interim")
	if Owner.transfer("manager_order", "sideways") != "refused" or Owner.transfer("goblin", "death") != "refused": fails.append("transfer refused interim")
	if Owner.forbidden_toggle("player_designation", "forbid") != "toggle_granted_player" or Owner.forbidden_toggle("player_designation", "allow") != "toggle_granted_player": fails.append("player toggle interim")
	for a in ["manager_order", "simulation_generated", "worker"]:
		if Owner.forbidden_toggle(a, "allow") != "toggle_refused_no_authority": fails.append("toggle refused " + a)
	if Owner.forbidden_toggle("player_designation", "sideways") != "refused": fails.append("toggle refused interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "authority_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("hauling", "authority")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean authority")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_58_gate PASS PARTIAL census combinations 28 reachable 26 VERIFY-231-01-F18-14-58-authority"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
