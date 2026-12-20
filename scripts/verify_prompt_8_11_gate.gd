extends SceneTree
## Prompt 8.11 gate PARTIAL.
const Owner = preload("res://scripts/open_screen_mutation.gd")
var failures := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		failures += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 48, "census 4 families x 12 transitions")
	for r in rows:
		check(r["ok"], "row ok")
		for k in ["selector", "page", "hints",
				"feedback", "esc"]:
			check(String(r[k]).length() > 0, "tuple " + k)
		check("interim" in r["label"], "interim label")
		check(r["verify"].size() == 3, "verify rows")
	check(Owner.GENUINE["leavescreen"] == "SYM:0:ESC",
		"genuine Esc bind exact")
	check(Owner.GENUINE["page_spaces"] == 2, "two spaces")
	check(not Owner.GENUINE["mutation_fate_evidenced"],
		"mutation fate unevidenced, interim honest")
	# Empty -> first arrival: selector takes row,
	# confirm gated same beat, Esc available.
	var a := Owner.apply_mutation([], "", 0, 10,
		{"kind": "empty_to_nonempty", "new_ids": ["u1"]})
	check(a["selected"] == "u1" and a["confirm_gated"],
		"arrival selects first, gated")
	check(a["esc_available"] and not a["empty"], "esc + nonempty")
	# Non-empty -> empty: no selector, no 1/0.
	var b := Owner.apply_mutation(["u1"], "u1", 1, 10,
		{"kind": "nonempty_to_empty", "new_ids": []})
	check(b["selected"] == "" and b["empty"], "emptied, no selector")
	check(b["page_indicator"] == "", "no zero-denominator page")
	check(b["esc_available"], "esc from emptied screen")
	# Selected removed mid-set: clamp next, gated.
	var c := Owner.apply_mutation(["a", "b", "c"], "b", 1, 10,
		{"kind": "selected_removed", "new_ids": ["a", "c"]})
	check(c["selected"] == "c" and c["confirm_gated"],
		"mid removal clamps next, gated")
	# Selected removed at end: clamp previous.
	var d := Owner.apply_mutation(["a", "b", "c"], "c", 1, 10,
		{"kind": "selected_removed", "new_ids": ["a", "b"]})
	check(d["selected"] == "b", "end removal clamps previous")
	# Unselected removed / insert above: ID held,
	# no retarget, no gate.
	var e := Owner.apply_mutation(["a", "b", "c"], "c", 1, 10,
		{"kind": "inserted_above",
			"new_ids": ["x", "a", "b", "c"]})
	check(e["selected"] == "c" and not e["retargeted"]
		and e["selected_index"] == 3, "insert above holds ID")
	var f := Owner.apply_mutation(["a", "b", "c"], "b", 1, 10,
		{"kind": "unselected_removed", "new_ids": ["b", "c"]})
	check(f["selected"] == "b" and not f["confirm_gated"],
		"unselected removal holds ID ungated")
	# Rename/re-sort: same ID, new position/name;
	# selector follows ID, never name string.
	var g := Owner.apply_mutation(["a", "b"], "a", 1, 10,
		{"kind": "rename_resort", "new_ids": ["b", "a"]})
	check(g["selected"] == "a" and g["selected_index"] == 1,
		"rename/re-sort follows stable ID")
	# Merge selected away into duplicate-name row:
	# clamp, gated, never name-matched successor.
	var h := Owner.apply_mutation(["a", "b"], "a", 1, 10,
		{"kind": "merge", "new_ids": ["b"]})
	check(h["selected"] == "b" and h["confirm_gated"],
		"merge clamps gated, no name identity")
	# Split keeping original ID: selector stays.
	var i := Owner.apply_mutation(["a"], "a", 1, 10,
		{"kind": "split", "new_ids": ["a", "a2"]})
	check(i["selected"] == "a" and not i["retargeted"],
		"split keeps original ID")
	# Subject death: clamp like removal.
	var j := Owner.apply_mutation(["a", "b"], "a", 1, 10,
		{"kind": "subject_death_transform",
			"new_ids": ["b"]})
	check(j["selected"] == "b" and j["confirm_gated"],
		"subject death clamps gated")
	# Page shrink stranding current page: clamp
	# to last surviving, indicator re-derived.
	var ids := []
	for n in 25:
		ids.append("u%d" % n)
	var k := Owner.apply_mutation(ids, "u0", 3, 10,
		{"kind": "page_shrink",
			"new_ids": ids.slice(0, 5)})
	check(k["page"] == 1 and k["pages"] == 1
		and k["page_indicator"] == "Page  1/1",
		"stranded page clamps, indicator exact")
	# Refusals.
	check(not Owner.apply_mutation([], "", 0, 10,
		{"kind": "bogus"})["ok"], "unknown transition refused")
	check(not Owner.transition_row("BOGUS",
		"merge")["ok"], "unknown family refused")
	if failures == 0:
		print("verify_prompt_8_11_gate PASS PARTIAL")
	quit(1 if failures > 0 else 0)
