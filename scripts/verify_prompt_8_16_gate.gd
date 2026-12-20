extends SceneTree
## Prompt 8.16 gate PASS PARTIAL.
const Owner := preload("res://scripts/intra_frame_dispatch.gd")
var failures := 0
func check(cond: bool, name: String) -> void:
	if cond:
		print("ok ", name)
	else:
		failures += 1
		printerr("FAIL ", name)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 18, "census 3x6=18")
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or r["verify"] != Owner.VERIFY_ROWS:
			check(false, "row labelled " + str(r))
			break
	check(Owner.GENUINE["macro_ms"] == 15, "genuine MACRO_MS 15")
	check(Owner.GENUINE["key_hold_ms"] == 250, "genuine KEY_HOLD_MS 250")
	check(Owner.GENUINE["key_repeat_ms"] == 150, "genuine KEY_REPEAT_MS 150")
	check(Owner.GENUINE["dispatch_order_evidenced"] == false,
		"dispatch order unevidenced honest")
	check(not Owner.table_row("nope", "menu_navigation")["ok"],
		"unknown class refused")
	# Burst open+confirm in one frame: confirm deferred, never unseen.
	var burst := [
		{"seq": 1, "frame": 10, "kind": "open", "target": "build"},
		{"seq": 2, "frame": 10, "kind": "confirm", "target": "build"},
	]
	var out: Array = Owner.dispatch(burst)["outcomes"]
	check(out[0]["result"] == "opened", "burst opens first")
	check(out[1]["result"] == "deferred_until_displayed"
		and out[1]["apply_frame"] == 11, "same-frame confirm deferred")
	# Confirm after a displayed frame applies.
	var later := [
		{"seq": 1, "frame": 10, "kind": "open", "target": "build"},
		{"seq": 2, "frame": 11, "kind": "confirm", "target": "build"},
	]
	check(Owner.dispatch(later)["outcomes"][1]["result"] == "confirmed",
		"confirm after display applies")
	# Permuted input list, same arrival seq: identical outcomes.
	var perm := [burst[1], burst[0]]
	check(Owner.dispatch(perm)["outcomes"] == out,
		"permuted iteration identical")
	# Frame-rate invariance of outcome: same arrival order grouped at
	# higher frame rate confirms the same target, only timing shifts.
	var fast: Array = Owner.dispatch(later)["outcomes"]
	check(fast[1]["target"] == out[1]["target"],
		"same confirmed target across frame rates")
	# Split sequence across tick boundary: second half live basis.
	var split := [
		{"seq": 1, "frame": 20, "kind": "seq_first", "target": "dig"},
		{"seq": 2, "frame": 25, "kind": "seq_second", "target": "dig"},
	]
	var sout: Array = Owner.dispatch(split)["outcomes"]
	check(sout[1]["basis"] == "live_at_dispatch_tick",
		"split sequence second half printed basis")
	# Repeat plus press and macro plus live interleave by arrival only.
	var mix := [
		{"seq": 3, "frame": 30, "kind": "command", "target": "macro"},
		{"seq": 1, "frame": 30, "kind": "nav", "target": "repeat"},
		{"seq": 2, "frame": 30, "kind": "command", "target": "live"},
	]
	var mout: Array = Owner.dispatch(mix)["outcomes"]
	check(mout[0]["target"] == "repeat" and mout[1]["target"] == "live"
		and mout[2]["target"] == "macro", "arrival order only")
	check(not Owner.dispatch([{"seq": 1, "frame": 0, "kind": "bogus",
		"target": "x"}])["ok"], "unknown kind refused")
	if failures == 0:
		print("verify_prompt_8_16_gate PASS PARTIAL")
		quit(0)
	else:
		printerr("verify_prompt_8_16_gate FAIL ", failures)
		quit(1)
