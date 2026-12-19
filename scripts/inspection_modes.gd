class_name InspectionModes
extends RefCounted
## Prompt 16 sole owner: view unit (v), view items (t), query
## building (q) shells bound to real entities. Panels already match
## refs 41 (v footer g:Gen i:Inv p:Prf w:Wnd z:St, ESC Done,
## f Follow), 40/38 (t/q "No Buildings Nearby", ESC Done), 60
## (q workshop Ctrl+n Give name, blue name, a/c/p/n/r/s/P/x block).
## v selection (Prompt 16.2, single rule for 16/16.1/86.1/143.5):
## nearest creature to cursor, no exact-tile placement; repeated v
## cycles equal-distance ties. Guide evidence: "You do not need to
## place the cursor directly over the creature, information is
## given on the nearest creature. If multiple creatures are the
## same distance... use v to cycle through them." Printed interims,
## unpinned/project-chosen, greppable behind VRF IDs (owner 16.2,
## deadline before 16.2 implemented, carried before 28.9 sweep /
## first consumer): VRF-16.2-nearest-distance-metric
## d = max(|dx|,|dy|) + 10*|dz|; VRF-16.2-nearest-reach d <= 20;
## VRF-16.2-tie-cycle-order ascending unit id, wrap, cursor move /
## z move / re-enter resets; VRF-16.2-flash-marker-timing 100
## graphical ticks, 50 normal / 50 fg-bg swapped. Nothing near:
## empty panel, 0 selected, no marker; never empty beside one.
const TABS := ["g", "i", "p", "w", "z"]
const TAB_LABELS := {"g": "Gen", "i": "Inv", "p": "Prf", "w": "Wnd", "z": "St"}
const NOTHING_NEAR := "No Creatures Nearby" # interim nothing-near form
const VRF_METRIC := "VRF-16.2-nearest-distance-metric"
const VRF_REACH := "VRF-16.2-nearest-reach"
const VRF_TIE := "VRF-16.2-tie-cycle-order"
const VRF_FLASH := "VRF-16.2-flash-marker-timing"
const Z_WEIGHT := 10 # interim, VRF-16.2-nearest-distance-metric
const REACH := 20 # interim, VRF-16.2-nearest-reach
const FLASH_CYCLE := 100 # interim graphical ticks, VRF-16.2-flash-marker-timing
const FLASH_HALF := 50
const NO_BUILDINGS := "No Buildings Nearby" # ref 38/40 exact

static func distance(cx: int, cy: int, cz: int, cr: Dictionary) -> int:
	# Interim metric VRF-16.2-nearest-distance-metric: Chebyshev
	# x/y plus exactly 10 tiles per z-level. No Euclidean term.
	return maxi(abs(int(cr["x"]) - cx), abs(int(cr["y"]) - cy)) + Z_WEIGHT * abs(int(cr.get("z", cz)) - cz)

static func nearest_creatures(sim, cx: int, cy: int, cz: int) -> Array:
	# All revealed creatures at minimum interim distance within
	# reach d <= 20 (VRF-16.2-nearest-reach), ascending unit id
	# (VRF-16.2-tie-cycle-order; never list/alphabetical order).
	# Empty = nothing near: empty panel, 0 selected, no marker.
	var best := REACH + 1
	var out: Array = []
	for cr in sim.creatures:
		var crz: int = int(cr.get("z", -1))
		if not sim.world.is_revealed(int(cr["x"]), int(cr["y"]), crz): continue
		var d: int = distance(cx, cy, cz, cr)
		if d > REACH: continue
		if d < best:
			best = d
			out = [cr]
		elif d == best:
			out.append(cr)
	out.sort_custom(func(a, b): return int(a["id"]) < int(b["id"]))
	return out

static func flash_swapped(graphical_tick: int) -> bool:
	# Interim VRF-16.2-flash-marker-timing: 100 graphical ticks,
	# 50 normal then 50 fg/bg swapped, advancing while paused.
	return (graphical_tick / FLASH_HALF) % 2 == 1

static func marker_cell(glyph: int, fg: int, bg: int, graphical_tick: int) -> Dictionary:
	if flash_swapped(graphical_tick):
		return {"glyph": glyph, "fg": bg, "bg": fg}
	return {"glyph": glyph, "fg": fg, "bg": bg}

static func cycle_tie(ties: Array, current_id: int) -> Dictionary:
	# Repeated v cycles equal-distance ties in id order, wrapping.
	if ties.is_empty(): return {}
	for i in ties.size():
		if int(ties[i]["id"]) == current_id:
			return ties[(i + 1) % ties.size()]
	return ties[0]

static func building_contents(sim, building_id: int) -> Array:
	# t: building contents including container contents (16.3
	# decides presentation; data here is real sim items).
	var out: Array = []
	for it in sim.items:
		if int(it.get("building_id", -2)) == building_id:
			out.append(it)
			for sub in it.get("contents", []):
				out.append(sub)
	return out

static func queue_controls() -> Array:
	# q workshop queue keys, ref 60 exact.
	return ["a:Add new task", "c:Cancel task", "p:Promote task",
		"n:Do task now!", "r:Repeat", "s:Suspend",
		"P:Workshop profile", "x:Remove Building", "ESC:Done"]

static func apply_queue_action(jobs: Array, idx: int, action: String) -> Array:
	# Write-back queue controls on the real job list (in place).
	if idx < 0 or idx >= jobs.size(): return jobs
	match action:
		"cancel": jobs.remove_at(idx)
		"promote":
			var j = jobs[idx]; jobs.remove_at(idx); jobs.insert(0, j)
		"repeat": jobs[idx]["repeat"] = not bool(jobs[idx].get("repeat", false))
		"suspend": jobs[idx]["suspended"] = not bool(jobs[idx].get("suspended", false))
		"now": jobs[idx]["priority_now"] = true
	return jobs

static func persistence_state(ui: Dictionary) -> Dictionary:
	return {"tab": str(ui.get("view_unit_tab", "g")),
		"cursor_idx": int(ui.get("view_unit_cursor_idx", 0)),
		"selected_id": int(ui.get("view_unit_selected_id", -1)),
		"anchor": [int(ui.get("view_anchor_x", 0)), int(ui.get("view_anchor_y", 0)), int(ui.get("view_anchor_z", 0))],
		"anchor_valid": bool(ui.get("view_anchor_valid", false))}

static func validate() -> Array:
	var errs: Array = []
	if TABS.size() != 5: errs.append("tabs")
	if queue_controls().size() != 9: errs.append("queue")
	if Z_WEIGHT != 10 or REACH != 20 or FLASH_CYCLE != 100 or FLASH_HALF != 50: errs.append("16.2 interims")
	return errs
