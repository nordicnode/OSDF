extends SceneTree
## Prompt 15.67 gate PARTIAL: look-panel reward
## forms census 5 surfaces x 9 reward forms x 3
## transitions (unrewarded/rewarded/forfeiture)
## = 135 rowed + 0 impossible, full 70.84 tuple
## per row; rewarded subjects only a rowed look
## entry, cursor selection, detail entry,
## description entry or navigation entry,
## authorities only the rewarding look
## designation, selection category, panel state
## or navigation state, reward trigger, reward
## kind, amount or value, reward timing and
## forfeiture rule named in words, case
## nominated, rewarded, paid, deferred,
## forfeited, revoked or declined only under
## rowed trigger, kind, amount and timing rules,
## rewarding only by rowed rule, forfeited never
## merely deferred, declined never no-reward,
## live reward displayed for a forfeited case
## while a second case shares that payment never
## occurs, declined reward never returns as
## no-reward on reload where no no-reward state
## was rowed, no-reward never unrewarded,
## persistence exact. Earlier reward owners
## report and scheduler re-validated preserved;
## distinct file/class, no collision.
## VERIFY-89-01-F21-15-67-reward.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_reward_table_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append(
			"validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			for t in L.TRANSITIONS:
				var v = L.resolve(s, f, t)["verdict"]
				if v == "rowed":
					rowed += 1
				elif v == "impossible":
					impossible += 1
	lines.append("surfaces=%d forms=%d transitions=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), L.TRANSITIONS.size(), rowed, impossible])
	if rowed != 135 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unrewarded", "nominated", "rewarded", "paid", "deferred", "forfeited", "revoked", "declined", "no_reward"]:
		if L.reward({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["forfeited_live_second_case_shares",
			"declined_no_reward_no_no_reward_reload",
			"rewarded_unrowed_authority",
			"accepted_beyond_unrowed_trigger",
			"amount_outcome_invented_contrary_rows",
			"forfeited_presented_deferred",
			"declined_presented_no_reward",
			"no_reward_presented_unrewarded",
			"reward_invented_none_granted",
			"reward_display_accident",
			"nominated_presented_unrewarded",
			"paid_presented_rewarded"]:
		if L.reward({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.reward(
			{"unknown_reward": true})[
			"unknown_assumed_unrewarded"] \
			or L.reward({"no_reward": true})[
			"pool"] != "no reward" \
			or L.reward({"nominated": true})[
			"nominated_unrewarded_same"] \
			or L.reward({"forfeited": true})[
			"forfeited_deferred_presented_same"] \
			or L.reward({"declined": true})[
			"declined_no_reward_presented_same"] \
			or L.reward({"no_reward": true})[
			"no_reward_unrewarded_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-reward/variant distinct")
	if L.reward_event("nominating")[
			"verdict"] != "nominated" \
			or L.reward_event("rewarding")[
			"verdict"] != "rewarded" \
			or L.reward_event("paying")[
			"verdict"] != "paid" \
			or L.reward_event("deferring")[
			"verdict"] != "deferred" \
			or L.reward_event("forfeiting")[
			"verdict"] != "forfeited" \
			or L.reward_event("revoking")[
			"verdict"] != "revoked" \
			or L.reward_event("declining")[
			"verdict"] != "declined" \
			or L.reward_event("displaying")[
			"verdict"] != "displayed" \
			or L.reward_event("withholding")[
			"verdict"] != "unrewarded":
		fails += 1; lines.append("events")
	if L.reward_boundary("declined",
			"save_load")["declined_no_reward_by_boundary"] \
			or L.reward_boundary("unknown",
			"transfer")["unknown_assumed_unrewarded_by_boundary"] \
			or L.reward_boundary("forfeited",
			"transform")["forfeited_live_by_boundary"] \
			or L.reward_boundary("no_reward",
			"transfer")["no_reward_unrewarded_by_boundary"] \
			or L.reward_boundary("nominated",
			"save_load")["reward_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_sanction_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.66 neighbour")
	var B = load(
		"res://scripts/look_panel_exemption_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.65 neighbour")
	var C = load(
		"res://scripts/look_panel_appeal_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.64 neighbour")
	var D = load(
		"res://scripts/report_reward_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report reward owner preserved")
	var E = load(
		"res://scripts/scheduler_reward_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler reward owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-89-01-F21-15-67-reward") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_67_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
