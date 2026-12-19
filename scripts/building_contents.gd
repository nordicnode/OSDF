class_name BuildingContents
extends RefCounted
## Prompt 16.3 sole owner: [t] building contents decided.
## Exact evidence ref 61-t-items-in-building (genuine 0.47.05):
## Ctrl+n: Give name / Wagon / blank / items in <angle brackets>,
## building parts tagged [B] right, selected row YELLOW text on
## black (no fill), footer f: Forbid d: Dump m: Melt /
## Enter: View +-*/: Select / x: Remove Building h: Hide /
## ESC: Done. So [t] is NOT read-only: all four flags toggle.
## Ref 40: no building -> "No Buildings Nearby", ESC: Done.
## Spec a-C6 interim read-only branch/footer struck by ref 61.
## Order: [B] parts first, then contents in sim (arrival/id)
## order, stable as items added/removed. Container nesting,
## empty forms interim candidate behind VRF rows below.
const FLAG_ROWS := [
	{"flag": "forbidden", "key": "f", "label": "f: Forbid"},
	{"flag": "dump", "key": "d", "label": "d: Dump"},
	{"flag": "melt", "key": "m", "label": "m: Melt"},
	{"flag": "hidden", "key": "h", "label": "h: Hide"},
]
const FOOTER := ["f: Forbid", "d: Dump", "m: Melt", "Enter: View",
	"+-*/: Select", "x: Remove Building", "h: Hide", "ESC: Done"]
const NO_BUILDINGS := "No Buildings Nearby" # ref 40 exact
const VRF_BRANCH := "VRF-16.3-t-branch"
const VRF_NESTING := "VRF-16.3-t-nesting"
const VRF_EMPTY := "VRF-16.3-t-empty-forms"
const VRF_FOOTER := "VRF-16.3-t-footer"

static func target_outcome(has_building: bool) -> String:
	# Stockpile / plain floor / loose floor items: no building,
	# so the deliberate classic outcome, never invented listing.
	return "" if has_building else NO_BUILDINGS

static func empty_form(kind: String) -> String:
	# Interim candidate strings, VRF-16.3-t-empty-forms.
	return "Empty cage." if kind == "cage" else "No items."

static func contents_rows(items: Array, occupant: Dictionary = {}) -> Array:
	# Rows: occupant first (cage, never hidden, no invented
	# action), then items in given order; container contents
	# nested +2 indent with '-' glyph interim VRF-16.3-t-nesting.
	var out: Array = []
	if not occupant.is_empty():
		out.append({"kind": "occupant", "indent": 0,
			"text": str(occupant.get("name", occupant.get("species", "creature"))),
			"item": {}})
	for it in items:
		out.append({"kind": "item", "indent": 0,
			"text": "<%s>" % str(it.get("name", "item")).trim_prefix("<").trim_suffix(">"),
			"item": it})
		for sub in it.get("contents", []):
			out.append({"kind": "item", "indent": 2,
				"text": "- <%s>" % str(sub.get("name", "item")).trim_prefix("<").trim_suffix(">"),
				"item": sub})
	return out

static func return_position(selected_idx: int, count: int) -> int:
	# Enter item page return: same item selected, clamped.
	if count <= 0: return 0
	return clampi(selected_idx, 0, count - 1)

static func toggle_flag(item: Dictionary, key: String) -> bool:
	# Write-back via 16.1 owner, same flag names as look 15.2.
	return preload("res://scripts/view_mode_actions.gd").toggle_item_flag(item, key)

static func validate() -> Array:
	var errs: Array = []
	if FLAG_ROWS.size() != 4: errs.append("flag rows")
	if FOOTER.size() != 8: errs.append("footer")
	if target_outcome(false) != NO_BUILDINGS: errs.append("floor outcome")
	return errs
