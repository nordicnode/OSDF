extends SceneTree
## Prompt 4.14 gate PASS PARTIAL: claimant-pair census
## revealed+unrevealed, mask exempts nothing, winner
## invariant to insertion permutation and flash phase,
## stacked tie by stable id, hazards ruled.
const Owner := preload("res://scripts/overlay_exception_precedence.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 162, "census 9x9x2=162")
	for r in rows:
		for k in ["claimants", "resource", "decided_when",
				"rank_composition", "winner", "exemption_scope",
				"exemption_duration", "stacking_ceiling",
				"tie_break", "loser_fate", "evaluation_order",
				"colour_flash_inheritance", "feedback_surface"]:
			check(r.has(k) and str(r[k]) != "", "tuple " + k)
		check("VERIFY-35.16-precedence" in r["verify"], "verify")
		check("interim" in r["label"] and "non-classic" in r["label"],
			"interim")
		if not r["revealed"]:
			check(r["winner"] == "mask", "unrevealed mask wins")
	check(Owner.row("nonsense", "item", true).is_empty(),
		"unknown claimant refused")
	check(Owner.row("terrain", "terrain", true)["impossible"] != "",
		"impossible printed not omitted")
	# Every pair, permuted insertion, both flash phases.
	var classes: Array = Owner.CLASSES
	for a in classes:
		for b in classes:
			var stack := [{"class": a, "id": 7, "glyph": "A"},
				{"class": b, "id": 3, "glyph": "B"}]
			var rev := [stack[1], stack[0]]
			for revealed in [true, false]:
				for phase in [0, 1]:
					var r1: Dictionary = Owner.resolve(stack, revealed, phase)
					var r2: Dictionary = Owner.resolve(rev, revealed, phase)
					check(r1["winner_class"] == r2["winner_class"]
						and r1["winner_id"] == r2["winner_id"],
						"permutation invariant %s/%s" % [a, b])
					if not revealed:
						check(r1["winner_class"] == "mask"
							and r1["exemption"] == "none",
							"mask no exemption")
	# Designation beats animation; overlay beats designation.
	var d: Dictionary = Owner.resolve(
		[{"class": "animation", "id": 1, "glyph": "~"},
		 {"class": "designation", "id": 2, "glyph": "+"}], true, 0)
	check(d["winner_class"] == "designation", "designation>animation")
	var o: Dictionary = Owner.resolve(
		[{"class": "designation", "id": 2, "glyph": "+"},
		 {"class": "overlay", "id": 1, "glyph": "X"}], true, 1)
	check(o["winner_class"] == "overlay", "overlay>designation")
	# Stacked creatures: stable id, never insertion order.
	var s1: Dictionary = Owner.resolve(
		[{"class": "creature", "id": 9, "glyph": "c"},
		 {"class": "creature", "id": 4, "glyph": "d"}], true, 0)
	var s2: Dictionary = Owner.resolve(
		[{"class": "creature", "id": 4, "glyph": "d"},
		 {"class": "creature", "id": 9, "glyph": "c"}], true, 0)
	check(s1["winner_id"] == 4 and s2["winner_id"] == 4,
		"stacked stable id")
	check(Owner.resolve([], true, 0).is_empty(), "empty refused")
	check(Owner.resolve([{"class": "bogus", "id": 1}], true, 0).is_empty(),
		"bogus refused")
	check(Owner.hazards().size() == 3, "hazards 3")
	if fails == 0:
		print("verify_prompt_4_14_gate PASS PARTIAL VERIFY-35.16-precedence")
	else:
		print("verify_prompt_4_14_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
