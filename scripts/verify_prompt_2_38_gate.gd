extends SceneTree
## Prompt 2.38 gate: tile propagation forms.
## Self-test plus staged in-memory propagating/
## contained/blocked/attenuating/amplifying/
## diffusing/directed/extinct/latent/
## no-propagation legs, PARTIAL naming
## VERIFY-66-01-F16-2-38-propagation and Prompt
## 70.61. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_propagation_forms.gd")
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
	check(int(v["rows"]) == 200, "200 rows")
	check(int(v["impossible"]) == 25,
		"25 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Diffusing + attenuating: fluid presence.
	var d = Owner.define(s, "fluid1",
		"fluid_temperature_presence", "tile_state",
		"fluid_movement", "fluid_body", "flow",
		"all", 6, 2, 1, 0, ["wall"], 0, 5)
	check(d["ok"] and d["outcome"] == "diffusing",
		"diffusing spread defined")
	var r = Owner.advance(s, "fluid1", 2)
	check(r["ok"] and r["outcome"] == "attenuating"
		and r["front"] == 2 and r["strength"] == 3
		and r["attenuation"] == 2
		and r["amplification"] == 0,
		"attenuation with distance exact")
	check(not Owner.present(s, "fluid1",
		"amplifying")["ok"],
		"attenuating never presented amplifying")
	check(not Owner.advance(s, "fluid1", 3)["ok"],
		"advance beyond rowed speed refused")
	# Barrier: blocked, never leaking through.
	r = Owner.advance(s, "fluid1", 1, true)
	check(r["ok"] and r["outcome"] == "blocked"
		and r["front"] == 2 and r["strength"] == 3,
		"barrier blocks, front and strength held")
	check(not Owner.present(s, "fluid1",
		"propagating")["ok"],
		"blocked never presented propagating")
	check(not Owner.cross_barrier(s, "fluid1",
		"wall")["ok"],
		"leaking through rowed wall refused")
	check(not Owner.cross_barrier(s, "fluid1",
		"floor")["ok"],
		"unrowed barrier refused")
	# Contained: held, never extinct; then released.
	r = Owner.contain(s, "fluid1")
	check(r["ok"] and r["outcome"] == "contained"
		and r["strength"] == 3,
		"contained holds spread in place")
	check(not Owner.advance(s, "fluid1", 1)["ok"],
		"contained spread does not advance")
	check(not Owner.present(s, "fluid1",
		"extinct")["ok"],
		"contained never presented extinct")
	r = Owner.release_containment(s, "fluid1")
	check(r["ok"] and r["outcome"] == "diffusing",
		"containment released exact")
	# Reach cap and extinction by attenuation.
	r = Owner.advance(s, "fluid1", 2)
	check(r["ok"] and r["front"] == 4
		and r["strength"] == 1,
		"advance within reach exact")
	# front 4 + 2 = 6 = reach, strength 1-2 <= 0.
	r = Owner.advance(s, "fluid1", 2)
	check(r["ok"] and r["outcome"] == "extinct"
		and r["front"] == 6,
		"attenuation drives spread extinct")
	check(not Owner.advance(s, "fluid1", 1)["ok"],
		"extinct spread never resumes")
	check(not Owner.reactivate(s, "fluid1")["ok"],
		"extinct never reactivates")
	check(not Owner.present(s, "fluid1",
		"latent")["ok"],
		"extinct never presented latent")
	# Directed + amplifying: designation order.
	d = Owner.define(s, "des1",
		"tile_designation_clearing", "designation",
		"designation_order", "adjacent_tiles",
		"adjacency", "east", 4, 1, 0, 2, [], 0, 3)
	check(d["ok"] and d["outcome"] == "directed",
		"directed spread defined")
	r = Owner.advance(s, "des1", 1)
	check(r["ok"] and r["outcome"] == "amplifying"
		and r["strength"] == 5
		and r["amplification"] == 2
		and r["attenuation"] == 0,
		"amplification distinct attenuation")
	check(not Owner.present(s, "des1",
		"diffusing")["ok"],
		"directed never presented diffusing")
	check(not Owner.spontaneous_copy(s, "des1",
		"7,7,13")["ok"],
		"copying to neighbour without rule refused")
	check(not Owner.advance(s, "des1", 1, true)["ok"],
		"barrier encounter with no barrier refused")
	# Latent: dormant, preserved, reactivates.
	r = Owner.go_latent(s, "des1")
	check(r["ok"] and r["outcome"] == "latent"
		and r["strength"] == 5,
		"latent preserves strength, not discarded")
	check(not Owner.advance(s, "des1", 1)["ok"],
		"latent spread does not spread")
	check(not Owner.present(s, "des1",
		"extinct")["ok"],
		"latent never presented extinct")
	r = Owner.reactivate(s, "des1")
	check(r["ok"] and r["strength"] == 5,
		"latent reactivates with strength intact")
	# Extinction only on rowed end condition.
	check(not Owner.extinguish(s, "des1",
		"builder_whim")["ok"],
		"unrowed extinction refused")
	r = Owner.extinguish(s, "des1",
		"rowed_end_condition")
	check(r["ok"] and r["outcome"] == "extinct",
		"rowed extinction exact")
	# Remaining surfaces exercised.
	d = Owner.define(s, "mat1",
		"tile_type_material_change",
		"material_change", "construction_digging_job",
		"adjacent_tiles", "contact", "west", 3, 1,
		0, 0, ["floor"], 0, 2)
	check(d["ok"] and Owner.advance(s, "mat1",
		1)["ok"], "material change surface spreads")
	d = Owner.define(s, "occ1",
		"occupancy_visibility_update",
		"occupancy_flag", "neighbouring_tile_change",
		"visibility_calculation", "signal", "all",
		3, 1, 0, 0, [], 0, 2)
	check(d["ok"] and Owner.advance(s, "occ1",
		1)["ok"], "occupancy/visibility spreads")
	d = Owner.define(s, "z1",
		"tile_state_across_z_levels", "tile_state",
		"neighbouring_tile_change", "adjacent_tiles",
		"adjacency", "down", 2, 1, 0, 0,
		["level_boundary"], 0, 2)
	check(d["ok"], "z-level spread defined")
	check(not Owner.cross_barrier(s, "z1",
		"level_boundary")["ok"],
		"leaking through level boundary refused")
	r = Owner.advance(s, "z1", 1, true)
	check(r["ok"] and r["outcome"] == "blocked",
		"level boundary blocks z spread")
	# Reach: beyond rowed reach refused whole.
	Owner.define(s, "reach1",
		"tile_designation_clearing", "designation",
		"designation_order", "adjacent_tiles",
		"adjacency", "north", 2, 2, 0, 0, [], 0, 3)
	Owner.advance(s, "reach1", 2)
	check(not Owner.advance(s, "reach1", 1)["ok"],
		"beyond rowed reach refused")
	# Speed/attenuation invented contrary to rows.
	check(not Owner.amend(s, "reach1", 9, 9,
		"builder_whim")["ok"],
		"invented speed/attenuation refused")
	r = Owner.amend(s, "reach1", 3, 1,
		"rowed_amendment")
	check(r["ok"] and r["speed"] == 3,
		"rowed amendment exact")
	# No-propagation explicit, distinct latent.
	Owner.define_no_propagation(s, "none1",
		"tile_designation_clearing", "designation")
	check(not Owner.advance(s, "none1", 1)["ok"],
		"no-propagation never spreads")
	check(not Owner.present(s, "none1",
		"latent")["ok"],
		"no-propagation distinct latent")
	check(not Owner.present(s, "none1",
		"extinct")["ok"],
		"no-propagation distinct extinct")
	check(Owner.present(s, "none1",
		"no_propagation")["ok"],
		"no-propagation explicit")
	check(not Owner.go_latent(s, "none1")["ok"],
		"no-propagation never presented latent")
	# Definition refusals: unrowed source/medium/rule.
	check(not Owner.define(s, "bad1", "nowhere",
		"tile_state", "fluid_movement",
		"fluid_body", "flow", "all", 3, 1, 0, 0,
		[], 0, 3)["ok"], "unrowed surface refused")
	check(not Owner.define(s, "bad2",
		"fluid_temperature_presence", "tile_state",
		"whim", "fluid_body", "flow", "all", 3, 1,
		0, 0, [], 0, 3)["ok"],
		"unrowed source refused")
	check(not Owner.define(s, "bad3",
		"fluid_temperature_presence", "tile_state",
		"fluid_movement", "whim", "flow", "all",
		3, 1, 0, 0, [], 0, 3)["ok"],
		"unrowed medium refused")
	check(not Owner.define(s, "bad4",
		"tile_designation_clearing", "designation",
		"designation_order", "adjacent_tiles",
		"whim", "all", 3, 1, 0, 0, [], 0,
		3)["ok"], "unrowed spread rule refused")
	check(not Owner.define(s, "bad5",
		"fluid_temperature_presence", "tile_state",
		"fluid_movement", "fluid_body", "flow",
		"all", 3, 0, 0, 0, [], 0, 3)["ok"],
		"unrowed zero speed refused")
	check(not Owner.define(s, "bad6",
		"fluid_temperature_presence", "tile_state",
		"fluid_movement", "fluid_body", "flow",
		"all", 3, 1, -1, 0, [], 0, 3)["ok"],
		"invented negative attenuation refused")
	# Save/load roundtrip and forged refusals.
	var saved = Owner.save_state(s)
	var loaded = Owner.load_state(saved)
	check(loaded["ok"]
		and loaded["state"]["spreads"]["fluid1"]
			["variant"] == "extinct",
		"roundtrip preserves extinct")
	check(loaded["ok"]
		and loaded["state"]["spreads"]["z1"]
			["variant"] == "blocked",
		"roundtrip preserves blocked")
	check(not Owner.advance(loaded["state"],
		"fluid1", 1)["ok"],
		"extinct never resumes after load")
	var forged = Owner.save_state(s)
	forged["spreads"]["fluid1"]["variant"] = "latent"
	check(not Owner.load_state(forged)["ok"],
		"forged extinct-as-latent refused")
	forged = Owner.save_state(s)
	forged["spreads"]["none1"]["reach"] = 5
	check(not Owner.load_state(forged)["ok"],
		"forged no-propagation reach refused")
	forged = Owner.save_state(s)
	forged["spreads"]["reach1"]["front"] = 99
	check(not Owner.load_state(forged)["ok"],
		"forged front beyond reach refused")
	forged = Owner.save_state(s)
	forged["spreads"]["z1"]["barrier_encounters"] = 0
	check(not Owner.load_state(forged)["ok"],
		"forged blocked without barrier refused")
	forged = Owner.save_state(s)
	forged["spreads"]["des1"]["speed"] = -1
	check(not Owner.load_state(forged)["ok"],
		"forged invented speed refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-66-01-F16-2-38-propagation"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_38_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_38_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
