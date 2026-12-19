extends SceneTree
## Prompt 3.2 gate PARTIAL: VRF-3.2-embark-transform open; genuine
## EMBARK_RECTANGLE 4:4 (2..16) and staged 192x192 map pinned, ratio/
## orientation/ownership/z interim labelled.
const ET = preload("res://scripts/embark_transform.gd")
const EG = preload("res://scripts/embark_geometry.gd")
func _init() -> void:
	var fails: Array[String] = []
	var check := func(n: String, c: bool) -> void:
		if not c: fails.append(n)
	check.call("tiles 48", ET.TILES == 48 and EG.TILES_PER_EMBARK_TILE == 48)
	check.call("default 4x4 = 192", EG.tile_dims(4, 4) == Vector2i(192, 192))
	check.call("origin zero", ET.origin_offset() == Vector2i.ZERO)
	# Exhaustive round-trip + unique ownership, square and non-square
	for dims in [[4, 4], [3, 5], [2, 16]]:
		var ew: int = dims[0]; var eh: int = dims[1]
		var owners := {}
		for fy in range(48 * eh):
			for fx in range(48 * ew):
				var d := ET.fortress_to_embark(fx, fy, ew, eh)
				if d.is_empty() or d["lx"] < 0 or d["lx"] >= 48 or d["ly"] < 0 or d["ly"] >= 48:
					fails.append("domain %d,%d" % [fx, fy]); break
				var back := ET.embark_to_fortress(d["ex"], d["ey"], d["lx"], d["ly"], ew, eh)
				if back["fx"] != fx or back["fy"] != fy:
					fails.append("roundtrip %d,%d" % [fx, fy]); break
				var key := "%d,%d,%d,%d" % [d["ex"], d["ey"], d["lx"], d["ly"]]
				if owners.has(key): fails.append("double owner " + key); break
				owners[key] = true
		check.call("census %dx%d" % [ew, eh], owners.size() == 48 * ew * 48 * eh)
	# Exact edges/corners, seam continuity, no shared column
	var w := ET.fortress_to_embark(47, 0, 4, 4)
	var e := ET.fortress_to_embark(48, 0, 4, 4)
	check.call("seam west", w["ex"] == 0 and w["lx"] == 47)
	check.call("seam east", e["ex"] == 1 and e["lx"] == 0)
	check.call("corner nw", ET.fortress_to_embark(0, 0, 4, 4)["lx"] == 0)
	var se := ET.fortress_to_embark(191, 191, 4, 4)
	check.call("corner se", se["ex"] == 3 and se["ey"] == 3 and se["lx"] == 47 and se["ly"] == 47)
	# Out of domain: empty, never clamped/wrapped/mirrored
	for p in [[-1, 0], [0, -1], [192, 0], [0, 192]]:
		check.call("out domain", ET.fortress_to_embark(p[0], p[1], 4, 4).is_empty())
	check.call("local 48 refused", ET.embark_to_fortress(0, 0, 48, 0, 4, 4).is_empty())
	check.call("embark oob refused", ET.embark_to_fortress(4, 0, 0, 0, 4, 4).is_empty())
	# Z converts with x/y; foreign/unaddressable z fails whole convert
	var ext := EG.z_extent()
	var s := ET.surface_index(ext)
	var loc := ET.convert_location(48, 0, s, 4, 4, ext)
	check.call("z surface", loc["z_class"] == "surface" and loc["surface_offset"] == 0 and loc["ex"] == 1)
	check.call("z sky", ET.convert_location(48, 0, s + 1, 4, 4, ext)["z_class"] == "sky")
	check.call("z bad refused", ET.convert_location(48, 0, 9999, 4, 4, ext).is_empty())
	var owner := FileAccess.get_file_as_string("res://scripts/embark_transform.gd")
	check.call("verify row named", owner.contains("VRF-3.2-embark-transform"))
	check.call("interim labelled", owner.contains("PARTIAL") and owner.contains("non-classic"))
	if fails.is_empty():
		print("verify_prompt_3_2_gate PASS PARTIAL")
		quit(0)
	else:
		for f in fails.slice(0, 20): printerr("FAIL: " + f)
		print("verify_prompt_3_2_gate FAIL PARTIAL ", fails.size())
		quit(1)
