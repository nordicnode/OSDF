class_name AdmtTable
extends RefCounted

## Prompt 2.4 — Adjacency and Distance-Metric Table (ADMT), Single Spatial Owner.
##
## Classic Dwarf Fortress 0.47.05 only.
## Every spatial rule across the codebase cites an ADMT row ID from this single owner;
## no consumer may add/rename columns or define private neighbourhood, corner, metric,
## or sight rules.
##
## Interim status: all 7 seed rows, goal-class rows, and footprint sampling rows are
## candidate project-chosen non-classic defaults behind VRF-2.4-admt-rows (deadline:
## before Prompt 15). Consumers citing any open row report PARTIAL until 0.47.05
## evidence is quoted and discharged.

const VRF_2_4_ADMT_ROWS_ID := "VRF-2.4-admt-rows"
const INTERIM_LABEL := "candidate project-chosen non-classic"

# Greppable interim VERIFY alt behind VRF-2.4-admt-rows:
# ADMT-move diagonal corner rule defaults to "both"; "one" is the VERIFY alternative
# until 0.47.05 pathing captures discharge VRF-2.4-admt-rows.
const VRF_2_4_ADMT_MOVE_CORNER_DEFAULT := "both"
const VRF_2_4_ADMT_MOVE_CORNER_VERIFY_ALT := "one"  # [VRF-2.4-admt-rows]

# Exact 9-column schema in exact canonical order.
# No consumer may add/rename a column; blank or defaulted columns fail validation.
const SCHEMA_COLUMNS: Array[String] = [
	"row_id",
	"domain",
	"neighbourhood_set",
	"diagonal_corner_rule",
	"distance_metric",
	"z_step_cost",
	"goal_adjacency_set",
	"connectivity_dual_pair",
	"verify_status",
]

