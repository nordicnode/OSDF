extends SceneTree
## Prompt 2.39 gate: tile redundancy forms.
## Self-test plus staged in-memory primary-active/
## backup-active/substituted/degraded/failed-over/
## restored/no-backup/backup-unavailable/
## contested-substitute legs, PARTIAL naming
## VERIFY-67-01-F16-2-39-redundancy and Prompt
## 70.62. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_redundancy_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 216, "216 rows")
	check(int(v["impossible"]) == 30,
		"30 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Standby route: primary impassable, degraded.
	var d = Owner.define(s, "route1",
		"floor_wall_tiles", "primary_tile",
		"standby_route_tile", "standby",
		["passable"], ["passable"],
		"primary_impassable", 3, 100, 40, 2)
	check(d["ok"] and d["outcome"] == "primary_active",
		"standby defined primary-active")
	check(not Owner.activate(s, "route1",
		"primary_destroyed")["ok"],
		"unrowed trigger refused")
	Owner.set_primary_impassable(s, "route1", true)
	check(not Owner.traffic_crosses(s, "route1",
		"primary")["ok"],
		"impassable primary traffic refused")
	check(not Owner.traffic_crosses(s, "route1",
		"backup")["ok"],
		"backup traffic before switchover refused")
	var r = Owner.activate(s, "route1",
		"primary_impassable")
	check(r["ok"] and r["outcome"] == "degraded"
		and r["capability"] == 40
		and r["cost_paid"] == 3,
		"degraded switchover at rowed cost")
	check(not Owner.present(s, "route1",
		"primary_active")["ok"],
		"degraded never full capability")
	r = Owner.traffic_crosses(s, "route1", "backup")
	check(r["ok"] and r["capability"] == 40,
		"standby carries traffic reduced")
	check(not Owner.restore(s, "route1",
		"instant_free")["ok"],
		"restoration collapsed into switchover refused")
	check(not Owner.restore(s, "route1",
		"rowed_restoration")["ok"],
		"restore onto impassable primary refused")
	Owner.set_primary_impassable(s, "route1", false)
	r = Owner.restore(s, "route1", "rowed_restoration")
	check(r["ok"] and r["outcome"] == "restored"
		and r["capability"] == 100
		and r["cost_paid"] == 5,
		"restored own transition at rowed cost")
	check(not Owner.present(s, "route1",
		"primary_active")["ok"],
		"restored distinct primary-active")
	# Substitute meeting only part of equivalence.
	Owner.define(s, "sub1", "constructed_natural_tiles",
		"primary_tile", "substitute_construction",
		"substitute", ["passable", "load_bearing"],
		["passable"], "primary_destroyed", 1, 100,
		100, 1)
	check(not Owner.activate(s, "sub1",
		"primary_destroyed")["ok"],
		"ineligible substitute refused")
	# Degraded-mode partial equivalence allowed degraded.
	Owner.define(s, "deg1", "ramps_stairs",
		"primary_tile", "degraded_passable_form",
		"degraded_mode", ["passable", "load_bearing"],
		["passable"], "primary_impassable", 0, 100,
		25, 0)
	r = Owner.activate(s, "deg1", "primary_impassable")
	check(r["ok"] and r["outcome"] == "degraded",
		"degraded-mode partial equivalence degraded")
	# Duplicate full capability backup-active.
	Owner.define(s, "dup1", "fluid_covered_tiles",
		"primary_tile", "primary_tile", "duplicate",
		["passable"], ["passable"],
		"primary_unavailable", 0, 100, 100, 0)
	r = Owner.activate(s, "dup1", "primary_unavailable")
	check(r["ok"] and r["outcome"] == "backup_active",
		"duplicate backup-active full capability")
	# Substitute full equivalence substituted.
	Owner.define(s, "sub2", "designation_overlays",
		"primary_glyph", "fallback_display_glyph",
		"substitute", ["readable"], ["readable"],
		"equivalence_failure", 0, 100, 100, 0)
	r = Owner.activate(s, "sub2", "equivalence_failure")
	check(r["ok"] and r["outcome"] == "substituted",
		"substitute substituted")
	check(not Owner.present(s, "sub2",
		"primary_tile_itself")["ok"],
		"fallback glyph never primary tile itself")
	# Failed-over distinct degraded.
	Owner.define(s, "fo1", "cursor_tile_inspection",
		"primary_tile", "standby_route_tile",
		"standby", ["passable"], ["passable"],
		"primary_destroyed", 2, 100, 60, 2)
	r = Owner.activate(s, "fo1", "primary_destroyed",
		true)
	check(r["ok"] and r["outcome"] == "failed_over",
		"failed-over distinct degraded")
	# No-backup explicit.
	r = Owner.define_no_backup(s, "none1",
		"floor_wall_tiles", "primary_tile")
	check(r["ok"] and r["outcome"] == "no_backup",
		"no-backup explicit")
	check(not Owner.activate(s, "none1",
		"primary_impassable")["ok"],
		"no-backup activation refused")
	check(not Owner.present(s, "none1",
		"backup_unavailable")["ok"],
		"no-backup never backup-unavailable")
	check(not Owner.set_backup_available(s, "none1",
		false)["ok"],
		"no-backup never backup-unavailable row")
	# Backup unavailable distinct no-backup.
	Owner.define(s, "un1", "ramps_stairs",
		"primary_tile", "standby_route_tile",
		"standby", ["passable"], ["passable"],
		"primary_impassable", 0, 100, 50, 0)
	Owner.set_backup_available(s, "un1", false)
	r = Owner.activate(s, "un1", "primary_impassable")
	check(r["ok"]
		and r["outcome"] == "backup_unavailable",
		"backup-unavailable on activation")
	# Contested substitute.
	Owner.define(s, "con1", "constructed_natural_tiles",
		"primary_tile", "substitute_material",
		"substitute", ["passable"], ["passable"],
		"primary_destroyed", 0, 100, 100, 0)
	r = Owner.contest(s, "con1",
		["substitute_material",
		"substitute_construction"])
	check(r["ok"]
		and r["outcome"] == "contested_substitute",
		"contested substitute")
	check(not Owner.activate(s, "con1",
		"primary_destroyed")["ok"],
		"contested never settled activation")
	check(not Owner.resolve_contest(s, "con1",
		"substitute_material", "coin_flip")["ok"],
		"contested resolution unrowed refused")
	r = Owner.resolve_contest(s, "con1",
		"substitute_construction", "rowed_resolution")
	check(r["ok"] and r["outcome"] == "primary_active",
		"contested resolved by rowed rule")
	# Definition refusals.
	check(not Owner.define(s, "bad1", "nowhere",
		"primary_tile", "standby_route_tile",
		"standby", [], [], "primary_impassable",
		0, 100, 50, 0)["ok"], "unrowed surface refused")
	check(not Owner.define(s, "bad2",
		"floor_wall_tiles", "primary_tile",
		"standby_route_tile", "standby", [], [],
		"primary_impassable", -1, 100, 50, 0)["ok"],
		"invented switchover cost refused")
	check(not Owner.define(s, "bad3",
		"floor_wall_tiles", "primary_tile",
		"standby_route_tile", "standby", [], [],
		"primary_impassable", 0, 100, 150, 0)["ok"],
		"backup capability above primary refused")
	# Roundtrip + forged saves.
	var loaded = Owner.load_state(Owner.save_state(s))
	check(loaded["ok"], "roundtrip verbatim")
	var forged = Owner.save_state(s)
	forged["redundancies"]["none1"]["backup"] = \
		"standby_route_tile"
	check(not Owner.load_state(forged)["ok"],
		"forged no-backup carrying backup refused")
	forged = Owner.save_state(s)
	forged["redundancies"]["deg1"]\
		["backup_capability"] = 100
	check(not Owner.load_state(forged)["ok"],
		"forged degraded as full refused")
	forged = Owner.save_state(s)
	forged["redundancies"]["con1"]["contested"] = true
	check(not Owner.load_state(forged)["ok"],
		"forged contested settled refused")
	forged = Owner.save_state(s)
	forged["redundancies"]["route1"]\
		["switchover_cost"] = -5
	check(not Owner.load_state(forged)["ok"],
		"forged invented cost refused")
	forged = Owner.save_state(s)
	forged["redundancies"]["dup1"]\
		["backup_available"] = false
	check(not Owner.load_state(forged)["ok"],
		"forged backup-active unavailable refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-67-01-F16-2-39-redundancy"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_39_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_39_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
