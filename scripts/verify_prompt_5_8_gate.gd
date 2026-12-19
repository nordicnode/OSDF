extends SceneTree
## Prompt 5.8 gate PASS PARTIAL: total order,
## both acquisition orders same winner, no
## blend, preemption cap alternation, winner
## clear recovery, loser fate, hazards.
const Owner := preload(
	"res://scripts/flashing_state_precedence.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 10, "census 10 pairs")
	for r in rows:
		for k in ["claimants", "rank", "composition",
				"exemption", "stacking_ceiling",
				"tie_break", "winner", "loser",
				"loser_fate", "evaluation",
				"feedback", "verify", "label"]:
			check(r.has(k) and str(r[k]) != "",
				"tuple " + k)
		check(r["verify"] == Owner.VERIFY_ROW, "verify")
		check("interim" in r["label"], "label")
		check("never blend" in r["composition"],
			"no blend genuine cell")
		check(str(Owner.ALTERNATE_PERIOD_TICKS) in
			r["composition"], "printed period")
		# Both acquisition orders, same winner.
		var a: String = r["claimants"][0]
		var b: String = r["claimants"][1]
		check(Owner.resolve([a, b], 0, 0)["winner"]
			== r["winner"], "order ab " + a + b)
		check(Owner.resolve([b, a], 0, 0)["winner"]
			== r["winner"], "order ba " + a + b)
		check(Owner.pair_row(b, a)["winner"]
			== r["winner"], "pair symmetric")
	check(Owner.pair_row("mood", "mood").is_empty(),
		"self pair refused")
	check(Owner.pair_row("bogus", "mood").is_empty(),
		"unknown refused")
	check(Owner.resolve([], 0, 0).is_empty(),
		"empty refused")
	check(Owner.resolve(["bogus"], 0, 0).is_empty(),
		"unknown set refused")
	# Winner clears: next claimant shows.
	var full := ["profession", "legendary", "mood"]
	check(Owner.resolve(full, 0, 0)["shown"] == "mood",
		"top shown")
	check(Owner.resolve(["profession", "legendary"],
		0, 0)["shown"] == "legendary",
		"recovery on winner clear")
	# Cap: before cap transient suppresses; after
	# cap alternation shows persistent identity in
	# second half-period, never permanently hidden.
	check(Owner.resolve(["mood", "profession"], 0,
		Owner.PREEMPT_CAP_TICKS - 1)["shown"]
		== "mood", "pre-cap suppress")
	check(Owner.resolve(["mood", "profession"],
		Owner.ALTERNATE_PERIOD_TICKS,
		Owner.PREEMPT_CAP_TICKS)["shown"]
		== "profession", "post-cap alternate")
	check(Owner.resolve(["mood", "profession"], 0,
		Owner.PREEMPT_CAP_TICKS)["shown"] == "mood",
		"post-cap first phase")
	# Losers recorded, never dropped.
	var res: Dictionary = Owner.resolve(full, 0, 0)
	check(res["losers"].size() == 2, "losers kept")
	for l in res["losers"]:
		check("suppressed-recorded" in l[1],
			"loser fate printed")
	check(Owner.hazards().size() == 4, "hazards 4")
	for h in Owner.hazards():
		check(h[1] == "repaired-interim", "hazard label")
	if fails == 0:
		print("verify_prompt_5_8_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " pairs=", rows.size())
	else:
		print("verify_prompt_5_8_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
