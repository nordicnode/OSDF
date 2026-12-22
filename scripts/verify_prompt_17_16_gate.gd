extends SceneTree
## Prompt 17.16 gate PARTIAL: list selection stability under
## concurrent row mutation. 5 list classes x 5 mutations x
## 4 keys = 100 rows (88 possible, 12 impossible printed),
## identity-tracked selection, displayed refresh after key
## dispatch at the frame boundary, confirm and zoom act on
## the identity displayed at keypress or refuse stale and
## never on a slid-in row, removed selection moves to
## successor then predecessor then clear, permuted unrelated
## insertions change neither selection nor confirm target.
## Interim behind the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/list_selection_stability.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["list_classes"]) != 5 \
			or int(c["mutations"]) != 5 \
			or int(c["keys"]) != 4 \
			or int(c["rows"]) != 100 \
			or int(c["possible_rows"]) != 88 \
			or int(c["impossible_rows"]) != 12 \
			or int(c["hazards"]) != 3 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	for cls in M.LIST_CLASSES:
		for mutation in M.MUTATIONS:
			for key in M.KEYS:
				var r: Dictionary = M.row(cls, mutation, key)
				if r.is_empty() or not bool(r["interim"]) \
						or r["verify"] != ["VERIFY-39.23-17-16-concurrency"] \
						or str(r["template_cited"]) != "70.31" \
						or str(r["host_cited"]) != "17" \
						or str(r["read_basis"]) \
							!= "displayed_snapshot_at_keypress":
					fails += 1; lines.append("row " + cls)
	if not M.row("nope", "arrival", "zoom").is_empty() \
			or bool(M.row("dead_missing", "job_completion",
				"zoom")["possible"]) \
			or bool(M.row("livestock", "job_completion",
				"view_confirm")["possible"]) \
			or not bool(M.row("jobs", "job_completion",
				"zoom")["possible"]) \
			or str(M.row("citizens", "arrival", "zoom")
				["selection_basis"]) != "identity":
		fails += 1; lines.append("impossible/basis rows")
	# Insertion above the selection: cursor stays on the
	# same identity, only its index moves after refresh,
	# and confirm still acts on that identity.
	var owner = M.new()
	owner.open_list("citizens", ["a", "b", "c", "d"], "c")
	var press: Dictionary = owner.begin_press("view_confirm")
	owner.mutate("arrival", "new1", 0)
	owner.mutate("insertion", "new2", 0)
	var acted: Dictionary = owner.dispatch_press(press)
	if str(acted["standing"]) != "acted_on_displayed_identity" \
			or str(acted["target_id"]) != "c" \
			or int(acted["live_index"]) != 4:
		fails += 1; lines.append("insert above %s" % str(acted))
	owner.refresh()
	if owner.selected_id != "c" or owner.selected_index() != 4:
		fails += 1; lines.append("identity after refresh")
	# Removal above the selection: same identity, index
	# recomputed, confirm target unchanged.
	owner.mutate("death", "new1")
	owner.mutate("removal", "a")
	owner.refresh()
	if owner.selected_id != "c" or owner.selected_index() != 2:
		fails += 1; lines.append("removal above identity")
	var press2: Dictionary = owner.begin_press("zoom")
	if str(owner.dispatch_press(press2)["target_id"]) != "c":
		fails += 1; lines.append("zoom after removal")
	# Selected row itself removed: successor, then
	# predecessor at the end, then clear when empty.
	owner.mutate("death", "c")
	if owner.selected_id != "d":
		fails += 1; lines.append("successor %s" % owner.selected_id)
	owner.refresh()
	owner.mutate("removal", "d")
	if owner.selected_id != "b":
		fails += 1; lines.append("predecessor %s" % owner.selected_id)
	owner.refresh()
	owner.mutate("removal", "new2")
	owner.mutate("removal", "b")
	owner.refresh()
	if owner.selected_id != "" or owner.selected_index() != -1:
		fails += 1; lines.append("clear when empty")
	var empty_press: Dictionary = owner.begin_press("view_confirm")
	if str(owner.dispatch_press(empty_press)["standing"]) \
			!= "refused_no_selection":
		fails += 1; lines.append("empty confirm refused")
	# Confirm in the same frame as removal of the displayed
	# row refuses stale and never acts on the slid-in row.
	var owner2 = M.new()
	owner2.open_list("jobs", ["j1", "j2", "j3"], "j2")
	var stale: Dictionary = owner2.begin_press("view_confirm")
	owner2.mutate("job_completion", "j2")
	var refused: Dictionary = owner2.dispatch_press(stale)
	if str(refused["standing"]) != "refused_stale_row_removed" \
			or str(refused["target_id"]) != "j2" \
			or owner2.selected_id != "j3":
		fails += 1; lines.append("stale refusal %s" % str(refused))
	# A press token dispatches exactly once.
	if str(owner2.dispatch_press(stale)["standing"]) \
			!= "press_already_dispatched_refused":
		fails += 1; lines.append("exactly once press")
	# Navigation uses the displayed snapshot before refresh
	# and clamps at both ends.
	var owner3 = M.new()
	owner3.open_list("citizens", ["a", "b", "c"], "b")
	owner3.mutate("arrival", "z", 0)
	if str(owner3.navigate(1)["selected_id"]) != "c" \
			or str(owner3.navigate(1)["selected_id"]) != "c" \
			or str(owner3.navigate(-1)["selected_id"]) != "b":
		fails += 1; lines.append("navigation snapshot/clamp")
	owner3.refresh()
	if owner3.selected_id != "b" or owner3.selected_index() != 2:
		fails += 1; lines.append("navigation identity refresh")
	# Permuted unrelated insertions: selection and confirm
	# target are invariant to insertion order.
	var targets: Array[String] = []
	for order in [["x", "y", "w"], ["w", "x", "y"]]:
		var o = M.new()
		o.open_list("others", ["a", "b", "c"], "b")
		for id in order:
			o.mutate("insertion", id, 0)
		o.refresh()
		var p: Dictionary = o.begin_press("zoom")
		targets.append(str(o.dispatch_press(p)["target_id"]))
		if o.selected_id != "b":
			fails += 1; lines.append("permutation selection")
	if targets != ["b", "b"]:
		fails += 1; lines.append("permutation targets %s" % str(targets))
	# Category switch restores each class's own identity.
	var owner4 = M.new()
	owner4.open_list("citizens", ["a", "b"], "b")
	owner4.open_list("dead_missing", ["d1", "d2"], "d2")
	owner4.open_list("citizens", ["a", "b", "c"])
	if owner4.selected_id != "b":
		fails += 1; lines.append("category selection restore")
	# Duplicate insertion and unknown removal are refused,
	# never silently applied.
	if str(owner4.mutate("arrival", "b")["standing"]) \
			!= "duplicate_identity_refused" \
			or str(owner4.mutate("removal", "nope")["standing"]) \
			!= "unknown_identity_refused" \
			or str(owner4.mutate("nope", "a")["standing"]) \
			!= "rejected_unknown_mutation":
		fails += 1; lines.append("mutation refusals")
	# Save and load restore selection identity, displayed
	# snapshot, pending refresh and dispatched presses.
	owner4.mutate("arrival", "new", 0)
	var restored = M.new()
	restored.load_state(owner4.save_state())
	if restored.selected_id != "b" \
			or restored.displayed_rows != owner4.displayed_rows \
			or not restored.pending_refresh:
		fails += 1; lines.append("save/load identity")
	restored.refresh()
	if restored.selected_id != "b" \
			or restored.selected_index() != 2:
		fails += 1; lines.append("save/load refresh")
	var legs: Array = M.fixture_legs()
	if legs.size() != 6:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 6:
			fails += 1; lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/list_selection_stability.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("order in which the dwarves arrived") \
			or not src.contains("Dead/Missing"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.15 owner still validates.
	var neighbour = load("res://scripts/arrival_identity.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.15 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-39.23-17-16-concurrency") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-39.23-17-16-concurrency"))
	if fails == 0:
		print("Prompt 17.16 gate PASS PARTIAL fails=0 rows=100 possible=88 impossible=12 identity=tracked refresh=after_dispatch")
	else:
		print("Prompt 17.16 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
