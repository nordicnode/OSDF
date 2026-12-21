class_name LookPanel
extends RefCounted
## Prompt 15.2 sole owner: loo[k] panel strings/browsing/flags.
## Audit22 genuine fortress look (look-precision-identity): header
## "s: Search", entries in order, selected bright natural colour,
## env row, contextual footer (creature Enter/F, item f/d/m), then
## ESC: Done +-*/: Scroll. Ref25 no-header/blue form is not fortress.
## interface.txt: D_LOOK k, D_LOOK_FORBID f, D_LOOK_DUMP d, D_LOOK_MELT m,
## D_LOOK_HIDE h, D_LOOK_FOLLOW F, SECONDSCROLL_UP -, DOWN +, PAGEUP /,
## PAGEDOWN *. Spec section-header lead struck in report, not shipped.
const ORDER := ["creature","item","building","fluid","terrain","contaminant","designation"]
const FLAGS := {"f":"forbidden","d":"dump","m":"melt","h":"hide"}
const HEADER := "s: Search"
const CREATURE_FOOTER := "Enter: View  F: Follow"
const ITEM_FOOTER := "f: Forbid  d: Dump  m: Melt"
const FOOTER := "ESC: Done"
const SCROLL_FOOTER := "+-*/: Scroll"
static func browse(sel: int, key: String, count: int) -> int:
	if count <= 0: return 0
	var d := 0
	match key:
		"+": d = 1
		"-": d = -1
		"*": d = 10
		"/": d = -10
	if absi(d) == 1: return posmod(sel + d, count) # genuine discharge28A wraps
	return clampi(sel + d, 0, count - 1) # page clamp PARTIAL unproven
static func flag_for(key: String) -> String:
	return str(FLAGS.get(key, ""))
static func toggle_flag(sim, entry: Dictionary, key: String) -> bool:
	var flag := flag_for(key)
	if flag.is_empty() or str(entry.get("kind","")) != "item": return false
	for it in sim.items:
		if int(it.get("id",-1)) == int(entry.get("id",-2)):
			it[flag] = not bool(it.get(flag, false))
			return true
	return false
static func flag_suffix(sim, entry: Dictionary) -> String:
	if str(entry.get("kind","")) != "item": return ""
	for it in sim.items:
		if int(it.get("id",-1)) == int(entry.get("id",-2)):
			var s := ""
			if bool(it.get("forbidden",false)): s += " {forbidden}"
			if bool(it.get("dump",false)): s += " {dump}"
			if bool(it.get("melt",false)): s += " {melt}"
			if bool(it.get("hide",false)): s += " {hidden}"
			return s
	return ""
static func tile_line(material: String, shape: String, fluid: String, contaminant: String, engraving: String, designation: String) -> String:
	# 15.4 candidate slot order cited, absent slots print nothing.
	var parts: Array[String] = []
	for s in [material, shape, fluid, contaminant, engraving, designation]:
		if not s.is_empty(): parts.append(s)
	return ", ".join(parts)
static func validate() -> Array:
	var e: Array = []
	if FLAGS.size() != 4: e.append("flags")
	if HEADER != "s: Search" or CREATURE_FOOTER != "Enter: View  F: Follow" or ITEM_FOOTER != "f: Forbid  d: Dump  m: Melt": e.append("audit22 strings")
	if browse(0,"-",5) != 4 or browse(4,"+",5) != 0: e.append("wrap")
	if browse(0,"+",5) != 1 or browse(1,"-",5) != 0: e.append("direction")
	return e
