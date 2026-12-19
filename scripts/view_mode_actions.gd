class_name ViewModeActions
extends RefCounted
## Prompt 16.1 sole owner: v/t action keys, key by key.
## Exact evidence: genuine 0.47.05 interface.txt
## [BIND:D_VIEWUNIT][KEY:v], UNITVIEW_GEN g, UNITVIEW_INV i,
## UNITVIEW_PRF p, UNITVIEW_WND w, UNITVIEW_FOLLOW f,
## UNITVIEW_NEXT v, UNITVIEW_GEN_COMBAT c, GEN_LABOR b,
## GEN_MISC m, UNITVIEW_PRF_PROF l, PRF_PET a, PRF_EXPEL e,
## PRF_OCCUPATION o, PRF_VIEW z, UNITVIEW_CUSTOMIZE y,
## CUSTOMIZE_UNIT_NICKNAME n, CUSTOMIZE_UNIT_PROFNAME p,
## SELECT Enter. Refs 41 (g:Gen i:Inv p:Prf w:Wnd z:St,
## ESC: Done f: Follow), 63 (c/b/m, Enter: View Activity),
## 64 (Enter: View, +-*/: Select, f: Forbid, d: Dump),
## 65 (child preferences, same footer), 61 t footer
## (f: Forbid d: Dump m: Melt / Enter: View +-*/: Select /
## x: Remove Building h: Hide / ESC: Done), 40 (No Buildings
## Nearby, ESC: Done). Spec parenthetical "e work animals" is
## wrong against interface.txt: e is PRF_EXPEL, a is PRF_PET.
## Six [v] routes are distinct; z profile != Enter view job.
## Labor toggling itself owned by 143.5/151.6/151.8/86.1:
## this owner states the p-l route only, builds no toggle.
const ROUTES := [
	{"key": "g", "bind": "UNITVIEW_GEN", "label": "Gen", "shows": "skills"},
	{"key": "i", "bind": "UNITVIEW_INV", "label": "Inv", "shows": "inventory"},
	{"key": "p", "bind": "UNITVIEW_PRF", "label": "Prf", "shows": "preferences"},
	{"key": "w", "bind": "UNITVIEW_WND", "label": "Wnd", "shows": "wounds"},
	{"key": "z", "bind": "UNITVIEW_PRF_VIEW", "label": "St", "shows": "profile"},
	{"key": "Enter", "bind": "SELECT", "label": "View Activity", "shows": "job"},
]
const GEN_KEYS := {"c": "UNITVIEW_GEN_COMBAT", "b": "UNITVIEW_GEN_LABOR", "m": "UNITVIEW_GEN_MISC"}
const PREF_KEYS := {"l": "UNITVIEW_PRF_PROF", "a": "UNITVIEW_PRF_PET",
	"e": "UNITVIEW_PRF_EXPEL", "o": "UNITVIEW_PRF_OCCUPATION", "z": "UNITVIEW_PRF_VIEW"}
const CUSTOMIZE_KEYS := {"y": "UNITVIEW_CUSTOMIZE", "n": "CUSTOMIZE_UNIT_NICKNAME",
	"p": "CUSTOMIZE_UNIT_PROFNAME"}
const T_KEYS := ["f: Forbid", "d: Dump", "m: Melt", "Enter: View",
	"+-*/: Select", "x: Remove Building", "h: Hide", "ESC: Done"]
const FLAG_FOR_KEY := {"f": "forbidden", "d": "dump", "m": "melt", "h": "hidden"}

static func route_for_key(key: String) -> Dictionary:
	for r in ROUTES:
		if str(r["key"]) == key:
			return r
	return {}

static func toggle_item_flag(item: Dictionary, key: String) -> bool:
	# t (ref 61) and v-i (ref 64) item actions write back to the
	# real item dict, same flag names look mode 15.2 toggles.
	if not FLAG_FOR_KEY.has(key) or item.is_empty():
		return false
	var flag: String = str(FLAG_FOR_KEY[key])
	item[flag] = not bool(item.get(flag, false))
	return true

static func live_selection(sim, selected_id: int) -> Dictionary:
	# Stale selection: departed/dead never shown as current.
	if sim == null or selected_id < 0:
		return {}
	var cr: Dictionary = sim.get_creature_by_id(selected_id)
	if cr.is_empty() or not bool(cr.get("alive", true)):
		return {}
	return cr

static func persistence_state(ui: Dictionary) -> Dictionary:
	return {"tab": str(ui.get("view_unit_tab", "g")),
		"cursor_x": int(ui.get("cursor_x", 0)),
		"cursor_y": int(ui.get("cursor_y", 0)),
		"selected_id": int(ui.get("view_unit_selected_id", -1)),
		"follow_id": int(ui.get("follow_target_id", -1))}

static func validate() -> Array:
	var errs: Array = []
	if ROUTES.size() != 6: errs.append("routes")
	if route_for_key("z") == route_for_key("Enter"): errs.append("z-enter-collapse")
	if str(PREF_KEYS.get("e", "")) != "UNITVIEW_PRF_EXPEL": errs.append("pref-e")
	if T_KEYS.size() != 8: errs.append("t-keys")
	return errs
