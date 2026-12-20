extends SceneTree
## Prompt 9.7 gate PASS PARTIAL.
const Owner := preload("res://scripts/designation_batch_semantics.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 50: fails.append("census")
	for r in rows:
		if not r["ok"] or not str(r["hazards"]).contains("repaired-interim") \
				or r["label"] != Owner.LABEL \
				or not str(r["conservation"]).contains("tiles = jobs"):
			fails.append("row " + str(r.get("class", "?")))
	if not Owner.GENUINE["designate_binds"] \
			or not Owner.GENUINE["priority_1_to_7_menu"] \
			or Owner.GENUINE["job_grain_evidenced"]:
		fails.append("genuine pin")
	# conservation incl. huge mixed rectangle
	var rec = Owner.reconcile(100000, 81234,
		{"blocked": 10000, "unrevealed": 8766})
	if not rec["ok"] or rec["remainder"] != 0:
		fails.append("conservation")
	if Owner.reconcile(10, 9, {})["ok"]:
		fails.append("vanishing tile accepted")
	if Owner.reconcile(10, 11, {})["ok"]:
		fails.append("minted job accepted")
	# per-tile grain, no cap, priority bounds
	var a = Owner.apply_batch(50000, 12345, 4)
	if not a["ok"] or a["jobs"] != 37655 or a["capped"]:
		fails.append("huge apply")
	if Owner.apply_batch(10, 0, 0)["ok"] \
			or Owner.apply_batch(10, 0, 8)["ok"]:
		fails.append("priority bounds")
	if Owner.apply_batch(10, 11, 4)["ok"]:
		fails.append("refused>tiles accepted")
	# cancel grain matches job grain, partial and whole
	if Owner.cancel(100, 37)["jobs"] != 63 \
			or Owner.cancel(100, 100)["jobs"] != 0:
		fails.append("cancel grain")
	if Owner.cancel(100, 101)["ok"]:
		fails.append("over-cancel accepted")
	if Owner.table_row("nope", "small", "apply")["ok"] \
			or Owner.table_row("valid", "small", "nope")["ok"]:
		fails.append("unknown row accepted")
	if fails.is_empty():
		print("verify_prompt_9_7_gate PASS PARTIAL census=50")
		quit(0)
	else:
		print("verify_prompt_9_7_gate FAIL ", fails)
		quit(1)
