extends SceneTree
## Prompt 6.16 gate PASS PARTIAL: census 15
## combinations, total order permutation-proof,
## loser fates, genuine dim transform exact,
## SKY/CHASM/SHOW_FLOW tokens pinned.
const Owner := preload(
	"res://scripts/rendering_precedence.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)

func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 15, "census 15")
	for r in rows:
		for k in ["claimants", "rank", "composition",
				"winner", "exemption_scope",
				"exemption_duration", "stacking_ceiling",
				"tie_break", "loser_fate",
				"evaluation_order", "feedback_surface",
				"designation_visible", "fluid_visible",
				"dim_applied", "noise_brightened",
				"verify", "label"]:
			check(r.has(k), "tuple field " + k)
		check(r["verify"] == Owner.VERIFY_ROW, "verify row")
		check(r["noise_brightened"] == false, "noise never brightened")
		check(int(r["stacking_ceiling"]) == 1, "ceiling 1")
		# Every loser has a fate, winner never does.
		for c in r["claimants"]:
			if c == r["winner"]:
				check(not r["loser_fate"].has(c), "winner no fate")
			else:
				check(r["loser_fate"].has(c), "loser fate " + c)
	# Permuted claimant order never changes winner.
	var all := ["level_below", "unrevealed_noise",
		"fluid", "designation"]
	var perms := [all, all.duplicate()]
	perms[1].reverse()
	perms.append(["fluid", "designation",
		"level_below", "unrevealed_noise"])
	perms.append(["designation", "fluid",
		"unrevealed_noise", "level_below"])
	for p in perms:
		var r: Dictionary = Owner.resolve(p)
		check(r["winner"] == "unrevealed_noise", "hidden wins permuted")
		check(r["dim_applied"] == false, "noise exempt dim")
		check(r["designation_visible"] == false, "designation hidden under noise, rowed")
	# Pairwise winners from table alone.
	check(Owner.resolve(["fluid", "level_below"])["winner"] == "fluid", "fluid over below")
	check(Owner.resolve(["designation", "fluid"])["winner"] == "designation", "designation over fluid")
	check(Owner.resolve(["designation", "fluid"])["fluid_visible"] == true, "fluid colour preserved")
	check(Owner.resolve(["designation", "level_below"])["dim_applied"] == true, "designation dimmed below")
	check(Owner.resolve(["fluid", "level_below"])["dim_applied"] == true, "fluid dimmed below")
	check(Owner.resolve(["level_below"])["winner"] == "level_below", "below alone")
	check(Owner.resolve([])["winner"] == "", "empty none")
	check(Owner.resolve(["bogus"])["unknown_refused"] == true, "unknown refused")
	# Genuine tokens.
	check(Owner.SKY_TOKEN == [178, 3, 0, 0], "SKY token")
	check(Owner.CHASM_TOKEN == [250, 0, 0, 1], "CHASM token")
	check(Owner.SHOW_FLOW_AMOUNTS_DEFAULT == false, "flow amounts default off")
	# Genuine dim_colors exact legs.
	check(Owner.dim_cell(4, 5, 1, 4) == [0, 1, 0], "dim4 fg=bg forced 0")
	check(Owner.dim_cell(2, 0, 1, 4) == [3, 0, 0], "dim4 2->3 bold cleared")
	check(Owner.dim_cell(7, 6, 1, 4) == [3, 1, 0], "dim4 7->3 6->1")
	check(Owner.dim_cell(0, 0, 0, 4) == [0, 0, 1], "dim4 all-zero bold rescue")
	check(Owner.dim_cell(4, 2, 1, 3) == [6, 3, 0], "dim3 4->6 bg2->3")
	check(Owner.dim_cell(7, 0, 1, 3) == [3, 0, 0], "dim3 7->3")
	check(Owner.dim_cell(5, 4, 1, 2) == [0, 6, 0], "dim2 5->6 fg=bg 0")
	check(Owner.dim_cell(7, 0, 1, 1) == [7, 0, 1], "dim1 white bold kept")
	check(Owner.dim_cell(3, 0, 1, 1) == [3, 0, 0], "dim1 bold cleared")
	check(Owner.dim_cell(3, 0, 1, 0) == [3, 0, 1], "dim0 identity refused")
	check(Owner.hazards().size() == 6, "hazards 6")
	for h in Owner.hazards():
		check(h[1] == "repaired-interim", "hazard label")
	if fails == 0:
		print("verify_prompt_6_16_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " census=15")
	else:
		print("verify_prompt_6_16_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
