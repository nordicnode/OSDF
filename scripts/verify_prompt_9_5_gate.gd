extends SceneTree
## Prompt 9.5 gate PASS PARTIAL.
const Owner := preload("res://scripts/designation_drag_preview.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 5: fails.append("census")
	for r in rows:
		if not r["ok"] or not str(r["hazards"]).contains("repaired-interim") \
				or r["label"] != Owner.LABEL:
			fails.append("row " + str(r.get("class", "?")))
	if not Owner.GENUINE["designate_key_d"] \
			or Owner.GENUINE["preview_rendering_evidenced"]:
		fails.append("genuine pin")
	# unrevealed uniform whatever hidden content
	var base = Owner.preview_cell("unrevealed", "solid")["form"]
	for h in ["open", "fluid", "designatable", "empty"]:
		if Owner.preview_cell("unrevealed", h)["form"] != base:
			fails.append("unrevealed leak " + h)
	# count cannot teach hidden layout
	if Owner.count_readout(12, 500, 30)["count"] != 12 \
			or Owner.count_readout(12, 0, 0)["count"] != 12:
		fails.append("count leaked")
	if Owner.count_readout(-1, 0, 0)["ok"]:
		fails.append("negative count accepted")
	# refusal aggregate, hidden reasons never enumerated
	var rel = Owner.release(10, 3, 99)
	if rel["hidden_reasons_enumerated"] \
			or not str(rel["signal"]).contains("aggregate"):
		fails.append("refusal feedback")
	if Owner.release(10, 0, 99)["signal"] != Owner.release(10, 0, 0)["signal"]:
		fails.append("hidden refusal leaked")
	# cancel leaves nothing
	var c = Owner.cancel()
	if c["designation"] != "none" or c["knowledge_gain"] != "none":
		fails.append("cancel residue")
	if Owner.preview_cell("nope", "solid")["ok"]:
		fails.append("unknown class accepted")
	if Owner.table_row("nope")["ok"]:
		fails.append("unknown row accepted")
	if fails.is_empty():
		print("verify_prompt_9_5_gate PASS PARTIAL census=5")
		quit(0)
	else:
		print("verify_prompt_9_5_gate FAIL ", fails)
		quit(1)
