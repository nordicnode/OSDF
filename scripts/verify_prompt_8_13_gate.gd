extends SceneTree
## Prompt 8.13 gate PARTIAL.
const Owner = preload(
	"res://scripts/typed_search_precedence.gd")
var failures := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		failures += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 40, "census 4x10")
	for r in rows:
		check(r["ok"], "row ok")
		for k in ["claimants", "resource",
				"rank", "winner", "effect",
				"exemption_scope",
				"exemption_duration",
				"stacking_ceiling", "tie_break",
				"case_pair", "loser_fate",
				"evaluation_order", "feedback",
				"hazards"]:
			check(String(r[k]).length() > 0,
				"tuple " + k)
		check("interim" in r["label"], "label")
		check(r["verify"] ==
			["VERIFY-35.19-precedence"],
			"verify row")
		check("never queued" in r["loser_fate"],
			"loser fate printed")
	check(Owner.GENUINE[
		"case_pairs_distinct_binds"], "pin case")
	check(Owner.GENUINE["leavescreen"] ==
		"SYM:0:ESC", "pin esc")
	check(Owner.GENUINE[
		"dual_event_generation"], "pin dual")
	check(not Owner.GENUINE[
		"winner_evidenced"], "honest")
	# Exit never swallowed, any open field.
	for ctx in ["typed_search",
			"numeric_entry", "name_field"]:
		check(Owner.table_row(ctx,
			"exit_esc")["winner"] == "exit",
			"exit wins " + ctx)
	# Letters are text while open, both cases.
	for kc in ["lower_letter", "upper_letter"]:
		check(Owner.table_row("typed_search",
			kc)["winner"] ==
			"search_character", "text " + kc)
		check(Owner.table_row("name_field",
			kc)["winner"] ==
			"search_character", "name " + kc)
	# Numeric field refuses letters, takes digits.
	check(Owner.table_row("numeric_entry",
		"lower_letter")["winner"] == "none",
		"numeric refuses letter")
	check(Owner.table_row("numeric_entry",
		"digit")["winner"] ==
		"search_character", "numeric digit")
	# Closed: no search claimant.
	check(Owner.table_row("closed",
		"lower_letter")["winner"] ==
		"global_or_screen_local", "closed dispatch")
	# Permuted claimant order, same winner.
	var all := ["search_character",
		"screen_local", "global_hotkey"]
	var rev := ["global_hotkey",
		"screen_local", "search_character"]
	var a := Owner.resolve("typed_search",
		"lower_letter", all)
	var b := Owner.resolve("typed_search",
		"lower_letter", rev)
	check(a["winner"] == b["winner"],
		"order independent")
	check(a["winner"] == "search_character",
		"text beats global")
	check(a["dropped_count"] == 2,
		"losers dropped with count")
	var e := Owner.resolve("typed_search",
		"exit_esc", ["exit", "search_character",
		"global_hotkey"])
	check(e["winner"] == "exit", "exit resolve")
	# Refusals.
	check(not Owner.table_row("x",
		"digit")["ok"], "unknown context")
	check(not Owner.table_row("closed",
		"x")["ok"], "unknown key class")
	if failures == 0:
		print("PASS PARTIAL verify_prompt_8_13_gate")
	else:
		print("FAILURES: ", failures)
	quit(1 if failures else 0)
