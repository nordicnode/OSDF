extends SceneTree
## Prompt 6.17 gate PASS PARTIAL: census
## 11 quantities x 4 situations full tuple,
## genuine bounds/truncation/origin/gap exact,
## partition identity every supported size,
## remainder owner stable, resize restoration.
const Owner := preload(
	"res://scripts/layout_remainder.gd")
const Host := preload(
	"res://scripts/fortress_layout_table.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		if fails <= 20:
			print("FAIL: ", msg)

func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 44, "census 44")
	for r in rows:
		for k in ["quantity", "situation",
				"formula", "internal_unit",
				"precision", "display_unit",
				"conversion_factor",
				"rounding_point",
				"rounding_direction",
				"remainder_owner",
				"accumulation", "error_bound",
				"consumer_reading_form",
				"minimum_behaviour",
				"partition_guarantee",
				"genuine_pinned", "verify",
				"label"]:
			check(r.has(k), "tuple field " + k)
		check(r["verify"] == Owner.VERIFY_ROW,
			"verify row")
	# Genuine bounds and truncation then clamp.
	check(Owner.MIN_GRID_X == 80
		and Owner.MIN_GRID_Y == 25
		and Owner.MAX_GRID_X == 256
		and Owner.MAX_GRID_Y == 256, "bounds")
	var g: Dictionary = Owner.grid_from_window(
		640, 300, 8, 12)
	check(g["cols"] == 80 and g["rows"] == 25
		and not g["clamped_x"], "640x300 anchor")
	g = Owner.grid_from_window(647, 311, 8, 12)
	check(g["cols"] == 80 and g["rows"] == 25,
		"half-cell truncates, no round up")
	g = Owner.grid_from_window(648, 312, 8, 12)
	check(g["cols"] == 81 and g["rows"] == 26,
		"full cell steps up")
	g = Owner.grid_from_window(100, 100, 8, 12)
	check(g["cols"] == 80 and g["rows"] == 25
		and g["clamped_x"] and g["clamped_y"],
		"below minimum clamps, never zero")
	g = Owner.grid_from_window(99999, 99999, 8, 12)
	check(g["cols"] == 256 and g["rows"] == 256,
		"above maximum clamps")
	check(not Owner.grid_from_window(
		640, 300, 0, 12)["ok"], "zero cell refused")
	# Centred origin, odd pixel right/bottom.
	var o: Dictionary = Owner.black_space_origin(
		1601, 8, 200)
	check(o["origin_px"] == 0
		and o["trailing_black_px"] == 1,
		"odd px trailing")
	o = Owner.black_space_origin(1603, 8, 200)
	check(o["origin_px"] == 1
		and o["leading_black_px"] == 1
		and o["trailing_black_px"] == 2,
		"origin truncates, extra trailing")
	o = Owner.black_space_origin(637, 8, 80)
	check(o["origin_px"] == -1,
		"negative origin truncates toward zero")
	# Partition identity: every supported width
	# and arrangement, every supported height.
	for cols in range(80, 257):
		for arr in range(5):
			var w: Dictionary = \
				Owner.fortress_widths(cols, arr)
			check(w["ok"] and w["sum"] == cols
				and w["map_cols"] > 0,
				"width partition %d arr %d"
				% [cols, arr])
			# One more column: map absorbs it,
			# fixed panes never move.
			if cols < 256:
				var w2: Dictionary = \
					Owner.fortress_widths(
						cols + 1, arr)
				check(w2["map_cols"]
					== w["map_cols"] + 1
					and w2["menu_cols"]
						== w["menu_cols"]
					and w2["minimap_cols"]
						== w["minimap_cols"]
					and w2["frames"] == w["frames"],
					"map absorbs remainder")
	for rws in range(25, 257):
		var h: Dictionary = \
			Owner.fortress_heights(rws)
		check(h["ok"] and h["sum"] == rws
			and h["announcement_reserved_rows"] == 0,
			"height partition %d" % rws)
	check(not Owner.fortress_widths(79, 0)["ok"],
		"below-min width refused not zeroed")
	check(not Owner.fortress_widths(257, 0)["ok"],
		"above-max width refused")
	check(not Owner.fortress_widths(80, 5)["ok"],
		"unknown arrangement refused")
	# Host 6.12 cross-check at representative
	# even, odd, minimum, maximum sizes.
	for size in [[80, 25], [81, 25], [200, 75],
			[255, 255], [256, 256], [81, 26]]:
		for arr in range(5):
			var host: Dictionary = \
				Host.compute_layout_from_grid(
					size[0], size[1], arr)
			var w: Dictionary = \
				Owner.fortress_widths(size[0], arr)
			check(host["map_cols"] == w["map_cols"],
				"host map cols agree")
			check(host["menu_rect"].size.x
				== w["menu_cols"],
				"host menu cols agree")
			check(host["minimap_rect"].size.x
				== w["minimap_cols"],
				"host minimap cols agree")
			check(host["map_rows"]
				== Owner.fortress_heights(
					size[1])["pane_rows"],
				"host pane rows agree")
	# Keybinding gap: every supported width.
	for cols in range(80, 257):
		var k: Dictionary = \
			Owner.keybinding_partition(cols, 25)
		check(k["ok"] and k["sum"] == cols
			and k["gap_column"] == cols / 2
			and k["left_x1"] == k["gap_column"] - 1
			and k["right_x0"] == k["gap_column"] + 1,
			"keybinding partition %d" % cols)
	var k80: Dictionary = \
		Owner.keybinding_partition(80, 25)
	check(k80["left_width"] == 34
		and k80["right_width"] == 38
		and k80["gap_column"] == 40, "80 gap exact")
	var k81: Dictionary = \
		Owner.keybinding_partition(81, 25)
	check(k81["left_width"] == 34
		and k81["right_width"] == 39
		and k81["gap_column"] == 40,
		"odd column to right list")
	# Resize cycles restore exactly, no migration.
	var base: Dictionary = \
		Owner.fortress_widths(81, 0)
	for i in range(25):
		Owner.fortress_widths(200, 0)
		Owner.fortress_widths(80, 0)
		check(Owner.fortress_widths(81, 0) == base,
			"resize cycle restores")
	# Derivation order never decides remainder.
	var a: Dictionary = Owner.fortress_widths(81, 0)
	var b: Dictionary = {}
	b["minimap_cols"] = a["minimap_cols"]
	b["menu_cols"] = a["menu_cols"]
	b["map_cols"] = 81 - a["frames"] \
		- b["menu_cols"] - b["minimap_cols"]
	check(b["map_cols"] == a["map_cols"],
		"order-independent remainder")
	check(Owner.hazards().size() == 6, "hazards 6")
	for hz in Owner.hazards():
		check(hz[1] == "repaired-interim",
			"hazard label")
	if fails == 0:
		print("verify_prompt_6_17_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " census=44")
	else:
		print("verify_prompt_6_17_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
