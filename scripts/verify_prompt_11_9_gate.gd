extends SceneTree
## Prompt 11.9 gate PASS PARTIAL.
const Owner := preload("res://scripts/indicator_overflow_precedence.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 18: fails.append("census")
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or not str(r["hazards"]).contains("repaired-interim") \
				or not str(r["tuple"]).contains("70.27") \
				or not str(r["composition"]).contains("total order") \
				or str(r["loser_fate"]) == "" \
				or not str(r["recovery"]).contains("restores"):
			fails.append("row " + str(r.get("claimant", "?")))
	if not Owner.GENUINE["pause_alert_top_left"] \
			or not Owner.GENUINE["idlers_top_bottom_off_default_top"] \
			or not Owner.GENUINE["fps_top_left_optional_default_off"] \
			or Owner.GENUINE["rec_indicator_evidenced"] \
			or Owner.GENUINE["narrow_width_overflow_evidenced"]:
		fails.append("genuine pin")
	var all := ["pause", "alert", "idler", "fps", "z_level", "rec_movie"]
	# wide: everything shown full, nothing dropped
	var wide := Owner.layout(all, 80)
	if wide["shown"].size() != 6 or not wide["dropped"].is_empty():
		fails.append("wide")
	# narrow: rec and fps lose first, pause/alert never drop
	var narrow := Owner.layout(all, 20)
	if narrow["dropped"] != ["rec_movie", "fps"] \
			or not narrow["shown"].has("pause") \
			or not narrow["shown"].has("alert"):
		fails.append("narrow fate " + str(narrow))
	# extreme: exempt render whole, overflow reported, never dropped
	var extreme := Owner.layout(all, 4)
	if not extreme["shown"].has("pause") \
			or not extreme["shown"].has("alert") \
			or not extreme["overflow"]:
		fails.append("exempt dropped")
	# permuted claimant order: identical outcome, draw order decides nothing
	var perm := Owner.layout(
		["rec_movie", "fps", "z_level", "idler", "alert", "pause"], 20)
	if perm["shown"] != narrow["shown"] \
			or perm["dropped"] != narrow["dropped"]:
		fails.append("order dependence")
	# width returning restores everything in the same computation
	var back := Owner.layout(all, 80)
	if back["shown"] != wide["shown"] or not back["dropped"].is_empty():
		fails.append("no recovery")
	# idler abbreviates before it drops
	var mid := Owner.layout(["pause", "alert", "idler", "z_level"], 24)
	if mid["shown"].get("idler", "") != "abbreviated":
		fails.append("idler abbrev " + str(mid))
	# refusals
	if Owner.layout(["bogus"], 80)["ok"]: fails.append("unknown claimant")
	if Owner.layout(all, -1)["ok"]: fails.append("negative width")
	if Owner.table_row("pause", "bogus")["ok"]: fails.append("unknown conflict")
	if fails.is_empty():
		print("verify_prompt_11_9_gate PASS PARTIAL census 18")
		quit(0)
	else:
		push_error("verify_prompt_11_9_gate FAIL " + str(fails))
		quit(1)
