class_name DrawOrder
extends RefCounted
## Prompt 4.5 sole owner: tile draw-order precedence + overlay views.
## One tile = one glyph, one fg/bg pair. Interims candidate/project-chosen/
## non-classic behind VRF-4.5-* rows (owner 4.6, deadline before 4.6 sends).
const STACK: Array[String] = ["cursor","status_flash","creature","projectile","item_corpse","building","fluid_contaminant","terrain"]
const CYCLE_PERIOD := 10 # VRF-4.5-multi-creature-cycle-period: 10 ticks/step, phase 0-9, offset 0, frozen paused (caller passes frozen phase tick)
const FLASH_PERIOD := 10 # VRF-4.5-placement-preview-flash: X phase 0-4, hidden 5-9, offset 0
const DESIGNATIONS: Array = [ # 15 counted; glyph owner 87.1, cross-ref only, "" = gap never invented here
 ["dig","+","87.1"],["channel","_","87.1"],["remove_construction","C","87.1"],["remove_up_stairs","H","87.1"],
 ["remove_down_stairs","L","87.1"],["remove_ramp","R","87.1"],["smooth","","87.1"],["engrave","","87.1"],
 ["chop","","87.1"],["gather","","87.1"],["remove_designation","","87.1"],["forbid","","87.1"],
 ["dump","","87.1"],["melt","","87.1"],["hide","","87.1"]]
const OVERLAY_VIEWS: Array = [ # 6 counted: view, glyphs, colours, owner, source/confirmed
 ["designation","+_CHLR + 87.1 rows","per 87.1","87.1",true],
 ["zone","rectangle+letter","classic interim","100.6",false],
 ["stockpile","rectangle+letter","classic interim","102.2",false],
 ["burrow","rectangle+letter","classic interim","UNCONFIRMED",false],
 ["placement_preview","X flash","invalid=red interim","4.5/4.6",false],
 ["depot_access","W D X","green","212.6",false]]
static func _sorted(a: Array) -> Array:
	var b := a.duplicate()
	b.sort_custom(func(x, y): return int(x.get("id",0)) < int(y.get("id",0)))
	return b
static func resolve(occ: Dictionary, phase_tick: int) -> Dictionary:
	# occ: rank -> Array of {id,glyph,fg,bg[,active]}. Returns winner + suppressed in stack order.
	var suppressed: Array = []
	var winner := {}
	for rank in STACK:
		var list: Array = occ.get(rank, [])
		if list.is_empty(): continue
		var ordered := _sorted(list)
		var pick: Dictionary
		if rank == "creature":
			# VRF-4.5-multi-creature-succession/indicator: ascending stable id, 1 per 10-tick step, 0 extra glyphs
			var step := int(phase_tick / CYCLE_PERIOD) % ordered.size()
			pick = ordered[step]
		elif rank == "status_flash":
			var act := ordered.filter(func(o): return bool(o.get("active", true)))
			if act.is_empty(): continue
			pick = act[0]
		elif rank == "item_corpse":
			pick = ordered[ordered.size()-1] # candidate interim top item: highest stable id (VRF-4.5-item-top-rule)
		else:
			pick = ordered[0]
		if winner.is_empty():
			winner = pick.duplicate(); winner["rank"] = rank
			for o in ordered:
				if o != pick: suppressed.append({"rank":rank,"id":o.get("id",0),"glyph":o.get("glyph","")})
		else:
			for o in ordered: suppressed.append({"rank":rank,"id":o.get("id",0),"glyph":o.get("glyph","")})
	return {"winner":winner,"suppressed":suppressed}
static func partial_glyph(pct: int) -> String: # VRF-4.5-partial-progress-density
	if pct <= 0: return ""
	if pct <= 33: return "░"
	if pct <= 66: return "▒"
	if pct <= 99: return "▓"
	return "" # 100 = finished form (terrain/building glyph)
static func density_glyph(pct: int) -> String: # VRF-4.5-density-shade-thresholds
	if pct <= 0: return ""
	if pct <= 33: return "░"
	if pct <= 66: return "▒"
	return "▓"
static func fluid_glyph(depth: int, flowing: bool) -> String: # VRF-4.5-flowing-tilde-threshold
	if depth <= 0: return ""
	return "~" if flowing else "≈"
static func placement_visible(phase_tick: int) -> bool:
	return (phase_tick % FLASH_PERIOD) <= 4
static func rectangle_steady() -> bool: return true # VRF-4.5-rectangle-blink: 0 alternations, steady 100%
static func overlap_winner(rects: Array) -> Dictionary:
	# candidate interim: last-defined rectangle draws; buried stay listed for inspection
	if rects.is_empty(): return {}
	return {"draw":rects[rects.size()-1],"buried":rects.slice(0, rects.size()-1)}
static func item_name(base: String, forbidden: bool, decoration: String) -> String:
	# text only, never map badge (VRF-4.5-name-tags)
	var s := base
	if decoration != "": s = "«" + decoration + "» " + s
	if forbidden: s += " {forbidden}"
	return s
