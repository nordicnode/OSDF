extends SceneTree
## Prompt 12.46 gate. PASS PARTIAL naming
## VERIFY-31.3-cancellation-agency while open.
const Owner = preload("res://scripts/cancellation_agency.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	if not g["cancel_job_display_only"]:
		fails.append("cancel pin")
	if not g["dig_cancel_warm_damp_pause_recenter"]:
		fails.append("dig cancel pin")
	if not g["reporter_names_worker_job_reason"]:
		fails.append("reporter pin")
	if not g["repeats_aggregated_xn"]:
		fails.append("xn pin")
	if g["agency_distinguished_in_message"]:
		fails.append("agency undistinguished")
	if g["agency_class_evidenced"]:
		fails.append("agency unevidenced")
	if g["retry_ownership_evidenced"]:
		fails.append("retry unevidenced")
	if g["backoff_binding_evidenced"]:
		fails.append("backoff unevidenced")
	# Census: 12 rows, full tuple, all three
	# agency classes present, none ambiguous.
	var rows: Array = Owner.census()
	if rows.size() != 12:
		fails.append("census 12 got %d" % rows.size())
	var agencies := {}
	for r in rows:
		if not r["ok"]: fails.append("row ok")
		for f in ["agency", "intent_fate",
				"retry_decider", "eligibility",
				"backoff_scope", "reporting"]:
			if String(r[f]).is_empty():
				fails.append("tuple " + f)
		if r["eligibility"].find("re-checked") < 0:
			fails.append("eligibility recheck")
		if r["eligibility"].find("14.31") < 0:
			fails.append("tie 14.31 cited")
		if r["reporting"].find("not distinguished") < 0:
			fails.append("agency absence printed")
		agencies[r["agency"]] = true
	for a in ["worker_refusing", "system_revoking",
			"third_party_preempting"]:
		if not agencies.has(a):
			fails.append("agency present " + a)
	# Check legs: one cancellation per agency
	# class, second eligible and second
	# ineligible worker present.
	var pool := [
		{"id": 9, "labour": true,
			"burrow_ok": true},
		{"id": 7, "labour": true,
			"burrow_ok": true},
		{"id": 3, "labour": false,
			"burrow_ok": true},
		{"id": 5, "labour": true,
			"burrow_ok": false},
		{"id": 4, "labour": true,
			"burrow_ok": true, "moody": true},
		{"id": 6, "labour": true,
			"burrow_ok": true,
			"military_ordered": true},
	]
	var refuse: Dictionary = Owner.retry(
		"unreachable_path", pool)
	if refuse["agency"] != "worker_refusing":
		fails.append("refuser agency")
	if refuse["winner"] != 7:
		fails.append("eligible winner stable id")
	var revoke: Dictionary = Owner.retry(
		"order_withdrawn", pool)
	if revoke["agency"] != "system_revoking":
		fails.append("revoker agency")
	if revoke["winner"] != -1:
		fails.append("lapsed no pool retry")
	if revoke["verdict"].find("re-issue") < 0:
		fails.append("revival by re-issue")
	var preempt: Dictionary = Owner.retry(
		"need_preemption", pool)
	if preempt["agency"] != "third_party_preempting":
		fails.append("preemptor agency")
	if preempt["winner"] != 7:
		fails.append("preempt pool winner")
	# Ineligible workers never receive retry;
	# empty eligibility waits, never widens.
	var none: Dictionary = Owner.retry(
		"unreachable_path", pool.slice(2))
	if none["winner"] != -1:
		fails.append("ineligible never retry")
	if none["verdict"].find("waits in pool") < 0:
		fails.append("waits not widened")
	# Backoff scope ruled per agency, periods
	# cited from 12.30, no private duration,
	# no silent global lock from one refusal.
	var path: Dictionary = Owner.row(
		"unreachable_path")
	if path["backoff_scope"].find(
			"refusing worker") < 0:
		fails.append("worker-scoped backoff")
	if path["backoff_scope"].find("12.30") < 0:
		fails.append("backoff 12.30 cited")
	var mat: Dictionary = Owner.row(
		"material_missing")
	if mat["backoff_scope"].find(
			"authorising job scope") < 0:
		fails.append("job scope authorised row")
	var need: Dictionary = Owner.row(
		"need_preemption")
	if need["backoff_scope"].find(
			"not refusal") < 0:
		fails.append("preemption not refusal")
	# Hazard rows printed and labelled.
	for h in ["per_worker_sulk_timer",
			"agency_invisible_to_player"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard faithful " + h)
	# Refusals.
	if Owner.row("bogus")["ok"]:
		fails.append("unknown key")
	if Owner.retry("bogus", pool)["ok"]:
		fails.append("unknown retry")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_46_gate PASS PARTIAL census 12 VERIFY-31.3-cancellation-agency")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
