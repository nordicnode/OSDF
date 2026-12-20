extends SceneTree
## Prompt 7.10 gate PARTIAL.
const Owner = preload("res://scripts/aid_anchor_identity.gd")
var failures := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		failures += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 16, "census 4x4")
	for r in rows:
		check(r["ok"], "row ok")
		check(r["verify"] == "VERIFY-37.17-identity", "verify row")
		check("interim" in r["label"], "interim label")
		check(r["fate_by_transition"].size() == 7, "7 transitions")
		check(r["heir_or_successor"].begins_with("none"), "no heir")
	check(Owner.GENUINE["hotkey_slots"] == 16, "16 slots")
	check(Owner.GENUINE["placement_by_cursor"], "cursor placement")
	check(not Owner.GENUINE["anchor_fate_evidenced"], "fate unevidenced")
	# Coordinate aids stay through every history.
	var hist := [
		{"transition": "move", "entity_id": 7, "epoch": 1, "pos": Vector3i(9, 9, 1)},
		{"transition": "haul", "entity_id": 7, "epoch": 1, "pos": Vector3i(3, 3, 0)},
		{"transition": "death", "entity_id": 7, "epoch": 1, "pos": Vector3i(3, 3, 0)},
		{"transition": "rename", "entity_id": 7, "epoch": 1, "pos": Vector3i(3, 3, 0)}]
	for aid in ["note", "hotkey_slot", "patrol_waypoint"]:
		var r := Owner.resolve(aid, "unit", Vector3i(5, 5, 1), 7, 1, hist)
		check(r["ok"] and r["pos"] == Vector3i(5, 5, 1), aid + " stays")
		check(not r["retargeted"], aid + " no retarget")
	# Follow tracks same ID+epoch, tombstones on death.
	var f := Owner.resolve("follow_target", "unit",
		Vector3i(5, 5, 1), 7, 1, hist)
	check(f["pos"] == Vector3i(3, 3, 0), "follow tracks")
	check(f["state"] == "tombstone", "follow tombstones")
	# Replacement / namesake / reused ID never retarget.
	var repl := [
		{"transition": "move", "entity_id": 8, "epoch": 1, "pos": Vector3i(1, 1, 1)},
		{"transition": "move", "entity_id": 7, "epoch": 2, "pos": Vector3i(2, 2, 1)}]
	var g := Owner.resolve("follow_target", "unit",
		Vector3i(5, 5, 1), 7, 1, repl)
	check(g["pos"] == Vector3i(5, 5, 1), "no replacement retarget")
	# Refusals.
	check(not Owner.row("bogus", "unit")["ok"], "unknown aid refused")
	check(not Owner.row("note", "bogus")["ok"], "unknown anchor refused")
	check(not Owner.resolve("note", "unit", Vector3i.ZERO, 1, 1,
		[{"transition": "bogus"}])["ok"], "unknown transition refused")
	check(Owner.hazards().size() == 4, "hazards ruled")
	if failures == 0:
		print("verify_prompt_7_10_gate PASS PARTIAL")
	quit(1 if failures else 0)
