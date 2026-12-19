extends SceneTree
## Prompt 5.7 gate PASS PARTIAL: per-state encoding
## census, no underline channel, monochrome collapse
## census reconciled both directions, global phase
## encodes no entry tick or identity, colour-edit
## merges detected and warned, hazards labelled.
const Owner := preload(
	"res://scripts/redundant_state_encoding.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 23, "census 23 states")
	for r in rows:
		for k in ["state", "colour_cue",
				"flashing_cue", "redundant_cue",
				"monochrome_key", "phase_rule",
				"colour_edit_rule", "verify",
				"label"]:
			check(r.has(k) and str(r[k]) != "",
				"tuple " + k)
		check(r["verify"] == Owner.VERIFY_ROW,
			"verify row")
		check("interim" in r["label"], "label")
		check(not ("underline" in
			str(r["redundant_cue"]) and
			"no underline" not in
			str(r["redundant_cue"])),
			"no underline cue " + r["state"])
		# Colour-only is a printed verdict, never
		# omission.
		if r["colour_only"]:
			check("colour-only verdict" in
				r["redundant_cue"],
				"colour-only printed " + r["state"])
	check(Owner.row("bogus").is_empty(),
		"unknown state refused")
	check(Owner.monochrome_key("bogus") == "",
		"unknown key refused")
	# Collapse census both directions: listed pairs
	# share a key; unlisted pairs differ.
	var pairs: Array = Owner.collapse_pairs()
	var listed := {}
	for p in pairs:
		listed[p[0] + "|" + p[1]] = true
		check(Owner.monochrome_key(p[0]) ==
			Owner.monochrome_key(p[1]),
			"collapse shares key")
	for i in Owner.STATES.size():
		for j in range(i + 1, Owner.STATES.size()):
			var a: String = Owner.STATES[i]
			var b: String = Owner.STATES[j]
			var same: bool = \
				Owner.monochrome_key(a) == \
				Owner.monochrome_key(b)
			check(same == listed.has(a + "|" + b),
				"census reconciles " + a + "/" + b)
	check(pairs.size() > 0,
		"known collapses listed, not hidden")
	# Phase: two units entering at different ticks
	# share global phase; identity/entry unused.
	for tick in [0, 1, 7, 50, 101, 1000]:
		check(Owner.flash_phase(tick, 20, 3, 11) ==
			Owner.flash_phase(tick, 20, 97, 42),
			"phase entry/identity invariant")
		check(Owner.flash_on(tick, 20, 3, 11) ==
			Owner.flash_on(tick, 20, 97, 42),
			"flash synchronised global clock")
	check(Owner.flash_phase(5, 0, 0, 0) == -1,
		"bad period refused")
	# Colour edit: remap merge detected + warned;
	# distinct remap reports nothing.
	var merged: Array = Owner.colour_edit_collapses({
		"berserk": "255,0,0", "invader": "255,0,0",
		"dead": "0,0,0"})
	check(merged.size() == 1, "edit merge detected")
	check("warned" in merged[0][3],
		"edit merge warned, not silent")
	check(Owner.colour_edit_collapses({
		"berserk": "255,0,0",
		"invader": "0,255,0"}).is_empty(),
		"distinct remap no collapse")
	check(Owner.hazards().size() == 5, "hazards 5")
	for h in Owner.hazards():
		check(h[1] == "repaired-interim",
			"hazard labelled")
	if fails == 0:
		print("verify_prompt_5_7_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " collapses=",
			pairs.size())
	else:
		print("verify_prompt_5_7_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
