extends SceneTree
## Prompt 18.17 gate PARTIAL: blocked-job player override
## scope and duration against re-blocking. 8 blocked
## causes crossed with 6 later events gives 48 rows with
## the full Prompt 70.27 tuple cited and host Prompt
## 18.11 cited, never restated. Genuine anchors: jobs are
## Inactive or Suspended, cancellation is announced with
## a reason, hostile creatures spook dwarves into
## cancelling, a civilian alert cancels tasks and
## confines civilians to the burrow, locked doors make
## dropoff inaccessible, deep water and any magma cancel
## as dangerous terrain, hunger and thirst thresholds
## cancel the current job, workshop profiles persist.
## Engine legs issue, refresh, challenge with recurrence,
## abandon, steal, cancellation and completion, expire
## with feedback, and save and reload. Scope, duration
## and safety rulings are interim behind the 1 open
## verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/blocked_job_override_precedence.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["causes"]) != 8 or int(c["events"]) != 6 \
			or int(c["rows"]) != 48 \
			or int(c["hazards"]) != 3 or int(c["surfaces"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8 \
			or str(c["host_owner"]) != "18.11" \
			or str(c["template_owner"]) != "70.27" \
			or str(c["tie_break_owner"]) != "14.5" \
			or int(c["safety_causes"]) != 4 \
			or int(c["overridable_causes"]) != 4 \
			or int(c["stacking_ceiling"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var causes := ["material_forbidden", "material_unreachable",
		"no_path", "worker_ineligible", "dangerous_terrain",
		"hostile_interruption", "burrow_forbidden_area",
		"worker_need"]
	var events := ["same_cause_recurs", "different_cause_arises",
		"autonomous_abandon", "autonomous_steal",
		"player_cancellation", "job_completion"]
	for cause in causes:
		for event in events:
			var r: Dictionary = M.row(cause, event)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-35.12-precedence"] \
					or str(r["host_cited"]) != "18.11" \
					or str(r["template_cited"]) != "70.27" \
					or int(r["stacking_ceiling"]) != 1:
				fails += 1; lines.append("row " + cause + "/" + event)
	if str(M.row("no_path", "same_cause_recurs")["outcome"]) != "override_wins_no_reblock" \
			or str(M.row("dangerous_terrain", "same_cause_recurs")["outcome"]) != "safety_cause_wins_reblocked" \
			or str(M.row("no_path", "different_cause_arises")["outcome"]) != "new_cause_not_exempt" \
			or str(M.row("worker_ineligible", "autonomous_abandon")["outcome"]) != "override_wins_abandon_refused" \
			or str(M.row("worker_ineligible", "autonomous_steal")["outcome"]) != "override_wins_steal_refused" \
			or str(M.row("hostile_interruption", "autonomous_abandon")["outcome"]) != "abandon_proceeds_no_live_override" \
			or str(M.row("no_path", "player_cancellation")["outcome"]) != "player_cancellation_wins" \
			or str(M.row("burrow_forbidden_area", "player_cancellation")["outcome"]) != "player_cancellation_wins" \
			or str(M.row("worker_need", "job_completion")["outcome"]) != "impossible" \
			or str(M.row("material_forbidden", "job_completion")["outcome"]) != "override_consumed_job_done":
		fails += 1; lines.append("row outcomes")
	if not M.row("unknown", "same_cause_recurs").is_empty() \
			or not M.row("no_path", "unknown").is_empty():
		fails += 1; lines.append("unknown row")
	var hazards: Array = M.hazard_rows()
	if hazards.size() != 3:
		fails += 1; lines.append("hazards size")
	for h in hazards:
		if str(h["ruling"]) != "repaired" or not bool(h["interim"]):
			fails += 1; lines.append("hazard " + str(h["hazard"]))
	# Engine: unknown and safety refusals, with reasons.
	var o = M.new()
	if str(o.issue("job-1", "unknown").get("standing", "")) != "rejected_unknown_cause":
		fails += 1; lines.append("unknown cause refusal")
	for safety in ["dangerous_terrain", "hostile_interruption",
			"burrow_forbidden_area", "worker_need"]:
		var refused: Dictionary = o.issue("job-1", safety)
		if str(refused.get("standing", "")) != "rejected_safety_cause" \
				or str(refused.get("reason", "")).is_empty():
			fails += 1; lines.append("safety refusal " + safety)
	# Same-tick recurrence does not re-block; abandon and
	# steal are refused while the override lives.
	var issued: Dictionary = o.issue("job-1", "no_path")
	if str(issued.get("standing", "")) != "issued" \
			or str(issued.get("scope", "")) != "this_attempt" \
			or int(issued.get("expires_tick", -1)) != 600:
		fails += 1; lines.append("issue %s" % str(issued))
	if str(o.challenge("job-1", "no_path", "same_cause_recurs").get("standing", "")) != "override_wins_no_reblock":
		fails += 1; lines.append("same tick recurrence")
	if str(o.challenge("job-1", "no_path", "autonomous_abandon").get("standing", "")) != "override_wins_abandon_refused":
		fails += 1; lines.append("abandon refused")
	if str(o.challenge("job-1", "no_path", "autonomous_steal").get("standing", "")) != "override_wins_steal_refused":
		fails += 1; lines.append("steal refused")
	# A different cause is never exempt by this override.
	if str(o.challenge("job-1", "material_unreachable", "same_cause_recurs").get("standing", "")) != "no_live_override_reblocked":
		fails += 1; lines.append("different cause exempt")
	# Second override refreshes, never stacks.
	o.advance(100)
	var refreshed: Dictionary = o.issue("job-1", "no_path")
	if str(refreshed.get("standing", "")) != "refreshed_not_stacked" \
			or int(refreshed.get("id", -1)) != int(issued["id"]) \
			or int(refreshed.get("expires_tick", -1)) != 700:
		fails += 1; lines.append("refresh %s" % str(refreshed))
	var obs: Dictionary = o.observe("job-1")
	if (obs["overrides"] as Array).size() != 1:
		fails += 1; lines.append("observe %s" % str(obs))
	# Expiry at its printed tick re-blocks with feedback,
	# never silently; recurrence after expiry re-blocks.
	var adv: Dictionary = o.advance(700)
	if (adv["expired"] as Array).size() != 1 \
			or str(adv["expired"][0]["feedback"]).is_empty() \
			or str(o.override_state(int(issued["id"]))["fate"]) != "reblocked_with_feedback":
		fails += 1; lines.append("expiry feedback %s" % str(adv))
	if str(o.challenge("job-1", "no_path", "same_cause_recurs").get("standing", "")) != "no_live_override_reblocked":
		fails += 1; lines.append("post expiry recurrence")
	# Fortress-wide scope covers jobs created afterwards.
	var wide: Dictionary = o.issue("job-2", "material_forbidden")
	if str(wide.get("scope", "")) != "this_cause_fortress_wide":
		fails += 1; lines.append("fortress wide scope")
	if str(o.challenge("job-99", "material_forbidden", "same_cause_recurs").get("standing", "")) != "override_wins_no_reblock":
		fails += 1; lines.append("fortress wide covers later job")
	# Player cancellation supersedes; completion consumes.
	o.issue("job-3", "worker_ineligible")
	if str(o.challenge("job-3", "worker_ineligible", "player_cancellation").get("standing", "")) != "player_cancellation_wins":
		fails += 1; lines.append("player cancellation")
	o.issue("job-4", "worker_ineligible")
	if str(o.challenge("job-4", "worker_ineligible", "job_completion").get("standing", "")) != "override_consumed_job_done":
		fails += 1; lines.append("completion consumes")
	if str(o.challenge("job-5", "worker_need", "job_completion").get("standing", "")) != "impossible":
		fails += 1; lines.append("safety completion impossible")
	# Save and reload preserve overrides, tick, id counter.
	var restored = M.new()
	restored.load_state(o.save_state())
	if int(restored.tick) != 700 \
			or str(restored.override_state(int(wide["id"]))["state"]) != "live":
		fails += 1; lines.append("save reload")
	var again: Dictionary = restored.issue("job-6", "no_path")
	if int(again.get("id", -1)) <= int(wide["id"]):
		fails += 1; lines.append("id reuse after reload")
	var legs: Array = M.fixture_legs()
	if legs.size() != 8:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 8:
			fails += 1; lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/blocked_job_override_precedence.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("VERIFY-35.12-precedence"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: host 18.11, previous 18.16.
	if not load("res://scripts/blocked_job_arbitration.gd").validate().is_empty():
		fails += 1; lines.append("host 18.11 validate")
	if not load("res://scripts/claim_precedence.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.16 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-35.12-precedence") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-35.12-precedence"))
	if fails == 0:
		print("Prompt 18.17 gate PASS PARTIAL fails=0 causes=8 events=6 rows=48 hazards=3 surfaces=4 safety=4 overridable=4 scopes=attempt+job+fortress-wide")
	else:
		print("Prompt 18.17 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
