extends SceneTree
## Prompt 13.10 gate PASS PARTIAL VERIFY-107-01-F18-13-10-retention-flood
const Owner = preload("res://scripts/report_retention_flood.gd")
func _rep(id: int, tick: int, unread: bool, label: String = "combat", subject: int = 0) -> Dictionary:
	return {"id": id, "tick": tick, "unread": unread, "label": label, "subject_id": subject if subject != 0 else id, "mode": "fortress", "site_id": 1, "embark_id": 1}
func _init() -> void:
	var fails: Array = []
	for k in ["trimming_rule_evidenced", "survivor_set_evidenced", "unread_fate_evidenced", "eviction_signal_evidenced", "dedup_key_evidenced", "death_retrievability_evidenced", "shared_pool_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["token_count_339", "ucr_header", "ucr_a_header", "citizen_death_ucr_a", "pet_death_ucr_a", "reports_bind"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	# Flood: cap 3, five reports, oldest-first (tick,id); duplicate labels distinct.
	var reports: Array = [_rep(1, 10, true, "Urist fights", 7), _rep(2, 10, false, "Urist fights", 8), _rep(3, 20, true), _rep(4, 30, false), _rep(5, 40, true)]
	var r: Dictionary = Owner.flood(reports, 3)
	if r["survivor_ids"] != [3, 4, 5]: fails.append("survivor set %s" % str(r["survivor_ids"]))
	if r["evicted_ids"] != [1, 2]: fails.append("evicted set")
	if r["evicted_unread"] != 1: fails.append("evicted unread trace")
	if r["unread_indicator"] != 2: fails.append("unread indicator survivors only")
	if String(r["signal"]).find("2 earlier reports lost, 1 unread") < 0: fails.append("eviction signal")
	# Twin flood identical; shuffled input identical survivor set (no insertion accident).
	var shuffled: Array = [reports[4], reports[2], reports[0], reports[3], reports[1]]
	var twin: Dictionary = Owner.flood(shuffled, 3)
	var a: Array = r["survivor_ids"].duplicate(); a.sort()
	var b: Array = twin["survivor_ids"].duplicate(); b.sort()
	if a != b: fails.append("twin survivor sets differ")
	# Duplicate-label survivors keep distinct subject IDs, no coalescing.
	var dup: Dictionary = Owner.flood([_rep(1, 10, false, "same", 7), _rep(2, 20, false, "same", 8)], 220)
	if dup["survivors"].size() != 2: fails.append("duplicate labels coalesced")
	if int(dup["survivors"][0]["subject_id"]) == int(dup["survivors"][1]["subject_id"]): fails.append("subject IDs merged")
	# Citation: live, evicted form never live, unknown refused.
	if Owner.citation(3, r)["form"] != "live": fails.append("citation live")
	var cit: Dictionary = Owner.citation(1, r)
	if cit["form"] != "evicted interim" or cit["renders_as_live"]: fails.append("citation evicted")
	if Owner.citation(99, r)["ok"]: fails.append("citation unknown refused")
	# Death retrievability: surviving host, evicted host lost, no host creates none.
	if not Owner.death_retrievability(3, r)["retrievable"]: fails.append("death surviving host")
	if Owner.death_retrievability(1, r)["retrievable"]: fails.append("death evicted host lost")
	if Owner.death_retrievability(-1, r)["retrievable"]: fails.append("UCR_A creates none")
	# Persistence: save/load across flood, no resurrection, flags unchanged.
	var saved: Dictionary = Owner.persist(r)
	var back: Dictionary = Owner.restore(saved, reports)
	if back["survivor_ids"] != [3, 4, 5] or back["resurrected"]: fails.append("restore survivor set")
	if back["unread_indicator"] != 2: fails.append("restore unread")
	if String(back["signal"]) != String(r["signal"]): fails.append("signal persists")
	# Under cap: nothing evicted, empty signal.
	var calm: Dictionary = Owner.flood(reports, 220)
	if calm["evicted_count"] != 0 or String(calm["signal"]) != "": fails.append("under cap")
	if fails.is_empty(): print("verify_prompt_13_10_gate PASS PARTIAL census rules 8 VERIFY-107-01-F18-13-10-retention-flood"); quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
