class_name WorkshopFootprints
## Prompt 4.10 sole owner: workshop/furnace/milling footprint table.
## 33 rows = 24 workshops + 7 furnaces + 2 milling buildings (24 + 7 + 2 = 33).
## Trade depot excluded from this denominator by name. Magma variants are
## separate rows, never a flag sharing a footprint. All interims unpinned
## candidate/project-chosen/non-classic behind VRF-4.10-* rows; wiki grids
## are leads only, never pinning.
## Printed equality (interim, VRF-4.10-footprint-passability): passability
## mask == bitwise NOT of impassable mask for every row; placement and
## pathing masks are distinct columns, not conflated silently.
## Worker standing tiles = ADMT-work goal set (Prompt 2.4 cited): passable
## footprint tiles same-z; for 1x1 milling, lawful work tiles around the
## single tile (8-neighbour ring). Centre tile anchors jobs and look mode.

const EQUATION := "33 rows = 24 workshops + 7 furnaces + 2 milling buildings"
const BLOCKER_CLASSES: Array[String] = ["wall", "floorless", "fluid", "item", "creature", "other_building_part"]
## Placement verdict per blocker class, every tile of the rectangle (interim):
const BLOCKER_VERDICT := {"wall": false, "floorless": false, "fluid": false, "item": true, "creature": true, "other_building_part": false}
const PASSABILITY_EQUALS_NOT_IMPASSABLE := true

const ROWS: Array[Dictionary] = [
	{"id": "ashery", "name": "Ashery", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "bowyer", "name": "Bowyer's Workshop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "carpenter", "name": "Carpenter's Workshop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "001/001/111", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "clothier", "name": "Clothier's Shop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "craftsdwarf", "name": "Craftsdwarf's Workshop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "dyer", "name": "Dyer's Shop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "farmer", "name": "Farmer's Workshop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "fishery", "name": "Fishery", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "jeweler", "name": "Jeweler's Workshop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "kennel", "name": "Kennels", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "kitchen", "name": "Kitchen", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "leatherworks", "name": "Leather Works", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "loom", "name": "Loom", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "mechanic", "name": "Mechanic's Workshop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/011", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "forge", "name": "Metalsmith's Forge", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/101/010", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "magma_forge", "name": "Magma Forge", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/101/010", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "screw_press", "name": "Screw Press", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "soap_maker", "name": "Soap Maker's Workshop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "still", "name": "Still", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "mason", "name": "Stoneworker's Workshop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "tanner", "name": "Tanner's Shop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "butcher", "name": "Butcher's Shop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "vermin_catcher", "name": "Vermin Catcher's Shop", "class": "workshop", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/001/001", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "siege", "name": "Siege Workshop", "class": "workshop", "w": 5, "h": 5, "anchor": Vector2i(2, 2), "impassable": "00000/01110/01010/01100/00000", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "glass_furnace", "name": "Glass Furnace", "class": "furnace", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/101/101", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "magma_glass_furnace", "name": "Magma Glass Furnace", "class": "furnace", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/101/101", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "kiln", "name": "Kiln", "class": "furnace", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/101/101", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "magma_kiln", "name": "Magma Kiln", "class": "furnace", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/101/101", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "smelter", "name": "Smelter", "class": "furnace", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/101/101", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "magma_smelter", "name": "Magma Smelter", "class": "furnace", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/101/101", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "wood_furnace", "name": "Wood Furnace", "class": "furnace", "w": 3, "h": 3, "anchor": Vector2i(1, 1), "impassable": "111/101/101", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "quern", "name": "Quern", "class": "milling", "w": 1, "h": 1, "anchor": Vector2i(0, 0), "impassable": "1", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
	{"id": "millstone", "name": "Millstone", "class": "milling", "w": 1, "h": 1, "anchor": Vector2i(0, 0), "impassable": "1", "centre_pattern": "centre tile anchors jobs and look mode; pattern beyond mask = shipped 4.2 cells (siege inner 3x3, outer ring open)"},
]

static func row(id: String) -> Dictionary:
	for r in ROWS:
		if str(r["id"]) == id:
			return r
	return {}

static func footprint(id: String) -> Vector2i:
	var r := row(id)
	return Vector2i(int(r.get("w", 1)), int(r.get("h", 1))) if not r.is_empty() else Vector2i(1, 1)

static func impassable_at(id: String, lx: int, ly: int) -> bool:
	var r := row(id)
	if r.is_empty():
		return false
	var rows: PackedStringArray = str(r["impassable"]).split("/")
	if ly < 0 or ly >= rows.size() or lx < 0 or lx >= rows[ly].length():
		return false
	return rows[ly][lx] == "1"

static func passable_at(id: String, lx: int, ly: int) -> bool:
	# Distinct passability column; printed interim equality above.
	return not impassable_at(id, lx, ly)

static func passability_mask(id: String) -> String:
	var r := row(id)
	if r.is_empty():
		return ""
	var out: Array[String] = []
	for line in str(r["impassable"]).split("/"):
		var s := ""
		for ch in line:
			s += "0" if ch == "1" else "1"
		out.append(s)
	return "/".join(out)

static func impassable_count(id: String) -> int:
	return str(row(id).get("impassable", "")).count("1")

## blockers: Dictionary Vector2i offset -> blocker class String.
## Returns {"ok": bool, "refused": Array of "x,y:class"}.
static func placement_verdict(id: String, blockers: Dictionary) -> Dictionary:
	var refused: Array[String] = []
	for off in blockers:
		var cls := str(blockers[off])
		if not bool(BLOCKER_VERDICT.get(cls, false)):
			refused.append("%d,%d:%s" % [off.x, off.y, cls])
	return {"ok": refused.is_empty(), "refused": refused}

static func worker_standing_tiles(id: String) -> Array[Vector2i]:
	var r := row(id)
	var out: Array[Vector2i] = []
	if r.is_empty():
		return out
	if int(r["w"]) == 1 and int(r["h"]) == 1:
		for dy in range(-1, 2):
			for dx in range(-1, 2):
				if dx != 0 or dy != 0:
					out.append(Vector2i(dx, dy))
		return out
	for ly in range(int(r["h"])):
		for lx in range(int(r["w"])):
			if passable_at(id, lx, ly):
				out.append(Vector2i(lx, ly))
	return out

## Legacy 3x3 siege save migration: expand to 5x5 around same anchor, or
## named load-report flag where blocked. Never silently left 3x3.
static func migrate_legacy_siege(b: Dictionary, blocked_offsets: Array) -> Dictionary:
	var out := b.duplicate()
	if str(b.get("workshop_type", "")) != "siege" or int(b.get("w", 5)) != 3:
		return {"building": out, "flag": ""}
	if not blocked_offsets.is_empty():
		return {"building": out, "flag": "LEGACY_SIEGE_3X3_BLOCKED"}
	out["x"] = int(b.get("x", 0)) - 1
	out["y"] = int(b.get("y", 0)) - 1
	out["w"] = 5
	out["h"] = 5
	return {"building": out, "flag": "LEGACY_SIEGE_EXPANDED_5X5"}

static func dump_table() -> String:
	var lines: Array[String] = [EQUATION]
	for r in ROWS:
		lines.append("%s %s %dx%d impassable=%s passable=%s anchor=%s blockers=%s standing=%d" % [
			r["id"], r["class"], r["w"], r["h"], r["impassable"],
			passability_mask(str(r["id"])), str(r["anchor"]),
			",".join(BLOCKER_CLASSES), worker_standing_tiles(str(r["id"])).size()])
	return "\n".join(lines)

