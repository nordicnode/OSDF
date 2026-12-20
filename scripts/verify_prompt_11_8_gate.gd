extends SceneTree
## Prompt 11.8 gate PASS PARTIAL.
const Owner := preload("res://scripts/box_staleness.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 54: fails.append("census")
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or not str(r["hazards"]).contains("repaired-interim") \
				or not str(r["mint"]).contains("never recomputed") \
				or not str(r["subject"]).contains("20.14") \
				or str(r["ruling"]) == "":
			fails.append("row " + str(r.get("family", "?")))
	if not Owner.GENUINE["box_types_26"] or not Owner.GENUINE["box_pauses_game"] \
			or Owner.GENUINE["asof_dating_evidenced"] \
			or Owner.GENUINE["subject_reference_evidenced"]:
		fails.append("genuine pin")
	# queued BOX, subject renamed then killed while queued: snapshot stands
	var box := Owner.mint("subject_event", "Urist has become a legendary miner.",
		"unit_7", "Urist", 12345, "15th Granite, 1053")
	if not box["ok"]: fails.append("mint")
	if Owner.render(box, false, true) != "Urist has become a legendary miner.":
		fails.append("snapshot rewrite")
	# superseded + entitled annotates; unentitled resolution never disclosed
	if not Owner.render(box, true, true).contains("[superseded since 15th Granite, 1053]"):
		fails.append("annotation missing")
	if Owner.render(box, true, false).contains("superseded"):
		fails.append("unentitled leak")
	# discovery family never annotated
	var disc := Owner.mint("discovery", "You have discovered a cavern!", "", "", 99, "1st Granite, 1053")
	if Owner.render(disc, true, true).contains("superseded"):
		fails.append("discovery annotated")
	# recentre: live ID resolves, dead/namesake refuses generically
	if not Owner.recentre(box, ["unit_7"])["ok"]: fails.append("recentre live")
	if Owner.recentre(box, ["unit_8"])["ok"]: fails.append("recentre namesake")
	if Owner.recentre(box, [])["ok"]: fails.append("recentre dangling")
	# save/reload mint record verbatim, no fresh date
	var loaded := Owner.load_record(Owner.save_record(box))
	if int(loaded["mint_tick"]) != 12345 or str(loaded["mint_date"]) != "15th Granite, 1053":
		fails.append("mint record lost")
	# unknown family refused
	if Owner.mint("bogus", "x", "", "", 0, "")["ok"]: fails.append("unknown family")
	if fails.is_empty():
		print("verify_prompt_11_8_gate PASS PARTIAL census 54")
		quit(0)
	else:
		push_error("verify_prompt_11_8_gate FAIL " + str(fails))
		quit(1)
