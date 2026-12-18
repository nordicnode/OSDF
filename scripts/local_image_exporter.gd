class_name LocalImageExporter
extends RefCounted

## Classic Dwarf Fortress 0.47.05 Export Local Image renderer & writer.
##
## Renders a player-selected rectangular map region (and optional z-level span)
## tile-for-tile using the exact same CP437 8x12 glyph atlas, 16-colour colors.txt
## palette, revealed/unrevealed noise, air view (6.10), and designation state
## as the live screen at export time. Never includes menus, HUD, cursor, or hidden
## unrevealed contents.

const EXPORT_DIR := "user://exports"
const FILE_FORMAT := "PNG"
const MAX_REGION_W := 128
const MAX_REGION_H := 128
const MAX_Z_SPAN := 5
const TILE_PX_W := TerminalGrid.BASE_CELL_W
const TILE_PX_H := TerminalGrid.BASE_CELL_H
const FILENAME_RULE_TEXT := "local_<fortress>_z<Z>_<x0>_<y0>_<x1>_<y1>.png"


static func sanitize_filename_part(raw: String) -> String:
	var s: String = raw.strip_edges().to_lower()
	var out: String = ""
	for i in range(s.length()):
		var c: int = s.unicode_at(i)
		if (c >= 97 and c <= 122) or (c >= 48 and c <= 57):
			out += char(c)
		elif c == 32 or c == 45 or c == 95:
			if not out.is_empty() and not out.ends_with("_"):
				out += "_"
	out = out.strip_edges()
	while out.ends_with("_"):
		out = out.substr(0, out.length() - 1)
	if out.is_empty():
		return "fortress"
	return out.substr(0, 28)


static func build_export_filename(fortress_name: String, z: int, x0: int, y0: int, x1: int, y1: int) -> String:
	var min_x: int = mini(x0, x1)
	var max_x: int = maxi(x0, x1)
	var min_y: int = mini(y0, y1)
	var max_y: int = maxi(y0, y1)
	var fort_part: String = sanitize_filename_part(fortress_name)
	return "local_%s_z%d_%d_%d_%d_%d.png" % [fort_part, z, min_x, min_y, max_x, max_y]


static func validate_region(world: SimWorld, x0: int, y0: int, z0: int, x1: int, y1: int, z1: int) -> Dictionary:
	if world == null:
		return {"ok": false, "error": "Export refused: no active fortress map."}
	if x0 < 0 or y0 < 0 or z0 < 0 or x1 < 0 or y1 < 0 or z1 < 0:
		return {"ok": false, "error": "Export refused: selected region is outside map bounds."}
	if x0 >= world.width or x1 >= world.width or y0 >= world.height or y1 >= world.height or z0 >= world.depth or z1 >= world.depth:
		return {"ok": false, "error": "Export refused: selected region is outside map bounds."}

	var min_x: int = mini(x0, x1)
	var max_x: int = maxi(x0, x1)
	var min_y: int = mini(y0, y1)
	var max_y: int = maxi(y0, y1)
	var min_z: int = mini(z0, z1)
	var max_z: int = maxi(z0, z1)

	var w: int = max_x - min_x + 1
	var h: int = max_y - min_y + 1
	var z_span: int = max_z - min_z + 1
	if w <= 0 or h <= 0 or z_span <= 0:
		return {"ok": false, "error": "Export refused: selected region is empty."}
	if w > MAX_REGION_W or h > MAX_REGION_H:
		return {
			"ok": false,
			"error": "Export refused: region %dx%d exceeds maximum %dx%d tiles." % [w, h, MAX_REGION_W, MAX_REGION_H],
		}
	if z_span > MAX_Z_SPAN:
		return {
			"ok": false,
			"error": "Export refused: z-level span %d exceeds maximum %d levels." % [z_span, MAX_Z_SPAN],
		}

	return {
		"ok": true,
		"error": "",
		"min_x": min_x,
		"max_x": max_x,
		"min_y": min_y,
		"max_y": max_y,
		"min_z": min_z,
		"max_z": max_z,
		"width_tiles": w,
		"height_tiles": h,
		"z_span": z_span,
		"pixel_w": w * TILE_PX_W,
		"pixel_h": h * TILE_PX_H,
	}


