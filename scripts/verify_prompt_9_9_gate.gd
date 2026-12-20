extends SceneTree
## Prompt 9.9 gate PASS PARTIAL.
const Owner := preload("res://scripts/mouse_knowledge_ceiling.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 24: fails.append("census")
	for r in rows:
		if not r["ok"] or not str(r["hazards"]).contains("repaired-interim") \
				or r["label"] != Owner.LABEL \
				or not str(r["tuple"]).contains("70.34") \
				or not str(r["parity"]).contains("parity"):
			fails.append("row " + str(r.get("surface", "?")))
	if not Owner.GENUINE["mouse_yes"] or not Owner.GENUINE["mouse_picture_no"] \
			or not Owner.GENUINE["look_bind"] or Owner.GENUINE["ceiling_evidenced"]:
		fails.append("genuine pin")
	# hidden identical empty, truth ignored, every surface
	for s in Owner.SURFACES:
		var h = Owner.surface(s, "hidden", "hidden ambusher")
		var e = Owner.surface(s, "empty", "")
		var h2 = Owner.surface(s, "hidden", "undiscovered ore")
		if h["shown"] != e["shown"] or h["refusal"] != e["refusal"] \
				or h["shown"] != h2["shown"] or h["cursor"] != "unchanged":
			fails.append("ncnd " + s)
	# stale alike, discovered entitled distinct
	if not str(Owner.surface("hover", "stale_known", "x")["shown"]).contains("stale-as-of"):
		fails.append("stale")
	if not str(Owner.surface("hover", "discovered", "granite")["shown"]).contains("granite"):
		fails.append("discovered")
	if Owner.drag_total(12, 500) != 12: fails.append("drag total")
	if Owner.surface("nope", "hidden", "")["ok"] \
			or Owner.surface("hover", "nope", "")["ok"]:
		fails.append("unknown accepted")
	if fails.is_empty():
		print("verify_prompt_9_9_gate PASS PARTIAL census=24")
		quit(0)
	else:
		print("verify_prompt_9_9_gate FAIL ", fails)
		quit(1)
