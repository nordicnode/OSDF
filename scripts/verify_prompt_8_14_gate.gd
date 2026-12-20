extends SceneTree
## Prompt 8.14 gate PASS PARTIAL.
const Owner := preload("res://scripts/rename_propagation.gd")
var failures := 0
func check(cond: bool, name: String) -> void:
	if cond:
		print("ok ", name)
	else:
		failures += 1
		printerr("FAIL ", name)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 50, "census 10x5=50")
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or r["verify"] != Owner.VERIFY_ROWS:
			check(false, "row labelled " + str(r))
			break
	check(Owner.GENUINE["unit_nickname_bind"].contains("KEY:n"), "genuine unit nickname bind")
	check(Owner.GENUINE["macro_rename_bind_evidenced"] == false, "macro rename unevidenced honest")
	check(Owner.table_row("unit", "live_lists_panels")["propagation"] == "live_update", "live updates")
	check(Owner.table_row("unit", "announcements_reports")["propagation"] == "mint_time_frozen", "history frozen")
	check(Owner.table_row("macro", "memories_relationships")["impossible"], "impossible printed")
	check(not Owner.table_row("nope", "search_index")["ok"], "unknown class refused")
	# Rename twice, into collision, back; namesake control.
	var ents := [
		{"id": 1, "current": "Alpha", "old": ["Beta", "Gamma"]},
		{"id": 2, "current": "Alpha", "old": []},
		{"id": 3, "current": "Delta", "old": ["Alpha"]}]
	var cur := Owner.search(ents, "Alpha")
	check(cur["results"].size() == 3, "current+namesake+old all found, none merged")
	var ids := {}
	for r in cur["results"]:
		ids[r["id"]] = r["match"]
	check(ids.get(1) == "current" and ids.get(2) == "current" and ids.get(3) == "old_name", "match kinds distinct by ID")
	var old := Owner.search(ents, "Gamma")
	check(old["results"].size() == 1 and old["results"][0]["id"] == 1 \
		and old["results"][0]["display"].contains("formerly Gamma"), "oldest name findable, marked old")
	check(Owner.search(ents, "Zeta")["results"].is_empty(), "absent name no result")
	check(not Owner.search(ents, "")["ok"], "empty query refused")
	if failures == 0:
		print("verify_prompt_8_14_gate PASS PARTIAL")
		quit(0)
	else:
		printerr("verify_prompt_8_14_gate FAIL ", failures)
		quit(1)
