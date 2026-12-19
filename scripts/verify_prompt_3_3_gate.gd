extends SceneTree
## Prompt 3.3 gate PARTIAL: VRF-3.3-embark-total-tiles open; genuine
## axis 2..16/default 4:4 pinned, z maxima/failure form interim.
const EB = preload("res://scripts/embark_total_bound.gd")
const EG = preload("res://scripts/embark_geometry.gd")
func _init() -> void:
	var fails: Array[String] = []
	var check := func(n: String, c: bool) -> void:
		if not c: fails.append(n)
	check.call("axis genuine", EB.AXIS_MIN == 2 and EB.AXIS_MAX == 16)
	# Derived arithmetic exact, default and largest
	var ext := EG.z_extent()
	var d := EB.derived_total(4, 4, ext)
	check.call("default shape", d["tile_w"] == 192 and d["tile_h"] == 192)
	check.call("default total", d["total_tiles"] == 192 * 192 * int(ext["total"]))
	var big := EB.largest_legal()
	check.call("largest tiles", big["tile_w"] == 768 and big["tile_h"] == 768)
	check.call("largest z", big["z_total"] == 37)
	check.call("largest total", big["total_tiles"] == 768 * 768 * 37)
	# Total moves only via inputs: doubling one axis doubles total
	var dbl := EB.derived_total(8, 4, ext)
	check.call("derived not constant", dbl["total_tiles"] == 2 * int(d["total_tiles"]))
	# Equal-total different-shape disambiguated by shape tuple
	var a := EB.derived_total(2, 8, ext)
	var b := EB.derived_total(4, 4, ext)
	check.call("same total", a["total_tiles"] == b["total_tiles"])
	check.call("shape disambiguates", a["shape"] != b["shape"])
	# Width rows exact against derived maxima
	var w := EB.width_rows()
	check.call("x width", w["x"]["max"] == 767 and w["x"]["unsigned_bits"] == 10)
	check.call("z width", w["z"]["max"] == 36 and w["z"]["unsigned_bits"] == 6)
	check.call("index width", w["tile_index"]["max"] == 768 * 768 * 37 - 1
		and w["tile_index"]["unsigned_bits"] == 25)
	# Index exact at corners, refused one past, never wraps
	check.call("index origin", EB.tile_index(0, 0, 0, 4, 4, ext) == 0)
	var last := EB.tile_index(191, 191, int(ext["total"]) - 1, 4, 4, ext)
	check.call("index last", last == int(d["total_tiles"]) - 1)
	check.call("index x past refused", EB.tile_index(192, 0, 0, 4, 4, ext) == -1)
	check.call("index z past refused",
		EB.tile_index(0, 0, int(ext["total"]), 4, 4, ext) == -1)
	check.call("index negative refused", EB.tile_index(-1, 0, 0, 4, 4, ext) == -1)
	# Configuration-time refusal: over-bound, under-bound, alloc failure
	for dims in [[17, 4], [4, 17], [1, 4], [4, 1], [0, 0]]:
		var r := EB.check_configuration(dims[0], dims[1], ext)
		check.call("over-bound refused", not r["ok"] and not r["partial_world"]
			and not r["shrunk"] and r["stage"] == "configuration")
		check.call("refusal names config", str(r["message"]).contains("Embark refused")
			and str(r["message"]).contains("No world created"))
	var forced := EB.check_configuration(16, 16, EG.z_extent(3, 2, 5), 1024)
	check.call("alloc failure refused", not forced["ok"]
		and str(forced["message"]).contains("cannot be allocated"))
	var ok := EB.check_configuration(4, 4, ext)
	check.call("legal ok", ok["ok"] and ok["derived"]["total_tiles"] == d["total_tiles"])
	var owner := FileAccess.get_file_as_string("res://scripts/embark_total_bound.gd")
	check.call("verify row named", owner.contains("VRF-3.3-embark-total-tiles"))
	check.call("interim labelled", owner.contains("PARTIAL") and owner.contains("non-classic"))
	check.call("no classic z max", owner.contains("No classic z maximum asserted"))
	if fails.is_empty():
		print("verify_prompt_3_3_gate PASS PARTIAL")
		quit(0)
	else:
		for f in fails.slice(0, 20): printerr("FAIL: " + f)
		print("verify_prompt_3_3_gate FAIL PARTIAL ", fails.size())
		quit(1)
