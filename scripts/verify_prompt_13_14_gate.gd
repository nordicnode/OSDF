extends SceneTree
## Prompt 13.14 gate PASS PARTIAL VERIFY-111-01-F18-13-14-unique-protection
const Owner = preload("res://scripts/report_unique_protection.gd")
func _row(id: int, cls: String, tick: int, pending: bool = false) -> Dictionary:
	return {"id": id, "class": cls, "tick": tick, "seq": id, "speaker": "speaker-%d" % id, "delivered_tick": tick, "pending_obligation": pending}
func _init() -> void:
	var fails: Array = []
	for k in ["classification_evidenced", "eviction_order_evidenced", "protected_bound_evidenced", "tombstone_evidenced", "escalation_evidenced", "ghost_accusation_type"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["token_count_339", "ucr_header", "ucr_a_header", "diplomat_arrival_dd", "strange_mood_dd", "mood_claimed_dd", "new_demand_dd", "new_mandate_dd", "petition_ignored_dd", "crime_witness_dd", "announce_reports_binds"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	for cls in Owner.TABLE:
		var r: Dictionary = Owner.row(cls)
		for f in ["surface", "class", "eviction", "tombstone", "source", "channel", "range_occlusion", "perceiver", "delay", "failure_form"]:
			if not r.has(f) or String(r[f]) == "": fails.append("tuple " + cls + " " + f)
	if Owner.row("ghost_accusation")["ok"]: fails.append("unknown class refused")
	if Owner.census()["classes"] != 8 or Owner.census()["unique"] != 6: fails.append("census")
	# Speech acts are announcement surface, never report rows.
	for cls in ["demand_announcement", "mandate_announcement", "mood_announcement", "crime_witness_notice"]:
		if not String(Owner.row(cls)["surface"]).begins_with("announcement"): fails.append("speech act surface " + cls)
	# Unique report survives flood of interchangeable combat reports.
	var rows: Array = [_row(1, "crime_interrogation_witness_report", 0)]
	for i in range(2, 12): rows.append(_row(i, "combat_hunting_sparring_report", i))
	var f: Dictionary = Owner.flood(rows, 3, 2, 100)
	if not f["survivor_ids"].has(1): fails.append("unique survives report flood")
	if not f["tombstones"].is_empty(): fails.append("no tombstone while unique survives")
	# Announcement speech act survives interchangeable spam separately.
	var arows: Array = [_row(1, "demand_announcement", 0, true)]
	for i in range(2, 12): arows.append(_row(i, "interchangeable_announcement", i))
	var af: Dictionary = Owner.flood(arows, 3, 2, 100)
	if not af["survivor_ids"].has(1): fails.append("demand survives announcement spam")
	# Protection consequence: unique within bound may exceed cap, not evicted.
	var urows: Array = [_row(1, "demand_announcement", 0, true), _row(2, "mandate_announcement", 1, true)]
	var uf: Dictionary = Owner.flood(urows, 1, 2, 100)
	if uf["survivor_ids"].size() != 2 or uf["over_cap_by_protection"] != 1: fails.append("protected over cap")
	# Beyond bound: oldest unique evicted only by other unique, tombstone,
	# pending obligation survives and stays discoverable, content not back.
	var brows: Array = [_row(1, "demand_announcement", 0, true), _row(2, "mandate_announcement", 1), _row(3, "mood_announcement", 2)]
	var bf: Dictionary = Owner.flood(brows, 2, 2, 100)
	if bf["survivor_ids"].has(1) or bf["tombstones"].size() != 1: fails.append("beyond bound eviction+tombstone")
	else:
		var t: Dictionary = bf["tombstones"][0]
		if t["speaker_or_source"] != "speaker-1" or t["delivered_tick"] != 0 or t["evicted_tick"] != 100 or t["content_resurrected"]: fails.append("tombstone fields")
	if not bf["pending_obligations_surviving"].has(1): fails.append("pending obligation survives eviction")
	# Unknown class in flood refused, never silently classified.
	if Owner.flood([_row(1, "villain_threat", 0)], 1, 1, 10)["ok"]: fails.append("unknown flood class refused")
	if fails.is_empty(): print("verify_prompt_13_14_gate PASS PARTIAL census classes 8 unique 6 VERIFY-111-01-F18-13-14-unique-protection"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
