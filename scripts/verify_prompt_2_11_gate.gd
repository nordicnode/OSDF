extends SceneTree

## Prompt 2.11 gate: tile-field concurrent writers,
## commit order, read snapshot, lost-update exclusion.
## Self-test plus staged in-memory competing-writer,
## permutation, pause/save and queue legs, PARTIAL
## naming VERIFY-39.16-2-11-concurrency.
## No fixture files written; no player save touched.

const Owner := preload(
	"res://scripts/tile_field_concurrency.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"], " impossible=",
		v["impossible"], " fields=", v["fields"],
		" writers=", v["writers"])
	check(int(v["rows"]) == 160, "160 rows 20x8")
	check(int(v["impossible"]) == 116,
		"116 impossible printed")
	var c: Dictionary = Owner.census()
	check(c["template"] == "70.31", "template cite")
	check(c["host_cite"] == "2", "host cite 2")
	check(c["registers_cite"] == "140.19/444.16",
		"registers cite")

	# Census diffed against shipped registry/world
	# tokens: every field named in the 2.1 registry.
	var registry_src := FileAccess.get_file_as_string(
		"res://scripts/tile_field_registry.gd")
	for field in Owner.FIELDS:
		check(registry_src.contains(
			"\"" + field + "\""),
			"registry names field " + field)
	var world_src := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world_src.contains(
		"const FLAG_REVEALED := 1 << 0"),
		"revealed flag token exists")
	check(world_src.contains("var fluid_depth"),
		"fluid depth token exists")
	check(world_src.contains("var temperature"),
		"temperature token exists")

	# Rules printed per field, never inherited.
	check(Owner.row_for("fluid_depth", "fluid_flow")
		["lost_update_rule"] == "sum", "depth sums")
	check(Owner.row_for("shape", "collapse")
		["lost_update_rule"] == "last-wins",
		"shape last-wins")
	check(Owner.row_for("tile_flags", "digging")
		["lost_update_rule"] == "merge", "flags merge")
	check(Owner.row_for("traffic_cost",
		"player_designation")["lost_update_rule"]
		== "single-writer", "traffic single writer")
	check(Owner.row_for("biome_id", "digging")
		["impossible"], "biome no tick writer")
	check(Owner.row_for("shape", "fluid_flow")
		["impossible"], "fluid cannot write shape")
	check(Owner.row_for("nope", "digging").is_empty(),
		"unrowed field no row")
	check(Owner.row_for("shape", "nope").is_empty(),
		"unrowed writer no row")

	# Decision-source hazards refused by name.
	for source in ["scan_order", "iteration_order",
			"list_order", "frame_rate",
			"silent_last_writer", "menu_path"]:
		check(not bool(Owner.resolve_claimed_source(
			source)["ok"]),
			"source refused " + source)
	check(bool(Owner.resolve_claimed_source(
		"processing_order_key")["ok"]),
		"order key source lawful")
	check(bool(Owner.resolve_claimed_source(
		"set_composition")["ok"]),
		"set composition lawful")

	# Sum field: concurrent inflows combine exactly
	# once, permuted input identical, cap excess
	# reported never silently lost.
	var inflow := [
		{"write_id": "w1", "writer": "fluid_flow",
			"delta": 3},
		{"write_id": "w2", "writer": "fluid_flow",
			"delta": 2},
		{"write_id": "w3", "writer": "digging",
			"delta": -1}]
	var r1: Dictionary = Owner.commit(
		"fluid_depth", 2, inflow)
	var permuted := [inflow[2], inflow[0], inflow[1]]
	var r2: Dictionary = Owner.commit(
		"fluid_depth", 2, permuted)
	check(bool(r1["ok"]) and int(r1["value"]) == 6,
		"depth sum 2+3+2-1=6")
	check(int(r2["value"]) == 6
		and r2["applied"] == r1["applied"],
		"depth permuted identical")
	var capped: Dictionary = Owner.commit(
		"fluid_depth", 6, [
			{"write_id": "w4", "writer": "fluid_flow",
				"delta": 4}])
	check(int(capped["value"]) == 7
		and int(capped["excess"]) == 3,
		"depth cap 7 excess 3 reported")
	var drained: Dictionary = Owner.commit(
		"fluid_depth", 1, [
			{"write_id": "w5", "writer": "digging",
				"delta": -3}])
	check(int(drained["value"]) == 0
		and int(drained["excess"]) == 2,
		"depth floor 0 excess reported")

	# Temperature deltas sum under cap.
	var temp: Dictionary = Owner.commit(
		"temperature", 10000, [
			{"write_id": "t1",
				"writer": "temperature_sim",
				"delta": 180},
			{"write_id": "t2", "writer": "fluid_flow",
				"delta": 2000}])
	check(int(temp["value"]) == 12180,
		"temperature sum exact")

	# Last-wins: collapse beats digging and
	# construction in both input orders; losers
	# reported by writer, never silently lost.
	var shape_writes := [
		{"write_id": "s1", "writer": "digging",
			"value": 1},
		{"write_id": "s2", "writer": "construction",
			"value": 2},
		{"write_id": "s3", "writer": "collapse",
			"value": 3}]
	var s_a: Dictionary = Owner.commit(
		"shape", 0, shape_writes)
	var s_b: Dictionary = Owner.commit("shape", 0,
		[shape_writes[2], shape_writes[0],
			shape_writes[1]])
	check(int(s_a["value"]) == 3
		and str(s_a["winner"]) == "collapse",
		"collapse wins shape")
	check(int(s_b["value"]) == 3
		and str(s_b["winner"]) == "collapse",
		"collapse wins permuted")
	check((s_a["losers"] as Array).size() == 2,
		"shape losers reported")
	var loser_writers: Array = []
	for loser in s_a["losers"]:
		loser_writers.append(str(loser["writer"]))
	check(loser_writers.has("digging")
		and loser_writers.has("construction"),
		"loser writers named")

	# Merge bitmask: flags OR in both orders, reveal
	# bit never cleared by a concurrent write.
	var f_a: Dictionary = Owner.commit(
		"tile_flags", 1, [
			{"write_id": "f1", "writer": "construction",
				"value": 8},
			{"write_id": "f2", "writer": "collapse",
				"value": 16}])
	var f_b: Dictionary = Owner.commit(
		"tile_flags", 1, [
			{"write_id": "f2", "writer": "collapse",
				"value": 16},
			{"write_id": "f1", "writer": "construction",
				"value": 8}])
	check(int(f_a["value"]) == 25
		and int(f_b["value"]) == 25,
		"flags merge OR permuted")
	check(int(f_a["value"]) & 1 == 1,
		"revealed bit monotonic")

	# Merge set: items union, duplicates once.
	var items: Dictionary = Owner.commit(
		"tile_items", [5], [
			{"write_id": "i1",
				"writer": "creature_movement",
				"value": [7, 5]},
			{"write_id": "i2", "writer": "fluid_flow",
				"value": [9, 7]}])
	check(items["value"] == [5, 7, 9],
		"items union exact")

	# Single-writer and impossible/unrowed refusals.
	var traffic: Dictionary = Owner.commit(
		"traffic_cost", 2, [
			{"write_id": "p1",
				"writer": "player_designation",
				"value": 25}])
	check(int(traffic["value"]) == 25,
		"traffic player write")
	check(not bool(Owner.commit("traffic_cost", 2, [
		{"write_id": "p2", "writer": "digging",
			"value": 5}])["ok"]),
		"traffic competing writer refused")
	check(not bool(Owner.commit("shape", 0, [
		{"write_id": "x1", "writer": "fluid_flow",
			"value": 1}])["ok"]),
		"impossible writer refused")
	check(not bool(Owner.commit("shape", 0, [
		{"write_id": "x2", "writer": "weather_god",
			"value": 1}])["ok"]),
		"unrowed writer refused")
	check(not bool(Owner.commit("nope", 0, [])["ok"]),
		"unrowed field refused")
	check(not bool(Owner.commit("biome_id", 3, [
		{"write_id": "x3", "writer": "digging",
			"value": 4}])["ok"]),
		"no-tick-writer claim refused")
	check(int(Owner.commit("biome_id", 3, [])
		["value"]) == 3, "biome unchanged no writes")
	check(not bool(Owner.commit("shape", 0, [
		{"writer": "digging", "value": 1}])["ok"]),
		"write without id refused")

	# Exactly-once: duplicate write_id in one commit
	# applies once and reports.
	var dup: Dictionary = Owner.commit(
		"fluid_depth", 0, [
			{"write_id": "d1", "writer": "fluid_flow",
				"delta": 2},
			{"write_id": "d1", "writer": "fluid_flow",
				"delta": 2}])
	check(int(dup["value"]) == 2
		and (dup["losers"] as Array).size() == 1,
		"duplicate write_id exactly once")

	# Read snapshot: pre-commit reader sees tick-start
	# value, post-commit reader the committed value,
	# never a half-committed field.
	var before: Dictionary = Owner.read_value(
		"fluid_depth", 2, 6, false)
	var after: Dictionary = Owner.read_value(
		"fluid_depth", 2, 6, true)
	check(int(before["value"]) == 2
		and str(before["basis"])
			== "tick-start snapshot",
		"pre-commit snapshot read")
	check(int(after["value"]) == 6
		and str(after["basis"]) == "committed",
		"post-commit read")

	# Pause/save between writer and commit: pending
	# writes serialize, resume commits exactly once,
	# replaying with applied ids skips them.
	var saved := Owner.serialize_pending(
		"fluid_depth", 2, inflow, [])
	var resumed: Dictionary = Owner.resume_pending(
		saved)
	check(int(resumed["value"]) == 6,
		"resume pending commits")
	var replay_saved := Owner.serialize_pending(
		"fluid_depth", 2, inflow,
		["w1", "w2", "w3"])
	var replayed: Dictionary = Owner.resume_pending(
		replay_saved)
	check(int(replayed["value"]) == 2
		and (replayed["skipped_already_applied"]
			as Array).size() == 3,
		"replay exactly-once skips applied")

	# Deferred queue: enqueue during commit defers to
	# next tick, chain bound refusal reports.
	var queue: Array = []
	var enq: Dictionary = Owner.enqueue_deferred(
		queue, {"write_id": "q1", "writer": "digging",
			"value": 1}, true, 1)
	check(bool(enq["ok"])
		and str(enq["execution"])
			== "next tick commit phase",
		"during-commit write deferred")
	var enq2: Dictionary = Owner.enqueue_deferred(
		queue, {"write_id": "q2", "writer": "digging",
			"value": 1}, false, 1)
	check(str(enq2["execution"])
		== "this tick commit phase",
		"ordinary write this tick")
	check(not bool(Owner.enqueue_deferred(queue,
		{"write_id": "q3", "writer": "digging",
			"value": 1}, true,
		Owner.CHAIN_BOUND + 1)["ok"]),
		"chain bound exceeded refused")

	# Permuted tile scan: committing many tiles in
	# shuffled scan order leaves every field identical.
	var tiles := {}
	var order_a := [0, 1, 2, 3, 4, 5, 6, 7]
	var order_b := [7, 3, 5, 0, 6, 1, 4, 2]
	var results_a := {}
	var results_b := {}
	for tile in order_a:
		results_a[tile] = int(Owner.commit(
			"fluid_depth", tile % 3, [
				{"write_id": "a%d" % tile,
					"writer": "fluid_flow",
					"delta": 2},
				{"write_id": "b%d" % tile,
					"writer": "collapse",
					"delta": 1}])["value"])
	for tile in order_b:
		results_b[tile] = int(Owner.commit(
			"fluid_depth", tile % 3, [
				{"write_id": "b%d" % tile,
					"writer": "collapse",
					"delta": 1},
				{"write_id": "a%d" % tile,
					"writer": "fluid_flow",
					"delta": 2}])["value"])
	check(results_a == results_b,
		"permuted tile scan identical")
	tiles.clear()

	# Register row exactly once.
	var register := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(register.count(
		"ID: VERIFY-39.16-2-11-concurrency") == 1,
		"register row exactly once")

	if fails == 0:
		print("verify_prompt_2_11_gate PASS PARTIAL ",
			"fails=0")
	else:
		print("verify_prompt_2_11_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