# All 7 seed rows fully tupled in exact 9-column schema order.
const SEED_ROWS: Array[Dictionary] = [
	{
		"row_id": "ADMT-move",
		"domain": "fortress tile",
		"neighbourhood_set": "8+z stair/ramp",
		"diagonal_corner_rule": "both (interim; one VERIFY alt [VRF-2.4-admt-rows])",
		"distance_metric": "path-cost sum",
		"z_step_cost": "0 (cites 12.21: diagonal 1.0, vertical 0)",
		"goal_adjacency_set": "goal-class-table",
		"connectivity_dual_pair": "8-fg/4-bg",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"row_id": "ADMT-work",
		"domain": "fortress tile",
		"neighbourhood_set": "8+z stair/ramp",
		"diagonal_corner_rule": "both",
		"distance_metric": "path-cost sum",
		"z_step_cost": "0",
		"goal_adjacency_set": "lawful-work-tiles",
		"connectivity_dual_pair": "8-fg/4-bg",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"row_id": "ADMT-reveal",
		"domain": "fortress tile",
		"neighbourhood_set": "8+z stair/ramp (6.10)",
		"diagonal_corner_rule": "none",
		"distance_metric": "Chebyshev",
		"z_step_cost": "1",
		"goal_adjacency_set": "self+8-adj",
		"connectivity_dual_pair": "8-fg/4-bg",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"row_id": "ADMT-look",
		"domain": "fortress tile",
		"neighbourhood_set": "15 (no corner)",
		"diagonal_corner_rule": "none",
		"distance_metric": "Chebyshev",
		"z_step_cost": "1",
		"goal_adjacency_set": "exact-tile",
		"connectivity_dual_pair": "4-fg/8-bg",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"row_id": "ADMT-route",
		"domain": "worldgen region",
		"neighbourhood_set": "8 (7.7)",
		"diagonal_corner_rule": "none",
		"distance_metric": "Chebyshev",
		"z_step_cost": "0",
		"goal_adjacency_set": "waypoint-tile",
		"connectivity_dual_pair": "8-fg/4-bg",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"row_id": "ADMT-rect",
		"domain": "fortress tile",
		"neighbourhood_set": "4 (9.4)",
		"diagonal_corner_rule": "none",
		"distance_metric": "Manhattan",
		"z_step_cost": "0",
		"goal_adjacency_set": "rect-bounds",
		"connectivity_dual_pair": "4-fg/8-bg",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"row_id": "ADMT-los",
		"domain": "fortress tile",
		"neighbourhood_set": "supercover ray (eye-target order centres/corners)",
		"diagonal_corner_rule": "both (sealed corner blocks)",
		"distance_metric": "Chebyshev (inclusive)",
		"z_step_cost": "1 (same/slope)",
		"goal_adjacency_set": "centre/any-footprint/target",
		"connectivity_dual_pair": "8-fg/4-bg",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
]

# Goal adjacency by job class table (Prompt 2.4 section 3).
# Pathing targets cheapest reachable goal-set member, NEVER an impassable target.
# Entered cost start=0, each entered tile adds PATH_COST, diagonal x1.0 (cites 12.21) + corner rule.
# Ties broken deterministically in printed order: (total_cost, z, y, x).
# Unreachable evaluated via 12.23 predicates.
const GOAL_ADJACENCY_COLUMNS: Array[String] = [
	"job_class",
	"admt_row_id",
	"lawful_work_tiles",
	"allow_self_if_passable",
	"neighbourhood_mode",
	"z_reach",
	"path_cost_rule",
	"tie_break_order",
	"unreachable_predicate",
	"verify_status",
]

const GOAL_ADJACENCY_TABLE: Array[Dictionary] = [
	{
		"job_class": "dig",
		"admt_row_id": "ADMT-work",
		"lawful_work_tiles": "8-adj same-z + z+-1 stair/ramp (never impassable target)",
		"allow_self_if_passable": "false",
		"neighbourhood_mode": "8+z_stair_ramp",
		"z_reach": "same-z,z+-1 stair/ramp",
		"path_cost_rule": "start=0; tile=PATH_COST; diagonal=x1.0 (12.21) + corner both; z_surcharge=0",
		"tie_break_order": "min_cost -> z -> y -> x",
		"unreachable_predicate": "12.23:no_reachable_goal_member",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"job_class": "build",
		"admt_row_id": "ADMT-work",
		"lawful_work_tiles": "8-adj same-z passable tiles (never impassable target)",
		"allow_self_if_passable": "false",
		"neighbourhood_mode": "8",
		"z_reach": "same-z",
		"path_cost_rule": "start=0; tile=PATH_COST; diagonal=x1.0 (12.21) + corner both; z_surcharge=0",
		"tie_break_order": "min_cost -> z -> y -> x",
		"unreachable_predicate": "12.23:no_reachable_goal_member",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"job_class": "workshop",
		"admt_row_id": "ADMT-work",
		"lawful_work_tiles": "passable footprint work tile same-z (never impassable cell)",
		"allow_self_if_passable": "true",
		"neighbourhood_mode": "same-z_passable_footprint",
		"z_reach": "same-z",
		"path_cost_rule": "start=0; tile=PATH_COST; diagonal=x1.0 (12.21) + corner both; z_surcharge=0",
		"tie_break_order": "min_cost -> z -> y -> x",
		"unreachable_predicate": "12.23:no_reachable_goal_member",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"job_class": "haul",
		"admt_row_id": "ADMT-move",
		"lawful_work_tiles": "passable target tile or 8-adj same-z (never impassable target)",
		"allow_self_if_passable": "true",
		"neighbourhood_mode": "8",
		"z_reach": "same-z",
		"path_cost_rule": "start=0; tile=PATH_COST; diagonal=x1.0 (12.21) + corner both; z_surcharge=0",
		"tie_break_order": "min_cost -> z -> y -> x",
		"unreachable_predicate": "12.23:no_reachable_goal_member",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"job_class": "combat",
		"admt_row_id": "ADMT-move",
		"lawful_work_tiles": "8-adj same-z + z+-1 stair/ramp (never impassable target)",
		"allow_self_if_passable": "false",
		"neighbourhood_mode": "8+z_stair_ramp",
		"z_reach": "same-z,z+-1 stair/ramp",
		"path_cost_rule": "start=0; tile=PATH_COST; diagonal=x1.0 (12.21) + corner both; z_surcharge=0",
		"tie_break_order": "min_cost -> z -> y -> x",
		"unreachable_predicate": "12.23:no_reachable_goal_member",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
]

# Footprint sampling rows (Prompt 2.4 section 4).
# Every within(R)/radius(R)/range(R) resolves to a named ADMT metric (Chebyshev interim
# inclusive; Euclidean ONLY if row-printed; bare radius is a defect).
const FOOTPRINT_SAMPLING_COLUMNS: Array[String] = [
	"sampling_id",
	"admt_row_id",
	"footprint_rule",
	"range_metric_resolution",
	"interim_pin",
	"verify_status",
]

const FOOTPRINT_SAMPLING_TABLE: Array[Dictionary] = [
	{
		"sampling_id": "centre",
		"admt_row_id": "ADMT-los",
		"footprint_rule": "sample single geometric centre tile of entity/building footprint",
		"range_metric_resolution": "ADMT-los Chebyshev inclusive (no bare radius)",
		"interim_pin": "candidate project-chosen non-classic: floor((min+max)/2) per axis",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"sampling_id": "all",
		"admt_row_id": "ADMT-los",
		"footprint_rule": "sample every tile in footprint; seen if any footprint tile has LOS",
		"range_metric_resolution": "ADMT-los Chebyshev inclusive (no bare radius)",
		"interim_pin": "candidate project-chosen non-classic: union over occupied tiles",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"sampling_id": "leading-edge",
		"admt_row_id": "ADMT-move",
		"footprint_rule": "sample front-most tile(s) along movement heading vector",
		"range_metric_resolution": "ADMT-move path-cost sum / Chebyshev inclusive bound",
		"interim_pin": "candidate project-chosen non-classic: heading-aligned boundary slice",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"sampling_id": "part-impassable",
		"admt_row_id": "ADMT-work",
		"footprint_rule": "exclude impassable sub-cells from pathing/work targets; passable cells remain lawful",
		"range_metric_resolution": "ADMT-work path-cost sum (never impassable target)",
		"interim_pin": "candidate project-chosen non-classic: per-cell passability filter",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"sampling_id": "straddle-z",
		"admt_row_id": "ADMT-move",
		"footprint_rule": "multi-z footprint sampled per z-slice; vertical linkage strictly via stair/ramp",
		"range_metric_resolution": "ADMT-move z_step_cost=0 (cites 12.21) / ADMT-los z_step_cost=1",
		"interim_pin": "candidate project-chosen non-classic: per-z slice with stair/ramp edges",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"sampling_id": "single-tile",
		"admt_row_id": "ADMT-work",
		"footprint_rule": "1x1x1 footprint; goal adjacency = job-class lawful work tiles around single tile",
		"range_metric_resolution": "named ADMT row metric (Chebyshev interim inclusive)",
		"interim_pin": "candidate project-chosen non-classic: single Vector3i anchor",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
	{
		"sampling_id": "multi-tile",
		"admt_row_id": "ADMT-work",
		"footprint_rule": "WxHxZ footprint; goal adjacency = union of lawful work tiles around footprint minus impassable cells",
		"range_metric_resolution": "named ADMT row metric (Chebyshev interim inclusive)",
		"interim_pin": "candidate project-chosen non-classic: deduplicated deterministic z->y->x set",
		"verify_status": "VERIFY (VRF-2.4-admt-rows; candidate project-chosen non-classic)",
	},
]

# Deterministic printed neighbour offset orders (never mutated).
const ORTHO_OFFSETS_2D: Array[Vector2i] = [
	Vector2i(0, -1),
	Vector2i(1, 0),
	Vector2i(0, 1),
	Vector2i(-1, 0),
]

const DIAG_OFFSETS_2D: Array[Vector2i] = [
	Vector2i(1, -1),
	Vector2i(1, 1),
	Vector2i(-1, 1),
	Vector2i(-1, -1),
]


## Returns the exact ADMT seed row dictionary for `row_id`, or empty Dictionary if unknown.
static func get_row(row_id: String) -> Dictionary:
	for row in SEED_ROWS:
		if str(row.get("row_id", "")) == row_id:
			return row
	return {}


## Returns all 7 seed row IDs in canonical printed order.
static func get_seed_row_ids() -> Array[String]:
	var ids: Array[String] = []
	for row in SEED_ROWS:
		ids.append(str(row.get("row_id", "")))
	return ids


## Returns the goal-adjacency row for `job_class`, or empty Dictionary if unknown.
static func get_goal_class_row(job_class: String) -> Dictionary:
	for row in GOAL_ADJACENCY_TABLE:
		if str(row.get("job_class", "")) == job_class:
			return row
	return {}


## Returns the footprint sampling row for `sampling_id`, or empty Dictionary if unknown.
static func get_footprint_row(sampling_id: String) -> Dictionary:
	for row in FOOTPRINT_SAMPLING_TABLE:
		if str(row.get("sampling_id", "")) == sampling_id:
			return row
	return {}


## Strictly validates schema column order (exact 9), all 7 seed rows, goal-class table,
## and footprint sampling table with zero blank/defaulted columns.
static func validate_tables() -> Dictionary:
	var errors: Array[String] = []

	if SCHEMA_COLUMNS.size() != 9:
		errors.append("SCHEMA: Expected exact 9 columns, got %d." % SCHEMA_COLUMNS.size())

	if SEED_ROWS.size() != 7:
		errors.append("SEED_ROWS: Expected exact 7 seed rows, got %d." % SEED_ROWS.size())

	var seen_ids: Dictionary = {}
	for i in range(SEED_ROWS.size()):
		var row: Dictionary = SEED_ROWS[i]
		var keys: Array = row.keys()
		if keys.size() != SCHEMA_COLUMNS.size():
			errors.append("SEED_ROW[%d]: Expected %d columns, got %d." % [i, SCHEMA_COLUMNS.size(), keys.size()])
		for ci in range(mini(keys.size(), SCHEMA_COLUMNS.size())):
			if str(keys[ci]) != SCHEMA_COLUMNS[ci]:
				errors.append("SEED_ROW[%d]: Column %d expected '%s', got '%s'." % [i, ci, SCHEMA_COLUMNS[ci], str(keys[ci])])
		for col in SCHEMA_COLUMNS:
			if not row.has(col):
				errors.append("SEED_ROW[%d]: Missing column '%s'." % [i, col])
			else:
				var val: String = str(row[col]).strip_edges()
				if val.is_empty():
					errors.append("SEED_ROW[%d]: Blank column '%s'." % [i, col])
		var rid: String = str(row.get("row_id", ""))
		if seen_ids.has(rid):
			errors.append("SEED_ROW: Duplicate row_id '%s'." % rid)
		seen_ids[rid] = true
		var vst: String = str(row.get("verify_status", ""))
		if vst.find(VRF_2_4_ADMT_ROWS_ID) == -1 or vst.find(INTERIM_LABEL) == -1:
			errors.append("SEED_ROW[%s]: verify_status must cite %s and '%s'." % [rid, VRF_2_4_ADMT_ROWS_ID, INTERIM_LABEL])

	if GOAL_ADJACENCY_TABLE.size() != 5:
		errors.append("GOAL_TABLE: Expected 5 job classes (dig, build, workshop, haul, combat), got %d." % GOAL_ADJACENCY_TABLE.size())
	for gi in range(GOAL_ADJACENCY_TABLE.size()):
		var grow: Dictionary = GOAL_ADJACENCY_TABLE[gi]
		for col in GOAL_ADJACENCY_COLUMNS:
			var gval: String = str(grow.get(col, "")).strip_edges()
			if gval.is_empty():
				errors.append("GOAL_ROW[%d]: Blank column '%s'." % [gi, col])
		var cited_id: String = str(grow.get("admt_row_id", ""))
		if get_row(cited_id).is_empty():
			errors.append("GOAL_ROW[%d]: Cites unknown ADMT row '%s'." % [gi, cited_id])

	if FOOTPRINT_SAMPLING_TABLE.size() != 7:
		errors.append("FOOTPRINT_TABLE: Expected 7 footprint rows, got %d." % FOOTPRINT_SAMPLING_TABLE.size())
	for fi in range(FOOTPRINT_SAMPLING_TABLE.size()):
		var frow: Dictionary = FOOTPRINT_SAMPLING_TABLE[fi]
		for col in FOOTPRINT_SAMPLING_COLUMNS:
			var fval: String = str(frow.get(col, "")).strip_edges()
			if fval.is_empty():
				errors.append("FOOTPRINT_ROW[%d]: Blank column '%s'." % [fi, col])
		var fcited: String = str(frow.get("admt_row_id", ""))
		if get_row(fcited).is_empty():
			errors.append("FOOTPRINT_ROW[%d]: Cites unknown ADMT row '%s'." % [fi, fcited])

	return {
		"ok": errors.is_empty(),
		"schema_column_count": SCHEMA_COLUMNS.size(),
		"seed_row_count": SEED_ROWS.size(),
		"goal_class_count": GOAL_ADJACENCY_TABLE.size(),
		"footprint_row_count": FOOTPRINT_SAMPLING_TABLE.size(),
		"errors": errors,
	}


## Parses the canonical z_step_cost integer from an ADMT row.
static func get_z_step_cost(row_id: String) -> int:
	var row: Dictionary = get_row(row_id)
	if row.is_empty():
		return -1
	var raw: String = str(row.get("z_step_cost", "")).strip_edges()
	if raw.begins_with("0"):
		return 0
	if raw.begins_with("1"):
		return 1
	return int(raw)


## Parses the canonical diagonal corner rule ("both", "one", "none") from an ADMT row.
static func get_corner_rule(row_id: String) -> String:
	var row: Dictionary = get_row(row_id)
	if row.is_empty():
		return ""
	var raw: String = str(row.get("diagonal_corner_rule", "")).strip_edges().to_lower()
	if raw.begins_with("both"):
		return "both"
	if raw.begins_with("one"):
		return "one"
	return "none"


## Resolves distance strictly by the named ADMT row's `distance_metric` and `z_step_cost`.
## Returns -1.0 if `row_id` is empty or unknown (rejecting bare/private metrics).
static func distance_admt(a: Vector3i, b: Vector3i, row_id: String) -> float:
	var row: Dictionary = get_row(row_id)
	if row.is_empty():
		return -1.0
	var dx: int = absi(a.x - b.x)
	var dy: int = absi(a.y - b.y)
	var dz: int = absi(a.z - b.z)
	var z_cost: int = get_z_step_cost(row_id)
	var metric: String = str(row.get("distance_metric", "")).strip_edges()
	if metric.begins_with("Chebyshev"):
		return float(maxi(dx, dy) + dz * z_cost)
	if metric.begins_with("Manhattan"):
		return float(dx + dy + dz * z_cost)
	if metric.begins_with("Euclidean"):
		return sqrt(float(dx * dx + dy * dy + dz * dz))
	if metric.begins_with("path-cost sum"):
		return float(maxi(dx, dy) + dz * z_cost)
	return -1.0


## Resolves within(R) / radius(R) / range(R) strictly via a named ADMT row ID (inclusive).
## Bare radius without a valid ADMT row ID is rejected (`ok = false`).
static func within_admt(a: Vector3i, b: Vector3i, radius: float, row_id: String) -> Dictionary:
	if row_id.strip_edges().is_empty():
		return {
			"ok": false,
			"within": false,
			"distance": -1.0,
			"error": "BARE_RADIUS_DEFECT: within/radius/range requires a named ADMT row_id.",
		}
	var row: Dictionary = get_row(row_id)
	if row.is_empty():
		return {
			"ok": false,
			"within": false,
			"distance": -1.0,
			"error": "UNKNOWN_ADMT_ROW: '%s' is not in ADMT." % row_id,
		}
	var d: float = distance_admt(a, b, row_id)
	return {
		"ok": true,
		"within": d >= 0.0 and d <= radius,
		"distance": d,
		"radius": radius,
		"inclusive": true,
		"row_id": row_id,
		"distance_metric": str(row.get("distance_metric", "")),
		"verify_status": str(row.get("verify_status", "")),
	}


## Grid helpers (supports Dictionary grids: {width, height, depth, tiles: {Vector3i: Dictionary}}).
static func _in_bounds(grid: Dictionary, p: Vector3i) -> bool:
	var w: int = int(grid.get("width", 0))
	var h: int = int(grid.get("height", 0))
	var d: int = int(grid.get("depth", 1))
	return p.x >= 0 and p.x < w and p.y >= 0 and p.y < h and p.z >= 0 and p.z < d


static func _get_tile(grid: Dictionary, p: Vector3i) -> Dictionary:
	var tiles_v: Variant = grid.get("tiles", {})
	if tiles_v is Dictionary:
		var tiles: Dictionary = tiles_v
		if tiles.has(p):
			var t_v: Variant = tiles[p]
			if t_v is Dictionary:
				return t_v
	return {}


static func is_tile_passable(grid: Dictionary, p: Vector3i) -> bool:
	if not _in_bounds(grid, p):
		return false
	var t: Dictionary = _get_tile(grid, p)
	return bool(t.get("passable", true))


static func is_tile_opaque(grid: Dictionary, p: Vector3i) -> bool:
	if not _in_bounds(grid, p):
		return true
	var t: Dictionary = _get_tile(grid, p)
	if t.has("opaque"):
		return bool(t.get("opaque", false))
	return not bool(t.get("passable", true))


static func get_tile_path_cost(grid: Dictionary, p: Vector3i) -> int:
	var t: Dictionary = _get_tile(grid, p)
	return maxi(1, int(t.get("path_cost", 1)))


static func _can_step_vertical(grid: Dictionary, from_pos: Vector3i, to_pos: Vector3i) -> bool:
	var dz: int = to_pos.z - from_pos.z
	if absi(dz) != 1 or from_pos.x != to_pos.x or from_pos.y != to_pos.y:
		return false
	if not is_tile_passable(grid, from_pos) or not is_tile_passable(grid, to_pos):
		return false
	var ft: Dictionary = _get_tile(grid, from_pos)
	var tt: Dictionary = _get_tile(grid, to_pos)
	if dz == 1:
		var from_up: bool = bool(ft.get("stair_up", false)) or bool(ft.get("ramp_up", false))
		var to_accept: bool = bool(tt.get("stair_down", false)) or bool(ft.get("ramp_up", false))
		return from_up and to_accept
	else:
		var from_down: bool = bool(ft.get("stair_down", false)) or bool(ft.get("ramp_down", false))
		var to_accept_d: bool = bool(tt.get("stair_up", false)) or bool(tt.get("ramp_up", false))
		return from_down and to_accept_d


static func _diagonal_corner_passable(grid: Dictionary, pos: Vector3i, dx: int, dy: int, corner_rule: String) -> bool:
	if corner_rule == "none":
		return true
	var o1: bool = is_tile_passable(grid, Vector3i(pos.x + dx, pos.y, pos.z))
	var o2: bool = is_tile_passable(grid, Vector3i(pos.x, pos.y + dy, pos.z))
	if corner_rule == "both":
		return o1 and o2
	if corner_rule == "one":
		return o1 or o2
	return false


## Returns deterministic passable neighbours for `pos` strictly obeying `row_id`.
static func get_neighbours_admt(
	grid: Dictionary,
	pos: Vector3i,
	row_id: String,
	corner_rule_override: String = ""
) -> Array[Vector3i]:
	var out: Array[Vector3i] = []
	var row: Dictionary = get_row(row_id)
	if row.is_empty():
		return out
	var nset: String = str(row.get("neighbourhood_set", ""))
	var corner_rule: String = corner_rule_override if not corner_rule_override.is_empty() else get_corner_rule(row_id)

	var allow_diag: bool = nset.begins_with("8") or nset.begins_with("26")
	var allow_z: bool = nset.find("+z") != -1 or nset.begins_with("6") or nset.begins_with("26")

	# 1. Orthogonal 4 in deterministic printed order
	for off in ORTHO_OFFSETS_2D:
		var np := Vector3i(pos.x + off.x, pos.y + off.y, pos.z)
		if is_tile_passable(grid, np):
			out.append(np)

	# 2. Diagonal 4 in deterministic printed order (obeying diagonal_corner_rule)
	if allow_diag:
		for off_d in DIAG_OFFSETS_2D:
			var np_d := Vector3i(pos.x + off_d.x, pos.y + off_d.y, pos.z)
			if is_tile_passable(grid, np_d) and _diagonal_corner_passable(grid, pos, off_d.x, off_d.y, corner_rule):
				out.append(np_d)

	# 3. Vertical z+-1 via stair/ramp
	if allow_z:
		var up_p := Vector3i(pos.x, pos.y, pos.z + 1)
		if _can_step_vertical(grid, pos, up_p):
			out.append(up_p)
		var dn_p := Vector3i(pos.x, pos.y, pos.z - 1)
		if _can_step_vertical(grid, pos, dn_p):
			out.append(dn_p)

	return out


## Computes lawful work tiles for a job class around `target`, strictly excluding impassable tiles.
static func compute_goal_set_for_job(grid: Dictionary, target: Vector3i, job_class: String) -> Dictionary:
	var grow: Dictionary = get_goal_class_row(job_class)
	if grow.is_empty():
		return {
			"ok": false,
			"error": "UNKNOWN_JOB_CLASS: '%s' not in GOAL_ADJACENCY_TABLE." % job_class,
			"goal_tiles": [],
			"excluded_impassable": [],
		}
	var allow_self: bool = str(grow.get("allow_self_if_passable", "false")) == "true"
	var mode: String = str(grow.get("neighbourhood_mode", "8"))
	var admt_row_id: String = str(grow.get("admt_row_id", "ADMT-work"))
	var goal_tiles: Array[Vector3i] = []
	var excluded_impassable: Array[Vector3i] = []
	var seen: Dictionary = {}

	if allow_self:
		if is_tile_passable(grid, target):
			goal_tiles.append(target)
			seen[target] = true
		else:
			excluded_impassable.append(target)
	elif not is_tile_passable(grid, target):
		excluded_impassable.append(target)

	if mode != "same-z_passable_footprint":
		for off in ORTHO_OFFSETS_2D:
			var c := Vector3i(target.x + off.x, target.y + off.y, target.z)
			if not _in_bounds(grid, c) or seen.has(c):
				continue
			if is_tile_passable(grid, c):
				goal_tiles.append(c)
				seen[c] = true
			else:
				excluded_impassable.append(c)
		for off_d in DIAG_OFFSETS_2D:
			var cd := Vector3i(target.x + off_d.x, target.y + off_d.y, target.z)
			if not _in_bounds(grid, cd) or seen.has(cd):
				continue
			if is_tile_passable(grid, cd):
				goal_tiles.append(cd)
				seen[cd] = true
			else:
				excluded_impassable.append(cd)
		if mode == "8+z_stair_ramp":
			for dz in [-1, 1]:
				var cz := Vector3i(target.x, target.y, target.z + dz)
				if not _in_bounds(grid, cz) or seen.has(cz):
					continue
				var t_z: Dictionary = _get_tile(grid, cz)
				var has_vert: bool = (
					bool(t_z.get("stair_up", false))
					or bool(t_z.get("stair_down", false))
					or bool(t_z.get("ramp_up", false))
					or bool(t_z.get("ramp_down", false))
				)
				if is_tile_passable(grid, cz) and has_vert:
					goal_tiles.append(cz)
					seen[cz] = true

	goal_tiles.sort_custom(func(a: Vector3i, b: Vector3i) -> bool:
		if a.z != b.z:
			return a.z < b.z
		if a.y != b.y:
			return a.y < b.y
		return a.x < b.x
	)

	return {
		"ok": true,
		"job_class": job_class,
		"admt_row_id": admt_row_id,
		"goal_tiles": goal_tiles,
		"excluded_impassable": excluded_impassable,
		"verify_status": str(grow.get("verify_status", "")),
	}


static func _is_lex_smaller(a: Vector3i, b: Vector3i) -> bool:
	if a.z != b.z:
		return a.z < b.z
	if a.y != b.y:
		return a.y < b.y
	return a.x < b.x


## Deterministic Dijkstra pathfinder strictly owned by ADMT:
## - Targets cheapest reachable passable member of `goal_set`; NEVER targets an impassable tile.
## - Entered cost start = 0; each entered tile adds tile PATH_COST * 1.0 (diagonal x1.0 cites 12.21).
## - Enforces row's `diagonal_corner_rule` (e.g. sealed diagonal corner blocked under `both`).
## - Vertical z-step surcharge = row's `z_step_cost` (0 for ADMT-move / ADMT-work).
## - Deterministic tie-breaking: (total_cost, z, y, x).
static func find_path_admt(
	grid: Dictionary,
	start: Vector3i,
	goal_set: Array[Vector3i],
	row_id: String = "ADMT-move"
) -> Dictionary:
	var row: Dictionary = get_row(row_id)
	if row.is_empty():
		return {
			"ok": false,
			"reachable": false,
			"unreachable_reason": "UNKNOWN_ADMT_ROW:%s" % row_id,
			"path": [],
			"total_cost": -1,
			"chosen_goal": Vector3i(-1, -1, -1),
			"rejected_impassable_goals": [],
		}

	if not is_tile_passable(grid, start):
		return {
			"ok": false,
			"reachable": false,
			"unreachable_reason": "12.23:start_tile_impassable",
			"row_id": row_id,
			"path": [],
			"total_cost": -1,
			"chosen_goal": Vector3i(-1, -1, -1),
			"rejected_impassable_goals": [],
			"verify_status": str(row.get("verify_status", "")),
		}

	var lawful_goals: Dictionary = {}
	var rejected_impassable: Array[Vector3i] = []
	for g in goal_set:
		if is_tile_passable(grid, g):
			lawful_goals[g] = true
		else:
			rejected_impassable.append(g)

	if lawful_goals.is_empty():
		return {
			"ok": false,
			"reachable": false,
			"unreachable_reason": "12.23:no_passable_goal_member",
			"row_id": row_id,
			"path": [],
			"total_cost": -1,
			"chosen_goal": Vector3i(-1, -1, -1),
			"rejected_impassable_goals": rejected_impassable,
			"verify_status": str(row.get("verify_status", "")),
		}

	var z_cost: int = get_z_step_cost(row_id)
	var dist: Dictionary = {start: 0}
	var parent: Dictionary = {}
	var closed: Dictionary = {}
	var open_list: Array[Vector3i] = [start]

	while not open_list.is_empty():
		# Deterministic pop: minimum (cost, z, y, x)
		var best_idx: int = 0
		var best_pos: Vector3i = open_list[0]
		var best_cost: int = int(dist[best_pos])
		for idx in range(1, open_list.size()):
			var cand: Vector3i = open_list[idx]
			var cand_cost: int = int(dist[cand])
			if cand_cost < best_cost or (cand_cost == best_cost and _is_lex_smaller(cand, best_pos)):
				best_idx = idx
				best_pos = cand
				best_cost = cand_cost
		open_list.remove_at(best_idx)
		if closed.has(best_pos):
			continue
		closed[best_pos] = true

		var nbrs: Array[Vector3i] = get_neighbours_admt(grid, best_pos, row_id)
		for nb in nbrs:
			if closed.has(nb):
				continue
			# Entered tile PATH_COST * 1.0 (diagonal x1.0 cites 12.21) + z_step_cost if z changed
			var step_cost: int = get_tile_path_cost(grid, nb)
			if nb.z != best_pos.z:
				step_cost += z_cost
			var new_cost: int = best_cost + step_cost
			if not dist.has(nb) or new_cost < int(dist[nb]) or (new_cost == int(dist[nb]) and _is_lex_smaller(best_pos, parent.get(nb, best_pos))):
				dist[nb] = new_cost
				parent[nb] = best_pos
				if not (nb in open_list):
					open_list.append(nb)

	# Pick cheapest reachable member of lawful_goals with deterministic (cost, z, y, x) tie-break
	var chosen_goal := Vector3i(-1, -1, -1)
	var chosen_cost: int = -1
	for g_key in lawful_goals.keys():
		var g_pos: Vector3i = g_key
		if not dist.has(g_pos):
			continue
		var g_cost: int = int(dist[g_pos])
		if chosen_cost < 0 or g_cost < chosen_cost or (g_cost == chosen_cost and _is_lex_smaller(g_pos, chosen_goal)):
			chosen_cost = g_cost
			chosen_goal = g_pos

	if chosen_cost < 0:
		return {
			"ok": false,
			"reachable": false,
			"unreachable_reason": "12.23:no_path_to_goal_set",
			"row_id": row_id,
			"path": [],
			"total_cost": -1,
			"chosen_goal": Vector3i(-1, -1, -1),
			"rejected_impassable_goals": rejected_impassable,
			"verify_status": str(row.get("verify_status", "")),
		}

	var path: Array[Vector3i] = []
	var cur: Vector3i = chosen_goal
	while cur != start:
		path.append(cur)
		cur = parent[cur]
	path.append(start)
	path.reverse()

	return {
		"ok": true,
		"reachable": true,
		"row_id": row_id,
		"path": path,
		"total_cost": chosen_cost,
		"chosen_goal": chosen_goal,
		"rejected_impassable_goals": rejected_impassable,
		"verify_status": str(row.get("verify_status", "")),
	}


## Supercover ray tiles in exact eye-to-target order (2D/3D Bresenham supercover).
## Records diagonal corner pairs so ADMT-los can enforce `both (sealed corner blocks)`.
static func trace_los_ray_admt(eye: Vector3i, target: Vector3i) -> Array[Dictionary]:
	var steps: Array[Dictionary] = []
	var cur: Vector3i = eye
	steps.append({"tile": cur, "is_diagonal": false, "corners": []})
	if eye == target:
		return steps

	var dx: int = absi(target.x - eye.x)
	var dy: int = absi(target.y - eye.y)
	var dz: int = absi(target.z - eye.z)
	var sx: int = 1 if target.x > eye.x else (-1 if target.x < eye.x else 0)
	var sy: int = 1 if target.y > eye.y else (-1 if target.y < eye.y else 0)
	var sz: int = 1 if target.z > eye.z else (-1 if target.z < eye.z else 0)

	var n_steps: int = maxi(maxi(dx, dy), dz)
	var err_x: int = 0
	var err_y: int = 0
	var err_z: int = 0

	for _i in range(n_steps):
		var prev: Vector3i = cur
		err_x += dx
		err_y += dy
		err_z += dz
		var moved_x: bool = false
		var moved_y: bool = false
		if err_x * 2 >= n_steps and dx > 0:
			cur.x += sx
			err_x -= n_steps
			moved_x = true
		if err_y * 2 >= n_steps and dy > 0:
			cur.y += sy
			err_y -= n_steps
			moved_y = true
		if err_z * 2 >= n_steps and dz > 0:
			cur.z += sz
			err_z -= n_steps

		var corners: Array[Vector3i] = []
		if moved_x and moved_y:
			corners.append(Vector3i(prev.x + sx, prev.y, prev.z))
			corners.append(Vector3i(prev.x, prev.y + sy, prev.z))
		steps.append({
			"tile": cur,
			"is_diagonal": moved_x and moved_y,
			"corners": corners,
		})
		if cur == target:
			break

	return steps


## Evaluates line of sight strictly under ADMT-los:
## - Supercover ray in exact eye-to-target order.
## - Blocks sight through any sealed diagonal corner (both orthogonal corners opaque under `both`).
## - Blocks sight through any intermediate opaque tile (target tile itself is visible if reached).
## - Inclusive range check via `ADMT-los` Chebyshev metric when `max_range >= 0`.
static func has_los_admt(
	grid: Dictionary,
	eye: Vector3i,
	target: Vector3i,
	row_id: String = "ADMT-los",
	max_range: int = -1
) -> Dictionary:
	var row: Dictionary = get_row(row_id)
	if row.is_empty():
		return {
			"ok": false,
			"visible": false,
			"blocked_reason": "UNKNOWN_ADMT_ROW:%s" % row_id,
			"sampled_tiles": [],
		}

	var dist: float = distance_admt(eye, target, row_id)
	if max_range >= 0 and dist > float(max_range):
		return {
			"ok": true,
			"visible": false,
			"blocked_reason": "out_of_range_inclusive",
			"distance": dist,
			"row_id": row_id,
			"sampled_tiles": [],
			"verify_status": str(row.get("verify_status", "")),
		}

	var corner_rule: String = get_corner_rule(row_id)
	var ray_steps: Array[Dictionary] = trace_los_ray_admt(eye, target)
	var sampled_tiles: Array[Vector3i] = []

	for idx in range(ray_steps.size()):
		var st: Dictionary = ray_steps[idx]
		var tile: Vector3i = st["tile"]
		var is_diag: bool = bool(st.get("is_diagonal", false))
		var corners: Array = st.get("corners", [])

		if is_diag and corner_rule == "both" and corners.size() == 2:
			var c0: Vector3i = corners[0]
			var c1: Vector3i = corners[1]
			if is_tile_opaque(grid, c0) and is_tile_opaque(grid, c1):
				return {
					"ok": true,
					"visible": false,
					"blocked_reason": "sealed_diagonal_corner",
					"blocked_at": [c0, c1],
					"distance": dist,
					"row_id": row_id,
					"sampled_tiles": sampled_tiles,
					"verify_status": str(row.get("verify_status", "")),
				}

		sampled_tiles.append(tile)
		# Intermediate tile (strictly between eye and target) blocks if opaque
		if idx > 0 and idx < ray_steps.size() - 1:
			if is_tile_opaque(grid, tile):
				return {
					"ok": true,
					"visible": false,
					"blocked_reason": "opaque_intermediate_tile",
					"blocked_at": tile,
					"distance": dist,
					"row_id": row_id,
					"sampled_tiles": sampled_tiles,
					"verify_status": str(row.get("verify_status", "")),
				}

	return {
		"ok": true,
		"visible": true,
		"blocked_reason": "none",
		"distance": dist,
		"row_id": row_id,
		"sampled_tiles": sampled_tiles,
		"verify_status": str(row.get("verify_status", "")),
	}
