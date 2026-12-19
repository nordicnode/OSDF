extends SceneTree
## Prompt 4.16 gate PASS PARTIAL: class x boundary
## census, full 70.31 tuple fields, genuine serialised
## graphics sub-rows, interim elsewhere, snapshot freeze,
## exactly-once permutation invariance, mid-frame input
## and tileset fate, hazards ruled.
const Owner := preload("res://scripts/frame_state_basis.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 48, "census 8x6=48")
	for r in rows:
		for k in ["operation_reader_host", "actors_systems",
				"processing_order_key", "read_basis",
				"state_basis_words", "atomic_unit",
				"observable_intermediates", "simultaneous_claim",
				"deferred_queue", "exactly_once",
				"permutation_invariance", "animation_phase_basis",
				"input_effective_tick", "visible_internal_boundary",
				"impossible", "verify", "label"]:
			check(r.has(k) and str(r[k]) != "" or k == "impossible",
				"tuple field " + k)
		check(r["verify"] == Owner.VERIFY_ROW, "verify row")
		check("snapshot tick N" in r["read_basis"], "snapshot basis")
	check(Owner.row("bogus", "tick_boundary").is_empty(), "unknown class refused")
	check(Owner.row("terrain", "bogus").is_empty(), "unknown boundary refused")
	check(Owner.row("tileset_atlas", "within_tick")["impossible"] != "",
		"atlas within tick impossible")
	# Snapshot freeze: live mutation after compose cannot
	# alter composing frame (move/death/announcement).
	var live := {"tick": 100, "entity_pos": [10, 10],
		"announcements": ["a"]}
	var frame: Dictionary = Owner.compose(live)
	live["tick"] = 101
	live["entity_pos"] = [11, 10]
	live["announcements"].append("b")
	check(frame["tick"] == 100, "frame tick frozen")
	check(frame["entity_pos"] == [10, 10], "entity pos frozen")
	check(frame["announcements"] == ["a"], "announcement not ahead")
	# Exactly once + permutation invariance, crowded field.
	var ids: Array = []
	for i in range(500, 0, -1):
		ids.append(i)
	ids.append(250)
	var a: Array = Owner.draw_list(ids)
	ids.reverse()
	var b: Array = Owner.draw_list(ids)
	check(a == b, "permutation invariant")
	check(a.size() == 500, "exactly once 500")
	check(a[0] == 1 and a[499] == 500, "stable id order")
	# Mid-frame input / tileset fate.
	check(Owner.input_effective_tick(100) == 101, "input next tick")
	check(Owner.tileset_effective_frame(7) == 8, "tileset next frame")
	check(Owner.hazards().size() == 5, "hazards 5")
	for h in Owner.hazards():
		check(h[1] == "repaired-interim", "hazard labelled interim")
	if fails == 0:
		print("verify_prompt_4_16_gate PASS PARTIAL ", Owner.VERIFY_ROW)
	else:
		print("verify_prompt_4_16_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
