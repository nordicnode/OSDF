class_name InspectionModes
extends RefCounted
## Prompt 16 sole owner: view unit (v), view items (t), query
## building (q) shells bound to real entities. Panels already match
## refs 41 (v footer g:Gen i:Inv p:Prf w:Wnd z:St, ESC Done,
## f Follow), 40/38 (t/q "No Buildings Nearby", ESC Done), 60
## (q workshop Ctrl+n Give name, blue name, a/c/p/n/r/s/P/x block).
## v selection (16.2 evidence record): nearest creature to cursor,
## repeated v cycles equal-distance ties. Distance metric, reach
## and nothing-near behaviour are VERIFY (VRF-16-verify-1..3,
## owner Prompt 16, deadline before Prompt 16 settled; carried
## before 28.9 sweep / first consumer). Interim: Chebyshev
## distance, unlimited reach on same z revealed, nothing-near
## opens panel with no selection (never empty beside a creature).
const TABS := ["g", "i", "p", "w", "z"]
const TAB_LABELS := {"g": "Gen", "i": "Inv", "p": "Prf", "w": "Wnd", "z": "St"}
const NOTHING_NEAR := "No Creatures Nearby" # interim, VRF-16-verify-3
const NO_BUILDINGS := "No Buildings Nearby" # ref 38/40 exact

static func nearest_creatures(sim, cx: int, cy: int, cz: int) -> Array:
	# All creatures at minimum Chebyshev distance (interim metric,
	# VRF-16-verify-1), same z, revealed, sorted by id for stable
	# tie cycling. Empty = nothing near (VRF-16-verify-3).
	var best := 1 << 30
	var out: Array = []
	for cr in sim.creatures:
		if int(cr.get("z", -1)) != cz: continue
		if not sim.world.is_revealed(int(cr["x"]), int(cr["y"]), cz): continue
		var d: int = maxi(abs(int(cr["x"]) - cx), abs(int(cr["y"]) - cy))
		if d < best:
			best = d
			out = [cr]
		elif d == best:
			out.append(cr)
	out.sort_custom(func(a, b): return int(a["id"]) < int(b["id"]))
	return out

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
		"selected_id": int(ui.get("view_unit_selected_id", -1))}

static func validate() -> Array:
	var errs: Array = []
	if TABS.size() != 5: errs.append("tabs")
	if queue_controls().size() != 9: errs.append("queue")
	return errs
