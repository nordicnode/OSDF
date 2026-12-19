extends SceneTree

## Prompt 2.19 gate: tile failure forms. Self-test plus
## staged in-memory interrupted fluid/cave-in/
## temperature, failed connectivity and inconsistent
## flag legs, PARTIAL naming
## VERIFY-47.16-2-19-failure and Prompt 70.42.
## No fixture files written, no player save touched.

const Owner := preload("res://scripts/tile_failure_forms.gd")
var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 120, "120 census rows")
	check(int(v["impossible"]) == 15, "15 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")

	# Fluid interrupted during sweep: completed moves
	# stand, remainder deferred, volume conserved.
	var depths := {"a": 7, "b": 0, "c": 0, "d": 3}
	var moves := [["a", "b", 2], ["a", "c", 2],
		["d", "c", 1]]
	var full := Owner.apply_fluid_moves(depths, moves, -1)
	check(full["ok"] and full["applied"] == 3
		and full["volume_conserved"]
		and full["total_after"] == 10,
		"undisturbed fluid success conserves volume")
	var cut := Owner.apply_fluid_moves(depths, moves, 1)
	check(cut["ok"] and cut["applied"] == 1
		and cut["deferred"].size() == 2
		and cut["volume_conserved"]
		and cut["depths"]["a"] == 5
		and cut["depths"]["b"] == 2,
		"interrupted fluid: standing move, deferred rest")
	var resumed := Owner.apply_fluid_moves(
		cut["depths"], cut["deferred"], -1)
	check(resumed["ok"]
		and resumed["depths"] == full["depths"],
		"forward-repair next sweep reaches same state")
	var before := Owner.apply_fluid_moves(depths, moves, 0)
	check(before["applied"] == 0
		and before["depths"] == depths,
		"failure before unit applies nothing")
	check(not Owner.apply_fluid_moves(
		{"a": 1, "b": 7}, [["a", "b", 1]], -1)["ok"],
		"volume creation past cap refused")
	check(not Owner.apply_fluid_moves(
		{"a": 1, "b": 0}, [["a", "b", 2]], -1)["ok"],
		"volume destruction refused")

	# Cave-in retry idempotent under work id.
	var state := {"fallen_tiles": [], "damage": {},
		"applied_work_ids": []}
	var hit := Owner.apply_collapse(state, "collapse-1",
		["t1", "t2"], {"dwarf_a": 5})
	check(hit["ok"] and not hit["already_applied"]
		and hit["state"]["damage"]["dwarf_a"] == 5,
		"collapse sub-effects persist")
	var retry := Owner.apply_collapse(hit["state"],
		"collapse-1", ["t1", "t2"], {"dwarf_a": 5})
	check(retry["ok"] and retry["already_applied"]
		and retry["state"]["damage"]["dwarf_a"] == 5,
		"retry same work id never double damage")
	check(not Owner.apply_collapse(state, "",
		["t1"], {})["ok"],
		"retry without idempotence key refused")
	check(Owner.retry_attempt(0)["ok"]
		and Owner.retry_attempt(2)["ok"]
		and not Owner.retry_attempt(3)["ok"],
		"retry bound 3 with loop detection")

	# Temperature degraded repair, delta named.
	var temp := Owner.repair_temperature(
		{"t1": 10000, "t2": 10100, "t3": 99999}, ["t3"])
	check(temp["ok"] and temp["temps"]["t3"] == 10050
		and temp["report"][0]["heat_delta"] == -89949
		and temp["surfaced"],
		"inconsistent temperature recomputed, delta named")
	check(not Owner.repair_temperature(
		{"t1": 1}, ["t1"])["ok"],
		"no consistent neighbour refused")

	# Pathing degraded: prior filtered by current
	# passability, stale by revision, forbidden refused.
	var conn := Owner.degraded_connectivity(
		{"r1": ["t1", "t2", "t3"]}, ["t1", "t3"], 4, 5)
	check(conn["degraded"] and conn["stale_detected"]
		and conn["regions"]["r1"] == ["t1", "t3"],
		"degraded connectivity filtered, stale detected")
	var current := Owner.degraded_connectivity(
		{"r1": ["t1"]}, ["t1"], 5, 5)
	check(not current["degraded"],
		"current connectivity not degraded")
	check(not Owner.path_offered(["t1", "t2"], ["t2"])["ok"]
		and Owner.path_offered(["t1", "t3"], ["t2"])["ok"],
		"no path through forbidden tile")

	# Flag integrity: detect, forward-repair, surfaced.
	var bad := {"fluid_depth": 3, "flow_flag": false,
		"support_flag": true, "structure": false,
		"occupied_flag": true, "occupant": ""}
	var issues := Owner.detect_inconsistent(bad)
	check(issues.size() == 3, "three inconsistencies detected")
	var fixed := Owner.repair_flags(bad)
	check(fixed["ok"] and fixed["consistent"]
		and not fixed["silent"]
		and fixed["report"].size() == 3,
		"forward-repair surfaced, never silent")
	var again := Owner.repair_flags(fixed["tile"])
	check(again["report"].is_empty(),
		"already-recovered state recovers as no-op")

	# Hazards refused, rowed forms accepted.
	for hazard in ["volume_created_on_interrupt",
			"volume_destroyed_on_interrupt",
			"cavein_retry_double_damage",
			"stale_connectivity_forbidden_path",
			"silent_flag_self_heal",
			"silent_swallow_without_justification",
			"retry_without_idempotence_key",
			"degraded_mode_without_bounds",
			"rollback_after_observed_damage",
			"invented_recovery"]:
		check(not Owner.resolve_claim(hazard)["ok"],
			"hazard refused " + hazard)
	check(Owner.resolve_claim(
		"forward_repair_next_sweep")["ok"]
		and Owner.resolve_claim(
			"surfaced_forward_repair")["ok"],
		"rowed forms accepted")

	# Roundtrip verbatim, forged state refused.
	var fstate := {"deferred": cut["deferred"],
		"applied_work_ids": ["collapse-1"],
		"degraded": {"active": true,
			"bounds": "prior connectivity filtered"},
		"repair_report": fixed["report"]}
	var back := Owner.deserialize(Owner.serialize(fstate))
	check(back["ok"]
		and back["applied_work_ids"] == ["collapse-1"]
		and back["deferred"].size() == 2,
		"roundtrip preserves failure/recovery state")
	var forged := Owner.serialize(fstate)
	forged["applied_work_ids"] = ["x", "x"]
	check(not Owner.deserialize(forged)["ok"],
		"duplicate applied work id refused")
	forged = Owner.serialize(fstate)
	forged["degraded"] = {"active": true, "bounds": ""}
	check(not Owner.deserialize(forged)["ok"],
		"degraded without bounds refused")
	forged = Owner.serialize(fstate)
	forged["repair_report"] = [{"issue": "x",
		"surfaced": false}]
	check(not Owner.deserialize(forged)["ok"],
		"silent repair entry refused")
	check(not Owner.deserialize({"deferred": []})["ok"],
		"missing fields refused")

	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("VERIFY-47.16-2-19-failure") >= 1,
		"register row present")

	if fails == 0:
		print("verify_prompt_2_19_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_19_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
