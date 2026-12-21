class_name LookIdentity
extends RefCounted
## Prompt 15.7 sole owner: look-list identity + dangling selection.
## Genuine staged scene look-precision-identity (PASS 26/0,
## discharge batch 28): selection is INDEX-keyed and wraps past
## the last row back to the first (footer class proven); the open
## list is STALE under removal/death (removed granite row and
## dead citizen row persist through scroll, no corpse while
## paused in look); rebuild happens on cursor move and selection
## then resets to the first row. No stable-ID clear/follow.
## Transform under open look not staged -- PARTIAL naming
## VRF-15.7-look-identity for transform only. 8.11/8.12 cited.
const CLASSES := ["creature", "item", "building", "fluid",
	"terrain", "contaminant", "designation"]
# keying: index for every class (genuine). removal/death fate:
# stale list until cursor move, then rebuild + reset first.
const STALE := "stale_until_cursor_move_then_reset_first"
const FATE := {
	"creature": {"keying": "index", "removal": STALE,
		"death": STALE, "transform": "unproven_partial"},
	"item": {"keying": "index", "removal": STALE,
		"death": STALE, "transform": "unproven_partial"},
	"building": {"keying": "index", "removal": STALE,
		"death": STALE, "transform": "unproven_partial"},
	"fluid": {"keying": "index", "removal": STALE,
		"death": STALE, "transform": "unproven_partial"},
	"terrain": {"keying": "index", "removal": STALE,
		"death": STALE, "transform": "unproven_partial"},
	"contaminant": {"keying": "index", "removal": STALE,
		"death": STALE, "transform": "unproven_partial"},
	"designation": {"keying": "index", "removal": STALE,
		"death": STALE, "transform": "unproven_partial"},
}
static func fate(cls: String, event: String) -> String:
	if not FATE.has(cls):
		return "unrowed"
	return str(FATE[cls].get(event, "unrowed"))
# Resolve selection index against the open list. Genuine: the
# open list is stale until cursor move (entries unchanged, index
# unchanged, state stale_kept even if the underlying entity was
# removed/killed); on cursor-move rebuild selection resets to
# first row (state reset_first). Label/ID never consulted.
static func resolve(entries: Array, sel: Dictionary) -> Dictionary:
	var idx := int(sel.get("index", 0))
	if bool(sel.get("rebuilt", false)):
		return {"index": 0 if not entries.is_empty() else -1,
			"state": "reset_first" if not entries.is_empty() else "cleared"}
	if entries.is_empty():
		return {"index": -1, "state": "cleared"}
	return {"index": clampi(idx, 0, entries.size() - 1),
		"state": "stale_kept"}
static func scroll(sel: int, delta: int, count: int) -> int:
	# Genuine wraps past last row back to first (footer proven).
	if count <= 0:
		return 0
	return posmod(sel + delta, count)
# Duplicate-name rows: render identically (no private
# disambiguator, 8.12 cited); collision reported PARTIAL.
static func collisions(entries: Array) -> Array:
	var seen := {}
	var out: Array = []
	for e in entries:
		var label := str(e.get("label", ""))
		if seen.has(label) and label not in out:
			out.append(label)
		seen[label] = true
	return out
static func validate() -> Array:
	var e: Array = []
	if CLASSES.size() != 7: e.append("classes")
	for c in CLASSES:
		for ev in ["keying", "removal", "death", "transform"]:
			if fate(c, ev) == "unrowed": e.append("unrowed " + c + " " + ev)
	if fate("no_such_class", "removal") != "unrowed": e.append("unknown class")
	# Same-name stack: removal under open look leaves stale list.
	var stack := [
		{"kind": "item", "label": "granite", "id": 11},
		{"kind": "item", "label": "granite", "id": 12},
		{"kind": "item", "label": "granite", "id": 13}]
	var stale := resolve(stack, {"index": 1})
	if stale["state"] != "stale_kept" or stale["index"] != 1:
		e.append("stale list after removal")
	if collisions(stack).size() != 1: e.append("collision not reported")
	# Cursor-move rebuild: granite count drops, selection resets.
	stack.remove_at(1)
	var rebuilt := resolve(stack, {"index": 1, "rebuilt": true})
	if rebuilt["state"] != "reset_first" or rebuilt["index"] != 0:
		e.append("reset first on rebuild")
	# Scroll wraps past last row to first, and above first to last.
	if scroll(8, 1, 9) != 0: e.append("scroll wrap down")
	if scroll(0, -1, 9) != 8: e.append("scroll wrap up")
	if scroll(3, 1, 9) != 4: e.append("scroll step")
	# Death: stale citizen row persists until rebuild.
	var dead := [{"kind": "creature", "label": "Urist", "id": 21}]
	if resolve(dead, {"index": 0})["state"] != "stale_kept":
		e.append("death stale row")
	return e
