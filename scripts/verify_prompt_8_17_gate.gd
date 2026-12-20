extends SceneTree
## Prompt 8.17 gate PASS PARTIAL.
const Owner := preload("res://scripts/menu_oracle_boundary.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 40: fails.append("census")
	for r in rows:
		if not r["ok"] or not str(r["tuple"]).contains("70.34") \
				or not str(r["source"]).contains("player-known") \
				or not str(r["inference_bound"]).begins_with("zero") \
				or not str(r["hazards"]).contains("repaired-interim") \
				or r["label"] != Owner.LABEL:
			fails.append("row " + str(r.get("entry", "?")))
	if Owner.GENUINE["menu_source_per_entry_evidenced"]:
		fails.append("genuine pin")
	# hidden change: truth moves, entitled does not -> surface identical
	var entitled := {"iron": {"available": false, "count": 0, "order": 1},
		"wood": {"available": true, "count": 12, "order": 0}}
	var truth_a := {"iron": {"available": true, "count": 500, "order": 0}}
	var truth_b := {"iron": {"available": false, "count": 0, "order": 9}}
	var sa = Owner.surface(entitled, truth_a)["surface"]
	var sb = Owner.surface(entitled, truth_b)["surface"]
	if sa != sb: fails.append("hidden change leaked")
	if sa["iron"]["available"] or sa["iron"]["count"] != 0 \
			or sa["iron"]["reason"] != "unavailable":
		fails.append("entitled view")
	# discovery: entitled updates -> entry unlocks with exact count
	var entitled2 := entitled.duplicate(true)
	entitled2["iron"] = {"available": true, "count": 500, "order": 1}
	var sc = Owner.surface(entitled2, truth_a)["surface"]
	if not sc["iron"]["available"] or sc["iron"]["count"] != 500:
		fails.append("discovery unlock")
	if Owner.table_row("nope", "undiscovered_material")["ok"]:
		fails.append("unknown entry accepted")
	if Owner.table_row("build_material", "nope")["ok"]:
		fails.append("unknown change accepted")
	if fails.is_empty():
		print("verify_prompt_8_17_gate PASS PARTIAL census=40")
		quit(0)
	else:
		print("verify_prompt_8_17_gate FAIL ", fails)
		quit(1)
