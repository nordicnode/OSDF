extends SceneTree
## Prompt 9.8 gate PASS PARTIAL.
const Owner := preload("res://scripts/designation_precedence.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 64: fails.append("census")
	for r in rows:
		if not r["ok"] or not str(r["hazards"]).contains("repaired-interim") \
				or r["label"] != Owner.LABEL \
				or not str(r["tuple"]).contains("70.27"):
			fails.append("row " + str(r.get("first", "?")))
	if not Owner.GENUINE["tile_designate_binds"] \
			or not Owner.GENUINE["bitem_submenu_binds"] \
			or Owner.GENUINE["winner_evidenced"]:
		fails.append("genuine pin")
	# tile pairs both orders: later wins, loser job cancelled
	for pair in [["dig", "channel"], ["channel", "dig"],
			["smooth", "engrave"], ["ramp", "dig"]]:
		var r = Owner.resolve(pair[0], pair[1])
		if r["winner"] != pair[1] \
				or r["outcome"] != "winner_cancels_loser" \
				or not str(r["job_fate"]).contains("cancelled"):
			fails.append("tile pair " + str(pair))
	# forbid shields dump/melt either order
	for pair in [["forbid", "dump"], ["dump", "forbid"],
			["forbid", "melt"], ["melt", "forbid"]]:
		var r = Owner.resolve(pair[0], pair[1])
		if r["outcome"] != "forbid_shields" \
				or not str(r["shield"]).contains("ceiling one"):
			fails.append("shield " + str(pair))
	# dump/melt coexist, printed tie-break both orders
	for pair in [["dump", "melt"], ["melt", "dump"]]:
		var r = Owner.resolve(pair[0], pair[1])
		if r["outcome"] != "coexist" \
				or not str(r["loser_fate"]).contains("dump"):
			fails.append("coexist " + str(pair))
	# tile vs item impossible, both stand; same idempotent
	if Owner.resolve("dig", "dump")["outcome"] != "impossible_conflict" \
			or Owner.resolve("dump", "dig")["outcome"] != "impossible_conflict":
		fails.append("impossible")
	if Owner.resolve("dig", "dig")["outcome"] != "idempotent":
		fails.append("idempotent")
	if Owner.resolve("nope", "dig")["ok"] \
			or Owner.resolve("dig", "nope")["ok"]:
		fails.append("unknown accepted")
	if fails.is_empty():
		print("verify_prompt_9_8_gate PASS PARTIAL census=64")
		quit(0)
	else:
		print("verify_prompt_9_8_gate FAIL ", fails)
		quit(1)