static func render_region_image(
	grid: TerminalGrid,
	renderer: FortressRenderer,
	sim: Simulation,
	ui: Dictionary,
	min_x: int,
	min_y: int,
	max_x: int,
	max_y: int,
	wz: int,
	flash_phase: bool,
	show_designations: bool
) -> Image:
	var w: int = max_x - min_x + 1
	var h: int = max_y - min_y + 1
	var img: Image = Image.create_empty(w * TILE_PX_W, h * TILE_PX_H, false, Image.FORMAT_RGBA8)
	img.fill(CP437.color(CP437.BLACK))

	var build_job_lookup: Dictionary = renderer.build_job_lookup_for_z(sim, wz)
	for wy in range(min_y, max_y + 1):
		for wx in range(min_x, max_x + 1):
			var vis: Dictionary = renderer.resolve_map_tile_visual(
				sim, wx, wy, wz, ui, flash_phase, show_designations, build_job_lookup
			)
			grid.blit_cell_to_image(
				img,
				wx - min_x,
				wy - min_y,
				int(vis["glyph"]),
				int(vis["fg"]),
				int(vis["bg"])
			)
	return img


static func export_region(
	grid: TerminalGrid,
	renderer: FortressRenderer,
	sim: Simulation,
	ui: Dictionary,
	x0: int,
	y0: int,
	z0: int,
	x1: int,
	y1: int,
	z1: int,
	flash_phase: bool,
	show_designations: bool,
	output_dir: String = EXPORT_DIR
) -> Dictionary:
	if grid == null or renderer == null or sim == null or sim.world == null:
		return {"ok": false, "error": "Export refused: renderer or fortress map unavailable.", "paths": []}

	var val: Dictionary = validate_region(sim.world, x0, y0, z0, x1, y1, z1)
	if not bool(val["ok"]):
		val["paths"] = []
		return val

	if not DirAccess.dir_exists_absolute(output_dir):
		var mk_err: int = DirAccess.make_dir_recursive_absolute(output_dir)
		if mk_err != OK:
			return {
				"ok": false,
				"error": "Export failed: could not create directory %s (error %d)." % [output_dir, mk_err],
				"paths": [],
			}

	var min_x: int = int(val["min_x"])
	var max_x: int = int(val["max_x"])
	var min_y: int = int(val["min_y"])
	var max_y: int = int(val["max_y"])
	var min_z: int = int(val["min_z"])
	var max_z: int = int(val["max_z"])

	var written_paths: Array[String] = []
	var z_levels: Array[int] = []
	for wz in range(min_z, max_z + 1):
		var img: Image = render_region_image(
			grid, renderer, sim, ui, min_x, min_y, max_x, max_y, wz, flash_phase, show_designations
		)
		var fname: String = build_export_filename(sim.fortress_name, wz, min_x, min_y, max_x, max_y)
		var full_path: String = "%s/%s" % [output_dir, fname]
		var err: int = img.save_png(full_path)
		if err != OK:
			return {
				"ok": false,
				"error": "Export failed: could not write %s (error %d)." % [full_path, err],
				"paths": written_paths,
			}
		written_paths.append(full_path)
		z_levels.append(wz)

	return {
		"ok": true,
		"error": "",
		"paths": written_paths,
		"z_levels": z_levels,
		"width_tiles": int(val["width_tiles"]),
		"height_tiles": int(val["height_tiles"]),
		"pixel_w": int(val["pixel_w"]),
		"pixel_h": int(val["pixel_h"]),
		"min_x": min_x,
		"min_y": min_y,
		"max_x": max_x,
		"max_y": max_y,
		"min_z": min_z,
		"max_z": max_z,
	}
