extends SceneTree
## Prompt 9.6 gate PASS PARTIAL.
const Owner := preload("res://scripts/designation_authority.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 84: fails.append("census")
	for r in rows:
		if not r["ok"] or not str(r["hazards"]).contains("repaired-interim") \
				or r["label"] != Owner.LABEL \
				or r["owner_after"] != r["owner_before"]:
			fails.append("row " + str(r.get("family", "?")))
	if not Owner.GENUINE["bitem_b_claim_c_unclaim_f"] \
			or Owner.GENUINE["authority_over_others_evidenced"]:
		fails.append("genuine pin")
	# communal/ownerless ordinary; foreign never confiscated
	if not Owner.verdict("forbid", "communal").begins_with("applied ordinary"):
		fails.append("communal forbid")
	for f in ["forbid", "reclaim", "dump", "melt", "hide"]:
		if not Owner.verdict(f, "foreign").begins_with("refused"):
			fails.append("foreign " + f + " not refused")
	# destruction of personal/estate refused; terrain contested
	for t in ["personal", "estate"]:
		for f in ["dump", "melt"]:
			if not Owner.verdict(f, t).begins_with("refused"):
				fails.append(t + " " + f)
	if not Owner.verdict("dig", "foreign").contains("contested"):
		fails.append("foreign dig")
	if not Owner.verdict("reclaim", "estate").contains("contested"):
		fails.append("estate reclaim")
	# contested refuses everything: no laundering
	for f in Owner.FAMILIES:
		if not Owner.verdict(f, "contested").begins_with("refused"):
			fails.append("contested " + f)
	# refusal always carries printed reason; warning names class
	var rr = Owner.table_row("melt", "foreign")
	if not str(rr["warning"]).contains("printed reason"):
		fails.append("refusal reason")
	# mixed rectangle per target, not majority
	var mix = Owner.apply_rect("dump",
		["communal", "foreign", "communal", "personal"])
	if not mix["ok"] or mix["verdicts"].size() != 4 \
			or not str(mix["verdicts"][1]).begins_with("refused") \
			or not str(mix["verdicts"][0]).begins_with("applied"):
		fails.append("mixed rect")
	if Owner.apply_rect("nope", ["communal"])["ok"]:
		fails.append("unknown family accepted")
	if Owner.table_row("forbid", "nope")["ok"]:
		fails.append("unknown title accepted")
	if fails.is_empty():
		print("verify_prompt_9_6_gate PASS PARTIAL census=84")
		quit(0)
	else:
		print("verify_prompt_9_6_gate FAIL ", fails)
		quit(1)
