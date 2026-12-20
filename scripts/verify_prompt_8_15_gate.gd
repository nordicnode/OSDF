extends SceneTree
## Prompt 8.15 gate PASS PARTIAL.
const Owner := preload("res://scripts/name_generator_distribution.gd")
var failures := 0
func check(cond: bool, name: String) -> void:
	if cond:
		print("ok ", name)
	else:
		failures += 1
		printerr("FAIL ", name)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 24, "census 6x4=24")
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or r["verify"] != Owner.VERIFY_ROWS:
			check(false, "row labelled " + str(r))
			break
	check(Owner.GENUINE["world_name_random_bind"].contains("KEY:N"), "genuine world random bind")
	check(Owner.GENUINE["choose_name_random_bind"].contains("KEY:r"), "genuine choose random bind")
	check(Owner.GENUINE["weighting_evidenced"] == false, "weighting unevidenced honest")
	check(Owner.table_row("world_name", "root")["stream"].begins_with("presentation_only"), "presentation stream only")
	check(not Owner.table_row("nope", "root")["ok"], "unknown surface refused")
	# Two-name support negative control: reproducible, both reachable,
	# immediate repeats permitted, proportions sane over many draws.
	var support := ["Alpha", "Beta"]
	var a := [42]
	var seq_a := []
	for i in 2000:
		seq_a.append(Owner.draw(support, a)["value"])
	var b := [42]
	var same := true
	for i in 2000:
		if Owner.draw(support, b)["value"] != seq_a[i]:
			same = false
	check(same, "pinned seed reproducible, no entropy reseed")
	check(seq_a.count("Alpha") > 800 and seq_a.count("Alpha") < 1200, "uniform proportions two-name support")
	var repeats := 0
	for i in range(1, seq_a.size()):
		if seq_a[i] == seq_a[i - 1]:
			repeats += 1
	check(repeats > 0, "immediate repeats permitted as rowed")
	check(not Owner.draw([], [1])["ok"], "empty support refused")
	if failures == 0:
		print("verify_prompt_8_15_gate PASS PARTIAL")
		quit(0)
	else:
		printerr("verify_prompt_8_15_gate FAIL ", failures)
		quit(1)
