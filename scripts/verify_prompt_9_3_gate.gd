extends SceneTree
## Prompt 9.3 gate PASS PARTIAL.
const Owner := preload("res://scripts/mouse_knowledge.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 24: fails.append("census")
	for r in rows:
		if not r["ok"] or not str(r["query_route"]).contains("revealed") \
				or not str(r["parity"]).contains("nothing keyboard") \
				or not str(r["hazards"]).contains("repaired-interim") \
				or r["label"] != Owner.LABEL:
			fails.append("row " + str(r.get("surface", "?")))
	if not Owner.GENUINE["mouse_default_on"] \
			or Owner.GENUINE["hover_disclosure_evidenced"]:
		fails.append("genuine pin")
	# hidden contents present vs absent: identical mouse answer
	var a = Owner.resolve("hover", "", {"ambusher": true, "ore": "gold"})
	var b = Owner.resolve("hover", "", {})
	if a != b: fails.append("hover leaked hidden contents")
	var c = Owner.resolve("click_inspect", "", {"container": "sealed"})
	var d = Owner.resolve("click_inspect", "", {})
	if c != d: fails.append("click leaked hidden contents")
	# entitled text passes through unchanged
	var e = Owner.resolve("hover", "Dense meadow-grass", {"ore": "gold"})
	if e["text"] != "Dense meadow-grass": fails.append("entitled text")
	# rectangle count ignores hidden tiles
	if Owner.rect_count(12, 500) != 12 or Owner.rect_count(12, 0) != 12:
		fails.append("rectangle count leaked")
	if Owner.table_row("nope", "unrevealed_tile")["ok"]:
		fails.append("unknown surface accepted")
	if Owner.table_row("hover", "nope")["ok"]:
		fails.append("unknown target accepted")
	if fails.is_empty():
		print("verify_prompt_9_3_gate PASS PARTIAL census=24")
		quit(0)
	else:
		print("verify_prompt_9_3_gate FAIL ", fails)
		quit(1)
