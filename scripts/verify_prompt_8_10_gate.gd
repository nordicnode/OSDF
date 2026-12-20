extends SceneTree
## Prompt 8.10 gate PARTIAL.
const Owner = preload("res://scripts/footer_indicator_budget.gd")
var failures := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		failures += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 4, "census 4 CHR families")
	for r in rows:
		check(r["ok"], "row ok")
		for k in ["bound", "indicator", "width_domain",
				"at_cap", "overflow_loser", "drop_order",
				"signal", "search_count", "identity",
				"disambiguator"]:
			check(String(r[k]).length() > 0, "tuple " + k)
		check("interim" in r["label"], "interim label")
		check(r["verify"].size() == 3, "verify rows")
	check(Owner.GENUINE["page_spaces"] == 2, "two spaces")
	check(not Owner.GENUINE["page_shares_footer"],
		"page never shares footer")
	check(not Owner.GENUINE["list_footer_indicator_evidenced"],
		"no list footer indicator evidenced")
	check(not Owner.GENUINE["list_footer_esc_hint_evidenced"],
		"no list Esc hint evidenced")
	check(Owner.page_indicator(15, 15) == "Page  15/15",
		"genuine page form exact")
	# Six-figure indicator whole at min grid 80.
	var hints := [
		{"text": "v: View Unit", "class": "primary"},
		{"text": "z: Go to Unit", "class": "primary"},
		{"text": "x: Remove Worker", "class": "secondary"},
		{"text": "ESC: Back", "class": "esc"}]
	var wide := Owner.layout("TEXT", 80, hints,
		123456, 654321)
	check(wide["ok"] and wide["indicator_whole"],
		"six-figure indicator whole")
	check("Page  123456/654321" in wide["rendered"],
		"indicator untruncated, no cap")
	check(not ("999+" in wide["rendered"]), "no capped form")
	# Narrow: whole hints drop lowest first,
	# Esc (printed by this surface) last,
	# marker signals the loss.
	var narrow := Owner.layout("LIST", 30, hints, 1, 1)
	check(narrow["rendered"].length() <= 30, "fits width")
	check(narrow["marker"], "dropped-hint marker")
	check(narrow["dropped"][0] == "x: Remove Worker",
		"secondary drops before primary")
	check("ESC: Back" in narrow["rendered"],
		"printed Esc hint survives")
	for d in narrow["dropped"]:
		check(not (String(d) in narrow["rendered"]),
			"dropped hint absent whole")
	# No Esc hint invented where surface
	# prints none.
	var noesc := Owner.layout("LIST", 80,
		[{"text": "v: View Unit", "class": "primary"}],
		1, 1)
	check(not ("ESC" in noesc["rendered"]),
		"no invented Esc hint")
	check(not noesc["marker"], "complete footer no marker")
	# Search count drops before hints, whole
	# or not at all; zero distinct from dropped.
	var sc := Owner.layout("LIST", 34, hints, 1, 1, 123456)
	check(sc["dropped"][0] == "search_count",
		"search count loser first")
	check(not ("Matches" in sc["rendered"]),
		"count dropped whole, never truncated")
	var zero := Owner.layout("LIST", 80, [], 1, 1, 0)
	check(zero["rendered"] == "Matches: 0",
		"zero count prints, distinct from dropped")
	# Indicator wider than grid: stated whole.
	var over := Owner.layout("TEXT", 10, [], 123456, 654321)
	check(over["rendered"] == "Page  123456/654321",
		"over-grid indicator stated, never clipped")
	# Refusals.
	check(not Owner.layout("BOGUS", 80, [], 1, 1)["ok"],
		"unknown family refused")
	check(not Owner.layout("LIST", 80,
		[{"text": "x", "class": "bogus"}], 1, 1)["ok"],
		"unknown hint class refused")
	check(not Owner.budget_row("BOGUS")["ok"],
		"unknown budget family refused")
	if failures == 0:
		print("verify_prompt_8_10_gate PASS PARTIAL")
	quit(1 if failures > 0 else 0)
